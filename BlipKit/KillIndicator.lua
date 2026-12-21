-- StatusBar projection adapted from DoesItDie by Joe Greive (MIT; see DoesItDie-LICENSE.txt).
local _, ns = ...
local id, dots, bite = "killindicator", ns.KillIndicatorDots, ns.KillIndicatorBite
local settings
local plates, active, overlays, deferredHides = {}, {}, {}, {}
local queued, tickTimer
local white = "Interface\\Buttons\\WHITE8X8"
local skullSize, skullBarWidth = 16, 10000

local function isSecret(value)
    return not ns.CanAccess(value)
end

local function read(api, ...)
    local ok, value = pcall(api, ...)
    if ok and not isSecret(value) then return value end
end

local function visibleHealth(frame)
    if read(frame.IsVisible, frame) then return frame.Health end
end

local function shownPlateHealth(child, base)
    local plate, health = child.nameplate, child.health
    if not isSecret(plate) and plate == base and not isSecret(health) and health
        and read(child.IsShown, child) then return health end
end

local function isUnit(unit)
    return not isSecret(unit) and type(unit) == "string"
end

local function locked(frame)
    return InCombatLockdown() and frame.IsProtected and frame:IsProtected()
end

local function targetBar()
    local eui = _G.EllesmereUIUnitFrames_Target
    local health = not isSecret(eui) and eui and read(visibleHealth, eui)
    if health then return health end
    local target = _G.TargetFrame
    local content = target and target.TargetFrameContent
    local main = content and content.TargetFrameContentMain
    local bars = main and main.HealthBarsContainer
    return bars and bars.HealthBar or _G.TargetFrameHealthBar
end

local function plateBar(unit)
    local base = C_NamePlate and read(C_NamePlate.GetNamePlateForUnit, unit)
    if not base or base:IsForbidden() then return end
    if _G.EllesmereNameplates_NS or _G.EllesmereUI then
        for _, child in ipairs({ base:GetChildren() }) do
            local health = not isSecret(child) and read(shownPlateHealth, child, base)
            if health then return health end
        end
    end
    local frame = base.UnitFrame
    return frame and (frame.healthBar or frame.HealthBarsContainer and frame.HealthBarsContainer.healthBar)
end

local function detach(unit)
    local overlay = active[unit]
    if not overlay then return end
    overlay.unit, active[unit] = nil, nil
    local root = overlay.root
    if locked(root) then
        root:SetAlpha(0)
        deferredHides[root] = true
    else
        pcall(root.Hide, root)
    end
    if overlay.biteHost and overlay.biteHost ~= root then overlay.biteHost:Hide() end
end

local function projection(parent, r, g, b, a)
    local bar = CreateFrame("StatusBar", nil, parent)
    bar:SetStatusBarTexture(white)
    bar:SetStatusBarColor(r, g, b, a)
    return bar
end

local function lethalWindow(root, anchor, relative, x)
    local window = CreateFrame("Frame", nil, root)
    window:SetSize(skullSize, skullSize)
    window:SetPoint("LEFT", anchor, relative, x, 0)
    window:SetClipsChildren(true)
    local lethal = projection(window, 0, 0, 0, 0)
    lethal:SetSize(skullBarWidth, skullSize)
    lethal:SetPoint("RIGHT", window, "RIGHT")
    local skull = lethal:CreateTexture(nil, "OVERLAY")
    skull:SetSize(skullSize, skullSize)
    skull:SetTexture("Interface\\TargetingFrame\\UI-TargetingFrame-Skull")
    skull:SetPoint("RIGHT", lethal:GetStatusBarTexture(), "RIGHT")
    return window, lethal
end

local function drawLethal(window, lethal, health, total)
    local secretHealth = isSecret(health)
    -- One full HP short must move the whole icon outside the clip, even on high-HP mobs.
    lethal:SetWidth(secretHealth and math.max(skullBarWidth, 2 * skullSize * (total + 1)) or skullBarWidth)
    lethal:SetMinMaxValues(0, health)
    lethal:SetValue(total)
    window:SetShown(secretHealth or total >= health)
end

local schedule
local function getOverlay(bar)
    if overlays[bar] then return overlays[bar] end
    local root = CreateFrame("Frame", nil, bar)
    root:Hide()
    root:SetAllPoints(bar)
    local clip = CreateFrame("Frame", nil, root)
    clip:SetAllPoints(root)
    clip:SetClipsChildren(true)
    local current = projection(clip, 0, 0, 0, 0)
    current:SetAllPoints(clip)
    local damage = projection(clip, 1, 0.44, 0.15, 0.8)
    local segment = root:CreateTexture(nil, "OVERLAY")
    segment:SetColorTexture(1, 0.44, 0.15, 0.8)

    -- The icon rides the end of a long StatusBar so the client can clip it using secret HP.
    local window, lethal = lethalWindow(root, root, "RIGHT", 4)

    local overlay = {
        root = root, clip = clip, current = current, damage = damage, segment = segment, window = window, lethal = lethal,
    }
    overlays[bar] = overlay
    bar:HookScript("OnSizeChanged", function()
        if overlay.unit then schedule() end
    end)
    return overlay
end

local function setLayer(w, bar)
    local strata, level = bar:GetFrameStrata(), bar:GetFrameLevel()
    if isSecret(strata) then strata = "HIGH" end
    local minimum = isSecret(level) and 50 or level + 1
    for _, child in ipairs({ bar:GetChildren() }) do
        if isSecret(child) then
            minimum = math.max(minimum, 50)
        elseif child ~= w.root then
            local childStrata = child:GetFrameStrata()
            if isSecret(childStrata) then
                minimum = math.max(minimum, 50)
            elseif childStrata == strata then
                local childLevel = child:GetFrameLevel()
                minimum = math.max(minimum, isSecret(childLevel) and 50 or childLevel + 1)
            end
        end
    end
    w.root:SetFrameStrata(strata)
    w.root:SetFrameLevel(minimum)
    w.clip:SetFrameLevel(minimum + 1)
    w.current:SetFrameLevel(minimum + 2)
    w.damage:SetFrameLevel(minimum + 3)
    w.window:SetFrameLevel(minimum + 4)
    w.lethal:SetFrameLevel(minimum + 5)
    if w.biteWindow then
        if w.biteHost ~= w.root then
            w.biteHost:SetFrameStrata(strata)
            w.biteHost:SetFrameLevel(minimum + 4)
        end
        w.biteWindow:SetFrameLevel(minimum + 5)
        w.biteLethal:SetFrameLevel(minimum + 6)
    end
end

local function draw(w, bar, unit, total)
    local health, maximum = UnitHealth(unit), UnitHealthMax(unit)
    local secretHealth, secretMax = isSecret(health), isSecret(maximum)
    if (not secretHealth and (type(health) ~= "number" or health <= 0))
        or (not secretMax and (type(maximum) ~= "number" or maximum <= 0)) then return false end
    local orientation, reversed = bar:GetOrientation(), bar:GetReverseFill()
    if isSecret(orientation) or isSecret(reversed) then return false end
    local vertical = orientation == "VERTICAL"
    local getSize = vertical and bar.GetHeight or bar.GetWidth
    local size = getSize(bar)
    local hasRect = not isSecret(size) and type(size) == "number" and size > 0
    if not hasRect then size = getSize(bar, true) end
    local hasSize = not isSecret(size) and type(size) == "number" and size > 0
    local current, damage = w.current, w.damage
    current:SetMinMaxValues(0, maximum)
    current:SetValue(health)
    current:SetOrientation(orientation)
    current:SetReverseFill(reversed)
    damage:ClearAllPoints()
    damage:SetOrientation(orientation)
    local fill = current:GetStatusBarTexture()
    if hasSize then
        if vertical then
            local left, right = reversed and "BOTTOMLEFT" or "TOPLEFT", reversed and "BOTTOMRIGHT" or "TOPRIGHT"
            damage:SetPoint(left, fill, left)
            damage:SetPoint(right, fill, right)
            damage:SetHeight(size)
        else
            local top, bottom = reversed and "TOPLEFT" or "TOPRIGHT", reversed and "BOTTOMLEFT" or "BOTTOMRIGHT"
            damage:SetPoint(top, fill, top)
            damage:SetPoint(bottom, fill, bottom)
            damage:SetWidth(size)
        end
        damage:SetReverseFill(not reversed)
    end
    damage:SetMinMaxValues(0, maximum)
    damage:SetValue(total)
    local readable = not secretHealth and not secretMax and hasRect
    damage:SetShown(hasSize and not readable)
    w.segment:SetShown(readable)
    if readable then
        local start = math.max(0, math.min(1, (health - total) / maximum)) * size
        local finish = math.min(1, health / maximum) * size
        local low, high = start, finish
        if reversed then low, high = size - finish, size - start end
        w.segment:ClearAllPoints()
        if vertical then
            w.segment:SetPoint("BOTTOMLEFT", w.root, "BOTTOMLEFT", 0, low)
            w.segment:SetPoint("TOPRIGHT", w.root, "BOTTOMRIGHT", 0, high)
        else
            w.segment:SetPoint("BOTTOMLEFT", w.root, "BOTTOMLEFT", low, 0)
            w.segment:SetPoint("TOPRIGHT", w.root, "TOPLEFT", high, 0)
        end
    end
    drawLethal(w.window, w.lethal, health, total)
    return true
end

local function drawBite(w, bar, unit, amount, lowEnergy)
    if amount == nil then
        if w.biteHost and w.biteHost ~= w.root then
            w.biteHost:Hide()
        elseif w.biteLabel then
            w.biteLabel:Hide()
            w.biteWindow:Hide()
        end
        return
    end
    if not w.biteLabel then
        local host = w.root
        local parent = read(bar.GetParent, bar)
        if parent and read(parent.DoesClipChildren, parent) then
            host = CreateFrame("Frame", nil, parent:GetParent())
            host:Hide()
            host:SetAllPoints(bar)
        end
        local label = host:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        label:SetPoint("BOTTOM", host, "TOP", 0, 16)
        w.biteHost = host
        w.biteLabel = label
        w.biteWindow, w.biteLethal = lethalWindow(host, label, "RIGHT", 3)
    end
    w.biteLabel:SetFormattedText("Bite: %d", amount)
    w.biteLabel:Show()
    local health = UnitHealth(unit)
    if amount > 0 and not lowEnergy and (isSecret(health) or type(health) == "number" and health > 0) then
        drawLethal(w.biteWindow, w.biteLethal, health, amount)
    else
        w.biteWindow:Hide()
    end
    if w.biteHost ~= w.root then w.biteHost:Show() end
end

local function refresh(unit, now, amount, lowEnergy)
    local total = dots.total(unit, now)
    if total <= 0 and amount == nil then detach(unit); return end
    local attackable, enemy, dead = UnitCanAttack("player", unit), UnitIsEnemy("player", unit), UnitIsDeadOrGhost(unit)
    if isSecret(attackable) or not attackable or isSecret(enemy) or not enemy or (not isSecret(dead) and dead) then
        detach(unit)
        return
    end
    local bar
    if unit == "target" then bar = targetBar() else bar = plateBar(unit) end
    if isSecret(bar) or not bar or bar:IsForbidden() then detach(unit); return end
    local w = overlays[bar]
    if not w then
        if locked(bar) then detach(unit); return end
        w = getOverlay(bar)
    end
    if locked(w.root) then detach(unit); return end
    if deferredHides[w.root] then
        w.root:SetAlpha(1)
        deferredHides[w.root] = nil
    end
    if active[unit] ~= w then
        detach(unit)
        if w.unit then detach(w.unit) end
        active[unit], w.unit = w, unit
    end
    local hasDot = total > 0 and draw(w, bar, unit, total)
    if not hasDot then
        w.clip:Hide()
        w.segment:Hide()
        w.window:Hide()
    else
        w.clip:Show()
    end
    if not hasDot and amount == nil then detach(unit); return end
    drawBite(w, bar, unit, amount, lowEnergy)
    setLayer(w, bar)
    w.root:Show()
end

local function refreshSafely(unit, now, amount, lowEnergy)
    if not pcall(refresh, unit, now, amount, lowEnergy) then detach(unit) end
end

local function refreshAll()
    if not ns.IsEnabled(id) then return end
    local now = GetTime()
    local nextAt = dots.nextUpdate(now)
    local amount, lowEnergy
    if settings.bite then amount, lowEnergy = bite.estimate() end
    local targetPlate = amount and C_NamePlate and read(C_NamePlate.GetNamePlateForUnit, "target")
    refreshSafely("target", now, amount, lowEnergy)
    for unit in pairs(plates) do
        local matches = amount ~= nil and (targetPlate
            and read(C_NamePlate.GetNamePlateForUnit, unit) == targetPlate or not targetPlate and read(UnitIsUnit, unit, "target"))
        refreshSafely(unit, now, matches and amount or nil, lowEnergy)
    end
    if tickTimer then tickTimer:Cancel(); tickTimer = nil end
    if nextAt then
        tickTimer = C_Timer.NewTimer(math.max(0.01, nextAt - now), function()
            tickTimer = nil
            schedule()
        end)
    end
end

schedule = function()
    if queued or not ns.IsEnabled(id) then return end
    queued = true
    C_Timer.After(0, function()
        queued = false
        refreshAll()
    end)
end

local function sync(unit)
    if isUnit(unit) and ns.IsEnabled(id) and (unit == "target" or plates[unit]) then
        dots.sync(unit)
        schedule()
    end
end

ns.RegisterModule(id, {
    name = "Kill Indicator",
    init = function(data)
        settings = data
        bite.init(data)
        dots.init(data)
        data.threshold = nil
        if data.bite == nil then data.bite = true end
    end,
    setEnabled = function(enabled)
        if enabled then
            sync("target")
            for unit in pairs(plates) do sync(unit) end
        else
            dots.reset()
            bite.cancelFight()
            bite.resetPoints()
            if tickTimer then tickTimer:Cancel(); tickTimer = nil end
            for unit in pairs(active) do detach(unit) end
        end
    end,
})

function ns.KillIndicatorBite.setEnabled(enabled)
    settings.bite = enabled
    schedule()
end

ns.OnEvent("NAME_PLATE_UNIT_ADDED", function(_, unit)
    if not isUnit(unit) then return end
    detach(unit)
    dots.remove(unit)
    plates[unit] = true
    sync(unit)
end)
ns.OnEvent("NAME_PLATE_UNIT_REMOVED", function(_, unit)
    if not isUnit(unit) then return end
    plates[unit] = nil
    detach(unit)
    dots.remove(unit)
end)
ns.OnEvent("PLAYER_ENTERING_WORLD", function()
    dots.reset()
    bite.resetPoints()
    bite.cancelFight()
    bite.updateRank()
    bite.updateTalents()
    sync("target")
    for unit in pairs(plates) do sync(unit) end
end)
ns.OnEvent("PLAYER_TARGET_CHANGED", function()
    detach("target")
    dots.remove("target")
    bite.resetPoints()
    sync("target")
end)
for _, event in ipairs({ "SPELLS_CHANGED", "SPELL_DATA_LOAD_RESULT", "PLAYER_REGEN_ENABLED" }) do
    ns.OnEvent(event, function()
        bite.updateRank()
        bite.updateTalents()
        schedule()
    end)
end
for _, event in ipairs({ "UNIT_POWER_UPDATE", "UNIT_POWER_FREQUENT" }) do
    ns.OnEvent(event, function(_, unit)
        if isUnit(unit) and unit == "player" then schedule() end
    end)
end
for _, event in ipairs({ "TRAIT_CONFIG_UPDATED", "ACTIVE_TALENT_GROUP_CHANGED" }) do
    ns.OnEvent(event, function()
        bite.updateTalents()
        schedule()
    end)
end
ns.OnEvent("UPDATE_SHAPESHIFT_FORM", function()
    bite.updateStats()
    schedule()
end)
ns.OnEvent("UNIT_ATTACK_POWER", function(_, unit)
    if isUnit(unit) and unit == "player" then
        bite.updateStats()
        schedule()
    end
end)
ns.OnEvent("PLAYER_REGEN_DISABLED", function()
    if ns.IsEnabled(id) then bite.startFight() end
end)
ns.OnEvent("PLAYER_REGEN_ENABLED", function()
    bite.finishFight()
    for root in pairs(deferredHides) do
        if not locked(root) then
            pcall(root.Hide, root)
            pcall(root.SetAlpha, root, 1)
            deferredHides[root] = nil
        end
    end
    schedule()
end)
ns.OnEvent("UNIT_AURA", function(_, unit) sync(unit) end)
ns.OnEvent("UNIT_SPELLCAST_SENT", function(_, unit, name, guid, spell)
    if isUnit(unit) and unit == "player" and ns.IsEnabled(id) then dots.sent(name, guid, spell) end
end)
ns.OnEvent("UNIT_SPELLCAST_SUCCEEDED", function(_, unit, guid, spell)
    if not isUnit(unit) or unit ~= "player" or not ns.IsEnabled(id) then return end
    bite.succeeded(guid, spell)
    dots.cast(guid, spell)
    schedule()
end)
ns.OnEvent("UNIT_COMBAT", function(_, ...)
    if ns.IsEnabled(id) then dots.hit(...); schedule() end
end)
for _, event in ipairs({ "UNIT_HEALTH", "UNIT_MAXHEALTH", "UNIT_FACTION", "UNIT_FLAGS" }) do
    ns.OnEvent(event, function(_, unit)
        if isUnit(unit) and (unit == "target" or plates[unit]) then schedule() end
    end)
end
