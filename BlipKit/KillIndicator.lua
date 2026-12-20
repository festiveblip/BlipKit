local _, ns = ...
local id, defaultThreshold = "killindicator", 20
local settings, queued
local plates, active, overlays = {}, {}, {}
local highlightCurve, curveThreshold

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
    if _G.EllesmereUI then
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

local function position(marker, bar)
    local fraction = settings.threshold / 100
    if bar:GetReverseFill() then fraction = 1 - fraction end
    local vertical = bar:GetOrientation() == "VERTICAL"
    local size
    if vertical then size = bar:GetHeight() else size = bar:GetWidth() end
    if isSecret(size) then
        marker:Hide()
        return
    end
    marker:Show()
    marker:ClearAllPoints()
    local offset = size * fraction
    if vertical then
        marker:SetHeight(2)
        marker:SetPoint("LEFT", bar, "BOTTOMLEFT", 0, offset)
        marker:SetPoint("RIGHT", bar, "BOTTOMRIGHT", 0, offset)
    else
        marker:SetWidth(2)
        marker:SetPoint("TOP", bar, "TOPLEFT", offset, 0)
        marker:SetPoint("BOTTOM", bar, "BOTTOMLEFT", offset, 0)
    end
end

local function getOverlay(bar)
    if overlays[bar] then return overlays[bar] end
    local overlay = CreateFrame("Frame", nil, bar)
    overlay:Hide()
    overlay:SetAllPoints(bar)
    local highlight = overlay:CreateTexture(nil, "ARTWORK")
    highlight:SetAllPoints(overlay)
    highlight:SetColorTexture(1, 0.2, 0.05, 0.40)
    local marker = overlay:CreateTexture(nil, "OVERLAY")
    marker:SetColorTexture(1, 0.84, 0.25, 1)
    overlay.highlight, overlay.marker = highlight, marker
    bar:HookScript("OnSizeChanged", function()
        if overlay:IsShown() then position(marker, bar) end
    end)
    overlays[bar] = overlay
    return overlay
end

local function getHighlightCurve()
    if not (UnitHealthPercent and C_CurveUtil and C_CurveUtil.CreateCurve and Enum.LuaCurveType) then return end
    if curveThreshold ~= settings.threshold then
        local curve = C_CurveUtil.CreateCurve()
        curve:SetType(Enum.LuaCurveType.Step)
        curve:AddPoint(0, 1)
        -- Step switches at the point itself; keep equality on the visible side.
        curve:AddPoint(settings.threshold / 100 + 0.0000001, 0)
        highlightCurve, curveThreshold = curve, settings.threshold
    end
    return highlightCurve
end

local function updateHighlight(unit, overlay)
    local health, maximum = UnitHealth(unit), UnitHealthMax(unit)
    if isSecret(health) or isSecret(maximum) then
        if UnitIsDeadOrGhost(unit) then
            overlay:Hide()
            return
        end
        local curve = getHighlightCurve()
        overlay.highlight:SetShown(curve ~= nil)
        if curve then overlay.highlight:SetAlpha(UnitHealthPercent(unit, true, curve)) end
        overlay:Show()
        return
    end
    overlay:SetShown(health > 0 and maximum > 0)
    overlay.highlight:SetAlpha(1)
    overlay.highlight:SetShown(health * 100 <= maximum * settings.threshold)
end

local function detach(unit)
    local overlay = active[unit]
    if not overlay then return end
    overlay:Hide()
    overlay.unit = nil
    active[unit] = nil
end

local function setLayer(overlay, bar)
    local strata, level = bar:GetFrameStrata(), bar:GetFrameLevel()
    if isSecret(strata) then strata = "HIGH" end
    local minimum = isSecret(level) and 50 or level + 1
    for _, child in ipairs({ bar:GetChildren() }) do
        if isSecret(child) then
            minimum = math.max(minimum, 50)
        elseif child ~= overlay then
            local childStrata = child:GetFrameStrata()
            if isSecret(childStrata) then
                minimum = math.max(minimum, 50)
            elseif childStrata == strata then
                local childLevel = child:GetFrameLevel()
                minimum = math.max(minimum, isSecret(childLevel) and 50 or childLevel + 1)
            end
        end
    end
    overlay:SetFrameStrata(strata)
    overlay:SetFrameLevel(minimum)
end

local function refresh(unit)
    if not UnitCanAttack("player", unit) or not UnitIsEnemy("player", unit) then
        detach(unit)
        return
    end
    local bar
    if unit == "target" then bar = targetBar() else bar = plateBar(unit) end
    if not bar or bar:IsForbidden() then
        detach(unit)
        return
    end
    local overlay = getOverlay(bar)
    if active[unit] ~= overlay then
        detach(unit)
        if overlay.unit then detach(overlay.unit) end
        active[unit] = overlay
        overlay.unit = unit
    end
    setLayer(overlay, bar)
    position(overlay.marker, bar)
    updateHighlight(unit, overlay)
end

local function refreshSafely(unit)
    if not pcall(refresh, unit) then detach(unit) end
end

local function refreshAll()
    if not ns.IsEnabled(id) then return end
    refreshSafely("target")
    for unit in pairs(plates) do refreshSafely(unit) end
end

local function schedule()
    if queued or not ns.IsEnabled(id) then return end
    queued = true
    C_Timer.After(0, function()
        queued = false
        refreshAll()
    end)
end

local function validThreshold(value)
    return type(value) == "number" and value >= 1 and value <= 99 and value % 1 == 0
end

local function configure(args)
    if args == "" then
        print(("Kill Indicator threshold: %d%%. Use /bk killindicator <1-99> or reset."):format(settings.threshold))
        return
    end
    local threshold = args:lower() == "reset" and defaultThreshold or tonumber(args)
    if not validThreshold(threshold) then
        print("Usage: /bk killindicator <1-99> or reset")
        return
    end
    settings.threshold = threshold
    refreshAll()
    print(("Kill Indicator threshold: %d%%."):format(threshold))
end

ns.RegisterModule(id, {
    name = "Kill Indicator",
    help = "killindicator [1-99|reset]",
    commands = { killindicator = configure },
    init = function(data)
        settings = data
        if not validThreshold(settings.threshold) then settings.threshold = defaultThreshold end
    end,
    setEnabled = function(enabled)
        if enabled then
            refreshAll()
        else
            for unit in pairs(active) do detach(unit) end
        end
    end,
})

ns.OnEvent("NAME_PLATE_UNIT_ADDED", function(_, unit)
    detach(unit)
    plates[unit] = true
    schedule()
end)
ns.OnEvent("NAME_PLATE_UNIT_REMOVED", function(_, unit)
    plates[unit] = nil
    detach(unit)
end)
ns.OnEvent("PLAYER_ENTERING_WORLD", schedule)
ns.OnEvent("PLAYER_TARGET_CHANGED", function()
    detach("target")
    schedule()
end)
for _, event in ipairs({ "UNIT_HEALTH", "UNIT_MAXHEALTH" }) do
    ns.OnEvent(event, function(_, unit)
        if active[unit] then updateHighlight(unit, active[unit]) end
    end)
end
for _, event in ipairs({ "UNIT_FACTION", "UNIT_FLAGS" }) do
    ns.OnEvent(event, function(_, unit)
        if unit == "target" or plates[unit] then schedule() end
    end)
end
