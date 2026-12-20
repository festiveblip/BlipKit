local ns, events, named, timers = {}, {}, {}, {}
local now, group, hasPet = 100, false, false
local function unexpected() error("Restricted combat value was used") end
local poison = { __index = unexpected, __tostring = unexpected, __eq = unexpected, __add = unexpected, __lt = unexpected }
local secret, amount = setmetatable({}, poison), setmetatable({}, poison)
issecretvalue = function(value)
    assert(not rawequal(value, amount), "Combat Text must not inspect damage amounts")
    return rawequal(value, secret)
end

local function noop() end
local methods = {
    SetSize = noop, SetFrameStrata = noop, SetMovable = noop, SetClampedToScreen = noop, RegisterForDrag = noop,
    SetTextColor = noop, Raise = noop,
    RegisterEvent = function(self, name) events[name] = self end,
    SetScript = function(self, name, fn) self.scripts[name] = fn end,
    SetShown = function(self, value) self.shown = value end,
    EnableMouse = function(self, value) self.mouse = value end,
    SetPoint = function(self, ...) self.point = { ... } end,
    ClearAllPoints = function(self) self.point = nil end,
    GetPoint = function(self) return table.unpack(self.point) end,
    SetText = function(self, text) self.text = text end,
    GetText = function(self) return self.text end,
    StartMoving = function(self) self.moving = true end,
    StopMovingOrSizing = function(self) self.moving = false end,
    CreateFontString = function(self)
        local font = CreateFrame()
        self.fonts[#self.fonts + 1] = font
        return font
    end,
}
CreateFrame = function(_, name)
    local frame = setmetatable({ scripts = {}, fonts = {} }, { __index = methods })
    if name then named[name] = frame end
    return frame
end
UIParent, SlashCmdList = CreateFrame(), {}
C_Timer = { After = function(delay, callback)
    timers[#timers + 1] = { at = now + delay, run = callback }
end }
GetTime = function() return now end
IsInGroup = function() return group end
UnitExists = function(unit) return unit == "pet" and hasPet end
local units = { target = "A", focus = "A", softenemy = "A", nameplate1 = "A", nameplate2 = "B",
    nameplate3 = "C", nameplate4 = "D", nameplate5 = "A", nameplate6 = "hidden", nameplate7 = "friendly" }
UnitIsUnit = function(a, b)
    if a == "softenemy" or b == "softenemy" then return secret end
    return units[a] ~= nil and units[a] == units[b]
end
UnitGUID = function(unit) return units[unit] end
UnitName = function(unit) return units[unit] end
UnitCanAttack = function(_, unit)
    if units[unit] == "hidden" then return secret end
    return units[unit] ~= nil and units[unit] ~= "friendly"
end
C_Spell = { GetSpellName = function(id)
    if id == 16914 or id == 100200 then return "Ouragan" end
    return secret
end }
UnitChannelInfo = function() return secret, secret, secret, secret, secret end

local function event(name, ...)
    local frame = assert(events[name], name)
    frame.scripts.OnEvent(frame, name, ...)
end
local function advance(elapsed)
    local untilTime = now + elapsed
    while true do
        local nextTimer
        for i, timer in ipairs(timers) do
            if timer.at <= untilTime and (not nextTimer or timer.at < timers[nextTimer].at) then nextTimer = i end
        end
        if not nextTimer then break end
        local timer = table.remove(timers, nextTimer)
        now = timer.at
        timer.run()
    end
    now = untilTime
end
local function hit(unit, action, school)
    event("UNIT_COMBAT", unit, action, secret, amount, school)
end
local function swing(kind)
    event("PLAYER_SWING", secret, kind or 0)
end
local function cast(token, spell, target)
    event("UNIT_SPELLCAST_SENT", "player", target or "A", token, spell)
    event("UNIT_SPELLCAST_SUCCEEDED", "player", token, spell)
end
local function channel(spell)
    event("UNIT_SPELLCAST_CHANNEL_START", "player", secret, spell)
end
local function anchor()
    return named.BlipKitCombatTextAnchor
end
local function result()
    return anchor() and anchor().fonts[2].text or ""
end
local function count()
    return anchor() and anchor().fonts[3].text or ""
end

assert(loadfile("BlipKit/Core.lua"))("BlipKit", ns)
assert(loadfile("BlipKit/CombatText.lua"))("BlipKit", ns)
event("ADDON_LOADED", "BlipKit")
event("PLAYER_LOGIN")
event("PLAYER_ENTERING_WORLD")
local settings = BlipKitDB.modules.combattext
assert(settings.enabled and settings.locked and not anchor())
hit("target", "MISS", 1)
hit("player", "IMMUNE", 1)
hit(secret, secret, secret)
advance(0.1)
assert(not anchor(), "Unattributed results must not be shown")

for action, label in pairs({
    IMMUNE = "IMMUNE", RESIST = "RESISTED", MISS = "MISSED", DODGE = "DODGED", PARRY = "PARRIED",
    BLOCK = "BLOCKED", EVADE = "EVADED", DEFLECT = "DEFLECTED", REFLECT = "REFLECTED", ABSORB = "ABSORBED",
}) do
    swing()
    hit("target", action, 1)
    hit("focus", action, 1)
    hit("softenemy", action, 1)
    hit("nameplate1", action, 1)
    advance(0.1)
    assert(result() == label and anchor().shown and not anchor().mouse, action)
    advance(2)
    assert(result() == "" and not anchor().shown, "Locked text should time out and hide")
end

swing()
hit("nameplate2", "DODGE", 1)
hit("target", "WOUND", 1)
advance(0.1)
hit("target", "DODGE", 1)
advance(0.1)
assert(result() == "", "Another enemy's miss or a spent swing must not be shown")
advance(2)
swing(2)
advance(0.9)
hit("target", "DEFLECT", 64)
advance(0.1)
assert(result() == "DEFLECTED", "Ranged swings have time to land")
advance(2)

cast("Spell-1", 5180)
advance(1.4)
hit("nameplate1", "RESIST", 8)
advance(0.1)
assert(result() == "RESISTED", "A spell can miss as its projectile arrives")
advance(2)
cast("Wrong-target", 5180, "B")
hit("target", "IMMUNE", 8)
advance(0.1)
assert(result() == "", "A cast on a different target is not evidence")
cast("Two-attacks", 5180)
swing()
hit("target", "IMMUNE", 1)
advance(0.1)
assert(result() == "", "Overlapping attack windows are ambiguous")
advance(2)
swing()
event("PLAYER_TARGET_CHANGED")
hit("target", "MISS", 1)
advance(0.1)
assert(result() == "", "A new target does not inherit the previous target's swings")
group = true
swing()
hit("target", "MISS", 1)
advance(0.1)
assert(result() == "", "Party members' attacks cannot be separated")
group, hasPet = false, true
advance(2)
swing()
hit("target", "MISS", 1)
advance(0.1)
assert(result() == "", "Pet attacks cannot be separated")
hasPet = false
print("Combat Text results: ten outcomes, melee/ranged/spell correlation, aliases, and ambiguous hits passed")

channel(secret)
hit("nameplate1", "WOUND", 8)
advance(0.25)
assert(count() == "", "A hidden channel ID cannot be matched")
channel(100200)
advance(1)
hit("target", "WOUND", 8)
hit("focus", "WOUND", 8)
hit("softenemy", "WOUND", 8)
hit("nameplate1", "WOUND", 8)
hit("nameplate1", "WOUND", 8)
hit("nameplate5", "WOUND", 8)
hit("nameplate2", "WOUND", secret)
hit("nameplate3", "WOUND", 64)
hit("nameplate4", "IMMUNE", 1)
hit("nameplate6", "WOUND", 8)
hit("nameplate7", "WOUND", 8)
advance(0.25)
assert(count() == "Hurricane ~2" and result() == "IMMUNE", "One tick counts only distinct readable or hidden-school wounds")
advance(0.75)
hit("nameplate3", "WOUND", 8)
event("UNIT_SPELLCAST_CHANNEL_STOP", "party1")
hit("nameplate2", "WOUND", 8)
event("UNIT_SPELLCAST_CHANNEL_STOP", "player")
hit("nameplate4", "WOUND", 8)
advance(0.25)
assert(count() == "Hurricane ~2", "A finished tick flushes, but later hits must be ignored")
advance(2)
assert(count() == "" and result() == "")
channel(17402)
advance(1)
hit("nameplate3", "WOUND", 8)
advance(0.25)
assert(count() == "Hurricane ~1", "A later channel starts a fresh count")
advance(0.75)
hit("nameplate1", "WOUND", 8)
ns.SetModuleEnabled("combattext", false)
advance(0.25)
assert(not anchor().shown and count() == "", "Disabling clears text and cancels queued updates")
ns.SetModuleEnabled("combattext", true)
hit("nameplate1", "WOUND", 8)
advance(0.25)
assert(count() == "", "Re-enabling does not revive the old channel")
print("Combat Text Hurricane: localized/rank matching, per-tick visible counts, secret fields, and stop/disable passed")

SlashCmdList.BLIPKIT("combattext unlock")
local frame = anchor()
assert(frame.shown and frame.mouse and frame.fonts[1].shown and not settings.locked)
frame.scripts.OnDragStart(frame)
assert(frame.moving)
frame:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 40, -80)
frame.scripts.OnDragStop(frame)
assert(not frame.moving and settings.position.point == "TOPLEFT" and settings.position.relativePoint == "TOPLEFT"
    and settings.position.x == 40 and settings.position.y == -80)
SlashCmdList.BLIPKIT("combattext lock")
assert(settings.locked and not frame.shown and not frame.mouse)
SlashCmdList.BLIPKIT("combattext reset")
assert(settings.position == nil and frame.point[1] == "CENTER")
print("Combat Text settings: enable/disable, lock/unlock, drag persistence, and reset passed")
