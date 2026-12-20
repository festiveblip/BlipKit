local _, ns = ...
local Rules, Items = ns.Rules, ns.Items
local itemString, itemID, itemKey = Items.String, Items.ID, Items.Key
local requestItem, isCosmetic = Items.Request, Items.IsCosmetic
local TSM = {}
ns.TSMMarkers = TSM
local priceCache, waitingForQuality = {}, {}

function TSM.Active()
    return ns.MarkersEnabled() and ns.IsEnabled("tsm")
end

TSM.icons = {
    vendor = "Interface\\Icons\\INV_Misc_Coin_01",
    disenchant = "Interface\\Icons\\INV_Enchant_Disenchant",
}

local function disenchantable(link)
    local id = itemID(link)
    if not id or isCosmetic(id) then return false end
    local _, _, _, loc, _, class = C_Item.GetItemInfoInstant(id)
    if loc == nil then
        requestItem(id)
        return nil
    end
    if (class ~= 2 and class ~= 4) or loc == "" or loc == "INVTYPE_NON_EQUIP"
        or loc == "INVTYPE_BODY" or loc == "INVTYPE_TABARD" then return false end
    local quality = select(3, C_Item.GetItemInfo(link))
    if quality == nil then
        requestItem(id)
        return nil
    end
    return quality >= 2 and quality < 5
end

function TSM.Value(state, specs)
    if not TSM.Active() then return end
    local link, bound = state.link, state.bound
    local key = itemString(link)
    if not key then return end
    local api = TSM_API
    if not api or not api.ToItemString or not api.GetCustomPriceValue then return end
    local prices = priceCache[key]
    if not prices then
        local ok, item = pcall(api.ToItemString, link)
        if not ok or not item then return end
        local function price(source)
            local success, value = pcall(api.GetCustomPriceValue, source, item)
            if success then return value end
        end
        prices = { market = price("DBMarket"), vendor = price("VendorSell") }
        local eligible = disenchantable(link)
        if eligible then prices.destroy = price("Destroy") end
        if eligible == nil then
            waitingForQuality[itemID(link)] = link
        else
            priceCache[key] = prices
        end
    end
    if (state.prospective or state.key and prices.destroy) and bound ~= true and Enum.ItemBind then
        local bindType = select(14, C_Item.GetItemInfo(link))
        if bindType ~= nil and bindType == Enum.ItemBind.OnAcquire then bound = true end
    end
    if not specs and Rules.disenchantValue(prices.destroy, prices.market, prices.vendor, bound) then
        return "disenchant", prices, bound
    end
    if bound == false and Rules.vendorValue(prices.market, prices.vendor) then return "vendor" end
end

function TSM.Expiration(state)
    if not TSM.Active() then return end
    if state.bound == false and itemString(state.link) then return ns.TSMExpiration(state.link) end
end

function TSM.AddTooltip(tooltip, state, specs)
    local value, prices, bound = TSM.Value(state, specs)
    if value == "disenchant" then
        local coin = _G.GetCoinTextureString or function(amount) return amount .. "c" end
        local line = bound
            and ("Disenchant value: %s · Vendor: %s"):format(coin(prices.destroy), coin(prices.vendor))
            or ("Disenchant value: %s · AH market: %s · Vendor: %s"):format(
                coin(prices.destroy), coin(prices.market), coin(prices.vendor))
        tooltip:AddLine(line, 1, 0.75, 0.35, true)
    elseif value == "vendor" then
        tooltip:AddLine("Vendor value: TSM market is within 10% above vendor sell or lower.", 1, 0.75, 0.35, true)
    end
    local count, limit = TSM.Expiration(state)
    if count then
        tooltip:AddLine(("TSM: expired %d/%d times — won't be posted"):format(count, limit), 1, 0.75, 0.35, true)
    end
end

local function debugItem(link)
    local variant, found, unbound = itemKey(link), false, false
    for _, state in ns.Overlay.ButtonStates() do
        if state.bag ~= nil and state.slot and itemKey(state.link) == variant then
            found = true
            unbound = unbound or state.bound == false
            print(("TSM: bag %d slot %d bound=%s (%s)"):format(
                state.bag, state.slot, tostring(state.bound), state.boundSource or "unknown"))
        end
    end
    if not found then print("TSM: no matching painted bag or bank button; open it to check binding.") end
    local expires = ns.TSMExpiration(link, function(line) print("TSM: " .. line) end)
    if expires and not unbound then print("TSM: no watch on bag/bank buttons without a known unbound item.") end
    if expires and not TSM.Active() then print("TSM: no watch while BlipKit TSM markers are disabled.") end
end

ns.RegisterModule("tsm", { name = "TSM Markers", debug = debugItem })
ns.OnEvent("AUCTION_HOUSE_CLOSED", ns.Schedule)
ns.OnRefresh(function() priceCache = {} end)
local function itemResult(_, id, success)
    if not TSM.Active() or not id or not success then return end
    local waiting = waitingForQuality[id]
    if waiting and select(3, C_Item.GetItemInfo(waiting)) ~= nil then
        waitingForQuality[id] = nil
        ns.Schedule()
    end
end
ns.OnEvent("ITEM_DATA_LOAD_RESULT", itemResult)
ns.OnEvent("GET_ITEM_INFO_RECEIVED", itemResult)
