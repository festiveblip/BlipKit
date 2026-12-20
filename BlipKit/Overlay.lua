local addonName, ns = ...
local Items, Gear, TSM = ns.Items, ns.GearUpgrades, ns.TSMMarkers
local itemString, itemKey, readable = Items.String, Items.Key, Items.Readable
local slotKey, bagRecord, boundFlag = Items.SlotKey, Items.BagRecord, Items.BoundFlag
local specIcons = ns.Scoring.icons
local buttons = setmetatable({}, { __mode = "k" })
local tooltipOwners = setmetatable({}, { __mode = "kv" })
local stock = setmetatable({}, { __mode = "k" })
local markedTips = setmetatable({}, { __mode = "k" })
local paperDoll, ellesmereItemLevelHook, flyoutHook
local ellesmere
ns.Overlay = { ButtonStates = function() return pairs(buttons) end }

local equippedSlots = {
    "Head", "Neck", "Shoulder", "Shirt", "Chest", "Waist", "Legs", "Feet", "Wrist", "Hands",
    "Finger0", "Finger1", "Trinket0", "Trinket1", "Back", "MainHand", "SecondaryHand", "Ranged", "Tabard",
}

local function anchor(icon, host, point, x, y)
    icon:ClearAllPoints()
    icon:SetPoint(point, host, point, x, y)
end

local function geometry(value, fallback)
    if readable(value) and type(value) == "number" then return value end
    return fallback
end

local function paintSpecs(state, specs, point, y)
    local badges = state.badges
    if not specs and not badges then return end
    if not badges then
        badges = {}
        state.badges = badges
    end
    local count = specs and #specs or 0
    if count > 0 then
        local size = math.min(10, math.floor((geometry(state.host:GetWidth(), 0) - count - 1) / count))
        if size < 3 then size = 5 end
        for i, spec in ipairs(specs) do
            local badge = badges[i]
            if not badge then
                local border = state.host:CreateTexture(nil, "OVERLAY", nil, 6)
                local icon = state.host:CreateTexture(nil, "OVERLAY", nil, 7)
                border:SetColorTexture(0.04, 0.04, 0.04, 1)
                icon:SetPoint("TOPLEFT", border, "TOPLEFT", 1, -1)
                icon:SetPoint("BOTTOMRIGHT", border, "BOTTOMRIGHT", -1, 1)
                badge = { border = border, icon = icon }
                badges[i] = badge
            end
            badge.border:SetSize(size, size)
            anchor(badge.border, state.host, point, (i - (count + 1) / 2) * (size + 1), y)
            badge.icon:SetTexture(specIcons[spec])
        end
    end
    for i, badge in ipairs(badges) do
        badge.border:SetShown(i <= count)
        badge.icon:SetShown(i <= count)
    end
end

local function paint(state)
    local specs = Gear.Specs(state)
    local value = TSM.Value(state, specs)
    local expired = TSM.Expiration(state)
    local itemLevel = state.equipped and _G.EllesmereUIDB
    local top = state.equipped and not (itemLevel and itemLevel.charSheetItemLevelPos == "icontop")
    paintSpecs(state, specs, top and "TOP" or "BOTTOM", top and -1 or 1)
    if value and not state.valueIcon then
        state.valueIcon = state.host:CreateTexture(nil, "OVERLAY", nil, 7)
    end
    local height = geometry(state.host:GetHeight(), 0)
    local room = height > 0 and height - (specs and 12 or 2) or 27
    local size = math.max(1, math.min(13, value and expired and math.floor((room - 1) / 2) or room))
    if value then
        local bottom = state.equipped and not top
        anchor(state.valueIcon, state.host, bottom and "BOTTOMRIGHT" or "TOPRIGHT", -1, bottom and 1 or -1)
        state.valueIcon:SetTexture(TSM.icons[value])
        state.valueIcon:SetSize(size, size)
    end
    if state.valueIcon then state.valueIcon:SetShown(not not value) end
    if expired then
        if not state.expireIcon then
            state.expireIcon = state.host:CreateTexture(nil, "OVERLAY", nil, 7)
            state.expireIcon:SetTexture("Interface\\Icons\\INV_Misc_PocketWatch_01")
        end
        anchor(state.expireIcon, state.host, "TOPRIGHT", -1, value and -2 - size or -1)
        state.expireIcon:SetSize(size, size)
    end
    if state.expireIcon then state.expireIcon:SetShown(not not expired) end
end

function ns.PaintAcquisition(button, link, bound, owner, icon)
    if not button then return end
    local state = buttons[button]
    if not state then
        if not itemString(link) then return end
        local host = button
        if icon then
            host = CreateFrame("Frame", nil, button)
            host:SetAllPoints(icon)
            local level = geometry(button:GetFrameLevel())
            if level then host:SetFrameLevel(level + 1) end
        end
        state = { host = host, prospective = true }
        buttons[button] = state
    end
    if owner then tooltipOwners[owner] = button end
    state.link, state.bound = link, bound
    paint(state)
end

local function render(button, host, bag, slot, link, bound, isStock, boundSource)
    if not host then return end
    local state = buttons[button]
    if not state then
        state = { host = host }
        buttons[button] = state
    end
    state.key = bag and slot and slotKey(bag, slot)
    state.link, state.bound = link, bound
    state.bag, state.slot, state.stock = bag, slot, isStock
    state.boundSource = boundSource
    paint(state)
end

local function euiPaint(button, data)
    local info, link = data.info, data.itemLink
    local bound, source = nil, "EllesmereUI info.isBound unavailable"
    if readable(info) and type(info) == "table" then
        bound = boundFlag(info.isBound)
        if bound ~= nil then source = "EllesmereUI info.isBound" end
        if not itemString(link) then link = info.hyperlink end
    end
    if bound == nil and itemString(link) and data.bag and data.slot and data.slot > 0 then
        local live, liveBound, _, liveSource = bagRecord(data.bag, data.slot)
        if itemKey(live) == itemKey(link) then
            bound, source = liveBound, source .. " → " .. (liveSource or "container lookup unavailable")
        end
    end
    render(button, button._textOverlay, data.bag, data.slot, link, bound, false, source)
end

local function stockPaint(container)
    for _, button in container:EnumerateValidItems() do
        local bag, slot = button:GetBagID(), button:GetID()
        local link, bound, _, source = bagRecord(bag, slot)
        render(button, button, bag, slot, link, bound, true, source)
    end
end

local function flyoutItem(location)
    if not readable(location) or type(location) ~= "number" or location < 0
        or location >= (_G.EQUIPMENTFLYOUT_FIRST_SPECIAL_LOCATION or math.huge) then return end
    local unpackLocation = _G.EquipmentManager_UnpackLocation
    local player, bank, bags, slot, bag
    if _G.EquipmentManager_GetLocationData then
        local data = _G.EquipmentManager_GetLocationData(location)
        player, bank, bags, slot, bag = data.isPlayer, data.isBank, data.isBags, data.slot, data.bag
    elseif unpackLocation then
        local voidStorage
        player, bank, bags, voidStorage, slot, bag = unpackLocation(location)
        if voidStorage then return end
    else
        return
    end
    if type(slot) ~= "number" or slot < 1 then return end
    if bags and type(bag) == "number" then
        local link, bound = bagRecord(bag, slot)
        return link, bound, slotKey(bag, slot)
    elseif player and not bank and not bags then
        return GetInventoryItemLink("player", slot), true, "worn:" .. slot
    end
end

local function paintFlyout()
    local flyout = _G.EquipmentFlyoutFrame
    if not flyout then return end
    local personal = false
    if flyout:IsShown() and flyout.button then
        for _, name in ipairs(equippedSlots) do
            if flyout.button == _G["Character" .. name .. "Slot"] then personal = true; break end
        end
    end
    for _, button in ipairs(flyout.buttons or {}) do
        local link, bound, key
        if personal and button:IsShown() then link, bound, key = flyoutItem(button.location) end
        local state = buttons[button]
        if (state and state.flyout) or (not state and itemString(link)) then
            if not state then
                state = { host = button, flyout = true }
                buttons[button] = state
            end
            state.link, state.bound, state.key = link, bound, key
            paint(state)
        end
    end
end

local function installSurfaces(schedule)
    ns.HookAcquisitionSurfaces()
    if not ellesmere and EUI_Bags and EUI_Bags.RegisterItemOverlayIcon then
        ellesmere = true
        EUI_Bags.RegisterItemOverlayIcon(addonName, euiPaint)
    end
    local function hook(container)
        if not container or stock[container] or not container.UpdateItems or not container.EnumerateValidItems then
            return
        end
        stock[container] = true
        hooksecurefunc(container, "UpdateItems", stockPaint)
        if container:IsShown() then stockPaint(container) end
    end
    local containers = ContainerFrameContainer and ContainerFrameContainer.ContainerFrames
    for _, container in ipairs(containers or {}) do hook(container) end
    hook(ContainerFrameCombinedBags)
    local doll = _G.PaperDollFrame
    if doll and paperDoll ~= doll then
        paperDoll = doll
        doll:HookScript("OnShow", schedule)
    end
    local eui = _G.EllesmereUI
    if not ellesmereItemLevelHook and eui and type(eui._refreshItemLevelVisibility) == "function" then
        ellesmereItemLevelHook = true
        hooksecurefunc(eui, "_refreshItemLevelVisibility", schedule)
    end
    local flyout = _G.EquipmentFlyoutFrame
    if flyout and not flyoutHook and _G.EquipmentFlyout_UpdateItems then
        flyoutHook = true
        hooksecurefunc("EquipmentFlyout_UpdateItems", paintFlyout)
        flyout:HookScript("OnShow", paintFlyout)
        flyout:HookScript("OnHide", paintFlyout)
    end
end

local function paintEquipment()
    if not paperDoll or not paperDoll:IsVisible() then return end
    for slot, name in ipairs(equippedSlots) do
        local button = _G["Character" .. name .. "Slot"]
        if button then
            local state = buttons[button]
            local link = GetInventoryItemLink("player", slot)
            if state or itemString(link) then
                if not state then
                    state = { host = button, key = "worn:" .. slot, equipped = true, bound = true }
                    buttons[button] = state
                end
                state.link = link
                paint(state)
            end
        end
    end
end

ns.OnRefresh(function() installSurfaces(ns.Schedule) end, true)
ns.OnEvent("ADDON_LOADED", ns.Schedule)
ns.OnRefresh(function()
    for _, state in pairs(buttons) do
        if state.stock then
            local link, bound, _, source = bagRecord(state.bag, state.slot)
            state.link, state.bound, state.boundSource = link, bound, source
        end
        if not state.equipped and not state.flyout then paint(state) end
    end
    paintEquipment()
    paintFlyout()
end)

local function tooltipCleared(tooltip)
    markedTips[tooltip] = nil
end

TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, function(tooltip)
    if not ns.MarkersEnabled() or (tooltip ~= GameTooltip and tooltip ~= ItemRefTooltip) then return end
    local _, link = tooltip:GetItem()
    local key = itemKey(link)
    if not key or markedTips[tooltip] == key then return end
    local owner = tooltip:GetOwner()
    local state = readable(owner) and (buttons[owner] or buttons[tooltipOwners[owner]])
    local specs
    if state and itemKey(state.link) == key then
        specs = Gear.Specs(state)
        TSM.AddTooltip(tooltip, state, specs)
    end
    Gear.AddTooltip(tooltip, state, key, specs)
    markedTips[tooltip] = key
end)
GameTooltip:HookScript("OnTooltipCleared", tooltipCleared)
ItemRefTooltip:HookScript("OnTooltipCleared", tooltipCleared)
