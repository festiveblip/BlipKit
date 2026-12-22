local addonName, ns = ...
local window, options
local minimap = LibStub("LibDBIcon-1.0")
local defaultMinimapPos = 136.8
local panels, tabs, refreshers = {}, {}, {}
local selected
local accent = { 0.35, 0.86, 0.77 }
local muted = { 0.68, 0.75, 0.81 }

local function fill(parent, layer, r, g, b, a)
    local texture = parent:CreateTexture(nil, layer)
    texture:SetAllPoints()
    texture:SetColorTexture(r, g, b, a or 1)
    return texture
end

local function label(parent, value, font, color)
    local text = ns.CreateFontString(parent, font or "GameFontHighlight")
    text:SetText(value)
    if color then text:SetTextColor(unpack(color)) end
    return text
end

local function place(control, parent, x, y)
    control:SetPoint("TOPLEFT", parent, "TOPLEFT", x, -y)
    return control
end

local function button(parent, value, width, click)
    local control = CreateFrame("Button", nil, parent)
    control:SetSize(width, 28)
    fill(control, "BACKGROUND", 0.15, 0.21, 0.27)
    control:SetHighlightTexture(fill(control, "HIGHLIGHT", 0.35, 0.86, 0.77, 0.18))
    control.text = label(control, value)
    control:SetFontString(control.text)
    control.text:SetPoint("CENTER")
    control:SetScript("OnClick", click)
    return control
end

local function watch(refresh)
    refreshers[#refreshers + 1] = refresh
    refresh()
end

function ns.RefreshSettings()
    if not window or not window:IsShown() then return end
    for _, refresh in ipairs(refreshers) do refresh() end
end

local function checkButton(parent, title, click)
    local control = CreateFrame("CheckButton", nil, parent)
    control:SetSize(20, 20)
    fill(control, "BACKGROUND", 0.17, 0.24, 0.29)
    control:SetHighlightTexture(fill(control, "HIGHLIGHT", 0.35, 0.86, 0.77, 0.22))
    local mark = fill(control, "ARTWORK", unpack(accent))
    mark:ClearAllPoints()
    mark:SetPoint("TOPLEFT", 4, -4)
    mark:SetPoint("BOTTOMRIGHT", -4, 4)
    control:SetCheckedTexture(mark)
    if title then
        local text = label(control, title)
        text:SetPoint("LEFT", control, "RIGHT", 8, 0)
        control:SetHitRectInsets(0, -text:GetStringWidth() - 8, 0, 0)
    end
    control:SetScript("OnClick", function(self) click(not not self:GetChecked()) end)
    return control
end

local function checkbox(parent, title, x, y, get, set)
    local control = place(checkButton(parent, title, function(checked)
        set(checked)
        ns.RefreshSettings()
    end), parent, x, y)
    watch(function() control:SetChecked(get()) end)
    return control
end

local function editBox(parent)
    local input = CreateFrame("EditBox", nil, parent)
    input:SetFontObject(GameFontHighlight)
    ns.SetFont(input)
    input:SetTextInsets(8, 8, 0, 0)
    input:SetAutoFocus(false)
    fill(input, "BACKGROUND", 0.09, 0.13, 0.17)
    return input
end

local function entry(parent, title, y, width, apply, get, allowEmpty)
    place(label(parent, title, "GameFontHighlightSmall", muted), parent, 0, y)
    local input = place(editBox(parent), parent, 0, y + 20)
    input:SetSize(width, 28)
    local function submit()
        local value = input:GetText():match("^%s*(.-)%s*$")
        input:ClearFocus()
        if allowEmpty or value ~= "" then apply(value) end
        if get then input:SetText(get() or "") end
    end
    input:SetScript("OnEnterPressed", submit)
    input:SetScript("OnEscapePressed", function(self)
        self:ClearFocus()
        if get then self:SetText(get() or "") end
    end)
    if get then watch(function()
        if not input:HasFocus() then input:SetText(get() or "") end
    end) end
    return input, submit
end

local function paragraph(parent, value, y)
    local text = place(label(parent, value, nil, muted), parent, 0, y)
    text:SetWidth(515)
    text:SetJustifyH("LEFT")
    return text
end

local function run(command)
    return function() ns.RunCommand(command) end
end

local function selectPage(id)
    if selected then
        panels[selected]:Hide()
        tabs[selected].active:Hide()
    end
    selected = id
    panels[id]:Show()
    tabs[id].active:Show()
    ns.RefreshSettings()
end

local function addPage(parent, id, title, summary, index, spacing)
    local control = place(button(parent, title, 164, function() selectPage(id) end), parent, 18, 86 + index * spacing)
    control.text:ClearAllPoints()
    control.text:SetPoint("LEFT", 12, 0)
    control.active = fill(control, "ARTWORK", unpack(accent))
    control.active:ClearAllPoints()
    control.active:SetPoint("TOPLEFT")
    control.active:SetPoint("BOTTOMLEFT")
    control.active:SetWidth(3)
    control.active:Hide()
    tabs[id] = control

    local page = CreateFrame("Frame", nil, parent)
    page:SetPoint("TOPLEFT", 202, -80)
    page:SetPoint("BOTTOMRIGHT", -16, 20)
    place(label(page, title, "GameFontNormalLarge", accent), page, 0, 0)
    paragraph(page, summary, 27)
    panels[id] = page
    page:Hide()
    return page
end

local function registerLauncher()
    local launcher = LibStub("LibDataBroker-1.1"):NewDataObject(addonName, {
        type = "launcher",
        label = addonName,
        icon = "Interface\\AddOns\\" .. addonName .. "\\Data\\MinimapIcon",
        OnClick = function(_, mouseButton)
            if mouseButton == "LeftButton" then ns.OpenSettings() end
        end,
        OnTooltipShow = function(tooltip)
            tooltip:AddLine(addonName)
            tooltip:AddLine("Left-click to open settings.", 1, 1, 1)
        end,
    })
    -- Collectors that scan at login still need a frame for a hidden launcher.
    local hidden = options.hide
    options.hide = false
    minimap:Register(addonName, launcher, options)
    options.hide = hidden
    if hidden then minimap:Hide(addonName) end
end

local function general(page)
    checkbox(page, "Show item markers and tooltip lines", 0, 62, ns.MarkersEnabled, ns.SetMarkersEnabled)
    paragraph(page, "Applies to Gear Upgrades and TSM Markers without disabling their modules.", 89)
    checkbox(page, "Show the BlipKit minimap button", 0, 123, function() return not options.hide end, function(show)
        options.hide = not show
        if show then
            -- Keep any anchor set by a minimap button collector.
            minimap:GetMinimapButton(addonName):Show()
        else
            minimap:Hide(addonName)
        end
    end)
    place(button(page, "Reset button position", 156, function()
        options.minimapPos = defaultMinimapPos
        local launcherButton = minimap:GetMinimapButton(addonName)
        if launcherButton and launcherButton:GetParent() == Minimap then
            launcherButton:ClearAllPoints()
            minimap:SetButtonToPosition(launcherButton, options.minimapPos)
        end
    end), page, 0, 156)
    place(button(page, "Refresh markers", 140, run("refresh")), page, 0, 212)
    place(button(page, "Print status", 112, run("status")), page, 150, 212)
    local _, diagnose = entry(page, "Item diagnostics (paste an item link or item:ID)", 270, 340, function(value)
        ns.RunCommand("debug " .. value)
    end)
    place(button(page, "Inspect item", 112, diagnose), page, 350, 290)
    paragraph(page, "Diagnostics appear in chat. Settings are saved per character.", 340)
end

local summaries = {
    gear = "Mark your best owned gear across equipment, bags, and your last scanned bank.",
    tsm = "Mark disenchant, vendor, and expiration signals from TradeSkillMaster.",
    dungeons = "Browse dungeon and raid drops and compare them with your own gear.",
    dialogkey = "Use a primary key and number keys to respond to dialog choices.",
    guidetarget = "Use one key for Polestar, RestedXP, and normal enemy targeting.",
    procs = "Watch player buffs and customize how their alerts appear.",
    onyxia = "Play a sound and show a raid warning when the Onyxia world buff is applied or refreshed to two hours.",
    combattext = "See likely misses, resists, and immunities, plus estimated Hurricane hits.",
    killindicator = "Show remaining DoT damage and estimate Ferocious Bite damage.",
    trinkets = "Use or swap equipped trinkets from a movable two-slot bar.",
    fishing = "Swap fishing gear and use one action key to cast and catch.",
    lootrolls = "Show the group's choices and how many players are still waiting on each loot roll.",
    chat = "Save your main's chat setup and apply it on your alts.",
}

local function chatControls(controls)
    local sources, index, selectedSource = {}, 1
    local function browse(offset)
        if #sources == 0 then return end
        index = (index - 1 + offset) % #sources + 1
        selectedSource = sources[index]
        ns.RefreshSettings()
    end
    local function act(action)
        if selectedSource then ns.RunCommand("chat " .. action .. " " .. selectedSource) end
    end
    place(button(controls, "Save from this character", 206, run("chat save")), controls, 0, 0)
    paragraph(controls, "Saving again replaces this character's previous snapshot.", 38)
    local caption = paragraph(controls, "", 88)
    local previous = place(button(controls, "Previous", 88, function() browse(-1) end), controls, 0, 118)
    local nextSource = place(button(controls, "Next", 68, function() browse(1) end), controls, 98, 118)
    local apply = place(button(controls, "Apply snapshot", 132, function() act("apply") end), controls, 0, 163)
    local delete = place(button(controls, "Delete snapshot", 132, function() act("delete") end), controls, 142, 163)
    paragraph(controls, "Applying a snapshot replaces this character's chat setup. Save it first if you want a backup.", 206)
    watch(function()
        sources = ns.ChatCopy.List()
        index = 1
        for i, source in ipairs(sources) do
            if source == selectedSource then index = i break end
        end
        selectedSource = sources[index]
        caption:SetText(selectedSource and ("Snapshot %d of %d: %s"):format(index, #sources, selectedSource)
            or "No saved chat snapshots.")
        previous:SetEnabled(#sources > 1)
        nextSource:SetEnabled(#sources > 1)
        apply:SetEnabled(selectedSource ~= nil)
        delete:SetEnabled(selectedSource ~= nil)
    end)
end

local function addControls(id, page, settings, controls)
    if id == "gear" or id == "tsm" then
        paragraph(controls, "Item markers also require the global item markers switch in General.", 0)
        place(button(controls, "Refresh markers", 140, run("refresh")), controls, 0, 34)
    elseif id == "dungeons" then
        place(button(controls, "Open Dungeon Browser", 182, function()
            window:Hide()
            ns.Dungeons.Open()
        end), controls, 0, 0)
    elseif id == "dialogkey" then
        local _, apply = entry(controls, "Primary key (e.g. SPACE, F8, or OFF)", 0, 235, function(value)
            ns.RunCommand("dialogkey key " .. value)
        end, function() return settings.key or "OFF" end)
        place(button(controls, "Apply", 70, apply), controls, 245, 20)
        checkbox(controls, "Use number keys 1–9 for dialog choices", 0, 66,
            function() return settings.numberKeys end, run("dialogkey numberkeys"))
    elseif id == "guidetarget" then
        paragraph(controls, "Bind Guide Target under Key Bindings → AddOns → BlipKit. You can use Tab.", 0)
        paragraph(controls, "Uses Polestar’s targeting macro for steps with targets, then RXPTargeting if available. In combat or when disabled, it targets the nearest enemy.", 37)
    elseif id == "procs" then
        local popout = place(button(page, "Pop out", 86, function()
            window:Hide()
            ns.ProcAlerts.OpenSettings()
        end), page, 450, 53)
        watch(function() popout:SetShown(settings.enabled) end)
        local proc = place(CreateFrame("Frame", nil, controls), controls, -16, -48)
        proc:SetSize(560, 369)
        ns.ProcAlerts.BuildSettings(proc, {
            button = function(parent, width, text, click)
                local control = button(parent, text, width, click)
                control:SetHeight(24)
                return control
            end,
            toggle = checkButton,
            input = editBox,
        })
    elseif id == "onyxia" then
        paragraph(controls, "The raid-warning sound plays on the Master channel. A buff you already have when you log in, reload, or change zones won't trigger it.", 0)
        paragraph(controls, "A new buff alerts normally. A refresh to two hours alerts only if less than 90 minutes remained.", 40)
    elseif id == "killindicator" then
        checkbox(controls, "Show Ferocious Bite damage", 0, 0, function() return settings.bite end,
            ns.KillIndicatorBite.setEnabled)
    elseif id == "combattext" then
        checkbox(controls, "Log Combat Text events in chat", 0, 150, function() return settings.debug end,
            ns.CombatText.SetDebug)
        local moveAnchor = place(button(controls, "", 210, function()
            ns.RunCommand(ns.CombatText.IsAnchorUnlocked() and "ct lock" or "ct unlock")
        end), controls, 0, 0)
        watch(function()
            moveAnchor.text:SetText(ns.CombatText.IsAnchorUnlocked() and "Lock the Combat Text anchor"
                or "Unlock the Combat Text anchor")
        end)
        place(button(controls, "Reset anchor position", 160, run("combattext reset")), controls, 0, 35)
        local caption = place(label(controls, "", nil, muted), controls, 0, 85)
        local slider = place(CreateFrame("Slider", nil, controls), controls, 0, 109)
        slider:SetSize(210, 20)
        slider:SetOrientation("HORIZONTAL")
        slider:SetMinMaxValues(ns.CombatText.minFontSize, ns.CombatText.maxFontSize)
        slider:SetValueStep(1)
        slider:SetObeyStepOnDrag(true)
        local track = fill(slider, "BACKGROUND", 0.17, 0.24, 0.29)
        track:ClearAllPoints()
        track:SetPoint("LEFT")
        track:SetPoint("RIGHT")
        track:SetHeight(4)
        local thumb = slider:CreateTexture(nil, "ARTWORK")
        thumb:SetSize(14, 20)
        thumb:SetColorTexture(unpack(accent))
        slider:SetThumbTexture(thumb)
        watch(function()
            slider:SetValue(settings.fontSize)
            caption:SetText(("Font size: %d"):format(settings.fontSize))
        end)
        slider:SetScript("OnValueChanged", function(_, value)
            ns.CombatText.SetFontSize(value)
            caption:SetText(("Font size: %d"):format(settings.fontSize))
        end)
    elseif id == "trinkets" then
        checkbox(controls, "Show the trinket bar", 0, 0, function() return settings.shown end, run("trinkets"))
        checkbox(controls, "Lock the trinket bar in place", 0, 35, function() return settings.locked end,
            function(checked) ns.RunCommand(checked and "trinkets lock" or "trinkets unlock") end)
        checkbox(controls, "Stack trinkets vertically", 0, 70, function() return settings.vertical end,
            function(checked) ns.RunCommand(checked and "trinkets vertical" or "trinkets horizontal") end)
        place(button(controls, "Reset bar position", 140, run("trinkets reset")), controls, 0, 110)
    elseif id == "fishing" then
        local mode = place(button(controls, "Start Fishing Mode", 160, run("fishing")), controls, 0, 0)
        watch(function() mode.text:SetText(settings.active and "Stop Fishing Mode" or "Start Fishing Mode") end)
        checkbox(controls, "Show the draggable fishing HUD", 0, 44, function() return settings.hud end,
            run("fishing hud"))
        checkbox(controls, "Enable auto-loot during Fishing Mode", 0, 77,
            function() return settings.autoLoot end, ns.Fishing.SetAutoLoot)
        local function binding(title, y, command, get)
            local _, apply = entry(controls, title, y, 235, function(value)
                ns.RunCommand("fishing " .. command .. " " .. value)
            end, get)
            place(button(controls, "Apply", 70, apply), controls, 245, y + 20)
        end
        binding("Cast / catch key (e.g. MOUSEWHEELDOWN)", 115, "key", function() return settings.actionKey end)
        binding("Toggle Fishing Mode key (e.g. F8)", 176, "togglekey",
            function() return GetBindingKey and GetBindingKey("BLIPKIT_FISHING_TOGGLE") end)
        local _, save = entry(controls, "Fishing gear slots (optional, e.g. head hands feet)", 237, 290,
            function(value) ns.RunCommand("fishing save " .. value) end, nil, true)
        place(button(controls, "Save gear", 94, save), controls, 300, 257)
        place(button(controls, "Clear set", 90, run("fishing clear")), controls, 404, 257)
    elseif id == "chat" then
        chatControls(controls)
    end
end

local function buildWindow()
    window = CreateFrame("Frame", "BlipKitSettingsWindow", UIParent)
    window:Hide()
    window:SetScript("OnHide", function() ns.CombatText.SetAnchorUnlocked(false) end)
    window:SetSize(782, 502)
    window:SetPoint("CENTER")
    window:SetScale(math.min(1, UIParent:GetWidth() / 806, UIParent:GetHeight() / 526))
    window:SetFrameStrata("DIALOG")
    window:SetClampedToScreen(true)
    window:SetMovable(true)
    window:EnableMouse(true)
    fill(window, "BACKGROUND", 0.06, 0.09, 0.13)
    table.insert(UISpecialFrames, window:GetName())

    local header = CreateFrame("Frame", nil, window)
    header:SetPoint("TOPLEFT")
    header:SetPoint("TOPRIGHT")
    header:SetHeight(64)
    fill(header, "BACKGROUND", 0.10, 0.15, 0.20)
    header:EnableMouse(true)
    header:RegisterForDrag("LeftButton")
    header:SetScript("OnDragStart", function() window:StartMoving() end)
    header:SetScript("OnDragStop", function() window:StopMovingOrSizing() end)
    place(label(header, addonName, "GameFontNormalHuge", accent), header, 19, 12)
    place(label(header, "SETTINGS  /  PER CHARACTER", "GameFontHighlightSmall", muted), header, 20, 43)
    local close = button(header, "Close", 65, function() window:Hide() end)
    close:SetPoint("RIGHT", -16, 0)

    local order, modules, settings = ns.ModuleSettings()
    local spacing = math.min(34, math.floor(376 / (#order + 1)))
    general(addPage(window, "general", "General", "Manage shared settings and item diagnostics.", 0, spacing))
    for index, id in ipairs(order) do
        local page = addPage(window, id, modules[id].name, summaries[id] or "", index, spacing)
        local controls = CreateFrame("Frame", nil, page)
        controls:SetPoint("TOPLEFT", 0, -94)
        controls:SetPoint("BOTTOMRIGHT")
        local toggle = checkbox(page, "Enable " .. modules[id].name, 0, 56, function() return ns.IsEnabled(id) end,
            function(checked) ns.SetModuleEnabled(id, checked) end)
        if id == "combattext" then
            toggle:SetScript("OnEnter", function(self)
                GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                GameTooltip:SetText("Hurricane counts are estimates based on visible enemy nameplates only.", 1, 1, 1, 1, true)
                GameTooltip:Show()
            end)
            toggle:SetScript("OnLeave", function() GameTooltip:Hide() end)
        end
        local disabled = paragraph(page, "Enable this module to use its controls.", 98)
        watch(function()
            controls:SetShown(settings[id].enabled)
            disabled:SetShown(not settings[id].enabled)
        end)
        addControls(id, page, settings[id], controls)
    end
    local sparkles = addPage(window, "sparkles", "Sparkles",
        "Highlight nearby interactable objects and keep native quest-loot sparkles on.", #order + 1, spacing)
    paragraph(sparkles, "Always on. Custom effects pause in combat and during Fishing Mode.", 66)
    selectPage("general")
end

function ns.OpenSettings()
    if not options then return end
    if not window then buildWindow() end
    window:Show()
    window:Raise()
    ns.RefreshSettings()
end

local function registerCategory()
    local modern = Settings and Settings.RegisterCanvasLayoutCategory and Settings.RegisterAddOnCategory
    if not modern and not InterfaceOptions_AddCategory then return end
    local panel = CreateFrame("Frame", "BlipKitAddonOptions", UIParent)
    panel.name = addonName
    panel:Hide()
    place(label(panel, addonName, "GameFontNormalLarge"), panel, 20, 24)
    place(label(panel, "Manage BlipKit modules, shortcuts, and minimap settings."), panel, 20, 59)
    place(button(panel, "Open BlipKit Settings", 174, function()
        local host = modern and SettingsPanel or InterfaceOptionsFrame
        if host and host:IsShown() then HideUIPanel(host) end
        ns.OpenSettings()
    end), panel, 20, 94)
    if modern then
        local category = Settings.RegisterCanvasLayoutCategory(panel, addonName)
        Settings.RegisterAddOnCategory(category)
        panel.categoryID = category:GetID()
    else
        InterfaceOptions_AddCategory(panel)
    end
end

ns.OnEvent("PLAYER_LOGIN", function()
    BlipKitDB.minimap = BlipKitDB.minimap or {}
    options = BlipKitDB.minimap
    if type(options.minimapPos) ~= "number" then
        options.minimapPos = type(options.angle) == "number" and math.deg(options.angle) % 360 or defaultMinimapPos
    end
    options.angle = nil
    registerLauncher()
    registerCategory()
end)

ns.OnEvent("UPDATE_BINDINGS", ns.RefreshSettings)
ns.OnEvent("PLAYER_REGEN_ENABLED", function() C_Timer.After(0, ns.RefreshSettings) end)
