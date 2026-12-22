local _, ns = ...
local id = "onyxia"
local spellID, spellName = 22888, "Rallying Cry of the Dragonslayer"
local canAccess = ns.CanAccess
local enteredWorld, hadBuff

local function hasBuff()
    local api = C_UnitAuras
    if api and api.GetPlayerAuraBySpellID then
        local ok, aura = pcall(api.GetPlayerAuraBySpellID, spellID)
        if ok and type(aura) == "table" then return true end
    end
    local getAura = api and api.GetAuraDataByIndex
    if not getAura and not UnitBuff then return end
    local complete = true
    for index = 1, 255 do
        local name, spell
        if getAura then
            local aura = getAura("player", index, "HELPFUL")
            if type(aura) == "nil" then break end
            if canAccess(aura) and (not canaccesstable or canaccesstable(aura)) then
                name, spell = aura.name, aura.spellId
            else
                complete = false
            end
        else
            local buffName, _, _, _, _, _, _, _, _, buffSpell = UnitBuff("player", index)
            name, spell = buffName, buffSpell
            if type(name) == "nil" then break end
        end
        local nameReadable, spellReadable = canAccess(name), canAccess(spell)
        if (spellReadable and spell == spellID) or (nameReadable and name == spellName) then return true end
        if not nameReadable or not spellReadable then complete = false end
    end
    if complete then return false end
end

local function update(alert)
    local ok, present = pcall(hasBuff)
    if not ok or present == nil then return end
    local gained = present and hadBuff == false
    hadBuff = present
    if not alert or not gained then return end
    if PlaySound then PlaySound(SOUNDKIT and SOUNDKIT.RAID_WARNING or 8959, "Master") end
    local warning = ChatTypeInfo and ChatTypeInfo.RAID_WARNING
    if RaidWarningFrame and warning then
        local message = spellName .. " gained!"
        if RaidWarningFrame.AddMessage then
            RaidWarningFrame:AddMessage(message, warning)
        elseif RaidNotice_AddMessage then
            RaidNotice_AddMessage(RaidWarningFrame, message, warning)
        end
    end
end

ns.OnEvent("PLAYER_ENTERING_WORLD", function(_, initialLogin, reloadingUI)
    if enteredWorld and not initialLogin and not reloadingUI then return end
    enteredWorld, hadBuff = true, nil
    if ns.IsEnabled(id) then update(false) end
end)

ns.OnEvent("UNIT_AURA", function(_, unit)
    if enteredWorld and ns.IsEnabled(id) and canAccess(unit) and unit == "player" then update(true) end
end)

ns.RegisterModule(id, {
    name = "Onyxia Buff Alert",
    setEnabled = function(enabled)
        hadBuff = nil
        if enabled and enteredWorld then update(false) end
    end,
})
