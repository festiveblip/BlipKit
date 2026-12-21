local ns, coreEvent, button, attrs, preClick, wrapper = {}
local combat, macroBody, macroError, useKeyDown
local secret = {}

local function readFile(path)
    local file = assert(io.open(path))
    local content = file:read("*a")
    file:close()
    return content
end

local binding = "CLICK BlipKitGuideTargetButton:LeftButton"
local bindings = { TAB = binding }
assert(readFile("BlipKit/Bindings.xml"):find('name="' .. binding .. '"', 1, true))

local function xmlButton()
    attrs = {}
    local xml = readFile("BlipKit/GuideTarget.xml")
    assert(xml:find('inherits="SecureActionButtonTemplate"', 1, true))
    assert(xml:find('registerForClicks="LeftButtonUp, LeftButtonDown"', 1, true))
    for name, value in xml:gmatch('<Attribute name="([^"]+)" value="([^"]+)"') do
        attrs[name] = value
    end
    assert(attrs.useOnKeyDown == nil, "Use the player's action-button key-down setting")
    return {
        SetAttribute = function(_, key, value)
            assert(not combat, "Guide Target must not write protected attributes during lockdown")
            attrs[key] = value
        end,
        HookScript = function(_, script, callback)
            assert(script == "PreClick" and not preClick)
            preClick = callback
        end,
    }
end

CreateFrame = function()
    return {
        RegisterEvent = function() end,
        SetScript = function(_, script, callback)
            assert(script == "OnEvent")
            coreEvent = callback
        end,
    }
end
C_Timer = { After = function() end }
SlashCmdList = {}
InCombatLockdown = function() return combat end
issecretvalue = function(value) return rawequal(value, secret) end
GetMacroBody = function(name)
    assert(name == "RXPTargeting")
    if macroError then error("macro inaccessible") end
    return macroBody
end
SecureCmdOptionParse = function(options)
    assert(options == "[combat] combat")
    if combat then return "combat" end
end
SecureHandlerWrapScript = function(frame, script, header, body)
    assert(not combat and frame == button and script == "OnClick" and header == frame and not wrapper)
    wrapper = assert((loadstring or load)(body))
end

local function event(name, ...)
    coreEvent(nil, name, ...)
end

local function tabEdge(down)
    assert(bindings.TAB == binding)
    if preClick then preClick(button, "LeftButton", down) end
    local suffix = (wrapper and wrapper()) and "-combat" or "1"
    if down ~= useKeyDown then return end
    local action = attrs["*type" .. suffix] or attrs.type
    assert(action == "macro", "A simulated click of Polestar can skip its key-down macro")
    return attrs["*macro" .. suffix] or attrs["*macrotext" .. suffix] or attrs.macrotext
end

local function click()
    useKeyDown = useKeyDown or false
    local press, release = tabEdge(true), tabEdge(false)
    assert((press ~= nil) ~= (release ~= nil), "A Tab stroke should run exactly one action")
    return press or release
end

local function login(inCombat)
    combat, preClick, wrapper = inCombat, nil, nil
    button = xmlButton()
    BlipKitGuideTargetButton = button
    ns = {}
    assert(loadfile("BlipKit/Core.lua"))("BlipKit", ns)
    assert(loadfile("BlipKit/GuideTarget.lua"))("BlipKit", ns)
    event("ADDON_LOADED", "BlipKit")
    event("PLAYER_LOGIN")
end

login(false)
assert(ns.IsEnabled("guidetarget") and _G["BINDING_NAME_" .. binding] == "Guide Target")
assert(click() == "/targetenemy")

macroBody = "/targetexact RestedXP mob\n/tm !7"
event("UPDATE_MACROS")
assert(attrs["*macro1"] == "RXPTargeting" and click() == "RXPTargeting")

local polestar = { type = "macro", macrotext = "/cleartarget\n/targetexact Polestar mob" }
PolestarTargetButton = { GetAttribute = function(_, key) return polestar[key] end }
for _, mode in ipairs({ false, true }) do
    useKeyDown = mode
    assert(click() == polestar.macrotext, "Run the hidden target button's macro for either key timing")
end
polestar.macrotext = "/targetexact New Polestar mob"
assert(click() == polestar.macrotext, "Use the live macro after Polestar advances the guide")
polestar.macrotext = nil
assert(click() == "RXPTargeting", "Refresh when the guide advances, without requiring a game event")
polestar.macrotext = secret
assert(click() == "RXPTargeting")
polestar.macrotext = "/targetexact Polestar mob"
polestar.type = secret
assert(click() == "RXPTargeting")
polestar.type = "macro"

assert(click() == polestar.macrotext)
combat = true
assert(click() == "/targetenemy", "Fall back in combat even with a live Polestar macro")
ns.SetModuleEnabled("guidetarget", false)
event("UPDATE_MACROS")
assert(click() == "/targetenemy")
combat = false
event("PLAYER_REGEN_ENABLED")
assert(click() == "/targetenemy", "Disabling the module preserves the default targeting action")
ns.SetModuleEnabled("guidetarget", true)
assert(click() == polestar.macrotext)

PolestarTargetButton = nil
assert(click() == "RXPTargeting")
combat = true
assert(click() == "/targetenemy", "Ignore even a live RestedXP macro during combat")
combat = false
for _, empty in ipairs({ "", " \n ", "//RestedXP - current step has no configured targets", secret }) do
    macroBody = empty
    assert(click() == "/targetenemy")
end
macroError = true
assert(click() == "/targetenemy")
macroError, macroBody = nil, "/targetexact RestedXP mob"

login(true)
assert(not wrapper and click() == "/targetenemy", "A reload in combat starts with the XML default")
combat = false
event("PLAYER_REGEN_ENABLED")
assert(wrapper and click() == "RXPTargeting")
print("Guide Target binding, combat fallback, and guide routing tests passed")
