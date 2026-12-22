local _, ns = ...
local ProcAlerts = {}
ns.ProcAlerts = ProcAlerts
local canAccess = ns.CanAccess

local blueArc = { 450914, 0.45, 0.85, 1 }
local defaultArc = { 450923, 0.68, 0.82, 1 }
local presets = {
    { key = "clearcasting", name = "Clearcasting", ids = { 16870, 135700, 12536, 16246 },
        arc = blueArc, emphasized = true },
    { key = "naturesGrace", name = "Nature's Grace", ids = { 16886 },
        arc = { 450929, 0.75, 1, 0.58 } },
    { key = "predatorsSwiftness", name = "Predator's Swiftness", alias = "Predatory Strikes",
        arc = { 898423, 0.62, 1, 0.79 } },
    { key = "shadowTrance", name = "Shadow Trance", ids = { 17941 },
        arc = { 449492, 0.87, 0.64, 1 } },
    { key = "quickShots", name = "Quick Shots", ids = { 6150 },
        arc = { 449493, 1, 0.74, 0.48 } },
}
local defaults = {
    scale = 1, alpha = 1, showCountdown = true, showLabel = true,
    playSound = false, combatOnly = false, locked = true,
}
local border = { edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 14 }
local arcWidth, arcHeight = 224, 100
local settings, anchor, placeholder
local active, overlayActive, cards = {}, {}, {}
local inCombat, preview, tick
local points = {
    TOPLEFT = true, TOP = true, TOPRIGHT = true, LEFT = true, CENTER = true,
    RIGHT = true, BOTTOMLEFT = true, BOTTOM = true, BOTTOMRIGHT = true,
}

local function clamp(value, minimum, maximum)
    return math.max(minimum, math.min(maximum, value))
end

local function init(saved)
    settings = saved
    for key, value in pairs(defaults) do
        if saved[key] == nil then saved[key] = value end
    end
    saved.scale = clamp(tonumber(saved.scale) or 1, 0.5, 2)
    saved.alpha = clamp(tonumber(saved.alpha) or 1, 0.2, 1)
    local position = saved.position
    if type(position) ~= "table" or not points[position.point] then
        saved.position = { point = "CENTER", x = 0, y = 140 }
    end
    saved.procs = saved.procs or {}
    for _, preset in ipairs(presets) do
        if saved.procs[preset.key] == nil then
            saved.procs[preset.key] = { enabled = true, countdown = true, sound = true }
        end
    end
end

local function orderedProcs()
    local list = {}
    for _, preset in ipairs(presets) do list[#list + 1] = preset end
    local custom = {}
    for _, proc in pairs(settings.procs) do
        if proc.key then custom[#custom + 1] = proc end
    end
    table.sort(custom, function(a, b)
        local aName, bName = a.name:lower(), b.name:lower()
        if aName == bName then return a.key < b.key end
        return aName < bName
    end)
    for _, proc in ipairs(custom) do list[#list + 1] = proc end
    return list
end

function ProcAlerts.Matches(proc, spellID, name)
    if canAccess(spellID) and type(spellID) == "number" then
        if proc.id == spellID then return true end
        for _, id in ipairs(proc.ids or {}) do
            if id == spellID then return true end
        end
    end
    if not canAccess(name) or type(name) ~= "string" or proc.id then return false end
    name = name:lower()
    return name == proc.name:lower() or (proc.alias and name == proc.alias:lower()) or false
end

function ProcAlerts.Countdown(remaining)
    if not remaining or remaining <= 0 then return "" end
    if remaining < 5 then return ("%.1f"):format(math.max(0.1, remaining)) end
    return ("%d"):format(math.ceil(remaining - 0.000001))
end

local function readAura(index)
    if C_UnitAuras and C_UnitAuras.GetAuraDataByIndex then
        return pcall(C_UnitAuras.GetAuraDataByIndex, "player", index, "HELPFUL")
    end
    if UnitBuff then
        local ok, name, _, applications, _, duration, expirationTime, _, _, _, spellId =
            pcall(UnitBuff, "player", index)
        if not ok or not canAccess(name) then return false end
        if name then
            return true, { name = name, applications = applications, duration = duration,
                expirationTime = expirationTime, spellId = spellId }
        end
    end
    return true
end

local function auraField(value, kind)
    if canAccess(value) and type(value) == kind then return value end
end

local function normalizeAura(aura)
    local duration = auraField(aura.duration, "number")
    local expires = auraField(aura.expirationTime, "number")
    return {
        spellId = auraField(aura.spellId, "number"), name = auraField(aura.name, "string"),
        applications = auraField(aura.applications, "number"),
        expires = (not duration or duration > 0) and expires and expires > 0 and expires or nil,
    }
end

local function accessibleTable(value)
    if type(value) ~= "table" then return false end
    if canaccesstable then return canaccesstable(value) end
    return canAccess(value)
end

local function readAuraFields(aura)
    if not accessibleTable(aura) then return end
    local ok, fields = pcall(normalizeAura, aura)
    if ok then return fields end
end

local function queryProc(proc)
    local api = C_UnitAuras
    if not api then return end
    local function query(get, ...)
        if not get then return end
        local ok, aura = pcall(get, ...)
        if ok and type(aura) == "table" then
            local fields = readAuraFields(aura) or {}
            fields.name = fields.name or proc.name
            return fields
        end
    end
    if proc.id then return query(api.GetPlayerAuraBySpellID, proc.id) end
    for _, id in ipairs(proc.ids or {}) do
        local aura = query(api.GetPlayerAuraBySpellID, id)
        if aura then return aura end
    end
    local aura = query(api.GetAuraDataBySpellName, "player", proc.name, "HELPFUL")
    if aura or not proc.alias then return aura end
    return query(api.GetAuraDataBySpellName, "player", proc.alias, "HELPFUL")
end

local function label(parent, template, value)
    local font = ns.CreateFontString(parent, template)
    font:SetText(value or "")
    return font
end

local function backdrop(frame, r, g, b)
    local color = frame:CreateTexture(nil, "BACKGROUND")
    color:SetAllPoints()
    color:SetColorTexture(r, g, b, 0.98)
end

local function placeAnchor()
    if not anchor then return end
    local pos = settings.position
    anchor:ClearAllPoints()
    anchor:SetScale(settings.scale)
    anchor:SetAlpha(settings.alpha)
    anchor:SetPoint(pos.point, _G.UIParent, points[pos.relativePoint] and pos.relativePoint or pos.point,
        tonumber(pos.x) or 0, tonumber(pos.y) or 0)
    anchor:EnableMouse(not settings.locked)
end

local function buildAnchor()
    anchor = CreateFrame("Frame", "BlipKitProcAlertsAnchor", _G.UIParent)
    anchor:SetClampedToScreen(true)
    anchor:SetMovable(true)
    anchor:RegisterForDrag("LeftButton")
    anchor:SetScript("OnDragStart", function(self)
        if not settings.locked then self:StartMoving() end
    end)
    anchor:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local point, _, relativePoint, x, y = self:GetPoint()
        settings.position = { point = point, relativePoint = relativePoint, x = x, y = y }
    end)
    placeholder = label(anchor, "GameFontNormal", "Drag to move Proc Alerts")
    placeholder:SetPoint("CENTER")
    placeAnchor()
end

local function cardAt(index)
    if cards[index] then return cards[index] end
    local card = CreateFrame("Frame", nil, anchor)
    card:SetSize(arcWidth, arcHeight)
    card:SetPoint("TOP", anchor, "TOP", 0, -(index - 1) * arcHeight)
    card.arc = card:CreateTexture(nil, "ARTWORK")
    card.arc:SetPoint("TOPLEFT")
    card.arc:SetPoint("BOTTOMRIGHT", 0, 18)
    card.arc:SetBlendMode("ADD")
    card.timer = label(card, "NumberFontNormalLarge")
    ns.SetFont(card.timer, 30, "OUTLINE")
    card.timer:SetPoint("CENTER", card.arc)
    card.stack = label(card, "NumberFontNormal")
    card.stack:SetPoint("LEFT", card.timer, "RIGHT", 8, 0)
    card.name = label(card, "GameFontNormalSmall")
    card.name:SetPoint("BOTTOMLEFT", 2, 2)
    card.name:SetPoint("BOTTOMRIGHT", -2, 2)
    card.name:SetWordWrap(false)
    cards[index] = card
    return card
end

local function paint(card, proc, aura, now)
    local options = settings.procs[proc.key]
    local remaining = aura.expires and aura.expires - now
    local text = settings.showCountdown and options.countdown and ProcAlerts.Countdown(remaining) or ""
    local urgent = text ~= "" and remaining <= 3
    local red = urgent and remaining <= 1
    card.timer:SetText(text)
    card.timer:SetTextColor(1, red and 0.25 or urgent and 0.65 or 1, urgent and 0.18 or 1)
    card.stack:SetText((aura.applications or 0) > 1 and tostring(aura.applications) or "")
    card.name:SetText(settings.showLabel and (aura.name or proc.name) or "")
    local arc = proc.arc or defaultArc
    if card.style ~= arc then
        card.style = arc
        card.arc:SetTexture(arc[1])
        card.arc:SetVertexColor(arc[2], arc[3], arc[4])
    end
    card.arc:SetAlpha(0.78 + 0.22 * math.sin(now * (proc.emphasized and 6 or 4)))
    card:Show()
end

local watched = {}

local function allowed()
    return not settings.combatOnly or inCombat
end

local function render(now)
    if not ns.IsEnabled("procs") then return end
    if preview and preview.expires <= now then preview = nil end
    local count = 0
    local visible = allowed()
    for _, proc in ipairs(watched) do
        local aura = active[proc.key]
        if aura and aura.expires and aura.expires <= now then
            aura = overlayActive[proc.key]
            active[proc.key] = aura
        end
        if proc.emphasized and preview then
            aura = preview
        elseif not visible then
            aura = nil
        end
        if aura then
            if not anchor then buildAnchor() end
            count = count + 1
            paint(cardAt(count), proc, aura, now)
        end
    end
    if count == 0 and not settings.locked and not anchor then buildAnchor() end
    if not anchor then return end
    anchor:SetFrameStrata((preview or not settings.locked) and "FULLSCREEN_DIALOG" or "HIGH")
    anchor:SetScript("OnUpdate", count > 0 and tick or nil)
    for index = count + 1, #cards do cards[index]:Hide() end
    if count == 0 and settings.locked then
        anchor:Hide()
    else
        placeholder:SetShown(count == 0)
        anchor:SetSize(count > 0 and arcWidth or 186, count > 0 and count * arcHeight or 30)
        anchor:Show()
    end
end

local function fresh(aura, now)
    return aura and (not aura.expires or aura.expires > now)
end

local function matchAura(current, raw, now)
    local aura = readAuraFields(raw)
    if not fresh(aura, now) then return end
    for _, proc in ipairs(watched) do
        if settings.procs[proc.key].enabled and not current[proc.key]
            and ProcAlerts.Matches(proc, aura.spellId, aura.name) then
            current[proc.key] = aura
        end
    end
end

local function matchAddedAuras(current, updateInfo, now)
    local added = updateInfo.addedAuras
    if not accessibleTable(added) then return end
    for _, raw in ipairs(added) do matchAura(current, raw, now) end
end

local function refresh(sound, updateInfo)
    if not settings or not ns.IsEnabled("procs") then return end
    local current, now = {}, GetTime()
    for index = 1, 255 do
        local ok, raw = readAura(index)
        if not ok or type(raw) == "nil" then break end
        matchAura(current, raw, now)
    end
    if accessibleTable(updateInfo) then pcall(matchAddedAuras, current, updateInfo, now) end
    for _, proc in ipairs(watched) do
        if settings.procs[proc.key].enabled and not current[proc.key] then
            local aura = queryProc(proc)
            current[proc.key] = fresh(aura, now) and aura or overlayActive[proc.key]
        end
    end
    if sound and allowed() and settings.playSound and PlaySound then
        for key in pairs(current) do
            local previous = active[key]
            if settings.procs[key].sound and (not previous or (previous.expires and previous.expires <= now)) then
                PlaySound(SOUNDKIT and SOUNDKIT.RAID_WARNING or 8959)
                break
            end
        end
    end
    active = current
    render(now)
end

local function updateDisplay()
    placeAnchor()
    refresh(false)
end

tick = function(self, elapsed)
    self.elapsed = (self.elapsed or 0) + elapsed
    if self.elapsed < 0.05 then return end
    self.elapsed = 0
    render(GetTime())
end

local function modernSpellName(spellID)
    local info = C_Spell.GetSpellInfo(spellID)
    if accessibleTable(info) then return auraField(info.name, "string") end
end

local function spellName(spellID)
    if C_Spell and C_Spell.GetSpellInfo then
        local ok, name = pcall(modernSpellName, spellID)
        if ok and name then return name end
    end
    if GetSpellInfo then
        local ok, name = pcall(GetSpellInfo, spellID)
        if ok then return auraField(name, "string") end
    end
end

ns.OnEvent("UNIT_AURA", function(_, unit, updateInfo)
    if not canAccess(unit) or unit == "player" then refresh(true, updateInfo) end
end)
ns.OnEvent("SPELL_ACTIVATION_OVERLAY_SHOW", function(_, spellID)
    if not settings or not ns.IsEnabled("procs") or not auraField(spellID, "number") then return end
    local name, shownAt = spellName(spellID), GetTime()
    local matched
    for _, proc in ipairs(watched) do
        if settings.procs[proc.key].enabled and ProcAlerts.Matches(proc, spellID, name) then
            overlayActive[proc.key] = { name = proc.name, spellId = spellID, shownAt = shownAt }
            matched = true
        end
    end
    if matched then refresh(true) end
end)
ns.OnEvent("SPELL_ACTIVATION_OVERLAY_HIDE", function(_, spellID)
    if not canAccess(spellID) then return end
    local matched
    for key, aura in pairs(overlayActive) do
        if spellID == nil or aura.spellId == spellID then
            overlayActive[key] = nil
            matched = true
        end
    end
    if matched then refresh(false) end
end)
ns.OnEvent("PLAYER_ENTERING_WORLD", function()
    inCombat = UnitAffectingCombat("player")
    refresh(false)
end)
ns.OnEvent("PLAYER_REGEN_DISABLED", function()
    inCombat = true
    refresh(false)
end)
ns.OnEvent("PLAYER_REGEN_ENABLED", function()
    inCombat = false
    refresh(false)
end)

local window
local views = {}
local help = "procs [test|lock|unlock|reset|add <name/id>|remove <name/id>]"

local function previewAlert()
    preview = { expires = GetTime() + 6, name = presets[1].name }
    render(GetTime())
end

local function changed()
    watched = orderedProcs()
    updateDisplay()
    for _, view in ipairs(views) do view.refresh() end
end

local function reset()
    for key in pairs(defaults) do settings[key] = nil end
    settings.procs, settings.position, preview = nil, nil, nil
    overlayActive = {}
    init(settings)
    for _, view in ipairs(views) do view.scroll:SetVerticalScroll(0) end
    changed()
end

local function setLocked(locked)
    settings.locked = locked
    changed()
end

local function changeWatch(value, add)
    if value == "" then
        print("Usage: /bk procs " .. (add and "add" or "remove") .. " <spell name/id>")
        return
    end
    local id = tonumber(value)
    if id and (not value:match("^%d+$") or id < 1 or id > 2147483647) then
        print("Enter a positive spell ID or a spell name.")
        return
    end
    local name = not id and value or nil
    for _, preset in ipairs(presets) do
        if ProcAlerts.Matches(preset, id, name) then
            print("Use the Proc Alerts settings to change the " .. preset.name .. " preset.")
            return
        end
    end
    local key = id and ("id:" .. id) or ("name:" .. value:lower())
    if add then
        if settings.procs[key] then
            print("Already watching " .. value .. ".")
            return
        end
        if id then name = spellName(id) or ("Spell " .. id) end
        settings.procs[key] = { key = key, id = id, name = name, enabled = true, countdown = true, sound = true }
    else
        if not settings.procs[key] then
            print("No custom proc named " .. value .. ". Remove an ID-based entry by its ID.")
            return
        end
        settings.procs[key] = nil
    end
    changed()
    print((add and "Watching " or "Removed ") .. value .. ".")
    return true
end

local function button(parent, width, value, click)
    local control = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    control:SetSize(width, 24)
    control:SetText(value)
    if control.GetFontString then ns.SetFont(control:GetFontString()) end
    control:SetScript("OnClick", click)
    return control
end

local function toggle(parent, name, click)
    local control = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
    control:SetSize(24, 24)
    control:SetScript("OnClick", function(self) click(not not self:GetChecked()) end)
    if name then
        local text = label(control, "GameFontHighlightSmall", name)
        text:SetPoint("LEFT", control, "RIGHT", 2, 0)
        control:SetHitRectInsets(0, -text:GetStringWidth() - 2, 0, 0)
    end
    return control
end

function ProcAlerts.BuildSettings(parent, skin)
    local scroll, content
    local rows, controls = {}, {}
    local button = skin and skin.button or button
    local toggle = skin and skin.toggle or toggle
    local compact = skin and 14 or 0
    local function rowAt(index)
        if rows[index] then return rows[index] end
        local row = CreateFrame("Frame", nil, content)
        row:SetSize(500, 28)
        row:SetPoint("TOPLEFT", 0, -(index - 1) * 28)
        if index % 2 == 0 then backdrop(row, 0.09, 0.11, 0.15) end
        row.name = label(row, "GameFontHighlightSmall")
        row.name:SetPoint("LEFT", 8, 0)
        row.name:SetWidth(184)
        row.name:SetJustifyH("LEFT")
        row.name:SetWordWrap(false)
        for i, key in ipairs({ "enabled", "countdown", "sound" }) do
            row[key] = toggle(row, nil, function(checked)
                settings.procs[row.proc.key][key] = checked
                changed()
            end)
            row[key]:SetPoint("LEFT", 201 + (i - 1) * 78, 0)
        end
        row.remove = button(row, 70, "Remove", function()
            changeWatch(row.proc.id and tostring(row.proc.id) or row.proc.name, false)
        end)
        row.remove:SetPoint("RIGHT", -6, 0)
        rows[index] = row
        return row
    end

    local function updateOptions()
        controls.scale:SetText(("Scale: %.0f%%"):format(settings.scale * 100))
        controls.alpha:SetText(("Opacity: %.0f%%"):format(settings.alpha * 100))
        for _, key in ipairs({ "showCountdown", "showLabel", "playSound", "combatOnly" }) do
            controls[key]:SetChecked(settings[key])
        end
        controls.lock:SetText(settings.locked and "Unlock Position" or "Lock Position")
        for index, proc in ipairs(watched) do
            local row, options = rowAt(index), settings.procs[proc.key]
            row.proc = proc
            row.name:SetText(proc.id and ("%s (%d)"):format(proc.name, proc.id) or proc.name)
            for _, key in ipairs({ "enabled", "countdown", "sound" }) do row[key]:SetChecked(options[key]) end
            row.remove:SetShown(options.key ~= nil)
            row:Show()
        end
        for index = #watched + 1, #rows do rows[index]:Hide() end
        content:SetHeight(math.max(1, #watched * 28))
    end

    local function adjuster(key, x, minimum, maximum)
        local function adjust(delta)
            settings[key] = clamp(settings[key] + delta, minimum, maximum)
            changed()
        end
        button(parent, 24, "-", function() adjust(-0.1) end):SetPoint("TOPLEFT", x, -48)
        controls[key] = label(parent, "GameFontHighlight")
        controls[key]:SetPoint("TOPLEFT", x + 29, -55)
        button(parent, 24, "+", function() adjust(0.1) end):SetPoint("TOPLEFT", x + 126, -48)
    end
    adjuster("scale", 20, 0.5, 2)
    adjuster("alpha", 200, 0.2, 1)
    controls.lock = button(parent, 136, "", function() setLocked(not settings.locked) end)
    controls.lock:SetPoint("TOPLEFT", 404, -48)

    local function option(key, title, x)
        controls[key] = toggle(parent, title, function(checked)
            settings[key] = checked
            changed()
        end)
        controls[key]:SetPoint("TOPLEFT", x, -82)
    end
    option("showCountdown", "Show Countdown", 20)
    option("showLabel", "Show Label", 166)
    option("playSound", "Play Sound", 288)
    option("combatOnly", "Combat Only", 410)
    button(parent, 120, "Test Preview", previewAlert):SetPoint("TOPLEFT", 20, -116)
    button(parent, 120, "Reset Defaults", reset):SetPoint("TOPLEFT", 150, -116)

    label(parent, "GameFontNormalSmall", "Watched proc"):SetPoint("TOPLEFT", 28, -160 + compact)
    label(parent, "GameFontNormalSmall", "Enabled"):SetPoint("TOPLEFT", 209, -160 + compact)
    label(parent, "GameFontNormalSmall", "Countdown"):SetPoint("TOPLEFT", 281, -160 + compact)
    label(parent, "GameFontNormalSmall", "Sound"):SetPoint("TOPLEFT", 371, -160 + compact)
    scroll = CreateFrame("ScrollFrame", nil, parent, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", 20, -177 + compact)
    scroll:SetPoint("BOTTOMRIGHT", -40, skin and 65 or 70)
    backdrop(scroll, 0.055, 0.07, 0.095)
    content = CreateFrame("Frame", nil, scroll)
    content:SetSize(500, 1)
    scroll:SetScrollChild(content)

    label(parent, "GameFontHighlightSmall", "Spell name or ID"):SetPoint("BOTTOMLEFT", 20, 47)
    local input = skin and skin.input(parent) or CreateFrame("EditBox", nil, parent, "InputBoxTemplate")
    if not skin then ns.SetFont(input) end
    input:SetPoint("BOTTOMLEFT", 26, 18)
    input:SetSize(285, 26)
    input:SetAutoFocus(false)
    local function add()
        if changeWatch(input:GetText():match("^%s*(.-)%s*$"), true) then input:SetText("") end
        input:ClearFocus()
    end
    input:SetScript("OnEnterPressed", add)
    input:SetScript("OnEscapePressed", input.ClearFocus)
    button(parent, 70, "Add", add):SetPoint("LEFT", input, "RIGHT", 12, 0)
    views[#views + 1] = { refresh = updateOptions, scroll = scroll }
    updateOptions()
end

local function buildWindow()
    window = CreateFrame("Frame", "BlipKitProcAlerts", _G.UIParent, "BackdropTemplate")
    window:SetSize(560, 428)
    window:SetPoint("TOP", _G.UIParent, "CENTER", 0, 64)
    window:SetFrameStrata("DIALOG")
    window:SetClampedToScreen(true)
    window:SetMovable(true)
    window:EnableMouse(true)
    window:SetBackdrop(border)
    window:SetBackdropBorderColor(0.49, 0.57, 0.67)
    backdrop(window, 0.07, 0.09, 0.12)
    table.insert(_G.UISpecialFrames, window:GetName())

    local header = CreateFrame("Frame", nil, window)
    header:SetPoint("TOPLEFT", 12, -8)
    header:SetPoint("TOPRIGHT", -38, -8)
    header:SetHeight(32)
    header:EnableMouse(true)
    header:RegisterForDrag("LeftButton")
    header:SetScript("OnDragStart", function() window:StartMoving() end)
    header:SetScript("OnDragStop", function() window:StopMovingOrSizing() end)
    label(header, "GameFontNormalLarge", "Proc Alerts"):SetPoint("LEFT", 8, 0)
    local close = CreateFrame("Button", nil, window, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", -4, -4)

    ProcAlerts.BuildSettings(window)
end

function ProcAlerts.OpenSettings()
    if not window then buildWindow() end
    window:Show()
end

local function command(args)
    local action, value = args:match("^(%S*)%s*(.-)%s*$")
    action = action:lower()
    if action == "" then
        if window and window:IsShown() then
            window:Hide()
            return
        end
        ProcAlerts.OpenSettings()
    elseif action == "add" or action == "remove" then
        changeWatch(value, action == "add")
    elseif value ~= "" then
        print("Usage: /bk " .. help)
    elseif action == "test" then
        previewAlert()
    elseif action == "lock" or action == "unlock" then
        setLocked(action == "lock")
        print(settings.locked and "Proc Alerts position locked." or "Drag the Proc Alerts anchor to move it.")
    elseif action == "reset" then
        reset()
        print("Proc Alerts settings reset.")
    else
        print("Usage: /bk " .. help)
    end
end

ns.RegisterModule("procs", {
    name = "Proc Alerts",
    init = function(saved)
        init(saved)
        watched = orderedProcs()
    end,
    setEnabled = function(enabled)
        if enabled then
            inCombat = UnitAffectingCombat("player")
            refresh(false)
        else
            active, overlayActive, preview = {}, {}, nil
            if anchor then anchor:Hide() end
            if window then window:Hide() end
        end
    end,
    status = function()
        print(("Proc Alerts: %s (%d watched)"):format(ns.IsEnabled("procs") and "enabled" or "disabled", #watched))
    end,
    help = help,
    commands = { procs = command, proc = command },
})
