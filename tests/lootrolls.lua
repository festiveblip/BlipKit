local ns, eventHandler = {}
local items, groupSize, now = {}, 5, 100
local secret = {}
local function noop() end

local function createFontString(parent, _, layer, _, sublevel)
    local text = {
        layer = layer, sublevel = sublevel,
        SetPoint = function(self, ...) self.point = { ... } end,
        SetFont = function(self, font, size, flags) self.font, self.size, self.flags = font, size, flags end,
        SetTextColor = function(self, ...) self.color = { ... } end,
        SetText = function(self, value) self.value = value end,
        GetUnboundedStringWidth = function(self)
            return #tostring(self.value) * self.size / 2
        end,
        SetShown = function(self, shown) self.shown = shown end,
        Hide = function(self) self.shown = false end,
    }
    parent.text[#parent.text + 1] = text
    return text
end

local function getLevel(self) return self.level end

CreateFrame = function(_, _, parent)
    if not parent then
        return { RegisterEvent = noop, SetScript = function(_, _, handler) eventHandler = handler end }
    end
    assert(not parent.overlay, "Reuse the overlay when a frame is assigned another roll")
    local overlay = {
        text = {}, level = parent.level + 1, SetAllPoints = noop,
        GetFrameLevel = getLevel, SetFrameLevel = function(self, level) self.level = level end,
        CreateFontString = createFontString,
        CreateTexture = function(self, _, layer, _, sublevel)
            local texture = {
                layer = layer, sublevel = sublevel,
                SetPoint = noop, SetColorTexture = noop,
                SetShown = function(self, shown) self.shown = shown end,
                Hide = function(self) self.shown = false end,
            }
            self.backdrop = texture
            return texture
        end,
    }
    parent.overlay = overlay
    return overlay
end

local function frame(hasDisenchant)
    local scripts = {}
    local buttons = { level = 12, GetFrameLevel = getLevel }
    for _, name in ipairs({ "NeedButton", "GreedButton", "PassButton", "TransmogButton", "DisenchantButton" }) do
        if name ~= "DisenchantButton" or hasDisenchant then
            buttons[name] = { level = 15, GetFrameLevel = getLevel, IsShown = function(self) return not self.hidden end }
        end
    end
    return {
        level = 10, GetFrameLevel = getLevel, LootButtonContainer = buttons,
        Timer = { level = 20, GetFrameLevel = getLevel, width = 190, GetWidth = function(self) return self.width end },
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

local function overlays(frame)
    local buttons = frame.LootButtonContainer
    local badges, waiting = {}
    for _, badge in ipairs(frame.overlay.text) do
        assert(badge.layer == "OVERLAY" and badge.sublevel == 7)
        if badge.point[2] == frame.Timer then
            waiting = badge
        else
            assert(badge.point[1] == "BOTTOMRIGHT" and badge.point[3] == "BOTTOMRIGHT")
            assert(badge.font == STANDARD_TEXT_FONT and badge.size == 13 and badge.flags == "THICKOUTLINE")
            for name, button in pairs(buttons) do
                if badge.point[2] == button then
                    assert(not badges[name])
                    badges[name] = badge
                end
            end
        end
    end
    assert(waiting and frame.overlay.backdrop.layer == "OVERLAY" and frame.overlay.backdrop.sublevel < waiting.sublevel)
    return badges, waiting
end

local function visibleText(text)
    if text and text.shown then return text.value end
end

local function event(name, ...)
    eventHandler(nil, name, ...)
end

GroupLootFrame1, GroupLootFrame2 = frame(), frame(true)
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
local a, aWaiting = overlays(GroupLootFrame1)
local b, bWaiting = overlays(GroupLootFrame2)
assert(visibleText(aWaiting) == "5 waiting" and visibleText(bWaiting) == "5 waiting")
assert(GroupLootFrame1.overlay.level == 25 and GroupLootFrame1.overlay.backdrop.shown)
for _, badge in pairs(a) do assert(not badge.shown) end
assert(a.NeedButton.color[2] > a.NeedButton.color[1])
assert(a.GreedButton.color[1] > a.GreedButton.color[2])
assert(a.PassButton.color[1] > 0.6 and a.PassButton.color[3] < 0.8)
assert(table.concat(aWaiting.color, ",") == "1,1,1")

event("CHAT_MSG_LOOT", room .. "Mina has selected Need for: " .. ring)
event("CHAT_MSG_LOOT", room .. "Mina has selected Need for: " .. ring)
event("CHAT_MSG_LOOT", room .. staff .. " → Tavi (Greed 100%)")
event("CHAT_MSG_LOOT", room .. "Tavi passed on: " .. ring)
event("CHAT_MSG_LOOT", room .. "You passed on: " .. ring)
event("CHAT_MSG_LOOT", "Tess automatically passed on: " .. ring .. " because she cannot loot that item.")
event("CHAT_MSG_LOOT", secret)
assert(visibleText(a.NeedButton) == 1 and not a.GreedButton.shown and visibleText(a.PassButton) == 3)
assert(visibleText(aWaiting) == "1 waiting")
assert(not b.NeedButton.shown and visibleText(b.GreedButton) == 1 and not b.PassButton.shown)
assert(visibleText(bWaiting) == "4 waiting")
GroupLootFrame2.LootButtonContainer.GreedButton.level = 30
GroupLootFrame2.LootButtonContainer.GreedButton.hidden = true
event("GROUP_ROSTER_UPDATE")
assert(GroupLootFrame2.overlay.level == 35 and not b.GreedButton.shown)
GroupLootFrame2.LootButtonContainer.GreedButton.hidden = false
event("CHAT_MSG_LOOT", room .. "Jem has selected Disenchant for: " .. staff)
assert(visibleText(b.DisenchantButton) == 1 and visibleText(bWaiting) == "3 waiting" and visibleText(b.GreedButton) == 1)
groupSize = 6
event("GROUP_ROSTER_UPDATE")
assert(visibleText(aWaiting) == "2 waiting")

event("LOOT_ROLLS_COMPLETE", 11)
assert(not aWaiting.shown and not a.NeedButton.shown and bWaiting.shown)
assert(not GroupLootFrame1.overlay.backdrop.shown and GroupLootFrame2.overlay.backdrop.shown)
GroupLootFrame1:hideRoll()
GroupLootFrame2:hideRoll()
assert(not bWaiting.shown and not b.GreedButton.shown and not b.DisenchantButton.shown)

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
assert(overlays(GroupLootFrame1).NeedButton == a.NeedButton)
assert(visibleText(a.NeedButton) == 1 and not a.GreedButton.shown and visibleText(a.PassButton) == 1)
assert(visibleText(aWaiting) == "1 waiting")
freshDrop.rollInfos[3].state = 2
event("LOOT_HISTORY_UPDATE_DROP", 1, 900)
assert(visibleText(a.TransmogButton) == 1 and not aWaiting.shown)
ns.SetModuleEnabled("lootrolls", false)
assert(not a.TransmogButton.shown and not a.NeedButton.shown)
ns.SetModuleEnabled("lootrolls", true)
assert(visibleText(a.TransmogButton) == 1)

local function lootMessage(message, lineID)
    event("CHAT_MSG_LOOT", message, nil, nil, nil, nil, nil, nil, nil, nil, nil, lineID)
end

lootMessage(room .. "Mina has selected Need for: " .. ring, 91)
event("START_LOOT_ROLL", 74, 60000, 12)
GroupLootFrame2:showRoll(74)
assert(visibleText(aWaiting) == "11 waiting ×2" and visibleText(bWaiting) == aWaiting.value)
assert(visibleText(a.NeedButton) == 1 and not a.TransmogButton.shown)
lootMessage(room .. "Mina has selected Need for: " .. ring, 91)
assert(visibleText(b.NeedButton) == 1)
lootMessage(room .. "Mina has selected Need for: " .. ring, 92)
lootMessage(room .. ring .. " → Tavi (Greed 100%)", 93)
lootMessage(room .. "Tavi passed on: " .. ring, 94)
lootMessage(room .. "Tavi passed on: " .. ring, 95)
assert(visibleText(a.NeedButton) == 2 and visibleText(b.NeedButton) == 2)
assert(visibleText(a.GreedButton) == 1 and visibleText(b.GreedButton) == 1)
assert(visibleText(a.PassButton) == 1 and visibleText(b.PassButton) == 1)
assert(visibleText(aWaiting) == "8 waiting ×2" and visibleText(bWaiting) == aWaiting.value)
GroupLootFrame1.Timer.width = 60
groupSize = 1
event("GROUP_ROSTER_UPDATE")
assert(visibleText(aWaiting) == "0 waiting ×2" and visibleText(bWaiting) == aWaiting.value)
assert(aWaiting.size < 10 and aWaiting:GetUnboundedStringWidth() <= 52)

event("LOOT_ROLLS_COMPLETE", 12)
assert(not aWaiting.shown and not bWaiting.shown and not a.NeedButton.shown and not b.NeedButton.shown)
lootMessage(room .. "Mina has selected Need for: " .. ring, 92)
assert(not a.NeedButton.shown)
lootMessage(room .. "Tess passed on: " .. ring, 96)
assert(visibleText(a.PassButton) == 1 and not aWaiting.shown)
event("CANCEL_ALL_LOOT_ROLLS")
assert(not a.PassButton.shown and not b.PassButton.shown)
GroupLootFrame1:hideRoll()
GroupLootFrame2:hideRoll()
C_LootHistory = nil
GroupLootFrame1:showRoll(73)
assert(visibleText(aWaiting) == "1 waiting" and not a.PassButton.shown)
event("CANCEL_LOOT_ROLL", 73)
assert(not aWaiting.shown)

print("loot roll tracker tests passed")
