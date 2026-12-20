-- Ferocious Bite estimation adapted from DoesItDie by Joe Greive (MIT; see DoesItDie-LICENSE.txt).
local _, ns = ...
local Bite = {}
ns.KillIndicatorBite = Bite

local rankIDs = { 22568, 22827, 22828, 22829, 31018 }
local energy, combo = 3, 4
local rank, points = nil, 0

local function read(api, ...)
    if not api then return end
    local ok, value = pcall(api, ...)
    if ok and ns.CanAccess(value) then return value end
end

local function description(id)
    return read(C_Spell and C_Spell.GetSpellDescription, id)
end

local function parse(desc)
    if not desc then return end
    desc = desc:gsub("(%d),(%d%d%d)%f[^%d]", "%1%2")
    local rows = {}
    for n, low in desc:gmatch("(%d+)[^%d\n]-:%s*(%d+)%s*%-%s*%d+") do
        rows[tonumber(n)] = tonumber(low)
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
        if rows and (not rank or rows[5] > rank.rows[5]) then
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

function Bite.estimate()
    if not rank then return end
    points = readPoints() or points
    if points == 0 then return 0 end
    local base = rank.rows[points]
    if not base then return end
    local power, cost = read(UnitPower, "player", energy), rank.cost
    local extra = type(power) == "number" and cost and math.max(0, power - cost) or 0
    return math.floor(base + rank.conversion * extra), cost and type(power) == "number" and power < cost
end
