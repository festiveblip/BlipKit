local _, ns = ...
local DungeonLoot, Scoring = ns.DungeonLoot, ns.Scoring
local Dungeons = {}
ns.Dungeons = Dungeons

local window, instances, selected, dropdown, scroll, content, status
local api, lines, verdict, sourceProvider, settings
local rows, requested = {}, {}
local width, rowHeight = 592, 28

local function label(parent, template, text)
    local font = ns.CreateFontString(parent, template)
    font:SetText(text or "")
    return font
end

local function backdrop(frame, r, g, b)
    local color = frame:CreateTexture(nil, "BACKGROUND")
    color:SetAllPoints()
    color:SetColorTexture(r, g, b, 0.98)
end

local function resolve(id)
    local name, link, _, _, _, _, _, _, equipLoc, icon = C_Item.GetItemInfo(id)
    if name and equipLoc == "" then return end
    if name and link then return { name = name, link = link, icon = icon } end
    if requested[id] == false then return end
    if requested[id] == nil then
        requested[id] = true
        C_Item.RequestLoadItemDataByID(id)
    end
    return nil, true
end

local function rowAt(index, y)
    local row = rows[index]
    if not row then
        row = CreateFrame("Button", nil, content)
        row:SetSize(width, rowHeight)
        row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
        row:SetScript("OnEnter", function(self)
            if not self.link then return end
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetHyperlink(self.link)
            GameTooltip:Show()
        end)
        row:SetScript("OnLeave", function(self)
            if GameTooltip:GetOwner() == self then GameTooltip:Hide() end
        end)
        row:SetScript("OnClick", function(self)
            if self.link then _G.HandleModifiedItemClick(self.link) end
        end)
        row.icon = row:CreateTexture(nil, "ARTWORK")
        row.icon:SetPoint("LEFT", 12, 0)
        row.icon:SetSize(20, 20)
        row.name = label(row, "GameFontHighlight")
        row.name:SetJustifyH("LEFT")
        row.gains = {}
        for i = 1, #Scoring.specs do
            local icon = row:CreateTexture(nil, "ARTWORK")
            icon:SetPoint("LEFT", 331 + (i - 1) * 82, 0)
            icon:SetSize(14, 14)
            icon:SetTexture(Scoring.icons[Scoring.specs[i]])
            local gain = label(row, "GameFontHighlightSmall")
            gain:SetPoint("LEFT", icon, "RIGHT", 5, 0)
            gain:SetTextColor(0.52, 0.95, 0.67)
            row.gains[i] = { icon = icon, text = gain }
        end
        rows[index] = row
    end
    row:ClearAllPoints()
    row:SetPoint("TOPLEFT", content, "TOPLEFT", 0, -y)
    row:Show()
    return row
end

local function paintRow(row, title, item)
    row.link = item and item.link
    row.icon:SetTexture(item and item.icon)
    row.icon:SetShown(item ~= nil)
    row.name:ClearAllPoints()
    row.name:SetPoint("LEFT", item and 40 or 12, 0)
    row.name:SetWidth(item and 285 or width - 24)
    row.name:SetText(item and item.link or title)
    row.name:SetTextColor(1, item and 1 or 0.81, item and 1 or 0.46)
    for i, badge in ipairs(row.gains) do
        local gain = item and item.gains[i]
        badge.icon:SetShown(gain ~= nil)
        badge.text:SetText(gain and ("%+.1f"):format(gain) or "")
    end
end

local function difficultyColor(level, playerLevel)
    local color = GetQuestDifficultyColor and GetQuestDifficultyColor(level)
    if color then
        local r, g, b = color.r, color.g, color.b
        return r, g, b, r == g and g == b and r < 1
    end
    local difference = level - playerLevel
    if difference >= 5 then return 1, 0.1, 0.1 end
    if difference >= 3 then return 1, 0.5, 0.25 end
    if difference >= -2 then return 1, 0.82, 0 end
    local trivialRange = UnitQuestTrivialLevelRange and UnitQuestTrivialLevelRange("player")
    if difference >= -(trivialRange or 5) then return 0.25, 0.75, 0.25 end
    return 0.5, 0.5, 0.5, true
end

local function coloredLevel(level, r, g, b)
    return ("|cff%02x%02x%02x%d|r"):format(math.floor(r * 255 + 0.5), math.floor(g * 255 + 0.5),
        math.floor(b * 255 + 0.5), level)
end

local function instanceLabel(instance, playerLevel)
    if instance.min == math.huge or not playerLevel or playerLevel < 1 then return instance.label end
    local r, g, b, trivial = difficultyColor(instance.max, playerLevel)
    local range = coloredLevel(instance.max, r, g, b)
    if instance.min ~= instance.max then
        range = coloredLevel(instance.min, difficultyColor(instance.min, playerLevel)) .. "-" .. range
    end
    return instance.name .. " (" .. range .. ")", trivial
end

local function updateCatalog()
    local getSources = api and api.GetSources
    if instances and sourceProvider == getSources then return end
    sourceProvider = getSources
    instances = DungeonLoot.catalog(ns.lootDB.inst, ns.gfItemText, getSources)
    if selected then
        local name = selected.name
        selected = nil
        for _, instance in ipairs(instances) do
            if instance.name == name then selected = instance break end
        end
    end
    dropdown:GenerateMenu()
end

local function render(resetScroll)
    if not window or not window:IsShown() then return end
    updateCatalog()
    local index, y = 0, 0
    if not api then
        status:SetText("Load Forever Leveling BiS (API v4 or newer) to see dungeon upgrades.")
    elseif not next(lines or {}) then
        status:SetText("Enable Balance, Feral Cat or Feral Bear lines in Forever Leveling BiS.")
    elseif not selected then
        status:SetText("Select a dungeon or raid to find upgrades.")
    elseif #selected.groups == 0 then
        status:SetText("No confirmed Forever drops are recorded for this instance.")
    else
        local groups, count, loading = DungeonLoot.upgrades(selected, resolve, verdict)
        if count == 0 then
            status:SetText(loading and "Waiting for item data…" or "No upgrades for your configured specs.")
        else
            status:SetText(("%d %s%s"):format(count, count == 1 and "upgrade" or "upgrades",
                loading and " · waiting for item data…" or ""))
        end
        for _, group in ipairs(groups) do
            index = index + 1
            paintRow(rowAt(index, y), group.name)
            y = y + rowHeight
            for _, item in ipairs(group.items) do
                index = index + 1
                paintRow(rowAt(index, y), nil, item)
                y = y + rowHeight
            end
            y = y + 8
        end
    end
    for i = index + 1, #rows do rows[i]:Hide() end
    content:SetHeight(math.max(1, y))
    scroll:SetVerticalScroll(resetScroll and 0 or math.min(scroll:GetVerticalScroll(), scroll:GetVerticalScrollRange()))
end

local function selectInstance(instance)
    selected = instance
    render(true)
end

local function itemResult(_, _, id)
    if not requested[id] then return end
    requested[id] = false
    if not window:IsShown() or window.refreshQueued then return end
    window.refreshQueued = true
    C_Timer.After(0.15, function()
        window.refreshQueued = false
        render()
    end)
end

local function build()
    window = CreateFrame("Frame", "BlipKitDungeons", _G.UIParent, "BackdropTemplate")
    window:SetSize(650, 530)
    window:SetPoint("CENTER")
    window:SetFrameStrata("DIALOG")
    window:SetClampedToScreen(true)
    window:SetMovable(true)
    window:EnableMouse(true)
    window:SetBackdrop({
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 14,
    })
    window:SetBackdropBorderColor(0.49, 0.57, 0.67)
    backdrop(window, 0.07, 0.09, 0.12)
    window:RegisterEvent("ITEM_DATA_LOAD_RESULT")
    window:RegisterEvent("GET_ITEM_INFO_RECEIVED")
    window:SetScript("OnEvent", itemResult)
    table.insert(_G.UISpecialFrames, window:GetName())

    local header = CreateFrame("Frame", nil, window)
    header:SetPoint("TOPLEFT", 12, -8)
    header:SetPoint("TOPRIGHT", -38, -8)
    header:SetHeight(38)
    header:EnableMouse(true)
    header:RegisterForDrag("LeftButton")
    header:SetScript("OnDragStart", function() window:StartMoving() end)
    header:SetScript("OnDragStop", function() window:StopMovingOrSizing() end)
    label(header, "GameFontNormalLarge", "Dungeon upgrades"):SetPoint("LEFT", 8, 0)
    local close = CreateFrame("Button", nil, window, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", -4, -4)

    dropdown = CreateFrame("DropdownButton", nil, window, "WowStyle1DropdownTemplate")
    dropdown:SetPoint("TOPLEFT", 20, -48)
    dropdown:SetSize(390, 28)
    dropdown:SetDefaultText("Select a dungeon or raid")
    ns.SetFont(dropdown.Text)
    dropdown:SetSelectionText(function()
        if selected then return instanceLabel(selected, UnitLevel("player")) end
    end)
    dropdown:SetupMenu(function(_, root)
        local function style(frame) ns.SetFont(frame.fontString or frame.Text) end
        root:SetScrollMode(360)
        local section, playerLevel = nil, UnitLevel("player")
        for _, instance in ipairs(instances or {}) do
            local text, trivial = instanceLabel(instance, playerLevel)
            if not (settings.hideLowLevel and instance.kind == "dungeon" and trivial) then
                if instance.kind ~= section then
                    section = instance.kind
                    root:CreateTitle(section == "dungeon" and "Dungeons" or "Raids"):AddInitializer(style)
                end
                root:CreateRadio(text, function(entry) return selected == entry end, selectInstance, instance)
                    :AddInitializer(style)
            end
        end
        if not section and settings.hideLowLevel then root:CreateTitle("No matching dungeons or raids"):AddInitializer(style) end
    end)

    local hideLowLevel = CreateFrame("CheckButton", nil, window, "UICheckButtonTemplate")
    hideLowLevel:SetSize(24, 24)
    hideLowLevel:SetPoint("LEFT", dropdown, "RIGHT", 8, 0)
    hideLowLevel:SetChecked(settings.hideLowLevel)
    local hideLabel = label(hideLowLevel, "GameFontHighlightSmall", "Hide low-level dungeons")
    hideLabel:SetPoint("LEFT", hideLowLevel, "RIGHT", 4, 0)
    hideLowLevel:SetHitRectInsets(0, -hideLabel:GetStringWidth() - 4, 0, 0)
    hideLowLevel:SetScript("OnClick", function(self)
        settings.hideLowLevel = not not self:GetChecked()
        dropdown:GenerateMenu()
    end)

    status = label(window, "GameFontHighlightSmall")
    status:SetPoint("TOPLEFT", 20, -86)
    status:SetTextColor(0.75, 0.82, 0.89)

    local columnBar = CreateFrame("Frame", nil, window)
    columnBar:SetPoint("TOPLEFT", 20, -111)
    columnBar:SetSize(width, 26)
    backdrop(columnBar, 0.13, 0.17, 0.22)
    label(columnBar, "GameFontHighlightSmall", "Boss / item"):SetPoint("LEFT", 12, 0)
    for i, spec in ipairs(Scoring.specs) do
        local icon = columnBar:CreateTexture(nil, "ARTWORK")
        icon:SetPoint("LEFT", 331 + (i - 1) * 82, 0)
        icon:SetSize(16, 16)
        icon:SetTexture(Scoring.icons[spec])
        local text = spec == "Balance" and spec or spec:match("%S+$")
        label(columnBar, "GameFontHighlightSmall", text):SetPoint("LEFT", icon, "RIGHT", 4, 0)
    end

    scroll = CreateFrame("ScrollFrame", nil, window, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", 20, -140)
    scroll:SetPoint("BOTTOMRIGHT", -36, 43)
    backdrop(scroll, 0.055, 0.07, 0.095)
    content = CreateFrame("Frame", nil, scroll)
    content:SetSize(width, 1)
    scroll:SetScrollChild(content)
    local credit = label(window, "GameFontDisableSmall", "Drop data: ForeverDB.net (https://foreverdb.net)")
    credit:SetPoint("BOTTOMLEFT", 20, 16)
    window:Hide()
end

function Dungeons.refresh(provider, configured, compare)
    api, lines, verdict = provider, configured, compare
    render()
end

local function display(name, toggle, provider, configured, compare)
    if not window then build() end
    api, lines, verdict = provider, configured, compare
    updateCatalog()
    if name ~= "" then
        local match
        for _, instance in ipairs(instances) do
            if instance.name:lower() == name:lower() then match = instance break end
        end
        if match then
            selected = match
        else
            print("No dungeon or raid named " .. name .. ". Select an instance from the list.")
        end
    elseif toggle and window:IsShown() then
        window:Hide()
        return
    end
    window:Show()
    dropdown:GenerateMenu()
    render(true)
end

function Dungeons.Open()
    display("", false, ns.GearUpgrades.Comparison())
end

function Dungeons.toggle(name, provider, configured, compare)
    display(name, true, provider, configured, compare)
end

local function toggle(name)
    Dungeons.toggle(name, ns.GearUpgrades.Comparison())
end

ns.RegisterModule("dungeons", {
    name = "Dungeon Browser",
    help = "dungeons [name] (alias: dg)",
    commands = { dungeons = toggle, dg = toggle },
    init = function(saved)
        settings = saved
        if settings.hideLowLevel == nil then settings.hideLowLevel = false end
    end,
    setEnabled = function(enabled)
        if not enabled and window then window:Hide() end
    end,
})

ns.OnEvent("PLAYER_LEVEL_UP", function()
    if window and window:IsShown() then dropdown:GenerateMenu() end
end)

ns.OnRefresh(function()
    if ns.IsEnabled("dungeons") then Dungeons.refresh(ns.GearUpgrades.Comparison()) end
end)
