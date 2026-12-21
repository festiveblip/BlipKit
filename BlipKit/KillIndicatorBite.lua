-- Ferocious Bite estimation adapted from DoesItDie by Joe Greive (MIT; see DoesItDie-LICENSE.txt).
local _, ns = ...
local Bite = {}
ns.KillIndicatorBite = Bite

local rankIDs = { 1328618, 22568, 22827, 22828, 22829, 31018 }
local energy, combo = 3, 4
local rank, points = nil, 0
local attackPower, talents
local settings, fight, fightGeneration
local talentIDs = {
    [16858] = "Feral Aggression", [16859] = "Feral Aggression", [16860] = "Feral Aggression",
    [16861] = "Feral Aggression", [16862] = "Feral Aggression",
    [17069] = "Naturalist", [1223246] = "Rend and Tear",
}
local talentCaps = { ["Feral Aggression"] = 5, ["Naturalist"] = 5, ["Rend and Tear"] = 5, ["Shadow and Flame"] = 5 }
local armorByLevel = { {1, 20}, {10, 518}, {20, 861}, {35, 1387}, {45, 2742}, {60, 3566}, {63, 3731} }

local function read(api, ...)
    if not api then return end
    local ok, value = pcall(api, ...)
    if ok and ns.CanAccess(value) then return value end
end

local function description(id)
    return read(C_Spell and C_Spell.GetSpellDescription, id)
end

local function number(value)
    if ns.CanAccess(value) and type(value) == "number" then return value end
end

local function field(value, key)
    if type(value) ~= "table" or not ns.CanAccess(value) then return end
    local result = value[key]
    if ns.CanAccess(result) then return result end
end

function Bite.updateStats()
    if not rank or not UnitAttackPower then return end
    local form = read(GetShapeshiftFormID)
    if form and form ~= (DRUID_CAT_FORM or 1) then return end
    local ok, base, bonus, penalty = pcall(UnitAttackPower, "player")
    if ok and number(base) and number(bonus) and number(penalty) then
        attackPower = math.max(0, base + bonus + penalty)
    end
end

function Bite.updateTalents()
    if not C_Traits then return end
    local configs, ranks, seen = {}, {}, {}
    local function add(id)
        if number(id) and not seen[id] then configs[#configs + 1], seen[id] = id, true end
    end
    local spec = C_SpecializationInfo
    add(read(spec and spec.GetCombatConfigIDForSpecGroup, read(spec and spec.GetActiveSpecGroup) or 1))
    add(read(C_ClassTalents and C_ClassTalents.GetActiveConfigID))
    local found = false
    for _, id in ipairs(configs) do
        local config = read(C_Traits.GetConfigInfo, id)
        for _, tree in ipairs(field(config, "treeIDs") or {}) do
            if ns.CanAccess(tree) then
                for _, nodeID in ipairs(read(C_Traits.GetTreeNodes, tree) or {}) do
                    local node = read(C_Traits.GetNodeInfo, id, nodeID)
                    local entries = field(node, "entryIDs")
                    if entries then
                        found = true
                        local active = field(node, "activeEntry")
                        for _, entryID in ipairs(entries) do
                            local entry = read(C_Traits.GetEntryInfo, id, entryID)
                            local definitionID = number(field(entry, "definitionID"))
                            local def = definitionID and read(C_Traits.GetDefinitionInfo, definitionID)
                            local spell = number(field(def, "spellID"))
                            local name = talentIDs[spell] or field(def, "overrideName")
                                or spell and read(C_Spell and C_Spell.GetSpellName, spell)
                            local cap = talentCaps[name]
                            if cap then
                                local value = ns.CanAccess(entryID) and field(active, "entryID") == entryID
                                    and number(field(active, "rank")) or 0
                                if #entries == 1 then
                                    value = math.max(value, number(field(node, "activeRank")) or 0,
                                        number(field(node, "currentRank")) or 0, number(field(node, "ranksPurchased")) or 0)
                                end
                                ranks[name] = math.max(ranks[name] or 0, math.min(cap, value))
                            end
                        end
                    end
                end
            end
        end
    end
    if found then talents = ranks end
end

function Bite.talentRank(name)
    return talents and talents[name] or 0
end

local function armorFactor(unit)
    local playerLevel = number(read(UnitLevel, "player"))
    if not playerLevel or playerLevel < 1 then return 1 end
    local ok, base, effective
    if UnitArmor then ok, base, effective = pcall(UnitArmor, unit) end
    local armor = ok and number(effective)
    local level = number(read(UnitLevel, unit))
    local classification = read(UnitClassification, unit)
    local boss = classification == "worldboss" or level == -1
    local elite = classification == "elite" or classification == "rareelite"
    local player = read(UnitIsPlayer, unit)
    local mana = number(read(UnitPowerMax, unit, 0))
    if not armor or armor < 0 or armor == 0 and not player and not (number(base) and base > 0) then
        level = boss and playerLevel + 3 or level and level > 0 and level or playerLevel
        armor = armorByLevel[#armorByLevel][2]
        for i = 2, #armorByLevel do
            local lo, hi = armorByLevel[i - 1], armorByLevel[i]
            if level <= hi[1] then
                armor = lo[2] + (hi[2] - lo[2]) * (level - lo[1]) / (hi[1] - lo[1])
                break
            end
        end
        if not boss and mana and mana > 0 then armor = armor * 0.81 end
    end
    local k = 400 + 85 * playerLevel
    return math.max(0.25, k / (k + armor)),
        not player and (boss and "boss" or elite and "elite" or mana and mana > 0 and "mana" or "normal") or nil
end

local function talentFactor(unit)
    local ranks = talents or {}
    local rend = ranks["Rend and Tear"] or 0
    local bleed = rend > 0 and ns.KillIndicatorDots.hasBleed(unit, GetTime())
    return (1 + 0.03 * (ranks["Feral Aggression"] or 0))
        * (1 + 0.02 * (ranks["Naturalist"] or 0)) * (1 + (bleed and 0.03 * rend or 0))
end

local function parse(desc)
    if not desc then return end
    desc = desc:gsub("(%d),(%d%d%d)%f[^%d]", "%1%2")
    local rows = {}
    for n, low, high in desc:gmatch("(%d+)[^%d\n]-:%s*(%d+)%s*%-%s*(%d+)") do
        rows[tonumber(n)] = { tonumber(low), tonumber(high) }
    end
    if rows[5] then
        return rows, tonumber(desc:match("each extra point of energy into (%d+%.?%d*)")) or 0
    end
end

function Bite.resetPoints()
    points = 0
end

function Bite.updateRank()
    rank = nil
    local _, class = UnitClass("player")
    if not ns.CanAccess(class) or class ~= "DRUID" or not C_Spell then return end
    local knownNames = { ["Ferocious Bite"] = true }
    for _, id in ipairs(rankIDs) do
        local name = read(C_Spell.GetSpellName, id)
        if name then knownNames[name] = true end
    end
    local seen = {}
    local function consider(id)
        if not ns.CanAccess(id) or type(id) ~= "number" or seen[id] then return end
        seen[id] = true
        local desc = description(id)
        if not desc or desc == "" then
            read(C_Spell.RequestLoadSpellData, id)
            return
        end
        local rows, conversion = parse(desc)
        if rows and (not rank or rows[5][1] > rank.rows[5][1]) then
            local cost
            for _, entry in ipairs(read(C_Spell.GetSpellPowerCost, id) or {}) do
                if ns.CanAccess(entry) and ns.CanAccess(entry.type) and entry.type == energy
                    and ns.CanAccess(entry.cost) and type(entry.cost) == "number" then cost = entry.cost end
            end
            rank = { id = id, rows = rows, conversion = conversion, cost = cost }
        end
    end
    local book = C_SpellBook
    local bank = Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Player or 0
    local function considerKnown(id)
        if read(IsPlayerSpell, id) or read(IsSpellKnown, id) or read(book and book.IsSpellKnown, id, bank) then
            consider(id)
        end
    end
    for _, id in ipairs(rankIDs) do considerKnown(id) end
    for name in pairs(knownNames) do
        local info = read(C_Spell.GetSpellInfo, name)
        if info and ns.CanAccess(info.spellID) and info.spellID then considerKnown(info.spellID) end
    end
    if book and book.GetSpellBookItemInfo then
        local count = read(book.GetNumSpellBookSkillLines)
        for line = 1, count or 0 do
            local info = read(book.GetSpellBookSkillLineInfo, line)
            if info and ns.CanAccess(info.itemIndexOffset) and ns.CanAccess(info.numSpellBookItems) then
                for index = info.itemIndexOffset + 1, info.itemIndexOffset + info.numSpellBookItems do
                    local item = read(book.GetSpellBookItemInfo, index, bank)
                    if item and ns.CanAccess(item.name) and knownNames[item.name] and ns.CanAccess(item.isOffSpec)
                        and not item.isOffSpec then consider(item.spellID) end
                end
            end
        end
    end
    Bite.updateStats()
end

local function readPoints()
    local value = read(GetComboPoints, "player", "target")
    if type(value) ~= "number" then value = read(UnitPower, "player", combo) end
    if type(value) == "number" then return math.max(0, math.min(5, value)) end
end

function Bite.cast(id)
    if not rank or not ns.CanAccess(id) then return end
    local desc = description(id)
    if not desc then return end
    if desc:find("Finishing move", 1, true) then
        points = 0
    else
        local award = tonumber(desc:match("Awards (%d+) combo point"))
        if award then points = math.min(5, points + award) end
    end
end

local function hit(unit, count, power, average)
    local base = rank.rows[count]
    if not base then return end
    local cost = rank.cost
    local extra = type(power) == "number" and cost and math.max(0, power - cost) or 0
    local armor, bucket = armorFactor(unit)
    local raw = (average and (base[1] + base[2]) / 2 or base[1]) + rank.conversion * extra
        + 0.037 * count * (attackPower or 0)
    return raw * talentFactor(unit) * armor, bucket
end

function Bite.init(data)
    settings = data
    data.biteRatios = data.biteRatios or {}
end

local function calibrateKey(id, bucket)
    if bucket then return id .. ":" .. bucket end
end

local function sessionIDs()
    local sessions = read(C_DamageMeter and C_DamageMeter.GetAvailableCombatSessions)
    if not sessions then return end
    local ids = {}
    for _, session in ipairs(sessions) do
        local id = number(field(session, "sessionID"))
        if not id then return end
        ids[id] = true
    end
    return ids
end

function Bite.startFight()
    Bite.cancelFight()
    local before = sessionIDs()
    if before then fight = { before = before, sent = {}, casts = {}, generation = fightGeneration } end
    ns.KillIndicatorDots.startFight(fight ~= nil)
end

function Bite.cancelFight()
    fight = nil
    ns.KillIndicatorDots.finishFight()
    fightGeneration = (fightGeneration or 0) + 1
end

function Bite.sent(guid, id, unit)
    if not fight or not rank or not ns.CanAccess(id) or id ~= rank.id or not ns.CanAccess(guid) or not guid then return end
    local count, power = readPoints(), read(UnitPower, "player", energy)
    local sample
    if unit == "target" and count and count > 0 and number(power) and rank.cost and talents then
        Bite.updateStats()
        local expected, bucket
        if attackPower then expected, bucket = hit(unit, count, power, true) end
        if expected and bucket then sample = { expected = expected, bucket = bucket } end
    end
    fight.sent[guid] = sample or false
end

function Bite.succeeded(guid, id)
    if not fight or not rank or not ns.CanAccess(id) or id ~= rank.id then return end
    local sample
    if ns.CanAccess(guid) and guid then
        sample = fight.sent[guid]
        fight.sent[guid] = nil
    end
    local tally = fight.casts[id] or { count = 0, expected = 0 }
    fight.casts[id] = tally
    if not sample or tally.bucket and tally.bucket ~= sample.bucket then
        tally.invalid = true
        return
    end
    tally.count, tally.expected, tally.bucket = tally.count + 1, tally.expected + sample.expected, sample.bucket
end

local function learn(completed, crit, attempts)
    if completed.generation ~= fightGeneration or InCombatLockdown() or not ns.IsEnabled("killindicator") then return end
    local after = sessionIDs()
    local id
    for candidate in pairs(after or {}) do
        if not completed.before[candidate] then
            if id then return end
            id = candidate
        end
    end
    local guid = read(UnitGUID, "player")
    local damageDone = Enum.DamageMeterType and Enum.DamageMeterType.DamageDone or 0
    local source = id and guid and read(C_DamageMeter and C_DamageMeter.GetCombatSessionSourceFromID, id, damageDone, guid)
    local spells = field(source, "combatSpells")
    if not spells then
        if attempts > 0 then C_Timer.After(0.5, function() learn(completed, crit, attempts - 1) end) end
        return
    end
    for _, spell in ipairs(spells) do
        local spellID = field(spell, "spellID")
        local tally = completed.casts[spellID]
        local actual = number(field(spell, "totalAmount"))
        local overkill = number(field(spell, "overkillAmount"))
        ns.KillIndicatorDots.learn(completed.dots and completed.dots[spellID], actual, overkill)
        if crit and tally and not tally.invalid and actual and overkill == 0 and tally.expected > 0 then
            local ratio = actual / (tally.expected * (1 + crit / 100))
            if ratio >= 0.7 and ratio <= 1.3 then
                local key = calibrateKey(spellID, tally.bucket)
                local old = settings.biteRatios[key] or { ratio = 1, weight = 4 }
                local count = math.min(10, tally.count)
                settings.biteRatios[key] = {
                    ratio = (old.ratio * old.weight + ratio * count) / (old.weight + count),
                    weight = math.min(10, old.weight + count),
                }
            end
        end
    end
end

function Bite.finishFight()
    local completed = fight
    fight = nil
    local dots = ns.KillIndicatorDots.finishFight()
    local crit = number(read(GetCritChance))
    if crit and (crit < 0 or crit > 100) then crit = nil end
    if completed and (dots and next(dots) or next(completed.casts) and crit) then
        completed.dots = dots
        C_Timer.After(0.5, function() learn(completed, crit, 3) end)
    end
end

function Bite.estimate()
    if not rank or read(GetShapeshiftFormID) ~= (DRUID_CAT_FORM or 1) then return end
    Bite.updateStats()
    points = readPoints() or points
    if points == 0 then return end
    local power, cost = read(UnitPower, "player", energy), rank.cost
    local damage, bucket = hit("target", points, power)
    local learned = settings and settings.biteRatios[calibrateKey(rank.id, bucket)]
    if not damage then return end
    local amount = math.floor(damage * (learned and learned.ratio or 1))
    if amount > 0 then return amount, cost and type(power) == "number" and power < cost end
end
