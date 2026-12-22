local _, ns = ...
local id = "onyxia"
local spellID, spellName = 22888, "Rallying Cry of the Dragonslayer"
local fullDuration, fullTolerance, worldEntryGrace = 7200, 60, 3
local refreshThreshold = 90 * 60
local canAccess = ns.CanAccess
local enteredAt, lastExpiration

local function accessibleAura(aura)
    return canAccess(aura) and (not canaccesstable or canaccesstable(aura))
end

local function readableExpiration(value)
    if canAccess(value) and type(value) == "number" and value > 0 then return value end
end

local function buffExpiration()
    local api = C_UnitAuras
    local complete = true
    if api and api.GetPlayerAuraBySpellID then
        local ok, aura = pcall(api.GetPlayerAuraBySpellID, spellID)
        if ok and type(aura) == "table" then
            local expiration = accessibleAura(aura) and readableExpiration(aura.expirationTime)
            if expiration then return expiration end
            complete = false
        end
    end
    local getAura = api and api.GetAuraDataByIndex
    if not getAura and not UnitBuff then return end
    for index = 1, 255 do
        local name, spell, expiration
        if getAura then
            local aura = getAura("player", index, "HELPFUL")
            if type(aura) == "nil" then break end
            if accessibleAura(aura) then
                name, spell, expiration = aura.name, aura.spellId, aura.expirationTime
            else
                complete = false
            end
        else
            local buffName, _, _, _, _, expires, _, _, _, buffSpell = UnitBuff("player", index)
            name, spell, expiration = buffName, buffSpell, expires
            if type(name) == "nil" then break end
        end
        local nameReadable, spellReadable = canAccess(name), canAccess(spell)
        if (spellReadable and spell == spellID) or (nameReadable and name == spellName) then
            return readableExpiration(expiration)
        end
        if not nameReadable or not spellReadable then complete = false end
    end
    if complete then return false end
end

local function update(alert)
    local ok, expiration = pcall(buffExpiration)
    if not ok or expiration == nil then return end
    local previous = lastExpiration
    lastExpiration = expiration
    if not alert or not expiration or (previous and expiration <= previous) then return end
    local now = GetTime()
    local remaining = expiration - now
    if remaining < fullDuration - fullTolerance or remaining > fullDuration then return end
    local appliedAt = expiration - fullDuration
    if appliedAt <= enteredAt then return end
    local refreshed = previous and previous > appliedAt
    if refreshed and previous - appliedAt >= refreshThreshold then return end
    if not refreshed and now - enteredAt <= worldEntryGrace then return end
    if PlaySound then PlaySound(SOUNDKIT and SOUNDKIT.RAID_WARNING or 8959, "Master") end
    local warning = ChatTypeInfo and ChatTypeInfo.RAID_WARNING
    if RaidWarningFrame and warning then
        local message = spellName .. (refreshed and " refreshed!" or " gained!")
        if RaidWarningFrame.AddMessage then
            RaidWarningFrame:AddMessage(message, warning)
        elseif RaidNotice_AddMessage then
            RaidNotice_AddMessage(RaidWarningFrame, message, warning)
        end
    end
end

ns.OnEvent("PLAYER_ENTERING_WORLD", function()
    enteredAt, lastExpiration = GetTime(), nil
    if ns.IsEnabled(id) then update(false) end
end)

ns.OnEvent("PLAYER_LEAVING_WORLD", function()
    enteredAt = nil
end)

ns.OnEvent("UNIT_AURA", function(_, unit)
    if enteredAt and ns.IsEnabled(id) and canAccess(unit) and unit == "player" then update(true) end
end)

ns.RegisterModule(id, {
    name = "Onyxia Buff Alert",
    setEnabled = function(enabled)
        lastExpiration = nil
        if enabled and enteredAt then update(false) end
    end,
})
