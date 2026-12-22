local _, ns = ...
local id = "lootrolls"
local rolls, counters, patterns = {}, {}, {}
local canAccess = ns.CanAccess
local countColors = {
    need = "ff65f56d",
    greed = "ffffd15a",
    pass = "ffb1bac7",
    waiting = "ffffffff",
    disenchant = "ffceaaf6",
    transmog = "ff74d6ff",
}
local countFontSize = 13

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
        roll = { started = historyTime(), responses = {} }
        rolls[rollID] = roll
    end
    if not roll.item then
        roll.item = itemKey(GetLootRollItemLink(rollID))
        for _, other in pairs(rolls) do
            if roll.item and other ~= roll and other.item == roll.item then
                roll.ambiguous, other.ambiguous = true, true
            end
        end
    end
    return roll
end

local function clear(rollID)
    for _, counter in pairs(counters) do
        if counter.rollID == rollID then
            counter.rollID = nil
            counter:Hide()
        end
    end
    rolls[rollID] = nil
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

local function chatCounts(roll)
    local size = GetNumGroupMembers()
    if not readable(size, "number") then size = 1 end
    local counts = { need = 0, greed = 0, pass = 0, waiting = math.max(1, size), transmog = 0, disenchant = 0 }
    for _, choice in pairs(roll.responses) do
        counts[choice] = counts[choice] + 1
        counts.waiting = math.max(0, counts.waiting - 1)
    end
    return counts
end

local function countLabel(choice, label, counts)
    return ("|c%s%s: %d|r"):format(countColors[choice], label, counts[choice])
end

local function setCounterText(counter, value)
    local text = counter.text
    text:SetFont(STANDARD_TEXT_FONT, countFontSize, "OUTLINE")
    text:SetText(value)
    local width, available = text:GetUnboundedStringWidth(), counter:GetWidth() - 6
    if width > available and available > 0 then
        text:SetFont(STANDARD_TEXT_FONT, math.max(9, math.floor(countFontSize * available / width)), "OUTLINE")
    end
end

local function refresh()
    if not ns.IsEnabled(id) then return end
    for rollID in pairs(rolls) do track(rollID) end
    local history
    for _, counter in pairs(counters) do
        if counter.rollID then
            local roll = rolls[counter.rollID]
            if roll.ambiguous then
                setCounterText(counter, "Roll counts unavailable for identical items")
            else
                if not history then history = historyDrops() or {} end
                local chat = chatCounts(roll)
                local counts = chat.disenchant == 0 and historyCounts(roll, history[roll.item]) or chat
                local labels = {
                    countLabel("need", NEED, counts),
                    countLabel("greed", GREED, counts),
                    countLabel("pass", PASS, counts),
                }
                if counts.transmog > 0 then
                    labels[#labels + 1] = countLabel("transmog", TRANSMOGRIFICATION, counts)
                end
                if counts.disenchant > 0 then
                    labels[#labels + 1] = countLabel("disenchant", ROLL_DISENCHANT, counts)
                end
                labels[#labels + 1] = countLabel("waiting", "Waiting", counts)
                setCounterText(counter, table.concat(labels, "   "))
            end
        end
    end
end

local function attach(frame)
    local rollID = frame.rollID
    if not (ns.IsEnabled(id) and frame:IsVisible() and readable(rollID, "number")) then return end
    local counter = counters[frame]
    if not counter then
        counter = CreateFrame("Frame", nil, frame)
        counter:SetPoint("TOPLEFT", frame, "BOTTOMLEFT", 0, -5)
        counter:SetPoint("TOPRIGHT", frame, "BOTTOMRIGHT", 0, -5)
        counter:SetHeight(22)
        local background = counter:CreateTexture(nil, "BACKGROUND")
        background:SetAllPoints()
        background:SetColorTexture(0.06, 0.09, 0.13, 0.94)
        counter.text = counter:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        counter.text:SetPoint("TOPLEFT", 3, 0)
        counter.text:SetPoint("BOTTOMRIGHT", -3, 0)
        counter.text:SetJustifyH("CENTER")
        counters[frame] = counter
    end
    if counter.rollID and counter.rollID ~= rollID then clear(counter.rollID) end
    track(rollID)
    counter.rollID = rollID
    refresh()
    counter:Show()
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
                if counter and counter.rollID then clear(counter.rollID) end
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
    if readable(rollID, "number") then clear(rollID) end
end)
ns.OnEvent("CANCEL_ALL_LOOT_ROLLS", clearAll)
ns.OnEvent("LOOT_ROLLS_COMPLETE", function(_, lootHandle)
    if not readable(lootHandle, "number") then return end
    for rollID, roll in pairs(rolls) do
        if roll.lootHandle == lootHandle then clear(rollID) end
    end
end)
ns.OnEvent("GROUP_ROSTER_UPDATE", refresh)
ns.OnEvent("LOOT_HISTORY_UPDATE_ENCOUNTER", refresh)
ns.OnEvent("LOOT_HISTORY_UPDATE_DROP", refresh)
ns.OnEvent("CHAT_MSG_LOOT", function(_, message)
    if not (ns.IsEnabled(id) and next(rolls) and readable(message, "string")) then return end
    for _, parser in ipairs(patterns) do
        local parts = { message:match(parser.pattern) }
        local key = itemKey(parts[parser.item])
        if key then
            local name = parser.player and parts[parser.player] or false
            if name then name = name:match("|Hplayer:([^:|]+)") or name end
            for rollID in pairs(rolls) do track(rollID) end
            for _, roll in pairs(rolls) do
                if not roll.ambiguous and roll.item == key then
                    roll.responses[name] = parser.choice
                    refresh()
                    return
                end
            end
            return
        end
    end
end)
