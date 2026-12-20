local _, ns = ...
local Items = ns.Items
local Fishing = {}
ns.Fishing = Fishing

_G.BINDING_HEADER_BLIPKIT = "BlipKit"
_G.BINDING_NAME_BLIPKIT_FISHING_TOGGLE = "Toggle Fishing Mode"

local bindingFrame = CreateFrame("Frame")
local settings, hud, updateBinding
local channeling, looting, waitingPostReel, pendingActive, appliedAutoLootFix = false, false, false, nil, false
local reelToken, lastPause, updatingBinding = 0, nil, false

local FISHING_SPELLS = {
    [7620] = true,    -- Apprentice
    [7731] = true,    -- Journeyman
    [7732] = true,    -- Expert
    [18248] = true,   -- Artisan
    [33095] = true,   -- Master
    [51294] = true,   -- Grand Master
    [88868] = true,   -- Illustrious
    [1240948] = true, -- Forever Rank 1
    [1240959] = true, -- Forever Rank 2
    [1240970] = true, -- Forever Rank 3
    [1240983] = true, -- Forever Rank 4
}

-- Ranked by fishing skill bonus so multiple carried poles pick the strongest.
local FISHING_POLES = {
    [19970] = 35,  -- Arcanite Fishing Pole
    [44050] = 30,  -- Mastercraft Kalu'ak Fishing Pole
    [45991] = 30,  -- Bone Fishing Pole
    [45992] = 30,  -- Jeweled Fishing Pole
    [19022] = 25,  -- Nat Pagle's Extreme Angler FC-5000
    [6367] = 20,   -- Big Iron Fishing Pole
    [25978] = 20,  -- Seth's Graphite Fishing Pole
    [285094] = 15, -- Ravaged Fishing Pole (Forever)
    [6366] = 15,   -- Darkwood Fishing Pole
    [45858] = 5,   -- Nat's Lucky Fishing Pole
    [6365] = 5,    -- Strong Fishing Pole
    [12225] = 3,   -- Blump Family Fishing Pole
    [6256] = 1,    -- Fishing Pole
    [45120] = 1,   -- Basic Fishing Pole
    [46337] = 1,   -- Staat's Fishing Pole
    [52678] = 1,   -- Jonathan's Fishing Pole
}

local FISHING_GEAR = {
    [19972] = { slot = 1, rank = 5 },  -- Lucky Fishing Hat
    [33820] = { slot = 1, rank = 10 }, -- Weather-Beaten Fishing Hat
    [19969] = { slot = 8, rank = 5 },  -- Nat Pagle's Extreme Anglin' Boots
}

local TRAVEL_FORMS = {
    [3] = true,  -- Travel Form
    [4] = true,  -- Aquatic Form
    [27] = true, -- Swift Flight Form
    [29] = true, -- Flight Form
}

local SLOT_NAMES = {
    head = 1, neck = 2, shoulder = 3, shirt = 4, chest = 5, waist = 6,
    legs = 7, feet = 8, wrist = 9, hands = 10, finger1 = 11, finger2 = 12,
    trinket1 = 13, trinket2 = 14, back = 15, mainhand = 16, weapon = 16,
    pole = 16, offhand = 17, ranged = 18, tabard = 19,
}

local KEY_ALIASES = {
    WHEELUP = "MOUSEWHEELUP",
    MWHEELUP = "MOUSEWHEELUP",
    MWU = "MOUSEWHEELUP",
    SCROLLUP = "MOUSEWHEELUP",
    WHEELDOWN = "MOUSEWHEELDOWN",
    MWHEELDOWN = "MOUSEWHEELDOWN",
    MWD = "MOUSEWHEELDOWN",
    SCROLLDOWN = "MOUSEWHEELDOWN",
    SCROLL = "MOUSEWHEELDOWN",
}

local SOFT_INTERACT_CVARS = {
    SoftTargetInteract = "3",
    SoftTargetInteractArc = "2",
    SoftTargetInteractRange = "45",
    SoftTargetInteractRangeIsHard = "0",
}

local function inCombat()
    return _G.InCombatLockdown and _G.InCombatLockdown() or false
end

local function getCVar(name)
    if _G.C_CVar and _G.C_CVar.GetCVar then return _G.C_CVar.GetCVar(name) end
    if _G.GetCVar then return _G.GetCVar(name) end
end

local function setCVar(name, value)
    if _G.C_CVar and _G.C_CVar.SetCVar then
        pcall(_G.C_CVar.SetCVar, name, value)
    elseif _G.SetCVar then
        pcall(_G.SetCVar, name, value)
    end
end

local function getSpellName(spellID)
    local name
    if _G.C_Spell and _G.C_Spell.GetSpellInfo then
        local info = _G.C_Spell.GetSpellInfo(spellID)
        if ns.CanAccess(info) and type(info) == "table" then name = info.name end
    elseif _G.GetSpellInfo then
        name = _G.GetSpellInfo(spellID)
    end
    if ns.CanAccess(name) and type(name) == "string" then return name end
end

local function fishingSpellName()
    return getSpellName(7620) or "Fishing"
end

local function isFishingSpell(spellID)
    if not ns.CanAccess(spellID) or type(spellID) ~= "number" then return false end
    if FISHING_SPELLS[spellID] then return true end
    local name = getSpellName(spellID)
    return name ~= nil and name == fishingSpellName()
end

local function normalizeKey(raw)
    if type(raw) ~= "string" then return nil end
    local trimmed = raw:match("^%s*(.-)%s*$")
    if trimmed == "" then return nil end
    local upper = trimmed:upper()
    local prefix, tail = upper:match("^(.-%-)(%S+)$")
    if prefix and KEY_ALIASES[tail] then return prefix .. KEY_ALIASES[tail] end
    return KEY_ALIASES[upper] or upper
end

local function isWheelKey(key)
    return key ~= nil and (key:match("MOUSEWHEELUP$") ~= nil or key:match("MOUSEWHEELDOWN$") ~= nil)
end

local function baseKey(key)
    return key and key:match("([^%-]+)$") or key
end

local function isFishingPole(linkOrID)
    local id = type(linkOrID) == "number" and linkOrID or Items.ID(linkOrID)
    if not id then return false, 0 end
    if FISHING_POLES[id] then return true, FISHING_POLES[id] end
    local _, _, _, _, _, classID, subclassID = C_Item.GetItemInfoInstant(id)
    if classID == 2 and subclassID == 20 then
        local ilvl = select(4, C_Item.GetItemInfo(linkOrID)) or 0
        return true, 10 + ilvl * 0.01
    end
    return false, 0
end

local function maxBagSlot()
    return _G.NUM_BAG_SLOTS or 4
end

local function findInBags(target)
    local targetKey = type(target) == "string" and Items.Key(target)
    local targetID = type(target) == "number" and target or Items.ID(target)
    if not targetID then return end
    local fallbackBag, fallbackSlot
    for bag = 0, maxBagSlot() do
        local slots = C_Container.GetContainerNumSlots(bag) or 0
        for slot = 1, slots do
            local link, _, rawID = Items.BagRecord(bag, slot)
            local id = rawID or Items.ID(link)
            if id == targetID then
                if targetKey and link and Items.Key(link) == targetKey then
                    return bag, slot, link
                end
                if not fallbackBag then fallbackBag, fallbackSlot = bag, slot end
            end
        end
    end
    return fallbackBag, fallbackSlot
end

local function sameItem(a, b)
    if not a or not b then return false end
    local ka, kb = Items.Key(a), Items.Key(b)
    if ka and kb then return ka == kb end
    return Items.ID(a) == Items.ID(b)
end

local function canUseItem(id)
    if not id then return false end
    if _G.C_PlayerInfo and _G.C_PlayerInfo.CanUseItem then
        return _G.C_PlayerInfo.CanUseItem(id) ~= false
    end
    return true
end

local function equipIntoSlot(target, invSlot)
    local worn = GetInventoryItemLink("player", invSlot)
    if worn and sameItem(worn, target) then return true, false end
    local id = type(target) == "number" and target or Items.ID(target)
    if not canUseItem(id) then return false, false end
    local bag, bagSlot = findInBags(target)
    if not bag then return false, false end
    if _G.ClearCursor then _G.ClearCursor() end
    if C_Container.PickupContainerItem and _G.EquipCursorItem then
        C_Container.PickupContainerItem(bag, bagSlot)
        _G.EquipCursorItem(invSlot)
        return true, true
    end
    local equipByName = C_Item.EquipItemByName or _G.EquipItemByName
    if equipByName then
        equipByName(target, invSlot)
        return true, true
    end
    return false, false
end

local function unequipSlot(invSlot)
    if not GetInventoryItemLink("player", invSlot) then return true, false end
    if not _G.PickupInventoryItem then return false, false end
    if _G.ClearCursor then _G.ClearCursor() end
    for bag = 0, maxBagSlot() do
        local slots = C_Container.GetContainerNumSlots(bag) or 0
        for slot = 1, slots do
            if not C_Container.GetContainerItemInfo(bag, slot) and C_Container.PickupContainerItem then
                _G.PickupInventoryItem(invSlot)
                C_Container.PickupContainerItem(bag, slot)
                return true, true
            end
        end
    end
    if _G.PutItemInBackpack then
        _G.PickupInventoryItem(invSlot)
        _G.PutItemInBackpack()
        return true, true
    end
    return false, false
end

local function detectAutoGear()
    local bestPole, bestPoleRank = nil, -1
    local bestGear, bestGearRank = {}, {}

    local function consider(link, equipped)
        if not link then return end
        local id = Items.ID(link)
        if not id or (not equipped and not canUseItem(id)) then return end
        local pole, rank = isFishingPole(link)
        if pole and (rank > bestPoleRank or (rank == bestPoleRank and equipped)) then
            bestPole, bestPoleRank = link, rank
        end
        local gear = FISHING_GEAR[id]
        if gear then
            local prev = bestGearRank[gear.slot] or -1
            if gear.rank > prev or (gear.rank == prev and equipped) then
                bestGear[gear.slot] = link
                bestGearRank[gear.slot] = gear.rank
            end
        end
    end

    for invSlot = 1, 19 do
        consider(GetInventoryItemLink("player", invSlot), true)
    end
    for bag = 0, maxBagSlot() do
        local slots = C_Container.GetContainerNumSlots(bag) or 0
        for slot = 1, slots do
            local link = Items.BagRecord(bag, slot)
            consider(link, false)
        end
    end

    if bestPole then bestGear[16] = bestPole end
    return bestGear
end

local function desiredFishingGear()
    local auto = detectAutoGear()
    if settings and settings.gear and next(settings.gear) then
        local chosen = {}
        for slot, link in pairs(settings.gear) do chosen[slot] = link end
        if not chosen[16] and auto[16] then chosen[16] = auto[16] end
        return chosen
    end
    return auto
end

local function saveCVar(name, value)
    settings.savedCVars = settings.savedCVars or {}
    if settings.savedCVars[name] == nil then
        settings.savedCVars[name] = getCVar(name)
    end
    setCVar(name, value)
end

local function updateAutoLoot()
    if settings.autoLoot then
        saveCVar("autoLootDefault", "1")
        if not appliedAutoLootFix and _G.C_AutoLoot and _G.C_AutoLoot.SetUseAutoLootToggle then
            pcall(_G.C_AutoLoot.SetUseAutoLootToggle, true)
            appliedAutoLootFix = true
        end
    elseif settings.savedCVars.autoLootDefault ~= nil then
        setCVar("autoLootDefault", settings.savedCVars.autoLootDefault)
        settings.savedCVars.autoLootDefault = nil
    end
end

local function applyCVars()
    for name, value in pairs(SOFT_INTERACT_CVARS) do saveCVar(name, value) end
    updateAutoLoot()
end

local function restoreCVars()
    if not settings or not settings.savedCVars then return end
    for name, value in pairs(settings.savedCVars) do setCVar(name, value) end
    settings.savedCVars = {}
end

function Fishing.SetAutoLoot(enabled)
    if settings.autoLoot == enabled then return end
    settings.autoLoot = enabled
    if settings.active and not inCombat() then updateAutoLoot() end
end

local function pauseReason()
    if _G.UnitIsDeadOrGhost and _G.UnitIsDeadOrGhost("player") then return "Dead" end
    if _G.IsMounted and _G.IsMounted() then return "Mounted" end
    local _, classToken = UnitClass("player")
    if classToken == "DRUID" and _G.GetShapeshiftFormID then
        local form = _G.GetShapeshiftFormID()
        if form and TRAVEL_FORMS[form] then return "Shapeshifted" end
    end
    if _G.IsSwimming and _G.IsSwimming() then return "Swimming" end
end

local function ensureHUD()
    if hud or not _G.UIParent then return hud end
    local frame = CreateFrame("Button", "BlipKitFishingHUD", _G.UIParent)
    if not frame or not frame.SetSize or not frame.CreateTexture or not frame.CreateFontString then return nil end
    frame:SetSize(210, 26)
    if frame.SetFrameStrata then frame:SetFrameStrata("MEDIUM") end
    if frame.SetClampedToScreen then frame:SetClampedToScreen(true) end
    if frame.SetMovable then frame:SetMovable(true) end
    if frame.EnableMouse then frame:EnableMouse(true) end
    if frame.RegisterForDrag then frame:RegisterForDrag("LeftButton") end
    if frame.SetPoint then
        local pos = settings and settings.hudPos
        if pos and pos.point then
            frame:SetPoint(pos.point, _G.UIParent, pos.point, pos.x or 0, pos.y or 0)
        else
            frame:SetPoint("TOP", _G.UIParent, "TOP", 0, -140)
        end
    end
    frame:SetScript("OnDragStart", function(self)
        if self.StartMoving then self:StartMoving() end
    end)
    frame:SetScript("OnDragStop", function(self)
        if self.StopMovingOrSizing then self:StopMovingOrSizing() end
        if settings and self.GetPoint then
            local point, _, _, x, y = self:GetPoint()
            settings.hudPos = { point = point, x = x, y = y }
        end
    end)
    frame:SetScript("OnClick", function(_, button)
        if button == "RightButton" then Fishing.Toggle() end
    end)
    if frame.RegisterForClicks then frame:RegisterForClicks("RightButtonUp") end

    local bg = frame:CreateTexture(nil, "BACKGROUND")
    if bg.SetAllPoints then bg:SetAllPoints() end
    if bg.SetColorTexture then bg:SetColorTexture(0.06, 0.08, 0.11, 0.88) end

    local icon = frame:CreateTexture(nil, "ARTWORK")
    icon:SetSize(18, 18)
    icon:SetPoint("LEFT", frame, "LEFT", 6, 0)
    icon:SetTexture("Interface\\Icons\\Trade_Fishing")
    frame.icon = icon

    local text = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    if text.SetPoint then text:SetPoint("LEFT", icon, "RIGHT", 6, 0) end
    frame.text = text

    hud = frame
    return hud
end

local function updateHUD(label)
    if not settings or not settings.active or not settings.hud or not ns.IsEnabled("fishing") then
        if hud and hud.Hide then hud:Hide() end
        return
    end
    local frame = ensureHUD()
    if not frame then return end
    if frame.text and frame.text.SetText then frame.text:SetText(label) end
    if frame.Show then frame:Show() end
end

local function isToggleKey(key)
    if not key or not _G.GetBindingKey then return false end
    local k1, k2 = _G.GetBindingKey("BLIPKIT_FISHING_TOGGLE")
    return (k1 and normalizeKey(k1) == key) or (k2 and normalizeKey(k2) == key) or false
end

local function clearBinding()
    if _G.ClearOverrideBindings then _G.ClearOverrideBindings(bindingFrame) end
end

local function setWatcher(active)
    if not bindingFrame.SetScript then return end
    if not active then
        bindingFrame:SetScript("OnUpdate", nil)
        return
    end
    local elapsedTotal = 0
    bindingFrame:SetScript("OnUpdate", function(_, elapsed)
        elapsedTotal = elapsedTotal + (elapsed or 0)
        if elapsedTotal < 0.3 then return end
        elapsedTotal = 0
        if not settings or not settings.active or inCombat() then return end
        local currentPause = pauseReason()
        if currentPause ~= lastPause then
            lastPause = currentPause
            updateBinding()
        end
    end)
end

updateBinding = function()
    if updatingBinding then return end
    updatingBinding = true
    if inCombat() then
        updateHUD("Fishing: Combat")
        updatingBinding = false
        return
    end
    if not settings or not settings.active or not ns.IsEnabled("fishing") then
        clearBinding()
        updateHUD()
        updatingBinding = false
        return
    end
    local paused = pauseReason()
    lastPause = paused
    if paused then
        clearBinding()
        updateHUD("Fishing: Paused (" .. paused .. ")")
        updatingBinding = false
        return
    end
    local key = normalizeKey(settings.actionKey) or "MOUSEWHEELDOWN"
    clearBinding()
    if isToggleKey(key) then
        updateHUD("Fishing: Key conflict (" .. key .. ")")
        updatingBinding = false
        return
    end
    if channeling or looting or waitingPostReel then
        if _G.SetOverrideBinding then
            _G.SetOverrideBinding(bindingFrame, true, key, "INTERACTTARGET")
        end
        updateHUD("Fishing: Reel [" .. key .. "]")
    else
        if _G.SetOverrideBindingSpell then
            _G.SetOverrideBindingSpell(bindingFrame, true, key, fishingSpellName())
        end
        updateHUD("Fishing: Cast [" .. key .. "]")
    end
    updatingBinding = false
end

local function equipFishingGear()
    settings.restore = settings.restore or {}
    local targets = desiredFishingGear()
    local equippedCount = 0
    for invSlot, target in pairs(targets) do
        local current = GetInventoryItemLink("player", invSlot)
        if not current or not sameItem(current, target) then
            if settings.restore[invSlot] == nil then
                settings.restore[invSlot] = current or false
            end
            if invSlot == 16 then
                local offhand = GetInventoryItemLink("player", 17)
                if offhand and settings.restore[17] == nil then
                    settings.restore[17] = offhand
                end
            end
            local ok, changed = equipIntoSlot(target, invSlot)
            if ok and changed then equippedCount = equippedCount + 1 end
        end
    end
    return equippedCount
end

local function restoreNormalGear()
    if not settings or not settings.restore then return 0 end
    local restored = 0
    -- Restore mainhand before offhand so a 2H fishing pole is unequipped first.
    local order = { 16, 17 }
    local seen = { [16] = true, [17] = true }
    for slot in pairs(settings.restore) do
        if not seen[slot] then order[#order + 1] = slot end
    end
    for _, slot in ipairs(order) do
        local target = settings.restore[slot]
        if target == false then
            local ok, changed = unequipSlot(slot)
            if ok and changed then restored = restored + 1 end
        elseif target then
            local ok, changed = equipIntoSlot(target, slot)
            if ok and changed then restored = restored + 1 end
        end
    end
    settings.restore = {}
    return restored
end

function Fishing.Activate(silent)
    if not settings or not ns.IsEnabled("fishing") then return false end
    if inCombat() then
        pendingActive = true
        if not silent then print("BlipKit Fishing: will activate after combat.") end
        return false
    end
    pendingActive = nil
    local swapped = equipFishingGear()
    settings.active = true
    applyCVars()
    channeling, looting, waitingPostReel = false, false, false
    setWatcher(true)
    updateBinding()
    if not silent then
        local key = normalizeKey(settings.actionKey) or "MOUSEWHEELDOWN"
        local detail = swapped > 0 and (" Swapped %d item(s)."):format(swapped) or ""
        print(("BlipKit Fishing ON — %s to cast/reel.%s"):format(key, detail))
    end
    return true
end

function Fishing.Deactivate(silent)
    if not settings then return false end
    if inCombat() then
        pendingActive = false
        if not silent then print("BlipKit Fishing: will deactivate after combat.") end
        return false
    end
    pendingActive = nil
    settings.active = false
    channeling, looting, waitingPostReel = false, false, false
    reelToken = reelToken + 1
    setWatcher(false)
    clearBinding()
    restoreCVars()
    local restored = restoreNormalGear()
    updateHUD()
    if not silent then
        local detail = restored > 0 and (" Restored %d item(s)."):format(restored) or ""
        print("BlipKit Fishing OFF." .. detail)
    end
    return true
end

function Fishing.Toggle()
    if not settings then return end
    if not ns.IsEnabled("fishing") then
        print("Fishing is disabled. Use /bk enable fishing.")
        return
    end
    if settings.active then
        Fishing.Deactivate()
    else
        Fishing.Activate()
    end
end

_G.BlipKit_ToggleFishing = Fishing.Toggle

local function parseSlot(token)
    local num = tonumber(token)
    if num and num >= 1 and num <= 19 then return num end
    return SLOT_NAMES[token:lower()]
end

local function saveGear(args)
    settings.gear = settings.gear or {}
    local saved = 0
    local tokens = {}
    for token in (args or ""):gmatch("%S+") do tokens[#tokens + 1] = token end
    if #tokens > 0 then
        for _, token in ipairs(tokens) do
            local slot = parseSlot(token)
            local link = slot and GetInventoryItemLink("player", slot)
            if slot and link then
                settings.gear[slot] = link
                saved = saved + 1
            end
        end
    else
        for slot = 1, 19 do
            local link = GetInventoryItemLink("player", slot)
            if link then
                local id = Items.ID(link)
                local diffFromRestore = settings.active and settings.restore and settings.restore[slot]
                    and not sameItem(link, settings.restore[slot])
                if diffFromRestore or isFishingPole(link) or (id and FISHING_GEAR[id]) then
                    settings.gear[slot] = link
                    saved = saved + 1
                end
            end
        end
    end
    if saved > 0 then
        print(("BlipKit Fishing: saved %d gear slot(s)."):format(saved))
    else
        print("BlipKit Fishing: no fishing gear detected. Equip it or pass slots (e.g. /bk fishing save head hands feet).")
    end
end

local function printStatus()
    if not settings then return end
    local key = normalizeKey(settings.actionKey) or "MOUSEWHEELDOWN"
    local toggleKey = _G.GetBindingKey and _G.GetBindingKey("BLIPKIT_FISHING_TOGGLE") or "unbound"
    local state = settings.active and "ON" or "OFF"
    print(("Fishing: %s · action key: %s · toggle key: %s"):format(state, key, toggleKey))
end

local function handleCommand(args)
    local sub, rest = (args or ""):match("^%s*(%S*)%s*(.-)%s*$")
    sub = sub:lower()
    if sub == "" or sub == "toggle" then
        Fishing.Toggle()
    elseif sub == "on" then
        Fishing.Activate()
    elseif sub == "off" then
        Fishing.Deactivate()
    elseif sub == "key" then
        local normalized = normalizeKey(rest)
        if not normalized then
            print("Usage: /bk fishing key <KEY> (e.g. MOUSEWHEELDOWN, MOUSEWHEELUP, F)")
            return
        end
        if isToggleKey(normalized) then
            print("BlipKit Fishing: action key cannot match toggle key (" .. normalized .. ").")
            return
        end
        settings.actionKey = normalized
        if settings.active then updateBinding() end
        print("BlipKit Fishing action key set to " .. normalized .. ".")
    elseif sub == "togglekey" then
        local normalized = normalizeKey(rest)
        if not normalized then
            print("Usage: /bk fishing togglekey <KEY> (or bind Toggle Fishing Mode in Key Bindings -> AddOns -> BlipKit)")
            return
        end
        local currentAction = normalizeKey(settings.actionKey) or "MOUSEWHEELDOWN"
        if normalized == currentAction then
            print("BlipKit Fishing: toggle key cannot match action key (" .. normalized .. ").")
            return
        end
        if inCombat() then
            print("BlipKit Fishing: cannot change toggle keybind in combat.")
            return
        end
        if _G.SetBinding then
            local action = "BLIPKIT_FISHING_TOGGLE"
            local previous = _G.GetBindingKey and { _G.GetBindingKey(action) } or {}
            if not _G.SetBinding(normalized, action) then
                print("BlipKit Fishing: could not bind toggle key " .. normalized .. ".")
                return
            end
            for _, key in ipairs(previous) do
                if key ~= normalized then _G.SetBinding(key) end
            end
            if _G.SaveBindings and _G.GetCurrentBindingSet then
                _G.SaveBindings(_G.GetCurrentBindingSet())
            end
            print("BlipKit Fishing toggle key set to " .. normalized .. ".")
        end
    elseif sub == "save" then
        saveGear(rest)
    elseif sub == "clear" then
        settings.gear = {}
        print("BlipKit Fishing: cleared custom gear set (using auto-detect).")
    elseif sub == "hud" then
        settings.hud = not settings.hud
        updateBinding()
        print("BlipKit Fishing HUD " .. (settings.hud and "shown." or "hidden."))
    elseif sub == "status" then
        printStatus()
    else
        print("Usage: /bk fishing [on|off|key <KEY>|togglekey <KEY>|save [slots]|clear|hud|status]")
    end
end

local function init(moduleSettings)
    settings = moduleSettings
    if settings.actionKey == nil then settings.actionKey = "MOUSEWHEELDOWN" end
    if settings.active == nil then settings.active = false end
    if settings.autoLoot == nil then settings.autoLoot = true end
    if settings.hud == nil then settings.hud = true end
    settings.gear = settings.gear or {}
    settings.restore = settings.restore or {}
    settings.savedCVars = settings.savedCVars or {}
end

local function setEnabled(enabled)
    if not enabled and settings and settings.active then
        Fishing.Deactivate(true)
    end
end

local function onChannelStop()
    channeling = false
    if not settings or not settings.active then return end
    local key = normalizeKey(settings.actionKey) or "MOUSEWHEELDOWN"
    reelToken = reelToken + 1
    local token = reelToken
    if isWheelKey(key) then
        -- Brief debounce prevents a second scroll-wheel tick from recasting over loot.
        waitingPostReel = true
        updateBinding()
        C_Timer.After(0.25, function()
            if reelToken == token then
                waitingPostReel = false
                updateBinding()
            end
        end)
    elseif _G.IsKeyDown and _G.IsKeyDown(baseKey(key)) then
        waitingPostReel = true
        updateBinding()
        C_Timer.After(0.15, function()
            if reelToken == token then
                waitingPostReel = false
                updateBinding()
            end
        end)
    else
        waitingPostReel = false
        updateBinding()
    end
end

ns.OnEvent("PLAYER_LOGIN", function()
    if settings and settings.active and ns.IsEnabled("fishing") then
        applyCVars()
        setWatcher(true)
        updateBinding()
    end
end)

ns.OnEvent("PLAYER_LOGOUT", function()
    if settings and settings.active then
        restoreCVars()
    end
end)

ns.OnEvent("UNIT_SPELLCAST_SENT", function(_, unit, _, _, spellID)
    if not settings or not settings.active or not ns.CanAccess(unit) or unit ~= "player" then return end
    if not isFishingSpell(spellID) then return end
    channeling = true
    waitingPostReel = false
    reelToken = reelToken + 1
    updateBinding()
end)

ns.OnEvent("UNIT_SPELLCAST_CHANNEL_START", function(_, unit, _, spellID)
    if not settings or not settings.active or not ns.CanAccess(unit) or unit ~= "player" then return end
    if not isFishingSpell(spellID) then return end
    channeling = true
    waitingPostReel = false
    reelToken = reelToken + 1
    if not inCombat() then
        setCVar("SoftTargetInteractArc", "2")
        if settings.autoLoot and not appliedAutoLootFix and _G.C_AutoLoot and _G.C_AutoLoot.SetUseAutoLootToggle then
            pcall(_G.C_AutoLoot.SetUseAutoLootToggle, true)
            appliedAutoLootFix = true
        end
    end
    updateBinding()
end)

ns.OnEvent("UNIT_SPELLCAST_CHANNEL_STOP", function(_, unit, _, spellID)
    if not settings or not settings.active or not ns.CanAccess(unit) or unit ~= "player" then return end
    if not isFishingSpell(spellID) then return end
    onChannelStop()
end)

local function onCastFailed(_, unit, _, spellID)
    if not settings or not settings.active or not ns.CanAccess(unit) or unit ~= "player" then return end
    if not isFishingSpell(spellID) then return end
    channeling = false
    waitingPostReel = false
    reelToken = reelToken + 1
    updateBinding()
end
ns.OnEvent("UNIT_SPELLCAST_FAILED", onCastFailed)
ns.OnEvent("UNIT_SPELLCAST_FAILED_QUIET", onCastFailed)

ns.OnEvent("LOOT_OPENED", function()
    if settings and settings.active and (channeling or waitingPostReel) then
        looting = true
        updateBinding()
    end
end)

ns.OnEvent("LOOT_CLOSED", function()
    if looting then
        looting = false
        waitingPostReel = false
        reelToken = reelToken + 1
        updateBinding()
    end
end)

ns.OnEvent("PLAYER_REGEN_DISABLED", function()
    if settings and settings.active then
        if not inCombat() then clearBinding() end
        updateHUD("Fishing: Combat")
    end
end)

ns.OnEvent("PLAYER_REGEN_ENABLED", function()
    if pendingActive == true then
        Fishing.Activate()
    elseif pendingActive == false then
        Fishing.Deactivate()
    elseif settings and settings.active then
        updateAutoLoot()
        updateBinding()
    end
end)

local function onStateChanged()
    if settings and settings.active then updateBinding() end
end
ns.OnEvent("PLAYER_MOUNT_DISPLAY_CHANGED", onStateChanged)
ns.OnEvent("UPDATE_SHAPESHIFT_FORM", onStateChanged)
ns.OnEvent("PLAYER_ENTERING_WORLD", onStateChanged)
ns.OnEvent("PLAYER_DEAD", onStateChanged)
ns.OnEvent("PLAYER_ALIVE", onStateChanged)
ns.OnEvent("PLAYER_UNGHOST", onStateChanged)
ns.OnEvent("UPDATE_BINDINGS", onStateChanged)

Fishing.IsFishingSpell = isFishingSpell
Fishing.IsFishingPole = isFishingPole
Fishing.NormalizeKey = normalizeKey
Fishing.IsActive = function() return settings and settings.active or false end

ns.RegisterModule("fishing", {
    name = "Fishing",
    init = init,
    setEnabled = setEnabled,
    status = printStatus,
    help = "fishing [on|off|key <KEY>|togglekey <KEY>|save|clear|hud|status]",
    commands = {
        fishing = handleCommand,
        fish = handleCommand,
    },
})
