-- Quest sparkle enforcement follows Forever Loot Sparkles by conoar (GPL-3.0):
-- https://github.com/svengabr/ForeverLootSparkles
-- Soft-target glints follow Herbs & Ores by N3zr0k (GPL-3.0-or-later):
-- https://github.com/N3zr0k/ForeverLootSparkles_Coloring
local _, ns = ...
local unit = "softinteract"
local questCVar = "outlineModeShowLootEffectWhenDisabled"
local interactCVar = "SoftTargetInteract"
local plateCVar = "SoftTargetNameplateInteract"
local softCVars = {
    SoftTargetIconGameObject = "1",
    SoftTargetIconInteract = "1",
    SoftTargetInteractRange = "60",
    SoftTargetInteractArc = "2",
    SoftTargetInteractOnlyInRange = "0",
}
local watched = { graphicsquality = true, raidgraphicsquality = true }
for _, name in ipairs({ questCVar, interactCVar, plateCVar }) do watched[name:lower()] = true end
for name in pairs(softCVars) do watched[name:lower()] = true end

local ready, fighting, writing, reapply
local fishing
local paused, pauseX, pauseY, resumeAt
local windows, plates = {}, {}
local frame, label, probe, anchor, iconAnchor
local glints, elapsed = {}, 0
local red, green, blue, brightness = 1, 1, 1, 0
local colors = {
    herb = { 0.45, 1, 0.35 },
    ore = { 1, 0.61, 0.31 },
    quest = { 1, 0.86, 0.43 },
    corpse = { 0.66, 0.82, 1 },
    skin = { 0.84, 0.62, 0.43 },
}
local cursorPaths = { GatherHerbs = "herb", Mine = "ore", Quest = "quest", LootAll = "corpse", Skin = "skin" }
local cursorIDs = {}

local function read(api, ...)
    if not api then return end
    local ok, value = pcall(api, ...)
    if ok and ns.CanAccess(value) then return value end
end

local function setCVar(name, value)
    if InCombatLockdown() then return end
    local current = read(C_CVar.GetCVar, name)
    if current == nil or current == value then return end
    writing = true
    pcall(C_CVar.SetCVar, name, value)
    writing = false
end

local function position()
    if not UnitPosition then return end
    local ok, x, y = pcall(UnitPosition, "player")
    if not ok or not ns.CanAccess(x) or not ns.CanAccess(y) then return end
    if type(x) == "number" and type(y) == "number" then return x, y end
end

local function pause(reason)
    if paused ~= reason then
        paused = reason
        pauseX, pauseY = position()
        resumeAt = GetTime() + 3
    end
    setCVar(interactCVar, "0")
end

local function moved()
    local x, y = position()
    if x and pauseX then
        return (x - pauseX)^2 + (y - pauseY)^2 >= 9
    end
    return GetTime() >= resumeAt
end

local function cursor()
    if not SetUnitCursorTexture then return end
    if not probe then probe = UIParent:CreateTexture(); probe:Hide() end
    if not read(SetUnitCursorTexture, probe, unit, nil, true) then return end
    local texture = read(probe.GetTexture, probe)
    local known = cursorIDs[texture]
    if known then return known[1], known[2] end
    local art = read(probe.GetAtlas, probe) or texture
    if type(art) ~= "string" then return end
    art = art:lower()
    local blocked = art:find("unable", 1, true) ~= nil
    if art:find("herb", 1, true) then return "herb", blocked end
    if art:find("mine", 1, true) or art:find("mining", 1, true) then return "ore", blocked end
    if art:find("quest", 1, true) then return "quest", blocked end
    if art:find("lootall", 1, true) then return "corpse", blocked end
    if art:find("skin", 1, true) then return "skin", blocked end
    return nil, blocked
end

local function animate(_, dt)
    elapsed = elapsed + dt
    for index, glint in ipairs(glints) do
        local cycle = (elapsed * (0.67 + index * 0.08) + index / #glints) % 1
        local glow = math.sin(math.pi * cycle)^2 * brightness
        local angle = index * 2.4 + elapsed * 0.25
        local radius = 10 + index * 4
        glint:SetPoint("CENTER", frame, "CENTER", math.cos(angle) * radius, -26 + math.sin(angle) * radius * 0.6 + cycle * 9)
        glint:SetSize(8 + 12 * glow, 8 + 12 * glow)
        glint:SetVertexColor(red, green, blue, glow)
    end
end

local function hide()
    if not anchor then return end
    frame:Hide()
    frame:ClearAllPoints()
    label:ClearAllPoints()
    anchor, iconAnchor = nil, nil
end

local function show(plate, name, category, blocked)
    if not frame then
        frame = CreateFrame("Frame", nil, UIParent)
        frame:SetSize(1, 1)
        frame:SetFrameStrata("MEDIUM")
        label = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        for index = 1, 5 do
            local glint = frame:CreateTexture(nil, "ARTWORK")
            glint:SetTexture("Interface\\Cooldown\\star4")
            glint:SetBlendMode("ADD")
            glints[index] = glint
        end
    end
    local holder = plate.UnitFrame and plate.UnitFrame.SoftTargetFrame
    local icon = holder and holder.Icon
    local above = icon and not (icon.IsForbidden and icon:IsForbidden()) and icon or plate
    if anchor ~= plate or iconAnchor ~= above then
        anchor, iconAnchor = plate, above
        frame:ClearAllPoints()
        frame:SetPoint("CENTER", plate, "CENTER")
        label:ClearAllPoints()
        label:SetPoint("BOTTOM", above, "TOP", 0, 3)
    end
    label:SetText(name or "")
    local color = colors[category]
    if color then
        local inRange = read(UnitIsInInteractRange, unit)
        brightness = inRange == false and 0.30 or 0.95
        if inRange == true and blocked then
            red, green, blue = 0.63, 0.63, 0.63
        else
            red, green, blue = color[1], color[2], color[3]
        end
        animate(frame, 0)
        frame:SetScript("OnUpdate", animate)
    else
        frame:SetScript("OnUpdate", nil)
    end
    for _, glint in ipairs(glints) do glint:SetShown(color ~= nil) end
    frame:Show()
end

local function findPlate()
    if not C_NamePlate then return end
    local getPlate = C_NamePlate.GetNamePlateForUnit
    local plate = read(getPlate, unit)
    if plate then return plate end
    local guid = read(UnitGUID, unit)
    for token in pairs(plates) do
        if read(UnitIsUnit, token, unit) == true or (guid and read(UnitGUID, token) == guid) then
            plate = read(getPlate, token)
            if plate then return plate end
        end
    end
end

local function refresh(enforce)
    if not ready then return end
    local locked = InCombatLockdown()
    if ns.Fishing and ns.Fishing.IsActive() then
        fishing = true
        hide()
        if enforce and not fighting and not locked and not next(windows) then setCVar(questCVar, "1") end
        return
    end
    if fighting or locked then
        hide()
        if not locked and not next(windows) then pause("combat") end
        return
    end
    if next(windows) then hide(); return end
    if fishing then
        fishing, paused, enforce = nil, nil, true
    end
    if enforce then
        setCVar(questCVar, "1")
        for name, value in pairs(softCVars) do setCVar(name, value) end
    end
    if paused == "combat" or (paused == "unit" and moved()) then paused, enforce = nil, true end
    if paused then
        if enforce then setCVar(interactCVar, "0") end
        return
    end
    if enforce then setCVar(interactCVar, "3") end
    local object = read(UnitIsGameObject, unit) == true
    local dead = not object and read(UnitIsDead, unit) == true
    if not object and not dead and read(UnitExists, unit) == true then
        hide()
        setCVar(plateCVar, "0")
        local nonAttackableNPC = read(UnitIsPlayer, unit) == false
            and read(UnitPlayerControlled, unit) ~= true
            and read(UnitCanAttack, "player", unit) == false
        if not nonAttackableNPC then pause("unit") end
        return
    end
    if not object and not dead then
        setCVar(plateCVar, "0")
        hide()
        return
    end
    local category, blocked = cursor()
    if object then
        if category ~= "herb" and category ~= "ore" then
            if read(C_QuestLog and C_QuestLog.UnitIsRelatedToActiveQuest, unit) == true then
                category = "quest"
            elseif category ~= "quest" then
                category = nil
            end
        end
    elseif category ~= "corpse" and category ~= "skin" then
        setCVar(plateCVar, "0")
        hide()
        return
    end
    setCVar(plateCVar, "1")
    local plate = findPlate()
    if not plate or (plate.IsForbidden and plate:IsForbidden()) then hide(); return end
    show(plate, read(UnitName, unit), category, blocked)
end

ns.OnEvent("PLAYER_LOGIN", function()
    for path, category in pairs(cursorPaths) do
        for _, prefix in ipairs({ "", "Unable" }) do
            local file = "Interface\\Cursor\\" .. prefix .. path
            local id = read(GetFileIDFromPath, file) or read(GetFileIDFromPath, file .. ".blp")
            if id and id ~= 0 then cursorIDs[id] = { category, prefix ~= "" } end
        end
    end
    ready = true
    refresh(true)
    C_Timer.After(5, function() refresh(true) end)
    C_Timer.NewTicker(0.12, function() refresh(false) end)
end)
ns.OnEvent("CVAR_UPDATE", function(_, name)
    if not ready or writing or not ns.CanAccess(name) or type(name) ~= "string"
        or not watched[name:lower()] then return end
    if reapply then reapply:Cancel() end
    reapply = C_Timer.NewTimer(1, function()
        reapply = nil
        refresh(true)
    end)
end)
ns.OnEvent("PLAYER_ENTERING_WORLD", function()
    windows, plates = {}, {}
    refresh(true)
end)
ns.OnEvent("PLAYER_REGEN_DISABLED", function()
    fighting = true
    refresh(false)
end)
ns.OnEvent("PLAYER_REGEN_ENABLED", function()
    fighting = false
    refresh(true)
end)
ns.OnEvent("PLAYER_SOFT_INTERACT_CHANGED", function()
    hide()
    if not writing then refresh(false) end
end)
ns.OnEvent("NAME_PLATE_UNIT_ADDED", function(_, token)
    if not ns.CanAccess(token) or type(token) ~= "string" then return end
    plates[token] = true
    if not writing and not anchor then refresh(false) end
end)
ns.OnEvent("NAME_PLATE_UNIT_REMOVED", function(_, token)
    if not ns.CanAccess(token) or type(token) ~= "string" then return end
    plates[token] = nil
    if anchor and anchor == read(C_NamePlate and C_NamePlate.GetNamePlateForUnit, token) then hide() end
end)
ns.OnEvent("PLAYER_INTERACTION_MANAGER_FRAME_SHOW", function(_, kind)
    windows[kind] = true
    hide()
end)
ns.OnEvent("PLAYER_INTERACTION_MANAGER_FRAME_HIDE", function(_, kind)
    windows[kind] = nil
    refresh(true)
end)
