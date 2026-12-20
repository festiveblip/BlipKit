local _, ns = ...
local id = "combattext"
local settings, anchor, handle
local lines, free = {}, {}
local lifetime, fadeTime, speed, maxLines = 1.8, 0.65, 44, 5
local minFontSize, maxFontSize = 18, 32
local colors = {
    hurricane = { 0.39, 0.91, 1 },
    IMMUNE = { 1, 0.66, 0.97 },
    RESIST = { 1, 0.75, 0.33 },
    MISS = { 1, 0.91, 0.68 },
}
local channel, tick, pending, sent
local attacks, targetVersion = {}, 0
local tickWindow, resultWindow = 0.22, 0.05
local hurricaneIDs = { [16914] = true, [17401] = true, [17402] = true, [27012] = true, [48467] = true }
local results = {
    IMMUNE = "IMMUNE", RESIST = "RESISTED", MISS = "MISSED", DODGE = "DODGED", PARRY = "PARRIED",
    BLOCK = "BLOCKED", EVADE = "EVADED", DEFLECT = "DEFLECTED", REFLECT = "REFLECTED", ABSORB = "ABSORBED",
}

local function readable(value, kind)
    if ns.CanAccess(value) and type(value) == kind then return value end
end

local function read(api, kind, ...)
    if not api then return end
    local ok, value = pcall(api, ...)
    if ok then return readable(value, kind) end
end

local function sameUnit(a, b)
    if a == b then return true end
    local same = read(UnitIsUnit, "boolean", a, b)
    if same ~= nil then return same end
    local guid = read(UnitGUID, "string", a)
    return guid and guid == read(UnitGUID, "string", b)
end

local function isHurricane(spellID)
    if not spellID then return false end
    if hurricaneIDs[spellID] then return true end
    local spellName = C_Spell and C_Spell.GetSpellName
    local name, baseName = read(spellName, "string", spellID), read(spellName, "string", 16914)
    return name and (name == baseName or name:lower() == "hurricane")
end

local function placeAnchor()
    local pos = settings.position
    anchor:ClearAllPoints()
    if pos then
        anchor:SetPoint(pos.point, UIParent, pos.relativePoint, pos.x, pos.y)
    else
        anchor:SetPoint("CENTER", UIParent, "CENTER", UIParent:GetWidth() * 0.23, -65)
    end
end

local function updateDisplay()
    anchor:EnableMouse(not settings.locked)
    handle:SetShown(not settings.locked)
    anchor:SetShown(ns.IsEnabled(id) and (not settings.locked or #lines > 0))
end

local function layoutLines(now)
    local y = -settings.fontSize - 8
    local i = 1
    while i <= #lines do
        local line = lines[i]
        local age = now - line.started
        if age >= lifetime then
            table.remove(lines, i)
            line.text:Hide()
            free[#free + 1] = line.text
        else
            y = math.max(age * speed, y + settings.fontSize + 8)
            line.text:SetPoint("BOTTOM", anchor, "TOP", 0, y)
            line.text:SetAlpha(math.min(1, (lifetime - age) / fadeTime))
            i = i + 1
        end
    end
    if #lines == 0 then
        anchor:SetScript("OnUpdate", nil)
        updateDisplay()
    end
end

local function applyFont(line)
    line.text:SetFont(STANDARD_TEXT_FONT, settings.fontSize + (line.kind == "hurricane" and 2 or 0), "THICKOUTLINE")
end

local function buildAnchor()
    anchor = CreateFrame("Frame", "BlipKitCombatTextAnchor", UIParent)
    anchor:SetSize(235, 30)
    anchor:SetFrameStrata("DIALOG")
    anchor:SetMovable(true)
    anchor:SetClampedToScreen(true)
    anchor:RegisterForDrag("LeftButton")
    anchor:SetScript("OnDragStart", function(self) self:StartMoving() end)
    anchor:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local point, _, relativePoint, x, y = self:GetPoint()
        settings.position = { point = point, relativePoint = relativePoint, x = x, y = y }
    end)
    handle = anchor:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    handle:SetPoint("CENTER")
    handle:SetText("Drag to move Combat Text")
    placeAnchor()
end

local function show(kind, text)
    if not anchor then buildAnchor() end
    local font
    if #lines == maxLines then
        font = table.remove(lines).text
    else
        font = table.remove(free)
        if not font then
            font = anchor:CreateFontString(nil, "OVERLAY")
            font:SetShadowColor(0, 0, 0, 1)
            font:SetShadowOffset(2, -2)
        end
    end
    local now = GetTime()
    local line = { text = font, kind = kind, started = now }
    table.insert(lines, 1, line)
    applyFont(line)
    local color = colors[kind] or colors.MISS
    font:SetTextColor(color[1], color[2], color[3])
    font:SetText(text)
    font:Show()
    layoutLines(now)
    if #lines == 1 then anchor:SetScript("OnUpdate", function() layoutLines(GetTime()) end) end
    updateDisplay()
end

ns.CombatText = {
    minFontSize = minFontSize,
    maxFontSize = maxFontSize,
    SetFontSize = function(size)
        settings.fontSize = math.max(minFontSize, math.min(maxFontSize, math.floor(size + 0.5)))
        for _, line in ipairs(lines) do applyFont(line) end
        if #lines > 0 then layoutLines(GetTime()) end
    end,
}

local function recordAttack(window, physical)
    local now = GetTime()
    for i = #attacks, 1, -1 do
        if now - attacks[i].at > 1.65 then table.remove(attacks, i) end
    end
    attacks[#attacks + 1] = { at = now, window = window, physical = physical, version = targetVersion }
end

local function matchAttack(hit)
    if not hit.target then return end
    local attack
    for _, candidate in ipairs(attacks) do
        local age = hit.at - candidate.at
        if candidate.version == hit.version and age >= -resultWindow and age <= candidate.window
            and (not candidate.physical or not hit.school or hit.school == 1) then
            if attack then return end
            attack = candidate
        end
    end
    if attack and not attack.used then
        attack.used = true
        return true
    end
end

local function flushResults(batch)
    if pending ~= batch then return end
    pending = nil
    if read(IsInGroup, "boolean") ~= false or read(UnitExists, "boolean", "pet") ~= false then return end
    local shown = {}
    for _, hit in ipairs(batch) do
        if (hit.channelTick and hit.plate) or matchAttack(hit) then
            local label = results[hit.action]
            if label and not shown[label] then
                shown[label] = true
                show(hit.action, label)
            end
        end
    end
end

local function queueResult(unit, action, school, plate, now)
    local target = sameUnit(unit, "target")
    local phase = channel and (now - channel.start) / channel.interval
    local beat = phase and math.floor(phase + 0.5)
    local channelTick = plate and beat and beat >= 1 and math.abs(phase - beat) * channel.interval <= tickWindow
        and (school == nil or school == 8 or school == 1)
    if not target and not channelTick then return end
    if not pending then
        local batch = {}
        pending = batch
        C_Timer.After(resultWindow, function() flushResults(batch) end)
    end
    for _, hit in ipairs(pending) do
        if hit.at == now and hit.action == action and hit.version == targetVersion and sameUnit(hit.unit, unit) then
            hit.plate = hit.plate or plate
            hit.channelTick = hit.channelTick or channelTick
            return
        end
    end
    pending[#pending + 1] = { unit = unit, action = action, school = school, plate = plate, channelTick = channelTick,
        target = target, at = now, version = targetVersion }
end

local function countTarget(unit)
    if not tick then
        local batch = {}
        tick = batch
        C_Timer.After(tickWindow, function()
            if tick ~= batch then return end
            tick = nil
            show("hurricane", ("Hurricane ~%d"):format(#batch))
        end)
    end
    for _, previous in ipairs(tick) do
        if sameUnit(previous, unit) then return end
    end
    tick[#tick + 1] = unit
end

ns.OnEvent("UNIT_COMBAT", function(_, unit, action, _, _, school)
    if not ns.IsEnabled(id) then return end
    unit, action, school = readable(unit, "string"), readable(action, "string"), readable(school, "number")
    if not unit or not (results[action] or action == "WOUND") then return end
    local plate = unit:match("^nameplate%d+$") ~= nil
    if not plate and unit ~= "target" and unit ~= "focus" and unit ~= "softenemy" then return end
    if not read(UnitCanAttack, "boolean", "player", unit) then return end
    if channel and plate and action == "WOUND" and (school == 8 or not school) then countTarget(unit) end
    queueResult(unit, action, school, plate, GetTime())
end)

ns.OnEvent("UNIT_SPELLCAST_SENT", function(_, unit, target, cast)
    if not ns.IsEnabled(id) or readable(unit, "string") ~= "player" then return end
    sent = nil
    target, cast = readable(target, "string"), readable(cast, "string")
    if target and target ~= "" and cast and target == read(UnitName, "string", "target")
        and read(UnitCanAttack, "boolean", "player", "target") then
        sent = cast
    end
end)

ns.OnEvent("UNIT_SPELLCAST_SUCCEEDED", function(_, unit, cast, spellID)
    if not ns.IsEnabled(id) or readable(unit, "string") ~= "player" then return end
    if sent and sent == readable(cast, "string") then
        sent = nil
        if not isHurricane(readable(spellID, "number")) then recordAttack(1.6, false) end
    end
end)

ns.OnEvent("PLAYER_SWING", function(_, _, swingType)
    if not ns.IsEnabled(id) then return end
    swingType = readable(swingType, "number")
    if (swingType == 0 or swingType == 1 or swingType == 2) and read(UnitCanAttack, "boolean", "player", "target") then
        recordAttack(swingType == 2 and 1.6 or 0.55, swingType ~= 2)
    end
end)

ns.OnEvent("PLAYER_TARGET_CHANGED", function()
    targetVersion, sent = targetVersion + 1, nil
end)

ns.OnEvent("UNIT_SPELLCAST_CHANNEL_START", function(_, unit, _, spellID)
    if not ns.IsEnabled(id) or readable(unit, "string") ~= "player" then return end
    channel = nil
    if not isHurricane(readable(spellID, "number")) then return end
    local now, interval = GetTime(), 1
    if UnitChannelInfo then
        local ok, _, _, _, startMS, endMS = pcall(UnitChannelInfo, "player")
        if ok then
            startMS, endMS = readable(startMS, "number"), readable(endMS, "number")
            if startMS and endMS and endMS > startMS then
                now, interval = startMS / 1000, (endMS - startMS) / 10000
            end
        end
    end
    channel = { start = now, interval = interval }
end)

ns.OnEvent("UNIT_SPELLCAST_CHANNEL_STOP", function(_, unit)
    if readable(unit, "string") == "player" then channel = nil end
end)

local help = "combattext lock|unlock|reset"
local function command(action)
    if action ~= "lock" and action ~= "unlock" and action ~= "reset" then
        print("Usage: /bk " .. help)
        return
    end
    if action == "reset" then
        settings.position = nil
        if anchor then placeAnchor() end
    else
        settings.locked = action == "lock"
        if not settings.locked and not anchor then buildAnchor() end
    end
    if anchor then
        updateDisplay()
        if not settings.locked then anchor:Raise() end
    end
end

local function clear()
    channel, tick, pending, sent, attacks = nil, nil, nil, nil, {}
    if anchor then
        for _, line in ipairs(lines) do
            line.text:Hide()
            free[#free + 1] = line.text
        end
        lines = {}
        anchor:SetScript("OnUpdate", nil)
        updateDisplay()
    end
end

ns.OnEvent("PLAYER_ENTERING_WORLD", clear)

ns.RegisterModule(id, {
    name = "Combat Text",
    init = function(saved)
        settings = saved
        if settings.locked == nil then settings.locked = true end
        if not settings.rightLane then
            settings.position = nil
            settings.rightLane = true
        end
        ns.CombatText.SetFontSize(tonumber(settings.fontSize) or 24)
    end,
    setEnabled = function(enabled)
        if not enabled then
            clear()
        elseif not settings.locked then
            command("unlock")
        end
    end,
    help = help,
    commands = { combattext = command },
})

ns.OnEvent("PLAYER_LOGIN", function()
    if ns.IsEnabled(id) and not settings.locked then command("unlock") end
end)
