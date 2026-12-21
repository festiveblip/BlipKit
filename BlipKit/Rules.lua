local _, ns = ...
local Rules = {}
ns.Rules = Rules

local paired = { finger = true, trinket = true, hands = true }

local function compatible(first, second)
    if first == second then return false end
    if first.id == second.id and (first.unique or second.unique) then return false end
    return not (first.limit and first.limit == second.limit and
        math.min(first.limitMax or 1, second.limitMax or 1) < 2)
end

local function pairFits(a, b)
    if not compatible(a, b) then return false end
    if a.slot ~= "hands" then return true end
    return (a.hand == "main" and b.hand == "off") or (a.hand == "off" and b.hand == "main")
end

local function equippedCount(a, b)
    return (a and a.equipped and 1 or 0) + (b and b.equipped and 1 or 0)
end

local function choose(entries, scores, isPaired)
    local bestA, bestB, bestScore, bestEquipped = nil, nil, 0, 0
    local function consider(a, b, total)
        total = math.floor(total * 1000000 + 0.5) / 1000000
        local worn = equippedCount(a, b)
        if total > bestScore or (total == bestScore and worn > bestEquipped) then
            bestA, bestB, bestScore, bestEquipped = a, b, total, worn
        end
    end
    for i, a in ipairs(entries) do
        if a.hand ~= "off" then consider(a, nil, scores[a]) end
        if isPaired then
            for j = i + 1, #entries do
                local b = entries[j]
                if pairFits(a, b) then consider(a, b, scores[a] + scores[b]) end
            end
        end
    end
    return bestA, bestB
end

function Rules.best(pool, spec, score, excluded, rank)
    local entries, scores = {}, {}
    for _, item in ipairs(pool) do
        if item ~= excluded then
            local value = score(item, spec)
            if value == nil then return nil, nil, item end
            if value > 0 or value == 0 and item.equipped then
                entries[#entries + 1] = item
                scores[item] = value
            end
        end
    end
    local slot = pool[1] and pool[1].slot
    local isPaired = paired[slot]
    if rank and (slot == "finger" or slot == "trinket") then
        local first, second
        for _, item in ipairs(entries) do
            if item.equipped and rank(item, spec, true) == 0 then
                if not first then first = item else second = item; break end
            end
        end
        if first and second and pairFits(first, second) then
            -- FLB gives the better of the two replacement gains.
            for i = #entries, 1, -1 do
                local item = entries[i]
                local gain = not item.equipped and rank(item, spec, true)
                if gain and gain < 0 and pairFits(item, first) and pairFits(item, second) then
                    table.remove(entries, i)
                    scores[item] = nil
                end
            end
        end
    end
    if rank and not isPaired then
        local best, bestRank
        for _, item in ipairs(entries) do
            local value = rank(item, spec)
            if value ~= nil and (not best or value > bestRank or value == bestRank
                and (scores[item] > scores[best] or scores[item] == scores[best] and item.equipped and not best.equipped)) then
                best, bestRank = item, value
            end
        end
        if best then return best, nil, nil, scores end
    end
    local a, b = choose(entries, scores, isPaired)
    return a, b, nil, scores
end

function Rules.prospectiveGain(item, value, pool, scores, baseline)
    local total = value
    if paired[item.slot] then
        for _, owned in ipairs(pool) do
            if pairFits(item, owned) then total = math.max(total, value + (scores[owned] or 0)) end
        end
    end
    return total - baseline
end

function Rules.select(items, specs, score, includeEquipped, rank, comparisons)
    local marks, buckets = {}, {}
    for _, item in ipairs(items) do
        local pool = buckets[item.slot]
        if not pool then
            pool = {}
            buckets[item.slot] = pool
        end
        pool[#pool + 1] = item
    end
    local function mark(item, spec)
        if not item or (item.equipped and not includeEquipped) then return end
        local specsForItem = marks[item.key]
        if not specsForItem then
            specsForItem = {}
            marks[item.key] = specsForItem
        end
        specsForItem[#specsForItem + 1] = spec
    end
    for _, spec in ipairs(specs) do
        if comparisons then comparisons[spec] = {} end
        for slot, pool in pairs(buckets) do
            local a, b, pending, scores = Rules.best(pool, spec, score, nil, rank)
            if comparisons then comparisons[spec][slot] = { a, b, pending = pending, scores = scores } end
            mark(a, spec)
            mark(b, spec)
        end
    end
    return marks
end

function Rules.vendorValue(market, vendor)
    return type(market) == "number" and type(vendor) == "number"
        and vendor > 0 and market > 0 and market <= vendor * 1.10
end

function Rules.disenchantValue(destroy, market, vendor, bound)
    return type(destroy) == "number" and type(vendor) == "number" and vendor >= 0 and destroy > vendor
        and (bound == true or type(market) == "number" and market > 0 and destroy > market)
end
