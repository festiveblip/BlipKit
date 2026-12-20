-- StatusBar projection adapted from DoesItDie by Joe Greive (MIT; see DoesItDie-LICENSE.txt).
local _, ns = ...
local id, dots = "killindicator", ns.KillIndicatorDots
local plates, active, overlays = {}, {}, {}
local queued, tickTimer
local white = "Interface\\Buttons\\WHITE8X8"
local skullSize, skullBarWidth = 16, 10000

local function isSecret(value)
    return issecretvalue and issecretvalue(value)
end

local function targetBar()
    local eui = _G.EllesmereUIUnitFrames_Target
    if eui and eui.Health and eui:IsVisible() then return eui.Health end
    local target = _G.TargetFrame
    local content = target and target.TargetFrameContent
    local main = content and content.TargetFrameContentMain
    local bars = main and main.HealthBarsContainer
    return bars and bars.HealthBar or _G.TargetFrameHealthBar
end

local function plateBar(unit)
    local base = C_NamePlate and C_NamePlate.GetNamePlateForUnit(unit)
    if not base or base:IsForbidden() then return end
    if _G.EllesmereNameplates_NS or _G.EllesmereUI then
        for _, child in ipairs({ base:GetChildren() }) do
            if not isSecret(child) and child.nameplate == base and child.health then
                local shown = child:IsShown()
                if not isSecret(shown) and shown then return child.health end
            end
        end
    end
    local frame = base.UnitFrame
    return frame and (frame.healthBar or frame.HealthBarsContainer and frame.HealthBarsContainer.healthBar)
end

local function detach(unit)
    local overlay = active[unit]
    if not overlay then return end
    overlay.root:Hide()
    overlay.unit, active[unit] = nil, nil
end

local function projection(parent, r, g, b, a)
    local bar = CreateFrame("StatusBar", nil, parent)
    bar:SetStatusBarTexture(white)
    bar:SetStatusBarColor(r, g, b, a)
    return bar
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
    local window = CreateFrame("Frame", nil, root)
    window:SetSize(skullSize, skullSize)
    window:SetPoint("LEFT", root, "RIGHT", 4, 0)
    window:SetClipsChildren(true)
    local lethal = projection(window, 0, 0, 0, 0)
    lethal:SetSize(skullBarWidth, skullSize)
    lethal:SetPoint("RIGHT", window, "RIGHT")
    local skull = lethal:CreateTexture(nil, "OVERLAY")
    skull:SetSize(skullSize, skullSize)
    skull:SetTexture("Interface\\TargetingFrame\\UI-TargetingFrame-Skull")
    skull:SetPoint("RIGHT", lethal:GetStatusBarTexture(), "RIGHT")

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
end

local function draw(w, bar, unit, total)
    local health, maximum = UnitHealth(unit), UnitHealthMax(unit)
    local secretHealth, secretMax = isSecret(health), isSecret(maximum)
    if (not secretHealth and health <= 0) or (not secretMax and maximum <= 0) then return false end
    local orientation, reversed = bar:GetOrientation(), bar:GetReverseFill()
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
    -- One full HP short must move the whole icon outside the clip, even on high-HP mobs.
    w.lethal:SetWidth(secretHealth and math.max(skullBarWidth, 2 * skullSize * (total + 1)) or skullBarWidth)
    w.lethal:SetMinMaxValues(0, health)
    w.lethal:SetValue(total)
    w.window:SetShown(secretHealth or total >= health)
    w.root:Show()
    return true
end

local function refresh(unit, now)
    local total = dots.total(unit, now)
    if total <= 0 then detach(unit); return end
    local attackable, enemy, dead = UnitCanAttack("player", unit), UnitIsEnemy("player", unit), UnitIsDeadOrGhost(unit)
    if isSecret(attackable) or not attackable or isSecret(enemy) or not enemy or (not isSecret(dead) and dead) then
        detach(unit)
        return
    end
    local bar
    if unit == "target" then bar = targetBar() else bar = plateBar(unit) end
    if not bar or bar:IsForbidden() then detach(unit); return end
    local w = getOverlay(bar)
    if active[unit] ~= w then
        detach(unit)
        if w.unit then detach(w.unit) end
        active[unit], w.unit = w, unit
    end
    setLayer(w, bar)
    if not draw(w, bar, unit, total) then detach(unit) end
end

local function refreshSafely(unit, now)
    if not pcall(refresh, unit, now) then detach(unit) end
end

local function refreshAll()
    if not ns.IsEnabled(id) then return end
    local now = GetTime()
    local nextAt = dots.nextUpdate(now)
    refreshSafely("target", now)
    for unit in pairs(plates) do refreshSafely(unit, now) end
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
    if ns.IsEnabled(id) and (unit == "target" or plates[unit]) then
        dots.sync(unit)
        schedule()
    end
end

ns.RegisterModule(id, {
    name = "Kill Indicator",
    init = function(data) data.threshold = nil end,
    setEnabled = function(enabled)
        if enabled then
            sync("target")
            for unit in pairs(plates) do sync(unit) end
        else
            dots.reset()
            if tickTimer then tickTimer:Cancel(); tickTimer = nil end
            for unit in pairs(active) do detach(unit) end
        end
    end,
})

ns.OnEvent("NAME_PLATE_UNIT_ADDED", function(_, unit)
    detach(unit)
    dots.remove(unit)
    plates[unit] = true
    sync(unit)
end)
ns.OnEvent("NAME_PLATE_UNIT_REMOVED", function(_, unit)
    plates[unit] = nil
    detach(unit)
    dots.remove(unit)
end)
ns.OnEvent("PLAYER_ENTERING_WORLD", function()
    dots.reset()
    sync("target")
    for unit in pairs(plates) do sync(unit) end
end)
ns.OnEvent("PLAYER_TARGET_CHANGED", function()
    detach("target")
    dots.remove("target")
    sync("target")
end)
ns.OnEvent("UNIT_AURA", function(_, unit) sync(unit) end)
ns.OnEvent("UNIT_SPELLCAST_SENT", function(_, unit, name, guid)
    if unit == "player" and ns.IsEnabled(id) then dots.sent(name, guid) end
end)
ns.OnEvent("UNIT_SPELLCAST_SUCCEEDED", function(_, unit, guid, spell)
    if unit ~= "player" or not ns.IsEnabled(id) then return end
    dots.cast(guid, spell)
    schedule()
end)
ns.OnEvent("UNIT_COMBAT", function(_, ...)
    if ns.IsEnabled(id) then dots.hit(...); schedule() end
end)
for _, event in ipairs({ "UNIT_HEALTH", "UNIT_MAXHEALTH", "UNIT_FACTION", "UNIT_FLAGS" }) do
    ns.OnEvent(event, function(_, unit)
        if unit == "target" or plates[unit] then schedule() end
    end)
end
