local _, ns = ...
local Scoring = {}
ns.Scoring = Scoring

Scoring.specs = { "Balance", "Feral Cat", "Feral Bear" }
Scoring.icons = {
    Balance = "Interface\\Icons\\Spell_Nature_StarFall",
    ["Feral Cat"] = "Interface\\Icons\\Ability_Druid_CatForm",
    ["Feral Bear"] = "Interface\\Icons\\Ability_Racial_BearForm",
}

local tooltipSpecs = { balance = "Balance", feral = "Feral Cat", bear = "Feral Bear" }

function Scoring.tooltipLines(api)
    local lines = {}
    if not api or (api.version or 1) < 4 then return lines end
    for index, line in ipairs(api.GetSpecLines() or {}) do
        local spec = tooltipSpecs[line.spec]
        if spec and not lines[spec] then lines[spec] = { index = index, compare = line.compare } end
    end
    return lines
end

function Scoring.flbVerdict(api, line, link)
    if not line then return false end
    local gain, loading = api.GetGain(link, line.index, { carried = false })
    if loading or gain == nil then return false, gain, loading end
    return gain >= api.UPGRADE_GAIN, gain
end

local function itemValue(api, item, line, request)
    if not item.link then return nil, true end
    local eligible, loading = api.GetGain(item.link, line.index, { carried = false })
    local score
    if eligible ~= nil and not loading then
        score, loading = api.ScoreItem(item.link, item.hand == "off", line.index)
    end
    if loading then request(item.id) end
    return score, loading, eligible
end

function Scoring.flbOwned(api, lines, items, request)
    local cache, comparisons = {}, {}
    local function score(item, spec)
        local line = lines[spec]
        if not line then return -1 end
        if not item.link then return end
        local values = cache[spec]
        if not values then values = {}; cache[spec] = values end
        if not values[item.link] then
            local value, loading, gain = itemValue(api, item, line, request)
            values[item.link] = { score = value, loading = loading, gain = gain }
        end
        local value = values[item.link]
        if not value.loading then return value.score or -1 end
    end
    local function rank(item, spec, paired)
        local line = lines[spec]
        if line and (paired or line.compare == "bags" or line.compare == "bank") then
            local value = cache[spec] and cache[spec][item.link]
            return value and value.gain
        end
    end
    return ns.Rules.select(items, Scoring.specs, score, true, rank, comparisons), comparisons
end

function Scoring.ownedUpgrades(api, lines, owned, request)
    local baselines, results = {}, {}
    for spec in pairs(lines) do baselines[spec], results[spec] = {}, {} end
    return function(spec, item)
        local line = lines[spec]
        if not line then return false end
        local result = results[spec][item.link]
        if not result then
            local pool = owned[item.slot] or {}
            local baseline = baselines[spec][item.slot]
            if not baseline then
                local waiting = false
                local first, second, _, scores = ns.Rules.best(pool, spec, function(entry)
                    local score, loading = itemValue(api, entry, line, request)
                    waiting = waiting or loading
                    return score or 0
                end)
                baseline = {
                    score = (first and scores[first] or 0) + (second and scores[second] or 0),
                    scores = scores, waiting = waiting,
                }
                baselines[spec][item.slot] = baseline
            end
            local score, waiting = itemValue(api, item, line, request)
            result = { waiting = waiting or baseline.waiting }
            if score and not result.waiting then
                result.gain = ns.Rules.prospectiveGain(item, score, pool, baseline.scores, baseline.score)
            end
            results[spec][item.link] = result
        end
        return result.gain ~= nil and result.gain >= api.UPGRADE_GAIN, result.gain, result.waiting
    end
end

function Scoring.weaponSetup(api, lines, owned, identify, request)
    local pools, results = {}, {}
    local function value(line, link, hand)
        local id = identify(link)
        if not id then return nil, true end
        local gain, loading = api.GetGain(link, line.index, { carried = false })
        if loading then request(id) end
        if gain == nil or loading then return nil, loading end
        local score
        score, loading = api.ScoreItem(link, hand == "off", line.index)
        if loading then request(id) end
        return score, loading
    end
    for spec, line in pairs(lines) do
        local pool = {}
        pools[spec], results[spec] = pool, {}
        for _, item in ipairs(owned) do
            local score, loading = value(line, item.link, item.hand)
            if loading then pool.loading = true end
            if score and (not pool[item.hand] or score > pool[item.hand]) then pool[item.hand] = score end
        end
        pool.offBonus = math.max(0, pool.off or 0)
        pool.best = math.max(0, pool.two or 0, pool.main and pool.main + pool.offBonus or 0)
    end
    return function(spec, link, hand, carried)
        local pool = pools[spec]
        if not pool then return false end
        if pool.loading then return false, nil, true end
        local entry = results[spec][link]
        if not entry then
            local score, loading = value(lines[spec], link, hand)
            local total
            if score and not loading then
                if hand == "two" then total = score
                elseif hand == "main" then total = score + pool.offBonus
                elseif pool.main then total = pool.main + score end
            end
            entry = { gain = total and total - pool.best, loading = loading }
            results[spec][link] = entry
        end
        local gain = entry.gain
        if gain == nil then return false, nil, entry.loading end
        return gain >= api.UPGRADE_GAIN or carried and math.abs(gain) < 0.000001, gain
    end
end

local profiles = { Balance = "11:1", ["Feral Bear"] = "11:2" }
local cat = { ["3"] = 2.50, ["4"] = 2.20, ["31"] = 4.03, ["32"] = 2.25, ["36"] = 0.96, ["38"] = 1 }

local statKeys = {
    ITEM_MOD_AGILITY_SHORT = 3, ITEM_MOD_STRENGTH_SHORT = 4, ITEM_MOD_INTELLECT_SHORT = 5,
    ITEM_MOD_SPIRIT_SHORT = 6, ITEM_MOD_STAMINA_SHORT = 7, ITEM_MOD_DEFENSE_SKILL_RATING_SHORT = 12,
    ITEM_MOD_DODGE_RATING_SHORT = 13, ITEM_MOD_HIT_RATING_SHORT = 31, ITEM_MOD_CRIT_RATING_SHORT = 32,
    ITEM_MOD_HASTE_RATING_SHORT = 36, ITEM_MOD_EXPERTISE_RATING_SHORT = 37,
    ITEM_MOD_ATTACK_POWER_SHORT = 38, ITEM_MOD_FERAL_ATTACK_POWER_SHORT = 38,
    ITEM_MOD_HEALING_DONE_SHORT = 41, ITEM_MOD_MANA_REGENERATION_SHORT = 43,
    ITEM_MOD_EXTRA_ARMOR_SHORT = 50, ITEM_MOD_BONUS_ARMOR_SHORT = 50,
    ITEM_MOD_NATURE_DAMAGE_SHORT = 86, ITEM_MOD_ARCANE_DAMAGE_SHORT = 89,
    RESISTANCE0_NAME = "armor", ITEM_MOD_ARMOR_SHORT = "armor",
}

local indexed = {}
for _, profile in pairs(profiles) do
    for _, mode in ipairs({ "lvl", "pve", "pvp" }) do
        local key = profile .. ":" .. mode
        local index = {}
        for _, ladder in pairs(ns.gearLadder[key] or {}) do
            for i = 1, #ladder, 7 do
                local id = tonumber(ladder:sub(i, i + 3), 36)
                local score = tonumber(ladder:sub(i + 5, i + 6), 36)
                if not index[id] or score > index[id] then index[id] = score end
                local twin = ns.gearItems[id] and ns.gearItems[id][3]
                if twin and twin ~= 0 and (not index[twin] or score > index[twin]) then index[twin] = score end
            end
        end
        indexed[key] = index
    end
end

function Scoring.mode(level, savedMode)
    if savedMode == "lvl" or savedMode == "pve" or savedMode == "pvp" then return savedMode end
    return level < 60 and "lvl" or "pve"
end

local function weight(weights, stat)
    return weights[tostring(stat)] or 0
end

function Scoring.liveSpellDamage(stats)
    if not stats then return 0 end
    return (stats.ITEM_MOD_SPELL_DAMAGE_DONE_SHORT or stats.ITEM_MOD_SPELL_DAMAGE_DONE or 0)
        + (stats.ITEM_MOD_SPELL_POWER_SHORT or stats.ITEM_MOD_SPELL_POWER or 0)
end

local function liveScore(stats, weights)
    local total = Scoring.liveSpellDamage(stats) * weight(weights, 42)
    for name, value in pairs(stats or {}) do
        local stat = statKeys[name]
        if stat then total = total + value * weight(weights, stat) end
    end
    return total
end

local function itemStats(id, weights)
    local row = ns.gear[id]
    if not row then return nil end
    local stats, armor = row:match("^[^;]*;[^;]*;[^;]*;[^;]*;([^;]*);[^;]*;([^;]*)")
    if not stats then return nil end
    local total, hasHit = (tonumber(armor) or 0) * (weights.armor or 0), false
    for stat, value in stats:gmatch("(%d+):(%-?%d+)") do
        total = total + tonumber(value) * weight(weights, stat)
        hasHit = hasHit or stat == "31"
    end
    return total, hasHit
end

local function extraStats(extra, weights, melee, hasHit)
    local total = 0
    for token in extra:gmatch("%S+") do
        local kind = token:sub(1, 1)
        if kind == "h" and not hasHit then
            total = total + (tonumber(token:sub(2)) or 0) * weight(weights, 31)
        elseif kind == "s" then
            for stat, value in token:gmatch("(%d+):([%d.]+)") do
                total = total + tonumber(value) * weight(weights, stat)
            end
        elseif kind == "p" then
            local stat, value, uses = token:match("^p(%d+):([%d.]+):(%a+)$")
            if uses and uses:find(melee and "[mp]" or "s") then
                total = total + tonumber(value) * weight(weights, stat)
            end
        end
    end
    return total
end

function Scoring.score(item, spec, mode)
    if item.missingSuffix then return end
    local profile = profiles[spec]
    local weights = profile and ns.gearWeights[profile][mode] or cat
    local listed = profile and indexed[profile .. ":" .. mode][item.id]
    local extra = ns.gfExtra[item.id]
    local exact, hasHit = itemStats(item.id, weights)
    local packed = exact ~= nil
    if not packed then
        if not listed and not item.live and not extra then return end
        exact = liveScore(item.live, weights)
        hasHit = item.live and item.live.ITEM_MOD_HIT_RATING_SHORT
    end
    if extra then exact = exact + extraStats(extra, weights, spec ~= "Balance", hasHit) end
    if listed and (not packed or math.abs(listed - exact) > 0.51) then exact = listed end
    if packed and item.live and item.base then
        exact = exact + liveScore(item.live, weights) - liveScore(item.base, weights)
    end
    return exact + (item.tooltipSpellDelta or 0) * weight(weights, 42)
end
