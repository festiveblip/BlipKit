local _, ns = ...
local Rules, Scoring, Items = ns.Rules, ns.Scoring, ns.Items
local itemString, itemID, itemKey = Items.String, Items.ID, Items.Key
local slotKey, readable, requestItem, isCosmetic, bagRecord = Items.SlotKey, Items.Readable, Items.Request,
    Items.IsCosmetic, Items.BagRecord
local Gear = {}
ns.GearUpgrades = Gear

local db, bankOpen
local marks, marksByLink, itemMeta, itemUsable = {}, {}, {}, {}
local ownedBySlot, prospects, scoringMode = {}, {}
local scoringAPI, scoringLines, weaponVerdict, ownedVerdict, flbComparisons

function Gear.Active()
    return ns.MarkersEnabled() and ns.IsEnabled("gear")
end

local groups = {
    INVTYPE_HEAD = "head", INVTYPE_NECK = "neck", INVTYPE_SHOULDER = "shoulder",
    INVTYPE_CLOAK = "back", INVTYPE_CHEST = "chest", INVTYPE_ROBE = "chest",
    INVTYPE_WRIST = "wrist", INVTYPE_HAND = "gloves", INVTYPE_WAIST = "waist",
    INVTYPE_LEGS = "legs", INVTYPE_FEET = "feet", INVTYPE_FINGER = "finger",
    INVTYPE_TRINKET = "trinket", INVTYPE_RELIC = "relic", INVTYPE_WEAPON = "hands",
    INVTYPE_WEAPONMAINHAND = "hands", INVTYPE_WEAPONOFFHAND = "hands",
    INVTYPE_HOLDABLE = "hands", INVTYPE_2HWEAPON = "hands",
}

local equippedGroups = {
    "head", "neck", "shoulder", false, "chest", "waist", "legs", "feet", "wrist",
    "gloves", "finger", "finger", "trinket", "trinket", "back", "hands", "hands", "relic",
}

local bagNames = { "Backpack", "Bag_1", "Bag_2", "Bag_3", "Bag_4", "ReagentBag", "Keyring" }

local function hasSuffix(key)
    local suffix = key:match("^item:%d+:[^:]*:[^:]*:[^:]*:[^:]*:[^:]*:([%-]?%d+)")
    return (tonumber(suffix) or 0) ~= 0
end

local function escapePattern(value)
    return value:gsub("([%^%$%(%)%%%.%[%]%*%+%-%?])", "%%%1")
end

local function hyperlinkTooltip(link)
    local api = _G.C_TooltipInfo
    local data = api and api.GetHyperlink and api.GetHyperlink(link)
    if not data then return end
    local util = _G.TooltipUtil
    if util and util.SurfaceArgs then util.SurfaceArgs(data) end
    return data.lines
end

local classFormat = (_G.ITEM_CLASSES_ALLOWED or "Classes: %s"):gsub("%%1%$s", "\001"):gsub("%%s", "\001")
local classPattern = "^" .. escapePattern(classFormat):gsub("\001", "(.+)") .. "$"
local classDelimiter = _G.LIST_DELIMITER or ","
local classEntryPattern = "(.-)" .. escapePattern(classDelimiter)

local function tooltipAllowsClass(link)
    for _, line in ipairs(hyperlinkTooltip(link) or {}) do
        local text = line.leftText
        if readable(text) and type(text) == "string" then
            local classes = text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):match(classPattern)
            if classes then
                local playerClass = UnitClass("player")
                for class in (classes .. classDelimiter):gmatch(classEntryPattern) do
                    if class:match("^%s*(.-)%s*$") == playerClass then return true end
                end
                return false
            end
        end
    end
    return true
end

local function canUseItem(id, link)
    if itemUsable[id] ~= nil then return itemUsable[id] end
    if C_Item.IsItemDataCachedByID and not C_Item.IsItemDataCachedByID(id) then
        requestItem(id)
        return nil
    end
    local playerInfo = _G.C_PlayerInfo
    local usable = not (playerInfo and playerInfo.CanUseItem and playerInfo.CanUseItem(id) == false)
        and tooltipAllowsClass(link or "item:" .. id)
    itemUsable[id] = usable
    return usable
end

local spellPatterns = {}
for _, kind in ipairs({ "SPELL_DAMAGE", "SPELL_POWER" }) do
    local stat = "ITEM_MOD_" .. (kind == "SPELL_DAMAGE" and "SPELL_DAMAGE_DONE" or kind)
    local label = _G[stat .. "_SHORT"]
    if label then spellPatterns[#spellPatterns + 1] = "^%+(%d+)%s+" .. escapePattern(label) .. "$" end
    for _, format in pairs({ _G[stat], _G["TOOLTIP_ITEM_STAT_" .. kind .. "_INCREASE"] }) do
        local template = format:gsub("%%1%$d", "\001"):gsub("%%[ds]", "\001")
        spellPatterns[#spellPatterns + 1] = "^" .. escapePattern(template):gsub("\001", "(%%d+)") .. "$"
    end
end

local function tooltipSpellDamage(link)
    local lines = hyperlinkTooltip(link)
    if not lines or #lines == 0 then return end
    local total = 0
    for _, line in ipairs(lines) do
        if readable(line.leftText) and type(line.leftText) == "string" then
            local text = line.leftText:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
            for _, pattern in ipairs(spellPatterns) do
                local amount = tonumber(text:match(pattern))
                if amount then
                    total = total + amount
                    break
                end
            end
        end
    end
    return total
end

local function describe(link)
    local id = itemID(link)
    if not id or isCosmetic(id) then return end
    local cached = itemMeta[link]
    if cached ~= nil then return cached or nil end
    itemMeta[link] = false
    local _, _, _, loc, _, class, subclass = C_Item.GetItemInfoInstant(id)
    if not loc then
        requestItem(id)
        return
    end
    local group = groups[loc]
    if not group then return end
    local name, _, _, _, level = C_Item.GetItemInfo(link)
    if not name then
        requestItem(id)
        return
    end
    local extra = ns.gearItems[id]
    local limit, max = C_Item.GetItemUniqueness(id)
    local hand
    if group == "hands" then
        if loc == "INVTYPE_2HWEAPON" then hand = "two"
        elseif loc == "INVTYPE_HOLDABLE" or loc == "INVTYPE_WEAPONOFFHAND" then hand = "off"
        else hand = "main" end
    end
    local key = itemString(link)
    local baseLink = "item:" .. id
    local suffix = hasSuffix(key)
    local baseName = not suffix and key ~= baseLink and C_Item.GetItemInfo(id)
    local variant = suffix or baseName and baseName ~= (link:match("|h%[(.-)%]|h") or name)
    local live, base, tooltipSpellDelta, missingSuffix
    if variant or not ns.gear[id] then
        local statLink = key:gsub("^(item:%d+):%-?%d+", "%1:0", 1)
        live = C_Item.GetItemStats(statLink)
        if variant then
            if ns.gear[id] then base = C_Item.GetItemStats(baseLink) end
            if Scoring.liveSpellDamage(live) == Scoring.liveSpellDamage(base) then
                local variantSpell = tooltipSpellDamage(statLink)
                local baseSpell = not ns.gear[id] and 0 or tooltipSpellDamage(baseLink)
                if variantSpell and baseSpell and variantSpell ~= baseSpell then
                    tooltipSpellDelta = variantSpell - baseSpell
                end
            end
            if ns.gear[id] and (not live or not base) then
                missingSuffix = suffix and not tooltipSpellDelta
                live, base = nil, nil
            end
        end
    end
    cached = {
        id = id, slot = group, hand = hand, level = level, class = class, subclass = subclass,
        unique = extra and extra[4] == 1,
        limit = limit and limit ~= 0 and limit or extra and extra[5] ~= 0 and extra[5] or nil,
        limitMax = max, live = live, base = base, tooltipSpellDelta = tooltipSpellDelta, missingSuffix = missingSuffix,
    }
    itemMeta[link] = cached
    return cached
end

local function include(items, link, key, equipped, knownSlot, knownID)
    if isCosmetic(itemID(link) or knownID) then return end
    local meta = describe(link)
    if not meta then
        local id = itemID(link) or knownID
        if id then
            local group = knownSlot or groups[select(4, C_Item.GetItemInfoInstant(id))]
            if group then
                items[#items + 1] = { id = id, key = key, slot = group, link = link, unresolved = true }
            end
        end
        return
    end
    if not equipped then
        local usable = canUseItem(meta.id, link)
        if usable == nil then
            items[#items + 1] = { id = meta.id, key = key, slot = meta.slot, link = link, unresolved = true }
        end
        if not usable then return end
        local extra, side = ns.gearItems[meta.id], UnitFactionGroup("player")
        if extra and (extra[2] == "a" and side ~= "Alliance" or extra[2] == "h" and side ~= "Horde") then return end
        local playerLevel = UnitLevel("player")
        if meta.level > playerLevel then return end
        local prof = ns.prof.DRUID
        local level
        if meta.class == 2 then level = prof.weapon[meta.subclass] or math.huge end
        if meta.class == 4 and meta.subclass >= 1 and meta.subclass <= 6 then
            level = prof.armor[meta.subclass] or math.huge
        end
        if level and level > playerLevel then return end
    end
    items[#items + 1] = setmetatable({ link = link, key = key, equipped = equipped }, { __index = meta })
end

local function score(item, spec)
    if item.unresolved then return end
    return Scoring.score(item, spec, scoringMode)
end

local weaponHands = {
    INVTYPE_2HWEAPON = "two", INVTYPE_WEAPON = "main",
    INVTYPE_WEAPONMAINHAND = "main", INVTYPE_HOLDABLE = "off",
}

local function flbItem(link, slot, knownID)
    local id = itemID(link) or knownID
    if not id then return end
    local loc = select(4, C_Item.GetItemInfoInstant(id))
    if not slot and not loc then
        requestItem(id)
        return nil, true
    end
    slot = slot or groups[loc]
    local hand = weaponHands[loc]
    if not slot or (slot == "hands" and not hand and loc) then return end
    local usable = canUseItem(id, link)
    if usable == false then return end
    if usable == nil then return { id = id, slot = slot, hand = hand }, true end
    local extra = ns.gearItems[id]
    local limit, max
    if C_Item.GetItemUniqueness then limit, max = C_Item.GetItemUniqueness(id) end
    if not link then requestItem(id) end
    return {
        id = id, link = link, slot = slot, hand = hand,
        unique = extra and extra[4] == 1 or C_Item.GetItemUniquenessByID and C_Item.GetItemUniquenessByID(id),
        limit = limit and limit ~= 0 and limit or extra and extra[5] ~= 0 and extra[5] or nil,
        limitMax = max,
    }
end

local function flbVerdict(link, spec)
    if ownedVerdict and not isCosmetic(itemID(link)) then
        local item, loading = flbItem(link)
        if loading or not item then return false, nil, loading end
        if item.hand then return weaponVerdict(spec, link, item.hand, false) end
        return ownedVerdict(spec, item)
    end
    return false
end

local function flbSpecs(link)
    if not itemID(link) then return end
    local specs = {}
    for _, spec in ipairs(Scoring.specs) do
        if flbVerdict(link, spec) then specs[#specs + 1] = spec end
    end
    if #specs > 0 then return specs end
end

local function prospectiveSpecs(link)
    local key = itemString(link)
    if not key or not scoringMode then return end
    if prospects[key] ~= nil then return prospects[key] or nil end
    if scoringAPI then
        prospects[key] = flbSpecs(link) or false
        return prospects[key] or nil
    end
    local candidates = {}
    include(candidates, link, "candidate", false)
    local candidate = candidates[1]
    if candidate and not candidate.unresolved then
        local pool = ownedBySlot[candidate.slot] or {}
        pool[#pool + 1] = candidate
        prospects[key] = Rules.select(pool, Scoring.specs, score).candidate or false
        pool[#pool] = nil
    else
        prospects[key] = false
    end
    return prospects[key] or nil
end

local function scanBank()
    local purchased, viewed = {}, {}
    for _, kind in ipairs({ "Character", "Account" }) do
        local bankType = Enum.BankType[kind]
        if bankType and C_Bank.CanViewBank(bankType) then
            local tabs = C_Bank.FetchPurchasedBankTabIDs(bankType)
            if tabs and #tabs > 0 then
                viewed[kind] = true
                for _, bag in ipairs(tabs) do purchased[bag] = true end
            end
        end
    end
    for kind in pairs(viewed) do
        for i = 1, 9 do
            local id = Enum.BagIndex[kind .. "BankTab_" .. i]
            if id and not purchased[id] then db.bank[id] = nil end
        end
    end
    for bag in pairs(purchased) do
        local slots = C_Container.GetContainerNumSlots(bag)
        if slots and slots > 0 then
            local tab, complete = {}, true
            for slot = 1, slots do
                local link, _, unresolved = bagRecord(bag, slot)
                tab[slot] = link
                if unresolved then complete = false end
            end
            if complete then db.bank[bag] = tab end
        end
    end
end

function Gear.Specs(state)
    if not Gear.Active() then return end
    if state.prospective then return prospectiveSpecs(state.link) end
    local selected = marks[state.key]
    return selected and itemKey(selected.link) == itemKey(state.link) and selected.specs
end

local function markOwned(key, link, specs)
    if not specs then return end
    marks[key] = { link = link, specs = specs }
    local variant = itemKey(link)
    local byLink = marksByLink[variant] or {}
    for _, spec in ipairs(specs) do byLink[spec] = true end
    marksByLink[variant] = byLink
end

local function refresh()
    itemMeta, itemUsable, marks, marksByLink = {}, {}, {}, {}
    ownedBySlot, prospects, scoringMode = {}, {}, nil
    scoringLines = Scoring.tooltipLines(scoringAPI)
    if bankOpen then scanBank() end
    weaponVerdict, ownedVerdict, flbComparisons = nil, nil, nil
    local druid = select(2, UnitClass("player")) == "DRUID"
    local flbScores = druid and scoringAPI and type(scoringAPI.ScoreItem) == "function"
    local weapons, flbGear, flbItems = {}, {}, {}
    local function collectFLB(link, group, id, key, equipped)
        if isCosmetic(itemID(link) or id) then return end
        local item = flbItem(link, group, id)
        if item then
            item.key, item.equipped = key, equipped
            flbItems[#flbItems + 1] = item
            if item.slot == "hands" then
                if item.hand then weapons[#weapons + 1] = item end
                return
            end
            local pool = flbGear[item.slot] or {}
            flbGear[item.slot] = pool
            pool[#pool + 1] = item
        end
    end
    local active = Gear.Active()
    local needsComparison = ns.IsEnabled("dungeons")
    if druid and (active or needsComparison and flbScores) then
        local items = {}
        local function owned(bag, slot, link, id)
            local key = slotKey(bag, slot)
            if scoringAPI then
                if flbScores then collectFLB(link, nil, id, key, false) end
            else include(items, link, key, false) end
        end
        for slot, group in ipairs(equippedGroups) do
            if group then
                local link = GetInventoryItemLink("player", slot)
                local id
                if not itemID(link) then id = _G.GetInventoryItemID("player", slot) end
                if not readable(id) then id = nil end
                if not isCosmetic(itemID(link) or id) then
                    local key = "worn:" .. slot
                    if flbScores then
                        collectFLB(link, group, id, key, true)
                    elseif not scoringAPI then
                        if id then requestItem(id) end
                        include(items, link, key, true, group, id)
                    end
                end
            end
        end
        for _, name in ipairs(bagNames) do
            local bag = Enum.BagIndex[name]
            if bag ~= nil then
                for slot = 1, C_Container.GetContainerNumSlots(bag) do
                    local link, _, id = bagRecord(bag, slot)
                    owned(bag, slot, link, id)
                end
            end
        end
        local bankBags = {}
        for bag in pairs(db.bank) do bankBags[#bankBags + 1] = bag end
        table.sort(bankBags)
        for _, bag in ipairs(bankBags) do
            local tab, bankSlots = db.bank[bag], {}
            for slot in pairs(tab) do bankSlots[#bankSlots + 1] = slot end
            table.sort(bankSlots)
            for _, slot in ipairs(bankSlots) do owned(bag, slot, tab[slot]) end
        end
        if flbScores then
            weaponVerdict = Scoring.weaponSetup(scoringAPI, scoringLines, weapons, itemID, requestItem)
            ownedVerdict = Scoring.ownedUpgrades(scoringAPI, scoringLines, flbGear, requestItem)
        end
        if flbScores and active then
            local winners
            winners, flbComparisons = Scoring.flbOwned(scoringAPI, scoringLines, flbItems, requestItem)
            for _, item in ipairs(flbItems) do
                markOwned(item.key, item.link, winners[item.key])
            end
        end
        table.sort(items, function(a, b) return a.key < b.key end)
        if active then
            scoringMode = Scoring.mode(UnitLevel("player"), ForeverBiSCharDB and ForeverBiSCharDB.gearWeights)
        end
        local winners = Rules.select(items, Scoring.specs, score, true)
        for _, item in ipairs(items) do
            local pool = ownedBySlot[item.slot] or {}
            ownedBySlot[item.slot] = pool
            pool[#pool + 1] = item
            markOwned(item.key, item.link, winners[item.key])
        end
    end
end

local function connectScoring()
    local api = _G.ForeverLevelingBiS_API
    if api and api ~= scoringAPI and (api.version or 1) >= 4 and type(api.GetGain) == "function"
        and type(api.UPGRADE_GAIN) == "number" then
        scoringAPI = api
        api.OnChanged(ns.Schedule)
    end
end

function Gear.Comparison()
    return scoringAPI, scoringLines, flbVerdict
end

function Gear.AddTooltip(tooltip, state, key, specs)
    if not Gear.Active() then return end
    if not state and marksByLink[key] then
        specs = {}
        for _, spec in ipairs(Scoring.specs) do
            if marksByLink[key][spec] then specs[#specs + 1] = spec end
        end
    end
    if specs then
        local label = state and state.prospective and "Would be best owned: " or "Best owned: "
        if scoringAPI and state and state.prospective then label = "FLB upgrade: " end
        tooltip:AddLine(label .. table.concat(specs, ", "), 0.5, 1, 0.55, true)
    end
end

local function provider(spec, mode)
    local line = scoringLines and scoringLines[spec]
    if not scoringAPI then return "fallback (" .. mode .. ")" end
    return line and ("FLB line %d (%s)"):format(line.index, line.compare or "unknown") or "FLB line not configured"
end

local function debugItem(link)
    local variant = itemKey(link)
    if scoringMode and scoringAPI and not isCosmetic(itemID(link)) then
        local carried, equipped = false, nil
        for _, name in ipairs(bagNames) do
            local bag = Enum.BagIndex[name]
            if bag ~= nil then
                for slot = 1, C_Container.GetContainerNumSlots(bag) do
                    if itemKey(bagRecord(bag, slot)) == variant then carried = true end
                end
            end
        end
        for _, tab in pairs(db.bank) do
            for _, owned in pairs(tab) do
                if itemKey(owned) == variant then carried = true end
            end
        end
        if not carried then
            for slot in ipairs(equippedGroups) do
                if itemKey(GetInventoryItemLink("player", slot)) == variant then
                    equipped = "worn:" .. slot
                    break
                end
            end
        end
        local item = (equipped or carried) and flbComparisons and flbItem(link)
        for _, spec in ipairs(Scoring.specs) do
            local line = scoringLines[spec]
            local badge, gain
            if equipped or carried then
                badge = marksByLink[variant] and marksByLink[variant][spec]
                if line then gain = scoringAPI.GetGain(link, line.index, { carried = carried }) end
            else
                badge, gain = flbVerdict(link, spec)
            end
            local value = line and scoringAPI.ScoreItem and scoringAPI.ScoreItem(link, false, line.index)
            local source = not carried and not equipped and line and ("FLB line %d (best owned)"):format(line.index)
                or provider(spec, scoringMode)
            print(("%s [%s]: score %s, gain %s | %s"):format(spec, source,
                value and ("%.2f"):format(value) or "unavailable", gain and ("%+.2f"):format(gain) or "unavailable",
                badge and "badge" or "no badge"))
            local comparison = not badge and item and line and flbComparisons[spec][item.slot]
            if comparison then
                local winners = {}
                for _, winner in ipairs(comparison) do
                    winners[#winners + 1] = ("%s %.2f [%s]"):format(winner.link, comparison.scores[winner], winner.key)
                end
                if #winners > 0 then
                    print("  Best owned: " .. table.concat(winners, " + "))
                elseif comparison.pending then
                    local pending = comparison.pending
                    print(("  Waiting for %s [%s]"):format(pending.link or "item:" .. pending.id, pending.key))
                end
            end
        end
        return
    end
    local item = describe(link)
    if not scoringMode or not item then return end
    local pool = ownedBySlot[item.slot] or {}
    local key, owned = itemKey(link)
    for _, candidate in ipairs(pool) do
        if itemKey(candidate.link) == key then
            owned = candidate
            if not candidate.equipped then break end
        end
    end
    local query = owned or setmetatable({ link = link }, { __index = item })
    for _, spec in ipairs(Scoring.specs) do
        local value = score(query, spec)
        local a, b, missing, scores = Rules.best(pool, spec, score, owned)
        local function entry(candidate)
            return ("%s %.2f [%s]"):format(candidate.link, scores[candidate], candidate.key)
        end
        local versus = a and entry(a) or "empty slot"
        if b then versus = versus .. " + " .. entry(b) end
        if missing then versus = (missing.link or "item:" .. missing.id) .. " [score unavailable]" end
        local mark = owned and marks[owned.key] or nil
        local verdict = ""
        for _, marked in ipairs(mark and mark.specs or {}) do
            if marked == spec then verdict = " | best owned" end
        end
        print(("%s [%s]: %s vs %s%s"):format(spec, provider(spec, scoringMode),
            value and ("%.2f"):format(value) or "score unavailable", versus, verdict))
    end
end

local function status()
    local mode = scoringMode or Scoring.mode(UnitLevel("player"), ForeverBiSCharDB and ForeverBiSCharDB.gearWeights)
    local api = _G.ForeverLevelingBiS_API
    print(not api and "FLB: not loaded" or not scoringAPI and "FLB: unsupported API"
        or not next(scoringLines or {}) and "FLB: no configured Druid lines" or "FLB: configured")
    for _, spec in ipairs(Scoring.specs) do print(spec .. ": " .. provider(spec, mode)) end
end

ns.RegisterModule("gear", {
    name = "Gear Upgrades",
    init = function(settings)
        db = settings
        db.bank = db.bank or {}
    end,
    status = status,
    debug = debugItem,
    refreshDetail = function() return not bankOpen and " with the last scanned bank" end,
})

local function onAddonLoaded(_, name)
    if name == "ForeverLevelingBiS" then connectScoring() end
end
ns.OnEvent("ADDON_LOADED", onAddonLoaded)
ns.OnEvent("PLAYER_LOGIN", connectScoring)
ns.OnEvent("BANKFRAME_OPENED", function() bankOpen = true; ns.Schedule() end)
ns.OnEvent("BANKFRAME_CLOSED", function() bankOpen = false; ns.Schedule() end)
for _, event in ipairs({
    "BAG_UPDATE_DELAYED", "PLAYER_EQUIPMENT_CHANGED", "PLAYER_LEVEL_UP", "PLAYER_TALENT_UPDATE",
    "PLAYERBANKSLOTS_CHANGED", "PLAYER_ACCOUNT_BANK_TAB_SLOTS_CHANGED", "BAG_CONTAINER_UPDATE", "BANK_TABS_CHANGED",
    "SKILL_LINES_CHANGED", "EQUIPMENT_SETS_CHANGED", "ACTIVE_TALENT_GROUP_CHANGED",
}) do
    ns.OnEvent(event, ns.Schedule)
end
ns.OnRefresh(refresh)
