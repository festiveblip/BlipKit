local _, ns = ...
local id, popup = "chat", "BLIPKIT_APPLY_CHAT_SETTINGS"
local snapshots
local cvars = {
    "showTimestamps", "chatStyle", "whisperMode", "chatBubbles", "chatBubblesParty", "chatBubblesRaid",
    "chatClassColorOverride", "chatMouseScroll", "wholeChatWindowClickable", "profanityFilter", "blockChannelInvites",
    "removeChatDelay", "lockChatSettings", "speechToText", "textToSpeech", "TTSUseCharacterSettings",
}

local function windowCount()
    local constants = Constants and Constants.ChatFrameConstants
    return constants and constants.MaxChatWindows or NUM_CHAT_WINDOWS or 0
end

local function chatFrame(index)
    return _G["ChatFrame" .. index]
end

local function copyable(index)
    local frame = chatFrame(index)
    return not (frame and (frame.isTemporary or (IsVoiceTranscription and IsVoiceTranscription(frame))))
end

local function inCombat()
    return InCombatLockdown and InCombatLockdown()
end

local function supported()
    return GetChatWindowInfo and windowCount() > 0
end

local function channelRows(...)
    local rows = {}
    for i = 1, select("#", ...), 2 do
        local name = select(i, ...)
        if ns.CanAccess(name) and type(name) == "string" and name ~= "" then
            rows[#rows + 1] = name
        end
    end
    return rows
end

local function readColor(info)
    if info and type(info.r) == "number" and type(info.g) == "number" and type(info.b) == "number" then
        return { info.r, info.g, info.b, class = not not info.colorNameByClass }
    end
end

local function channelID(name)
    local index = GetChannelName and GetChannelName(name)
    if index and index > 0 then return index end
end

local function nonempty(value)
    return ns.CanAccess(value) and type(value) == "string" and value ~= "" and value or nil
end

local function characterSource()
    local name, surname
    if UnitName then name, surname = UnitName("player") end
    name = nonempty(name)
    surname = name and nonempty(surname)
    if not name and UnitFullName then name = nonempty(UnitFullName("player")) end
    if not name then return end
    if surname then
        local separator = Constants and Constants.CharacterNameSeparatorConsts
        name = name .. (separator and separator.CHARACTERNAME_SURNAME_SEPARATOR or " ") .. surname
    end
    local realm = nonempty(GetNormalizedRealmName and GetNormalizedRealmName())
        or nonempty(GetRealmName and GetRealmName()) or "Forever"
    return name .. "-" .. realm
end

local function save()
    if inCombat() then return print("Save chat settings after combat.") end
    if not supported() then return print("Chat settings are unavailable on this client.") end
    local source = characterSource()
    if not source then return print("Character name is not available yet. Try saving again in a moment.") end
    local snapshot = { windows = {}, colors = {}, channelColors = {}, cvars = {},
        source = source, savedAt = GetServerTime and GetServerTime() or time and time() }
    local getWindow = FCF_GetChatWindowInfo or GetChatWindowInfo
    local types = ChatTypeInfo or {}
    local function saveChannelColor(channel)
        local index = channelID(channel)
        if index then snapshot.channelColors[channel] = readColor(types["CHANNEL" .. index]) end
    end
    for index = 1, windowCount() do
        if copyable(index) then
            local title, size, r, g, b, alpha, shown, locked, dock, uninteractable = getWindow(index)
            if index == 1 or shown or dock then
                local window = { name = title, size = size, color = { r, g, b }, alpha = alpha,
                    shown = shown, locked = locked, dock = dock, uninteractable = uninteractable }
                if GetChatWindowMessages then window.groups = { GetChatWindowMessages(index) } end
                if GetChatWindowChannels then
                    window.channels = channelRows(GetChatWindowChannels(index))
                    for _, channel in ipairs(window.channels) do saveChannelColor(channel) end
                end
                if GetChatWindowSavedDimensions then window.dimensions = { GetChatWindowSavedDimensions(index) } end
                if GetChatWindowSavedPosition then window.position = { GetChatWindowSavedPosition(index) } end
                if dock and shown then snapshot.selected = index end
                snapshot.windows[index] = window
            end
        end
    end
    if GetChannelList then
        local channels = { GetChannelList() }
        for i = 2, #channels, 3 do
            if type(channels[i]) == "string" then saveChannelColor(channels[i]) end
        end
    end
    for kind, info in pairs(types) do
        if type(kind) == "string" and not kind:match("^CHANNEL%d+$") then snapshot.colors[kind] = readColor(info) end
    end
    for kind, info in pairs(ChatAdditionalColors or {}) do snapshot.colors[kind] = readColor(info) end
    local getCVar = (C_CVar and C_CVar.GetCVar) or GetCVar
    if getCVar then
        for _, key in ipairs(cvars) do snapshot.cvars[key] = getCVar(key) end
    end
    snapshots[source] = snapshot
    print("Saved chat settings for " .. source .. ".")
end

local function replaceList(index, values, read, remove, add)
    if not (values and read and remove and add) then return end
    for _, value in ipairs(read(index)) do remove(value) end
    for _, value in ipairs(values) do add(value) end
end

local function readGroups(index)
    return { GetChatWindowMessages(index) }
end

local function readChannels(index)
    return channelRows(GetChatWindowChannels(index))
end

local function windowListChange(frame, index, method, api)
    if frame and frame[method] and api then return function(value) frame[method](frame, value) end end
    if api then return function(value) api(index, value) end end
end

local function applyWindow(index, window)
    local frame = chatFrame(index)
    local function set(live, saved, ...)
        if frame and live then live(frame, ...)
        elseif saved then saved(index, ...) end
    end
    if window.name and window.name ~= "" then set(FCF_SetWindowName, SetChatWindowName, window.name) end
    if window.size and window.size > 0 then
        if frame and FCF_SetChatWindowFontSize then FCF_SetChatWindowFontSize(nil, frame, window.size)
        elseif SetChatWindowSize then SetChatWindowSize(index, window.size) end
    end
    if window.color[3] then set(FCF_SetWindowColor, SetChatWindowColor, unpack(window.color)) end
    if window.alpha then set(FCF_SetWindowAlpha, SetChatWindowAlpha, window.alpha) end
    if window.locked ~= nil then set(FCF_SetLocked, SetChatWindowLocked, window.locked) end
    if window.uninteractable ~= nil then
        set(FCF_SetUninteractable, SetChatWindowUninteractable, window.uninteractable)
    end
    if index ~= 1 then
        if SetChatWindowSavedDimensions and window.dimensions and window.dimensions[2] then
            SetChatWindowSavedDimensions(index, unpack(window.dimensions))
        end
        if SetChatWindowSavedPosition and window.position and window.position[3] then
            SetChatWindowSavedPosition(index, unpack(window.position))
        end
        if frame and not window.dock and FCF_RestorePositionAndDimensions
            and GetChatWindowSavedDimensions and GetChatWindowSavedPosition then
            FCF_RestorePositionAndDimensions(frame)
        end
    end
    replaceList(index, window.groups, GetChatWindowMessages and readGroups,
        windowListChange(frame, index, "RemoveMessageGroup", RemoveChatWindowMessages),
        windowListChange(frame, index, "AddMessageGroup", AddChatWindowMessages))
    replaceList(index, window.channels, GetChatWindowChannels and readChannels,
        windowListChange(frame, index, "RemoveChannel", RemoveChatWindowChannel),
        windowListChange(frame, index, "AddChannel", AddChatWindowChannel))
    if frame and frame.UpdateDefaultChatTarget then frame:UpdateDefaultChatTarget() end
end

local function showWindow(index, shown)
    local frame, tab = chatFrame(index), _G["ChatFrame" .. index .. "Tab"]
    if frame and frame.SetShown then frame:SetShown(shown) end
    if tab and tab.SetShown then tab:SetShown(shown) end
    if SetChatWindowShown then SetChatWindowShown(index, shown) end
end

local function apply(snapshot)
    if inCombat() then return print("Apply chat settings after combat.") end
    if not supported() then return print("Chat settings are unavailable on this client.") end
    local docked, channels, unavailable = {}, {}, {}
    for index = 2, windowCount() do
        if copyable(index) then
            local frame = chatFrame(index)
            local shown, _, dock = select(7, GetChatWindowInfo(index))
            if frame and frame.isDocked and FCF_UnDockFrame then FCF_UnDockFrame(frame)
            elseif SetChatWindowDocked then SetChatWindowDocked(index, nil) end
            if not snapshot.windows[index] and (shown or dock) then
                if frame and FCF_Close then FCF_Close(frame) end
                showWindow(index, false)
            end
        end
    end
    for index = 1, windowCount() do
        local window = snapshot.windows[index]
        if window and copyable(index) then
            for _, name in ipairs(window.channels or {}) do
                if not channels[name] then
                    channels[name] = true
                    if GetChannelName and not channelID(name) and JoinChannelByName then JoinChannelByName(name) end
                    if GetChannelName and not channelID(name) then unavailable[#unavailable + 1] = name end
                end
            end
            if index > 1 then
                showWindow(index, true)
                if window.dock then docked[#docked + 1] = index end
            end
        end
    end
    table.sort(docked, function(a, b) return snapshot.windows[a].dock < snapshot.windows[b].dock end)
    for _, index in ipairs(docked) do
        local frame, position = chatFrame(index), snapshot.windows[index].dock
        if frame and FCF_DockFrame then FCF_DockFrame(frame, position, false)
        elseif SetChatWindowDocked then SetChatWindowDocked(index, position) end
    end
    for index = 1, windowCount() do
        if snapshot.windows[index] and copyable(index) then applyWindow(index, snapshot.windows[index]) end
    end
    if FCF_SelectDockFrame then
        local selected = chatFrame(snapshot.selected or 1)
        if selected and selected.isDocked then FCF_SelectDockFrame(selected) end
    end
    local function setColor(kind, color)
        if ChangeChatColor then ChangeChatColor(kind, color[1], color[2], color[3]) end
        if SetChatColorNameByClass and ChatTypeInfo and ChatTypeInfo[kind] then
            SetChatColorNameByClass(kind, color.class)
        end
    end
    for kind, color in pairs(snapshot.colors) do
        if (ChatTypeInfo and ChatTypeInfo[kind]) or (ChatAdditionalColors and ChatAdditionalColors[kind]) then
            setColor(kind, color)
        end
    end
    for channel, color in pairs(snapshot.channelColors) do
        local index = channelID(channel)
        if index then setColor("CHANNEL" .. index, color) end
    end
    local setCVar = (C_CVar and C_CVar.SetCVar) or SetCVar
    local getCVar = (C_CVar and C_CVar.GetCVar) or GetCVar
    if setCVar and getCVar then
        for key, value in pairs(snapshot.cvars) do
            local current = getCVar(key)
            if current ~= nil and current ~= value then setCVar(key, value) end
        end
    end
    print("Applied chat settings from " .. snapshot.source .. ". Use /reload to finish refreshing the chat UI.")
    if #unavailable > 0 then
        table.sort(unavailable)
        print("Check these channels after reloading; you may need to join them manually: " .. table.concat(unavailable, ", "))
    end
end

local function list()
    local sources = {}
    for source in pairs(snapshots or {}) do sources[#sources + 1] = source end
    table.sort(sources)
    return sources
end

local function command(args)
    local action, source = args:match("^(%S*)%s*(.-)%s*$")
    action = action:lower()
    if action == "save" and source == "" then
        save()
    elseif action == "list" then
        local sources = list()
        print(#sources > 0 and ("Saved chat settings: " .. table.concat(sources, ", ")) or "No saved chat settings.")
    elseif (action == "apply" or action == "delete") and source ~= "" then
        local key
        for _, candidate in ipairs(list()) do
            if candidate:lower() == source:lower() then key = candidate break end
        end
        if not key then return print("No chat settings saved for " .. source .. ". Use /bk chat list.") end
        if action == "delete" then
            snapshots[key] = nil
            print("Deleted saved chat settings for " .. key .. ".")
        elseif inCombat() then
            print("Apply chat settings after combat.")
        elseif StaticPopup_Show and StaticPopupDialogs then
            if not StaticPopup_Show(popup, key:gsub("|", "||"), nil, snapshots[key]) then
                print("Could not show confirmation. Try again after closing other dialogs.")
            end
        else
            print("Chat settings cannot be applied without confirmation on this client.")
        end
    else
        print("Usage: /bk chat save | list | apply <character-realm> | delete <character-realm>")
    end
end

if StaticPopupDialogs then
    StaticPopupDialogs[popup] = {
        text = "Replace this character's chat settings with the snapshot from %s?",
        button1 = APPLY or "Apply",
        button2 = CANCEL or "Cancel",
        OnAccept = function(_, snapshot)
            if not ns.IsEnabled(id) then return print("Chat Settings is disabled.") end
            if not snapshot or snapshots[snapshot.source] ~= snapshot then
                return print("That snapshot changed. Select it again to apply it.")
            end
            apply(snapshot)
        end,
        timeout = 0,
        whileDead = true,
        hideOnEscape = true,
    }
end

ns.ChatCopy = { List = list }
ns.RegisterModule(id, {
    name = "Chat Settings",
    init = function()
        BlipKitAccountDB = BlipKitAccountDB or {}
        BlipKitAccountDB.chatSnapshots = BlipKitAccountDB.chatSnapshots or {}
        snapshots = BlipKitAccountDB.chatSnapshots
    end,
    commands = { chat = command },
    help = "chat [save|list|apply <character-realm>|delete <character-realm>]",
})
