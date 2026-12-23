local ns, events, named, timers = {}, {}, {}, {}
local now, group, hasPet = 100, false, false
local function unexpected() error("Restricted combat value was used") end
local poison = { __index = unexpected, __tostring = unexpected, __eq = unexpected, __add = unexpected, __lt = unexpected }
local secret, amount = setmetatable({}, poison), setmetatable({}, poison)
local allowAmountClassification
issecretvalue = function(value)
    assert(allowAmountClassification or not rawequal(value, amount), "Combat Text must not inspect damage amounts")
    return rawequal(value, secret) or rawequal(value, amount)
end

local function noop() end
local viewportWidth, viewportHeight = 1000, 1000
local function offset(point, width, height)
    local x = point:find("LEFT") and -width / 2 or point:find("RIGHT") and width / 2 or 0
    local y = point:find("BOTTOM") and -height / 2 or point:find("TOP") and height / 2 or 0
    return x, y
end
local methods = {
    SetSize = function(self, width, height) self.width, self.height = width, height end,
    SetFrameStrata = noop, SetMovable = noop, RegisterForDrag = noop,
    SetClampedToScreen = function(self, value) self.clamped = value end,
    Raise = noop, SetShadowColor = noop, SetShadowOffset = noop,
    GetWidth = function(self) return self == UIParent and viewportWidth or self.width end,
    GetHeight = function(self) return self == UIParent and viewportHeight or self.height end,
    GetLeft = function() return 0 end,
    GetBottom = function() return 0 end,
    GetCenter = function(self)
        if self == UIParent then return viewportWidth / 2, viewportHeight / 2 end
        local point, parent, relativePoint, x, y = self:GetPoint()
        local px, py = parent:GetCenter()
        local dx, dy = offset(relativePoint, parent:GetWidth(), parent:GetHeight())
        local ax, ay = offset(point, self:GetWidth(), self:GetHeight())
        return px + dx + x - ax, py + dy + y - ay
    end,
    SetTextColor = function(self, ...) self.color = { ... } end,
    SetFont = function(self, ...) self.font = { ... } end,
    GetFont = function(self) return table.unpack(self.font) end,
    GetStringWidth = function(self) return #self.text * self.font[2] * 0.56 end,
    GetStringHeight = function(self) return self.font[2] end,
    SetJustifyH = function(self, mode) self.justify = mode end,
    SetWordWrap = function(self, value) self.wrap = value end,
    SetAlpha = function(self, alpha) self.alpha = alpha end,
    Show = function(self) self.shown = true end,
    Hide = function(self) self.shown = false end,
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
        font:SetFont(STANDARD_TEXT_FONT, 12, "")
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
STANDARD_TEXT_FONT = "Fonts/FRIZQT__.TTF"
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
    if id == 2912 or id == 8949 then return "Feu stellaire" end
    if id == 5176 or id == 5180 then return "Wrath" end
    if id == 5570 or id == 24974 then return "Insect Swarm" end
    if id == 8921 or id == 8928 then return "Moonfire" end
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
    local frame = named.BlipKitCombatTextAnchor
    if frame and frame.shown and frame.scripts.OnUpdate then frame.scripts.OnUpdate(frame, elapsed) end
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
local function visibleLines(hurricane)
    local found = {}
    for i, font in ipairs(anchor() and anchor().fonts or {}) do
        if i > 1 and font.shown and (font.text:match("^Hurricane") ~= nil) == hurricane then
            found[#found + 1] = font
        end
    end
    table.sort(found, function(a, b) return a.point[5] < b.point[5] end)
    return found
end
local function result()
    local font = visibleLines(false)[1]
    return font and font.text or ""
end
local function count()
    local font = visibleLines(true)[1]
    return font and font.text or ""
end

BlipKitDB = { modules = { combattext = { position = { point = "CENTER", relativePoint = "CENTER", x = 0, y = 260 } } } }
local euiFont = "Interface\\AddOns\\EllesmereUI\\media\\fonts\\EUI Highway.ttf"
EllesmereUI = { GetFontPath = function() return euiFont end }
assert(loadfile("BlipKit/Core.lua"))("BlipKit", ns)
assert(loadfile("BlipKit/CombatText.lua"))("BlipKit", ns)
event("ADDON_LOADED", "BlipKit")
event("PLAYER_LOGIN")
event("PLAYER_ENTERING_WORLD")
local settings = BlipKitDB.modules.combattext
assert(settings.enabled and settings.locked and not ns.CombatText.IsAnchorUnlocked() and not anchor())
assert(settings.rightLane and settings.position == nil and settings.fontSize == 24, "Migrate the old point once")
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
    assert(result() == label and anchor().shown and not anchor().mouse and not anchor().fonts[1].shown, action)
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
advance(2)
event("UNIT_SPELLCAST_SENT", "player", "A", "Moonfire", 8921)
hit("nameplate1", "IMMUNE", 1)
event("UNIT_SPELLCAST_SUCCEEDED", "player", "Moonfire", 8921)
hit("target", "IMMUNE", 1)
advance(0.1)
assert(result() == "IMMUNE" and #visibleLines(false) == 1, "Grouped Moonfire reports an instant immune once")
advance(2)
cast("Moonfire-late", 8921)
advance(0.6)
hit("target", "IMMUNE", 64)
advance(0.1)
assert(result() == "", "Moonfire's instant cast window must not claim later group hits")
for action, label in pairs({ RESIST = "RESISTED", IMMUNE = "IMMUNE", MISS = "MISSED" }) do
    event("UNIT_SPELLCAST_SENT", "player", "A", "Starfire-" .. action, 8949)
    advance(3)
    hit("target", action, 64)
    advance(0.1)
    assert(result() == "", "An unfinished Starfire is not a match")
    event("UNIT_SPELLCAST_SUCCEEDED", "player", "Starfire-" .. action, 8949)
    units.target = "B"
    event("PLAYER_TARGET_CHANGED")
    advance(0.9)
    hit("target", action, 64)
    hit("nameplate1", action, 8)
    advance(0.1)
    assert(result() == "", "Starfire must match the cast target and not a different readable school")
    hit("nameplate1", action, action == "IMMUNE" and 1 or 64)
    advance(0.1)
    assert(result() == label, "Grouped Starfire reports " .. label .. " after travel and a target switch")
    units.target = "A"
    event("PLAYER_TARGET_CHANGED")
    advance(2)
end
print("Combat Text grouped casts: instant Moonfire immune and delayed Starfire immune/resist/miss passed")
group, hasPet = false, true
advance(2)
swing()
hit("target", "MISS", 1)
advance(0.1)
assert(result() == "", "Pet attacks cannot be separated")
hasPet = false
print("Combat Text results: ten outcomes, melee/ranged/spell correlation, aliases, and ambiguous hits passed")

local function recordedHit(action, school)
    hit("nameplate1", action, school)
    hit("target", action, school)
    hit("softenemy", action, school)
end

for _, grouped in ipairs({ false, true }) do
    group = grouped
    event("PLAYER_ENTERING_WORLD")
    now = 604.928
    units.target, units.focus, units.nameplate1, units.softenemy = "Mana Remnant", "Mana Remnant", "Mana Remnant", "Mana Remnant"
    event("UNIT_SPELLCAST_SENT", "player", "Mana Remnant", "trace-wrath", 5180)
    now = 605.408
    event("UNIT_SPELLCAST_SUCCEEDED", "player", "trace-wrath", 5180)
    now = 606.241
    cast("trace-swarm", 24974, "Mana Remnant")
    recordedHit("IMMUNE", 1)
    advance(0.05)
    assert(#visibleLines(false) == 1 and result() == "IMMUNE", "Same-frame Insect Swarm beats pending Wrath")
    now = 606.974
    recordedHit("IMMUNE", 1)
    advance(0.05)
    assert(#visibleLines(false) == 2, "Wrath's delayed immune remains independently attributable")
    now = 607.782
    cast("trace-moonfire", 8928, "Mana Remnant")
    recordedHit("WOUND", 64)
    advance(0.05)
    assert(#visibleLines(false) == 2, "The recorded Moonfire landed; don't invent a miss")
    advance(2)
    cast("immune-moonfire", 8928, "Mana Remnant")
    recordedHit("IMMUNE", 1)
    advance(0.05)
    assert(result() == "IMMUNE", "Moonfire immune without overlapping attacks")
    advance(2)
    event("UNIT_SPELLCAST_SENT", "player", secret, secret, 8928)
    event("UNIT_SPELLCAST_SUCCEEDED", "player", secret, 8928)
    recordedHit("IMMUNE", 1)
    advance(0.05)
    assert(result() == "IMMUNE", "Same-frame Moonfire on an unchanged hostile target with restricted identity")
    advance(2)
end
group = false
units.target, units.focus, units.nameplate1, units.softenemy = "A", "A", "A", "A"
event("PLAYER_ENTERING_WORLD")
print("Combat Text trace: recorded Insect Swarm/Wrath immunes and Moonfire wound, plus synthetic Moonfire immunes, solo and grouped")

local chat, originalPrint = {}, print
print = function(...) chat[#chat + 1] = table.concat({ ... }, " ") end
SlashCmdList.BLIPKIT("ct debug")
assert(settings.debug)
allowAmountClassification = true
cast("debug-moonfire", 8921)
recordedHit("IMMUNE", 1)
advance(0.1)
hit("target", "MISS", 1)
advance(0.1)
local trace = table.concat(chat, "\n")
assert(trace:find("UNIT_SPELLCAST_SENT Moonfire target=A", 1, true))
assert(trace:find("UNIT_SPELLCAST_SUCCEEDED Moonfire target=A", 1, true))
assert(trace:find("flags=<secret> amount=<secret>", 1, true))
assert(trace:find("shown target IMMUNE matched player cast", 1, true))
assert(trace:find("suppressed target MISS", 1, true))
SlashCmdList.BLIPKIT("ct debug")
assert(not settings.debug)
allowAmountClassification = false
local chatCount = #chat
recordedHit("IMMUNE", 1)
advance(2)
assert(#chat == chatCount, "Debug off is silent")
print = originalPrint
print("Combat Text debug: slash toggle, safe event fields and attribution decisions passed")

local boss = "Baroness Anastari"
local lacerateImmune = "You Lacerate Immune Baroness Anastari. (Immune)"
Enum = { CombatLogMessageOrder = { Oldest = 0, Newest = 1 } }
local function log(line, order)
    event("COMBAT_LOG_MESSAGE", line, 1, 1, 1, order or Enum.CombatLogMessageOrder.Newest)
end
units.target, units.focus, units.nameplate1, units.softenemy, units.boss1 = boss, boss, boss, boss, boss
group = true
event("PLAYER_ENTERING_WORLD")
log(lacerateImmune, Enum.CombatLogMessageOrder.Oldest)
log("Their Lacerate was resisted by " .. boss .. ".")
log("Your Maul hit Immune Monster 344 Physical.")
assert(result() == "", "Replayed, unrelated and damage lines are not outgoing misses")
for i = 1, 2 do
    log(lacerateImmune)
    log("Your Maul hit Baroness Anastari 344 Physical.")
    log("Your Melee hit Baroness Anastari 223 Physical.")
    advance(0.15)
    assert(#visibleLines(false) == i and result() == "IMMUNE", "Both readable Lacerate results show in a group")
end
for _, entry in ipairs({
    { "Your Moonfire was resisted by " .. boss .. ".", "RESISTED" },
    { "Your Maul missed " .. boss .. ".", "MISSED" },
    { "Your Maul was dodged by " .. boss .. ".", "DODGED" },
    { "Your Maul was parried by " .. boss .. ".", "PARRIED" },
}) do
    log(entry[1])
    assert(result() == entry[2])
end
event("PLAYER_ENTERING_WORLD")
for i = 1, 2 do
    cast("maul-" .. i, 6807, boss)
    swing()
    event("UNIT_SPELLCAST_SENT", "player", secret, "lacerate-" .. i, 1328616)
    event("UNIT_SPELLCAST_SUCCEEDED", "player", "lacerate-" .. i, 1328616)
    log(i == 1 and secret or "|Ky28|k")
    hit("target", "WOUND", 1)
    recordedHit("IMMUNE", 1)
    advance(0.1)
    assert(#visibleLines(false) == i and result() == "IMMUNE", "Protected log needs the Lacerate instant fallback")
    advance(0.2)
end
for _, logFirst in ipairs({ true, false }) do
    event("PLAYER_ENTERING_WORLD")
    cast("boss-lacerate", 1328616, boss)
    if logFirst then log(lacerateImmune) end
    hit("boss1", "IMMUNE", 1)
    advance(0.065)
    assert(result() == "IMMUNE", "A readable boss alias can match the enemy cast target")
    if not logFirst then log(lacerateImmune) end
    assert(#visibleLines(false) == 1, "A result from both sources displays only once")
end
units.target, units.focus, units.nameplate1, units.softenemy, units.boss1 = "A", "A", "A", "A", nil
group = false
event("PLAYER_ENTERING_WORLD")
print("Combat Text Lacerate: grouped readable and protected results, Maul/melee overlap, and cross-source dedupe passed")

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
local firstCount, immune = visibleLines(true)[1], visibleLines(false)[1]
assert(firstCount.font[2] == 26 and firstCount.font[3] == "THICKOUTLINE" and immune.font[2] == 24)
assert(firstCount.font[1] == euiFont and immune.font[1] == euiFont, "Combat Text uses EllesmereUI's global font")
local handleFont = anchor().fonts[1].font
assert(handleFont[1] == euiFont and handleFont[2] == 12 and handleFont[3] == "",
    "The drag handle uses the same face while preserving its template size and flags")
assert(firstCount.color[1] ~= immune.color[1])
local initialY = firstCount.point[5]
advance(0.75)
assert(firstCount.point[5] > initialY, "Combat text scrolls upward")
hit("nameplate3", "WOUND", 8)
event("UNIT_SPELLCAST_CHANNEL_STOP", "party1")
hit("nameplate2", "WOUND", 8)
event("UNIT_SPELLCAST_CHANNEL_STOP", "player")
hit("nameplate4", "WOUND", 8)
advance(0.25)
assert(count() == "Hurricane ~2", "A finished tick flushes, but later hits must be ignored")
local counts = visibleLines(true)
assert(#counts == 2 and counts[2] == firstCount and counts[2].point[5] - counts[1].point[5] >= 26,
    "Two consecutive ticks remain readable at separate heights")
ns.CombatText.SetFontSize(29)
assert(settings.fontSize == 29 and counts[1].font[2] == 31 and counts[2].font[2] == 31
    and counts[2].point[5] - counts[1].point[5] >= 31, "Resize and reflow text already on screen")
advance(0.4)
assert(firstCount.shown and firstCount.alpha < 1 and firstCount.alpha > 0, "Older entries fade before removal")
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
EllesmereUI = nil

SlashCmdList.BLIPKIT("ct unlock")
local frame = anchor()
assert(frame.shown and frame.mouse and frame.fonts[1].shown and ns.CombatText.IsAnchorUnlocked())
assert(settings.locked, "Unlock is session-only")
assert(math.abs(frame.point[4] - 140) < 0.01 and frame.point[5] > 0, "Default lane is 64% across and above center")
frame.scripts.OnDragStart(frame)
assert(frame.moving)
frame:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 40, -80)
frame.scripts.OnDragStop(frame)
assert(not frame.moving and settings.position.point == "TOPLEFT" and settings.position.relativePoint == "TOPLEFT"
    and settings.position.x == 40 and settings.position.y == -80)
event("ADDON_LOADED", "BlipKit")
assert(settings.position.x == 40 and settings.fontSize == 29, "Later loads preserve the new position and font size")
assert(not ns.CombatText.IsAnchorUnlocked() and not frame.shown and not frame.mouse and not frame.fonts[1].shown,
    "Reload locks and hides the handle without losing its position")
SlashCmdList.BLIPKIT("ct unlock")
SlashCmdList.BLIPKIT("combattext lock")
assert(settings.locked and not frame.shown and not frame.mouse)
SlashCmdList.BLIPKIT("combattext reset")
assert(settings.position == nil and frame.point[1] == "CENTER")
assert(math.abs(frame.point[4] - 140) < 0.01 and frame.point[5] > 0)
print("Combat Text settings: enable/disable, lock/unlock, drag persistence, and reset passed")
print("Combat Text lane: right-side migration, outlined fonts, sizing, upward motion, spacing and fade passed")

local function reload(position, locked, edgeSafeLane)
    ns, events, named, timers = {}, {}, {}, {}
    BlipKitDB = { modules = { combattext = { rightLane = true, position = position, fontSize = 32,
        locked = locked, edgeSafeLane = edgeSafeLane } } }
    assert(loadfile("BlipKit/Core.lua"))("BlipKit", ns)
    assert(loadfile("BlipKit/CombatText.lua"))("BlipKit", ns)
    event("ADDON_LOADED", "BlipKit")
    event("PLAYER_LOGIN")
    event("PLAYER_ENTERING_WORLD")
    return BlipKitDB.modules.combattext
end

local savedPosition = { point = "CENTER", relativePoint = "CENTER", x = 100, y = 40 }
local legacy = reload(savedPosition, false, true)
assert(legacy.locked and legacy.position == savedPosition and not ns.CombatText.IsAnchorUnlocked() and not anchor(),
    "Legacy unlock must be discarded even when position migration already ran")
SlashCmdList.BLIPKIT("ct unlock")
assert(anchor().shown and anchor().fonts[1].shown and legacy.locked)
assert(reload(legacy.position, legacy.locked, legacy.edgeSafeLane).position == savedPosition)
assert(not anchor() and not ns.CombatText.IsAnchorUnlocked(), "A fresh Lua state stays locked after an explicit unlock")
print("Combat Text anchor: legacy unlock migrated; position persists but unlock does not")

for _, screen in ipairs({ { 1920, 1080, 1 }, { 1070, 1120, 0.8 } }) do
    local width, height, scale = table.unpack(screen)
    viewportWidth, viewportHeight = width / scale, height / scale
    local oldDefault = { point = "CENTER", relativePoint = "CENTER", x = viewportWidth * 0.23, y = -65 }
    local migrated = reload(oldDefault, false)
    assert(migrated.edgeSafeLane and migrated.position == nil and anchor().clamped, "Move the old saved default once")
    assert(migrated.locked and not anchor().shown and not anchor().mouse and not anchor().fonts[1].shown)
    assert(math.abs(anchor():GetCenter() / viewportWidth - 0.64) < 0.001)

    local clipped = { point = "CENTER", relativePoint = "RIGHT", x = -10, y = 30 }
    assert(reload(clipped).position == nil, "Migrate a saved anchor whose label would clip")
    local custom = { point = "TOPRIGHT", relativePoint = "TOPRIGHT", x = -54, y = -64 }
    assert(reload(custom).position == custom, "Keep a usable custom position")
    frame = anchor()
    frame:SetPoint("CENTER", UIParent, "RIGHT", -10, viewportHeight / 2 - 4)

    channel(16914)
    advance(1)
    for i = 11, 20 do
        local plate = "nameplate" .. i
        units[plate] = "Enemy " .. i
        hit(plate, "WOUND", 8)
    end
    hit("nameplate11", "IMMUNE", 1)
    hit("nameplate12", "RESIST", 8)
    hit("nameplate13", "MISS", 1)
    advance(0.25)
    assert(count() == "Hurricane ~10")
    assert(#visibleLines(false) == 3)
    for _, lines in ipairs({ visibleLines(true), visibleLines(false) }) do
        for _, line in ipairs(lines) do
            local point, relative, relativePoint, x, y = line:GetPoint()
            local half = line:GetStringWidth() / 2
            assert(point == "BOTTOM" and relative == UIParent and relativePoint == "BOTTOMLEFT")
            assert(line.justify == "CENTER" and line.wrap == false and line.width == nil)
            assert(x < frame:GetCenter() and (x - half) * scale >= 0 and (x + half) * scale < width)
            assert(y * scale >= 0 and (y + line:GetStringHeight()) * scale < height)
        end
    end
    print(("Combat Text viewport: full Hurricane ~10, immune, resist and miss fit at %dx%d (scale %g)"):format(width, height, scale))
end
