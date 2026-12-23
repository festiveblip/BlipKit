local function find(parent, predicate)
    for _, child in ipairs({ parent:GetChildren() }) do
        if child:IsVisible() then
            if predicate(child) then return child end
            local nested = find(child, predicate)
            if nested then return nested end
        end
    end
end

local function control(parent, caption)
    return assert(find(parent, function(frame)
        if frame:GetObjectType() ~= "Button" and frame:GetObjectType() ~= "CheckButton" then return end
        if frame:GetText() == caption then return true end
        for _, region in ipairs({ frame:GetRegions() }) do
            if region:GetObjectType() == "FontString" and region:GetText() == caption then return true end
        end
    end), "Visible control not found: " .. caption)
end

local function chat(message)
    ChatFrame1EditBox:SetText(message)
    ChatFrame1EditBox:ParseText(1)
end

local function open()
    chat("/bk")
    return assert(BlipKitSettingsWindow:IsShown() and BlipKitSettingsWindow)
end

local window = open()
assert(BlipKitDB.markers)
control(window, "Show item markers and tooltip lines"):Click()
assert(not BlipKitDB.markers)
chat("/bk toggle")
assert(BlipKitDB.markers and control(window, "Show item markers and tooltip lines"):GetChecked())

local launcher = assert(LibStub("LibDataBroker-1.1"):GetDataObjectByName("BlipKit"))
assert(launcher.type == "launcher" and launcher.OnTooltipShow)
local minimap = assert(LibStub("LibDBIcon-1.0"):GetMinimapButton("BlipKit"))
assert(minimap:GetName() == "LibDBIcon10_BlipKit" and not BlipKitMinimapButton)
assert(minimap.dataObject == launcher and minimap.db == BlipKitDB.minimap)
assert(minimap:GetParent() == Minimap and minimap:GetWidth() >= 20)
local originalPoint, originalRelative, originalRelativePoint, originalX, originalY = minimap:GetPoint()
minimap:ClearAllPoints()
minimap:SetPoint("TOPLEFT", Minimap, "BOTTOMLEFT", 19, -6)
control(window, "Show the BlipKit minimap button"):Click()
assert(not minimap:IsShown() and BlipKitDB.minimap.hide)
control(window, "Show the BlipKit minimap button"):Click()
assert(minimap:IsShown() and not BlipKitDB.minimap.hide)
local point, relative, relativePoint, x, y = minimap:GetPoint()
assert(minimap:GetNumPoints() == 1 and point == "TOPLEFT" and relative == Minimap and relativePoint == "BOTTOMLEFT"
    and x == 19 and y == -6, "Showing the launcher must preserve the minimap collector's row anchor")
minimap:ClearAllPoints()
minimap:SetPoint(originalPoint, originalRelative, originalRelativePoint, originalX, originalY)
local originalCursor, previousPosition = GetCursorPosition, BlipKitDB.minimap.minimapPos
local centerX, centerY = Minimap:GetCenter()
local scale = Minimap:GetEffectiveScale()
GetCursorPosition = function() return (centerX + 30) * scale, centerY * scale end
minimap:GetScript("OnDragStart")(minimap)
minimap:GetScript("OnUpdate")(minimap)
minimap:GetScript("OnDragStop")(minimap)
GetCursorPosition = originalCursor
assert(previousPosition ~= BlipKitDB.minimap.minimapPos and math.abs(BlipKitDB.minimap.minimapPos) < 0.001)
minimap:ClearAllPoints()
minimap:SetPoint("TOPLEFT", Minimap, "BOTTOMLEFT", 19, -6)
control(window, "Reset button position"):Click()
assert(BlipKitDB.minimap.minimapPos == previousPosition)
local resetPoint, resetRelative, resetRelativePoint, resetX, resetY = minimap:GetPoint()
assert(minimap:GetNumPoints() == 1 and resetPoint == originalPoint and resetRelative == originalRelative
    and resetRelativePoint == originalRelativePoint and resetX == originalX and resetY == originalY,
    "Reset must replace the collector's anchor with the default minimap anchor")
window:Hide()
minimap:Click("RightButton")
assert(not window:IsShown())
minimap:Click("LeftButton")
assert(window:IsShown())
window:Hide()
chat("/blip")
assert(window:IsShown())
window:Hide()

Settings.OpenToCategory(BlipKitAddonOptions.categoryID)
assert(BlipKitAddonOptions:IsVisible())
control(BlipKitAddonOptions, "Open BlipKit Settings"):Click()
assert(window:IsVisible())

local modules = BlipKitDB.modules
control(window, "Group Loot Rolls"):Click()
local lootRollToggle = control(window, "Enable Group Loot Rolls")
lootRollToggle:Click()
assert(not modules.lootrolls.enabled)
lootRollToggle:Click()
assert(modules.lootrolls.enabled)
for _, module in ipairs({
    { "tsm", "TSM Markers" }, { "gear", "Gear Upgrades" }, { "dungeons", "Dungeon Browser" },
    { "dialogkey", "DialogKey" }, { "procs", "Proc Alerts" }, { "killindicator", "Kill Indicator" },
    { "trinkets", "Trinket Menu" }, { "fishing", "Fishing" },
    { "guidetarget", "Guide Target" },
    { "onyxia", "Onyxia Buff Alert" },
    { "combattext", "Combat Text" },
}) do
    control(window, module[2]):Click()
    local toggle = control(window, "Enable " .. module[2])
    toggle:Click()
    assert(not modules[module[1]].enabled, module[1])
    toggle:Click()
    assert(modules[module[1]].enabled, module[1])
end

control(window, "Unlock the Combat Text anchor"):Click()
assert(modules.combattext.locked and BlipKitCombatTextAnchor:IsVisible())
control(window, "Lock the Combat Text anchor"):Click()
assert(modules.combattext.locked and not BlipKitCombatTextAnchor:IsShown())
control(window, "Reset anchor position"):Click()
assert(not modules.combattext.position)

local guideBinding = "CLICK BlipKitGuideTargetButton:LeftButton"
local oldTab = GetBindingAction("TAB")
assert(SetBindingClick("TAB", "BlipKitGuideTargetButton", "LeftButton"))
assert(GetBindingAction("TAB") == guideBinding)
local polestarTarget = CreateFrame("Button", "PolestarTargetButton", UIParent, "SecureActionButtonTemplate")
polestarTarget:SetAttribute("type", "macro")
polestarTarget:SetAttribute("macrotext", "/targetexact Guide Target smoke test")
polestarTarget:Hide()
chat("/bk disable guidetarget")
chat("/bk enable guidetarget")
assert(BlipKitGuideTargetButton:GetAttribute("*macrotext1") == polestarTarget:GetAttribute("macrotext"))
polestarTarget:SetAttribute("macrotext", nil)
chat("/bk disable guidetarget")
chat("/bk enable guidetarget")
assert(BlipKitGuideTargetButton:GetAttribute("*macrotext1") == nil)
PolestarTargetButton = nil
SetBinding("TAB", oldTab ~= "" and oldTab or nil)

control(window, "Log Combat Text events in chat"):Click()
assert(modules.combattext.debug)
control(window, "Log Combat Text events in chat"):Click()
assert(not modules.combattext.debug)
local combatTextSize = assert(find(window, function(frame) return frame:GetObjectType() == "Slider" end))
combatTextSize:SetValue(28)
assert(modules.combattext.fontSize == 28)
assert(not BlipKitCombatTextAnchor:IsShown(), "Adjusting the font size must not unlock the anchor")
control(window, "Unlock the Combat Text anchor"):Click()
assert(BlipKitCombatTextAnchor:IsVisible())
control(window, "Close"):Click()
assert(not window:IsShown() and not BlipKitCombatTextAnchor:IsShown(), "Closing settings relocks the anchor")
chat("/bk")
control(window, "Combat Text"):Click()
assert(control(window, "Unlock the Combat Text anchor"):IsVisible() and not BlipKitCombatTextAnchor:IsShown(),
    "Reopening settings keeps the anchor locked")
chat("/bk ct unlock")
assert(BlipKitCombatTextAnchor:IsVisible())
window:Hide()
assert(not BlipKitCombatTextAnchor:IsShown(), "Hiding settings by any path relocks the anchor")
chat("/bk")
control(window, "Fishing"):Click()

control(window, "Show the draggable fishing HUD"):Click()
assert(not modules.fishing.hud)
control(window, "Enable auto-loot during Fishing Mode"):Click()
assert(not modules.fishing.autoLoot)
chat("/bk fishing togglekey F8")
local toggleKey = assert(find(window, function(frame)
    return frame:GetObjectType() == "EditBox" and frame:GetText() == "F8"
end))
toggleKey:SetText("F9")
toggleKey:GetScript("OnEnterPressed")(toggleKey)
assert(GetBindingAction("F9") == "BLIPKIT_FISHING_TOGGLE")
assert(GetBindingAction("F8") ~= "BLIPKIT_FISHING_TOGGLE")
local gearSlots = assert(find(window, function(frame)
    return frame:GetObjectType() == "EditBox" and frame:GetWidth() == 290
end))
local inventoryLink = GetInventoryItemLink
GetInventoryItemLink = function(unit, slot)
    if unit == "player" and slot == 16 then return "item:6256" end
    return inventoryLink(unit, slot)
end
gearSlots:SetText("")
gearSlots:GetScript("OnEnterPressed")(gearSlots)
assert(modules.fishing.gear[16] == "item:6256", "Blank Enter should auto-detect gear")
control(window, "Clear set"):Click()
gearSlots:SetText("  ")
control(window, "Save gear"):Click()
GetInventoryItemLink = inventoryLink
assert(modules.fishing.gear[16] == "item:6256", "Save gear should also auto-detect gear")

control(window, "Trinket Menu"):Click()
control(window, "Stack trinkets vertically"):Click()
assert(not modules.trinkets.vertical)
control(window, "DialogKey"):Click()
local input = assert(find(window, function(frame) return frame:GetObjectType() == "EditBox" end))
input:SetText("F8")
control(window, "Apply"):Click()
assert(modules.dialogkey.key == "F8")

control(window, "Kill Indicator"):Click()
assert(control(window, "Enable Kill Indicator"):GetChecked())
local showBite = control(window, "Show Ferocious Bite damage")
assert(showBite:GetChecked())
showBite:Click()
assert(not modules.killindicator.bite and modules.killindicator.enabled)
showBite:Click()
assert(modules.killindicator.bite)
assert(not find(window, function(frame) return frame:GetObjectType() == "Slider" end), "Kill Indicator no longer has a threshold slider")

control(window, "Proc Alerts"):Click()
control(window, "Combat Only"):Click()
assert(modules.procs.combatOnly)
control(window, "Pop out"):Click()
assert(BlipKitProcAlerts:IsVisible())
assert(control(BlipKitProcAlerts, "Combat Only"):GetChecked())
BlipKitProcAlerts:Hide()

open()
control(window, "Dungeon Browser"):Click()
control(window, "Open Dungeon Browser"):Click()
assert(BlipKitDungeons:IsVisible() and not window:IsShown())
local dungeonDropdown = assert(find(BlipKitDungeons, function(frame)
    return frame.GetMenuDescription and frame:GetMenuDescription()
end), "Dungeon selector not found")
local hideLowLevel = control(BlipKitDungeons, "Hide low-level dungeons")
assert(not hideLowLevel:GetChecked() and not modules.dungeons.hideLowLevel)
local function instanceChoices()
    local names, labels = {}, {}
    for _, option in dungeonDropdown:GetMenuDescription():EnumerateElementDescriptions() do
        local instance = option:GetData()
        if instance then
            names[#names + 1] = instance.name
            labels[instance.name] = MenuUtil.GetElementText(option)
        end
    end
    return names, labels
end

local unitLevel, difficultyColor, trivialRange = UnitLevel, GetQuestDifficultyColor, UnitQuestTrivialLevelRange
local playerLevel = 20
UnitLevel = function(unit) if unit == "player" then return playerLevel end return unitLevel(unit) end
GetQuestDifficultyColor, UnitQuestTrivialLevelRange = nil, function() return 5 end
dungeonDropdown:GenerateMenu()
local dungeonNames, dungeonLabels = instanceChoices()
assert(dungeonNames[1] == "Blackrock Spire: Upper", dungeonNames[1])
assert(dungeonLabels["Ragefire Chasm"] == "Ragefire Chasm (|cff80808013|r-|cffffd10018|r)", dungeonLabels["Ragefire Chasm"])
assert(dungeonLabels["Wailing Caverns"] == "Wailing Caverns (|cff40bf4015|r-|cffff804024|r)", dungeonLabels["Wailing Caverns"])
assert(dungeonLabels.Scholomance == "Scholomance (|cffff1a1a58|r-|cffff1a1a60|r)", dungeonLabels.Scholomance)

GetQuestDifficultyColor = function(level)
    if level < playerLevel then return { r = 0.25, g = 0.25, b = 0.25 } end
    return { r = 1, g = 1, b = 0 }
end
hideLowLevel:Click()
assert(modules.dungeons.hideLowLevel)
local _, filtered = instanceChoices()
assert(not filtered["Ragefire Chasm"] and filtered["The Hall of Thanes"] and filtered["Molten Core"])
assert(filtered["The Hall of Thanes"] == "The Hall of Thanes (|cff40404013|r-|cffffff0020|r)")
chat("/bk dg Ragefire Chasm")
assert(dungeonDropdown:GetText() == "Ragefire Chasm (|cff40404013|r-|cff40404018|r)")

playerLevel = 100
dungeonDropdown:GenerateMenu()
local _, noDungeons = instanceChoices()
assert(not noDungeons.Scholomance and noDungeons["Molten Core"])
playerLevel = 0
dungeonDropdown:GenerateMenu()
local _, unknownLevel = instanceChoices()
assert(unknownLevel["Ragefire Chasm"] == "Ragefire Chasm (13-18)")
BlipKitDungeons:Hide()
chat("/bk dg")
assert(hideLowLevel:GetChecked() and modules.dungeons.hideLowLevel)
hideLowLevel:Click()
assert(not modules.dungeons.hideLowLevel)
UnitLevel, GetQuestDifficultyColor, UnitQuestTrivialLevelRange = unitLevel, difficultyColor, trivialRange
print("BLIPKIT DUNGEONS: order, difficulty colors, saved filter and direct selection passed")
BlipKitDungeons:Hide()
open()
control(window, "Sparkles"):Click()

control(window, "Chat Settings"):Click()
local applyChat = control(window, "Apply snapshot")
assert(not applyChat:IsEnabled())
control(window, "Save from this character"):Click()
local source, snapshot = next(BlipKitAccountDB.chatSnapshots)
assert(source and snapshot.windows[1])
assert(applyChat:IsEnabled())
local changedName = "Alt Chat"
FCF_SetWindowName(ChatFrame1, changedName)
applyChat:Click()
local confirm = assert(StaticPopup_FindVisible("BLIPKIT_APPLY_CHAT_SETTINGS"))
confirm:GetButton2():Click()
assert(GetChatWindowInfo(1) == changedName)
applyChat:Click()
confirm = assert(StaticPopup_FindVisible("BLIPKIT_APPLY_CHAT_SETTINGS"))
confirm:GetButton1():Click()
assert(GetChatWindowInfo(1) == snapshot.windows[1].name)
control(window, "Delete snapshot"):Click()
assert(not next(BlipKitAccountDB.chatSnapshots) and not applyChat:IsEnabled())

print("BLIPKIT SETTINGS: all assertions passed")
