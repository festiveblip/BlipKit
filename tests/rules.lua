local ns = {}
for _, file in ipairs({ "Data/Gear.lua", "Data/GearSources.lua", "Data/HelperGear.lua", "Rules.lua", "Scoring.lua" }) do
    assert(loadfile("BlipKit/" .. file))("BlipKit", ns)
end

local function gear(key, slot, value, extra)
    local item = extra or {}
    item.id, item.key, item.slot, item.value = item.id or key, key, slot, value
    return item
end

local function selectGear(items, includeEquipped)
    return ns.Rules.select(items, { "Balance" }, function(item) return item.value end, includeEquipped)
end

local marks = selectGear({
    gear("equipped", "head", 20, { equipped = true }), gear("tie", "head", 20),
    gear("bank", "finger", 32, { id = 1, unique = true }), gear("duplicate", "finger", 32, { id = 1 }),
    gear("distinct", "finger", 16),
    gear("limited", "trinket", 30, { limit = 3 }), gear("sameLimit", "trinket", 24, { limit = 3 }),
    gear("other", "trinket", 16),
    gear("two", "hands", 40, { hand = "two" }),
    gear("main", "hands", 26, { hand = "main" }),
    gear("off", "hands", 17, { hand = "off" }),
})
assert(not marks.equipped and not marks.tie)
local equippedMarks = selectGear({
    gear("equipped", "head", 20, { equipped = true }), gear("tie", "head", 20),
    gear("wornRing", "finger", 16, { equipped = true }), gear("bagRing", "finger", 22),
}, true)
assert(equippedMarks.equipped and not equippedMarks.tie and equippedMarks.wornRing and equippedMarks.bagRing)
assert(marks.bank and marks.distinct and not marks.duplicate)
assert(marks.limited and marks.other and not marks.sameLimit)
assert(marks.main and marks.off and not marks.two)
marks = selectGear({
    gear("two", "hands", 40, { hand = "two" }),
    gear("main", "hands", 26, { hand = "main" }),
    gear("off", "hands", 13, { hand = "off" }),
})
assert(marks.two and not marks.off and not marks.main)
marks = selectGear({ gear("zero", "head", 0) })
assert(not marks.zero)
assert(ns.Rules.vendorValue(110, 100) and ns.Rules.vendorValue(65, 100))
assert(not ns.Rules.vendorValue(111, 100) and not ns.Rules.vendorValue(nil, 100))
assert(not ns.Rules.vendorValue(0, 100) and not ns.Rules.vendorValue(1, 0))
assert(ns.Rules.disenchantValue(110, 105, 100))
assert(not ns.Rules.disenchantValue(105, 120, 100) and not ns.Rules.disenchantValue(105, 100, 120))
assert(not ns.Rules.disenchantValue(105, 105, 100) and not ns.Rules.disenchantValue(105, 100, 105))
assert(not ns.Rules.disenchantValue(105, nil, 100) and not ns.Rules.disenchantValue(105, 100, nil))
assert(ns.Rules.disenchantValue(105, nil, 100, true) and ns.Rules.disenchantValue(105, 120, 100, true))
assert(not ns.Rules.disenchantValue(105, nil, 105, true) and not ns.Rules.disenchantValue(105, nil, nil, true))

local scoring = ns.Scoring
assert(scoring.mode(59) == "lvl" and scoring.mode(60) == "pve" and scoring.mode(60, "pvp") == "pvp")
local notListed = { id = 25 }
assert(type(scoring.score(notListed, "Feral Bear", "lvl")) == "number")
local live = { id = -1, live = { ITEM_MOD_AGILITY_SHORT = 4, ITEM_MOD_STRENGTH_SHORT = 5 } }
assert(scoring.score(live, "Feral Cat", "pve") == 21)
assert(scoring.score(live, "Feral Bear", "pve") < 7)
assert(scoring.score(live, "Balance", "pve") == 0)
local suffix = { id = 25, live = { ITEM_MOD_AGILITY_SHORT = 4 }, base = {} }
assert(scoring.score(suffix, "Feral Cat", "pve") - scoring.score(notListed, "Feral Cat", "pve") == 10)
print("Rules and scoring: all assertions passed")

assert(loadfile("BlipKit/DungeonLoot.lua"))("BlipKit", ns)
local catalog = ns.DungeonLoot.catalog({
    { name = "Test Dungeon", kind = "dungeon", bosses = {
        { name = "First Boss", loot = "1:10:f;1:2:f;2:10:f;3:10:f;4:10:f;5:10:f;9:10:c" },
        { name = "Second Boss", loot = "1:10:f" },
    }, trash = "7:10:f" },
    { name = "Test Raid", kind = "raid", bosses = {} },
}, "\n6|Example\n", function(id)
    if id == 6 then return { { type = "drop", zoneId = 1, zone = "Test Raid", npc = "Raid Boss" } } end
end)
assert(#catalog == 2 and catalog[2].groups[1].ids[1] == 6)
local checked = {}
local gainsByItem = { ["1"] = { 0.05, 0, 12 }, ["2"] = { -1, 0, 0.01 }, ["3"] = { 8 }, ["7"] = { 3 } }
local api = { UPGRADE_GAIN = 0.05, GetGain = function(link, index, opts)
    assert(opts.carried == false)
    checked[link] = (checked[link] or 0) + 1
    local gains = gainsByItem[link]
    return gains and gains[index], link == "3"
end }
local function resolve(id)
    assert(id ~= 9)
    if id == 5 then return nil, true end
    return { name = tostring(id), link = tostring(id) }
end
local groups, count, loading = ns.DungeonLoot.upgrades(catalog[1], resolve, function(link, spec, carried)
    local indexes = { Balance = 1, ["Feral Cat"] = 2, ["Feral Bear"] = 3 }
    return scoring.flbVerdict(api, { index = indexes[spec], compare = "bank" }, link, carried)
end)
assert(#groups == 3 and count == 2 and loading)
assert(groups[1].name == "First Boss" and #groups[1].items == 1)
assert(groups[2].name == "Instance trash" and groups[2].items[1].link == "7")
assert(groups[3].name == "Second Boss" and groups[3].items[1] == groups[1].items[1])
assert(groups[1].items[1].gains[1] == 0.05 and not groups[1].items[1].gains[2]
    and groups[1].items[1].gains[3] == 12)
assert(checked["1"] == 3 and not checked["5"])
print("Dungeon loot: confirmed sources, boss groups, pending data and prospective FLB verdicts passed")

assert(loadfile("BlipKit/Data/Loot.lua"))("BlipKit", ns)
local scholo
for _, instance in ipairs(ns.DungeonLoot.catalog(ns.lootDB.inst)) do
    if instance.name == "Scholomance" then scholo = instance end
end
assert(scholo.label == "Scholomance (58-60)")
local ordered = ns.DungeonLoot.catalog({
    { name = "A Raid", kind = "raid", lv = "30-40", bosses = {} },
    { name = "Z Early Raid", kind = "raid", lv = "10-20", bosses = {} },
    { name = "B Dungeon", kind = "dungeon", lv = "30-40", bosses = {} },
    { name = "Z Dungeon", kind = "dungeon", lv = "20-60", bosses = {} },
    { name = "Y Dungeon", kind = "dungeon", lv = "30-38", bosses = {} },
    { name = "A Dungeon", kind = "dungeon", lv = "30-40", bosses = {} },
    { name = "Unknown Dungeon", kind = "dungeon", bosses = {} },
})
assert(ordered[1].name == "A Dungeon" and ordered[2].name == "B Dungeon" and ordered[3].name == "Y Dungeon"
    and ordered[4].name == "Z Dungeon" and ordered[5].name == "Unknown Dungeon"
    and ordered[6].name == "Z Early Raid" and ordered[7].name == "A Raid")

local byName = {}
for _, instance in ipairs(ns.DungeonLoot.catalog(ns.lootDB.inst)) do
    assert(not instance.name:find("Shared loot", 1, true))
    byName[instance.name] = instance
end
local function hasLoot(instance, boss, id)
    local group = instance and instance.byBoss[boss:lower()]
    for _, item in ipairs(group and group.ids or {}) do if item == id then return true end end
end
local wingBosses = {
    { "Dire Maul: East", "Alzzin the Wildshaper", "54-60" },
    { "Dire Maul: West", "Prince Tortheldrin", "56-60" },
    { "Dire Maul: North", "King Gordok", "56-60" },
    { "Stratholme: Live (Main Gate)", "Balnazzar", "58-60" },
    { "Stratholme: Undead (Service Entrance)", "Baron Rivendare", "58-60" },
    { "Blackrock Spire: Lower", "War Master Voone", "55-60" },
    { "Blackrock Spire: Upper", "General Drakkisath", "59-60" },
    { "Scarlet Monastery: Graveyard", "Bloodmage Thalnos", "30-38" },
    { "Scarlet Monastery: Library", "Arcanist Doan", "33-41" },
    { "Scarlet Monastery: Armory", "Herod", "36-44" },
    { "Scarlet Monastery: Cathedral", "High Inquisitor Whitemane", "38-46" },
}
for _, expected in ipairs(wingBosses) do
    local instance = byName[expected[1]]
    local group = assert(instance.byBoss[expected[2]:lower()])
    assert(instance.label == expected[1] .. " (" .. expected[3] .. ")" and #group.ids > 0)
end
assert(not byName["Dire Maul"] and not byName.Stratholme and not byName["Blackrock Spire"]
    and not byName["Scarlet Monastery"])
assert(hasLoot(byName["Blackrock Spire: Upper"], "General Drakkisath", 22269))
assert(not hasLoot(byName["Blackrock Spire: Lower"], "General Drakkisath", 22269))
assert(hasLoot(byName["Dire Maul: North"], "Instance trash", 251452))
assert(hasLoot(byName["Dire Maul: West"], "Instance trash", 251452))
assert(hasLoot(byName["Dire Maul: East"], "Instance trash", 251452))
local liveStrat, undeadStrat = byName["Stratholme: Live (Main Gate)"], byName["Stratholme: Undead (Service Entrance)"]
assert(hasLoot(liveStrat, "Grand Crusader Dathrohan", 13353))
assert(hasLoot(liveStrat, "Postmaster Malown", 13393) and not undeadStrat.byBoss["postmaster malown"])
assert(hasLoot(liveStrat, "Skul", 13395) and not undeadStrat.byBoss.skul)
local splitLoot = ns.DungeonLoot.catalog({
    { name = "Blackrock Spire", kind = "dungeon", lv = "55-60", bosses = {}, trash = "1:10:f" },
}, "2|Parent trash\n3|Upper trash", function(id)
    if id == 1 then
        return { { type = "drop", zone = "Blackrock Spire: Upper", zoneId = 1583, npc = "Trash" } }
    elseif id == 2 or id == 3 then
        return { { type = "drop", zone = id == 2 and "Blackrock Spire" or "Blackrock Spire: Upper",
            zoneId = 1583, npc = "Trash" } }
    end
end)
assert(#splitLoot == 2 and splitLoot[1].name == "Blackrock Spire: Upper"
    and splitLoot[2].name == "Blackrock Spire: Lower")
for _, instance in ipairs(splitLoot) do
    assert(hasLoot(instance, "Instance trash", 1) and hasLoot(instance, "Instance trash", 2))
end
assert(not hasLoot(splitLoot[2], "Instance trash", 3) and hasLoot(splitLoot[1], "Instance trash", 3))
assert(#splitLoot[1].byBoss["instance trash"].ids == 3)
print("Dungeon wings: 11 level ranges, bosses by wing, and parent trash in every wing passed")

local scores = { [13937] = 90, [1] = 60, [2] = 20, [3] = 99, [4] = 75, [5] = 45 }
local weaponAPI = { UPGRADE_GAIN = 0.05,
    GetGain = function(link, _, opts)
        assert(not opts.carried)
        if link ~= 3 then return -1 end
    end,
    ScoreItem = function(link, off)
        assert(link ~= 3 and off == (link == 2 or link == 5))
        return scores[link]
    end,
}
local function weapons(owned)
    return scoring.weaponSetup(weaponAPI, { Balance = { index = 1 } }, owned, function(link) return link end,
        function() error("fixture is already cached") end)
end
local main, off, staff = { link = 1, hand = "main" }, { link = 2, hand = "off" }, { link = 13937, hand = "two" }
local upgrade = weapons({ main, off })
local staffGroups = ns.DungeonLoot.upgrades(scholo, function(id)
    if id == 13937 then return { name = "Headmaster's Charge", link = id } end
end, function(link, spec, carried) return upgrade(spec, link, "two", carried) end)
assert(#staffGroups == 1 and staffGroups[1].name == "Darkmaster Gandling" and staffGroups[1].items[1].gains[1] == 10)
upgrade = weapons({ staff, main, off })
local wins, gain = upgrade("Balance", 4, "main", false)
assert(wins and gain == 5)
wins, gain = upgrade("Balance", 5, "off", false)
assert(wins and gain == 15)
assert(not upgrade("Balance", 13937, "two", false) and upgrade("Balance", 13937, "two", true))
assert(not upgrade("Balance", 3, "two", false) and not weapons({ staff })("Balance", 5, "off", false))
local pending
wins, gain, pending = weapons({ main, { hand = "off" } })("Balance", 13937, "two", false)
assert(not wins and gain == nil and pending, "unresolved owned weapon delays a prospective upgrade")
print("Weapon setups: Scholomance staff, one-hand and off-hand upgrades, ties and usability passed")
print("Dungeon selector: Forever ranges and level ordering passed")
