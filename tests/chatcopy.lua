local ns, coreEvent, confirmation, combat = {}
local character, realm = "Main", "Forever"
local messages, windows, colors, channelIDs, cvars, joins = {}, {}, {}, {}, {}, {}
local colorsByClass, selected
local popup = "BLIPKIT_APPLY_CHAT_SETTINGS"
local originalPrint = print

print = function(message) messages[#messages + 1] = message end
CreateFrame = function()
    return { RegisterEvent = function() end, SetScript = function(_, _, callback) coreEvent = callback end }
end
C_Timer = { After = function() end }
SlashCmdList = {}
StaticPopupDialogs = {}
StaticPopup_Show = function(which, name, _, snapshot)
    assert(which == popup and snapshot.source == name)
    confirmation = snapshot
    return {}
end
InCombatLockdown = function() return combat end
local surname, fullName, rawRealm
UnitName = function(unit) assert(unit == "player"); return character, surname end
UnitFullName = function(unit) assert(unit == "player"); return fullName end
GetNormalizedRealmName = function() return realm end
GetRealmName = function() return rawRealm end
GetServerTime = function() return 12345 end
Constants = { ChatFrameConstants = { MaxChatWindows = 6 } }

local function window(index, name, shown, dock, groups, channels)
    local value = { name = name, shown = shown, dock = dock, font = 12, r = 0.1, g = 0.2, b = 0.3,
        alpha = 0.4, locked = false, uninteractable = true, groups = groups or {}, channels = channels or {} }
    windows[index] = value
    local frame = _G["ChatFrame" .. index] or { index = index }
    frame.isDocked = dock
    frame.SetShown = function(_, state) windows[index].shown = state end
    _G["ChatFrame" .. index] = frame
    return value
end

GetChatWindowInfo = function(index)
    local value = windows[index]
    return value.name, value.font, value.r, value.g, value.b, value.alpha,
        value.shown, value.locked, value.dock, value.uninteractable
end
SetChatWindowName = function(index, name) assert(not combat); windows[index].name = name end
SetChatWindowShown = function(index, show) windows[index].shown = show end
SetChatWindowSize = function(index, size) windows[index].font = size end
SetChatWindowColor = function(index, r, g, b) windows[index].r, windows[index].g, windows[index].b = r, g, b end
SetChatWindowAlpha = function(index, value) windows[index].alpha = value end
SetChatWindowLocked = function(index, value) windows[index].locked = value end
SetChatWindowUninteractable = function(index, value) windows[index].uninteractable = value end
FCF_DockFrame = function(frame, position)
    assert(position > 1 and not frame.isDocked)
    frame.isDocked, windows[frame.index].dock = position, position
    windows[frame.index].locked = true
end
FCF_UnDockFrame = function(frame) frame.isDocked, windows[frame.index].dock = nil, nil end
FCF_SelectDockFrame = function(frame) selected = frame.index end
GetChatWindowSavedDimensions = function(index) return unpack(windows[index].size or {}) end
SetChatWindowSavedDimensions = function(index, ...) windows[index].size = { ... } end
GetChatWindowSavedPosition = function(index) return unpack(windows[index].pos or {}) end
SetChatWindowSavedPosition = function(index, ...) windows[index].pos = { ... } end
GetChatWindowMessages = function(index) return unpack(windows[index].groups) end
local function remove(list, value)
    for i, entry in ipairs(list) do
        if entry == value then table.remove(list, i); return end
    end
end
AddChatWindowMessages = function(index, group) table.insert(windows[index].groups, group) end
RemoveChatWindowMessages = function(index, group) remove(windows[index].groups, group) end
GetChatWindowChannels = function(index)
    local result = {}
    for _, name in ipairs(windows[index].channels) do
        table.insert(result, name)
        table.insert(result, 0)
    end
    return unpack(result)
end
AddChatWindowChannel = function(index, name) table.insert(windows[index].channels, name) end
RemoveChatWindowChannel = function(index, name) remove(windows[index].channels, name) end
GetChannelName = function(name) return channelIDs[name] or 0 end
GetChannelList = function() return 1, "Unrouted", false, 2, "GuildFriends", false end
JoinChannelByName = function(name)
    assert(not combat)
    joins[#joins + 1] = name
    if name == "GuildFriends" then channelIDs[name] = 5 end
end
ChatTypeInfo = {
    SAY = { r = 0.2, g = 0.3, b = 0.4, colorNameByClass = true },
    GUILD = { r = 0.9, g = 0.8, b = 0.7 },
    CHANNEL1 = { r = 0.7, g = 0.6, b = 0.5 },
    CHANNEL2 = { r = 0.5, g = 0.4, b = 0.3, colorNameByClass = true },
    CHANNEL5 = { r = 0.1, g = 0.1, b = 0.1 },
}
ChatAdditionalColors = { DISCORD_PLAYER_NAME = { r = 0.1, g = 0.2, b = 0.3 } }
ChangeChatColor = function(kind, ...) colors[kind] = { ... } end
colorsByClass = {}
SetChatColorNameByClass = function(kind, enabled) colorsByClass[kind] = enabled end
C_CVar = {
    GetCVar = function(key) return cvars[key] end,
    SetCVar = function(key, value) assert(cvars[key] ~= nil); cvars[key] = value end,
}
IsVoiceTranscription = function(frame) return frame.index == 3 end

local function login()
    ns = {}
    assert(loadfile("BlipKit/Core.lua"))("BlipKit", ns)
    assert(loadfile("BlipKit/ChatCopy.lua"))("BlipKit", ns)
    coreEvent(nil, "ADDON_LOADED", "BlipKit")
    coreEvent(nil, "PLAYER_LOGIN")
end

window(1, "General", false, 1, { "SAY", "SYSTEM" })
window(2, "Combat Log", false, 3, { "COMBAT_XP_GAIN" })
window(3, "Voice", true)
window(4, "Group", true, 2, { "GUILD", "CHANNEL" }, { "GuildFriends", "PasswordChannel" }).font = 16
local separate = window(5, "Loot", true, nil, { "LOOT" })
separate.pos, separate.size = { "BOTTOMLEFT", 0.2, 0.3 }, { 450, 200 }
window(6, "", false)
channelIDs = { GuildFriends = 2, Unrouted = 1 }
cvars.showTimestamps, cvars.chatClassColorOverride = "%H:%M", "0"

login()
local slash = SlashCmdList.BLIPKIT
slash("chat list")
assert(messages[#messages] == "No saved chat settings.")
slash("chat save")
local saved = assert(BlipKitAccountDB.chatSnapshots["Main-Forever"])
assert(saved.savedAt == 12345 and saved.selected == 4 and saved.windows[3] == nil and saved.windows[6] == nil)
assert(saved.windows[4].channels[2] == "PasswordChannel" and saved.windows[4].channels[3] == nil)
assert(saved.channelColors.GuildFriends[1] == 0.5 and saved.channelColors.Unrouted[1] == 0.7)

character = "Alt"
BlipKitDB = nil
window(1, "Alt General", true, 1, { "TRADE", "SYSTEM" }, { "Trade" })
window(2, "Alt Combat", false, 2)
window(3, "Voice", true)
window(4, "", false)
window(5, "Already Docked", false, 3)
window(6, "Alt extras", true, nil)
channelIDs = { Unrouted = 2, Trade = 1 }
cvars.showTimestamps, cvars.chatClassColorOverride = "none", nil
login()
slash = SlashCmdList.BLIPKIT
assert(ns.ChatCopy.List()[1] == "Main-Forever", "Account snapshots survive a new character login")
slash("chat save")
assert(table.concat(ns.ChatCopy.List(), ",") == "Alt-Forever,Main-Forever")
combat = true
slash("chat apply Main-Forever")
assert(not confirmation, "Do not prompt to apply in combat")
combat = false
slash("chat apply main-forever")
assert(confirmation == saved and windows[1].name == "Alt General", "Confirm before altering the alt")
combat = true
StaticPopupDialogs[popup].OnAccept(nil, confirmation)
assert(windows[1].name == "Alt General", "Recheck combat at acceptance")
combat = false
slash("disable chat")
StaticPopupDialogs[popup].OnAccept(nil, confirmation)
assert(windows[1].name == "Alt General", "Recheck the module toggle at acceptance")
slash("enable chat")
slash("chat apply Main-Forever")
StaticPopupDialogs[popup].OnAccept(nil, confirmation)
assert(windows[1].name == "General" and table.concat(windows[1].groups, ",") == "SAY,SYSTEM")
assert(#windows[1].channels == 0 and windows[4].channels[1] == "GuildFriends")
assert(windows[4].dock == 2 and windows[2].dock == 3 and selected == 4)
assert(windows[4].name == "Group" and windows[4].font == 16 and windows[4].alpha == 0.4)
assert(windows[4].r == 0.1 and windows[4].b == 0.3 and not windows[4].locked and windows[4].uninteractable)
assert(windows[5].shown and windows[5].dock == nil and windows[5].size[1] == 450 and windows[5].pos[3] == 0.3)
assert(not windows[6].shown and windows[3].shown, "Hide extra tabs without touching voice transcription")
assert(colors.CHANNEL5[1] == 0.5 and colors.CHANNEL2[1] == 0.7 and not colors.CHANNEL1)
assert(colors.SAY[1] == 0.2 and colors.DISCORD_PLAYER_NAME[1] == 0.1)
assert(colorsByClass.SAY and colorsByClass.GUILD == false and colorsByClass.CHANNEL5)
assert(cvars.showTimestamps == "%H:%M" and cvars.chatClassColorOverride == nil)
assert(table.concat(joins, ",") == "GuildFriends,PasswordChannel" and messages[#messages]:find("PasswordChannel"))

slash("chat delete Alt-Forever")
assert(not BlipKitAccountDB.chatSnapshots["Alt-Forever"])
slash("chat apply Main-Forever")
slash("chat delete main-forever")
windows[1].name = "New choice"
StaticPopupDialogs[popup].OnAccept(nil, confirmation)
assert(windows[1].name == "New choice" and #ns.ChatCopy.List() == 0)

GetChatWindowMessages, GetChatWindowChannels, GetChatWindowSavedPosition, GetChatWindowSavedDimensions = nil, nil, nil, nil
ChatTypeInfo, ChatAdditionalColors, C_CVar, GetChannelList, GetChannelName = nil, nil, nil, nil, nil
slash("chat save")
slash("chat apply alt-forever")
StaticPopupDialogs[popup].OnAccept(nil, confirmation)
assert(windows[1].name == "New choice" and messages[#messages]:find("/reload"))

character, surname, realm, rawRealm = "Mae", "Oak", "", "Display Realm"
slash("chat save")
assert(BlipKitAccountDB.chatSnapshots["Mae Oak-Display Realm"], "An empty normalized realm must fall back to the display realm")
rawRealm = ""
slash("chat save")
local fallback = assert(BlipKitAccountDB.chatSnapshots["Mae Oak-Forever"], "Empty realm names must not block saving")
realm, rawRealm = nil, nil
slash("chat save")
assert(BlipKitAccountDB.chatSnapshots["Mae Oak-Forever"] ~= fallback, "Nil realm names use the same fallback key")
character, surname, fullName = "", nil, "Mae Elm"
slash("chat save")
assert(BlipKitAccountDB.chatSnapshots["Mae Elm-Forever"], "Use the full name if UnitName is not ready")
character, fullName = nil, nil
local count = #ns.ChatCopy.List()
slash("chat save")
assert(#ns.ChatCopy.List() == count and messages[#messages]:find("Try saving again"), "Don't save an unidentified character")
character = "Ready"
slash("chat save")
assert(BlipKitAccountDB.chatSnapshots["Ready-Forever"], "Retry resolves the name after it becomes available")

originalPrint("BlipKit chat settings tests passed")
