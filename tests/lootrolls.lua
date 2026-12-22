local ns, eventHandler = {}
local items, groupSize, now = {}, 5, 100
local secret = {}
local function noop() end

CreateFrame = function(_, _, parent)
    if not parent then
        return { RegisterEvent = noop, SetScript = function(_, _, handler) eventHandler = handler end }
    end
    local counter = {
        SetPoint = noop, SetHeight = noop, SetJustifyH = noop,
        GetWidth = function() return 277 end,
        Show = function(self) self.shown = true end,
        Hide = function(self) self.shown = false end,
        CreateTexture = function() return { SetAllPoints = noop, SetColorTexture = noop } end,
        CreateFontString = function(self)
            return {
                SetPoint = noop, SetJustifyH = noop,
                SetFont = function(_, font, size, flags) self.font, self.size, self.flags = font, size, flags end,
                GetUnboundedStringWidth = function() return self.measuredWidth or 0 end,
                SetText = function(_, text)
                    self.coloredLabel = text
                    self.label = text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
                end,
            }
        end,
    }
    assert(not parent.counter, "Reuse the same counter when a frame is assigned another roll")
    parent.counter = counter
    return counter
end

local function frame()
    local scripts = {}
    return {
        IsVisible = function(self) return self.shown end,
        HookScript = function(_, script, callback)
            assert(not scripts[script])
            scripts[script] = callback
        end,
        showRoll = function(self, rollID)
            self.rollID, self.shown = rollID, true
            scripts.OnShow(self)
        end,
        hideRoll = function(self)
            self.shown = false
            scripts.OnHide(self)
        end,
    }
end

local function event(name, ...)
    eventHandler(nil, name, ...)
end

GroupLootFrame1, GroupLootFrame2 = frame(), frame()
SlashCmdList, C_Timer = {}, { After = noop }
GetNumGroupMembers = function() return groupSize end
GetLootRollItemLink = function(rollID) return items[rollID] end
issecretvalue = function(value) return rawequal(value, secret) end
NEED, GREED, PASS, TRANSMOGRIFICATION, ROLL_DISENCHANT = "Need", "Greed", "Pass", "Transmogrification", "Disenchant"
STANDARD_TEXT_FONT = "Fonts\\FRIZQT__.TTF"
LOOT_ROLL_NEED = "|HlootHistory:%d|h[Loot]|h: %s has selected Need for: %s"
LOOT_ROLL_GREED = "|HlootHistory:%1$d|h[Loot]|h: %3$s → %2$s (Greed 100%%)"
LOOT_ROLL_PASSED = "|HlootHistory:%d|h[Loot]|h: %s passed on: %s"
LOOT_ROLL_PASSED_SELF = "|HlootHistory:%d|h[Loot]|h: You passed on: %s"
LOOT_ROLL_PASSED_AUTO_FEMALE = "%s automatically passed on: %s because she cannot loot that item."
LOOT_ROLL_DISENCHANT = "|HlootHistory:%d|h[Loot]|h: %s has selected Disenchant for: %s"

assert(loadfile("BlipKit/Core.lua"))("BlipKit", ns)
assert(loadfile("BlipKit/LootRolls.lua"))("BlipKit", ns)
event("ADDON_LOADED", "BlipKit")
event("PLAYER_LOGIN")
assert(ns.IsEnabled("lootrolls"))

local ring = "|cffa335ee|Hitem:123:1|h[Ring]|h|r"
local staff = "|cffa335ee|Hitem:123:2|h[Staff]|h|r"
local room = "|HlootHistory:30|h[Loot]|h: "
items[71], items[72] = ring, staff
event("START_LOOT_ROLL", 71, 60000, 11)
GroupLootFrame1:showRoll(71)
GroupLootFrame2:showRoll(72)
event("START_LOOT_ROLL", 72, 60000, 12)
local a, b = GroupLootFrame1.counter, GroupLootFrame2.counter
assert(a.shown and b.shown and a.label == "Need: 0   Greed: 0   Pass: 0   Waiting: 5")
assert(a.font == STANDARD_TEXT_FONT and a.size == 13 and a.flags == "OUTLINE")

event("CHAT_MSG_LOOT", room .. "Mina has selected Need for: " .. ring)
event("CHAT_MSG_LOOT", room .. "Mina has selected Need for: " .. ring)
event("CHAT_MSG_LOOT", room .. staff .. " → Tavi (Greed 100%)")
event("CHAT_MSG_LOOT", room .. "Tavi passed on: " .. ring)
event("CHAT_MSG_LOOT", room .. "You passed on: " .. ring)
event("CHAT_MSG_LOOT", "Tess automatically passed on: " .. ring .. " because she cannot loot that item.")
event("CHAT_MSG_LOOT", secret)
assert(a.label == "Need: 1   Greed: 0   Pass: 3   Waiting: 1", a.label)
assert(a.coloredLabel == "|cff65f56dNeed: 1|r   |cffffd15aGreed: 0|r   |cffb1bac7Pass: 3|r   |cffffffffWaiting: 1|r")
assert(b.label == "Need: 0   Greed: 1   Pass: 0   Waiting: 4", b.label)
event("CHAT_MSG_LOOT", room .. "Jem has selected Disenchant for: " .. staff)
assert(b.label == "Need: 0   Greed: 1   Pass: 0   Disenchant: 1   Waiting: 3", b.label)
assert(b.coloredLabel:find("|cffceaaf6Disenchant: 1|r", 1, true))
groupSize = 6
event("GROUP_ROSTER_UPDATE")
assert(a.label:find("Waiting: 2", 1, true))

event("LOOT_ROLLS_COMPLETE", 11)
assert(not a.shown and b.shown)
GroupLootFrame1:hideRoll()
GroupLootFrame2:hideRoll()
assert(not b.shown)

Enum = { EncounterLootDropRollState = { NeedMainSpec = 0, NeedOffSpec = 1, Transmog = 2, Greed = 3, NoRoll = 4, Pass = 5 } }
local freshDrop = { itemHyperlink = ring, lootListKey = 900, startTime = 99, duration = 60,
    rollInfos = { { state = 1 }, { state = 5 }, { state = 4 } } }
local oldDrop = { itemHyperlink = ring, lootListKey = 901, startTime = 10, duration = 60,
    rollInfos = { { state = 3 } } }
C_LootHistory = {
    GetLootHistoryTime = function() return now end,
    GetAllEncounterInfos = function() return {{ encounterID = 1 }} end,
    GetSortedDropsForEncounter = function() return { oldDrop, freshDrop } end,
}
items[73], items[74] = ring, ring
GroupLootFrame1:showRoll(73)
assert(a.label == "Need: 1   Greed: 0   Pass: 1   Waiting: 1", a.label)
freshDrop.rollInfos[3].state = 2
a.measuredWidth = 320
event("LOOT_HISTORY_UPDATE_DROP", 1, 900)
assert(a.label == "Need: 1   Greed: 0   Pass: 1   Transmogrification: 1   Waiting: 0", a.label)
assert(a.coloredLabel:find("|cff74d6ffTransmogrification: 1|r", 1, true) and a.size == 11)
ns.SetModuleEnabled("lootrolls", false)
assert(not a.shown)
ns.SetModuleEnabled("lootrolls", true)
assert(a.shown and a.label:find("Transmogrification: 1", 1, true))

event("START_LOOT_ROLL", 74, 60000)
GroupLootFrame2:showRoll(74)
assert(a.label:find("identical items", 1, true) and b.label == a.label)
event("CANCEL_LOOT_ROLL", 74)
assert(a.shown and not b.shown)
event("CHAT_MSG_LOOT", room .. "Mina has selected Need for: " .. ring)
assert(a.label:find("identical items", 1, true))
event("CANCEL_ALL_LOOT_ROLLS")
assert(not a.shown and not b.shown)

print("loot roll tracker tests passed")
