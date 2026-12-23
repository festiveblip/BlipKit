local _, ns = ...
local id = "combattext"
local settings, anchor, handle
local unlocked = false
local lines, free = {}, {}
local lifetime, fadeTime, speed, maxLines = 1.8, 0.65, 44, 5
local minFontSize, maxFontSize = 18, 32
local anchorWidth, anchorHeight, edgePadding = 235, 30, 8
local colors = {
    hurricane = { 0.39, 0.91, 1 },
    IMMUNE = { 1, 0.66, 0.97 },
    RESIST = { 1, 0.75, 0.33 },
    MISS = { 1, 0.91, 0.68 },
}
local channel, tick, pending
local sent = {}
local shownResults = {}
local attacks, targetVersion = {}, 0
local tickWindow, resultWindow = 0.22, 0.05
local hurricaneIDs = { [16914] = true, [17401] = true, [17402] = true, [27012] = true, [48467] = true }
local results = {
    IMMUNE = "IMMUNE", RESIST = "RESISTED", MISS = "MISSED", DODGE = "DODGED", PARRY = "PARRIED",
    BLOCK = "BLOCKED", EVADE = "EVADED", DEFLECT = "DEFLECTED", REFLECT = "REFLECTED", ABSORB = "ABSORBED",
}
local spellTimings = {
    { id = 8921, window = 0.28, school = 64, instant = true },
    { id = 5570, window = 0.28, school = 8, instant = true },
    { id = 1328616, window = 0.28, school = 1, instant = true },
    { id = 5176, window = 1.6, school = 8 },
    { id = 2912, window = 1.6, school = 64 },
}

local function readable(value, kind)
    if ns.CanAccess(value) and type(value) == kind then return value end
end

local function read(api, kind, ...)
    if not api then return end
    local ok, value = pcall(api, ...)
    if ok then return readable(value, kind) end
end

local missWords = {
    immune = "IMMUNE", resisted = "RESIST", missed = "MISS", dodged = "DODGE", parried = "PARRY",
    blocked = "BLOCK", evaded = "EVADE", deflected = "DEFLECT", reflected = "REFLECT", absorbed = "ABSORB",
}

local function resultName(name)
    return name and name:gsub("^%s*%[?", ""):gsub("%]?%s*$", ""):lower()
end

local function readOwnMiss(line)
    line = line:gsub("|H.-|h(.-)|h", "%1"):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
    line = line:gsub("^[%d:%./%-%s]+>%s*", "")
    local own = line:match("^You (.+)$") or line:match("^Your (.+)$")
    if not own then return end
    local body, note = own:match("^(.-)%.%s*%((%a+)%)%s*$")
    body = body or own:match("^(.-)%.%s*$")
    if not body then return end
    body = " " .. body
    local lower = body:lower()
    note = note and note:lower()
    for word, action in pairs(missWords) do
        if not note or note == word then
            local first, last = lower:find(" was " .. word .. " by ", 1, true)
            if not first and (note or word == "missed") then
                first, last = lower:find(" " .. word .. " ", 1, true)
            end
            if first and last < #body then
                local name = body:sub(last + 1)
                if not name:match("%s%d[%d%.,]*%s+%a+$") then return action, resultName(name) end
            end
        end
    end
end

local function duplicateSource(source, action, name, now)
    if not name then return false end
    local duplicate
    for i = #shownResults, 1, -1 do
        local previous = shownResults[i]
        if now - previous.at > 2 * resultWindow then
            table.remove(shownResults, i)
        elseif not duplicate and previous.source ~= source and previous.action == action and previous.name == name then
            table.remove(shownResults, i)
            duplicate = true
        end
    end
    if not duplicate then
        shownResults[#shownResults + 1] = { source = source, action = action, name = name, at = now }
    end
    return duplicate
end

local function debugValue(value, typeOnly)
    if not ns.CanAccess(value) then return "<secret>" end
    local kind = type(value)
    if typeOnly or (kind ~= "string" and kind ~= "number") then return kind end
    return tostring(value)
end

local function debugLog(...)
    print("BlipKit CT", ...)
end

local function spellLabel(spellID)
    local getter = C_Spell and C_Spell.GetSpellName
    return spellID and (read(getter, "string", spellID) or tostring(spellID)) or "<unknown spell>"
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
        anchor:SetPoint("CENTER", UIParent, "CENTER", UIParent:GetWidth() * 0.14, 40)
    end
end

local function updateDisplay()
    anchor:EnableMouse(unlocked)
    handle:SetShown(unlocked)
    anchor:SetShown(ns.IsEnabled(id) and (unlocked or #lines > 0))
end

local function layoutLines(now)
    local y = -settings.fontSize - 8
    local halfWidth, top = 0, 0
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
            line.y = y
            halfWidth = math.max(halfWidth, line.width / 2)
            top = math.max(top, y + line.height)
            line.text:SetAlpha(math.min(1, (lifetime - age) / fadeTime))
            i = i + 1
        end
    end
    if #lines == 0 then
        anchor:SetScript("OnUpdate", nil)
        updateDisplay()
        return
    end
    local width, height = UIParent:GetWidth(), UIParent:GetHeight()
    local centerX, centerY = anchor:GetCenter()
    if not centerX or not centerY then return end
    local x = centerX - (UIParent:GetLeft() or 0)
    local side = math.min(width / 2, halfWidth + edgePadding)
    x = math.max(side, math.min(width - side, x))
    local base = centerY - (UIParent:GetBottom() or 0) + anchorHeight / 2
    base = math.max(edgePadding - lines[1].y, math.min(height - edgePadding - top, base))
    for _, line in ipairs(lines) do
        line.text:SetPoint("BOTTOM", UIParent, "BOTTOMLEFT", x, base + line.y)
    end
end

local function applyFont(line)
    ns.SetFont(line.text, settings.fontSize + (line.kind == "hurricane" and 2 or 0), "THICKOUTLINE")
    line.width, line.height = line.text:GetStringWidth(), line.text:GetStringHeight()
end

local function createLineFont()
    local font = anchor:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    font:SetJustifyH("CENTER")
    font:SetWordWrap(false)
    font:SetShadowColor(0, 0, 0, 1)
    font:SetShadowOffset(2, -2)
    return font
end

local function pointOffset(point, width, height)
    local x = point:find("LEFT", 1, true) and -width or point:find("RIGHT", 1, true) and width or 0
    local y = point:find("BOTTOM", 1, true) and -height or point:find("TOP", 1, true) and height or 0
    return x / 2, y / 2
end

local function migrateAnchor()
    if settings.edgeSafeLane then return end
    local pos = settings.position
    if pos then
        local width, height = UIParent:GetWidth(), UIParent:GetHeight()
        local parentX, parentY = pointOffset(pos.relativePoint, width, height)
        local ownX, ownY = pointOffset(pos.point, anchorWidth, anchorHeight)
        local x = width / 2 + parentX + pos.x - ownX
        local y = height / 2 + parentY + pos.y - ownY + anchorHeight / 2
        local font = createLineFont()
        font:SetText("Hurricane ~10")
        local sample = { text = font, kind = "hurricane" }
        applyFont(sample)
        local margin = sample.width / 2 + edgePadding
        font:Hide()
        free[#free + 1] = font
        local oldDefault = math.abs(x - width * 0.73) <= 1 and math.abs(y - (height / 2 - 50)) <= 1
        if oldDefault or x < margin or x > width - margin
            or y < edgePadding or y + sample.height > height - edgePadding then
            settings.position = nil
        end
    end
    settings.edgeSafeLane = true
end

local function buildAnchor()
    anchor = CreateFrame("Frame", "BlipKitCombatTextAnchor", UIParent)
    anchor:SetSize(anchorWidth, anchorHeight)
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
    handle = ns.CreateFontString(anchor, "GameFontNormal")
    handle:SetPoint("CENTER")
    handle:SetText("Drag to move Combat Text")
    migrateAnchor()
    placeAnchor()
end

local function show(kind, text)
    if not anchor then buildAnchor() end
    local font
    if #lines == maxLines then
        font = table.remove(lines).text
    else
        font = table.remove(free) or createLineFont()
    end
    local now = GetTime()
    local line = { text = font, kind = kind, started = now }
    table.insert(lines, 1, line)
    font:SetText(text)
    applyFont(line)
    local color = colors[kind] or colors.MISS
    font:SetTextColor(color[1], color[2], color[3])
    font:Show()
    updateDisplay()
    layoutLines(now)
    if #lines == 1 then anchor:SetScript("OnUpdate", function() layoutLines(GetTime()) end) end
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

local function spellTiming(spellID)
    local spellName = C_Spell and C_Spell.GetSpellName
    local name = spellID and read(spellName, "string", spellID)
    for _, spell in ipairs(spellTimings) do
        if spellID == spell.id or (name and name == read(spellName, "string", spell.id)) then
            return spell.window, spell.school, spell.instant
        end
    end
    return 1.6
end

local function recordAttack(window, physical, castTarget, school, instant)
    local now = GetTime()
    for i = #attacks, 1, -1 do
        if now - attacks[i].at > 1.65 then table.remove(attacks, i) end
    end
    attacks[#attacks + 1] = { at = now, window = window, physical = physical, school = school, instant = instant,
        cast = castTarget, version = castTarget and castTarget.version or targetVersion }
end

local function targetsHit(candidate, hit)
    if candidate.cast and not candidate.cast.matched then
        return hit.unit == "target" and candidate.version == hit.version
    end
    if candidate.cast and candidate.cast.guid and hit.guid then return candidate.cast.guid == hit.guid end
    return hit.target and candidate.version == hit.version
end

local function matchesSchool(candidate, hit)
    if candidate.physical then return not hit.school or hit.school == 1 end
    return not candidate.school or not hit.school or candidate.school == hit.school
        or (hit.action ~= "WOUND" and hit.school == 1)
end

local function matchAttack(hit, requiresCast)
    local attack, rank, ambiguous
    for _, candidate in ipairs(attacks) do
        local age = hit.at - candidate.at
        local confirmed = not candidate.cast or candidate.cast.matched
        if (not requiresCast or candidate.cast)
            and age >= -resultWindow and age <= candidate.window
            and (confirmed or (candidate.instant and math.abs(age) <= resultWindow and results[hit.action]))
            and targetsHit(candidate, hit) and matchesSchool(candidate, hit) then
            local priority = candidate.instant and math.abs(age) <= resultWindow and (confirmed and 3 or 2) or 1
            if not rank or priority > rank then
                attack, rank, ambiguous = candidate, priority, false
            elseif priority == rank then
                ambiguous = true
            end
        end
    end
    if ambiguous then return false, "overlapping attack windows" end
    if attack and not attack.used then
        attack.used = true
        return true, not attack.cast and "matched player swing"
            or (attack.cast.matched and "matched player cast" or "instant cast on current target; name hidden")
    end
    return false, attack and "attack already accounted for" or "no matching recent attack"
end

local function flushResults(batch)
    if pending ~= batch then return end
    pending = nil
    local requiresCast = read(IsInGroup, "boolean") ~= false or read(UnitExists, "boolean", "pet") ~= false
    local shown = {}
    for _, hit in ipairs(batch) do
        local matched, reason
        if not requiresCast and hit.channelTick and hit.plate then
            matched, reason = true, "Hurricane tick"
        else
            matched, reason = matchAttack(hit, requiresCast)
        end
        local label = results[hit.action]
        if matched and label and not shown[label] then
            shown[label] = true
            if duplicateSource("UNIT_COMBAT", hit.action, hit.name, GetTime()) then
                if settings.debug then debugLog("suppressed", hit.unit, label, "duplicate of COMBAT_LOG_MESSAGE") end
            else
                show(hit.action, label)
                if settings.debug then debugLog("shown", hit.unit, label, reason, "source=UNIT_COMBAT") end
            end
        elseif settings.debug then
            debugLog("suppressed", hit.unit, hit.action, matched and (label and "duplicate label" or "not a miss")
                or reason)
        end
    end
end

local function isCastTarget(guid, now)
    if not guid then return false end
    for _, cast in ipairs(sent) do
        if cast.matched and cast.guid == guid and now - cast.at <= 6 then return true end
    end
    for _, attack in ipairs(attacks) do
        if not attack.used and attack.cast and attack.cast.matched and attack.cast.guid == guid
            and now - attack.at <= attack.window then
            return true
        end
    end
    return false
end

local function queueResult(unit, action, school, plate, now)
    local target = sameUnit(unit, "target")
    local guid = read(UnitGUID, "string", unit)
    local phase = channel and (now - channel.start) / channel.interval
    local beat = phase and math.floor(phase + 0.5)
    local channelTick = plate and beat and beat >= 1 and math.abs(phase - beat) * channel.interval <= tickWindow
        and (school == nil or school == 8 or school == 1)
    if not target and not channelTick and not isCastTarget(guid, now) then
        if settings.debug then debugLog("suppressed", unit, action, "not the target of a recent attack") end
        return
    end
    if not pending then
        local batch = {}
        pending = batch
        C_Timer.After(resultWindow, function() flushResults(batch) end)
    end
    for _, hit in ipairs(pending) do
        if hit.at == now and hit.action == action and hit.version == targetVersion and sameUnit(hit.unit, unit) then
            hit.plate = hit.plate or plate
            hit.channelTick = hit.channelTick or channelTick
            hit.target = hit.target or target
            hit.guid = hit.guid or guid
            if unit == "target" then hit.unit = unit end
            if settings.debug then debugLog("suppressed", unit, action, "same-frame duplicate") end
            return
        end
    end
    local hit = { unit = unit, action = action, school = school, plate = plate, channelTick = channelTick,
        target = target, guid = guid, name = results[action] and resultName(read(UnitName, "string", unit)),
        at = now, version = targetVersion }
    if results[action] then
        for i, previous in ipairs(pending) do
            if previous.at == now and previous.action == "WOUND" then
                table.insert(pending, i, hit)
                return
            end
        end
    end
    pending[#pending + 1] = hit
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

ns.OnEvent("UNIT_COMBAT", function(_, unit, action, flag, amount, school)
    if settings and settings.debug then
        debugLog("UNIT_COMBAT", "unit=" .. debugValue(unit), "action=" .. debugValue(action),
            "flags=" .. debugValue(flag, true), "amount=" .. (issecretvalue and issecretvalue(amount)
                and "<secret>" or "<not logged>"), "school=" .. debugValue(school))
    end
    if not ns.IsEnabled(id) then
        if settings and settings.debug then debugLog("suppressed", "module disabled") end
        return
    end
    unit, action, school = readable(unit, "string"), readable(action, "string"), readable(school, "number")
    if not unit or not (results[action] or action == "WOUND") then
        if settings.debug then debugLog("suppressed", "unreadable or unsupported unit/action") end
        return
    end
    local plate = unit:match("^nameplate%d+$") ~= nil
    if not plate and unit ~= "target" and unit ~= "focus" and unit ~= "softenemy" and not unit:match("^boss%d+$") then
        if settings.debug then debugLog("suppressed", unit, action, "unsupported unit token") end
        return
    end
    if not read(UnitCanAttack, "boolean", "player", unit) then
        if settings.debug then debugLog("suppressed", unit, action, "unit not confirmed attackable") end
        return
    end
    if channel and plate and action == "WOUND" and (school == 8 or not school) then countTarget(unit) end
    queueResult(unit, action, school, plate, GetTime())
end)

ns.OnEvent("COMBAT_LOG_MESSAGE", function(_, message, _, _, _, order)
    if not ns.IsEnabled(id) then return end
    local oldest = Enum and Enum.CombatLogMessageOrder and Enum.CombatLogMessageOrder.Oldest
    if oldest ~= nil and readable(order, "number") == oldest then return end
    local line = readable(message, "string")
    if not line or line:find("|K", 1, true) then
        if settings.debug then debugLog("COMBAT_LOG_MESSAGE unavailable; using UNIT_COMBAT fallback") end
        return
    end
    local action, name = readOwnMiss(line)
    if not action then return end
    if duplicateSource("COMBAT_LOG_MESSAGE", action, name, GetTime()) then
        if settings.debug then debugLog("suppressed", results[action], "duplicate of UNIT_COMBAT") end
        return
    end
    show(action, results[action])
    if settings.debug then debugLog("shown", results[action], "source=COMBAT_LOG_MESSAGE") end
end)

local function resolveCastTarget(target, guid, name)
    if not target or target == "" then return end
    if target == guid then return true end
    return name and target:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):lower() == name:lower()
end

ns.OnEvent("UNIT_SPELLCAST_SENT", function(_, unit, target, cast, spellID)
    if not ns.IsEnabled(id) or readable(unit, "string") ~= "player" then return end
    local hiddenTarget = not ns.CanAccess(target)
    local debugTarget = settings.debug and debugValue(target)
    target, cast = readable(target, "string"), readable(cast, "string")
    spellID = readable(spellID, "number")
    local now, guid = GetTime(), read(UnitGUID, "string", "target")
    for i = #sent, 1, -1 do
        if now - sent[i].at > 6 then table.remove(sent, i) end
    end
    if settings.debug then debugLog("UNIT_SPELLCAST_SENT", spellLabel(spellID), "target=" .. debugTarget) end
    if not (cast or spellID) then return end
    local ok, unitName = pcall(UnitName, "target")
    local hiddenName = ok and not ns.CanAccess(unitName)
    local hostile = read(UnitCanAttack, "boolean", "player", "target") == true
    sent[#sent + 1] = { id = cast, spell = spellID, at = now, name = target, guid = guid,
        version = targetVersion, matched = hostile and resolveCastTarget(target, guid,
            ok and readable(unitName, "string")),
        hidden = hostile and (hiddenTarget or (hiddenName and target and target ~= "")) }
end)

local function takeCast(cast, spellID)
    local fallback, matches
    for i = #sent, 1, -1 do
        local candidate = sent[i]
        if GetTime() - candidate.at <= 6 then
            if cast and candidate.id == cast then return table.remove(sent, i) end
            if (not cast or not candidate.id) and spellID and candidate.spell == spellID then
                fallback, matches = i, (matches or 0) + 1
            end
        end
    end
    if matches == 1 then return table.remove(sent, fallback) end
end

ns.OnEvent("UNIT_SPELLCAST_SUCCEEDED", function(_, unit, cast, spellID)
    if not ns.IsEnabled(id) or readable(unit, "string") ~= "player" then return end
    spellID = readable(spellID, "number")
    local castTarget = takeCast(readable(cast, "string"), spellID)
    spellID = spellID or (castTarget and castTarget.spell)
    if settings.debug then
        debugLog("UNIT_SPELLCAST_SUCCEEDED", spellLabel(spellID), "target=" ..
            (castTarget and (castTarget.name or (castTarget.hidden and "<secret>")) or "<unknown>"))
    end
    if castTarget and (castTarget.matched or castTarget.hidden) and not isHurricane(spellID) then
        local window, school, instant = spellTiming(spellID)
        if castTarget.matched or instant then
            recordAttack(window, false, castTarget, school, instant)
            return
        end
    end
    if settings.debug then debugLog("cast not tracked", "no verified enemy destination or unsupported cast") end
end)

ns.OnEvent("PLAYER_SWING", function(_, _, swingType)
    if not ns.IsEnabled(id) then return end
    swingType = readable(swingType, "number")
    if (swingType == 0 or swingType == 1 or swingType == 2) and read(UnitCanAttack, "boolean", "player", "target") then
        recordAttack(swingType == 2 and 1.6 or 0.55, swingType ~= 2)
    end
end)

ns.OnEvent("PLAYER_TARGET_CHANGED", function()
    targetVersion = targetVersion + 1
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

function ns.CombatText.SetDebug(enabled)
    settings.debug = enabled
    print("BlipKit CT debug " .. (enabled and "enabled" or "disabled") .. ".")
end

function ns.CombatText.IsAnchorUnlocked()
    return unlocked
end

function ns.CombatText.SetAnchorUnlocked(value)
    unlocked = value and ns.IsEnabled(id) or false
    if unlocked and not anchor then buildAnchor() end
    if anchor then
        updateDisplay()
        if unlocked then anchor:Raise() end
    end
end

local help = "combattext lock|unlock|reset|debug"
local function command(action)
    if action == "debug" then
        ns.CombatText.SetDebug(not settings.debug)
        if ns.RefreshSettings then ns.RefreshSettings() end
        return
    end
    if action ~= "lock" and action ~= "unlock" and action ~= "reset" then
        print("Usage: /bk " .. help)
        return
    end
    if action == "reset" then
        settings.position = nil
        if anchor then placeAnchor() end
    else
        ns.CombatText.SetAnchorUnlocked(action == "unlock")
        if ns.RefreshSettings then ns.RefreshSettings() end
    end
end

local function clear()
    channel, tick, pending, sent, attacks = nil, nil, nil, {}, {}
    shownResults = {}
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
        settings.locked = true
        ns.CombatText.SetAnchorUnlocked(false)
        if not settings.rightLane then
            settings.position = nil
            settings.rightLane = true
        end
        ns.CombatText.SetFontSize(tonumber(settings.fontSize) or 24)
    end,
    setEnabled = function(enabled)
        if not enabled then
            clear()
            ns.CombatText.SetAnchorUnlocked(false)
        end
    end,
    help = help,
    commands = { combattext = command, ct = command },
})

ns.OnEvent("PLAYER_LOGIN", function()
    if not anchor and settings.position and not settings.edgeSafeLane then
        buildAnchor()
        updateDisplay()
    end
end)
