local _, ns = ...

local function tableOrEmpty(value)
    return type(value) == "table" and value or {}
end

local function call(fn, ...)
    if type(fn) ~= "function" then return nil, "API unavailable" end
    local ok, value, reason = pcall(fn, ...)
    if ok then return value, reason end
    return nil, value
end

local function trace(log, label, value, reason)
    if log then log(label .. ": " .. tostring(value) .. (reason and (" (" .. tostring(reason) .. ")") or "")) end
end

local function playerKeys()
    if not (_G.UnitName and Enum.GameRule and _G.C_GameRules and _G.C_GameRules.IsGameRuleActive) then return end
    local name, surname = _G.UnitName("player")
    local faction = UnitFactionGroup("player")
    if not name or not faction then return end
    if surname then
        local constants = _G.Constants and _G.Constants.CharacterNameSeparatorConsts
        local separator = constants and constants.CHARACTERNAME_SURNAME_SEPARATOR or " "
        name = name .. separator .. surname
    end
    local rule, active = Enum.GameRule, _G.C_GameRules.IsGameRuleActive
    local realm = active(rule.HardcoreRuleset) and "Hardcore"
    if not realm then
        local rp, pvp = active(rule.RPRuleset), active(rule.PvPRuleset)
        realm = rp and (pvp and "Roleplay PvP" or "Roleplay") or (pvp and "PvP" or "Normal")
    end
    local factionRealm = faction .. " - " .. realm
    return name .. " - " .. factionRealm, factionRealm
end

local function setting(operations, operation, key, log)
    local seen = {}
    while true do
        local relationship = tableOrEmpty(operation.relationships)[key]
        trace(log, key .. " relationship", relationship)
        local target = operations[relationship]
        if type(target) ~= "table" then return operation[key] end
        if seen[target] then return end
        seen[operation], operation = true, target
    end
end

local function operationValue(api, operations, op, key, item, log)
    local expr = setting(operations, op, key, log)
    local value, reason
    if type(expr) == "string" then
        value, reason = call(api.GetCustomPriceValue, expr, item)
        -- The public price API suppresses zero, but Auctioning treats it differently from an invalid expression.
        if value == nil and call(api.GetCustomPriceValue, "(" .. expr .. ") + 1", item) == 1 then
            value, reason = 0, nil
        end
    end
    if log then trace(log, key .. " [" .. tostring(expr) .. "]", value, reason) end
    return type(value) == "number" and value >= 0 and value <= 50000 and value or nil
end

local function expiration(link, log)
    local api, tsm = TSM_API, _G.TradeSkillMasterDB
    if not api or type(tsm) ~= "table" or type(api.GetCustomPriceValue) ~= "function" then
        return nil, nil, "TSM API or settings unavailable"
    end
    local item, itemError = call(api.ToItemString, link)
    trace(log, "ToItemString", item, itemError)
    if type(item) ~= "string" then return nil, nil, "no TSM item string" end
    local path, pathError = call(api.GetGroupPathByItem, item)
    local baseGroup = path == nil and pathError == nil
    trace(log, "Group path", baseGroup and "Base Group" or path, pathError)
    local profile, profileError = call(api.GetActiveProfile)
    trace(log, "Active profile", profile, profileError)
    if baseGroup then path = "" end
    if type(path) ~= "string" then return nil, nil, "TSM group lookup failed" end
    if type(profile) ~= "string" then return nil, nil, "no active TSM profile" end

    local prefix = "p@" .. profile .. "@userData@"
    local group = tableOrEmpty(tableOrEmpty(tsm[prefix .. "groups"])[path])
    local names = tableOrEmpty(group.Auctioning)
    if log then trace(log, "Group Auctioning operations", table.concat(names, ", ")) end
    if not names[1] then return nil, nil, "no Auctioning operation" end
    if baseGroup then
        trace(log, "Items-table match", "not required for Base Group")
    else
        local items = tableOrEmpty(tsm[prefix .. "items"])
        if items[item] ~= path then
            local base = item:match("^i:%d+")
            if not base then return nil, nil, "no base item string" end
            local bonuses = tonumber(item:match("^i:%d+:[^:]*:(%d+):"))
            local level = bonuses and bonuses > 0 and call(api.GetCustomPriceValue, "ItemLevel", item)
            local levelItem = level and base .. "::i" .. level
            item = levelItem and items[levelItem] == path and levelItem or base
        end
        trace(log, "Items-table match", item, items[item])
        if items[item] ~= path then return nil, nil, "no matching saved group item" end
    end
    local operationKey = tsm["g@ @coreOptions@globalOperations"] and "g@ @userData@sharedOperations"
        or prefix .. "operations"
    local settings = tsm[operationKey]
    local operations = tableOrEmpty(tableOrEmpty(settings).Auctioning)
    trace(log, "Operation key", operationKey)
    local count, countError = call(api.GetCustomPriceValue, "NumExpires", item)
    trace(log, "NumExpires", count, countError)
    if not log and (type(count) ~= "number" or count <= 0) then return end
    local characterKey, factionRealm = playerKeys()
    trace(log, "Ignore character key", characterKey)
    if not characterKey then return nil, nil, "character or realm unavailable" end
    local highest, blocker
    for _, name in ipairs(names) do
        local op = operations[name]
        trace(log, "Operation", name)
        if type(op) ~= "table" then
            blocker = blocker or name .. ": missing settings"
        else
            local ignored = tableOrEmpty(op.ignorePlayer)[characterKey]
                or tableOrEmpty(op.ignoreFactionrealm)[factionRealm]
            trace(log, "Ignored", not not ignored)
            if log or not ignored then
                local cap = operationValue(api, operations, op, "postCap", item, log)
                if log or (cap and cap > 0) then
                    local limit = operationValue(api, operations, op, "maxExpires", item, log)
                    if ignored then
                        trace(log, "Operation result", "ignored")
                    elseif not cap or cap == 0 then
                        trace(log, "Operation result", "posting disabled or post cap invalid")
                    elseif not limit then
                        trace(log, "Operation result", "invalid Max Expires")
                    else
                        if limit == 0 then
                            blocker = blocker or name .. ": Max Expires disabled"
                        elseif type(count) ~= "number" or count < limit then
                            blocker = blocker or name .. ": below Max Expires or count unavailable"
                        else
                            highest = math.max(highest or 0, limit)
                            trace(log, "Operation result", "reached Max Expires")
                        end
                    end
                end
            end
        end
        if blocker and not log then return end
    end
    if blocker then return nil, nil, blocker end
    if highest then return count, highest end
    return nil, nil, "no enabled operation reached Max Expires"
end

function ns.TSMExpiration(link, log)
    local ok, count, limit, reason = pcall(expiration, link, log)
    if not ok then
        trace(log, "Result", "no watch", count)
        return
    end
    trace(log, "Result", count and ("watch (%d/%d)"):format(count, limit) or "no watch", reason)
    return count, limit
end
