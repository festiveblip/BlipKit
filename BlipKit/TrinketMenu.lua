local _, ns = ...
local settings, position, bar, menu, shield, active, dragging, loggedIn, menuWidth, menuHeight
local slots, choices, queued = {}, {}, {}
local bagNames = { "Backpack", "Bag_1", "Bag_2", "Bag_3", "Bag_4", "ReagentBag" }
local defaultPosition = { point = "CENTER", x = 0, y = -150 }
local defaults = { locked = false, vertical = true, shown = true }
local size, gap, columns = 36, 4, 6

local function visible()
    return ns.IsEnabled("trinkets") and settings.shown
end

local function trinketAt(bag, slot)
    local item = C_Container.GetContainerItemInfo(bag, slot)
    if not ns.CanAccess(item) or not item then return end
    local id = item.itemID
    if not ns.CanAccess(id) or type(id) ~= "number" then return end
    local _, _, _, equipLoc = C_Item.GetItemInfoInstant(id)
    if ns.CanAccess(equipLoc) and equipLoc == "INVTYPE_TRINKET" then
        return item
    end
end

local function bagTrinkets()
    local entries = {}
    for _, name in ipairs(bagNames) do
        local bag = Enum.BagIndex[name]
        if bag ~= nil then
            for slot = 1, C_Container.GetContainerNumSlots(bag) do
                local item = trinketAt(bag, slot)
                if item then
                    local link, icon = item.hyperlink, item.iconFileID
                    entries[#entries + 1] = {
                        bag = bag, slot = slot, id = item.itemID,
                        link = ns.CanAccess(link) and link or nil, icon = ns.CanAccess(icon) and icon or nil,
                    }
                end
            end
        end
    end
    return entries
end

local function matches(entry, item)
    if not item or item.itemID ~= entry.id then return false end
    local link = item.hyperlink
    return not entry.link or ns.CanAccess(link) and entry.link == link
end

local function equip(entry, inventorySlot)
    local bag, slot = entry.bag, entry.slot
    local item = trinketAt(bag, slot)
    if not matches(entry, item) then
        for _, candidate in ipairs(bagTrinkets()) do
            if entry.id == candidate.id and (not entry.link or entry.link == candidate.link) then
                bag, slot = candidate.bag, candidate.slot
                item = trinketAt(bag, slot)
                break
            end
        end
    end
    if not matches(entry, item) then
        print("Trinket Menu: That trinket is no longer in your bags.")
    elseif not ns.CanAccess(item.isLocked) or item.isLocked or GetCursorInfo() or (SpellIsTargeting and SpellIsTargeting()) then
        print("Trinket Menu: The trinket or cursor is busy. Try again.")
    else
        C_Container.PickupContainerItem(bag, slot)
        if CursorHasItem() then
            EquipCursorItem(inventorySlot)
            if CursorHasItem() then ClearCursor() end
        end
    end
end

local function cooldown(widget, start, duration, enabled)
    if InCombatLockdown() and widget.IsProtected and widget:IsProtected() then return end
    if ns.CanAccess(enabled) and ns.CanAccess(start) and ns.CanAccess(duration)
        and enabled == 1 and type(start) == "number" and type(duration) == "number" then
        widget:SetCooldown(start, duration)
    else
        widget:SetCooldown(0, 0)
    end
end

local function refreshCooldowns()
    for _, button in ipairs(slots) do
        cooldown(button.cooldown, GetInventoryItemCooldown("player", button.slot))
    end
    if not active then return end
    for _, button in ipairs(choices) do
        local entry = button.entry
        if entry then cooldown(button.cooldown, C_Container.GetContainerItemCooldown(entry.bag, entry.slot)) end
    end
end

local function refreshSlots()
    for _, button in ipairs(slots) do
        local icon = GetInventoryItemTexture("player", button.slot)
        button.icon:SetTexture(ns.CanAccess(icon) and icon or button.empty)
        local entry = queued[button.slot]
        button.badge:SetTexture(entry and entry.icon)
        button.badge:SetShown(entry ~= nil)
    end
    refreshCooldowns()
end

local function hideTooltip(button)
    local owner = GameTooltip:GetOwner()
    if ns.CanAccess(owner) and owner == button then GameTooltip:Hide() end
end

local function closeMenu()
    if not active then return end
    hideTooltip(active)
    for _, button in ipairs(choices) do hideTooltip(button) end
    active = nil
    menu:Hide()
end

local function leave(button)
    hideTooltip(button)
    local owner = active
    C_Timer.After(0.15, function()
        if not active or active ~= owner then return end
        local overSlot, overMenu = active:IsMouseOver(), menu:IsMouseOver()
        if ns.CanAccess(overSlot) and ns.CanAccess(overMenu) and not overSlot and not overMenu then
            closeMenu()
        end
    end)
end

local function croppedIcon(frame, layer)
    local icon = frame:CreateTexture(nil, layer)
    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    return icon
end

local function inset(region, button)
    region:SetPoint("TOPLEFT", button, "TOPLEFT", 1, -1)
    region:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", -1, 1)
end

local function makeButton(parent, template)
    local button = CreateFrame("Button", nil, parent, template)
    button:SetSize(size, size)
    local border = button:CreateTexture(nil, "BACKGROUND")
    border:SetAllPoints()
    border:SetColorTexture(0, 0, 0, 1)
    button.icon = croppedIcon(button, "ARTWORK")
    inset(button.icon, button)
    local highlight = button:CreateTexture(nil, "HIGHLIGHT")
    highlight:SetColorTexture(1, 1, 1, 0.18)
    inset(highlight, button)
    button:SetHighlightTexture(highlight)
    button.cooldown = CreateFrame("Cooldown", nil, button, "CooldownFrameTemplate")
    inset(button.cooldown, button)
    button:SetScript("OnLeave", leave)
    return button
end

local function makeChoice()
    local button = makeButton(menu)
    button:SetScript("OnEnter", function(self)
        local entry = self.entry
        if not entry then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetBagItem(entry.bag, entry.slot)
        GameTooltip:Show()
    end)
    button:SetScript("OnClick", function(self)
        local entry, owner = self.entry, active
        if not entry or not owner or not visible() then return end
        closeMenu()
        if InCombatLockdown() then
            queued[owner.slot] = entry
        else
            equip(entry, owner.slot)
        end
        refreshSlots()
    end)
    return button
end

local function coordinate(value)
    return ns.CanAccess(value) and type(value) == "number"
end

local function growPositive(center, screenCenter, screenSize, barSize, menuSize)
    if not (coordinate(center) and coordinate(screenCenter) and coordinate(screenSize) and coordinate(barSize)) then
        return true
    end
    local halfSpace = (screenSize - barSize) / 2
    local offset = center - screenCenter
    if offset >= 0 then
        return halfSpace - offset >= menuSize
    end
    return halfSpace + offset < menuSize
end

local function placeMenu(width, height)
    local x, y = bar:GetCenter()
    local centerX, centerY = UIParent:GetCenter()
    menu:ClearAllPoints()
    menu.tooltipAnchor = "ANCHOR_RIGHT"
    if slots[2].vertical then
        if growPositive(x, centerX, UIParent:GetWidth(), bar:GetWidth(), width) then
            menu:SetPoint("TOPLEFT", active, "TOPRIGHT")
            menu.tooltipAnchor = "ANCHOR_LEFT"
        else
            menu:SetPoint("TOPRIGHT", active, "TOPLEFT")
        end
    elseif growPositive(y, centerY, UIParent:GetHeight(), bar:GetHeight(), height) then
        menu:SetPoint("BOTTOMLEFT", active, "TOPLEFT")
    else
        menu:SetPoint("TOPLEFT", active, "BOTTOMLEFT")
    end
end

local function refreshMenu()
    if not active then return end
    local entries = bagTrinkets()
    for i, entry in ipairs(entries) do
        local button = choices[i] or makeChoice()
        choices[i] = button
        if button.entry then hideTooltip(button) end
        button.entry = entry
        button.icon:SetTexture(entry.icon)
        button:SetPoint("TOPLEFT", menu, "TOPLEFT", (i - 1) % columns * (size + gap),
            -math.floor((i - 1) / columns) * (size + gap))
        button:Show()
    end
    for i = #entries + 1, #choices do
        local button = choices[i]
        hideTooltip(button)
        button.entry = nil
        button:Hide()
    end
    menu.empty:SetShown(#entries == 0)
    menuWidth = #entries == 0 and 108 or math.min(#entries, columns) * (size + gap) - gap
    menuHeight = math.max(1, math.ceil(#entries / columns)) * (size + gap) - gap
    menu:SetSize(menuWidth, menuHeight)
    placeMenu(menuWidth, menuHeight)
    refreshCooldowns()
end

local function openMenu(button)
    if not visible() or dragging then return end
    if active then
        if active ~= button then
            active = button
            placeMenu(menuWidth, menuHeight)
        end
        return
    end
    active = button
    refreshMenu()
    menu:Show()
end

local function layout()
    if InCombatLockdown() then return end
    bar:ClearAllPoints()
    bar:SetPoint(position.point, UIParent, position.point, position.x, position.y)
    slots[2].vertical = settings.vertical
    slots[2]:ClearAllPoints()
    slots[2]:SetPoint("TOPLEFT", slots[1], "TOPLEFT", settings.vertical and 0 or size + gap,
        settings.vertical and -(size + gap) or 0)
    local long = size * 2 + gap
    bar:SetSize(settings.vertical and size or long, settings.vertical and long or size)
end

local function stopDrag()
    if not dragging or InCombatLockdown() then return end
    local save = dragging == true
    dragging = nil
    bar:StopMovingOrSizing()
    if not save then return end
    local point, _, relativePoint, x, y = bar:GetPoint()
    if not ns.CanAccess(point) or not ns.CanAccess(relativePoint) or type(point) ~= "string" then return end
    if relativePoint ~= point then
        local cx, cy = bar:GetCenter()
        local px, py = UIParent:GetCenter()
        if not (coordinate(cx) and coordinate(cy) and coordinate(px) and coordinate(py)) then return end
        point, x, y = "CENTER", cx - px, cy - py
    end
    if coordinate(x) and coordinate(y) then position.point, position.x, position.y = point, x, y end
end

local function makeBar()
    bar = CreateFrame("Frame", nil, UIParent)
    bar:SetMovable(true)
    bar:SetClampedToScreen(true)
    shield = CreateFrame("Frame", nil, UIParent)
    shield:SetAllPoints(bar)
    shield:SetFrameStrata("HIGH")
    shield:EnableMouse(true)
    shield:Hide()

    menu = CreateFrame("Frame", nil, UIParent)
    menu:SetFrameStrata("DIALOG")
    menu:SetClampedToScreen(true)
    menu:EnableMouse(true)
    menu:SetScript("OnLeave", leave)
    menu.empty = ns.CreateFontString(menu, "GameFontNormalSmall")
    menu.empty:SetPoint("CENTER")
    menu.empty:SetText("No bag trinkets")
    menu:Hide()

    for i = 1, 2 do
        local button = makeButton(bar, "SecureActionButtonTemplate")
        local slot, empty = GetInventorySlotInfo("Trinket" .. (i - 1) .. "Slot")
        button.slot, button.empty = slot, empty
        slots[i] = button
        button:SetAttribute("type1", "item")
        button:SetAttribute("item1", tostring(slot))
        button:RegisterForClicks("AnyUp", "AnyDown")
        button:RegisterForDrag("LeftButton")
        button:SetScript("OnDragStart", function()
            if not visible() or settings.locked or InCombatLockdown() then return end
            closeMenu()
            dragging = true
            bar:StartMoving()
        end)
        button:SetScript("OnDragStop", stopDrag)
        local badgeFrame = CreateFrame("Frame", nil, button)
        badgeFrame:SetAllPoints()
        local level = button.cooldown:GetFrameLevel()
        if coordinate(level) then badgeFrame:SetFrameLevel(level + 1) end
        button.badge = croppedIcon(badgeFrame, "OVERLAY")
        button.badge:SetSize(15, 15)
        button.badge:SetPoint("TOPRIGHT", button, "TOPRIGHT", -2, -2)

        button:SetScript("OnEnter", function(self)
            if not visible() or dragging then return end
            openMenu(self)
            GameTooltip:SetOwner(self, menu.tooltipAnchor)
            local hasItem = GameTooltip:SetInventoryItem("player", self.slot)
            if ns.CanAccess(hasItem) and not hasItem then
                GameTooltip:SetText("Trinket " .. i)
            end
            if queued[self.slot] then GameTooltip:AddLine("Swap queued. Right-click to cancel.", 1, 0.82, 0) end
            GameTooltip:Show()
        end)
        button:HookScript("PostClick", function(self, mouseButton, down)
            if mouseButton ~= "RightButton" or down or not visible() then return end
            if queued[self.slot] then
                queued[self.slot] = nil
                closeMenu()
                refreshSlots()
            else
                openMenu(self)
            end
        end)
    end
    slots[1]:SetPoint("TOPLEFT", bar, "TOPLEFT", 0, 0)
    layout()
end

local function updateVisibility()
    if not bar then return end
    local shown = visible()
    if not shown then
        stopDrag()
        closeMenu()
    end
    -- Secure buttons cannot be hidden during combat. Mask them and block clicks until combat ends.
    if InCombatLockdown() then
        bar:SetAlpha(shown and 1 or 0)
        local barShown = bar:IsShown()
        shield:SetShown(not shown and (not ns.CanAccess(barShown) or barShown))
    else
        shield:Hide()
        bar:SetAlpha(1)
        bar:SetShown(shown)
    end
end

local function updateBar()
    if not loggedIn or not UIParent then return end
    if not bar and not InCombatLockdown() and visible() then makeBar() end
    updateVisibility()
    if bar then refreshSlots() end
end

local function command(args)
    args = args:lower()
    if args == "" then
        settings.shown = not settings.shown
        updateBar()
    elseif args == "lock" or args == "unlock" then
        settings.locked = args == "lock"
        if settings.locked then stopDrag() end
        print("Trinket Menu " .. (settings.locked and "locked." or "unlocked."))
    elseif args == "orient" or args == "horizontal" or args == "vertical" or args == "reset" then
        stopDrag()
        if args == "reset" then
            if dragging then dragging = "reset" end
            position.point, position.x, position.y = defaultPosition.point, defaultPosition.x, defaultPosition.y
        elseif args == "orient" then
            settings.vertical = not settings.vertical
        else
            settings.vertical = args == "vertical"
        end
        closeMenu()
        if bar then layout() end
    else
        print("Usage: /bk trinkets [lock|unlock|orient|horizontal|vertical|reset]")
    end
end

ns.RegisterModule("trinkets", {
    name = "Trinket Menu",
    init = function(saved)
        settings = saved
        BlipKitAccountDB = BlipKitAccountDB or {}
        if not BlipKitAccountDB.trinketPosition then
            local old = type(saved.point) == "string" and coordinate(saved.x) and coordinate(saved.y)
                and saved or defaultPosition
            BlipKitAccountDB.trinketPosition = { point = old.point, x = old.x, y = old.y }
        end
        position = BlipKitAccountDB.trinketPosition
        for key, value in pairs(defaults) do
            if settings[key] == nil then settings[key] = value end
        end
    end,
    setEnabled = function(enabled)
        if not enabled then queued = {} end
        updateBar()
    end,
    commands = { trinkets = command, tm = command },
    help = "trinkets [lock|unlock|orient|reset]",
    status = function()
        print(("Trinket Menu: %s%s"):format(visible() and "shown" or "hidden",
            ns.IsEnabled("trinkets") and (settings.locked and ", locked" or ", unlocked") or " (disabled)"))
    end,
})

ns.OnEvent("PLAYER_LOGIN", function()
    loggedIn = true
    updateBar()
end)

ns.OnEvent("PLAYER_EQUIPMENT_CHANGED", function()
    if bar and visible() then refreshSlots() end
end)
ns.OnEvent("BAG_UPDATE_DELAYED", refreshMenu)
ns.OnEvent("BAG_UPDATE_COOLDOWN", refreshCooldowns)
ns.OnEvent("SPELL_UPDATE_COOLDOWN", function()
    if bar and visible() then refreshCooldowns() end
end)
ns.OnEvent("PLAYER_REGEN_ENABLED", function()
    stopDrag()
    if bar then
        closeMenu()
        layout()
    end
    if not ns.IsEnabled("trinkets") then
        updateVisibility()
        return
    end
    if bar then
        for _, button in ipairs(slots) do
            local entry = queued[button.slot]
            if entry then
                queued[button.slot] = nil
                equip(entry, button.slot)
            end
        end
    end
    updateBar()
end)
