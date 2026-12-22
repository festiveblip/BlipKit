local _, ns = ...
local id = "lootrolls"
local rolls, groups, counters, patterns = {}, {}, {}, {}
local canAccess = ns.CanAccess
local buttonBadges = {
    need = { "NeedButton", 0.40, 0.96, 0.43 },
    greed = { "GreedButton", 1, 0.82, 0.35 },
    pass = { "PassButton", 0.69, 0.73, 0.78 },
    disenchant = { "DisenchantButton", 0.81, 0.67, 0.96 },
    transmog = { "TransmogButton", 0.45, 0.84, 1 },
}

local function readable(value, kind)
    return canAccess(value) and type(value) == kind
end

local function itemKey(link)
    return readable(link, "string") and link:match("|H(item:[^|]+)|h")
end

local function historyTime()
    local now = C_LootHistory and C_LootHistory.GetLootHistoryTime and C_LootHistory.GetLootHistoryTime()
    if readable(now, "number") then return now end
end

local function track(rollID)
    local roll = rolls[rollID]
    if not roll then
        roll = { started = historyTime() }
        rolls[rollID] = roll
    end
    if not roll.item then
        roll.item = itemKey(GetLootRollItemLink(rollID))
        if roll.item then
            local group = groups[roll.item]
            if not group then
                group = { size = 0, responses = {}, seenLines = {} }
                groups[roll.item] = group
            end
            group.size = group.size + 1
            if group.size > 1 then group.shared = true end
            roll.group = group
        end
    end
    return roll
end

local function clear(rollID)
    for _, counter in pairs(counters) do
        if counter.rollID == rollID then
            counter.rollID = nil
            for _, badge in pairs(counter.badges) do badge.text:Hide() end
            counter.waiting:Hide()
            counter.backdrop:Hide()
        end
    end
    local roll = rolls[rollID]
    rolls[rollID] = nil
    local group = roll and roll.group
    if group then
        group.size = group.size - 1
        if group.size == 0 then
            groups[roll.item] = nil
        else
            -- A completed copy's responses cannot be subtracted from the pooled total.
            group.responses = {}
            group.partial = true
        end
    end
end

local function clearAll()
    for rollID in pairs(rolls) do clear(rollID) end
end

local function historyDrops()
    if not (C_LootHistory and C_LootHistory.GetAllEncounterInfos and C_LootHistory.GetSortedDropsForEncounter) then
        return
    end
    local encounters = C_LootHistory.GetAllEncounterInfos()
    if not readable(encounters, "table") then return end
    local drops = {}
    for _, encounter in ipairs(encounters) do
        if readable(encounter, "table") and readable(encounter.encounterID, "number") then
            local items = C_LootHistory.GetSortedDropsForEncounter(encounter.encounterID)
            if readable(items, "table") then
                for _, drop in ipairs(items) do
                    if readable(drop, "table") then
                        local key = itemKey(drop.itemHyperlink)
                        if key and readable(drop.startTime, "number") and readable(drop.duration, "number") then
                            drops[key] = drops[key] or {}
                            table.insert(drops[key], drop)
                        end
                    end
                end
            end
        end
    end
    return drops
end

local function historyCounts(roll, candidates)
    local states = Enum and Enum.EncounterLootDropRollState
    if not (states and roll.started and candidates) then return end
    local match
    for _, drop in ipairs(candidates) do
        -- History keys identify drops within encounters, not GroupLootFrame roll IDs.
        if drop.startTime <= roll.started + 1 and drop.startTime + drop.duration >= roll.started then
            if match then return end
            match = drop
        end
    end
    if not (match and readable(match.rollInfos, "table") and #match.rollInfos > 0) then return end
    local counts = { need = 0, greed = 0, pass = 0, waiting = 0, transmog = 0, disenchant = 0 }
    for _, player in ipairs(match.rollInfos) do
        if not (readable(player, "table") and readable(player.state, "number")) then return end
        local state = player.state
        if state == states.NeedMainSpec or state == states.NeedOffSpec then
            counts.need = counts.need + 1
        elseif state == states.Greed then
            counts.greed = counts.greed + 1
        elseif state == states.Pass then
            counts.pass = counts.pass + 1
        elseif state == states.Transmog then
            counts.transmog = counts.transmog + 1
        elseif state == states.NoRoll then
            counts.waiting = counts.waiting + 1
        else
            return
        end
    end
    return counts
end

local function chatCounts(group)
    local size = GetNumGroupMembers()
    if not readable(size, "number") then size = 1 end
    local counts = { need = 0, greed = 0, pass = 0, waiting = math.max(1, size) * group.size, transmog = 0, disenchant = 0 }
    for _, choices in pairs(group.responses) do
        for _, choice in ipairs(choices) do
            counts[choice] = counts[choice] + 1
            counts.waiting = math.max(0, counts.waiting - 1)
        end
    end
    return counts
end

local function overlayText(parent, size)
    local text = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall", 7)
    text:SetFont(STANDARD_TEXT_FONT, size, "THICKOUTLINE")
    return text
end

local function setWaiting(counter, counts, group)
    local label
    if counts then
        if group.partial then
            if group.size > 1 then label = ("×%d"):format(group.size) end
        elseif group.size > 1 then
            label = ("%d waiting ×%d"):format(counts.waiting, group.size)
        elseif counts.waiting > 0 then
            label = ("%d waiting"):format(counts.waiting)
        end
    end
    local shown = label ~= nil
    local text = counter.waiting
    if shown then
        text:SetFont(STANDARD_TEXT_FONT, 10, "THICKOUTLINE")
        text:SetText(label)
        local available = counter.timer:GetWidth() - 8
        local width = text:GetUnboundedStringWidth()
        if width > available then
            local size = math.floor(10 * available / width)
            if size >= 7 then
                text:SetFont(STANDARD_TEXT_FONT, size, "THICKOUTLINE")
                shown = text:GetUnboundedStringWidth() <= available
            else
                shown = false
            end
        end
    end
    text:SetShown(shown or false)
    counter.backdrop:SetShown(shown or false)
end

local function updateLayer(frame, counter)
    local level = math.max(frame:GetFrameLevel(), counter.timer:GetFrameLevel(), counter.container:GetFrameLevel())
    for _, badge in pairs(counter.badges) do
        level = math.max(level, badge.button:GetFrameLevel())
    end
    if counter.overlay:GetFrameLevel() ~= level + 5 then
        counter.overlay:SetFrameLevel(level + 5)
    end
end

local function refresh()
    if not ns.IsEnabled(id) then return end
    for rollID in pairs(rolls) do track(rollID) end
    local history, pooled = nil, {}
    for frame, counter in pairs(counters) do
        if counter.rollID then
            updateLayer(frame, counter)
            local roll = rolls[counter.rollID]
            local group = roll.group
            local counts
            if group then
                if not pooled[group] then pooled[group] = chatCounts(group) end
                counts = pooled[group]
                if not group.shared and counts.disenchant == 0 then
                    if not history then history = historyDrops() or {} end
                    counts = historyCounts(roll, history[roll.item]) or counts
                end
            end
            for choice, badge in pairs(counter.badges) do
                local count = counts and counts[choice]
                local shown = count and count > 0 and badge.button:IsShown()
                if shown then badge.text:SetText(count) end
                badge.text:SetShown(shown or false)
            end
            setWaiting(counter, counts, group)
        end
    end
end

local function attach(frame)
    local rollID = frame.rollID
    if not (ns.IsEnabled(id) and frame:IsVisible() and readable(rollID, "number")) then return end
    local counter = counters[frame]
    if not counter then
        local overlay = CreateFrame("Frame", nil, frame)
        overlay:SetAllPoints(frame)
        local container = frame.LootButtonContainer or frame
        counter = { overlay = overlay, container = container, timer = frame.Timer or frame, badges = {} }
        for choice, style in pairs(buttonBadges) do
            local button = container[style[1]]
            if button then
                local badge = overlayText(overlay, 13)
                badge:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", -1, 1)
                badge:SetTextColor(style[2], style[3], style[4])
                counter.badges[choice] = { button = button, text = badge }
            end
        end
        counter.waiting = overlayText(overlay, 10)
        if frame.Timer then
            counter.waiting:SetPoint("RIGHT", frame.Timer, "RIGHT", -4, 0)
        else
            counter.waiting:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -6, 4)
        end
        counter.waiting:SetTextColor(1, 1, 1)
        counter.backdrop = overlay:CreateTexture(nil, "OVERLAY", nil, 6)
        counter.backdrop:SetColorTexture(0.04, 0.04, 0.05, 0.95)
        counter.backdrop:SetPoint("TOPLEFT", counter.waiting, "TOPLEFT", -2, 0)
        counter.backdrop:SetPoint("BOTTOMRIGHT", counter.waiting, "BOTTOMRIGHT", 2, 0)
        counters[frame] = counter
    end
    if counter.rollID and counter.rollID ~= rollID then clear(counter.rollID) end
    track(rollID)
    counter.rollID = rollID
    refresh()
end

local hooked = {}
local function scanFrames()
    if not ns.IsEnabled(id) then return end
    local index = 1
    while _G["GroupLootFrame" .. index] do
        local frame = _G["GroupLootFrame" .. index]
        if not hooked[frame] then
            frame:HookScript("OnShow", attach)
            frame:HookScript("OnHide", function(self)
                local counter = counters[self]
                if counter and counter.rollID then
                    clear(counter.rollID)
                    refresh()
                end
            end)
            hooked[frame] = true
        end
        attach(frame)
        index = index + 1
    end
end

local function addPattern(global, choice, selfRoll)
    local format = _G[global]
    if type(format) ~= "string" then return end
    local parts, positions, cursor, arg, count = {"^"}, {}, 1, 1, 0
    while cursor <= #format do
        local pos = format:find("%", cursor, true) or #format + 1
        parts[#parts + 1] = format:sub(cursor, pos - 1):gsub("([^%w%s])", "%%%1")
        if pos > #format then break end
        local numbered, kind = format:sub(pos):match("^%%(%d+)%$([sd])")
        if numbered then
            cursor = pos + #numbered + 3
        else
            kind = format:sub(pos + 1, pos + 1)
            cursor = pos + 2
        end
        if kind == "s" or kind == "d" then
            if kind == "s" then positions[#positions + 1] = {arg = tonumber(numbered) or arg, capture = count + 1} end
            parts[#parts + 1] = kind == "s" and "(.-)" or "(%d+)"
            count, arg = count + 1, arg + 1
        elseif kind == "%" then
            parts[#parts + 1] = "%%"
        else
            return
        end
    end
    if #positions ~= (selfRoll and 1 or 2) then return end
    table.sort(positions, function(a, b) return a.arg < b.arg end)
    parts[#parts + 1] = "$"
    patterns[#patterns + 1] = {
        pattern = table.concat(parts), choice = choice,
        player = not selfRoll and positions[1].capture, item = positions[#positions].capture,
    }
end

ns.RegisterModule(id, {
    name = "Group Loot Rolls",
    init = function()
        for suffix, choice in pairs({ NEED = "need", GREED = "greed", PASSED = "pass", DISENCHANT = "disenchant" }) do
            addPattern("LOOT_ROLL_" .. suffix, choice)
            addPattern("LOOT_ROLL_" .. suffix .. "_SELF", choice, true)
        end
        addPattern("LOOT_ROLL_PASSED_AUTO", "pass")
        addPattern("LOOT_ROLL_PASSED_AUTO_FEMALE", "pass")
        addPattern("LOOT_ROLL_PASSED_SELF_AUTO", "pass", true)
        addPattern("LOOT_ROLL_NEED_SELF_OFF_SPEC", "need", true)
    end,
    setEnabled = function(enabled)
        if enabled then scanFrames() else clearAll() end
    end,
})

ns.OnEvent("PLAYER_LOGIN", scanFrames)
ns.OnEvent("ADDON_LOADED", function(_, name)
    if name == "Blizzard_UIPanels_Game" then scanFrames() end
end)
ns.OnEvent("START_LOOT_ROLL", function(_, rollID, _rollTime, lootHandle)
    if not (ns.IsEnabled(id) and readable(rollID, "number")) then return end
    local roll = track(rollID)
    if readable(lootHandle, "number") then roll.lootHandle = lootHandle end
    scanFrames()
end)
ns.OnEvent("CANCEL_LOOT_ROLL", function(_, rollID)
    if readable(rollID, "number") then
        clear(rollID)
        refresh()
    end
end)
ns.OnEvent("CANCEL_ALL_LOOT_ROLLS", clearAll)
ns.OnEvent("LOOT_ROLLS_COMPLETE", function(_, lootHandle)
    if not readable(lootHandle, "number") then return end
    for rollID, roll in pairs(rolls) do
        if roll.lootHandle == lootHandle then clear(rollID) end
    end
    refresh()
end)
ns.OnEvent("GROUP_ROSTER_UPDATE", refresh)
ns.OnEvent("LOOT_HISTORY_UPDATE_ENCOUNTER", refresh)
ns.OnEvent("LOOT_HISTORY_UPDATE_DROP", refresh)
ns.OnEvent("CHAT_MSG_LOOT", function(_, message, ...)
    if not (ns.IsEnabled(id) and next(rolls) and readable(message, "string")) then return end
    for _, parser in ipairs(patterns) do
        local parts = { message:match(parser.pattern) }
        local key = itemKey(parts[parser.item])
        if key then
            local name = parser.player and parts[parser.player] or false
            if name then name = name:match("|Hplayer:([^:|]+)") or name end
            for rollID in pairs(rolls) do track(rollID) end
            local group = groups[key]
            if group then
                local lineID = select(10, ...)
                if readable(lineID, "number") and lineID > 0 then
                    if group.seenLines[lineID] then return end
                    group.seenLines[lineID] = true
                end
                if group.size == 1 then
                    group.responses[name] = { parser.choice }
                else
                    local choices = group.responses[name] or {}
                    if #choices >= group.size then return end
                    choices[#choices + 1] = parser.choice
                    group.responses[name] = choices
                end
                refresh()
            end
            return
        end
    end
end)
