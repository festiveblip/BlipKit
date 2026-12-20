local _, ns = ...
local settings, keyboard
local popups = {}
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

local function gossip(index)
    local count = 0
    for i = 1, _G.NUMGOSSIPBUTTONS or 32 do
        local button = _G["GossipTitleButton" .. i]
        if visible(button) then
            count = count + 1
            if index == count or not index and button.type == "Gossip" then return click(button) end
        end
    end
    if count > 0 then return end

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

local function greeting(panel, index)
    local pool = panel.titleButtonPool
    if pool then
        local buttons = {}
        for button in pool:EnumerateActive() do
            local top = visible(button) and button:GetTop()
            if top then buttons[#buttons + 1] = { button = button, top = top } end
        end
        if #buttons > 0 then
            table.sort(buttons, function(a, b) return a.top > b.top end)
            return click(buttons[index] and buttons[index].button)
        end
    end
    return click(_G["QuestTitleButton" .. index])
end

local function popupAction(entry)
    local popup = entry.frame
    if not visible(popup) or popup.IsProtected and popup:IsProtected() then return end
    return click(popup.GetButton1 and popup:GetButton1() or _G[entry.buttonName])
end

local function hasPopupHook(entry)
    return entry.keyScript and entry.frame:GetScript("OnKeyDown") == entry.keyScript
end

local function action(index)
    for _, entry in ipairs(popups) do
        if visible(entry.frame) then
            if not index and not hasPopupHook(entry) then return popupAction(entry) end
            return
        end
    end
    if visible(_G.QuestFrame) then
        if index then
            if visible(_G.QuestFrameRewardPanel) then return reward(index) end
            local panel = _G.QuestFrameGreetingPanel
            if visible(panel) then return greeting(panel, index) end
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

local function updateKeyboard()
    if not keyboard then return end
    keyboard:SetShown(ns.IsEnabled("dialogkey") and not InCombatLockdown()
        and (settings.key or settings.numberKeys) and true or false)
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
    local run, target = action(index)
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
            local entry = { frame = popup, buttonName = name .. "Button1" }
            popups[#popups + 1] = entry
            local function popupKeyDown(_, key)
                if key ~= settings.key or InCombatLockdown() or not canHandleKey() then return end
                local run, button = popupAction(entry)
                if run then run(button) end
            end
            local function hookKeyDown(self)
                if hasPopupHook(entry) then return end
                self:HookScript("OnKeyDown", popupKeyDown)
                entry.keyScript = self:GetScript("OnKeyDown")
            end
            popup:HookScript("OnShow", hookKeyDown)
            hookKeyDown(popup)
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
        updateKeyboard()
    end,
    setEnabled = updateKeyboard,
})

ns.OnEvent("PLAYER_REGEN_DISABLED", updateKeyboard)
ns.OnEvent("PLAYER_REGEN_ENABLED", updateKeyboard)
