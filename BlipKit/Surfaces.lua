local _, ns = ...
local paint = ns.PaintAcquisition
local canAccess = ns.CanAccess
local hooked = {}

local function hook(name, callback)
    if not hooked[name] and type(_G[name]) == "function" then
        hooksecurefunc(name, callback)
        hooked[name] = true
    end
end

local function hookUpdate(frame, callback)
    if frame and frame.Update and not hooked[frame] then
        hooksecurefunc(frame, "Update", callback)
        hooked[frame] = true
        if frame:IsVisible() then callback(frame) end
    end
end

local function unboundLoot(link)
    if not canAccess(link) or type(link) ~= "string" then return end
    local bindType = select(14, C_Item.GetItemInfo(link))
    local bind = Enum.ItemBind
    if bind and bindType ~= nil and (bindType == bind.None or bindType == bind.OnEquip) then return false end
end

local function roll(frame)
    local id = frame.rollID
    local link = id and _G.GetLootRollItemLink(id)
    local bound = id and select(5, _G.GetLootRollItemInfo(id))
    if not canAccess(bound) then bound = nil end
    if bound == false then bound = unboundLoot(link) end
    paint(frame.IconFrame, link, bound, frame)
end

local function loot(button, _, link)
    if not (button and _G.LootFrameItemElementMixin) then return end
    local row = button:GetParent()
    if row and row.Item == button and row.Init == _G.LootFrameItemElementMixin.Init then
        paint(button, link, unboundLoot(link), row)
    end
end

local function merchant(row, link)
    local button = row.ItemButton
    if button then paint(button, link, nil, nil, button.icon or button.Icon) end
end

local function merchantExpanded(button)
    local name = button and button:GetName()
    if name and name:match("^EUI_MerchantPage%d+ItemButton$") then
        paint(button, button.link, nil, nil, button.icon or button.Icon)
    end
end

local function quest()
    local info = _G.QuestInfoFrame
    local rewards = info and info.rewardsFrame
    if not rewards then return end
    local getLink = info.questLog and _G.GetQuestLogItemLink or _G.GetQuestItemLink
    for _, button in ipairs(rewards.RewardButtons or {}) do
        local link
        if getLink and button:IsShown() and button.objectType == "item" and button.type then
            link = getLink(button.type, button:GetID())
        end
        paint(button, link, nil, nil, button.Icon or button.icon)
    end
end

local function inbox()
    for i = 1, _G.INBOXITEMS_TO_DISPLAY or 0 do
        local button = _G["MailItem" .. i .. "Button"]
        if button then
            local link
            if button:IsShown() and button.index and (button.itemCount or 0) > 0 then
                link = select(15, _G.GetInboxHeaderInfo(button.index))
            end
            paint(button, link)
        end
    end
end

local function attachments(frame)
    local index = _G.InboxFrame and _G.InboxFrame.openMailID
    for i, button in ipairs(frame.OpenMailAttachments or {}) do
        local link = index and button:IsShown() and _G.GetInboxItemLink(index, i)
        paint(button, link)
    end
end

local function trade(id)
    local button = _G["TradeRecipientItem" .. id .. "ItemButton"]
    local link = id ~= _G.TRADE_ENCHANT_SLOT and _G.GetTradeTargetItemLink(id)
    paint(button, link, false)
end

function ns.HookAcquisitionSurfaces()
    hook("GroupLootFrame_SetupItemDisplay", roll)
    hook("SetItemButtonQuality", loot)
    hook("MerchantFrameItem_UpdateQuality", merchant)
    hook("SetItemButtonCount", merchantExpanded)
    hook("QuestInfo_ShowRewards", quest)
    hook("QuestInfo_Display", quest)
    hook("TradeFrame_UpdateTargetItem", trade)
    hookUpdate(_G.InboxFrame, inbox)
    hookUpdate(_G.OpenMailFrame, attachments)
end
