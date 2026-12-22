local ns, frames, timers, messages = {}, {}, {}, {}
local bags = { [0] = { 101, 102 }, [1] = { 103 }, [6] = { 104 } }
local equipped, swaps = { [13] = 201, [14] = 202 }, {}
local combat, cursor, targeting
local bagCooldownStart = 20
local report = print
print = function(message) messages[#messages + 1] = message end

local function noop() end
local methods = {
    EnableMouse = noop, RegisterForDrag = noop, SetMovable = noop, SetClampedToScreen = noop,
    SetAllPoints = noop,
    GetCenter = function() return 200, 200 end,
    GetFrameLevel = function() return 1 end,
}
function methods:RegisterEvent(event) self.events[event] = true end
function methods:RegisterForClicks(...) self.clicks = { ... } end
function methods:SetScript(event, handler) self.scripts[event] = handler end
methods.HookScript = methods.SetScript
function methods:SetAttribute(key, value) self.attributes[key] = value end
function methods:SetPoint(...)
    local point = { ... }
    self.point, self.points[point[1]] = point, point
end
function methods:GetPoint() return unpack(self.point) end
function methods:ClearAllPoints() self.point = nil end
function methods:SetSize(width, height) self.width, self.height = width, height end
function methods:GetWidth() return self.width end
function methods:GetHeight() return self.height end
function methods:SetShown(shown)
    assert(not self.protected or not combat, "cannot change protected visibility during combat")
    self.shown = not not shown
end
function methods:Show() self:SetShown(true) end
function methods:Hide() self:SetShown(false) end
function methods:IsShown() return self.shown end
function methods:SetAlpha(alpha) self.alpha = alpha end
function methods:SetFrameStrata(strata) self.strata = strata end
function methods:SetFrameLevel(level) self.level = level end
function methods:SetTexture(icon) self.texture = icon end
function methods:SetTexCoord(...) self.coords = { ... } end
function methods:SetColorTexture(...) self.color = { ... } end
function methods:SetHighlightTexture(texture) self.highlight = texture end
function methods:SetText(text) self.text = text end
function methods:IsProtected() return self.protected end
function methods:SetCooldown(start, duration)
    assert(not self.protected or not combat, "cannot change a protected cooldown in combat")
    self.start, self.duration = start, duration
end
function methods:StartMoving() self.moving = true end
function methods:StopMovingOrSizing() self.moving = false end
function methods:IsMouseOver() return self.hover end
local function object()
    return setmetatable({ attributes = {}, scripts = {}, events = {}, points = {}, textures = {}, shown = true },
        { __index = methods })
end
function methods:CreateTexture(_, layer)
    local texture = object()
    self.textures[layer] = texture
    return texture
end
methods.CreateFontString = object

UIParent = object()
UIParent:SetSize(400, 400)
CreateFrame = function(kind, _, parent, template)
    local frame = object()
    frame.kind, frame.parent, frame.template = kind, parent, template
    if template == "SecureActionButtonTemplate" then frame.protected, parent.protected = true, true end
    frames[#frames + 1] = frame
    return frame
end
SlashCmdList = {}
C_AddOns = { GetAddOnMetadata = function() return "test" end }
C_Timer = { After = function(_, callback) timers[#timers + 1] = callback end }
Enum = { BagIndex = { Backpack = 0, Bag_1 = 1, CharacterBankTab_1 = 6 } }
C_Item = {
    GetItemInfoInstant = function(id) return id, nil, nil, id == 102 and "INVTYPE_HEAD" or "INVTYPE_TRINKET" end,
}
C_Container = {
    GetContainerNumSlots = function(bag) return #bags[bag] end,
    GetContainerItemInfo = function(bag, slot)
        local id = bags[bag][slot]
        return id and { itemID = id, hyperlink = "item:" .. id, iconFileID = id + 1000 }
    end,
    GetContainerItemCooldown = function(bag, slot) return bagCooldownStart, bags[bag][slot], 1 end,
    PickupContainerItem = function(bag, slot)
        assert(not combat and not cursor and not targeting)
        cursor = { bag = bag, slot = slot, id = bags[bag][slot] }
    end,
}
EquipCursorItem = function(slot)
    assert(not combat and cursor)
    swaps[#swaps + 1] = { id = cursor.id, slot = slot }
    bags[cursor.bag][cursor.slot], equipped[slot] = equipped[slot], cursor.id
    cursor = nil
end
GetCursorInfo = function() return cursor and "item" end
CursorHasItem = function() return cursor ~= nil end
ClearCursor = function() cursor = nil end
GetInventorySlotInfo = function(name) return name == "Trinket0Slot" and 13 or 14, 900 end
GetInventoryItemTexture = function(_, slot) return equipped[slot] and equipped[slot] + 1000 end
GetInventoryItemCooldown = function(_, slot) return 10, equipped[slot] or 0, equipped[slot] and 1 or 0 end
InCombatLockdown = function() return combat end
GameTooltip = object()
function GameTooltip:SetOwner(owner) self.owner = owner end
function GameTooltip:GetOwner() return self.owner end
function GameTooltip:Hide() self.owner = nil end
function GameTooltip:SetBagItem(bag, slot) self.item = bags[bag][slot] end
function GameTooltip:SetInventoryItem(_, slot)
    self.item = equipped[slot]
    return self.item ~= nil
end
GameTooltip.AddLine = noop

local function runScript(frame, script, ...)
    frame.scripts[script](frame, ...)
end

local function event(name, ...)
    local core = frames[1]
    assert(core.events[name], name)
    runScript(core, "OnEvent", name, ...)
end

local function flushTimers()
    local batch = timers
    timers = {}
    for _, callback in ipairs(batch) do callback() end
end

assert(loadfile("BlipKit/Core.lua"))("BlipKit", ns)
assert(loadfile("BlipKit/TrinketMenu.lua"))("BlipKit", ns)
local slash = SlashCmdList.BLIPKIT
BlipKitDB = { modules = { trinkets = { point = "BOTTOM", x = 30, y = 40 } } }
event("ADDON_LOADED", "BlipKit")
assert(#frames == 1, "protected UI not created before login")
event("PLAYER_LOGIN")
flushTimers()
local settings = BlipKitDB.modules.trinkets
local position = BlipKitAccountDB.trinketPosition
assert(position.point == "BOTTOM" and position.x == 30 and position.y == 40, "migrate the first character's placement")
assert(ns.IsEnabled("trinkets") and settings.shown and settings.vertical and not settings.locked)
slash("modules")
assert(messages[#messages] == "Trinket Menu (trinkets): enabled")
slash("status")
assert(messages[#messages] == "Trinket Menu: shown, unlocked")

local top, bottom, menu, shield
for _, frame in ipairs(frames) do
    if frame.attributes.item1 == "13" then top = frame end
    if frame.attributes.item1 == "14" then bottom = frame end
    if frame.strata == "DIALOG" then menu = frame end
    if frame.strata == "HIGH" then shield = frame end
end
local bar = top.parent
assert(top.template == "SecureActionButtonTemplate" and bottom.template == top.template)
assert(top.attributes.type1 == "item" and bottom.attributes.type1 == "item")
assert(bar.point[1] == "BOTTOM" and bar.point[4] == 30 and bar.point[5] == 40)
assert(top.icon.texture == 1201 and top.cooldown.start == 10 and top.cooldown.duration == 201)
local function assertCropped(icon)
    assert(icon.coords[1] == 0.08 and icon.coords[2] == 0.92
        and icon.coords[3] == 0.08 and icon.coords[4] == 0.92)
end
local function assertFlatButton(button)
    assertCropped(button.icon)
    assert(table.concat(button.textures.BACKGROUND.color, ",") == "0,0,0,1")
    assert(table.concat(button.highlight.color, ",") == "1,1,1,0.18")
    for _, region in ipairs({ button.icon, button.cooldown, button.highlight }) do
        assert(region.points.TOPLEFT[4] == 1 and region.points.TOPLEFT[5] == -1)
        assert(region.points.BOTTOMRIGHT[4] == -1 and region.points.BOTTOMRIGHT[5] == 1)
    end
end
assertFlatButton(top)
assertFlatButton(bottom)
assertCropped(top.badge)
assertCropped(bottom.badge)
assert(not bar.textures.BACKGROUND)
assert(top.point[4] == 0 and top.point[5] == 0 and bar.width == 36 and bar.height == 76)
assert(bottom.point[5] == -(top.height + 4))
assert(bottom.point[4] == 0 and bottom.point[5] < 0)
slash("trinkets lock")
runScript(top, "OnDragStart")
assert(settings.locked and not bar.moving)
slash("tm unlock")
runScript(top, "OnDragStart")
assert(not settings.locked and bar.moving)
bar:SetPoint("TOP", UIParent, "TOP", 18, -60)
runScript(top, "OnDragStop")
assert(position.point == "TOP" and position.x == 18 and position.y == -60 and not bar.moving)
slash("trinkets orient")
assert(not settings.vertical and bottom.point[4] > 0 and bottom.point[5] == 0)
assert(bottom.point[4] == top.width + 4 and bar.width == 76 and bar.height == 36)
slash("trinkets vertical")
assert(settings.vertical and bottom.point[4] == 0 and bottom.point[5] < 0)
slash("trinkets horizontal")
assert(not settings.vertical)
slash("trinkets reset")
assert(position.point == "CENTER" and position.x == 0 and position.y == -150 and bar.point[1] == "CENTER")
slash("trinkets nonsense")
assert(messages[#messages]:match("^Usage:"))
slash("trinkets")
assert(not settings.shown and not bar.shown)
slash("tm")
assert(settings.shown and bar.shown)
report("Trinket Menu: registration, saved settings, slash aliases, layout and drag passed")

local function choices()
    local found = {}
    for _, frame in ipairs(frames) do
        if frame.kind == "Button" and frame.parent == menu and frame.shown then
            found[#found + 1] = frame
        end
    end
    return found
end

runScript(top, "OnEnter")
assert(menu.shown and GameTooltip.item == 201)
local items = choices()
assert(#items == 2 and items[1].icon.texture == 1101 and items[2].icon.texture == 1103, "exclude helm and bank")
assertFlatButton(items[1])
assertFlatButton(items[2])
assert(not menu.textures.BACKGROUND)
assert(items[1].point[4] == 0 and items[1].point[5] == 0)
assert(items[2].point[4] == items[1].width + 4 and menu.width == 76 and menu.height == 36)
assert(items[1].cooldown.start == 20 and items[1].cooldown.duration == 101)
runScript(items[2], "OnEnter")
assert(GameTooltip.item == 103)
runScript(top, "OnLeave")
menu.hover = true
flushTimers()
assert(menu.shown, "moving onto the menu keeps it open")
menu.hover = false
runScript(menu, "OnLeave")
flushTimers()
assert(not menu.shown)
local function assertDirection(x, y, from, to, slot)
    slot = slot or top
    bar.GetCenter = function() return x, y end
    runScript(slot, "OnEnter")
    assert(menu.shown and menu.point[1] == from and menu.point[2] == slot and menu.point[3] == to)
    runScript(menu, "OnLeave")
    flushTimers()
    assert(not menu.shown)
end
slash("trinkets vertical")
assertDirection(306, 200, "TOPLEFT", "TOPRIGHT", top)
assertDirection(306, 200, "TOPLEFT", "TOPRIGHT", bottom)
assertDirection(307, 200, "TOPRIGHT", "TOPLEFT", top)
assertDirection(307, 200, "TOPRIGHT", "TOPLEFT", bottom)
assertDirection(94, 200, "TOPRIGHT", "TOPLEFT", top)
assertDirection(93, 200, "TOPLEFT", "TOPRIGHT", bottom)
slash("trinkets horizontal")
assertDirection(200, 346, "BOTTOMLEFT", "TOPLEFT", top)
assertDirection(200, 346, "BOTTOMLEFT", "TOPLEFT", bottom)
assertDirection(200, 347, "TOPLEFT", "BOTTOMLEFT", top)
assertDirection(200, 347, "TOPLEFT", "BOTTOMLEFT", bottom)
assertDirection(200, 54, "TOPLEFT", "BOTTOMLEFT", top)
assertDirection(200, 53, "BOTTOMLEFT", "TOPLEFT", bottom)
slash("trinkets vertical")
bar.GetCenter = function() return 310, 200 end
runScript(top, "OnEnter")
assert(menu.point[1] == "TOPRIGHT" and menu.point[2] == top)
runScript(bottom, "OnEnter")
assert(menu.shown and menu.point[1] == "TOPRIGHT" and menu.point[2] == bottom, "moving between slots re-anchors the open flyout")
bags[1][1] = nil
event("BAG_UPDATE_DELAYED")
assert(menu.point[1] == "TOPLEFT" and menu.point[2] == bottom and menu.width == 36, "an open flyout rechecks available space when resized")
runScript(top, "OnEnter")
assert(menu.point[1] == "TOPLEFT" and menu.point[2] == top, "moving back re-anchors to the first slot")
runScript(menu, "OnLeave")
flushTimers()
bags[1][1] = 103
slash("trinkets horizontal")
bar.GetCenter = nil
report("Trinket Menu: hovered-slot anchoring, edge-first flyouts, exact fits, and resize fallback passed")
do
    local secret = setmetatable({}, { __lt = function() error("secret comparison") end })
    local inventory, container = GetInventoryItemCooldown, C_Container.GetContainerItemCooldown
    local texture, getItem = GetInventoryItemTexture, C_Container.GetContainerItemInfo
    issecretvalue = function(value) return rawequal(value, secret) end
    combat = true
    bar.GetCenter = function() return secret, secret end
    UIParent.GetCenter = function() return nil, nil end
    runScript(top, "OnEnter")
    assert(menu.shown and menu.point[1] == "BOTTOMLEFT", "unreadable centers use the default horizontal anchor")
    GetInventoryItemCooldown = function() return secret, 4, 1 end
    C_Container.GetContainerItemCooldown = function() return 20, secret, secret end
    event("SPELL_UPDATE_COOLDOWN")
    event("BAG_UPDATE_COOLDOWN")
    assert(top.cooldown.start == 0 and top.cooldown.duration == 0)
    assert(items[1].cooldown.start == 0 and items[1].cooldown.duration == 0)
    GetInventoryItemCooldown, C_Container.GetContainerItemCooldown = inventory, container
    event("BAG_UPDATE_COOLDOWN")
    assert(top.cooldown.start == 10 and items[1].cooldown.start == 20, "readable cooldowns recover")
    top.cooldown.protected = true
    GetInventoryItemCooldown = function() return 45, 9, 1 end
    GetInventoryItemTexture = function() return secret end
    C_Container.GetContainerItemInfo = function(bag, slot)
        if bag == 0 then return secret end
        return getItem(bag, slot)
    end
    event("PLAYER_EQUIPMENT_CHANGED", 13)
    event("BAG_UPDATE_DELAYED")
    assert(top.cooldown.start == 10 and top.icon.texture == 900 and #choices() == 1)
    assert(choices()[1].icon.texture == 1103 and choices()[1].cooldown.start == 20)
    GetInventoryItemTexture, C_Container.GetContainerItemInfo = texture, getItem
    runScript(menu, "OnLeave")
    flushTimers()
    bar.GetCenter, UIParent.GetCenter, issecretvalue = nil, nil, nil
    combat = false
    event("PLAYER_REGEN_ENABLED")
    assert(top.cooldown.start == 45 and top.icon.texture == 1201)
    GetInventoryItemCooldown = inventory
    report("Trinket Menu: secret cooldowns and unavailable menu coordinates passed")
end
runScript(top, "PostClick", "RightButton", false)
assert(menu.shown)
runScript(items[1], "OnClick")
assert(#swaps == 1 and swaps[1].id == 101 and swaps[1].slot == 13)
assert(not menu.shown and top.icon.texture == 1101 and not cursor)
equipped[14] = nil
event("PLAYER_EQUIPMENT_CHANGED", 14)
assert(bottom.icon.texture == 900 and bottom.cooldown.duration == 0)
runScript(bottom, "OnEnter")
assert(GameTooltip.text == "Trinket 2")
bags[0], bags[1] = {}, {}
event("BAG_UPDATE_DELAYED")
assert(menu.empty.shown and #choices() == 0)
bags[0], bags[1] = { 201, 102 }, { 103 }
event("BAG_UPDATE_DELAYED")
assert(not menu.empty.shown and #choices() == 2)
event("SPELL_UPDATE_COOLDOWN")
assert(choices()[1].cooldown.duration == 201)
bagCooldownStart = 42
event("BAG_UPDATE_COOLDOWN")
assert(choices()[1].cooldown.start == 42, "bag cooldown event refreshes the open flyout")
report("Trinket Menu: bag filtering, empty state, hover, cooldowns and immediate equip passed")

combat = true
runScript(choices()[2], "OnClick")
assert(#swaps == 1 and bottom.badge.shown and bottom.badge.texture == 1103)
runScript(top, "OnEnter")
runScript(choices()[1], "OnClick")
runScript(top, "PostClick", "RightButton", false)
assert(not top.badge.shown and bottom.badge.shown)
bags[1][1], bags[0][3] = nil, 103
combat = false
event("PLAYER_REGEN_ENABLED")
assert(#swaps == 2 and swaps[2].id == 103 and swaps[2].slot == 14 and not bottom.badge.shown)
event("PLAYER_REGEN_ENABLED")
assert(#swaps == 2, "queue consumed once")

combat = true
runScript(top, "OnEnter")
runScript(choices()[1], "OnClick")
assert(top.badge.shown)
bags[0][1] = 105
combat = false
event("PLAYER_REGEN_ENABLED")
assert(#swaps == 2 and not top.badge.shown and messages[#messages]:match("no longer in your bags"))
cursor = { id = 999 }
runScript(top, "OnEnter")
runScript(choices()[1], "OnClick")
assert(#swaps == 2 and cursor.id == 999 and messages[#messages]:match("cursor is busy"))
cursor = nil
targeting = true
SpellIsTargeting = function() return targeting end
runScript(top, "OnEnter")
runScript(choices()[1], "OnClick")
assert(#swaps == 2 and not cursor and messages[#messages]:match("cursor is busy"))
targeting = false

combat = true
runScript(top, "OnEnter")
runScript(choices()[1], "OnClick")
runScript(top, "OnEnter")
assert(menu.shown and top.badge.shown)
slash("disable trinkets")
assert(not ns.IsEnabled("trinkets") and bar.alpha == 0 and shield.shown and not menu.shown and not top.badge.shown)
combat = false
event("PLAYER_REGEN_ENABLED")
assert(not bar.shown and not shield.shown and #swaps == 2)
slash("enable trinkets")
assert(ns.IsEnabled("trinkets") and bar.shown and bar.alpha == 1)
report("Trinket Menu: combat queue, moved and missing items, cancellation, busy cursor and disable passed")

local function loginCharacter(saved)
    ns, frames, timers = {}, {}, {}
    BlipKitDB = { modules = { trinkets = saved } }
    assert(loadfile("BlipKit/Core.lua"))("BlipKit", ns)
    assert(loadfile("BlipKit/TrinketMenu.lua"))("BlipKit", ns)
    event("ADDON_LOADED", "BlipKit")
    event("PLAYER_LOGIN")
    flushTimers()
    for _, frame in ipairs(frames) do
        if frame.attributes.item1 == "13" then return frame.parent end
    end
end

local otherBar = loginCharacter({ point = "TOP", x = 10, y = -40, locked = true })
assert(BlipKitAccountDB.trinketPosition == position and otherBar.point[1] == "CENTER")
assert(otherBar.point[4] == 0 and otherBar.point[5] == -150 and BlipKitDB.modules.trinkets.locked)
BlipKitAccountDB = nil
local freshBar = loginCharacter({})
assert(freshBar.point[1] == "CENTER" and freshBar.point[4] == 0 and freshBar.point[5] == -150)
report("Trinket Menu: legacy position migration, account-wide placement and new-account defaults passed")
