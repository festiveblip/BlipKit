local ns, scripts, registered = {}, {}, {}
local timers, worn, bags = {}, {}, { [0] = {}, [6] = {} }
local playerBank, overlay
local keyboard, combat, keyboardFocus, modifier
local testSparkles
do
    local sparklesFrame, sparklesTicker, sparklesLoginRetry, sparklesReapply
    local questCVar = "outlineModeShowLootEffectWhenDisabled"
    local cvars = {
        [questCVar] = "0", SoftTargetInteract = "0", SoftTargetNameplateInteract = "0",
        SoftTargetIconGameObject = "0", SoftTargetIconInteract = "0", SoftTargetInteractRange = "10",
        SoftTargetInteractArc = "0", SoftTargetInteractOnlyInRange = "1",
        SoftTargetInteractRangeIsHard = "1", autoLootDefault = "0",
    }
    local locked, softTarget, position, blockedWrites = false, nil, 0, 0
    local icon = {}
    local softPlate = { UnitFrame = { SoftTargetFrame = { Icon = icon } } }

    local function region()
        return {
            ClearAllPoints = function() end,
            SetPoint = function(self, point, parent, relative, x, y) self.point = { point, parent, relative, x, y } end,
            SetAllPoints = function() end,
            SetSize = function() end,
            SetTexture = function() end,
            SetTexCoord = function() end,
            SetColorTexture = function() end,
            SetBlendMode = function() end,
            SetVertexColor = function(self, ...) self.color = { ... } end,
            SetText = function(self, text) self.text = text end,
            SetShown = function(self, visible) self.shown = visible end,
        }
    end

    CreateFrame = function(_, _, parent)
        local frame = region()
        frame.glints = {}
        function frame:SetFrameStrata(strata)
            self.strata = strata
            if strata == "MEDIUM" and parent == UIParent then sparklesFrame = self end
        end
        function frame:RegisterEvent(event) registered[event] = true end
        function frame:SetScript(name, callback)
            self[name] = callback
            if name == "OnEvent" or name == "OnKeyDown" then scripts[name] = callback end
        end
        frame.HookScript = frame.SetScript
        function frame:CreateFontString() self.label = region(); return self.label end
        function frame:CreateTexture()
            local texture = region()
            self.glints[#self.glints + 1] = texture
            return texture
        end
        function frame:Show() self.shown = true end
        function frame:Hide() self.shown = false end
        function frame:IsShown() return self.shown end
        function frame:EnableKeyboard(enabled) if enabled then keyboard = self end end
        function frame:SetPropagateKeyboardInput(propagate) self.propagate = propagate end
        function frame:GetFrameLevel() return 1 end
        local noop = function() end
        for _, method in ipairs({ "SetMovable", "SetClampedToScreen", "SetAllPoints", "EnableMouse", "SetBackdrop",
            "SetBackdropColor", "SetHighlightTexture", "SetAttribute", "RegisterForClicks", "RegisterForDrag",
            "SetFrameLevel", "SetAlpha", "SetCooldown" }) do frame[method] = noop end
        return frame
    end
    C_Timer = {
        After = function(delay, callback)
            if delay == 5 then sparklesLoginRetry = callback else timers[#timers + 1] = callback end
        end,
        NewTimer = function(delay, callback)
            assert(delay == 1)
            sparklesReapply = { run = callback, Cancel = function(self) self.cancelled = true end }
            return sparklesReapply
        end,
        NewTicker = function(delay, callback)
            assert(delay > 0)
            sparklesTicker = callback
        end,
    }
    C_CVar = {
        GetCVar = function(name) return cvars[name] end,
        SetCVar = function(name, value)
            if locked then blockedWrites = blockedWrites + 1; return end
            cvars[name] = value
            scripts.OnEvent(nil, "CVAR_UPDATE", name, value)
        end,
    }
    InCombatLockdown = function() return locked or combat end
    UnitAffectingCombat = InCombatLockdown
    GetTime = function() return 0 end
    UnitPosition = function() return position, 0 end
    local function activeSoftTarget(unit)
        return unit == "softinteract" and cvars.SoftTargetInteract == "3" and softTarget
    end
    UnitIsGameObject = function(unit) local target = activeSoftTarget(unit); return target and target.object == true end
    UnitExists = function(unit) local target = activeSoftTarget(unit); return target and not target.object end
    UnitIsDead = function(unit) local target = activeSoftTarget(unit); return target and target.dead == true end
    UnitIsPlayer = function(unit) local target = activeSoftTarget(unit); return target and target.player == true end
    UnitPlayerControlled = UnitIsPlayer
    UnitCanAttack = function(source, unit)
        assert(source == "player")
        local target = activeSoftTarget(unit)
        return target and target.attackable == true
    end
    UnitIsInInteractRange = function(unit) local target = activeSoftTarget(unit); return target and target.inRange end
    UnitName = function(unit) local target = activeSoftTarget(unit); return target and target.name end
    C_NamePlate = { GetNamePlateForUnit = function(unit) return activeSoftTarget(unit) and softPlate end }
    C_QuestLog = { UnitIsRelatedToActiveQuest = function(unit)
        local target = activeSoftTarget(unit)
        return target and target.quest
    end }
    UIParent = { CreateTexture = function()
        return { Hide = function() end, GetTexture = function(self) return self.cursor end }
    end }
    SetUnitCursorTexture = function(texture, unit)
        local target = activeSoftTarget(unit)
        texture.cursor = target and target.cursor
        return texture.cursor ~= nil
    end
    function testSparkles(event)
        assert(cvars[questCVar] == "1" and cvars.SoftTargetInteract == "3")
        assert(cvars.SoftTargetIconGameObject == "1" and cvars.SoftTargetIconInteract == "1"
            and cvars.SoftTargetInteractRange == "60" and cvars.SoftTargetInteractArc == "2"
            and cvars.SoftTargetInteractOnlyInRange == "0")
        cvars[questCVar] = "0"
        sparklesLoginRetry()
        assert(cvars[questCVar] == "1", "late login settings are reset")
        cvars[questCVar], cvars.SoftTargetIconGameObject = "0", "0"
        event("CVAR_UPDATE", "GRAPHICSQUALITY")
        assert(cvars[questCVar] == "0")
        local presetTimer = sparklesReapply
        event("CVAR_UPDATE", "raidGraphicsQuality")
        assert(presetTimer.cancelled and sparklesReapply ~= presetTimer)
        sparklesReapply.run()
        assert(cvars[questCVar] == "1" and cvars.SoftTargetIconGameObject == "1")

        softTarget = { object = true, name = "Peacebloom", cursor = "Cursor_Crosshair_GatherHerbs_64", inRange = false }
        event("PLAYER_SOFT_INTERACT_CHANGED")
        local glint = sparklesFrame.glints[1]
        assert(cvars.SoftTargetNameplateInteract == "1" and sparklesFrame.shown
            and sparklesFrame.point[2] == softPlate and sparklesFrame.label.point[2] == icon
            and sparklesFrame.label.text == "Peacebloom" and glint.shown)
        assert(glint.color[2] > glint.color[1] and glint.color[4] < 0.30)
        softTarget.inRange = true
        sparklesTicker()
        assert(glint.color[4] > 0.30, "an in-range herb glows brighter")
        local before = glint.point[4]
        sparklesFrame:OnUpdate(0.25)
        assert(glint.point[4] ~= before, "glints animate")
        softTarget.cursor = "Cursor_Crosshair_UnableMine_64"
        softTarget.name = "Copper Vein"
        event("PLAYER_SOFT_INTERACT_CHANGED")
        assert(glint.color[1] == glint.color[2] and glint.color[2] == glint.color[3], "blocked ore is grey")
        softTarget.cursor = "Mine"
        sparklesTicker()
        assert(glint.color[1] > glint.color[2] and sparklesFrame.label.text == "Copper Vein")

        local plateAPI, secret = C_NamePlate, {}
        issecretvalue = function(value) return rawequal(value, secret) end
        C_NamePlate = nil
        event("NAME_PLATE_UNIT_REMOVED", "nameplate1")
        C_NamePlate = { GetNamePlateForUnit = function() error("nameplate became inaccessible") end }
        event("NAME_PLATE_UNIT_REMOVED", secret)
        event("NAME_PLATE_UNIT_REMOVED", "nameplate1")
        assert(sparklesFrame.shown)
        C_NamePlate, issecretvalue = plateAPI, nil

        local originalPrint = print
        print = function() end
        SlashCmdList.BLIPKIT("disable sparkles")
        SlashCmdList.BLIPKIT("enable sparkles")
        SlashCmdList.BLIPKIT("toggle")
        assert(not ns.MarkersEnabled() and not ns.IsEnabled("sparkles") and not BlipKitDB.modules.sparkles)
        assert(cvars[questCVar] == "1" and cvars.SoftTargetInteract == "3" and sparklesFrame.shown)
        SlashCmdList.BLIPKIT("toggle")
        print = originalPrint

        event("PLAYER_REGEN_DISABLED")
        assert(not sparklesFrame.shown and cvars.SoftTargetInteract == "0", "pause if the combat event is still writable")
        locked, cvars[questCVar], cvars.SoftTargetIconGameObject = true, "0", "0"
        event("CVAR_UPDATE", questCVar)
        sparklesReapply.run()
        assert(cvars[questCVar] == "0" and cvars.SoftTargetIconGameObject == "0" and blockedWrites == 0)
        locked = false
        event("PLAYER_REGEN_ENABLED")
        assert(cvars[questCVar] == "1" and cvars.SoftTargetIconGameObject == "1"
            and cvars.SoftTargetInteract == "3" and sparklesFrame.shown)
        locked = true
        event("PLAYER_REGEN_DISABLED")
        assert(not sparklesFrame.shown and cvars.SoftTargetInteract == "3" and blockedWrites == 0,
            "lockdown forbids even the pause write")
        locked = false
        event("PLAYER_REGEN_ENABLED")

        softTarget = { name = "Vendor", cursor = "Buy", inRange = true }
        event("PLAYER_SOFT_INTERACT_CHANGED")
        sparklesTicker()
        assert(not sparklesFrame.shown and cvars.SoftTargetInteract == "3",
            "targeting a vendor must leave the Interact Key enabled")

        softTarget = { name = "Friendly player", player = true }
        event("PLAYER_SOFT_INTERACT_CHANGED")
        assert(not sparklesFrame.shown and cvars.SoftTargetInteract == "0")
        softTarget = { object = true, name = "Quest Crate", quest = true, cursor = "Interact", inRange = true }
        sparklesTicker()
        assert(cvars.SoftTargetInteract == "0", "soft targeting stays paused until the player moves")
        position = 4
        sparklesTicker()
        sparklesTicker()
        assert(sparklesFrame.shown and sparklesFrame.label.text == "Quest Crate" and glint.shown)
        softTarget = { object = true, name = "Door", cursor = "Interact", inRange = true }
        event("PLAYER_SOFT_INTERACT_CHANGED")
        assert(sparklesFrame.shown and sparklesFrame.label.text == "Door" and not glint.shown)
        softTarget = nil
        event("PLAYER_SOFT_INTERACT_CHANGED")
        assert(not sparklesFrame.shown and cvars.SoftTargetNameplateInteract == "0")
        print("Mock runtime: forced Sparkles CVars, combat deferral, command independence, glints, and labels passed")

        SlashCmdList.BLIPKIT("fishing hud")
        SlashCmdList.BLIPKIT("fishing on")
        assert(ns.Fishing.IsActive() and cvars.SoftTargetInteractRange == "45" and cvars.autoLootDefault == "1")
        softTarget = { player = true }
        event("PLAYER_SOFT_INTERACT_CHANGED")
        cvars[questCVar] = "0"
        event("CVAR_UPDATE", "graphicsQuality")
        sparklesReapply.run()
        assert(cvars[questCVar] == "1" and cvars.SoftTargetInteract == "3"
            and cvars.SoftTargetInteractRange == "45" and not sparklesFrame.shown)
        event("PLAYER_REGEN_DISABLED")
        assert(cvars.SoftTargetInteract == "3", "Sparkles must not pause Fishing's interaction override")
        event("PLAYER_REGEN_ENABLED")
        softTarget = { object = true, name = "Peacebloom", cursor = "Cursor_Crosshair_GatherHerbs_64", inRange = true }
        SlashCmdList.BLIPKIT("fishing off")
        sparklesTicker()
        assert(not ns.Fishing.IsActive() and cvars.SoftTargetInteractRange == "60"
            and cvars.autoLootDefault == "0" and sparklesFrame.shown)
        softTarget = nil
        event("PLAYER_SOFT_INTERACT_CHANGED")
        print("Mock runtime: Fishing owns soft-target settings while active; Sparkles resumes afterwards")
    end
end
GetCurrentKeyBoardFocus = function() return keyboardFocus end
IsModifierKeyDown = function() return modifier end
local function staticPopup()
    local handlers = {}
    return {
        IsVisible = function(self) return self.shown end,
        IsProtected = function(self) return self.protected end,
        keyboardEnabled = true,
        IsKeyboardEnabled = function(self) return self.keyboardEnabled end,
        EnableKeyboard = function(self, enabled) self.keyboardEnabled = enabled end,
        GetScript = function(_, event) return handlers[event] end,
        SetScript = function(_, event, callback) handlers[event] = callback end,
        HookScript = function(self, event, callback)
            local original = self:GetScript(event)
            self:SetScript(event, original and function(...)
                original(...)
                callback(...)
            end or callback)
        end,
    }
end
StaticPopup1, StaticPopup4 = staticPopup(), staticPopup()
GossipFrame, QuestFrameGreetingPanel = staticPopup(), staticPopup()
GossipFrameUpdate, QuestFrameGreetingPanel_OnShow = function() end, function() end
do
    local gossipView = {}
    function gossipView:GetElementExtentCalculator() return self.measure end
    function gossipView:SetElementExtentCalculator(measure) self.measure = measure end
    function gossipView.measure(_, data)
        local row = data.titleOptionButton
        row:GetFontString():SetText(data.text)
        row:Resize()
        return row:GetHeight()
    end
    local gossipScroll = { rows = {} }
    function gossipScroll:GetView() return gossipView end
    function gossipScroll:RegisterCallback(event, callback, owner) self[event], self.owner = callback, owner end
    function gossipScroll:ForEachFrame(callback)
        for _, row in ipairs(self.rows) do callback(row.button, row.data) end
    end
    ScrollBoxListMixin = { Event = { OnInitializedFrame = "Initialize" } }
    GossipFrame.GreetingPanel = { ScrollBox = gossipScroll }
end
GetInventorySlotInfo = function(name) return name == "Trinket0Slot" and 13 or 14 end
GetInventoryItemCooldown = function() return 0, 0, 0 end
GetInventoryItemTexture = function() end
Enum = { BagIndex = { Backpack = 0, CharacterBankTab_1 = 6 }, BankType = { Character = 0 } }
C_Bank = {
    CanViewBank = function() return playerBank end,
    FetchPurchasedBankTabIDs = function() return { 6 } end,
}
C_Container = {
    GetContainerNumSlots = function(bag) return bags[bag] and 2 or 0 end,
    GetContainerItemInfo = function(bag, slot)
        local id = bags[bag][slot]
        return id and { itemID = id, hyperlink = "item:" .. id, isBound = false }
    end,
}
C_Item = {
    GetItemInfoInstant = function(id)
        return nil, nil, nil, id == 900004 and "INVTYPE_CHEST" or "INVTYPE_HEAD", nil, 4, 2
    end,
    GetItemInfo = function() return "Hat", nil, nil, nil, 1 end,
    GetItemUniqueness = function() return 0, 0 end,
    GetItemStats = function(link)
        local power = tonumber(link:match(":(%d+)$"))
        if power == 900004 then return { ITEM_MOD_SPELL_POWER_SHORT = 10 } end
        return { ITEM_MOD_AGILITY_SHORT = power, ITEM_MOD_INTELLECT_SHORT = power }
    end,
}
C_PlayerInfo = { CanUseItem = function(id) return id ~= 900006 end }
GetInventoryItemLink = function(_, slot) return worn[slot] and "item:" .. worn[slot] end
_G.GetInventoryItemID = function(_, slot) return worn[slot] end
_G.C_AddOns = { GetAddOnMetadata = function() return "1.1.1" end }
C_Item.RequestLoadItemDataByID = function() end
UnitClass = function() return "Druid", "DRUID" end
ITEM_CLASSES_ALLOWED = "Classes: %s"
UnitLevel = function() return 60 end
UnitFactionGroup = function() return "Horde" end
TSM_API = {
    ToItemString = function(link) return link end,
    GetCustomPriceValue = function(source) return source == "DBMarket" and 105 or 100 end,
}
EUI_Bags = { RegisterItemOverlayIcon = function(_, callback) overlay = callback end }
hooksecurefunc = function(object, method, callback)
    if type(object) == "string" then object, method, callback = _G, object, method end
    local original = object[method]
    object[method] = function(...)
        original(...)
        callback(...)
    end
end
local tipUpdate
TooltipDataProcessor = { AddTooltipPostCall = function(_, callback) tipUpdate = callback end }
Enum.TooltipDataType = { Item = 0 }
GameTooltip = { HookScript = function() end }
ItemRefTooltip = GameTooltip
SlashCmdList = {}

local function event(name, ...)
    assert(registered[name], name)
    scripts.OnEvent(nil, name, ...)
    local batch = timers
    timers = {}
    for _, callback in ipairs(batch) do callback() end
end

local function button(height, width)
    local host = { icons = {}, GetWidth = function() return width or 32 end, GetHeight = function() return height or 32 end }
    function host:CreateTexture()
        local icon = {}
        self.icons[#self.icons + 1] = icon
        icon.ClearAllPoints = function() end
        icon.SetColorTexture = function(object, ...) object.backing = { ... } end
        icon.SetSize = function(object, size) object.size = size end
        icon.SetTexture = function(object, path) object.name = path:match("[^\\]+$") end
        icon.SetPoint = function(object, point, _, _, x, y) object.point, object.x, object.y = point, x, y end
        icon.SetShown = function(object, show) object.shown = show end
        icon.Show = function(object) object.shown = true end
        icon.Hide = function(object) object.shown = false end
        return icon
    end
    function host:CreateFontString()
        local text = self:CreateTexture()
        text.SetDrawLayer = function(object, layer, sublevel) object.layer, object.sublevel = layer, sublevel end
        text.SetFont = function(object, _, size, flags) object.fontSize, object.flags = size, flags end
        text.SetText = function(object, label) object.name = label end
        text.SetTextColor = function(object, ...) object.color = { ... } end
        return text
    end
    return { _textOverlay = host }, host.icons
end

local function shown(icons)
    local names = {}
    for _, icon in ipairs(icons) do
        if icon.shown and icon.name then names[#names + 1] = icon.name end
    end
    return table.concat(names, ",")
end

local druidIcons = "M,C,B"
local coin = "V"
local stockButton, stockIcons = button()
stockButton.GetWidth = stockButton._textOverlay.GetWidth
stockButton.GetHeight = stockButton._textOverlay.GetHeight
stockButton.CreateTexture = function(self, ...) return self._textOverlay:CreateTexture(...) end
stockButton.CreateFontString = function(self, ...) return self._textOverlay:CreateFontString(...) end
stockButton.GetBagID = function() return 0 end
stockButton.GetID = function() return 1 end
ContainerFrameCombinedBags = {
    EnumerateValidItems = function() return ipairs({ stockButton }) end,
    IsShown = function() return true end,
    UpdateItems = function() end,
}

_G.ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = "Spell Damage"
_G.ITEM_MOD_SPELL_HEALING_DONE_SHORT = "Spell Healing"
do
    local createFrame = CreateFrame
    local noop = function() end
    Minimap = { HookScript = noop, GetWidth = function() return 140 end, GetHeight = function() return 140 end }
    CreateFrame = function(frameType, name, parent, ...)
        local frame = createFrame(frameType, name, parent, ...)
        if name == "LibDBIcon10_BlipKit" then
            local createTexture = frame.CreateTexture
            function frame:CreateTexture(...)
                local texture = createTexture(self, ...)
                texture.GetParent = function() return frame end
                texture.GetVertexColor = function() return 1, 1, 1 end
                texture.SetTexCoord = noop
                return texture
            end
            function frame:CreateAnimationGroup()
                return { SetToFinalAlpha = noop, CreateAnimation = function()
                    return { SetOrder = noop, SetDuration = noop, SetFromAlpha = noop, SetToAlpha = noop, SetStartDelay = noop }
                end }
            end
            frame.parent = parent
        end
        return frame
    end
end
for file in io.lines("BlipKit/BlipKit.toc") do
    if file:match("%.lua$") then assert(loadfile("BlipKit/" .. file:gsub("\\", "/")))("BlipKit", ns) end
end

local sampleSettings
ns.RegisterModule("sample", {
    name = "Sample",
    init = function(settings) sampleSettings = settings end,
})
BlipKitDB = { modules = { sample = { enabled = false, option = 42 } }, minimap = { hide = true, angle = -math.pi / 2 } }

worn[1], bags[0][1], bags[6][1], bags[0][2] = 900001, 900002, 900003, 900004
event("ADDON_LOADED", "BlipKit")
event("PLAYER_LOGIN")
assert(BlipKitDB.minimap.hide and BlipKitDB.minimap.minimapPos == 270 and BlipKitDB.minimap.angle == nil)
local minimapIcons = LibStub("LibDBIcon-1.0")
local launcherButton = assert(minimapIcons:GetMinimapButton("BlipKit"), "A collector must be able to find a hidden launcher at login")
assert(minimapIcons:IsRegistered("BlipKit") and launcherButton.parent == Minimap and not launcherButton:IsShown())
assert(launcherButton.db == BlipKitDB.minimap)
BlipKitDB.minimap.hide = false
minimapIcons:Show("BlipKit")
assert(minimapIcons:GetMinimapButton("BlipKit") == launcherButton and launcherButton:IsShown())
assert(SLASH_BLIPKIT1 == "/bk" and SLASH_BLIPKIT2 == "/blip")
local openSettings, settingsOpens = ns.OpenSettings, 0
ns.OpenSettings = function() settingsOpens = settingsOpens + 1 end
SlashCmdList.BLIPKIT("")
assert(settingsOpens == 1 and ns.MarkersEnabled(), "Bare slash command opens settings without changing markers")
ns.OpenSettings = openSettings
assert(ns.IsEnabled("gear") and ns.IsEnabled("tsm") and ns.IsEnabled("dungeons"))
for _, id in ipairs({ "dialogkey", "procs", "killindicator", "trinkets", "fishing" }) do
    assert(ns.IsEnabled(id), id)
end
assert(not ns.IsEnabled("sample") and sampleSettings.option == 42)
local bagButton, bagIcons = button()
overlay(bagButton, { bag = 0, slot = 1, info = C_Container.GetContainerItemInfo(0, 1) })
assert(shown(bagIcons) == druidIcons .. "," .. coin, "bag winner and vendor marker")
assert(bagIcons[1].point == "BOTTOM" and bagIcons[3].point == "BOTTOM" and bagIcons[5].point == "BOTTOM"
    and bagIcons[1].x < bagIcons[3].x and bagIcons[3].x < bagIcons[5].x and bagIcons[7].point == "TOPRIGHT",
    "Ellesmere winner avoids the item level and leaves the vendor marker visible")
do
    local colors = {}
    for i = 2, #bagIcons, 2 do
        local label, backing = bagIcons[i], bagIcons[i - 1]
        assert(label.flags == "THICKOUTLINE" and label.layer == "OVERLAY" and label.sublevel == 7)
        assert(math.min(table.unpack(label.color)) >= 0.39 and math.max(table.unpack(backing.backing, 1, 3)) < 0.1)
        local color = table.concat(label.color, ",")
        assert(not colors[color], "each displayed badge has its own color")
        colors[color] = true
    end
    assert(bagIcons[3].x - bagIcons[1].x > bagIcons[1].size and bagIcons[5].x - bagIcons[3].x > bagIcons[3].size)
end
ContainerFrameCombinedBags:UpdateItems()
assert(shown(stockIcons) == coin .. "," .. druidIcons, "stock bag post-hook paints the same winner")
assert(stockIcons[1].point == "TOPRIGHT" and stockIcons[3].point == "BOTTOM", "stock markers stay separated")

SlashCmdList.BLIPKIT("disable gear")
event("BAG_UPDATE_DELAYED")
assert(shown(bagIcons) == coin and not BlipKitDB.modules.gear.enabled)
SlashCmdList.BLIPKIT("disable tsm")
event("BAG_UPDATE_DELAYED")
assert(shown(bagIcons) == "" and not BlipKitDB.modules.tsm.enabled)
SlashCmdList.BLIPKIT("enable gear")
event("BAG_UPDATE_DELAYED")
assert(shown(bagIcons) == druidIcons and BlipKitDB.modules.gear.enabled)
SlashCmdList.BLIPKIT("enable tsm")
event("BAG_UPDATE_DELAYED")
assert(shown(bagIcons) == druidIcons .. "," .. coin and BlipKitDB.modules.tsm.enabled)
local toggleDungeons, dungeonCommand = ns.Dungeons.toggle
ns.Dungeons.toggle = function(name) dungeonCommand = name end
SlashCmdList.BLIPKIT("disable dungeons")
SlashCmdList.BLIPKIT("dg Scholomance")
assert(not dungeonCommand and not BlipKitDB.modules.dungeons.enabled)
SlashCmdList.BLIPKIT("enable dungeons")
SlashCmdList.BLIPKIT("dungeons Scholomance")
assert(dungeonCommand == "Scholomance" and BlipKitDB.modules.dungeons.enabled)
ns.Dungeons.toggle = toggleDungeons
print("Mock runtime: slash aliases, module defaults, saved configuration and independent toggles passed")

testSparkles(event)

do
    local lastAction
    local function dialogButton(name, parent, kind, id)
        local frame = { shown = true, enabled = true, type = kind }
        local region = { text = name }
        function region:GetText() return self.text end
        function region:SetText(text) self.text = text end
        function region:GetStringHeight() return #self.text > 10 and 24 or 12 end
        function frame:GetFontString() return region end
        function frame:GetHeight() return self.height end
        function frame:SetHeight(height) self.height = height end
        function frame:IsVisible() return self.shown and (not parent or parent:IsVisible()) end
        function frame:IsEnabled() return self.enabled end
        function frame:IsProtected() return self.protected end
        function frame:GetID() return id end
        function frame:Click() lastAction = name end
        return frame
    end
    local function optionText(button) return button:GetFontString():GetText() end
    local function key(name, expected)
        lastAction = nil
        if keyboard.shown then
            scripts.OnKeyDown(keyboard, name)
            assert(keyboard.propagate == (expected == nil), name)
        end
        assert(lastAction == expected, name)
    end
    assert(ns.IsEnabled("dialogkey") and keyboard.shown)
    key("SPACE")
    QuestFrame = dialogButton("quest")
    QuestFrameAcceptButton = dialogButton("accept", QuestFrame)
    QuestFrameCompleteButton = dialogButton("continue", QuestFrame)
    QuestFrameCompleteQuestButton = dialogButton("complete", QuestFrame)
    QuestFrameCompleteButton.shown, QuestFrameCompleteQuestButton.shown = false, false
    key("SPACE", "accept")
    keyboardFocus = {}
    key("SPACE")
    keyboardFocus, modifier = nil, true
    key("SPACE")
    modifier = nil

    local function showPopup(popup, shown)
        popup.shown = shown
        local callback = popup:GetScript(shown and "OnShow" or "OnHide")
        if callback then callback(popup) end
    end
    local function popupKey(popup, name, expected, passThrough)
        lastAction = nil
        local function dialogKey()
            if not keyboard.shown then return true end
            scripts.OnKeyDown(keyboard, name)
            return keyboard.propagate
        end
        local raised = keyboard.shown and keyboard.strata == "FULLSCREEN_DIALOG"
        local propagate = not raised or dialogKey()
        if propagate and popup:IsVisible() and popup:IsKeyboardEnabled() then
            local callback = popup:GetScript("OnKeyDown")
            if callback then callback(popup, name) end
            propagate = false
        end
        if propagate and not raised then propagate = dialogKey() end
        assert(lastAction == expected, name)
        if passThrough ~= nil then assert(propagate == passThrough, name) end
    end
    assert(not StaticPopup1:GetScript("OnKeyDown"))
    StaticPopup1.which = "INSTANCE_BOOT"
    showPopup(StaticPopup1, true)
    for letter in ("ESDF"):gmatch(".") do popupKey(StaticPopup1, letter, nil, true) end
    popupKey(StaticPopup1, "SPACE", nil, true)
    showPopup(StaticPopup1, false)
    combat = true
    event("PLAYER_REGEN_DISABLED")
    showPopup(StaticPopup1, true)
    popupKey(StaticPopup1, "E", nil, true)
    showPopup(StaticPopup1, false)
    combat = false
    event("PLAYER_REGEN_ENABLED")
    assert(StaticPopup1:IsKeyboardEnabled() and not StaticPopup1:GetScript("OnKeyDown"))

    StaticPopup1.which = "CONFIRM"
    StaticPopup1Button1 = dialogButton("confirm", StaticPopup1)
    showPopup(StaticPopup1, true)
    popupKey(StaticPopup1, "SPACE", "confirm", false)
    popupKey(StaticPopup1, "1")
    StaticPopup1Button1.enabled = false
    popupKey(StaticPopup1, "SPACE")
    StaticPopup1Button1.enabled = true
    StaticPopup1Button1.shown = false
    popupKey(StaticPopup1, "SPACE")
    StaticPopup1Button1.shown = true
    StaticPopup1Button1.protected = true
    popupKey(StaticPopup1, "SPACE")
    StaticPopup1Button1.protected = false
    StaticPopup1.protected = true
    popupKey(StaticPopup1, "SPACE")
    StaticPopup1.protected = false
    showPopup(StaticPopup1, false)

    local stockKeyCalls = 0
    local function stockKeyDown(_, name)
        stockKeyCalls = stockKeyCalls + 1
        if name == "ENTER" or name == "ESCAPE" then lastAction = "stock " .. name end
    end
    StaticPopup1:SetScript("OnKeyDown", stockKeyDown)
    showPopup(StaticPopup1, true)
    popupKey(StaticPopup1, "SPACE", "confirm")
    SlashCmdList.BLIPKIT("dialogkey key enter")
    popupKey(StaticPopup1, "ENTER", "stock ENTER")
    SlashCmdList.BLIPKIT("dialogkey key escape")
    popupKey(StaticPopup1, "ESCAPE", "stock ESCAPE")
    SlashCmdList.BLIPKIT("dialogkey key space")
    assert(stockKeyCalls == 2)
    assert(StaticPopup1:GetScript("OnKeyDown") == stockKeyDown)
    showPopup(StaticPopup1, false)
    StaticPopup1:SetScript("OnKeyDown", nil)
    showPopup(StaticPopup1, true)
    popupKey(StaticPopup1, "SPACE", "confirm")
    assert(not StaticPopup1:GetScript("OnKeyDown"))
    showPopup(StaticPopup1, false)

    local fourthButton = dialogButton("confirm4", StaticPopup4)
    function StaticPopup4:GetButton1() return fourthButton end
    showPopup(StaticPopup4, true)
    popupKey(StaticPopup4, "SPACE", "confirm4")
    keyboardFocus = {}
    popupKey(StaticPopup4, "SPACE")
    keyboardFocus, modifier = nil, true
    popupKey(StaticPopup4, "SPACE")
    modifier, combat = nil, true
    event("PLAYER_REGEN_DISABLED")
    popupKey(StaticPopup4, "SPACE")
    combat = false
    event("PLAYER_REGEN_ENABLED")
    SlashCmdList.BLIPKIT("disable dialogkey")
    popupKey(StaticPopup4, "SPACE")
    SlashCmdList.BLIPKIT("enable dialogkey")
    SlashCmdList.BLIPKIT("dialogkey key f8")
    popupKey(StaticPopup4, "SPACE")
    popupKey(StaticPopup4, "F8", "confirm4")
    SlashCmdList.BLIPKIT("dialogkey key space")
    showPopup(StaticPopup4, false)
    QuestFrameAcceptButton.shown, QuestFrameCompleteButton.shown = false, true
    QuestFrameCompleteButton.enabled = false
    key("SPACE")
    QuestFrameCompleteButton.enabled = true
    key("SPACE", "continue")

    QuestFrameCompleteButton.shown, QuestFrameCompleteQuestButton.shown = false, true
    QuestFrameRewardPanel = dialogButton("reward", QuestFrame)
    local choices = 2
    GetNumQuestChoices = function() return choices end
    QuestInfoFrame = { rewardsFrame = { RewardButtons = {
        dialogButton("guaranteed", QuestFrameRewardPanel, "reward", 1),
        dialogButton("reward1", QuestFrameRewardPanel, "choice", 1),
        dialogButton("reward2", QuestFrameRewardPanel, "choice", 2),
    } } }
    key("1", "reward1")
    key("2", "reward2")
    key("3")
    key("SPACE", "complete")
    choices = 1
    key("1")
    QuestFrameRewardPanel.shown, QuestFrameCompleteQuestButton.shown = false, false
    QuestFrameGreetingPanel.shown = true
    QuestTitleButton1 = dialogButton("active", QuestFrameGreetingPanel)
    QuestTitleButton2 = dialogButton("available", QuestFrameGreetingPanel)
    QuestFrameGreetingPanel:GetScript("OnShow")(QuestFrameGreetingPanel)
    assert(optionText(QuestTitleButton1) == "1. active" and optionText(QuestTitleButton2) == "2. available")
    key("2", "available")

    local upper, lower = QuestTitleButton1, QuestTitleButton2
    QuestTitleButton1, QuestTitleButton2 = nil, nil
    local hidden = dialogButton("hidden", QuestFrameGreetingPanel)
    hidden.shown = false
    function upper:GetTop() return 200 end
    function lower:GetTop() return 100 end
    function hidden:GetTop() return 300 end
    QuestFrameGreetingPanel.titleButtonPool = {
        EnumerateActive = function()
            local entries, index = { lower, hidden, upper }, 0
            return function()
                index = index + 1
                return entries[index]
            end
        end,
    }
    upper:GetFontString():SetText("A new quest")
    QuestFrameGreetingPanel_OnShow(QuestFrameGreetingPanel)
    assert(optionText(upper) == "1. A new quest" and upper.height == 26)
    assert(optionText(lower) == "2. available" and optionText(hidden) == "hidden")
    key("1", "active")
    key("2", "available")
    key("3")

    QuestFrame.shown, QuestFrameGreetingPanel.shown = false, false
    GossipFrame.shown = true
    GossipTitleButton1 = dialogButton("available", GossipFrame, "Available")
    GossipTitleButton2 = dialogButton("spacer", GossipFrame)
    GossipTitleButton2.shown = false
    GossipTitleButton3 = dialogButton("option1", GossipFrame, "Gossip")
    GossipTitleButton4 = dialogButton("option2", GossipFrame, "Gossip")
    GossipFrame:GetScript("OnShow")(GossipFrame)
    GossipFrameUpdate()
    assert(optionText(GossipTitleButton1) == "1. available" and optionText(GossipTitleButton2) == "spacer")
    assert(optionText(GossipTitleButton3) == "2. option1" and optionText(GossipTitleButton4) == "3. option2")
    key("SPACE", "option1")
    key("1", "available")
    key("2", "option1")
    key("3", "option2")
    key("4")

    GossipTitleButton1, GossipTitleButton2, GossipTitleButton3, GossipTitleButton4 = nil, nil, nil, nil
    C_GossipInfo = {
        GetAvailableQuests = function() return { { questID = 17 } } end,
        GetActiveQuests = function() return { { questID = 21 } } end,
        GetOptions = function() return { { gossipOptionID = 37 }, { gossipOptionID = 39, orderIndex = 7 } } end,
        SelectAvailableQuest = function(id) lastAction = "available" .. id end,
        SelectActiveQuest = function(id) lastAction = "active" .. id end,
        SelectOption = function(id) lastAction = "option" .. id end,
        SelectOptionByIndex = function(index) lastAction = "option index" .. index end,
    }
    key("SPACE", "option37")
    key("1", "available17")
    key("2", "active21")
    key("3", "option37")
    key("4", "option index7")

    local modernAvailable = dialogButton("Available17", GossipFrame)
    local modernOption = dialogButton("|cff000000Merchant|r", GossipFrame)
    local measurementRow = dialogButton("measurement", GossipFrame)
    local gossipScroll = GossipFrame.GreetingPanel.ScrollBox
    local gossipView = gossipScroll:GetView()
    function measurementRow:Resize() self:SetHeight(self:GetFontString():GetStringHeight() + 2) end
    local optionData = { index = 3, text = "Shop", titleOptionButton = measurementRow }
    gossipScroll.rows = { { button = modernAvailable, data = { index = 1 } }, { button = modernOption, data = optionData } }
    GossipFrame:GetScript("OnShow")(GossipFrame)
    assert(optionText(modernAvailable) == "1. Available17")
    modernOption:GetFontString():SetText("3. |cffffffffMerchant|r")
    gossipScroll.Initialize(gossipScroll.owner, modernOption, optionData)
    assert(optionText(modernOption) == "3. |cffffffffMerchant|r")
    assert(gossipView.measure(6, optionData) == 14 and optionText(measurementRow) == "3. Shop")
    optionData.text = "Open bank"
    assert(gossipView.measure(6, optionData) == 26 and optionText(measurementRow) == "3. Open bank")
    modernOption:GetFontString():SetText("Open bank")
    gossipScroll.Initialize(gossipScroll.owner, modernOption, { index = 4 })
    assert(optionText(modernOption) == "4. Open bank")
    gossipScroll.rows[2].data = { index = 4 }
    SlashCmdList.BLIPKIT("dialogkey key 4")
    assert(optionText(modernOption) == "Open bank")
    key("4", "option37")
    SlashCmdList.BLIPKIT("dialogkey key f8")
    assert(optionText(modernOption) == "4. Open bank")
    SlashCmdList.BLIPKIT("dialogkey numberkeys")
    assert(optionText(modernOption) == "Open bank" and optionText(modernAvailable) == "Available17")
    assert(optionText(upper) == "A new quest")
    assert(gossipView.measure(6, optionData) == 14 and optionText(measurementRow) == "Open bank")
    assert(BlipKitDB.modules.dialogkey.key == "F8" and not BlipKitDB.modules.dialogkey.numberKeys)
    key("SPACE")
    key("1")
    key("F8", "option37")
    combat = true
    event("PLAYER_REGEN_DISABLED")
    assert(not keyboard.shown)
    key("F8")
    combat = false
    event("PLAYER_REGEN_ENABLED")
    key("F8", "option37")
    SlashCmdList.BLIPKIT("disable dialogkey")
    assert(not keyboard.shown)
    key("F8")
    SlashCmdList.BLIPKIT("enable dialogkey")
    key("F8", "option37")
    SlashCmdList.BLIPKIT("dialogkey key off")
    assert(not keyboard.shown and BlipKitDB.modules.dialogkey.key == false)
    SlashCmdList.BLIPKIT("dialogkey numberkeys")
    key("1", "available17")
    assert(optionText(modernAvailable) == "1. Available17")
    SlashCmdList.BLIPKIT("disable dialogkey")
    assert(optionText(modernAvailable) == "Available17")
    SlashCmdList.BLIPKIT("enable dialogkey")
    assert(optionText(modernAvailable) == "1. Available17")
    SlashCmdList.BLIPKIT("dialogkey key space")
    QuestFrame, QuestFrameAcceptButton, QuestFrameCompleteButton, QuestFrameCompleteQuestButton = nil, nil, nil, nil
    QuestFrameRewardPanel, QuestFrameGreetingPanel, QuestTitleButton1, QuestTitleButton2 = nil, nil, nil, nil
    QuestInfoFrame, GetNumQuestChoices, StaticPopup1, StaticPopup1Button1, StaticPopup4 = nil, nil, nil, nil, nil
    GossipFrame, C_GossipInfo = nil, nil
    print("Mock runtime: DialogKey quest, popup, gossip, input pass-through and settings passed")
end

playerBank = true
do
    local stockBankButton = select(1, button())._textOverlay
    local stockBankSlot = 1
    function stockBankButton:GetBankTabID() return 6 end
    function stockBankButton:GetContainerSlotID() return stockBankSlot end
    local panel = {
        EnumerateValidItems = function() return pairs({ [stockBankButton] = true }) end,
        IsVisible = function() return playerBank end,
        GenerateItemSlotsForSelectedTab = function() end,
        RefreshAllItemsForSelectedTab = function() end,
    }
    BankFrame = { BankPanel = panel }
    event("BANKFRAME_OPENED")
    assert(shown(bagIcons) == coin and not bagIcons[1].shown, "bank item outranks bag")
    panel:GenerateItemSlotsForSelectedTab()
    assert(shown(stockBankButton.icons) == coin .. "," .. druidIcons, "stock bank uses the selected tab and container slot")
    stockBankSlot = 2
    panel:RefreshAllItemsForSelectedTab()
    assert(shown(stockBankButton.icons) == "", "stock bank refresh clears a recycled empty slot")
    BankFrame = nil
end
local bankButton, bankIcons = button(20)
overlay(bankButton, { bag = 6, slot = 1, info = C_Container.GetContainerItemInfo(6, 1) })
assert(shown(bankIcons) == druidIcons .. "," .. coin, "bank winner")
assert(bankIcons[1].size + bankIcons[7].size + 2 <= 20, "coin fits above the badges on a short icon")

local lines = {}
GameTooltip.GetOwner = function() return bankButton end
GameTooltip.GetItem = function() return "Hat", "item:900003" end
GameTooltip.AddLine = function(_, line) lines[#lines + 1] = line end
tipUpdate(GameTooltip)
tipUpdate(GameTooltip)
assert(#lines == 2 and lines[1]:match("Vendor value"))
assert(lines[2] == "Best owned: Balance, Feral Cat, Feral Bear")

playerBank = false
event("BANKFRAME_CLOSED")
assert(BlipKitDB.modules.gear.bank[6][1] == "item:900003" and not bagIcons[1].shown)
overlay(bankButton, { bag = 0, slot = 2, info = C_Container.GetContainerItemInfo(0, 2) })
assert(shown(bankIcons) == "M," .. coin and bankIcons[1].x == 0
    and not bankIcons[3].shown and not bankIcons[5].shown, "reused button shows only the Balance badge")
overlay(bankButton, { bag = 6, slot = 1 })
assert(shown(bankIcons) == "" and not bankIcons[1].shown, "empty reused bank button")
TSM_API = nil
event("BAG_UPDATE_DELAYED")
assert(shown(bagIcons) == "", "no TSM hides vendor marker")
print("Mock runtime: Ellesmere/stock bags, bank cache, tooltip, recycling and missing TSM passed")

local function surface()
    local wrapper, icons = button()
    local host = wrapper._textOverlay
    host.IsShown = function() return true end
    host.GetID = function() return 1 end
    return host, icons
end

do
    local item, icons = surface()
    local original = ns.GearUpgrades.Specs
    local specs = { "Arcane", "Affliction" }
    ns.GearUpgrades.Specs = function() return specs end
    ns.PaintAcquisition(item, "item:900005")
    assert(shown(icons) == "A,F", "other specs get distinct single letters even with the same initial")
    specs = { "Affliction", "Arcane" }
    ns.PaintAcquisition(item, "item:900005")
    assert(shown(icons) == "F,A", "fallback letters follow the spec, not the badge slot")
    ns.GearUpgrades.Specs = original
end

local rollButton, rollIcons = surface()
local roll = { IconFrame = rollButton }
local rollLinks = { "item:900005", "item:900003", "item:900006" }
_G.GetLootRollItemLink = function(id) return rollLinks[id] end
_G.GetLootRollItemInfo = function() return nil, nil, nil, nil, true end
GroupLootFrame_SetupItemDisplay = function() end
LootFrameItemElementMixin = { Init = function() end }
local lootButton, lootIcons = surface()
local lootRow = { Item = lootButton, Init = LootFrameItemElementMixin.Init }
lootButton.GetParent = function() return lootRow end
SetItemButtonQuality = function() end
MerchantFrameItem_UpdateQuality = function() end
local merchantButton, merchantIcons = surface()
local questButton, questIcons = surface()
_G.QuestInfoFrame = { rewardsFrame = { RewardButtons = { questButton } } }
questButton.objectType, questButton.type = "item", "choice"
_G.GetQuestItemLink = function(kind, id) if kind == "choice" and id == 1 then return rollLinks[1] end end
QuestInfo_Display = function() end
local mailButton, mailIcons = surface()
local attachmentButton, attachmentIcons = surface()
_G.MailItem1Button, _G.INBOXITEMS_TO_DISPLAY = mailButton, 1
mailButton.index, mailButton.itemCount = 3, 1
InboxFrame = { openMailID = 3, Update = function() end, IsVisible = function() return false end }
OpenMailFrame = { OpenMailAttachments = { attachmentButton }, Update = InboxFrame.Update,
    IsVisible = InboxFrame.IsVisible }
_G.GetInboxHeaderInfo = function(index)
    if index == 3 then
        return nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, rollLinks[1]
    end
end
_G.GetInboxItemLink = function(index, id) if index == 3 and id == 1 then return rollLinks[1] end end
local tradeButton, tradeIcons = surface()
_G.TradeRecipientItem1ItemButton = tradeButton
TradeFrame_UpdateTargetItem = function() end
_G.GetTradeTargetItemLink = function(id) if id == 1 then return rollLinks[1] end end
event("ADDON_LOADED", "Blizzard_MailFrame")

local function showRoll(id)
    roll.rollID = id
    GroupLootFrame_SetupItemDisplay(roll)
end
showRoll(1)
assert(shown(rollIcons) == druidIcons, "better loot roll shows all specs")
showRoll(2)
assert(shown(rollIcons) == "", "tie with cached bank gear is not a prospective upgrade")
showRoll(3)
assert(shown(rollIcons) == "", "cannot use prospective gear")
showRoll(1)
GameTooltip.GetOwner = function() return roll end
GameTooltip.GetItem = function() return "Hat", rollLinks[1] end
tipUpdate(GameTooltip)
assert(lines[3] == "Would be best owned: Balance, Feral Cat, Feral Bear")
do
    local secret = setmetatable({}, {
        __sub = function() error("secret dimension subtraction") end,
        __lt = function() error("secret dimension comparison") end,
    })
    issecretvalue = function(value) return rawequal(value, secret) end
    local width, height, lootInfo = rollButton.GetWidth, rollButton.GetHeight, GetLootRollItemInfo
    rollButton.GetWidth, rollButton.GetHeight = function() return secret end, function() return secret end
    GetLootRollItemInfo = function() return nil, nil, nil, nil, secret end
    showRoll(1)
    assert(shown(rollIcons) == druidIcons and rollIcons[1].size == 9, "secret dimensions use fallback badge size")
    GameTooltip.GetOwner = function() return secret end
    GameTooltip.GetItem = function() return "Other item", rollLinks[2] end
    tipUpdate(GameTooltip)
    GameTooltip.GetOwner = function() return roll end
    GameTooltip.GetItem = function() return "Hat", rollLinks[1] end
    rollButton.GetWidth, rollButton.GetHeight, GetLootRollItemInfo = width, height, lootInfo
    issecretvalue = nil
end
SetItemButtonQuality(lootButton, 2, rollLinks[1])
assert(shown(lootIcons) == druidIcons, "prospective loot row")
SetItemButtonQuality(lootButton, nil, nil)
assert(shown(lootIcons) == "", "recycled loot row clears the badges")
MerchantFrameItem_UpdateQuality({ ItemButton = merchantButton }, rollLinks[1])
assert(shown(merchantIcons) == druidIcons, "prospective merchant tile")
QuestInfo_Display()
assert(shown(questIcons) == druidIcons, "quest choice uses the item API")
InboxFrame:Update()
OpenMailFrame:Update()
assert(shown(mailIcons) == druidIcons and shown(attachmentIcons) == druidIcons, "mail markers")
TradeFrame_UpdateTargetItem(1)
assert(shown(tradeIcons) == druidIcons, "incoming trade markers")
_G.TRADE_ENCHANT_SLOT = 1
TradeFrame_UpdateTargetItem(1)
assert(shown(tradeIcons) == "", "trade enchant slot does not acquire gear")
do
    local link = rollLinks[1]
    C_TooltipInfo = { GetHyperlink = function(item)
        if item == link then return { lines = { { leftText = "Classes: Warrior, Shaman, Warlock" } } } end
    end }
    event("BAG_UPDATE_DELAYED")
    SetItemButtonQuality(lootButton, 2, link)
    assert(shown(lootIcons) == "", "fallback must not badge class-restricted loot")
    C_TooltipInfo = nil
    SetItemButtonQuality(lootButton, nil, nil)
end
bags[0][1] = 900005
event("BAG_UPDATE_DELAYED")
assert(shown(rollIcons) == "" and shown(merchantIcons) == "", "visible offers rescore after acquisition")
print("Mock runtime: prospective roll, loot, merchant, quest, mail, and incoming trade markers passed")

local slashers, gloves = 13957, 15438
local slashersLink = "|cff0070dd|Hitem:13957:844:0:0:0:0:0:0|h[Gargoyle Slashers]|h|r"
local magicLink = "|cff1eff00|Hitem:15438:844:0:0:0:0:-999:42|h[Supreme Gloves of Magic]|h|r"
local rawInfo, rawStats = C_Item.GetItemInfo, C_Item.GetItemStats
local rawInstant, rawInventory = C_Item.GetItemInfoInstant, GetInventoryItemLink
local rawBag = C_Container.GetContainerItemInfo
C_Container.GetContainerItemInfo = function(bag, slot)
    local info = rawBag(bag, slot)
    if info and info.itemID == slashers then info.hyperlink = slashersLink end
    return info
end
C_Item.GetItemInfoInstant = function(id)
    if id == slashers or id == gloves then return id, "Armor", "Leather", "INVTYPE_HAND", nil, 4, 2 end
    return rawInstant(id)
end
C_Item.GetItemInfo = function(link)
    if link == slashers then return "Unknown" end
    if link == slashersLink then return "Gargoyle Slashers", nil, nil, nil, 56 end
    if link == magicLink then return "Supreme Gloves of Magic", nil, nil, nil, 58 end
    if link == gloves or link == "item:15438" then return "Supreme Gloves", nil, nil, nil, 58 end
    return rawInfo(link)
end
local nativeDamage
C_Item.GetItemStats = function(link)
    if link:match("item:13957") then return end
    if link:match("item:15438") then
        local stats = { RESISTANCE0_NAME = 100 }
        if nativeDamage and link:find(":-999:", 1, true) then
            assert(not link:find("item:15438:844", 1, true), "exclude the permanent enchant")
            stats.ITEM_MOD_SPELL_DAMAGE_DONE = 25
            stats.ITEM_MOD_SPELL_HEALING_DONE = 25
        end
        return stats
    end
    return rawStats(link)
end
_G.C_TooltipInfo = { GetHyperlink = function(link)
    if link == "item:15438" then return { lines = { { leftText = "Supreme Gloves" } } } end
    if link == "item:15438:0:0:0:0:0:-999:42" then
        return { lines = {
            { leftText = "Supreme Gloves of Magic" },
            { leftText = "|cffffffff+25 Spell Damage|r" },
            { leftText = "+25 Spell Healing" },
        } }
    end
end }
GetInventoryItemLink = function(unit, slot) return slot == 10 and magicLink or rawInventory(unit, slot) end
ForeverBiSCharDB = { gearWeights = "lvl" }
bags[0][1] = slashers
event("PLAYER_EQUIPMENT_CHANGED", 10)
local slashersButton, slashersIcons = button()
overlay(slashersButton, { bag = 0, slot = 1, info = C_Container.GetContainerItemInfo(0, 1) })
local feralIcons = "C,B"
assert(shown(slashersIcons) == feralIcons, "suffix in equipped tooltip beats Slashers for Balance only")
GameTooltip.GetOwner = function() return slashersButton end
GameTooltip.GetItem = function() return "Gargoyle Slashers", slashersLink end
tipUpdate(GameTooltip)
assert(lines[#lines] == "Best owned: Feral Cat, Feral Bear")

nativeDamage = true
_G.C_TooltipInfo = nil
event("PLAYER_EQUIPMENT_CHANGED", 10)
assert(shown(slashersIcons) == feralIcons, "native suffix spell damage also beats Slashers for Balance only")
print("Mock runtime: Gargoyle Slashers are best for Cat and Bear, not Balance, against Supreme Gloves of Magic")

local eye, icon, medallion = 13968, 270276, 270275
local glovesInstant, glovesStats = C_Item.GetItemInfoInstant, C_Item.GetItemStats
C_Item.GetItemInfoInstant = function(id)
    if id == eye or id == icon or id == medallion then return id, "Armor", "Misc", "INVTYPE_TRINKET", nil, 4, 0 end
    return glovesInstant(id)
end
C_Item.GetItemStats = function(link)
    if link == "item:13968" then return {} end
    return glovesStats(link)
end
UnitFactionGroup = function() return "Alliance" end
worn[13], worn[14], bags[0][1] = eye, icon, medallion
event("PLAYER_EQUIPMENT_CHANGED", 13)
local medallionButton, medallionIcons = button()
overlay(medallionButton, { bag = 0, slot = 1, info = C_Container.GetContainerItemInfo(0, 1) })
local medallionBadges = shown(medallionIcons)
assert(not medallionBadges:find("M", 1, true), "equipped trinkets beat Medallion for Balance")
assert(medallionBadges:find("B", 1, true), "Medallion still upgrades the Bear trinket pair")
print("Mock runtime: Vilebranch Medallion does not upgrade the equipped Balance trinket pair")

local scores = {
    [slashers] = { 10.4, 55.1, 116.4 },
    [gloves] = { 25, 0, 25 },
    [medallion] = { 7.6, 29.3, 37.8 },
    [eye] = { 19.1, 30.7, 23.34 },
    [icon] = { 13.2, 15.45, 11.67 },
}
local changed
local gains = { [medallion] = { -5.6, 0.05, 14.46 } }
local prospectiveGain = {}
local api = {
    version = 7,
    UPGRADE_GAIN = 0.05,
    GetSpecLines = function()
        return { { spec = "balance", compare = "worn" }, { spec = "feral", compare = "bags" },
            { spec = "bear", compare = "bank" } }
    end,
    ScoreItem = function(link, offHand, line)
        assert(not offHand)
        local id = tonumber(link:match("item:(%d+)"))
        if id == gloves then assert(link == magicLink, "pass the original suffix link") end
        return scores[id] and scores[id][line]
    end,
    GetGain = function(link, line, opts)
        local id = tonumber(link:match("item:(%d+)"))
        local rows = opts.carried and gains or prospectiveGain
        if not opts.carried and not rows[id] then return scores[id] and scores[id][line] end
        return rows[id] and rows[id][line]
    end,
    OnChanged = function(callback) changed = callback end,
}
_G.ForeverLevelingBiS_API = api
event("ADDON_LOADED", "ForeverLevelingBiS")
assert(shown(medallionIcons) == feralIcons, "Medallion scores in the best pair for Cat and Bear")
gains[medallion][2] = -1.4
scores[medallion][2] = 14
changed()
event("BAG_UPDATE_DELAYED")
assert(shown(medallionIcons) == "B", "a lower score drops Medallion out of Cat's best pair")
print("Mock runtime: FLB verdict changes refresh badges")

local talisman, collar, shoulders, clutch = 13177, 11755, 15441, 14503
local shoulderLink = "item:15441:0:0:0:0:0:-999:42:60:102"
local bagInfo, instant, inventory = C_Container.GetContainerItemInfo, C_Item.GetItemInfoInstant, GetInventoryItemLink
C_Container.GetContainerItemInfo = function(bag, slot)
    local info = bagInfo(bag, slot)
    if info and info.itemID == shoulders then info.hyperlink = shoulderLink end
    return info
end
C_Item.GetItemInfoInstant = function(id)
    if id == talisman or id == collar then return id, "Armor", "Misc", "INVTYPE_NECK", nil, 4, 0 end
    if id == shoulders or id == clutch then return id, "Armor", "Leather", "INVTYPE_SHOULDER", nil, 4, 2 end
    return instant(id)
end
scores[talisman], scores[collar] = { 0, 0, 70.7 }, { 0, 0, 72.3 }
scores[shoulders], scores[clutch] = { 25, 0, 36 }, { 0, 0, 141.8 }
local providerGain = api.GetGain
api.GetGain = function(link, line, opts)
    if link:match("item:15441") then assert(link == shoulderLink, "FLB needs the original shoulder suffix link") end
    return providerGain(link, line, opts)
end
gains[talisman], gains[shoulders] = { -1, -1, -1.6 }, { 25, -65, -105.8 }
worn[2], worn[3], bags[0][1], bags[0][2] = collar, clutch, talisman, shoulders
local neckButton, neckIcons = button()
local shoulderButton, shoulderIcons = button()
event("BAG_UPDATE_DELAYED")
overlay(neckButton, { bag = 0, slot = 1, info = C_Container.GetContainerItemInfo(0, 1), isBound = true })
overlay(shoulderButton, { bag = 0, slot = 2, info = C_Container.GetContainerItemInfo(0, 2), isBound = true })
assert(shown(neckIcons) == "", "equipped collar beats the talisman for Bear")
assert(shown(shoulderIcons) == "M", "suffix shoulders win only Balance")
GameTooltip.GetOwner = function() return shoulderButton end
GameTooltip.GetItem = function() return "Supreme Shoulders of Magic", "item:15441:0:0:0:0:0:-999:0:60" end
tipUpdate(GameTooltip)
assert(lines[#lines] == "Best owned: Balance", "the tooltip and badge agree on the suffix variant")

prospectiveGain[talisman] = { -1, -1 }
event("BAG_UPDATE_DELAYED")
assert(shown(neckIcons) == "", "missing FLB verdict cannot fall back to a different scorer")
prospectiveGain[talisman][3] = -1.6
GetInventoryItemLink = function(unit, slot) if slot ~= 2 then return inventory(unit, slot) end end
event("BAG_UPDATE_DELAYED")
assert(shown(neckIcons) == "", "equipped item without a link still blocks the neck comparison")
assert(shown(shoulderIcons) == "M", "unresolved neck does not block shoulders")
GetInventoryItemLink = inventory
event("BAG_UPDATE_DELAYED")
local log, rawPrint = {}, print
_G.print = function(line) log[#log + 1] = line end
SlashCmdList.BLIPKIT("status")
SlashCmdList.BLIPKIT("debug item:13177")
_G.print = rawPrint
local output = table.concat(log, "\n")
assert(output:find("BlipKit 1.1.1", 1, true) and output:find("FLB: configured", 1, true))
assert(output:find("Feral Bear [FLB line 3 (bank)]: score 70.70, gain -1.60 | no badge", 1, true))
print("Mock runtime: collar and shoulders use one provider; tooltip and diagnostics agree with badges")

do
    local legs, wornLegs, bankLegs = 12963, 17751, 900096
    local itemInfo, specLines = C_Item.GetItemInfoInstant, api.GetSpecLines
    C_Item.GetItemInfoInstant = function(id)
        if id == legs or id == wornLegs or id == bankLegs then
            return id, "Armor", "Leather", "INVTYPE_LEGS", nil, 4, 2
        end
        return itemInfo(id)
    end
    api.GetSpecLines = function()
        return { { spec = "balance", compare = "worn" }, { spec = "feral", compare = "bags" } }
    end
    scores[legs], scores[wornLegs], scores[bankLegs] = { 20.62, 76.94 }, { 24.40, 80 }, { 1, 85 }
    gains[legs], prospectiveGain[legs] = { -3.78, 0 }, { -3.78, 0 }
    prospectiveGain[wornLegs], prospectiveGain[bankLegs] = { 0, -2 }, { -23.40, 2 }
    local savedBag, savedBank, savedEquipped = bags[0][1], bags[6][1], worn[7]
    bags[0][1], worn[7] = legs, wornLegs
    local legsButton, legsIcons = button()
    local function paintLegs()
        overlay(legsButton, { bag = 0, slot = 1, info = C_Container.GetContainerItemInfo(0, 1) })
        return shown(legsIcons)
    end
    local function debugLegs()
        local messages, originalPrint = {}, print
        _G.print = function(line) messages[#messages + 1] = line end
        SlashCmdList.BLIPKIT("debug item:" .. legs)
        _G.print = originalPrint
        return table.concat(messages, "\n")
    end
    event("BAG_UPDATE_DELAYED")
    assert(paintLegs() == "C", "the zero-gain Cat reference wins despite the rival's higher standalone score")
    assert(debugLegs():find("Feral Cat [FLB line 2 (bags)]: score 76.94, gain +0.00 | badge", 1, true))
    playerBank, bags[6][1] = true, bankLegs
    event("BANKFRAME_OPENED")
    event("BANKFRAME_CLOSED")
    assert(paintLegs() == "", "a bank item with a positive Cat gain beats the bag reference")
    assert(debugLegs():find("Best owned: item:" .. bankLegs .. " 85.00 [6:1]", 1, true))
    bags[6][1] = savedBank
    event("BANKFRAME_OPENED")
    event("BANKFRAME_CLOSED")
    bags[0][1], worn[7] = savedBag, savedEquipped
    C_Item.GetItemInfoInstant, api.GetSpecLines = itemInfo, specLines
    scores[legs], scores[wornLegs], scores[bankLegs] = nil, nil, nil
    gains[legs], prospectiveGain[legs], prospectiveGain[wornLegs], prospectiveGain[bankLegs] = nil, nil, nil, nil
    event("BAG_UPDATE_DELAYED")
    print("Mock runtime: Blademaster Leggings earns C at 76.94 and zero Cat gain unless a bank item wins")
end

do
    local medallion, eye, force, bank = 270275, 13213, 11810, 902020
    local instant, specLines = C_Item.GetItemInfoInstant, api.GetSpecLines
    local owner, tooltipItem = GameTooltip.GetOwner, GameTooltip.GetItem
    local savedBag, savedBank, first, second = bags[0][1], bags[6][1], worn[13], worn[14]
    local savedPlayerBank = playerBank
    local savedScores, savedGains = scores[medallion], prospectiveGain[medallion]
    local compare, loc = "worn", "INVTYPE_TRINKET"
    C_Item.GetItemInfoInstant = function(id)
        if id == medallion or id == eye or id == force or id == bank then
            return id, "Armor", "Misc", loc, nil, 4, 0
        end
        return instant(id)
    end
    api.GetSpecLines = function() return { { spec = "bear", compare = compare } } end
    local medallionTooltip, eyeTooltip, forceTooltip = 36.7, 32.5, 30.3
    scores[medallion], scores[eye], scores[force] = { medallionTooltip }, { eyeTooltip }, { forceTooltip }
    prospectiveGain[medallion], prospectiveGain[eye], prospectiveGain[force] =
        { 0 }, { 0 }, { math.max(forceTooltip - medallionTooltip, forceTooltip - eyeTooltip) }
    bags[0][1], worn[13], worn[14] = force, medallion, eye
    local forceButton, forceIcons = button()
    local function paint(bag)
        overlay(forceButton, { bag = bag, slot = 1, info = C_Container.GetContainerItemInfo(bag, 1) })
        return shown(forceIcons)
    end
    GameTooltip.GetOwner = function() return forceButton end
    GameTooltip.GetItem = function() return "Force of Will", "item:" .. force end
    local function noBear()
        assert(not paint(0):find("B", 1, true), "Force of Will must not replace either better equipped trinket")
        local before = #lines
        tipUpdate(GameTooltip)
        assert(#lines == before, "a strict downgrade must not get a Best owned tooltip")
    end
    event("BAG_UPDATE_DELAYED")
    noBear()
    -- Simulate standalone scores disagreeing with FLB's replacement verdict.
    scores[eye][1] = 29
    for _, source in ipairs({ "worn", "bags", "bank" }) do
        compare = source
        event("BAG_UPDATE_DELAYED")
        noBear()
    end
    playerBank, bags[6][1] = true, bank
    scores[bank], prospectiveGain[bank] = { 40 }, { 7.5 }
    event("BANKFRAME_OPENED")
    event("BANKFRAME_CLOSED")
    assert(paint(6):find("B", 1, true), "a positive-gain bank trinket still wins")
    noBear()
    bags[6][1] = savedBank
    event("BANKFRAME_OPENED")
    event("BANKFRAME_CLOSED")
    loc, compare = "INVTYPE_FINGER", "worn"
    local ring1, ring2 = worn[11], worn[12]
    worn[11], worn[12], worn[13], worn[14] = medallion, eye, nil, nil
    event("BAG_UPDATE_DELAYED")
    noBear()
    worn[12] = nil
    prospectiveGain[force][1] = 30.3
    event("BAG_UPDATE_DELAYED")
    assert(paint(0):find("B", 1, true), "the paired rule does not require two equipped items")
    worn[11], worn[12], worn[13], worn[14] = ring1, ring2, first, second
    bags[0][1], bags[6][1] = savedBag, savedBank
    event("BANKFRAME_OPENED")
    event("BANKFRAME_CLOSED")
    playerBank = savedPlayerBank
    GameTooltip.GetOwner, GameTooltip.GetItem = owner, tooltipItem
    C_Item.GetItemInfoInstant, api.GetSpecLines = instant, specLines
    scores[medallion], scores[eye], scores[force], scores[bank] = savedScores, nil, nil, nil
    prospectiveGain[medallion], prospectiveGain[eye], prospectiveGain[force], prospectiveGain[bank] =
        savedGains, nil, nil, nil
    event("BAG_UPDATE_DELAYED")
    print("Mock runtime: Force of Will loses to both equipped Bear trinkets; rings and bank upgrades still rank")
end

local cloak, thorn = 22269, 276337
scores[cloak], scores[thorn] = { 0, 1, 0 }, { 0, 0, 0 }
gains[slashers], gains[cloak], gains[thorn] = { -14.6, 0, 0 }, { -287, 0, -23.8 }, { -13.2, -12.7, -12.3 }
local balance, catIcon, bearIcon = "M", "C", "B"
local cases = {
    { slashers, feralIcons }, { medallion, bearIcon }, { talisman, "" }, { shoulders, balance },
    { cloak, catIcon }, { thorn, "" }, { collar, "" },
}
local testButton, testIcons = button()
bags[0][2] = nil
playerBank = true
event("BANKFRAME_OPENED")
for _, bag in ipairs({ 0, 6 }) do
    bags[bag == 0 and 6 or 0][1] = nil
    for _, case in ipairs(cases) do
        local id, expected = unpack(case)
        bags[bag][1] = id
        event("BAG_UPDATE_DELAYED")
        local info = C_Container.GetContainerItemInfo(bag, 1)
        overlay(testButton, { bag = bag, slot = 1, info = info, isBound = true })
        local icons = {}
        for i, iconTexture in ipairs({ balance, catIcon, bearIcon }) do
            local gain = api.GetGain(info.hyperlink, i, { carried = true })
            if gain and (gain >= api.UPGRADE_GAIN or gain == 0 and i > 1) then icons[#icons + 1] = iconTexture end
        end
        assert(shown(testIcons) == expected and expected == table.concat(icons, ","), "FLB verdict for item " .. id)
    end
end
local offerId = tonumber(rollLinks[1]:match("item:(%d+)"))
prospectiveGain[offerId] = { 0.05, 0, -1 }
scores[offerId] = { 0.05, 0, -1 }
changed()
event("BAG_UPDATE_DELAYED")
showRoll(1)
assert(shown(rollIcons) == balance, "acquisitions use FLB's new-copy verdict and never badge zero gain")
scores[offerId], prospectiveGain[offerId] = nil, nil
print("Mock runtime: six reported regressions retain their expected bag and bank badges; loot uses new-copy gain")

do
    local helm, eligible, unusable = 279033, 279034, 900006
    local helmLink, eligibleLink = "item:" .. helm, "item:" .. eligible
    local oldBag, oldBank, oldRoll, oldRequest =
        bags[0][1], bags[6][1], rollLinks[1], C_Item.RequestLoadItemDataByID
    local cached, requests = false, 0
    C_Item.IsItemDataCachedByID = function(id) return id ~= eligible or cached end
    C_Item.RequestLoadItemDataByID = function(id)
        if id == eligible then requests = requests + 1 else oldRequest(id) end
    end
    C_TooltipInfo = { GetHyperlink = function(link)
        if link == helmLink then
            return { lines = { { leftText = "|cffff2020Classes: Warrior, Shaman, Warlock|r" } } }
        elseif link == eligibleLink then
            return { lines = { { leftText = "Classes: Shaman, |cffff7d0aDruid|r" } } }
        end
    end }
    scores[helm], scores[eligible], scores[unusable] = { 1000 }, { 50 }, { 1000 }
    rollLinks[1] = helmLink
    for _, bag in ipairs({ 0, 6 }) do
        bags[0][1], bags[6][1] = nil, nil
        bags[bag][1] = helm
        event("BAG_UPDATE_DELAYED")
        overlay(testButton, { bag = bag, slot = 1, info = C_Container.GetContainerItemInfo(bag, 1) })
        assert(shown(testIcons) == "", "class-restricted gear cannot win in bag or bank")
    end
    showRoll(1)
    SetItemButtonQuality(lootButton, 2, helmLink)
    assert(shown(rollIcons) == "" and shown(lootIcons) == "", "positive FLB score cannot badge class-restricted loot")
    local _, _, verdict = ns.GearUpgrades.Comparison()
    assert(not verdict(helmLink, "Balance"), "dungeon comparisons reject gear restricted to other classes")
    assert(not verdict("item:" .. unusable, "Balance"), "explicit native unusability overrides FLB")

    SetItemButtonQuality(lootButton, 2, eligibleLink)
    local badge, _, pending = verdict(eligibleLink, "Balance")
    assert(not badge and pending and shown(lootIcons) == "" and requests == 1, "uncached gear waits for item data")
    cached = true
    event("ITEM_DATA_LOAD_RESULT", eligible, true)
    assert(shown(lootIcons) == balance, "class list that includes Druid does not block a loot badge")

    C_TooltipInfo, C_Item.IsItemDataCachedByID, C_Item.RequestLoadItemDataByID = nil, nil, oldRequest
    scores[helm], scores[eligible], scores[unusable] = nil, nil, nil
    bags[0][1], bags[6][1], rollLinks[1] = oldBag, oldBank, oldRoll
    SetItemButtonQuality(lootButton, nil, nil)
    event("BAG_UPDATE_DELAYED")
    print("Mock runtime: class-restricted loot, rolls, bags, bank and dungeon gear cannot receive spec badges")
end

local ring, ezra, flesh, bagRing, bankRing = 22433, 276396, 13373, 13001, 13178
local baseInstant = C_Item.GetItemInfoInstant
C_Item.GetItemInfoInstant = function(id)
    if id == ring or id == ezra or id == flesh or id == bagRing or id == bankRing then
        return id, "Armor", "Misc", "INVTYPE_FINGER", nil, 4, 0
    end
    return baseInstant(id)
end
scores[ring], scores[ezra], scores[flesh] = { 20.9 }, { 0 }, { 0 }
scores[bagRing], scores[bankRing] = { 25 }, { 30 }
for _, id in ipairs({ ring, ezra, flesh, bagRing, bankRing }) do
    prospectiveGain[id] = { scores[id][1] }
end
local dungeonVerdict
local refreshDungeons = ns.Dungeons.refresh
ns.Dungeons.refresh = function(provider, configured, verdict)
    dungeonVerdict = verdict
    refreshDungeons(provider, configured, verdict)
end
local ringLink = "item:" .. ring
local function dungeonGain()
    local groups = ns.DungeonLoot.upgrades({ groups = { { name = "Darkmaster Gandling", ids = { ring } } } },
        function() return { link = ringLink } end, dungeonVerdict)
    return groups[1] and groups[1].items[1].gains[1]
end
worn[11], worn[12], rollLinks[1] = ezra, flesh, ringLink
bags[0][1], bags[0][2], bags[6][1] = nil, nil, nil
event("BAG_UPDATE_DELAYED")
assert(dungeonGain() == 20.9)
bags[0][1] = bagRing
event("BAG_UPDATE_DELAYED")
assert(dungeonGain() == 20.9, "one strong ring still leaves a weaker slot to replace")
bags[0][2] = bankRing
event("BAG_UPDATE_DELAYED")
showRoll(1)
assert(not dungeonGain() and shown(rollIcons) == "", "two stronger bag rings suppress dungeon and acquisition upgrades")

bags[0][2], bags[6][1] = nil, bankRing
event("BAG_UPDATE_DELAYED")
event("BANKFRAME_CLOSED")
event("BAG_UPDATE_DELAYED")
showRoll(1)
assert(not dungeonGain() and shown(rollIcons) == "", "closed-bank cache still counts toward the best ring pair")
scores[bankRing][1] = 10
changed()
event("BAG_UPDATE_DELAYED")
showRoll(1)
assert(math.abs(dungeonGain() - 10.9) < 0.0001 and shown(rollIcons) == balance,
    "a ring upgrades only the weaker ring of the best owned pair")
print("Mock runtime: Scholomance rings and loot compare with the best pair across worn gear, bags and cached bank")

local deIcon, deItem, reagent = "D", 900005, 118
local qualityInfo, classInfo = C_Item.GetItemInfo, C_Item.GetItemInfoInstant
Enum.ItemBind = { None = 0, OnAcquire = 1, OnEquip = 2 }
local deBindType = Enum.ItemBind.OnAcquire
C_Item.GetItemInfo = function(link)
    if link == "item:" .. deItem then
        return "Item", link, 2, 60, 1, nil, nil, nil, nil, nil, nil, nil, nil, deBindType
    end
    if link == "item:" .. reagent then return "Item", link, 2, 60, 1 end
    return qualityInfo(link)
end
C_Item.GetItemInfoInstant = function(id)
    if id == reagent then return id, "Consumable", "Potion", "", nil, 0, 1 end
    return classInfo(id)
end
local market, vendor, destroy = 105, 100, 200
TSM_API = {
    ToItemString = function(link) return link end,
    GetCustomPriceValue = function(source, item)
        if item ~= "item:" .. deItem and item ~= "item:" .. reagent then return end
        if source == "Destroy" then
            assert(item ~= "item:" .. reagent, "don't ask TSM to destroy non-gear")
            return destroy
        elseif source == "DBMarket" then return market
        elseif source == "VendorSell" then return vendor end
    end,
}
local deButton, deIcons = button()
local function checkValue(id, bound, expected)
    bags[0][1] = id
    event("BAG_UPDATE_DELAYED")
    local info = C_Container.GetContainerItemInfo(0, 1)
    info.isBound = bound
    overlay(deButton, { bag = 0, slot = 1, info = info })
    assert(shown(deIcons) == expected, shown(deIcons))
end
checkValue(deItem, false, deIcon)
assert(deIcons[1].point == "TOPRIGHT", "DE uses the value corner, not the item level or spec strip")
market = nil
checkValue(deItem, true, deIcon)
GameTooltip.GetOwner = function() return deButton end
GameTooltip.GetItem = function() return "Item", "item:" .. deItem end
tipUpdate(GameTooltip)
assert(lines[#lines] == "Disenchant value: 200c · Vendor: 100c")
rollLinks[1] = "item:" .. deItem
showRoll(1)
assert(shown(rollIcons) == deIcon, "a bind-on-pickup roll doesn't need an AH price")
MerchantFrameItem_UpdateQuality({ ItemButton = merchantButton }, rollLinks[1])
assert(shown(merchantIcons) == deIcon, "prospective BoP is inferred from the item even without a roll flag")
deBindType = Enum.ItemBind.OnEquip

gains[deItem] = { 0.05 }
scores[deItem] = { 1 }
checkValue(deItem, true, balance)
gains[deItem] = nil
scores[deItem], prospectiveGain[deItem] = { 1 }, { 1 }
bags[0][1] = nil
event("BAG_UPDATE_DELAYED")
showRoll(1)
assert(shown(rollIcons) == balance, "a prospective upgrade suppresses DE too")
scores[deItem], prospectiveGain[deItem] = nil, nil
market = 250
checkValue(deItem, false, "")
checkValue(deItem, true, deIcon)
market, vendor = 105, 250
checkValue(deItem, false, coin)
market, vendor = nil, 100
checkValue(deItem, false, "")
market = 250
checkValue(reagent, false, "")
TSM_API = nil
checkValue(deItem, false, "")
print("Mock runtime: bound DE ignores AH, unbound DE requires AH, and spec badges suppress DE")

local watch = "E"
local expiredCount, groupPath = 6, "Clearance"
local first = { postCap = "5", maxExpires = "3", relationships = {}, ignorePlayer = {}, ignoreFactionrealm = {} }
local second = { postCap = "5", maxExpires = "4", relationships = {}, ignorePlayer = {}, ignoreFactionrealm = {} }
local names = { "First", "Second" }
local operations = { Auctioning = { First = first, Second = second } }
_G.UnitName = function() return "Druid" end
Enum.GameRule = { HardcoreRuleset = 1, RPRuleset = 2, PvPRuleset = 3 }
_G.C_GameRules = { IsGameRuleActive = function(rule) return rule == Enum.GameRule.PvPRuleset end }
local tsm = {
    ["p@Default@userData@groups"] = { Clearance = { Auctioning = names } },
    ["p@Default@userData@items"] = { ["i:" .. deItem] = groupPath },
    ["p@Default@userData@operations"] = operations,
}
_G.TradeSkillMasterDB = tsm
TSM_API = {
    ToItemString = function(link)
        local id = link:match("item:(%d+)")
        return id and "i:" .. id
    end,
    GetGroupPathByItem = function(item) if item == "i:" .. deItem then return groupPath end end,
    GetActiveProfile = function() return "Default" end,
    GetCustomPriceValue = function(source)
        if source == "NumExpires" then return expiredCount end
        if source == "ItemLevel - 55" then return 5 end
        if source == "DBMarket" then return 105 end
        if source == "VendorSell" then return 100 end
        if source == "Destroy" then return destroy end
        if source == "(0) + 1" then return 1 end
        local n = tonumber(source)
        if n and n > 0 then return n end
    end,
}
checkValue(deItem, false, deIcon .. "," .. watch)
local watchIcon = deIcons[#deIcons - 1]
assert(watchIcon.point == "TOPRIGHT" and watchIcon.y < -deIcons[1].size)
local expireBank, expireBankIcons = button(20)
gains[deItem], destroy = { 0.05 }, 90
scores[deItem], bags[0][1] = { 1 }, nil
bags[6][1], playerBank = deItem, true
event("BANKFRAME_OPENED")
overlay(expireBank, { bag = 6, slot = 1, info = C_Container.GetContainerItemInfo(6, 1) })
assert(shown(expireBankIcons) == balance .. "," .. coin .. "," .. watch)
assert(expireBankIcons[1].size + expireBankIcons[3].size + 3 <= 20)
assert(expireBankIcons[3].y == expireBankIcons[5].y and expireBankIcons[3].x - expireBankIcons[5].x > expireBankIcons[5].size,
    "short buttons fit expiration next to the vendor badge without overlapping")
_G.TRADE_ENCHANT_SLOT = 7
TradeFrame_UpdateTargetItem(1)
assert(shown(tradeIcons):find(watch, 1, true), "incoming tradable items use the same expiration check")
local expiryTip = {
    GetOwner = function() return expireBank end,
    GetItem = function() return "Item", "item:" .. deItem end,
    AddLine = GameTooltip.AddLine,
}
ItemRefTooltip = expiryTip
local before = #lines
tipUpdate(expiryTip)
assert(lines[before + 2] == "TSM: expired 6/4 times — won't be posted")
ItemRefTooltip = GameTooltip

gains[deItem] = nil
scores[deItem] = nil
expiredCount = 4
checkValue(deItem, false, coin .. "," .. watch)
expiredCount = 3
checkValue(deItem, false, coin)
second.maxExpires = "0"
checkValue(deItem, false, coin)
second.maxExpires = "unknownsource"
checkValue(deItem, false, coin .. "," .. watch)
second.maxExpires = "0"
second.postCap = "0"
checkValue(deItem, false, coin .. "," .. watch)
second.postCap, second.ignoreFactionrealm[UnitFactionGroup("player") .. " - PvP"] = "5", true
checkValue(deItem, false, coin .. "," .. watch)
first.maxExpires = "0"
checkValue(deItem, false, coin)
first.relationships.maxExpires, second.maxExpires, expiredCount = "Second", "ItemLevel - 55", 6
tsm["g@ @coreOptions@globalOperations"], tsm["g@ @userData@sharedOperations"] = true, operations
tsm["p@Default@userData@operations"] = nil
local n, m = ns.TSMExpiration("item:" .. deItem)
assert(n == 6 and m == 5, "shared operations and linked custom thresholds")
checkValue(deItem, true, "")
overlay(expireBank, { bag = 6, slot = 1 })
assert(shown(expireBankIcons) == "", "watch clears on a recycled empty button")
names[1], names[2] = nil, nil
checkValue(deItem, false, coin)
names[1], groupPath = "First", nil
checkValue(deItem, false, coin)
TSM_API = nil
checkValue(deItem, false, "")
print("Mock runtime: TSM expirations honor enabled operations, sale counts, and bag/bank marker layout")

local fish, fishLink = 13758, "item:13758"
local fishGroup = "Fish"
local fishOp = { postCap = "5", maxExpires = "3" }
local fishDB = {
    ["p@Default@userData@groups"] = { [fishGroup] = { Auctioning = { "Fish Sale" } } },
    ["p@Default@userData@items"] = { ["i:13758"] = fishGroup },
    ["p@Default@userData@operations"] = { Auctioning = { ["Fish Sale"] = fishOp } },
}
_G.TradeSkillMasterDB, _G.Constants = fishDB, nil
_G.UnitName = function() return "Druid", "Surname" end
TSM_API = {
    ToItemString = function() return "i:13758" end,
    GetGroupPathByItem = function(item) if item == "i:13758" then return fishGroup end end,
    GetActiveProfile = function() return "Default" end,
    GetCustomPriceValue = function(source, item)
        if item ~= "i:13758" then return end
        if source == "NumExpires" then return 4 end
        return tonumber(source)
    end,
}
local containerInfo = C_Container.GetContainerItemInfo
C_Container.GetContainerItemInfo = function(bag, slot)
    local info = containerInfo(bag, slot)
    if info and info.itemID == fish then info.isBound = nil end
    return info
end
local fishBound = false
_G.ItemLocation = { CreateFromBagAndSlot = function(_, bag, slot) return { bag = bag, slot = slot } end }
C_Item.IsBound = function(location)
    assert(location.bag == 0 and location.slot == 1)
    return fishBound
end
bags[0][1] = fish
local fishButton, fishIcons = button()
local fishData = { bag = 0, slot = 1, itemLink = fishLink }
event("BAG_UPDATE_DELAYED")
overlay(fishButton, fishData)
assert(shown(fishIcons) == watch and shown(stockIcons) == watch)
local trace = {}
_G.print = function(line) trace[#trace + 1] = line end
SlashCmdList.BLIPKIT("debug " .. fishLink)
_G.print = rawPrint
local report = table.concat(trace, "\n")
for _, expected in ipairs({
    "bound=false (EllesmereUI info.isBound unavailable → container isBound unavailable → C_Item.IsBound)",
    "ToItemString: i:13758", "Group path: Fish", "Active profile: Default", "Group Auctioning operations: Fish Sale",
    "Items-table match: i:13758 (Fish)", "Operation key: p@Default@userData@operations", "NumExpires: 4",
    "Ignored: false", "postCap relationship: nil", "postCap [5]: 5", "maxExpires relationship: nil",
    "maxExpires [3]: 3", "Result: watch (4/3)",
}) do assert(report:find(expected, 1, true), expected) end
fishBound = true
overlay(fishButton, fishData)
assert(shown(fishIcons) == "", "C_Item.IsBound true must not qualify as unbound")
fishBound = false
fishOp.ignorePlayer = { ["Druid Surname - " .. UnitFactionGroup("player") .. " - PvP"] = true }
overlay(fishButton, fishData)
assert(shown(fishIcons) == "", "missing Constants still uses the Forever space-separated character name")
fishOp.ignorePlayer = nil
_G.UnitName = function() error("mock player lookup failure") end
overlay(fishButton, fishData)
assert(shown(fishIcons) == "", "a TSM exception cannot interrupt painting")
print("Mock runtime: Raw Redgill uses the binding fallback and survives missing TSM relationships and name constants")

_G.UnitName = function() return "Druid", "Surname" end
TSM_API.GetGroupPathByItem = function() end
fishDB["p@Default@userData@items"]["i:13758"] = nil
local root = { Auctioning = { "Fish Sale", override = true } }
fishDB["p@Default@userData@groups"][""] = root
overlay(fishButton, fishData)
assert(shown(fishIcons) == watch, "ungrouped Raw Redgill uses the Base Group limit")
local function fishDebug()
    local output = {}
    _G.print = function(line) output[#output + 1] = line end
    SlashCmdList.BLIPKIT("debug " .. fishLink)
    _G.print = rawPrint
    return table.concat(output, "\n")
end
local baseReport = fishDebug()
assert(baseReport:find("Group path: Base Group", 1, true))
assert(baseReport:find("Items-table match: not required for Base Group", 1, true))
assert(baseReport:find("Result: watch (4/3)", 1, true))
TSM_API.GetGroupPathByItem = function() error("group lookup unavailable") end
overlay(fishButton, fishData)
assert(shown(fishIcons) == "", "a failed group API call is not a Base Group item")
assert(fishDebug():find("Result: no watch (TSM group lookup failed)", 1, true))
TSM_API.GetGroupPathByItem = function() end
root.Auctioning = { override = true }
overlay(fishButton, fishData)
assert(shown(fishIcons) == "", "no watch without Base Group Auctioning operations")
assert(fishDebug():find("Result: no watch (no Auctioning operation)", 1, true))
print("Mock runtime: ungrouped Raw Redgill uses Base Group Auctioning operations only after a successful group lookup")

local head, headIcons = surface()
local inspectHead, inspectIcons = surface()
local openSheet, paperDollShown, sheetHooks = nil, false, 0
_G.CharacterHeadSlot, _G.InspectHeadSlot = head, inspectHead
_G.PaperDollFrame = {
    HookScript = function(_, script, callback)
        assert(script == "OnShow")
        sheetHooks, openSheet = sheetHooks + 1, callback
    end,
    IsVisible = function() return paperDollShown end,
}
_G.EllesmereUIDB = { charSheetItemLevelPos = "iconbottom" }
_G.EllesmereUI = { _refreshItemLevelVisibility = function() end }
local priorSpecLines = api.GetSpecLines
api.GetSpecLines = function()
    local configured = priorSpecLines()
    configured[1].compare = "bags"
    return configured
end
worn[1], prospectiveGain[900001], scores[900001] = 900001, { 0, -1, 0 }, { 1, -1, 1 }
TSM_API = {
    ToItemString = function(link) return link end,
    GetCustomPriceValue = function(source)
        if source == "VendorSell" or source == "DBMarket" then return 100 end
        if source == "Destroy" then return 200 end
        error("equipped items must not check expiration")
    end,
    GetGroupPathByItem = function() error("equipped items must not check expiration") end,
}
local itemInfo = C_Item.GetItemInfo
C_Item.GetItemInfo = function(link, ...)
    if link == "item:900001" then return "Hat", link, 2 end
    return itemInfo(link, ...)
end
event("ADDON_LOADED", "Blizzard_UIPanels_Game")
assert(sheetHooks == 1 and #headIcons == 0 and #inspectIcons == 0)
paperDollShown = true
openSheet()
local function flushRefresh()
    local batch = timers
    timers = {}
    for _, callback in ipairs(batch) do callback() end
end
flushRefresh()
assert(shown(headIcons) == "M,B" and headIcons[1].point == "TOP")
assert(#inspectIcons == 0 and sheetHooks == 1, "only your paper doll is decorated")
_G.EllesmereUIDB.charSheetItemLevelPos = "icontop"
_G.EllesmereUI._refreshItemLevelVisibility()
flushRefresh()
assert(headIcons[1].point == "BOTTOM", "badges move away from top item levels")
GameTooltip.GetOwner = function() return head end
GameTooltip.GetItem = function() return "Hat", "item:900001" end
tipUpdate(GameTooltip)
assert(lines[#lines] == "Best owned: Balance, Feral Bear")
prospectiveGain[900001] = { -1, -1, -1 }
scores[900001] = { -1, -1, -1 }
changed()
flushRefresh()
assert(shown(headIcons) == "D", "equipped non-winner follows bound disenchant rules")
assert(headIcons[5].point == "BOTTOMRIGHT")
prospectiveGain[900001][1] = 0
scores[900001][1] = 1
event("BAG_UPDATE_DELAYED")
assert(shown(headIcons) == "M")
prospectiveGain[900001][2] = 0
scores[900001][2] = 1
event("PLAYERBANKSLOTS_CHANGED")
assert(shown(headIcons) == "M,C")
SlashCmdList.BLIPKIT("toggle")
flushRefresh()
assert(shown(headIcons) == "")
SlashCmdList.BLIPKIT("toggle")
flushRefresh()
assert(shown(headIcons) == "M,C")
worn[1] = nil
event("PLAYER_EQUIPMENT_CHANGED", 1)
assert(shown(headIcons) == "" and #inspectIcons == 0)
print("Mock runtime: personal equipment badges refresh, avoid item levels, and follow bound TSM rules")

local finger0, finger0Icons = surface()
local finger1, finger1Icons = surface()
_G.CharacterFinger0Slot, _G.CharacterFinger1Slot = finger0, finger1
local weakRing, strongRing, bagRing, bankRing = 901011, 901012, 901013, 901014
api.GetSpecLines = priorSpecLines
local armorInfo = C_Item.GetItemInfoInstant
C_Item.GetItemInfoInstant = function(id)
    if id >= weakRing and id <= bankRing then return id, "Armor", "Misc", "INVTYPE_FINGER", nil, 4, 0 end
    return armorInfo(id)
end
worn[11], worn[12], bags[0][1], bags[6][1] = weakRing, strongRing, bagRing, bankRing
for id = weakRing, bankRing do
    scores[id] = { id - weakRing + 1, id - weakRing + 1, id - weakRing + 1 }
    prospectiveGain[id], gains[id] = { 0, 0, 0 }, { -1, 0, 0 }
end
prospectiveGain[strongRing][2] = -2 -- FLB judges a link as a second copy, not the worn copy.
event("BANKFRAME_OPENED")
assert(shown(finger0Icons) == "", "zero new-copy gain is not membership in the best pair")
assert(shown(finger1Icons) == "", "stronger bag and bank rings outrank both worn rings")
bags[0][1] = nil
event("BAG_UPDATE_DELAYED")
assert(shown(finger0Icons) == "" and shown(finger1Icons) == druidIcons, "best owned includes bank for all scopes")
bags[0][1] = bagRing

local flyoutButton, flyoutIcons = surface()
local flyoutVisible, flyoutScripts = false, {}
_G.EQUIPMENTFLYOUT_FIRST_SPECIAL_LOCATION = 100
_G.EquipmentManager_GetLocationData = function(location)
    if location == 11 then return { isPlayer = true, slot = 12 } end
    return { isBank = location == 6, isBags = true, bag = location, slot = 1 }
end
_G.EquipmentFlyoutFrame = {
    button = finger0, buttons = { flyoutButton },
    HookScript = function(_, script, callback) flyoutScripts[script] = callback end,
    IsShown = function() return flyoutVisible end,
}
_G.EquipmentFlyout_UpdateItems = function() end
TSM_API.GetCustomPriceValue = function(source)
    if source == "VendorSell" or source == "DBMarket" then return 100 end
end
event("ADDON_LOADED", "Blizzard_FrameXML")
flyoutVisible, flyoutButton.location = true, 0
flyoutScripts.OnShow()
assert(shown(flyoutIcons) == druidIcons .. "," .. coin)
flyoutButton.location = 6
EquipmentFlyout_UpdateItems()
assert(shown(flyoutIcons) == druidIcons .. "," .. coin, "bank location")
flyoutButton.location = 11
EquipmentFlyout_UpdateItems()
assert(shown(flyoutIcons) == "", "worn alternative uses the same membership and is bound")
flyoutButton.location = 100
EquipmentFlyout_UpdateItems()
assert(shown(flyoutIcons) == "", "reused special action clears previous badges")
EquipmentFlyoutFrame.button, flyoutButton.location = inspectHead, 0
EquipmentFlyout_UpdateItems()
assert(shown(flyoutIcons) == "", "other flyout sources are untouched")
EquipmentFlyoutFrame.button = finger0
EquipmentFlyout_UpdateItems()
assert(shown(flyoutIcons):find(coin, 1, true))
flyoutVisible = false
flyoutScripts.OnHide()
assert(shown(flyoutIcons) == "", "closing the flyout clears recycled states")
print("Mock runtime: owned ring membership and flyout bag, bank, worn and special locations passed")

local hat, unresolved = 21525, 902001
local beforeInstant, beforeInventory = C_Item.GetItemInfoInstant, GetInventoryItemLink
C_Item.GetItemInfoInstant = function(id)
    if id == hat then return id, "Armor", "Cosmetic", "INVTYPE_HEAD", nil, 4, 5 end
    return beforeInstant(id)
end
GetInventoryItemLink = function(unit, slot)
    if slot == 1 and worn[1] == unresolved then return end
    return beforeInventory(unit, slot)
end
local requests, completions, refreshes, hatGains = {}, {}, 0, 0
C_Item.RequestLoadItemDataByID = function(id)
    requests[id] = (requests[id] or 0) + 1
    completions[#completions + 1] = id
end
api.GetSpecLines = function()
    refreshes = refreshes + 1
    return priorSpecLines()
end
local beforeGain = api.GetGain
api.GetGain = function(link, ...)
    if link == "item:21525" then
        hatGains = hatGains + 1
        return nil, true
    end
    return beforeGain(link, ...)
end
local function idle()
    for _ = 1, 20 do
        local batch = completions
        completions = {}
        for _, id in ipairs(batch) do scripts.OnEvent(nil, "ITEM_DATA_LOAD_RESULT", id, true) end
        flushRefresh()
    end
end
worn[1] = hat
scripts.OnEvent(nil, "PLAYER_EQUIPMENT_CHANGED", 1)
scripts.OnEvent(nil, "BAG_UPDATE_DELAYED")
changed()
idle()
print(("Cosmetic counters: %d load requests, %d FLB calls, %d refreshes"):format(requests[hat] or 0, hatGains, refreshes))
assert(not requests[hat] and hatGains == 0 and refreshes == 1, "cosmetic must not cause a refresh loop")
worn[1] = unresolved
event("PLAYER_EQUIPMENT_CHANGED", 1)
idle()
assert(requests[unresolved] == 1 and refreshes == 3, "unresolved equipment has one request and one completion refresh")
event("ITEM_DATA_LOAD_RESULT", unresolved, true)
event("ITEM_DATA_LOAD_RESULT", 902002, true)
assert(refreshes == 3, "duplicate and unrelated item loads do not refresh")
print("Mock runtime: cosmetic and unresolved item load feedback settles during idle frames")

do
    local first, last = 902011, 902016
    local gearInfo = C_Item.GetItemInfoInstant
    C_Item.GetItemInfoInstant = function(id)
        if id >= first and id <= last then return id, "Armor", "Misc", "INVTYPE_TRINKET", nil, 4, 0 end
        return gearInfo(id)
    end
    C_Item.GetItemUniquenessByID = function(id) return id == first end
    C_Container.GetContainerNumSlots = function(bag) return bag == 0 and 6 or 2 end
    worn[13], worn[14] = nil, nil
    bags[0], bags[6] = { first, first, first + 1, first + 2, first + 3, first + 4 }, { last }
    TSM_API = nil
    for id = first, last do
        local value = id == first and 100 or id == last and 80 or 20
        scores[id], gains[id] = { value, value, value }, { 10, 10, 10 }
    end
    local bankButton, bankIcons = button()
    local function badges(slot, bag)
        bag = bag or 0
        local b, icons = testButton, testIcons
        if bag == 6 then b, icons = bankButton, bankIcons end
        overlay(b, { bag = bag, slot = slot, info = C_Container.GetContainerItemInfo(bag, slot) })
        return shown(icons)
    end
    event("BANKFRAME_OPENED")
    event("BANKFRAME_CLOSED")
    bags[6][1] = nil
    assert(badges(1) == druidIcons and badges(2) == "", "unique duplicates use only the first bag slot")
    for slot = 3, 6 do assert(badges(slot) == "", "positive FLB gain does not make every trinket best") end
    bags[6][1] = last
    assert(badges(1, 6) == druidIcons, "the second winner comes from the cached bank")
    local before = #lines
    badges(2)
    GameTooltip.GetOwner = function() return testButton end
    GameTooltip.GetItem = function() return "Duplicate", "item:" .. first end
    tipUpdate(GameTooltip)
    assert(#lines == before, "the losing copy's tooltip does not claim best owned")
    badges(1)
    local winnerTip = { GetOwner = GameTooltip.GetOwner, GetItem = GameTooltip.GetItem, AddLine = GameTooltip.AddLine }
    ItemRefTooltip = winnerTip
    tipUpdate(winnerTip)
    assert(lines[#lines] == "Best owned: Balance, Feral Cat, Feral Bear")
    ItemRefTooltip = GameTooltip
    worn[13] = first
    event("PLAYER_EQUIPMENT_CHANGED", 13)
    assert(badges(1) == "" and badges(2) == "", "equipped wins an exact tie")
    worn[13] = nil
    C_Item.GetItemUniquenessByID = function() return false end
    event("PLAYER_EQUIPMENT_CHANGED", 13)
    assert(badges(1) == druidIcons and badges(2) == druidIcons and badges(1, 6) == "",
        "both physical copies of a non-unique trinket may win")
    print("Mock runtime: six trinkets, unique duplicates, deterministic ties, cached bank and copy-specific tooltips passed")
end

do
    local seal, loaded, destroy, loads, reads = 13345, false, 25907, 0, 0
    local instantInfo, fullInfo, load = C_Item.GetItemInfoInstant, C_Item.GetItemInfo, C_Item.RequestLoadItemDataByID
    C_Item.GetItemInfoInstant = function(id)
        if id == seal then return id, "Armor", "Misc", "INVTYPE_FINGER", nil, 4, 0 end
        return instantInfo(id)
    end
    C_Item.GetItemInfo = function(link)
        if link == "item:13345" then
            if not loaded then return end
            return "Seal of Rivendare", link, 3, 63, 58, nil, nil, nil, nil, nil, nil, nil, nil, Enum.ItemBind.OnAcquire
        end
        return fullInfo(link)
    end
    C_Item.RequestLoadItemDataByID = function(id)
        if id == seal then loads = loads + 1 else load(id) end
    end
    TSM_API = {
        ToItemString = function(link) return link == "item:13345" and "i:13345" or nil end,
        GetCustomPriceValue = function(source)
            if source == "VendorSell" then return 23033 end
            if source == "Destroy" then reads = reads + 1; return destroy end
        end,
    }
    scores[seal], prospectiveGain[seal] = { 1, 1, 1 }, { -2.6, -21.8, -85.6 }
    bags[0][2] = seal
    local sealButton, sealIcons = button()
    event("BAG_UPDATE_DELAYED")
    local function paintSeal()
        local info = C_Container.GetContainerItemInfo(0, 2)
        assert(info.isBound == false, "model an overlay whose initial binding flag is false")
        overlay(sealButton, { bag = 0, slot = 2, info = info })
    end
    paintSeal()
    assert(shown(sealIcons) == "" and loads == 1 and reads == 0)
    event("ITEM_DATA_LOAD_RESULT", seal, true)
    assert(shown(sealIcons) == "" and loads == 1, "item load can complete before quality is available")
    loaded = true
    paintSeal()
    assert(shown(sealIcons) == deIcon and reads == 1, "unresolved quality did not poison the current price cache")
    loaded = false
    event("BAG_UPDATE_DELAYED")
    assert(shown(sealIcons) == "" and loads == 1)
    loaded = true
    event("GET_ITEM_INFO_RECEIVED", seal, true)
    assert(shown(sealIcons) == deIcon, "item-info event repaints tradeable BoP gear without retrying")
    destroy = 20000
    event("AUCTION_HOUSE_CLOSED")
    assert(shown(sealIcons) == "")
    destroy = 25907
    SlashCmdList.BLIPKIT("refresh")
    flushRefresh()
    assert(shown(sealIcons) == deIcon, "manual refresh also uses the latest TSM values")
    print("Mock runtime: Seal of Rivendare gets DE after delayed quality, ignores absent AH price, and refreshes TSM prices")
end

local function testKillIndicator()
    local globals = { "CreateFrame", "GetTime", "issecretvalue", "UnitCanAttack", "UnitIsEnemy", "UnitHealth",
        "UnitHealthMax", "UnitIsDeadOrGhost", "UnitGUID", "UnitName", "UnitPower", "C_Spell", "C_UnitAuras",
        "C_NamePlate", "EllesmereNameplates_NS", "TargetFrame", "EllesmereUIUnitFrames_Target", "GetModifiedClick",
        "InCombatLockdown", "canaccessvalue", "issecrettable", "UnitClass", "C_SpellBook", "IsPlayerSpell",
        "IsSpellKnown", "GetComboPoints", "UnitAttackPower", "UnitArmor", "UnitLevel", "UnitClassification",
        "UnitPowerMax", "GetShapeshiftFormID", "C_Traits", "C_ClassTalents", "C_SpecializationInfo", "C_DamageMeter",
        "GetCritChance" }
    local saved = {}
    for _, key in ipairs(globals) do saved[key] = _G[key] end
    local combat
    InCombatLockdown = function() return combat end
    local blocked = 0
    local function frame(parent)
        local f = { children = {}, level = 4, strata = "MEDIUM", width = 100, height = 20, shown = true }
        if parent then table.insert(parent.children, f) end
        function f:GetChildren() return (unpack or table.unpack)(self.children) end
        function f:GetParent() return parent end
        function f:SetPoint(point, anchor, _, x, y)
            self.point, self.anchor = point, anchor
            self.offsets = self.offsets or {}
            self.offsets[point] = { x, y }
        end
        function f:ClearAllPoints() self.point, self.anchor = nil, nil end
        function f:SetAllPoints(anchor) self.anchor = anchor end
        function f:SetSize(width, height) self.width, self.height = width, height end
        function f:GetWidth(ignoreRect) return ignoreRect and self.explicitWidth or self.width end
        function f:GetHeight() return self.height end
        function f:SetWidth(width) self.width = width end
        function f:SetHeight(height) self.height = height end
        function f:SetFrameStrata(strata) self.strata = strata end
        function f:SetFrameLevel(level) self.level = level end
        function f:GetFrameStrata() return self.strata end
        function f:GetFrameLevel() return self.level end
        function f:SetOrientation(orientation) self.orientation = orientation end
        function f:GetOrientation() return self.orientation or "HORIZONTAL" end
        function f:SetReverseFill(reverse) self.reverse = reverse end
        function f:GetReverseFill() return self.reverse or false end
        function f:SetStatusBarTexture() self.fill = frame() end
        function f:GetStatusBarTexture() return self.fill end
        function f:SetStatusBarColor() end
        function f:SetColorTexture() end
        function f:SetTexture() end
        function f:SetMinMaxValues(_, maximum) self.maximum = maximum end
        function f:SetValue(value) self.value = value end
        function f:SetClipsChildren(clips) self.clips = clips end
        function f:DoesClipChildren() return self.clips == true end
        function f:IsProtected() return self.protected end
        function f:SetAlpha(alpha) self.alpha = alpha end
        function f:SetShown(shown)
            if combat and self.protected then blocked = blocked + 1; error("protected visibility") end
            self.shown = shown
        end
        function f:Show() self:SetShown(true) end
        function f:Hide() self:SetShown(false) end
        function f:IsShown() return self.shown end
        f.IsVisible = f.IsShown
        function f:IsForbidden() return self.forbidden end
        function f:CreateTexture() self.texture = frame(); return self.texture end
        function f:CreateFontString()
            self.biteLabel = frame()
            function self.biteLabel:SetFormattedText(fmt, ...) self.text = string.format(fmt, ...) end
            return self.biteLabel
        end
        function f:HookScript(name, callback) self[name] = callback end
        return f
    end
    local originalCreateFrame, originalTimer = CreateFrame, C_Timer.NewTimer
    CreateFrame = function(kind, name, parent, ...)
        if parent and parent.children then return frame(parent) end
        return originalCreateFrame(kind, name, parent, ...)
    end
    local now, wake = 100
    GetTime = function() return now end
    C_Timer.NewTimer = function(delay, run)
        wake = { at = now + delay, run = run, Cancel = function(self) self.cancelled = true end }
        return wake
    end
    local secret, secretTable = {}, setmetatable({}, {
        __index = function() error("secret aura table indexed") end,
    })
    issecretvalue = function(value) return rawequal(value, secret) end
    canaccessvalue = function(value) return not rawequal(value, secret) end
    issecrettable = function(value) return rawequal(value, secretTable) end
    local first = { name = "Hogger", hp = 80, max = 100 }
    local second = { name = "Gnoll", hp = 75, max = 200 }
    local units = { target = first, nameplate1 = first, nameplate2 = second }
    UnitCanAttack = function(_, unit) return units[unit] and not units[unit].friendly end
    UnitIsEnemy = UnitCanAttack
    UnitHealth = function(unit) return units[unit].hp end
    UnitHealthMax = function(unit) return units[unit].max end
    UnitIsDeadOrGhost = function(unit) return units[unit].dead end
    UnitGUID = function(unit) return units[unit] and (units[unit].guid or units[unit].name) end
    UnitName = function(unit) return units[unit] and units[unit].name end
    UnitPower = function() return 3 end
    local spells = {
        [8921] = { "Moonfire", "Burns for 12 Arcane damage and another 36 Arcane damage over 12 sec." },
        [5570] = { "Insect Swarm", "Causes 24 Nature damage over 12 sec." },
        [1822] = { "Rake", "Rake for 5 damage and an additional 18 damage over 9 sec. Awards 1 combo point." },
        [1079] = { "Rip", "1 point : 12 damage over 12 sec. 2 points: 24 damage over 12 sec. 3 points: 36 damage over 12 sec." },
        [1978] = { "Serpent Sting", "Stings the target, causing 30 Nature damage over 15 sec." },
        [172] = { "Corruption", "Corrupts the target, causing 60 Shadow damage over 18 sec." },
    }
    C_Spell = {
        GetSpellName = function(id) return spells[id] and spells[id][1] end,
        GetSpellDescription = function(id) return spells[id] and spells[id][2] end,
    }
    C_UnitAuras = { GetAuraDataByIndex = function(unit, i)
        local mob = units[unit]
        if not mob then return end
        local auras = mob.auras
        if not auras then return secret end
        return auras[i]
    end }
    local target, plate = frame(), frame()
    local stock = frame(plate)
    TargetFrame = { TargetFrameContent = { TargetFrameContentMain = { HealthBarsContainer = { HealthBar = target } } } }
    plate.UnitFrame = { HealthBarsContainer = { healthBar = stock } }
    local existing = frame(stock)
    existing.level = 7
    local plates = { target = plate, nameplate1 = plate }
    C_NamePlate = { GetNamePlateForUnit = function(unit) return plates[unit] end }
    plate.namePlateUnitToken = "nameplate1"
    event("PLAYER_ENTERING_WORLD")
    event("NAME_PLATE_UNIT_ADDED", "nameplate1")
    assert(#target.children == 0 and #stock.children == 1, "no DoTs, no overlays")
    local count = 0
    local function cast(id, mob, caster)
        count = count + 1
        local guid = "cast" .. count
        event("UNIT_SPELLCAST_SENT", caster or "player", mob.name, guid, id)
        event("UNIT_SPELLCAST_SUCCEEDED", caster or "player", guid, id)
    end
    local function projection(root, amount, hp, max, lethal)
        local clip, window = root.children[1], root.children[2]
        local current, damage = clip.children[1], clip.children[2]
        assert(root.shown and damage.value == amount and damage.maximum == max, "wrong remaining damage")
        assert(current.value == hp and current.maximum == max)
        assert(window.shown == lethal and window.clips and clip.clips)
        assert(window.children[1].value == amount and window.children[1].maximum == hp)
        return damage, current
    end
    cast(8921, first, "party1")
    assert(#target.children == 0, "other players' casts are ignored")
    cast(8921, first, secret)
    event("UNIT_SPELLCAST_SUCCEEDED", "player", secret, 8921)
    event("UNIT_SPELLCAST_SUCCEEDED", "player", "secret-spell", secret)
    ns.KillIndicatorDots.sync(secret)
    ns.KillIndicatorDots.remove(secret)
    assert(ns.KillIndicatorDots.total(secret, now) == 0 and #target.children == 0)
    local getCVarBool = C_CVar.GetCVarBool
    local nativeMouseover = true
    C_CVar.GetCVarBool = function(cvar) return cvar == "enableMouseoverCast" and nativeMouseover end
    GetModifiedClick = function(click) if click == "MOUSEOVERCAST" then return "NONE" end end
    units.mouseover = { name = first.name, guid = "other-hogger" }
    cast(8921, first)
    assert(ns.KillIndicatorDots.total("mouseover", now) == 36 and #target.children == 0,
        "native mouseover casts land on the mouseover GUID even if the hard target shares its name")
    nativeMouseover = false
    cast(8921, first)
    C_CVar.GetCVarBool = getCVarBool
    local targetOverlay, plateOverlay = target.children[1], stock.children[2]
    local damage, current = projection(targetOverlay, 36, 80, 100, false)
    projection(plateOverlay, 36, 80, 100, false)
    assert(damage.reverse and damage.point == "BOTTOMRIGHT" and damage.anchor == current.fill and plateOverlay.level == 8)
    local segment = targetOverlay.texture
    assert(segment.shown and not damage.shown and segment.offsets.BOTTOMLEFT[1] == 44 and segment.offsets.TOPRIGHT[1] == 80)
    target.width = 200
    target.OnSizeChanged()
    event("UNIT_HEALTH", "target")
    assert(damage.width == 200)
    local getWidth, getHealth = target.GetWidth, UnitHealth
    target.GetWidth = function() error("bar dimensions unavailable") end
    target.OnSizeChanged()
    flushRefresh()
    assert(not targetOverlay.shown and plateOverlay.shown, "throwing size read hides only its overlay")
    target.GetWidth = getWidth
    UnitHealth = function(unit)
        if unit == "target" then error("health unavailable") end
        return getHealth(unit)
    end
    event("UNIT_HEALTH", "target")
    assert(not targetOverlay.shown and plateOverlay.shown, "throwing health read hides only its overlay")
    UnitHealth = getHealth
    local scan = C_UnitAuras.GetAuraDataByIndex
    event("NAME_PLATE_UNIT_ADDED", secret)
    event("NAME_PLATE_UNIT_REMOVED", secret)
    event("UNIT_HEALTH", secret)
    event("UNIT_AURA", secret)
    C_UnitAuras.GetAuraDataByIndex = function() error("restricted aura scan") end
    event("UNIT_AURA", "target")
    projection(targetOverlay, 36, 80, 100, false)
    C_UnitAuras.GetAuraDataByIndex = function() return secretTable end
    event("UNIT_AURA", "target")
    projection(targetOverlay, 36, 80, 100, false)
    C_UnitAuras.GetAuraDataByIndex = function() return { sourceUnit = "player", spellId = secret } end
    event("UNIT_AURA", "target")
    projection(targetOverlay, 36, 80, 100, false)
    C_UnitAuras.GetAuraDataByIndex = scan
    cast(5570, first)
    first.hp = 60
    event("UNIT_HEALTH", "target")
    projection(targetOverlay, 60, 60, 100, true)
    first.hp, first.max, target.level, target.strata = secret, secret, secret, secret
    event("UNIT_HEALTH", "target")
    projection(targetOverlay, 60, secret, secret, true)
    assert(not segment.shown and damage.shown, "secret health uses the StatusBar rather than numeric offsets")
    target.width, target.explicitWidth = secret, 200
    event("UNIT_HEALTH", "target")
    assert(damage.shown and damage.reverse and damage.anchor == current.fill and damage.width == 200,
        "a secret resolved width uses the explicit width without losing the current-health anchor")
    target.explicitWidth = nil
    event("UNIT_HEALTH", "target")
    assert(not damage.shown and not segment.shown and targetOverlay.children[2].shown,
        "when neither width is readable, hide the segment rather than color from zero; keep the skull")
    target.width = 200
    assert(targetOverlay.level == 50 and targetOverlay.strata == "HIGH")
    first.hp, first.max, target.level, target.strata = 80, 100, 4, "MEDIUM"
    local layer = target.GetFrameLevel
    target.GetFrameLevel = function() error("bar unavailable") end
    event("UNIT_HEALTH", "target")
    assert(not targetOverlay.shown and plateOverlay.shown, "a failing bar doesn't abort other bars")
    target.GetFrameLevel = layer
    now = 103
    event("UNIT_COMBAT", "nameplate1", "WOUND", "", 12, 64)
    projection(targetOverlay, 56, 80, 100, false)
    cast(8921, first)
    projection(targetOverlay, 68, 80, 100, false)
    now = 115
    assert(wake.at <= now and not wake.cancelled)
    wake.run()
    event("UNIT_HEALTH", "target")
    assert(not targetOverlay.shown and not plateOverlay.shown, "expiry hides both overlays")
    cast(1822, first)
    cast(1079, first)
    projection(plateOverlay, 54, 80, 100, false)
    event("NAME_PLATE_UNIT_REMOVED", "nameplate1")
    assert(not plateOverlay.shown)
    units.target, plates.nameplate1, plates.nameplate2 = second, nil, plate
    plate.namePlateUnitToken = "nameplate2"
    stock.strata, stock.level = "HIGH", 10
    event("PLAYER_TARGET_CHANGED")
    event("NAME_PLATE_UNIT_ADDED", "nameplate2")
    assert(not targetOverlay.shown and not plateOverlay.shown, "recycled frames don't carry damage to a new mob")
    cast(1978, second)
    cast(172, second)
    projection(plateOverlay, 90, 75, 200, true)
    assert(#stock.children == 2 and plateOverlay.level == 11 and plateOverlay.strata == "HIGH")
    local euiPlate, euiTarget = frame(plate), frame()
    local euiClip = frame(euiTarget)
    euiClip:SetClipsChildren(true)
    euiPlate.nameplate, euiPlate.health, euiTarget.Health = plate, frame(euiPlate), frame(euiClip)
    euiTarget.Health.orientation, euiTarget.Health.reverse = "VERTICAL", true
    EllesmereNameplates_NS, EllesmereUIUnitFrames_Target = {}, euiTarget
    combat, euiTarget.Health.protected = true, true
    event("UNIT_HEALTH", "target")
    assert(#euiTarget.Health.children == 0 and blocked == 0, "protected bar setup waits for combat to end")
    combat = false
    event("PLAYER_REGEN_ENABLED")
    event("UNIT_HEALTH", "target")
    local euiTargetOverlay, euiPlateOverlay = euiTarget.Health.children[1], euiPlate.health.children[1]
    assert(not targetOverlay.shown and not plateOverlay.shown)
    local vertical = projection(euiTargetOverlay, 90, 75, 200, true)
    projection(euiPlateOverlay, 90, 75, 200, true)
    assert(vertical.orientation == "VERTICAL" and not vertical.reverse and vertical.point == "BOTTOMRIGHT")
    local visible, health = euiTarget.IsVisible, euiPlate.health
    euiTarget.IsVisible = function() error("target UI inaccessible") end
    euiPlate.health = secret
    event("UNIT_HEALTH", "target")
    projection(targetOverlay, 90, 75, 200, true)
    projection(plateOverlay, 90, 75, 200, true)
    euiTarget.IsVisible, euiPlate.health = visible, health
    euiPlate.nameplate = secret
    event("UNIT_HEALTH", "target")
    projection(euiTargetOverlay, 90, 75, 200, true)
    projection(plateOverlay, 90, 75, 200, true)
    euiPlate.nameplate = plate
    event("UNIT_HEALTH", "target")
    combat, euiTargetOverlay.protected = true, true
    second.hp = 0
    event("UNIT_HEALTH", "target")
    event("PLAYER_TARGET_CHANGED")
    assert(euiTargetOverlay.alpha == 0 and blocked == 0, "protected overlay is masked without attempting Hide")
    combat = false
    event("PLAYER_REGEN_ENABLED")
    assert(not euiTargetOverlay.shown and not euiPlateOverlay.shown)
    assert(euiTargetOverlay.alpha == 1 and blocked == 0)
    second.hp = 75
    second.auras = {
        { spellId = 172, sourceUnit = "player", expirationTime = now + 18, duration = 18 },
        { spellId = 8921, sourceUnit = "party1", expirationTime = now + 12, duration = 12 },
    }
    event("UNIT_AURA", "target")
    projection(euiPlateOverlay, 60, 75, 200, false)
    local settings = BlipKitDB.modules.killindicator
    SlashCmdList.BLIPKIT("disable killindicator")
    assert(not settings.enabled and not euiTargetOverlay.shown and not euiPlateOverlay.shown)
    SlashCmdList.BLIPKIT("enable killindicator")
    event("UNIT_HEALTH", "target")
    assert(settings.enabled and settings.threshold == nil and euiTargetOverlay.shown and euiPlateOverlay.shown)
    SlashCmdList.BLIPKIT("toggle")
    assert(euiTargetOverlay.shown and euiPlateOverlay.shown, "item markers are toggled independently")
    plate.forbidden = true
    event("NAME_PLATE_UNIT_ADDED", "nameplate2")
    assert(not euiPlateOverlay.shown)
    second.auras = {}
    event("UNIT_AURA", "target")
    assert(not euiTargetOverlay.shown, "a readable aura removal clears the estimate immediately")
    second.auras, second.hp, second.max = nil, secret, secret
    spells[172][2] = "Corrupts the target, causing 10000 Shadow damage over 18 sec."
    cast(172, second)
    projection(euiTargetOverlay, 10000, secret, secret, true)
    local window = euiTargetOverlay.children[2]
    local lethal = window.children[1]
    local shortOfLethal = lethal.width * (1 - 10000 / 10001)
    assert(shortOfLethal >= window.width, "one HP short clips the whole skull, even for large damage projections")
    second.hp, second.max = 10000, 20000
    event("UNIT_HEALTH", "target")
    projection(euiTargetOverlay, 10000, 10000, 20000, true)
    SlashCmdList.BLIPKIT("disable killindicator")
    SlashCmdList.BLIPKIT("enable killindicator")
    EllesmereNameplates_NS, EllesmereUIUnitFrames_Target = nil, nil
    euiPlate:Hide()
    plate.forbidden = false
    second.auras, second.hp = {}, 500
    local biteId = 199999
    local tooltip = "Finishing move that causes damage per combo point and converts each extra point of energy into %s additional damage. Damage is increased by your Attack Power.\n"
    spells[biteId] = { "Ferocious Bite", tooltip:format("3.1") ..
        "1 point : 215-279 damage\n2 points: 375-439 damage\n3 points: 535-599 damage\n4 points: 695-759 damage\n5 points: 855-919 damage" }
    spells[22568] = { "Ferocious Bite", tooltip:format("2.0") ..
        "1 point : 122-162 damage\n2 points: 214-254 damage\n3 points: 306-346 damage\n4 points: 398-438 damage\n5 points: 490-530 damage" }
    local known, class = true, "DRUID"
    UnitClass = function() return class, class end
    IsPlayerSpell = function(id) return known and id == 22568 end
    GetComboPoints, IsSpellKnown = nil, nil
    C_SpellBook = {
        GetNumSpellBookSkillLines = function() return 1 end,
        GetSpellBookSkillLineInfo = function() return { itemIndexOffset = 0, numSpellBookItems = 1 } end,
        GetSpellBookItemInfo = function()
            if known then return { name = "Ferocious Bite", spellID = biteId } end
        end,
    }
    C_Spell.GetSpellPowerCost = function() return { { type = 3, cost = 25 } } end
    UnitArmor = function() return 1, 0 end
    local combo, energy = 2, 75
    local form = DRUID_CAT_FORM or 1
    GetShapeshiftFormID = function() return form end
    UnitPower = function(_, power) return power == 4 and combo or energy end
    local unrelated = frame()
    plates.nameplate3 = { UnitFrame = { healthBar = unrelated }, IsForbidden = function() return false end }
    units.nameplate3 = first
    event("NAME_PLATE_UNIT_ADDED", "nameplate3")
    event("SPELLS_CHANGED")
    assert(ns.KillIndicatorBite.estimate() == 530, "select the strongest known rank, including renumbered spellbook entries")
    local function checkBite(root, damage, lethal, windowIndex)
        assert(root.shown and root.biteLabel.shown and root.biteLabel.text == "Bite: " .. damage,
            "expected Bite: " .. damage .. ", got " .. tostring(root.biteLabel and root.biteLabel.text)
                .. ", root shown: " .. tostring(root.shown))
        local window = root.children[windowIndex or 3]
        assert(window.shown == lethal and window.clips)
    end
    assert(settings.bite and #unrelated.children == 0)
    checkBite(targetOverlay, 530, true)
    checkBite(plateOverlay, 530, true)
    assert(not targetOverlay.children[1].shown, "Bite can show without a DoT")
    form = 0
    event("UPDATE_SHAPESHIFT_FORM")
    assert(not targetOverlay.shown and not plateOverlay.shown, "leaving Cat Form hides Bite on both Blizzard bars")
    form = DRUID_CAT_FORM or 1
    event("UPDATE_SHAPESHIFT_FORM")
    checkBite(targetOverlay, 530, true)
    checkBite(plateOverlay, 530, true)
    energy = 25
    event("UNIT_POWER_FREQUENT", "player", "ENERGY")
    checkBite(targetOverlay, 375, false)
    combo, energy = secret, secret
    spells[5221] = { "Shred", "Awards 1 combo point." }
    cast(5221, second)
    checkBite(targetOverlay, 535, true)
    cast(biteId, second)
    assert(not targetOverlay.shown and not plateOverlay.shown, "spending counted points hides Bite on both Blizzard bars")
    combo, energy, second.hp = 5, 25, secret
    EllesmereNameplates_NS, EllesmereUIUnitFrames_Target = {}, euiTarget
    euiPlate:Show()
    event("UNIT_POWER_UPDATE", "player", "COMBO_POINTS")
    local euiBite = euiTarget.children[2]
    assert(euiBite:GetParent() == euiTarget and euiBite.anchor == euiTarget.Health)
    checkBite(euiBite, 855, true, 1)
    checkBite(euiPlateOverlay, 855, true)
    local biteWindow = euiPlateOverlay.children[3]
    local biteLethal = biteWindow.children[1]
    assert(biteLethal.maximum == secret and biteLethal.value == 855)
    assert(biteLethal.width * (1 - 855 / 856) >= biteWindow.width)
    second.auras = { { spellId = 8921, sourceUnit = "player", expirationTime = now + 12, duration = 12 } }
    event("UNIT_AURA", "target")
    combo = 0
    event("UNIT_POWER_UPDATE", "player", "COMBO_POINTS")
    assert(not euiBite.shown and not euiPlateOverlay.biteLabel.shown and not biteWindow.shown,
        "readable zero points hide the Bite label and skull on EllesmereUI")
    assert(euiTargetOverlay.shown and euiPlateOverlay.shown, "zero points do not hide the DoT overlays")
    second.auras = {}
    event("UNIT_AURA", "target")
    local biteDescription = spells[biteId][2]
    spells[biteId][2] = biteDescription:gsub("215%-279", "0-0")
    combo = 1
    event("SPELLS_CHANGED")
    assert(biteDescription ~= spells[biteId][2] and not euiBite.shown and not euiPlateOverlay.shown,
        "zero projected damage hides Bite even with a combo point")
    spells[biteId][2], combo = biteDescription, 5
    event("SPELLS_CHANGED")
    ns.KillIndicatorBite.setEnabled(false)
    flushRefresh()
    assert(not euiBite.shown and not euiTargetOverlay.shown and not euiPlateOverlay.shown)
    ns.KillIndicatorBite.setEnabled(true)
    flushRefresh()
    checkBite(euiBite, 855, true, 1)
    class = "HUNTER"
    event("SPELLS_CHANGED")
    assert(not euiTargetOverlay.shown and not euiPlateOverlay.shown)
    class, known = "DRUID", false
    event("SPELLS_CHANGED")
    assert(not euiTargetOverlay.shown and not euiPlateOverlay.shown)
    known = true
    event("SPELLS_CHANGED")
    checkBite(euiBite, 855, true, 1)
    local bite = ns.KillIndicatorBite
    local ap, penalty, armor, classification = 900, -10, 5500, "normal"
    UnitAttackPower = function() return ap, 110, penalty end
    UnitArmor = function() return 5500, armor end
    UnitLevel = function(unit) return unit == "player" and 60 or classification == "worldboss" and -1 or 60 end
    UnitClassification = function() return classification end
    combo, energy = 2, 75
    event("UNIT_ATTACK_POWER", "player")
    assert(bite.estimate() == 302, "530 tooltip plus 74 AP, halved by 5500 armor")
    ap = secret
    assert(bite.estimate() == 302, "secret AP retains the cached total")
    ap, form = 0, 0
    event("UPDATE_SHAPESHIFT_FORM")
    assert(bite.estimate() == nil and not euiBite.shown and not euiPlateOverlay.shown,
        "caster form hides Bite on both EllesmereUI bars")
    ap, form = secret, DRUID_CAT_FORM or 1
    assert(bite.estimate() == 302, "caster form does not replace Cat AP")
    ap, armor = 900, secret
    assert(bite.estimate() == math.floor(604 * 5500 / 9066), "secret armor uses level baseline")
    classification = "worldboss"
    assert(bite.estimate() == math.floor(604 * 5500 / 9231), "skull boss uses player level plus three")
    classification, armor = "normal", 5500

    local talentRanks = { 2, 3, 4 }
    C_SpecializationInfo = {
        GetActiveSpecGroup = function() return 1 end,
        GetCombatConfigIDForSpecGroup = function(group) assert(group == 1); return 7 end,
    }
    C_Traits = {
        GetConfigInfo = function(id) assert(id == 7); return { treeIDs = { 10 } } end,
        GetTreeNodes = function() return { 1, 2, 3 } end,
        GetNodeInfo = function(_, node) return { entryIDs = { node }, activeRank = talentRanks[node] } end,
        GetEntryInfo = function(_, entry) return { definitionID = entry } end,
        GetDefinitionInfo = function(id) return { spellID = ({ 16858, 17069, 1223246 })[id] } end,
    }
    event("TRAIT_CONFIG_UPDATED")
    assert(bite.estimate() == math.floor(302 * 1.06 * 1.06), "Feral Aggression and Naturalist apply per active rank")
    second.auras = { { spellId = 1822, sourceUnit = "player", expirationTime = now + 9, duration = 9, applications = 1 } }
    event("UNIT_AURA", "target")
    assert(bite.estimate() == math.floor(302 * 1.06 * 1.06 * 1.12), "Rend and Tear applies to an active bleed")
    now = now + 10
    assert(bite.estimate() == math.floor(302 * 1.06 * 1.06), "expired bleed stops boosting Bite")
    second.auras, talentRanks = {}, { 0, 0, 0 }
    event("TRAIT_CONFIG_UPDATED")

    units.player = { guid = "Druid" }
    local sessions, total = { { sessionID = 9 } }, 419.76
    C_DamageMeter = {
        GetAvailableCombatSessions = function() return sessions end,
        GetCombatSessionSourceFromID = function(id, _, guid)
            assert(id ~= 9 and guid == "Druid")
            return { combatSpells = { { spellID = biteId, totalAmount = total, overkillAmount = 0 } } }
        end,
    }
    GetCritChance = function() return 20 end
    local key = biteId .. ":normal"
    local function learn(casts, hiddenLast)
        event("PLAYER_REGEN_DISABLED")
        for i = 1, casts do
            combo = hiddenLast and i == casts and secret or 2
            local guid = "bite-" .. i
            event("UNIT_SPELLCAST_SENT", "player", second.name, guid, biteId)
            event("UNIT_SPELLCAST_SUCCEEDED", "player", guid, biteId)
        end
        sessions[#sessions + 1] = { sessionID = 9 + #sessions }
        event("PLAYER_REGEN_ENABLED")
        combo = 2
    end
    learn(1)
    assert(math.abs(settings.biteRatios[key].ratio - 1.02) < 0.0001 and bite.estimate() == 308,
        "normalize expected crit contribution before blending against the noncritical midpoint")
    local firstRatio = settings.biteRatios[key]
    total = 419.76 * 2
    learn(2, true)
    assert(settings.biteRatios[key] == firstRatio, "a counted-only cast invalidates the aggregate for this rank")
    total = 419.76 * 10
    learn(10)
    assert(settings.biteRatios[key].weight == 10 and settings.biteRatios[key].ratio > firstRatio.ratio,
        "correction converges with capped weight")
    print("Mock runtime: Bite AP cache, talents, armor, and eligible crit-normalized meter correction passed")
    local dots = ns.KillIndicatorDots
    second.auras, class = nil, "WARLOCK"
    dots.reset()
    spells[348] = { "Immolate", "Burns for 50 Fire damage and an additional 100 Fire damage over 15 sec." }
    local getMeter = C_DamageMeter.GetCombatSessionSourceFromID
    C_DamageMeter.GetCombatSessionSourceFromID = function()
        return { combatSpells = { { spellID = 348, totalAmount = 110, overkillAmount = 0 } } }
    end
    event("PLAYER_REGEN_DISABLED")
    cast(348, second)
    now = now + 3
    event("UNIT_COMBAT", "target", "WOUND", "", secret, 4)
    now = now + 3
    event("UNIT_COMBAT", "target", "WOUND", "", secret, 4)
    sessions[#sessions + 1] = { sessionID = 9 + #sessions }
    event("PLAYER_REGEN_ENABLED")
    assert(settings.dotTicks[348] == 30, "hidden ticks learn periodic damage after subtracting the upfront hit")
    C_DamageMeter.GetCombatSessionSourceFromID = getMeter
    dots.reset()
    cast(348, second)
    assert(dots.total("target", now) == 150, "learned sizes survive tracking resets")
    spells[109348] = { "Immolate", "Burns for 50 Fire damage and an additional 200 Fire damage over 15 sec." }
    cast(109348, second)
    assert(dots.total("target", now) == 200, "learning doesn't cross spell ranks")

    dots.reset()
    spells[1311677] = { "Curse of the Elements", "Increases Magic damage taken by 8%." }
    spells[980] = { "Curse of Agony", "Causes 1,200 Shadow damage over 24 sec." }
    cast(1311677, second)
    cast(980, second)
    assert(dots.total("target", now) == 1296)
    now = now + 2
    event("UNIT_COMBAT", "target", "WOUND", "", secret, 32)
    assert(dots.total("target", now) == 1242, "Agony's opening tick is half strength, including Curse of the Elements")

    dots.reset()
    class, combo = "DRUID", secret
    cast(1822, second)
    cast(1822, second)
    cast(1822, second)
    cast(1079, second)
    assert(dots.total("target", now) == 54, "three counted builders select the three-point Rip row")

    dots.reset()
    cast(1978, second)
    now = now + 3.75
    event("UNIT_COMBAT", "target", "WOUND", "", 10, 8)
    assert(dots.total("target", now) == 40)
    now = now + 2.5
    assert(dots.total("target", now) == 40, "a late projectile tick shifts the rest of the schedule")
    spells[172][2] = "Causes 60 Shadow damage over 18 sec."
    cast(172, second)
    now = now + 3
    event("UNIT_COMBAT", "target", "WOUND", "", 100, 32)
    now = now + 0.1
    event("UNIT_COMBAT", "target", "WOUND", "", 12, 32)
    assert(settings.dotTicks[172] == 12, "a closer same-school hit corrects a mistaken tick in the same slot")
    print("Mock runtime: DoT meter calibration, rank isolation, Agony, counted Rip and projectile timing passed")
    SlashCmdList.BLIPKIT("disable killindicator")
    assert(not euiTargetOverlay.shown and not euiPlateOverlay.shown)
    SlashCmdList.BLIPKIT("enable killindicator")
    units.target, plates.target = nil, nil
    event("PLAYER_TARGET_CHANGED")
    assert(not euiTargetOverlay.shown and not euiPlateOverlay.shown)
    print("Mock runtime: Bite rank, combo points, energy, lethal clipping, target bars, nameplates and toggles passed")
    C_Timer.NewTimer = originalTimer
    for _, key in ipairs(globals) do _G[key] = saved[key] end
    print("Mock runtime: DoT application, ticks, refresh, expiration, lethal and secret projections, nameplate reuse and toggles passed")
end

testKillIndicator()

local function testOnyxiaAlert()
    local keys = { "C_UnitAuras", "UnitBuff", "PlaySound", "SOUNDKIT", "RaidNotice_AddMessage",
        "RaidWarningFrame", "ChatTypeInfo", "canaccessvalue", "GetTime" }
    local saved = {}
    for _, key in ipairs(keys) do saved[key] = _G[key] end

    local spellName = "Rallying Cry of the Dragonslayer"
    local localized = { spellId = 22888, name = "Localized world buff" }
    local other = { spellId = 24425, name = "Spirit of Zandalar" }
    local opaque = {}
    local now = 1000
    local buffs, byID, sounds, warnings = { localized }, nil, 0, {}
    GetTime = function() return now end
    localized.expirationTime = now + 80 * 60
    canaccessvalue = function(value) return not rawequal(value, opaque) end
    C_UnitAuras = {
        GetAuraDataByIndex = function(unit, index, filter)
            assert(unit == "player" and filter == "HELPFUL")
            return buffs[index]
        end,
        GetPlayerAuraBySpellID = function(id)
            if id == 22888 then return byID end
        end,
    }
    SOUNDKIT = { RAID_WARNING = 42 }
    PlaySound = function(sound, channel)
        assert(sound == (SOUNDKIT and 42 or 8959) and channel == "Master")
        sounds = sounds + 1
    end
    RaidWarningFrame, ChatTypeInfo = {}, { RAID_WARNING = {} }
    local function recordWarning(frame, text, color)
        assert(frame == RaidWarningFrame and color == ChatTypeInfo.RAID_WARNING)
        warnings[#warnings + 1] = text
    end
    RaidWarningFrame.AddMessage = recordWarning
    RaidNotice_AddMessage = nil
    local function check(count, lastAlert)
        assert(sounds == count and #warnings == count, ("Expected %d alerts; got %d sounds and %d warnings")
            :format(count, sounds, #warnings))
        if lastAlert then assert(warnings[count] == spellName .. " " .. lastAlert .. "!") end
    end

    assert(BlipKitDB.modules.onyxia.enabled)
    event("PLAYER_ENTERING_WORLD", true, false)
    event("UNIT_AURA", "player")
    event("PLAYER_ENTERING_WORLD", false, true)
    event("UNIT_AURA", "player")
    check(0)

    buffs = {}
    event("PLAYER_ENTERING_WORLD", true, false)
    now = now + 10
    buffs = { localized }
    event("UNIT_AURA", "player")
    check(0)

    localized.expirationTime = now + 100 * 60
    event("UNIT_AURA", "player")
    check(0)

    now = now + 10 * 60 - 1
    localized.expirationTime = now + 120 * 60
    now = now + 2
    event("UNIT_AURA", "player")
    check(0)

    now = localized.expirationTime - 90 * 60
    localized.expirationTime = now + 120 * 60
    event("UNIT_AURA", "player")
    check(0)

    now = localized.expirationTime - 90 * 60 + 1
    localized.expirationTime = now + 120 * 60
    event("UNIT_AURA", "player")
    event("UNIT_AURA", "player")
    check(1, "refreshed")

    event("PLAYER_LEAVING_WORLD")
    buffs = {}
    event("UNIT_AURA", "player")
    event("PLAYER_ENTERING_WORLD", false, false)
    now = now + 2
    localized.expirationTime = now + 120 * 60
    buffs = { localized }
    event("UNIT_AURA", "player")
    check(1)

    buffs = {}
    event("PLAYER_ENTERING_WORLD", false, true)
    localized.expirationTime = now - 1 + 120 * 60
    now = now + 10
    buffs = { localized }
    event("UNIT_AURA", "player")
    check(1)

    buffs = { other }
    event("UNIT_AURA", "player")
    localized.expirationTime = now + 120 * 60
    buffs = { other, localized }
    event("UNIT_AURA", "party1")
    check(1)
    event("UNIT_AURA", "player")
    event("UNIT_AURA", "player")
    check(2, "gained")

    buffs = { opaque }
    event("UNIT_AURA", "player")
    buffs = { localized }
    event("PLAYER_ENTERING_WORLD", false, false)
    event("UNIT_AURA", "player")
    check(2)

    now = now + 5
    SlashCmdList.BLIPKIT("disable onyxia")
    buffs = {}
    event("UNIT_AURA", "player")
    local named = { name = spellName, expirationTime = now + 120 * 60 }
    buffs = { named }
    event("UNIT_AURA", "player")
    SlashCmdList.BLIPKIT("enable onyxia")
    event("UNIT_AURA", "player")
    check(2)

    buffs = {}
    event("UNIT_AURA", "player")
    localized.expirationTime = now + 120 * 60
    byID = localized
    event("UNIT_AURA", "player")
    check(3, "gained")

    now = now + 1
    named.expirationTime = now + 120 * 60
    C_UnitAuras, SOUNDKIT = nil, nil
    RaidWarningFrame.AddMessage, RaidNotice_AddMessage = nil, recordWarning
    UnitBuff = function(unit, index)
        assert(unit == "player")
        local aura = buffs[index]
        if aura then return aura.name, nil, nil, nil, nil, aura.expirationTime, nil, nil, nil, aura.spellId end
    end
    event("UNIT_AURA", "player")
    buffs = { named }
    event("UNIT_AURA", "player")
    check(4, "gained")

    for _, key in ipairs(keys) do _G[key] = saved[key] end
    print("Mock runtime: Onyxia alert late login/reload/zoning, refresh threshold at 90 minutes, fresh gains without cooldown, duplicate events and toggles passed")
end

do
    local auraAPI, access = C_UnitAuras, canaccessvalue
    local secretUnit, scans = {}, 0
    canaccessvalue = function(value) return not rawequal(value, secretUnit) end
    C_UnitAuras = { GetAuraDataByIndex = function(unit, index, filter)
        assert(unit == "player" and index == 1 and filter == "HELPFUL")
        scans = scans + 1
    end }
    event("UNIT_AURA", "target")
    assert(scans == 0)
    event("UNIT_AURA", secretUnit)
    assert(scans == 1, "the TOC-loaded Proc Alerts refreshes on an opaque unit token")
    C_UnitAuras, canaccessvalue = auraAPI, access
end

testOnyxiaAlert()

dofile("tests/procs.lua")
