local _, ns = ...
local settings, keyboard
local popups = {}
local labels = setmetatable({}, { __mode = "k" })
local hookedFrames = setmetatable({}, { __mode = "k" })
local gossipScrollBox
local help = "dialogkey [key <key|off> | numberkeys]"

local function visible(frame)
    return frame and frame:IsVisible()
end

local function clickable(button)
    return visible(button) and button.Click and button:IsEnabled()
        and not (button.IsProtected and button:IsProtected())
end

local function click(button)
    if clickable(button) then return button.Click, button end
end

local function gossipOption(api, option, index)
    if not option then return end
    if option.orderIndex and api.SelectOptionByIndex then
        return api.SelectOptionByIndex, option.orderIndex
    elseif option.gossipOptionID and api.SelectOption then
        return api.SelectOption, option.gossipOptionID
    elseif _G.SelectGossipOption then
        return _G.SelectGossipOption, index
    end
end

local function legacyGossipButtons()
    local buttons = {}
    for i = 1, _G.NUMGOSSIPBUTTONS or 32 do
        local button = _G["GossipTitleButton" .. i]
        if visible(button) then buttons[#buttons + 1] = button end
    end
    return buttons
end

local function gossip(index)
    local buttons = legacyGossipButtons()
    if #buttons > 0 then
        if index then return click(buttons[index]) end
        for _, button in ipairs(buttons) do
            if button.type == "Gossip" then return click(button) end
        end
        return
    end

    local api = _G.C_GossipInfo
    if not api then return end
    if index then
        local available = api.GetAvailableQuests and api.GetAvailableQuests() or {}
        if index <= #available then return api.SelectAvailableQuest, available[index].questID end
        index = index - #available
        local active = api.GetActiveQuests and api.GetActiveQuests() or {}
        if index <= #active then return api.SelectActiveQuest, active[index].questID end
        index = index - #active
    end
    local options = _G.GossipFrame.gossipOptions or (api.GetOptions and api.GetOptions())
    index = index or 1
    return gossipOption(api, options and options[index], index)
end

local function reward(index)
    local count = _G.GetNumQuestChoices and _G.GetNumQuestChoices() or 0
    if count < 2 or index > count then return end
    local info = _G.QuestInfoFrame
    local rewards = info and info.rewardsFrame
    if rewards and not info.questLog then
        for _, button in ipairs(rewards.RewardButtons or {}) do
            if button.type == "choice" and button:GetID() == index and visible(button) then
                return click(button)
            end
        end
    end
    local button = _G["QuestRewardItem" .. index]
    if button and button.type == "choice" then return click(button) end
end

local function greetingButtons(panel)
    local buttons = {}
    local pool = panel.titleButtonPool
    if pool then
        for button in pool:EnumerateActive() do
            local top = visible(button) and button:GetTop()
            if top then buttons[#buttons + 1] = button end
        end
        if #buttons > 0 then
            table.sort(buttons, function(a, b) return a:GetTop() > b:GetTop() end)
            return buttons
        end
    end
    for i = 1, 9 do
        local button = _G["QuestTitleButton" .. i]
        if visible(button) then buttons[i] = button end
    end
    return buttons
end

local function numberPrefix(index)
    if index and index >= 1 and index <= 9 and settings and settings.numberKeys
        and ns.IsEnabled("dialogkey") and tostring(index) ~= settings.key then
        return index .. ". "
    end
end

local function textRegion(button)
    return button.GetFontString and button:GetFontString() or button
end

local function resize(button, region)
    if button.Resize then
        button:Resize()
    elseif button.SetHeight then
        local height = region.GetStringHeight and region:GetStringHeight()
            or button.GetTextHeight and button:GetTextHeight()
            or region.GetHeight and region:GetHeight()
        if height then
            local icon = button.Icon
            button:SetHeight(math.max(height + 2, icon and icon:GetHeight() or 0))
        end
    end
end

local function uncolored(text)
    return (text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""))
end

local function label(button, index, measuring)
    local prefix = numberPrefix(index)
    if not prefix and (measuring or not labels[button]) then return end
    local region = textRegion(button)
    local text = region.GetText and region:GetText()
    if not text or text == "" or not region.SetText then return end
    local base = text
    local previous = not measuring and labels[button]
    if previous and text:sub(1, #previous.prefix) == previous.prefix
        and (text == previous.text or uncolored(text) == uncolored(previous.text)) then
        base = text:sub(#previous.prefix + 1)
    end
    local updated = prefix and prefix .. base or base
    if not measuring then labels[button] = prefix and { prefix = prefix, text = updated } or nil end
    if text ~= updated then
        region:SetText(updated)
        resize(button, region)
    end
end

local function modernLabel(button, data)
    if data and data.index then label(button, data.index) end
end

local function refreshGossipLabels()
    if not visible(_G.GossipFrame) then return end
    local buttons = legacyGossipButtons()
    if #buttons > 0 then
        for index, button in ipairs(buttons) do label(button, index) end
    elseif gossipScrollBox and gossipScrollBox.ForEachFrame then
        gossipScrollBox:ForEachFrame(modernLabel)
    end
end

local function refreshGreetingLabels()
    local panel = _G.QuestFrameGreetingPanel
    if visible(panel) then
        for index, button in pairs(greetingButtons(panel)) do label(button, index) end
    end
end

local function refreshLabels()
    refreshGossipLabels()
    refreshGreetingLabels()
end

local function updateLabels()
    for button in pairs(labels) do label(button) end
    refreshLabels()
    local scroll = gossipScrollBox
    if visible(_G.GossipFrame) and scroll and scroll.Rebuild and scroll.HasDataProvider and scroll:HasDataProvider() then
        scroll:Rebuild(true)
    end
end

local function hookGossipScroll(frame)
    local panel = frame and frame.GreetingPanel
    local scroll = panel and panel.ScrollBox
    if not scroll or scroll == gossipScrollBox then return end
    gossipScrollBox = scroll
    local events = _G.ScrollBoxListMixin and _G.ScrollBoxListMixin.Event
    if events and events.OnInitializedFrame and scroll.RegisterCallback then
        scroll:RegisterCallback(events.OnInitializedFrame, function(_, button, data)
            modernLabel(button, data)
        end, scroll)
    end
    local view = scroll.GetView and scroll:GetView()
    local measure = view and view.GetElementExtentCalculator and view:GetElementExtentCalculator()
    if measure then
        view:SetElementExtentCalculator(function(index, data)
            local height = measure(index, data)
            local row = data.titleOptionButton or data.availableQuestButton or data.activeQuestButton
            if row and numberPrefix(data.index) then
                label(row, data.index, true)
                return row:GetHeight()
            end
            return height
        end)
    end
end

local function hookLabelFrame(frame, refresh)
    if not frame or hookedFrames[frame] then return end
    hookedFrames[frame] = true
    frame:HookScript("OnShow", refresh)
    if frame.Update then hooksecurefunc(frame, "Update", refresh) end
end

local function hookLabelFrames()
    hookLabelFrame(_G.GossipFrame, refreshGossipLabels)
    hookLabelFrame(_G.QuestFrameGreetingPanel, refreshGreetingLabels)
    hookGossipScroll(_G.GossipFrame)
end

local function hookLabels()
    hookLabelFrames()
    if _G.GossipFrameUpdate then hooksecurefunc("GossipFrameUpdate", refreshGossipLabels) end
    if _G.QuestFrameGreetingPanel_OnShow then
        hooksecurefunc("QuestFrameGreetingPanel_OnShow", refreshGreetingLabels)
    end
end

local function popupButton(entry, index)
    local popup = entry.frame
    local getter = popup["GetButton" .. index]
    return getter and getter(popup) or _G[entry.name .. "Button" .. index]
end

local function popupAction(entry)
    if not visible(entry.frame) or entry.frame:IsProtected() then return end
    return click(popupButton(entry, 1))
end

local function visiblePopup()
    for _, entry in ipairs(popups) do
        if visible(entry.frame) then return entry end
    end
end

local function action(index, key)
    local entry = visiblePopup()
    if entry then
        if index or key == "ESCAPE" then return end
        local popup = entry.frame
        if popup:GetScript("OnKeyDown") then
            local binding = _G.GetBindingFromClick and _G.GetBindingFromClick(key)
            if key == "ENTER" or binding == "TOGGLEGAMEMENU" or binding == "SCREENSHOT" then return end
        end
        return popupAction(entry)
    end
    if visible(_G.QuestFrame) then
        if index then
            if visible(_G.QuestFrameRewardPanel) then return reward(index) end
            local panel = _G.QuestFrameGreetingPanel
            if visible(panel) then return click(greetingButtons(panel)[index]) end
        else
            for _, name in ipairs({ "QuestFrameAcceptButton", "QuestFrameCompleteButton", "QuestFrameCompleteQuestButton" }) do
                local run, button = click(_G[name])
                if run then return run, button end
            end
        end
        return
    end
    if visible(_G.GossipFrame) then return gossip(index) end
end

local function updatePopupKeyboard(entry, enabled)
    local popup = entry.frame
    if popup:IsProtected() then return end
    local passive = enabled and visible(popup) and not popup:GetScript("OnKeyDown") and not visible(popup.ExtraButton)
    if passive then
        for index = 1, 4 do
            if visible(popupButton(entry, index)) then
                passive = false
                break
            end
        end
    end
    if passive and popup:IsKeyboardEnabled() then
        popup:EnableKeyboard(false)
        entry.restoreKeyboard = true
    elseif not passive and entry.restoreKeyboard then
        popup:EnableKeyboard(true)
        entry.restoreKeyboard = nil
    end
end

local function updateKeyboard()
    if not keyboard then return end
    local moduleEnabled = ns.IsEnabled("dialogkey")
    for _, entry in ipairs(popups) do updatePopupKeyboard(entry, moduleEnabled) end
    local enabled = moduleEnabled and not InCombatLockdown() and (settings.key or settings.numberKeys)
    local popup = enabled and settings.key and visiblePopup()
    keyboard:SetFrameStrata(popup and popupAction(popup) and "FULLSCREEN_DIALOG" or "MEDIUM")
    keyboard:SetShown(not not enabled)
end

local function canHandleKey()
    return ns.IsEnabled("dialogkey") and not IsModifierKeyDown()
        and not (GetCurrentKeyBoardFocus and GetCurrentKeyBoardFocus() or visible(_G.ChatFrameEditBox))
end

local function keyDown(self, key)
    if InCombatLockdown() then return end
    self:SetPropagateKeyboardInput(true)
    if not canHandleKey() then return end

    local index
    if key ~= settings.key then
        if not settings.numberKeys or not key:match("^[1-9]$") then return end
        index = tonumber(key)
    end
    local run, target = action(index, key)
    if run then
        self:SetPropagateKeyboardInput(false)
        run(target)
    end
end

local function hookPopups()
    for i = 1, _G.STATICPOPUP_NUMDIALOGS or 4 do
        local name = "StaticPopup" .. i
        local popup = _G[name]
        if popup then
            popups[#popups + 1] = { frame = popup, name = name }
            popup:HookScript("OnShow", updateKeyboard)
            popup:HookScript("OnHide", updateKeyboard)
        end
    end
end

local function command(args)
    local option, value = args:lower():match("^(%S*)%s*(.-)$")
    if option == "numberkeys" and value == "" then
        settings.numberKeys = not settings.numberKeys
    elseif option == "key" and value:match("^%S+$") then
        settings.key = value ~= "off" and value:upper()
    elseif option ~= "" then
        print("Usage: /bk " .. help)
        return
    end
    updateKeyboard()
    updateLabels()
    print(("DialogKey: primary key %s; number keys %s."):format(settings.key or "off",
        settings.numberKeys and "on" or "off"))
end

ns.RegisterModule("dialogkey", {
    name = "DialogKey",
    help = help,
    commands = { dialogkey = command },
    init = function(db)
        settings = db
        if settings.key == nil then settings.key = "SPACE" end
        if settings.numberKeys == nil then settings.numberKeys = true end
        keyboard = CreateFrame("Frame")
        keyboard:EnableKeyboard(true)
        keyboard:SetScript("OnKeyDown", keyDown)
        hookPopups()
        hookLabels()
        updateKeyboard()
    end,
    setEnabled = function()
        updateKeyboard()
        updateLabels()
    end,
})

ns.OnEvent("PLAYER_REGEN_DISABLED", updateKeyboard)
ns.OnEvent("PLAYER_REGEN_ENABLED", updateKeyboard)
ns.OnEvent("PLAYER_LOGIN", hookLabelFrames)
