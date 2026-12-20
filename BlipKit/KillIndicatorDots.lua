-- Forever tracking adapted from DoesItDie by Joe Greive (MIT; see DoesItDie-LICENSE.txt).
local _, ns = ...
local Dots = {}
ns.KillIndicatorDots = Dots

local spells = {
    [8921] = { name = "Moonfire" }, [5570] = { name = "Insect Swarm", interval = 2 },
    [1822] = { name = "Rake" }, [1079] = { name = "Rip", interval = 2, finisher = true },
    [33745] = { name = "Lacerate", stacks = 5, class = "DRUID" },
    [1978] = { name = "Serpent Sting", travel = 1.5 }, [13797] = { name = "Immolation Trap", auraOnly = true },
    [172] = { name = "Corruption", school = 32 }, [980] = { name = "Curse of Agony", interval = 2, ramp = true },
    [603] = { name = "Curse of Doom", interval = 60 }, [348] = { name = "Immolate" },
    [18265] = { name = "Siphon Life", school = 32 }, [30108] = { name = "Unstable Affliction" },
    [589] = { name = "Shadow Word: Pain" }, [2944] = { name = "Devouring Plague" },
    [14914] = { name = "Holy Fire", interval = 2 }, [34914] = { name = "Vampiric Touch" },
    [772] = { name = "Rend" }, [703] = { name = "Garrote" },
    [55728] = { name = "Scorpid Poison", interval = 2, stacks = 5, auraOnly = true },
    [1943] = { name = "Rupture", interval = 2, finisher = true }, [8050] = { name = "Flame Shock" },
    [133] = { name = "Fireball", interval = 2, travel = 1.5 }, [11366] = { name = "Pyroblast", travel = 1.5 },
}
local names = { ["Bane of Agony"] = spells[980], ["Bane of Doom"] = spells[603] }
for _, spell in pairs(spells) do names[spell.name] = spell end
local schools = { Holy = 2, Fire = 4, Nature = 8, Frost = 16, Shadow = 32, Arcane = 64, Frostfire = 20 }
local targets, casts, recentHits = {}, {}, {}
local pounceBleeds = { [9007] = true, [9824] = true, [9826] = true }

local function isSecret(value)
    return not ns.CanAccess(value)
end

local function number(value)
    if not isSecret(value) and type(value) == "number" then return value end
end

local function read(fn, ...)
    if not fn then return end
    local ok, value = pcall(fn, ...)
    if ok and not isSecret(value) then return value end
end

local function plateUnit(plate)
    if plate.IsForbidden and plate:IsForbidden() then return end
    local token, frame = plate.namePlateUnitToken, plate.UnitFrame
    if not isSecret(token) and not token and not isSecret(frame) and frame then return frame.unit end
    return token
end

local function plateToken(unit)
    if unit:match("^nameplate%d+$") then return unit end
    local plate = read(C_NamePlate and C_NamePlate.GetNamePlateForUnit, unit)
    local token = plate and read(plateUnit, plate)
    if type(token) == "string" and token:match("^nameplate%d+$") then return token end
end

local function unitKey(unit)
    if isSecret(unit) or type(unit) ~= "string" then return end
    local token = plateToken(unit)
    local guid = token and read(UnitGUID, token) or read(UnitGUID, unit)
    return guid or (token and "plate:" .. token) or (unit == "target" and unit or nil)
end

local function definition(id, name)
    local spell = spells[id] or names[name]
    if spell or not name or not C_Spell then return spell end
    for baseID, candidate in pairs(spells) do
        if read(C_Spell.GetSpellName, baseID) == name then return candidate end
    end
end

local function schoolOf(words)
    local school = 1
    for word in words:gmatch("%a+") do school = schools[word] or school end
    return school
end

local function describe(id, points)
    if not C_Spell then return end
    local name = read(C_Spell.GetSpellName, id)
    local text = read(C_Spell.GetSpellDescription, id)
    if not name or not text then return end
    local spell = definition(id, name)
    if not spell then return end
    text = text:gsub("(%d),(%d%d%d)%f[^%d]", "%1%2"):gsub("(%d),(%d%d%d)%f[^%d]", "%1%2")
    local total, school, duration, interval
    if spell.finisher then
        local best
        for p, damage, seconds in text:gmatch("(%d+) points?%s*:%s*(%d+) damage over (%d+%.?%d*) sec") do
            p = tonumber(p)
            if p <= (points or 1) and (not best or p > best) then
                best, total, school, duration = p, tonumber(damage), 1, tonumber(seconds)
            end
        end
    else
        for damage, words, seconds in text:gmatch("(%d+)%s*([%a ]-)%s*damage over (%d+%.?%d*) sec") do
            total, school, duration = tonumber(damage), schoolOf(words), tonumber(seconds)
        end
        if not total then
            local damage, words, seconds = text:match("(%d+)%s*([%a ]-)%s*damage every (%d+%.?%d*) sec")
            if not damage then
                damage, seconds = text:match("(%d+) health.-every (%d+%.?%d*) sec")
                words = ""
            end
            duration = tonumber(text:match("[Ll]asts (%d+%.?%d*) sec") or text:match("for (%d+%.?%d*) sec"))
            interval = tonumber(seconds)
            if damage and interval and interval > 0 and duration then
                total, school = tonumber(damage) * math.floor(duration / interval + 0.5), schoolOf(words)
            end
        end
    end
    if total and total > 0 and duration and duration > 0 then
        return spell, total, spell.school or school, duration, interval or spell.interval or 3
    end
end

local function makeDot(id, points, start, duration, stacks)
    local spell, total, school, baseDuration, interval = describe(id, points)
    if not spell then return end
    local ticks = math.max(1, math.floor(baseDuration / interval + 0.5))
    duration = duration or baseDuration
    return { id = id, spell = spell, school = school, points = points, start = start, interval = interval,
        expires = start + duration, ticks = math.max(1, math.floor(duration / interval + 0.5)),
        baseTick = total / ticks, stacks = stacks or 1, seen = 0 }
end

local function playerAuras(unit)
    if not C_UnitAuras or not C_UnitAuras.GetAuraDataByIndex
        or read(C_Secrets and C_Secrets.ShouldAurasBeSecret) then return end
    local auras = {}
    for index = 1, 255 do
        local ok, aura = pcall(C_UnitAuras.GetAuraDataByIndex, unit, index, "HARMFUL|PLAYER")
        if not ok or isSecret(aura) then return end
        if type(aura) ~= "table" then return auras end
        if isSecret(aura.spellId) or isSecret(aura.sourceUnit) or isSecret(aura.expirationTime)
            or isSecret(aura.duration) or isSecret(aura.applications) then return end
        if aura.sourceUnit == "player" then auras[#auras + 1] = aura end
    end
    return auras
end

function Dots.sync(unit)
    local key = unitKey(unit)
    if not key or not read(UnitCanAttack, "player", unit) then return end
    local auras = playerAuras(unit)
    if not auras then return end
    local old, updated = targets[key] or {}, {}
    local now = GetTime()
    for _, aura in ipairs(auras) do
        local id, expires, duration = aura.spellId, aura.expirationTime, aura.duration
        if type(id) == "number" and type(expires) == "number" and expires > now and type(duration) == "number" and duration > 0 then
            local spell = definition(id, read(C_Spell and C_Spell.GetSpellName, id))
            local previous = spell and old[spell]
            local stacks = math.max(1, number(aura.applications) or 1)
            if previous and previous.id == id and previous.confirmed and previous.expires == expires and previous.stacks == stacks then
                updated[spell] = previous
            elseif spell then
                local dot = makeDot(id, previous and previous.points, expires - duration, duration, stacks)
                if dot then
                    dot.confirmed = true
                    updated[spell] = dot
                end
            end
        end
    end
    for spell, dot in pairs(old) do
        if not updated[spell] and not dot.confirmed and dot.pending and now < dot.pending then updated[spell] = dot end
    end
    targets[key] = next(updated) and updated or nil
end

local function nativeMouseoverCast()
    local getCVar = C_CVar and C_CVar.GetCVarBool or GetCVarBool
    return read(getCVar, "enableMouseoverCast")
        and (read(GetModifiedClick, "MOUSEOVERCAST") == "NONE" or read(IsModifiedClick, "MOUSEOVERCAST"))
end

local function castTarget(name)
    if nativeMouseoverCast() and read(UnitCanAttack, "player", "mouseover")
        and not read(UnitIsDeadOrGhost, "mouseover")
        and (not name or name == "" or read(UnitName, "mouseover") == name) then
        return unitKey("mouseover"), "mouseover"
    end
    if not name or name == "" then return unitKey("target"), "target" end
    for _, unit in ipairs({ "target", "mouseover", "focus", "softenemy" }) do
        if read(UnitName, unit) == name then return unitKey(unit), unit end
    end
end

function Dots.sent(name, castGUID, spell)
    if isSecret(castGUID) or not castGUID then return end
    if isSecret(name) then name = nil end
    local key, unit = castTarget(name)
    if unit and not read(UnitCanAttack, "player", unit) then key = nil end
    local points = number(read(UnitPower, "player", 4))
    casts[castGUID] = { key = key, unit = unit, points = points and points > 0 and points or nil, time = GetTime() }
    if key and key == unitKey("target") then ns.KillIndicatorBite.sent(castGUID, spell, "target") end
end

function Dots.cast(castGUID, id)
    if isSecret(castGUID) or isSecret(id) or type(id) ~= "number" then return end
    local cast = castGUID and casts[castGUID]
    if castGUID then casts[castGUID] = nil end
    local key = cast and cast.key or not cast and unitKey("target")
    if not key then return end
    local unit = cast and cast.unit or "target"
    local stillOnUnit = unit and unitKey(unit) == key
    if not cast and not read(UnitCanAttack, "player", unit) then return end
    if key == unitKey("target") then ns.KillIndicatorBite.cast(id) end
    local now = GetTime()
    local dot = makeDot(id, cast and cast.points, now)
    if not dot or dot.spell.auraOnly then return end
    local active = targets[key] or {}
    local previous = active[dot.spell]
    local _, class
    if UnitClass then _, class = UnitClass("player") end
    if previous and dot.spell.stacks and previous.expires > now
        and (not dot.spell.class or not isSecret(class) and dot.spell.class == class) then
        dot.stacks = math.min(dot.spell.stacks, previous.stacks + 1)
        local elapsed = math.max(previous.seen, math.floor((now - previous.start) / previous.interval))
        dot.start = previous.start + elapsed * previous.interval
        dot.ticks = math.floor((dot.expires - dot.start) / dot.interval)
    end
    local readable = stillOnUnit and playerAuras(unit)
    dot.pending = readable and now + (dot.spell.travel or 0.5) or nil
    active[dot.spell], targets[key] = dot, active
end

local function tickFactor(dot, index)
    if not dot.spell.ramp then return 1 end
    if index <= dot.ticks / 3 then return 0.5 end
    if index > dot.ticks * 2 / 3 then return 1.5 end
    return 1
end

local misses = { MISS = true, RESIST = true, IMMUNE = true, DODGE = true, PARRY = true, EVADE = true }
function Dots.hit(unit, action, flag, amount, school)
    if isSecret(unit) or isSecret(action) or type(unit) ~= "string" or unit == "player" then return end
    school = number(school)
    if not school then return end
    local key = unitKey(unit)
    local active = key and targets[key]
    if not active then return end
    local now = GetTime()
    if misses[action] then
        for spell, dot in pairs(active) do
            if not dot.confirmed and dot.school == school and now - dot.start <= (spell.travel or 0.4) then active[spell] = nil end
        end
        return
    end
    if action ~= "WOUND" and action ~= "ABSORB" then return end
    amount = number(amount)
    local last = recentHits[key]
    if last and last.unit ~= unit and last.school == school and last.amount == amount and now - last.time < 0.05 then return end
    recentHits[key] = { unit = unit, time = now, school = school, amount = amount }
    local normal = not isSecret(flag) and flag ~= "CRITICAL"
    local best, bestIndex, bestScore
    for _, dot in pairs(active) do
        if not dot.pending and dot.school == school then
            local index = math.floor((now - dot.start) / dot.interval + 0.5)
            local delta = now - (dot.start + index * dot.interval)
            local window = index == 1 and not dot.confirmed and dot.spell.travel or 0.35
            if index > dot.seen and index <= dot.ticks and math.abs(delta) <= window then
                local expected = (dot.tick or dot.baseTick) * dot.stacks * tickFactor(dot, index)
                local relative = amount and amount > 0 and math.abs(amount / expected - 1) or 0
                if relative <= (dot.tick and 0.25 or 0.65) or not normal then
                    local score = math.abs(delta) + relative
                    if not bestScore or score < bestScore then best, bestIndex, bestScore = dot, index, score end
                end
            end
        end
    end
    if not best then return end
    best.seen = bestIndex
    if not best.confirmed and bestIndex == 1 and best.spell.travel then
        local delay = math.max(0, now - best.start - best.interval)
        best.start, best.expires = best.start + delay, best.expires + delay
    end
    if action == "WOUND" and amount and amount > 0 and normal then
        best.tick = amount / (best.stacks * tickFactor(best, bestIndex))
    end
end

function Dots.total(unit, now)
    local key = unitKey(unit)
    local total = 0
    for _, dot in pairs(key and targets[key] or {}) do
        if not dot.pending and now < dot.expires then
            local elapsed = math.max(dot.seen, math.floor((now - dot.start) / dot.interval))
            for i = elapsed + 1, dot.ticks do
                total = total + (dot.tick or dot.baseTick) * dot.stacks * tickFactor(dot, i)
            end
        end
    end
    return math.floor(total + 0.5)
end

function Dots.hasBleed(unit, now)
    local key = unitKey(unit)
    for spell, dot in pairs(key and targets[key] or {}) do
        if (spell == spells[1822] or spell == spells[1079] or spell == spells[33745]) and now < dot.expires
            and (not dot.pending or dot.confirmed) then
            return true
        end
    end
    for _, aura in ipairs(playerAuras(unit) or {}) do
        if pounceBleeds[aura.spellId] and (number(aura.expirationTime) or 0) > now then return true end
    end
    return false
end

function Dots.nextUpdate(now)
    local nextAt
    for key, active in pairs(targets) do
        for spell, dot in pairs(active) do
            local expires = dot.pending or dot.expires
            if now >= expires then
                active[spell] = nil
            else
                local tick = dot.start + (math.max(dot.seen, math.floor((now - dot.start) / dot.interval)) + 1) * dot.interval
                local at = dot.pending and expires or math.min(expires, tick)
                nextAt = nextAt and math.min(nextAt, at) or at
            end
        end
        if not next(active) then targets[key], recentHits[key] = nil, nil end
    end
    for guid, cast in pairs(casts) do
        if now - cast.time > 10 then casts[guid] = nil end
    end
    return nextAt
end

function Dots.remove(unit)
    if isSecret(unit) or type(unit) ~= "string" then return end
    local key = unit == "target" and unit or "plate:" .. unit
    targets[key], recentHits[key] = nil, nil
end

function Dots.reset()
    targets, casts, recentHits = {}, {}, {}
end
