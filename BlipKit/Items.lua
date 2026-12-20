local _, ns = ...
local Items = {}
ns.Items = Items

local itemRequests, cosmetics = {}, {}

local function slotKey(bag, slot)
    return bag .. ":" .. slot
end

local function readable(value)
    return not canaccessvalue or canaccessvalue(value)
end

local function itemString(link)
    if readable(link) and type(link) == "string" then return link:match("item:[%-:%d]+") end
end

local function itemID(link)
    local value = itemString(link)
    return value and tonumber(value:match("^item:(%d+)"))
end

local function itemKey(link)
    local key = itemString(link)
    if not key then return end
    local fields = {}
    for field in (key:sub(6) .. ":"):gmatch("([^:]*):") do
        fields[#fields + 1] = tonumber(field) or 0
    end
    -- Unique ID, link level, and viewer spec do not identify the gear variant.
    for i = 8, math.min(10, #fields) do fields[i] = 0 end
    while fields[#fields] == 0 do fields[#fields] = nil end
    return "item:" .. table.concat(fields, ":")
end

local function requestItem(id)
    if id and itemRequests[id] == nil then
        itemRequests[id] = true
        C_Item.RequestLoadItemDataByID(id)
    end
end

local function isCosmetic(id)
    if not id then return false end
    if cosmetics[id] == nil then
        local _, _, _, _, _, class, subclass = C_Item.GetItemInfoInstant(id)
        if class ~= nil then cosmetics[id] = class == 4 and subclass == 5 end
    end
    return cosmetics[id]
end

local function boundFlag(value)
    if readable(value) and type(value) == "boolean" then return value end
end

local function bagRecord(bag, slot)
    local info = C_Container.GetContainerItemInfo(bag, slot)
    if not readable(info) or not info or not readable(info.itemID) then return end
    local link = readable(info.hyperlink) and info.hyperlink
    if not link then link = C_Container.GetContainerItemLink(bag, slot) end
    if itemID(link) then
        local bound = boundFlag(info.isBound)
        if bound ~= nil then return link, bound, nil, "C_Container.GetContainerItemInfo.isBound" end
        if C_Item.IsBound and _G.ItemLocation and _G.ItemLocation.CreateFromBagAndSlot then
            local ok, value = pcall(C_Item.IsBound, _G.ItemLocation:CreateFromBagAndSlot(bag, slot))
            if ok then bound = boundFlag(value) end
            return link, bound, nil, "container isBound unavailable → C_Item.IsBound"
        end
        return link, nil, nil, "container isBound and C_Item.IsBound unavailable"
    end
    return nil, nil, info.itemID
end

Items.SlotKey, Items.Readable, Items.String, Items.ID, Items.Key = slotKey, readable, itemString, itemID, itemKey
Items.IsCosmetic, Items.Request, Items.BoundFlag, Items.BagRecord = isCosmetic, requestItem, boundFlag, bagRecord

ns.OnRefresh(function() cosmetics = {} end)
local function itemResult(event, id, success)
    if not id then return end
    local requested = itemRequests[id]
    if requested and (success or event == "ITEM_DATA_LOAD_RESULT") then itemRequests[id] = false end
    if success and requested then ns.Schedule() end
end
ns.OnEvent("ITEM_DATA_LOAD_RESULT", itemResult)
ns.OnEvent("GET_ITEM_INFO_RECEIVED", itemResult)
