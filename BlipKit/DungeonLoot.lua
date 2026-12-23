local _, ns = ...
local DungeonLoot = {}
ns.DungeonLoot = DungeonLoot

local aliases = {
    ["the deadmines"] = "deadmines",
    ["the stockade"] = "stormwind stockade",
    ["hall of thanes"] = "the hall of thanes",
    ["the temple of atal'hakkar"] = "sunken temple",
}

-- Forever Leveling BiS 1.18.1, Data/Tables.lua (ranges missing from ForeverDB's loot snapshot).
local extraLevels = {
    ["alcaz prison"] = "48-53", ["blackmaw hold"] = "55-60", ["hyjal summit"] = "60",
    ["krol'dok stronghold"] = "40-45", ["the barrow deeps"] = "60",
    ["the drowned city"] = "35-40", ["the shaper's terrace"] = "60",
}

local function instanceKey(name)
    local key = name:lower()
    return aliases[key] or key
end

-- Wing ranges: ForeverDB Helper/Dungeons.lua. IDs route sources that only name the parent.
local wings = {
    ["dire maul"] = {
        { "East", "54-60", { 11490, 13280, 14327, 14354, 11492, 16097, 14349 } },
        { "West", "56-60", { 11489, 11488, 11487, 11496, 11486, 14506, 11467 } },
        { "North", "56-60", { 14326, 14322, 14321, 14323, 14325, 14324, 11501, "Gordok Tribute" } },
    },
    stratholme = {
        { "Live (Main Gate)", "58-60", { 10558, 10808, 11032, 10997, 10811, 10813, 10812, 11120, 11058, 10516,
            16101, 10393, 11143, "Sothos and Jarien's Heirlooms" } },
        { "Undead (Service Entrance)", "58-60", { 10436, 10437, 10438, 10435, 10439, 10440, 11121, 10809 } },
    },
    ["blackrock spire"] = {
        { "Lower", "55-60", { 9196, 9236, 9237, 10596, 10584, 9736, 10220, 10268, 9568 } },
        { "Upper", "59-60", { 9816, 10429, 10430, 10363, 16042, 16080 } },
    },
    ["scarlet monastery"] = {
        { "Graveyard", "30-38", { 3983, 4543 } },
        { "Library", "33-41", { 3974, 6487 } },
        { "Armory", "36-44", { 3975 } },
        { "Cathedral", "38-46", { 4542, 3977 } },
    },
}

-- ForeverDB Helper/Dungeons.lua names these boss and rare drops in parent trash.
local namedTrashSources = {
    ["Stratholme: Live (Main Gate)"] = { ["Grand Crusader Dathrohan"] = { 13353, 14512, 12103, 13348, 12662, 13520 } },
    ["Blackrock Spire: Lower"] = {
        ["Spirestone Butcher"] = { 12608, 13286 }, ["Spirestone Battle Lord"] = { 13284 },
        ["Bannok Grimaxe"] = { 12621, 12634, 12637, 12838 }, ["Crystal Fang"] = { 13184, 13185, 13218 },
        ["Ghok Bashguud"] = { 13198, 13203, 13204 }, ["Spirestone Lord Magus"] = { 13261, 13282, 13283 },
    },
    ["Blackrock Spire: Upper"] = {
        ["Jed Runewatcher"] = { 12604, 12605, 12930 }, ["Goraluk Anvilcrack"] = { 12834, 12837, 13502, 18048 },
        ["Solakar Flamewreath"] = { 12589, 12603, 16695 },
    },
    ["Scarlet Monastery: Graveyard"] = {
        Ironspine = { 7688 }, ["Fallen Champion"] = { 7689, 7691 }, ["Azshir the Sleepless"] = { 7708, 7709 },
    },
}

local function setSource(instance, name, id)
    local key = name:lower()
    local group = instance.byBoss[key]
    if not group then
        group = { name = name, ids = {}, seen = {} }
        instance.groups[#instance.groups + 1], instance.byBoss[key] = group, group
    end
    if not group.seen[id] then
        group.ids[#group.ids + 1], group.seen[id] = id, true
    end
end

local function addConfirmed(loot, itemIDs, add)
    for entry in (loot or ""):gmatch("[^;]+") do
        local id, source = entry:match("^(%d+):[^:]*:([^:]*)")
        id = tonumber(id)
        if id then
            itemIDs[id] = true
            if source == "f" then add(id) end
        end
    end
end

function DungeonLoot.catalog(data, itemText, getSources)
    local instances, byName, itemIDs = {}, {}, {}
    local split = {}
    local function addInstance(name, kind, levels)
        local key = instanceKey(name)
        if not byName[key] then
            levels = levels or extraLevels[key]
            local min, max
            if levels then min, max = levels:match("^(%d+)%-?(%d*)$") end
            min, max = tonumber(min), tonumber(max)
            local instance = {
                name = name, kind = kind, groups = {}, byBoss = {},
                min = min or math.huge, max = max or min or math.huge,
                label = levels and (name .. " (" .. levels .. ")") or name,
            }
            instances[#instances + 1], byName[key] = instance, instance
        end
        return byName[key]
    end
    local function addDrop(name, kind, npc, boss, id)
        local part = split[instanceKey(name)]
        if not part then
            setSource(addInstance(name, kind), boss, id)
        elseif boss == "Instance trash" then
            local route = part.routes[id]
            if route then
                setSource(route.entry, route.name, id)
            else
                for _, entry in ipairs(part.entries) do setSource(entry, boss, id) end
            end
        else
            local entry = part.bosses[npc] or part.bosses[boss]
            if entry then setSource(entry, boss, id) end
        end
    end
    for _, instance in ipairs(data) do
        local key = instanceKey(instance.name)
        local parts, part = wings[key]
        if parts then
            part = { entries = {}, bosses = {}, routes = {} }
            split[key] = part
            for _, wing in ipairs(parts) do
                local name = instance.name .. ": " .. wing[1]
                local entry = addInstance(name, instance.kind, wing[2])
                part.entries[#part.entries + 1] = entry
                for _, boss in ipairs(wing[3]) do part.bosses[boss] = entry end
                for boss, ids in pairs(namedTrashSources[name] or {}) do
                    part.bosses[boss] = entry
                    for _, id in ipairs(ids) do
                        part.routes[id] = { entry = entry, name = boss }
                    end
                end
            end
        else
            addInstance(instance.name, instance.kind, instance.lv)
        end
        for _, boss in ipairs(instance.bosses) do
            if part and part.bosses[boss.npc] then part.bosses[boss.name] = part.bosses[boss.npc] end
            addConfirmed(boss.loot, itemIDs, function(id)
                addDrop(instance.name, instance.kind, boss.npc, boss.name, id)
            end)
        end
        if instance.trash then
            addConfirmed(instance.trash, itemIDs, function(id)
                addDrop(instance.name, instance.kind, nil, "Instance trash", id)
            end)
        end
    end
    if getSources then
        for code in ("\n" .. itemText):gmatch("\n([%w]+)|") do
            local id = tonumber(code, 36)
            if id then itemIDs[id] = true end
        end
        for itemID in pairs(itemIDs) do
            for _, source in ipairs(getSources(itemID) or {}) do
                if source.type == "drop" and source.zoneId and source.zone and source.npc then
                    local kind = source.raid and "raid" or "dungeon"
                    local boss = source.npc == "Trash" and "Instance trash" or source.npc
                    addDrop(source.zone, kind, source.npcId, boss, itemID)
                end
            end
        end
    end
    for _, instance in ipairs(instances) do
        table.sort(instance.groups, function(a, b) return a.name < b.name end)
    end
    table.sort(instances, function(a, b)
        if a.kind ~= b.kind then return a.kind == "dungeon" end
        if a.min ~= b.min then
            if a.kind == "dungeon" and a.min < math.huge and b.min < math.huge then return a.min > b.min end
            return a.min < b.min
        end
        if a.max ~= b.max then
            if a.kind == "dungeon" then return a.max > b.max end
            return a.max < b.max
        end
        return a.name < b.name
    end)
    return instances
end

function DungeonLoot.upgrades(instance, resolve, verdict)
    local groups, checked, count, loading = {}, {}, 0, false
    for _, source in ipairs(instance.groups) do
        local items = {}
        for _, id in ipairs(source.ids) do
            if checked[id] == nil then
                local item, pending = resolve(id)
                loading = loading or pending
                checked[id] = false
                if item then
                    local gains = {}
                    for i, spec in ipairs(ns.Scoring.specs) do
                        local badge, gain, waiting = verdict(item.link, spec, false)
                        if badge then gains[i] = gain end
                        loading = loading or waiting
                    end
                    if next(gains) then
                        item.gains = gains
                        checked[id] = item
                        count = count + 1
                    end
                end
            end
            if checked[id] then items[#items + 1] = checked[id] end
        end
        if #items > 0 then
            table.sort(items, function(a, b) return a.name < b.name end)
            groups[#groups + 1] = { name = source.name, items = items }
        end
    end
    return groups, count, not not loading
end
