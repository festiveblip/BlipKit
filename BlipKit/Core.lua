local addonName, ns = ...
local modules, order, commands, events, updates = {}, {}, {}, {}, {}
local frame = CreateFrame("Frame")
local db, ready, queued

function ns.SetFont(region, size, flags)
    local eui = _G.EllesmereUI
    local path = eui and type(eui.GetFontPath) == "function" and eui.GetFontPath()
    if type(path) ~= "string" or path == "" then path = nil end
    if not size then
        if not path or not region then return end
        local _, inheritedSize, inheritedFlags = region:GetFont()
        if inheritedSize then region:SetFont(path, inheritedSize, inheritedFlags) end
    else
        region:SetFont(path or _G.STANDARD_TEXT_FONT, size, flags)
    end
end

function ns.CreateFontString(parent, template, sublevel)
    local text = parent:CreateFontString(nil, "OVERLAY", template, sublevel)
    ns.SetFont(text)
    return text
end

function ns.CanAccess(value)
    if canaccessvalue then
        if not canaccessvalue(value) then return false end
    elseif issecretvalue and issecretvalue(value) then
        return false
    end
    return not (type(value) == "table" and issecrettable and issecrettable(value))
end

function ns.OnEvent(event, callback)
    if not events[event] then
        events[event] = {}
        frame:RegisterEvent(event)
    end
    table.insert(events[event], callback)
end

function ns.OnRefresh(callback, before)
    table.insert(updates, before and 1 or #updates + 1, callback)
end

function ns.Schedule()
    if queued or not ready then return end
    queued = true
    C_Timer.After(0.2, function()
        queued = false
        for _, update in ipairs(updates) do update() end
    end)
end

function ns.RegisterModule(id, module)
    assert(not modules[id], "Duplicate module: " .. id)
    modules[id] = module
    table.insert(order, id)
    for command, callback in pairs(module.commands or {}) do
        assert(not commands[command], "Duplicate command: " .. command)
        commands[command] = { id = id, run = callback }
    end
end

function ns.IsEnabled(id)
    local settings = db and db.modules[id]
    return settings and settings.enabled
end

function ns.MarkersEnabled()
    return ready and db.markers
end

function ns.SetMarkersEnabled(enabled)
    if not ready or db.markers == enabled then return end
    db.markers = enabled
    ns.Schedule()
end

function ns.SetModuleEnabled(id, enabled)
    local module = modules[id]
    if not ready or not module or enabled == ns.IsEnabled(id) then return end
    db.modules[id].enabled = enabled
    if module.setEnabled then module.setEnabled(enabled) end
    ns.Schedule()
end

function ns.ModuleSettings()
    return order, modules, db.modules
end

local function versionLabel()
    return addonName .. " " .. C_AddOns.GetAddOnMetadata(addonName, "Version")
end

ns.OnEvent("ADDON_LOADED", function(_, name)
    if name ~= addonName then return end
    BlipKitDB = BlipKitDB or {}
    db = BlipKitDB
    if db.markers == nil then db.markers = true end
    db.modules = db.modules or {}
    for _, id in ipairs(order) do
        local module = modules[id]
        local settings = db.modules[id] or {}
        db.modules[id] = settings
        if settings.enabled == nil then settings.enabled = module.defaultEnabled ~= false end
        if module.init then module.init(settings) end
    end
end)

ns.OnEvent("PLAYER_LOGIN", function()
    ready = true
    ns.Schedule()
end)

frame:SetScript("OnEvent", function(_, event, ...)
    for _, callback in ipairs(events[event]) do callback(event, ...) end
end)

SLASH_BLIPKIT1 = "/bk"
SLASH_BLIPKIT2 = "/blip"
local function runCommand(message)
    if not ready then return end
    local command, args = (message or ""):match("^%s*(%S*)%s*(.-)%s*$")
    command = command:lower()
    if command == "" then
        if ns.OpenSettings then ns.OpenSettings() end
    elseif command == "toggle" then
        ns.SetMarkersEnabled(not db.markers)
        print(versionLabel() .. (db.markers and " markers enabled." or " markers disabled."))
    elseif command == "modules" then
        for _, id in ipairs(order) do
            print(("%s (%s): %s"):format(modules[id].name, id, ns.IsEnabled(id) and "enabled" or "disabled"))
        end
    elseif command == "enable" or command == "disable" then
        local id = args:lower()
        local module = modules[id]
        if not module then
            print("Usage: /bk " .. command .. " <module> — see /bk modules")
            return
        end
        local enabled = command == "enable"
        ns.SetModuleEnabled(id, enabled)
        print(module.name .. (enabled and " enabled." or " disabled."))
    elseif command == "refresh" then
        local detail
        for _, id in ipairs(order) do
            if modules[id].refreshDetail then detail = modules[id].refreshDetail() end
        end
        print(versionLabel() .. " refreshing" .. (detail or "") .. ".")
        ns.Schedule()
    elseif command == "status" then
        print(versionLabel() .. (db.markers and " markers enabled." or " markers disabled."))
        for _, id in ipairs(order) do
            if modules[id].status then modules[id].status() end
        end
    elseif command == "debug" then
        if not ns.Items.ID(args) then
            print("Usage: /bk debug <item link>")
            return
        end
        print(versionLabel() .. " " .. args)
        for _, id in ipairs(order) do
            if modules[id].debug then modules[id].debug(args) end
        end
    elseif commands[command] then
        local entry = commands[command]
        if ns.IsEnabled(entry.id) then
            entry.run(args)
        else
            print(("%s is disabled. Use /bk enable %s."):format(modules[entry.id].name, entry.id))
        end
    else
        local help = { "help", "toggle", "refresh", "status", "debug <item link>", "modules",
            "enable <module>", "disable <module>" }
        for _, id in ipairs(order) do
            if modules[id].help then help[#help + 1] = modules[id].help end
        end
        print(versionLabel() .. " — /bk opens settings. Commands: /bk " .. table.concat(help, " | /bk "))
    end
end

function ns.RunCommand(message)
    runCommand(message)
    if ns.RefreshSettings then ns.RefreshSettings() end
end

SlashCmdList.BLIPKIT = ns.RunCommand
