local ns, events, frames, named = {}, {}, {}, {}
local now, inCombat, sounds, scans, buffs = 100, false, 0, 0, {}
local noOp = function() end
local methods = {
    ClearAllPoints = noOp, SetHeight = noOp, SetWidth = noOp, SetFont = noOp,
    SetSize = function(self, width, height) self.width, self.height = width, height end,
    SetWordWrap = noOp, SetJustifyH = noOp, SetBackdrop = noOp, SetBackdropBorderColor = noOp,
    SetClampedToScreen = noOp, SetMovable = noOp, RegisterForDrag = noOp, SetColorTexture = noOp,
    SetAllPoints = noOp, SetVerticalScroll = noOp, SetScrollChild = noOp, SetHitRectInsets = noOp,
    SetAutoFocus = noOp, ClearFocus = noOp, StartMoving = noOp, StopMovingOrSizing = noOp,
    SetText = function(self, text) self.text = text end,
    GetText = function(self) return self.text or "" end,
    GetName = function(self) return self.name end,
    GetStringWidth = function(self) return #self.text * 6 end,
    SetTextColor = function(self, ...) self.color = { ... } end,
    Show = function(self) self.shown = true end,
    Hide = function(self) self.shown = false end,
    SetShown = function(self, shown) self.shown = shown end,
    IsShown = function(self) return self.shown end,
    SetFrameStrata = function(self, strata) self.strata = strata end,
    SetChecked = function(self, checked) self.checked = checked end,
    GetChecked = function(self) return self.checked end,
    SetAlpha = function(self, alpha) self.alpha = alpha end,
    SetScale = function(self, scale) self.scale = scale end,
    SetTexture = function(self, texture) self.texture = texture end,
    SetBlendMode = function(self, mode) self.blend = mode end,
    SetVertexColor = function(self, ...) self.tint = { ... } end,
    SetPoint = function(self, ...) self.point = { ... } end,
    GetPoint = function(self) return (table.unpack or unpack)(self.point) end,
    EnableMouse = function(self, enabled) self.mouse = enabled end,
    RegisterEvent = function(self, event) events[event] = self end,
    SetScript = function(self, script, callback) self.scripts[script] = callback end,
}
CreateFrame = function(kind, name, parent, template)
    local frame = setmetatable({
        kind = kind, name = name, parent = parent, template = template, shown = true, scripts = {},
    }, { __index = methods })
    frames[#frames + 1] = frame
    if name then named[name] = frame end
    return frame
end
methods.CreateTexture = function(self) return CreateFrame("Texture", nil, self) end
methods.CreateFontString = function(self, _, _, template) return CreateFrame("FontString", nil, self, template) end

UIParent = CreateFrame("Frame")
UISpecialFrames = {}
SlashCmdList = {}
C_Timer = { After = function(_, callback) callback() end }
C_AddOns = { GetAddOnMetadata = function() return "test" end }
C_Spell = { GetSpellInfo = function(id) return id == 98765 and { name = "Named Custom" } end }
GetTime = function() return now end
UnitAffectingCombat = function(unit) assert(unit == "player"); return inCombat end
PlaySound = function() sounds = sounds + 1 end
C_UnitAuras = { GetAuraDataByIndex = function(unit, index, filter)
    assert(unit == "player" and filter == "HELPFUL")
    if index == 1 then scans = scans + 1 end
    return buffs[index]
end }
BlipKitDB = nil

local function event(name, ...)
    local frame = assert(events[name], "Missing subscription: " .. name)
    frame.scripts.OnEvent(frame, name, ...)
end
local function aura(spellId, name, duration, applications)
    return { spellId = spellId, name = name, duration = duration, expirationTime = now + duration,
        applications = applications, icon = "buffIcon" }
end
local function find(kind, text, template)
    for _, frame in ipairs(frames) do
        if frame.kind == kind and (not text or frame.text == text) and (not template or frame.template == template)
            and frame:IsShown() then
            local shown, parent = true, frame.parent
            while parent do
                if not parent:IsShown() then shown = false; break end
                parent = parent.parent
            end
            if shown then return frame end
        end
    end
end
local function advance(seconds)
    now = now + seconds
    local anchor = named.BlipKitProcAlertsAnchor
    if anchor.scripts.OnUpdate then anchor.scripts.OnUpdate(anchor, seconds) end
end
local messages, report = {}, print
print = function(msg) messages[#messages + 1] = msg end
local function said(text) assert(messages[#messages]:find(text, 1, true), messages[#messages]) end

assert(loadfile("BlipKit/Core.lua"))("BlipKit", ns)
assert(loadfile("BlipKit/ProcAlerts.lua"))("BlipKit", ns)
local proc, cmd = ns.ProcAlerts, SlashCmdList.BLIPKIT
assert(proc.Countdown(13.8) == "14" and proc.Countdown(5) == "5" and proc.Countdown(3.4) == "3.4")
assert(proc.Countdown(nil) == "" and proc.Countdown(0) == "" and proc.Countdown(-1) == "")
assert(proc.Matches({ name = "Original", ids = { 42 }, alias = "Alias" }, 42, nil))
assert(proc.Matches({ name = "Original", alias = "Alias" }, nil, "ALIAS"))
assert(not proc.Matches({ id = 42, name = "Original" }, 43, "Original"))
report("Proc Alerts rules: ID, case-insensitive name and alias matching; timed and empty countdowns")

event("ADDON_LOADED", "BlipKit")
event("PLAYER_LOGIN")
event("PLAYER_ENTERING_WORLD")
local settings = BlipKitDB.modules.procs
assert(settings.enabled and settings.locked and settings.position.y == 140)
assert(settings.scale == 1 and settings.alpha == 1 and settings.showCountdown and settings.showLabel)
assert(not settings.playSound and not settings.combatOnly)
assert(not named.BlipKitProcAlertsAnchor, "No frame needed for an empty, locked watch")
cmd("modules")
said("Proc Alerts (procs): enabled")
cmd("status")
said("Proc Alerts: enabled (5 watched)")

buffs = { aura(16870, "Localized Clearcasting", 14, 3), aura(nil, "nAtUrE's GrAcE", 0),
    aura(nil, "PREDATORY STRIKES", 8), aura(17941, "Localized Shadow Trance", 10), aura(6150, "Quick Shots", 12) }
local before = scans
event("UNIT_AURA", "target")
assert(scans == before)
event("UNIT_AURA", "player")
local anchor = assert(named.BlipKitProcAlertsAnchor)
assert(anchor:IsShown() and not anchor.mouse)
assert(find("FontString", "14", "NumberFontNormalLarge") and find("FontString", "3", "NumberFontNormal"))
for _, buff in ipairs(buffs) do assert(find("FontString", buff.name), buff.name) end
local firstArc = assert(find("FontString", "Localized Clearcasting")).parent
local secondArc = assert(find("FontString", "nAtUrE's GrAcE")).parent
assert(firstArc.arc.texture == 450914 and firstArc.arc.blend == "ADD" and firstArc.arc.tint[3] == 1)
assert(firstArc.timer.point[2] == firstArc.arc and firstArc.point[2] == anchor
    and secondArc.point[5] == firstArc.point[5] - firstArc.height, "countdown is centered and arcs don't overlap")
local alpha = firstArc.arc.alpha
assert(find("FontString", "nAtUrE's GrAcE").parent.timer.text == "", "An untimed buff has no countdown")
advance(11.2)
assert(firstArc.arc.alpha ~= alpha, "the arc pulses over time")
local timer = assert(find("FontString", "2.8", "NumberFontNormalLarge"))
assert(timer.color[2] == 0.65)
advance(2)
assert(timer.text == "0.8" and timer.color[2] == 0.25)
advance(1)
assert(not find("FontString", "Localized Clearcasting") and anchor:IsShown())
buffs = {}
event("UNIT_AURA", "player")
assert(not anchor:IsShown())
for _, id in ipairs({ 12536, 16246 }) do
    buffs = { aura(id, "Localized", 10) }
    event("UNIT_AURA", "player")
    assert(find("FontString", "Localized"), id)
end
buffs = { aura(nil, "CLEARCASTING", 10) }
event("UNIT_AURA", "player")
assert(find("FontString", "CLEARCASTING"))
report("Proc Alerts runtime: player-only aura events, all presets, stacks, timed colors, untimed buffs and expiry")

cmd("procs add")
said("Usage: /bk procs add")
cmd("procs add -5")
said("Enter a positive spell ID")
cmd("procs add 12536")
said("Clearcasting preset")
cmd("procs add 98765")
assert(settings.procs["id:98765"].name == "Named Custom")
cmd("proc add Arcane Spark")
cmd("procs add arcane spark")
said("Already watching")
buffs = { aura(98765, "Other Name", 5), aura(99, "ARCANE SPARK", 5) }
event("UNIT_AURA", "player")
assert(find("FontString", "Other Name") and find("FontString", "ARCANE SPARK"))
cmd("procs remove Unknown")
said("No custom proc")
cmd("procs remove 98765")
cmd("procs remove ARCHANE SPARK")
said("No custom proc")
cmd("procs remove ARCANE SPARK")
assert(not anchor:IsShown() and not settings.procs["id:98765"] and not settings.procs["name:arcane spark"])

cmd("procs")
assert(named.BlipKitProcAlerts:IsShown())
local test = assert(find("Button", "Test Preview"))
test.scripts.OnClick()
assert(anchor.strata == "FULLSCREEN_DIALOG" and find("FontString", "6", "NumberFontNormalLarge"))
advance(6.1)
assert(not anchor:IsShown())
local window = named.BlipKitProcAlerts
local function clickToggle(parent, index, checked)
    for _, frame in ipairs(frames) do
        if frame.parent == parent and frame.kind == "CheckButton" then
            index = index - 1
            if index == 0 then
                frame:SetChecked(checked)
                frame.scripts.OnClick(frame)
                return
            end
        end
    end
    error("Missing checkbox")
end
clickToggle(window, 3, true)
clickToggle(window, 4, true)
assert(settings.playSound and settings.combatOnly)
buffs = { aura(12536, "Clearcasting", 9) }
event("UNIT_AURA", "player")
assert(sounds == 0 and not anchor:IsShown())
inCombat = true
event("PLAYER_REGEN_DISABLED")
assert(sounds == 0 and anchor:IsShown(), "Entering combat does not make an existing buff a new proc")
local row = assert(find("FontString", "Clearcasting", "GameFontHighlightSmall")).parent
clickToggle(row, 2, false)
assert(not settings.procs.clearcasting.countdown and not find("FontString", "9", "NumberFontNormalLarge"))
buffs = {}
event("UNIT_AURA", "player")
buffs = { aura(12536, "Clearcasting", 9) }
event("UNIT_AURA", "player")
assert(sounds == 1 and anchor:IsShown())
buffs = { aura(12536, "Clearcasting", 12) }
event("UNIT_AURA", "player")
assert(sounds == 1, "Extending an active proc does not replay sound")
clickToggle(row, 3, false)
buffs = {}
event("UNIT_AURA", "player")
buffs = { aura(12536, "Clearcasting", 9) }
event("UNIT_AURA", "player")
assert(sounds == 1, "Disabling sound for the proc suppresses its next activation")
clickToggle(row, 1, false)
assert(not anchor:IsShown())
clickToggle(row, 1, true)
assert(anchor:IsShown() and sounds == 1)
inCombat = false
event("PLAYER_REGEN_ENABLED")
assert(not anchor:IsShown())
cmd("proc test")
assert(anchor:IsShown(), "Preview works outside combat")
cmd("procs disable")
said("Usage: /bk procs")
cmd("disable procs")
assert(not settings.enabled and not window:IsShown() and not anchor:IsShown())
before = scans
event("UNIT_AURA", "player")
assert(scans == before)
cmd("procs test")
said("Proc Alerts is disabled")
cmd("enable procs")
assert(settings.enabled and not anchor:IsShown())

cmd("procs unlock")
assert(anchor:IsShown() and anchor.mouse)
anchor:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", -80, -90)
anchor.scripts.OnDragStop(anchor)
assert(settings.position.point == "TOPRIGHT" and settings.position.x == -80 and settings.position.y == -90)
cmd("procs lock")
assert(settings.locked and not anchor.mouse and not anchor:IsShown())
cmd("procs add Test")
cmd("procs reset")
assert(settings.position.point == "CENTER" and settings.position.y == 140 and not settings.combatOnly)
assert(not settings.procs["name:test"] and settings.procs.clearcasting.countdown and not settings.playSound)
assert(anchor:IsShown() and find("FontString", "9", "NumberFontNormalLarge"))

C_UnitAuras = nil
UnitBuff = function(unit, index)
    assert(unit == "player")
    if index == 1 then return "Legacy Quick Shots", "legacyIcon", 2, nil, 7, now + 7, nil, nil, nil, 6150 end
end
event("PLAYER_ENTERING_WORLD")
assert(find("FontString", "Legacy Quick Shots") and find("FontString", "7", "NumberFontNormalLarge"))
report("Proc Alerts runtime: add/remove validation, options, sound transitions, combat gating, lock/save/reset and legacy buffs")

local secret = setmetatable({}, {
    __index = function() error("secret field access") end,
    __lt = function() error("secret comparison") end,
})
local secretTable = setmetatable({}, getmetatable(secret))
issecretvalue = function(value) return rawequal(value, secret) end
assert(not ns.CanAccess(secret) and ns.CanAccess(nil))
canaccessvalue = function(value) return not rawequal(value, secret) end
issecrettable = function(value) return rawequal(value, secretTable) end
assert(not ns.CanAccess(secret) and not ns.CanAccess(secretTable) and ns.CanAccess({}))

cmd("procs add 98765")
local reads = 0
C_UnitAuras = {
    GetAuraDataByIndex = function()
        reads = reads + 1
        error("Auras cannot be accessed when secret while tainted")
    end,
    GetPlayerAuraBySpellID = function(id)
        if id == 16870 then error("Unqueryable aura") end
        if id == 12536 then return aura(id, "Readable Clearcasting", 8) end
        if id == 98765 then return aura(id, "Readable Custom ID", 6, 3) end
    end,
    GetAuraDataBySpellName = function(unit, name, filter)
        assert(unit == "player" and filter == "HELPFUL")
        if name == "Predator's Swiftness" then error("Unqueryable aura") end
        if name == "Predatory Strikes" then return aura(nil, name, 4) end
    end,
}
event("UNIT_AURA", secret)
assert(reads == 1 and find("FontString", "Readable Clearcasting"), "secret unit still refreshes player procs")
inCombat = true
event("PLAYER_REGEN_DISABLED")
event("UNIT_AURA", "player")
assert(reads == 3 and find("FontString", "Readable Clearcasting") and find("FontString", "Readable Custom ID")
    and find("FontString", "Predatory Strikes"))
assert(find("FontString", "3", "NumberFontNormal") and find("FontString", "6", "NumberFontNormalLarge"))

C_UnitAuras.GetPlayerAuraBySpellID = function(id)
    if id == 16886 then return secretTable end
end
C_UnitAuras.GetAuraDataBySpellName = function(_, name)
    if name == "Predatory Strikes" then return secret end
end
C_UnitAuras.GetAuraDataByIndex = function(_, index)
    if index == 1 then return secretTable end
    if index == 2 then
        return { spellId = 16870, name = secret, icon = secret, duration = secret,
            expirationTime = secret, applications = secret }
    end
    if index == 3 then return { spellId = secret, name = secret } end
    if index == 4 then return aura(17941, "Readable Shadow Trance", 10) end
end
event("UNIT_AURA", "player")
local clearcasting = assert(find("FontString", "Clearcasting")).parent
assert(clearcasting.stack.text == "" and clearcasting.timer.text == "" and clearcasting.arc.texture == 450914)
assert(find("FontString", "Nature's Grace", "GameFontNormalSmall")
    and find("FontString", "Predator's Swiftness", "GameFontNormalSmall"),
    "exact ID and name hits can activate a proc without indexing secret AuraData")
advance(1)
assert(find("FontString", "Readable Shadow Trance") and not find("FontString", "Readable Custom ID"))

local indexed = aura(12536, "Indexed Clearcasting", 9, 4)
local partial = aura(17941, "Timed Shadow Trance", 3)
partial.duration = secret
local fallbackIDReads = 0
C_UnitAuras.GetPlayerAuraBySpellID = function(id)
    if id == 12536 then
        fallbackIDReads = fallbackIDReads + 1
        return { spellId = id }
    end
    if id == 98765 then return aura(id, "Fallback Custom ID", 6) end
end
C_UnitAuras.GetAuraDataByIndex = function(_, index)
    if index == 1 then return indexed end
    if index == 2 then return partial end
end
event("UNIT_AURA", "player")
local indexedCard = assert(find("FontString", "Indexed Clearcasting")).parent
assert(fallbackIDReads == 0 and indexedCard.timer.text == "9" and indexedCard.stack.text == "4"
    and indexedCard.arc.texture == 450914 and find("FontString", "Fallback Custom ID").parent.arc.texture == 450923,
    "fallback only fills procs missing from the index scan")
local timedCard = assert(find("FontString", "Timed Shadow Trance")).parent
assert(timedCard.timer.text == "3.0", "a readable expiry still counts down with secret duration")
advance(2)
assert(timedCard.timer.text == "1.0")
advance(1)
assert(not find("FontString", "Timed Shadow Trance") and find("FontString", "Indexed Clearcasting"),
    "the proc with secret duration expires on time")
event("UNIT_AURA", "player")
assert(not find("FontString", "Timed Shadow Trance"), "rescanning an expired proc does not revive it")

local flagged = aura(secret, secret, 4, secret)
issecrettable = function(value) return rawequal(value, secretTable) or rawequal(value, flagged) end
canaccesstable = function(value) return not rawequal(value, secret) and not rawequal(value, secretTable) end
C_UnitAuras.GetPlayerAuraBySpellID = function(id)
    if id == 16870 then return flagged end
end
C_UnitAuras.GetAuraDataByIndex = function(_, index) if index == 1 then return secretTable end end
event("UNIT_AURA", "player")
local partialCard = assert(find("FontString", "Clearcasting", "GameFontNormalSmall")).parent
assert(partialCard.timer.text == "4.0" and partialCard.stack.text == "",
    "indexable marked tables retain readable expiry even when their identity and stacks are secret")

C_UnitAuras.GetAuraDataByIndex = function() return nil end
C_UnitAuras.GetPlayerAuraBySpellID = nil
C_UnitAuras.GetAuraDataBySpellName = nil
event("UNIT_AURA", "player")
assert(not anchor:IsShown(), "empty scan clears restricted and readable cards")
C_UnitAuras = nil
UnitBuff = function() return secret end
event("UNIT_AURA", "player")
assert(not anchor:IsShown(), "secret legacy name does not produce an alert")
report("Proc Alerts runtime: restricted aura scans, ID and name fallback, secret fields, and empty results passed")

local direct = aura(135700, secret, 9, 2)
C_UnitAuras = {
    GetAuraDataByIndex = function() end,
    GetPlayerAuraBySpellID = function(id)
        if id == 135700 then return direct end
    end,
}
event("UNIT_AURA", "player")
local directCard = assert(find("FontString", "Clearcasting"),
    "a readable empty index must still query the Feral Clearcasting ID").parent
assert(directCard.timer.text == "9" and directCard.stack.text == "2")
local unrelated = aura(100, "Unrelated Buff", 12)
C_UnitAuras.GetAuraDataByIndex = function(_, index) if index == 1 then return unrelated end end
event("UNIT_AURA", "player")
assert(find("FontString", "Clearcasting"), "a populated, readable index can still omit the proc")
direct = nil
event("UNIT_AURA", "player")
assert(not anchor:IsShown())

local added = aura(135700, secret, 6, 3)
event("UNIT_AURA", "target", { addedAuras = { added } })
event("UNIT_AURA", "player", secretTable)
event("UNIT_AURA", "player", { addedAuras = secretTable })
assert(not anchor:IsShown(), "ignore other units and inaccessible delta tables")
event("UNIT_AURA", "player", { addedAuras = { secretTable, added } })
local addedCard = assert(find("FontString", "Clearcasting")).parent
assert(addedCard.timer.text == "6" and addedCard.stack.text == "3")
event("UNIT_AURA", "player", { addedAuras = {} })
assert(not anchor:IsShown())
report("Proc Alerts runtime: readable index gaps, Feral Clearcasting ID and secret-safe added aura deltas passed")

settings.playSound = true
local oldSounds = sounds
C_UnitAuras.GetAuraDataByIndex = function() end
event("SPELL_ACTIVATION_OVERLAY_SHOW", secret)
assert(not anchor:IsShown())
event("SPELL_ACTIVATION_OVERLAY_SHOW", 135700)
local overlayCard = assert(find("FontString", "Clearcasting")).parent
assert(overlayCard.timer.text == "" and overlayCard.stack.text == "" and sounds == oldSounds + 1)
C_UnitAuras.GetAuraDataByIndex = function() return secretTable end
event("UNIT_AURA", "player")
event("SPELL_ACTIVATION_OVERLAY_HIDE", secret)
event("SPELL_ACTIVATION_OVERLAY_HIDE", 12536)
assert(find("FontString", "Clearcasting") and sounds == oldSounds + 1)
local actual = aura(135700, secret, 4, 3)
C_UnitAuras.GetAuraDataByIndex = function(_, index) if index == 1 then return actual end end
event("UNIT_AURA", "player")
assert(overlayCard.timer.text == "4.0" and overlayCard.stack.text == "3" and sounds == oldSounds + 1)
advance(4)
assert(find("FontString", "Clearcasting") and overlayCard.timer.text == "" and overlayCard.stack.text == "")
event("SPELL_ACTIVATION_OVERLAY_HIDE", 135700)
assert(not anchor:IsShown(), "hiding the overlay clears the fallback after the readable aura expires")

local oldSpellInfo = C_Spell.GetSpellInfo
C_Spell.GetSpellInfo = function(id)
    if id == 167204 then return { name = "Clearcasting" } end
    if id == 167205 then return secretTable end
end
local oldLegacy = GetSpellInfo
GetSpellInfo = function(id) if id == 167205 then return "Predatory Strikes" end end
event("SPELL_ACTIVATION_OVERLAY_SHOW", 167204)
event("SPELL_ACTIVATION_OVERLAY_SHOW", 167205)
assert(find("FontString", "Clearcasting") and find("FontString", "Predator's Swiftness"))
event("SPELL_ACTIVATION_OVERLAY_HIDE")
assert(not anchor:IsShown())
C_Spell.GetSpellInfo, GetSpellInfo = oldSpellInfo, oldLegacy

event("SPELL_ACTIVATION_OVERLAY_SHOW", 135700)
cmd("disable procs")
event("SPELL_ACTIVATION_OVERLAY_SHOW", 135700)
cmd("enable procs")
assert(not anchor:IsShown())
event("SPELL_ACTIVATION_OVERLAY_SHOW", 135700)
cmd("procs reset")
assert(not anchor:IsShown())
canaccessvalue, issecretvalue, issecrettable, canaccesstable = nil, nil, nil, nil
report("Proc Alerts runtime: in-combat overlay fallback, readable aura priority, hide, disable and reset passed")
print = report
