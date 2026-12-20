local ns, scripts, registered, timers = {}, {}, {}, {}
local worn, bags = {}, { [0] = {}, [1] = {} }
local cvars = {
    SoftTargetInteract = "1",
    SoftTargetInteractArc = "0",
    SoftTargetInteractRange = "30",
    SoftTargetInteractRangeIsHard = "1",
    autoLootDefault = "0",
}
local overrides = {}
local savedBindings = {}
local equipLog = {}
local cursorItem
local combat, mounted, swimming, dead, shapeshiftForm = false, false, false, false, 0
local autoLootToggleCalls = 0
local hudText, hudShown = nil, false

CreateFrame = function(frameType, name)
    local frame = {
        RegisterEvent = function(_, event) registered[event] = true end,
        SetScript = function(_, event, callback)
            if not name then scripts[event] = callback end
        end,
    }
    if name == "BlipKitFishingHUD" then
        frame.SetSize = function() end
        frame.SetFrameStrata = function() end
        frame.SetClampedToScreen = function() end
        frame.SetMovable = function() end
        frame.EnableMouse = function() end
        frame.RegisterForDrag = function() end
        frame.SetPoint = function() end
        frame.RegisterForClicks = function() end
        frame.Show = function() hudShown = true end
        frame.Hide = function() hudShown = false end
        frame.CreateTexture = function()
            return {
                SetAllPoints = function() end,
                SetColorTexture = function() end,
                SetSize = function() end,
                SetPoint = function() end,
                SetTexture = function() end,
            }
        end
        frame.CreateFontString = function()
            return {
                SetPoint = function() end,
                SetText = function(_, text) hudText = text end,
            }
        end
    end
    return frame
end

UIParent = {}
NUM_BAG_SLOTS = 1
C_Timer = { After = function(_, callback) timers[#timers + 1] = callback end }
C_AddOns = { GetAddOnMetadata = function() return "1.0.0" end }
C_AutoLoot = { SetUseAutoLootToggle = function(v) if v then autoLootToggleCalls = autoLootToggleCalls + 1 end end }
C_Spell = {
    GetSpellInfo = function(id)
        if id == 7620 or id == 1240983 or id == 999999 then return { name = "Fishing" } end
        return { name = "Wrath" }
    end,
}
C_CVar = {
    GetCVar = function(name) return cvars[name] end,
    SetCVar = function(name, value) cvars[name] = tostring(value) end,
}

local itemMeta = {
    [19970] = { class = 2, subclass = 20, ilvl = 65 }, -- Arcanite Fishing Pole
    [6365] = { class = 2, subclass = 20, ilvl = 10 },  -- Strong Fishing Pole
    [990001] = { class = 2, subclass = 20, ilvl = 70 }, -- Custom Forever fishing pole (not in static table)
    [19972] = { class = 4, subclass = 1, ilvl = 40 },  -- Lucky Fishing Hat
    [19969] = { class = 4, subclass = 1, ilvl = 40 },  -- Nat Pagle's Extreme Anglin' Boots
    [20001] = { class = 2, subclass = 4, ilvl = 60 },  -- Mainhand mace
    [20002] = { class = 4, subclass = 0, ilvl = 60 },  -- Offhand frill
    [20003] = { class = 4, subclass = 2, ilvl = 60 },  -- Normal helm
    [20004] = { class = 4, subclass = 2, ilvl = 60 },  -- Normal boots
    [20005] = { class = 4, subclass = 2, ilvl = 60 },  -- Fishing gloves (+5 Fishing)
    [20006] = { class = 4, subclass = 2, ilvl = 60 },  -- Normal gloves
}

C_Item = {
    GetItemInfoInstant = function(id)
        local m = itemMeta[id]
        if m then return id, nil, nil, nil, nil, m.class, m.subclass end
        return id, nil, nil, nil, nil, 4, 2
    end,
    GetItemInfo = function(linkOrID)
        local id = type(linkOrID) == "number" and linkOrID or tonumber(tostring(linkOrID):match("item:(%d+)"))
        local m = itemMeta[id]
        return "Item " .. tostring(id), "item:" .. tostring(id), 3, m and m.ilvl or 1, 1
    end,
    RequestLoadItemDataByID = function() end,
}

local unusableItems = {}
C_PlayerInfo = { CanUseItem = function(id) return not unusableItems[id] end }

C_Container = {
    GetContainerNumSlots = function(bag) return bags[bag] and 6 or 0 end,
    GetContainerItemInfo = function(bag, slot)
        local link = bags[bag] and bags[bag][slot]
        if not link then return nil end
        local id = tonumber(link:match("item:(%d+)"))
        return { itemID = id, hyperlink = link, isBound = true }
    end,
    PickupContainerItem = function(bag, slot)
        if cursorItem and cursorItem.invSlot then
            assert(not bags[bag][slot], "Expected free bag slot for unequip")
            bags[bag][slot] = cursorItem.link
            worn[cursorItem.invSlot] = nil
            cursorItem = nil
            return
        end
        cursorItem = { bag = bag, slot = slot, link = bags[bag][slot] }
    end,
}

PickupInventoryItem = function(invSlot)
    assert(not combat, "PickupInventoryItem called during combat")
    cursorItem = { invSlot = invSlot, link = worn[invSlot] }
end

ClearCursor = function() cursorItem = nil end
EquipCursorItem = function(invSlot)
    assert(not combat, "EquipCursorItem called during combat")
    assert(cursorItem and cursorItem.link, "EquipCursorItem with empty cursor")
    local prev = worn[invSlot]
    worn[invSlot] = cursorItem.link
    bags[cursorItem.bag][cursorItem.slot] = prev
    equipLog[#equipLog + 1] = { slot = invSlot, link = cursorItem.link }
    -- Simulate 2H fishing pole unequipping offhand into first free bag slot.
    local id = tonumber(cursorItem.link:match("item:(%d+)"))
    if invSlot == 16 and itemMeta[id] and itemMeta[id].subclass == 20 and worn[17] then
        local placed = false
        for s = 1, 6 do
            if not bags[0][s] then
                bags[0][s] = worn[17]
                worn[17] = nil
                placed = true
                break
            end
        end
        assert(placed, "No bag space for unequipped offhand")
    end
    cursorItem = nil
end

GetInventoryItemLink = function(_, slot) return worn[slot] end
GetInventoryItemID = function(_, slot) return worn[slot] and tonumber(worn[slot]:match("item:(%d+)")) end
UnitClass = function() return "Druid", "DRUID" end
InCombatLockdown = function() return combat end
IsMounted = function() return mounted end
IsSwimming = function() return swimming end
UnitIsDeadOrGhost = function() return dead end
GetShapeshiftFormID = function() return shapeshiftForm end
SetOverrideBinding = function(_, _, key, command)
    assert(not combat, "SetOverrideBinding called during combat")
    overrides[key] = { kind = "command", value = command }
end
SetOverrideBindingSpell = function(_, _, key, spell)
    assert(not combat, "SetOverrideBindingSpell called during combat")
    overrides[key] = { kind = "spell", value = spell }
end
ClearOverrideBindings = function()
    assert(not combat, "ClearOverrideBindings called during combat")
    overrides = {}
end
SetBinding = function(key, command)
    savedBindings[key] = command
    return true
end
GetBindingKey = function(command)
    local keys = {}
    for key, action in pairs(savedBindings) do
        if action == command then keys[#keys + 1] = key end
    end
    return table.unpack(keys)
end
GetCurrentBindingSet = function() return 1 end
SaveBindings = function() end
SlashCmdList = {}

assert(loadfile("BlipKit/Core.lua"))("BlipKit", ns)
assert(loadfile("BlipKit/Items.lua"))("BlipKit", ns)
assert(loadfile("BlipKit/Fishing.lua"))("BlipKit", ns)

local function fire(name, ...)
    assert(registered[name], "Unregistered event: " .. name)
    scripts.OnEvent(nil, name, ...)
end

local function flushTimers()
    local batch = timers
    timers = {}
    for _, cb in ipairs(batch) do cb() end
end

-- Equip normal Balance Druid gear (MH + OH + helm + boots + gloves), carry two poles + fishing hat/boots.
worn[1] = "item:20003"
worn[8] = "item:20004"
worn[10] = "item:20006"
worn[16] = "item:20001"
worn[17] = "item:20002"
bags[0][1] = "item:6365"  -- Strong Fishing Pole (+5)
bags[0][2] = "item:19970" -- Arcanite Fishing Pole (+35)
bags[0][3] = "item:19972" -- Lucky Fishing Hat
bags[0][4] = "item:19969" -- Nat Pagle's Extreme Anglin' Boots
bags[1][1] = "item:20005" -- Enchanted fishing gloves

fire("ADDON_LOADED", "BlipKit")
fire("PLAYER_LOGIN")
flushTimers()

-- 1. Defaults and key normalization.
assert(ns.IsEnabled("fishing"))
assert(not ns.Fishing.IsActive())
assert(ns.Fishing.NormalizeKey("mwd") == "MOUSEWHEELDOWN")
assert(ns.Fishing.NormalizeKey("shift-wheeldown") == "SHIFT-MOUSEWHEELDOWN")
assert(ns.Fishing.IsFishingSpell(7620) and ns.Fishing.IsFishingSpell(1240983) and ns.Fishing.IsFishingSpell(999999))
assert(not ns.Fishing.IsFishingSpell(5176))
assert(ns.Fishing.IsFishingPole(990001))
local _, bigIronRank = ns.Fishing.IsFishingPole(6367)
local _, ravagedRank = ns.Fishing.IsFishingPole(285094)
assert(bigIronRank > ravagedRank, "Big Iron (+20) must outrank Ravaged Fishing Pole (+15)")

-- 2. Toggle ON via Bindings.xml entry point: equips best pole + hat + boots, saves MH+OH, sets CVars & MOUSEWHEELDOWN cast.
BlipKit_ToggleFishing()
assert(ns.Fishing.IsActive())
assert(worn[16] == "item:19970", "Expected Arcanite Fishing Pole, got " .. tostring(worn[16]))
assert(worn[17] == nil, "Expected offhand unequipped when 2H pole equipped")
assert(worn[1] == "item:19972" and worn[8] == "item:19969")
assert(cvars.SoftTargetInteract == "3" and cvars.SoftTargetInteractArc == "2" and cvars.SoftTargetInteractRange == "45")
assert(cvars.autoLootDefault == "1" and autoLootToggleCalls == 1)
assert(overrides.MOUSEWHEELDOWN and overrides.MOUSEWHEELDOWN.kind == "spell" and overrides.MOUSEWHEELDOWN.value == "Fishing")
assert(hudShown and hudText == "Fishing: Cast [MOUSEWHEELDOWN]")

do
    local secret = {}
    issecretvalue = function(value) return rawequal(value, secret) end
    local getSpellInfo = C_Spell.GetSpellInfo
    C_Spell.GetSpellInfo = function(id)
        assert(not issecretvalue(id), "spell name lookup cannot accept a secret spell ID")
        if id == 42 then return { name = secret } end
        return getSpellInfo(id)
    end
    fire("UNIT_SPELLCAST_SENT", secret, nil, "unknown", 7620)
    fire("UNIT_SPELLCAST_SENT", "player", nil, "unknown", secret)
    fire("UNIT_SPELLCAST_CHANNEL_START", "player", "unknown", secret)
    fire("UNIT_SPELLCAST_CHANNEL_STOP", "player", "unknown", secret)
    fire("UNIT_SPELLCAST_FAILED", "player", "unknown", secret)
    fire("UNIT_SPELLCAST_FAILED_QUIET", secret, "unknown", 7620)
    assert(not ns.Fishing.IsFishingSpell(42))
    assert(overrides.MOUSEWHEELDOWN.kind == "spell", "secret casts must not change the active binding")
    combat = true
    fire("PLAYER_REGEN_DISABLED")
    cvars.SoftTargetInteractArc = "1"
    fire("UNIT_SPELLCAST_CHANNEL_START", "player", "cast-in-combat", 7620)
    assert(cvars.SoftTargetInteractArc == "1", "channel events cannot change the CVar in combat")
    fire("UNIT_SPELLCAST_FAILED", "player", "cast-in-combat", 7620)
    combat = false
    fire("PLAYER_REGEN_ENABLED")
    assert(overrides.MOUSEWHEELDOWN.kind == "spell")
    C_Spell.GetSpellInfo, issecretvalue = getSpellInfo, nil
    print("Fishing module: restricted spellcast payloads and combat CVar writes passed")
end

-- 3. Cast -> Channel Start (Forever spell ID) -> Reel -> Channel Stop with mousewheel debounce + Loot.
fire("UNIT_SPELLCAST_SENT", "player", nil, "cast-1", 1240983)
assert(overrides.MOUSEWHEELDOWN and overrides.MOUSEWHEELDOWN.kind == "command" and overrides.MOUSEWHEELDOWN.value == "INTERACTTARGET")
assert(hudText == "Fishing: Reel [MOUSEWHEELDOWN]")

fire("UNIT_SPELLCAST_CHANNEL_START", "player", "cast-1", 1240983)
assert(overrides.MOUSEWHEELDOWN.value == "INTERACTTARGET")

fire("UNIT_SPELLCAST_CHANNEL_STOP", "player", "cast-1", 1240983)
-- Debounce keeps INTERACTTARGET briefly so a second scroll-wheel tick doesn't recast over loot.
assert(overrides.MOUSEWHEELDOWN.value == "INTERACTTARGET")
fire("LOOT_OPENED")
flushTimers()
-- Still looting: stays INTERACTTARGET until LOOT_CLOSED.
assert(overrides.MOUSEWHEELDOWN.value == "INTERACTTARGET")
fire("LOOT_CLOSED")
assert(overrides.MOUSEWHEELDOWN.kind == "spell" and overrides.MOUSEWHEELDOWN.value == "Fishing")

-- 4. Failed cast immediately returns to Cast binding.
fire("UNIT_SPELLCAST_SENT", "player", nil, "cast-2", 7620)
assert(overrides.MOUSEWHEELDOWN.value == "INTERACTTARGET")
fire("UNIT_SPELLCAST_FAILED", "player", "cast-2", 7620)
assert(overrides.MOUSEWHEELDOWN.kind == "spell" and overrides.MOUSEWHEELDOWN.value == "Fishing")

-- 5. Mounted, Druid Travel Form, Swimming, and Dead suspend override binding cleanly.
mounted = true
fire("PLAYER_MOUNT_DISPLAY_CHANGED")
assert(overrides.MOUSEWHEELDOWN == nil and hudText == "Fishing: Paused (Mounted)")
mounted = false
shapeshiftForm = 3 -- Travel Form
fire("UPDATE_SHAPESHIFT_FORM")
assert(overrides.MOUSEWHEELDOWN == nil and hudText == "Fishing: Paused (Shapeshifted)")
shapeshiftForm = 0
swimming = true
fire("PLAYER_ENTERING_WORLD")
assert(overrides.MOUSEWHEELDOWN == nil and hudText == "Fishing: Paused (Swimming)")
swimming = false
dead = true
fire("PLAYER_DEAD")
assert(overrides.MOUSEWHEELDOWN == nil and hudText == "Fishing: Paused (Dead)")
dead = false
fire("PLAYER_ALIVE")
assert(overrides.MOUSEWHEELDOWN and overrides.MOUSEWHEELDOWN.kind == "spell")

-- 6. Combat start clears fishing override before lockdown; toggle OFF defers until PLAYER_REGEN_ENABLED.
fire("PLAYER_REGEN_DISABLED")
assert(overrides.MOUSEWHEELDOWN == nil and hudText == "Fishing: Combat")
combat = true
BlipKit_ToggleFishing()
assert(ns.Fishing.IsActive(), "Should stay active until combat ends")
combat = false
equipLog = {}
fire("PLAYER_REGEN_ENABLED")
assert(not ns.Fishing.IsActive())
assert(overrides.MOUSEWHEELDOWN == nil and not hudShown)
assert(cvars.SoftTargetInteract == "1" and cvars.SoftTargetInteractArc == "0" and cvars.autoLootDefault == "0")
-- Mainhand restored BEFORE offhand, plus hat and boots restored.
assert(worn[16] == "item:20001" and worn[17] == "item:20002")
assert(worn[1] == "item:20003" and worn[8] == "item:20004")
local mhOrder, ohOrder
for i, entry in ipairs(equipLog) do
    if entry.slot == 16 then mhOrder = i end
    if entry.slot == 17 then ohOrder = i end
end
assert(mhOrder and ohOrder and mhOrder < ohOrder, "Mainhand must be restored before offhand")

-- 7. Custom keybinds, custom gear save (enchanted gloves), togglekey, HUD toggle, and /bk disable teardown.
SlashCmdList.BLIPKIT("fishing key MOUSEWHEELUP")
SetBinding("F6", "BLIPKIT_FISHING_TOGGLE")
SetBinding("F7", "BLIPKIT_FISHING_TOGGLE")
SlashCmdList.BLIPKIT("fishing togglekey F8")
assert(savedBindings.F8 == "BLIPKIT_FISHING_TOGGLE")
assert(not savedBindings.F6 and not savedBindings.F7, "Old toggle bindings must be removed")
-- Equip enchanted fishing gloves + save slot 10, then swap back to normal gloves before activating.
worn[10] = "item:20005"
bags[1][1] = "item:20006"
SlashCmdList.BLIPKIT("fishing save hands")
worn[10] = "item:20006"
bags[1][1] = "item:20005"

SlashCmdList.BLIPKIT("fish on")
assert(ns.Fishing.IsActive())
assert(worn[10] == "item:20005", "Expected saved fishing gloves to equip")
assert(worn[16] == "item:19970", "Expected auto-detected pole alongside saved gloves")
assert(overrides.MOUSEWHEELUP and overrides.MOUSEWHEELUP.kind == "spell")

ns.Fishing.SetAutoLoot(false)
assert(not BlipKitDB.modules.fishing.autoLoot and cvars.autoLootDefault == "0")
ns.Fishing.SetAutoLoot(true)
assert(BlipKitDB.modules.fishing.autoLoot and cvars.autoLootDefault == "1")
combat = true
ns.Fishing.SetAutoLoot(false)
assert(cvars.autoLootDefault == "1", "Active auto-loot changes wait until combat ends")
combat = false
fire("PLAYER_REGEN_ENABLED")
assert(cvars.autoLootDefault == "0")
ns.Fishing.SetAutoLoot(true)

-- Logout restores CVars cleanly while preserving active state for reload.
fire("PLAYER_LOGOUT")
assert(cvars.SoftTargetInteract == "1" and cvars.autoLootDefault == "0")

-- Disabling the module tears down active fishing mode and restores gear.
SlashCmdList.BLIPKIT("disable fishing")
assert(not ns.IsEnabled("fishing") and not ns.Fishing.IsActive())
assert(overrides.MOUSEWHEELUP == nil)
assert(worn[10] == "item:20006" and worn[16] == "item:20001" and worn[17] == "item:20002")

-- 8. Empty slot and previously equipped weaker pole are both restored on exit.
SlashCmdList.BLIPKIT("enable fishing")
SlashCmdList.BLIPKIT("fishing clear")
worn[1] = nil
worn[16] = "item:6365"
worn[17] = nil
bags[0][1] = nil
SlashCmdList.BLIPKIT("fishing on")
assert(worn[1] == "item:19972" and worn[16] == "item:19970")
SlashCmdList.BLIPKIT("fishing off")
assert(worn[1] == nil, "Expected previously empty head slot to be unequipped")
assert(worn[16] == "item:6365", "Expected previously equipped pole to be restored")

-- 9. Unusable stronger pole is skipped in favor of a usable carried pole.
worn[16] = "item:20001"
bags[0][1] = "item:6365"
unusableItems[19970] = true
SlashCmdList.BLIPKIT("fishing on")
assert(worn[16] == "item:6365", "Expected usable Strong Fishing Pole when Arcanite is unusable")
SlashCmdList.BLIPKIT("fishing off")
unusableItems[19970] = nil

-- 10. Shared toggle/action key is rejected via slash commands and never overridden at runtime.
SlashCmdList.BLIPKIT("fishing key F8")
assert(BlipKitDB.modules.fishing.actionKey == "MOUSEWHEELUP", "Action key must not match toggle key")
SlashCmdList.BLIPKIT("fishing togglekey MOUSEWHEELUP")
assert(savedBindings.F8 == "BLIPKIT_FISHING_TOGGLE" and not savedBindings.MOUSEWHEELUP,
    "Toggle key must not match action key")
SetBinding("F8")
SetBinding("MOUSEWHEELUP", "BLIPKIT_FISHING_TOGGLE")
SlashCmdList.BLIPKIT("fishing on")
assert(overrides.MOUSEWHEELUP == nil and hudText == "Fishing: Key conflict (MOUSEWHEELUP)")
-- Rebinding the toggle away in Key Bindings fires UPDATE_BINDINGS and restores casting.
SetBinding("MOUSEWHEELUP")
SetBinding("F8", "BLIPKIT_FISHING_TOGGLE")
fire("UPDATE_BINDINGS")
assert(overrides.MOUSEWHEELUP and overrides.MOUSEWHEELUP.kind == "spell" and overrides.MOUSEWHEELUP.value == "Fishing")
SlashCmdList.BLIPKIT("fishing off")

print("Fishing module: all assertions passed")
