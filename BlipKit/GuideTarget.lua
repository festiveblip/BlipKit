local _, ns = ...
local button = _G.BlipKitGuideTargetButton
local restedMacro = "RXPTargeting"
local wired

_G["BINDING_NAME_CLICK BlipKitGuideTargetButton:LeftButton"] = "Guide Target"

local function read(getter, ...)
    if getter then
        local ok, value = pcall(getter, ...)
        if ok and ns.CanAccess(value) then return value end
    end
end

local function hasAction(text)
    return type(text) == "string" and
        (text:match("^%s*/[^/%s]") or text:match("\n%s*/[^/%s]")) ~= nil
end

local function refresh()
    if not button or InCombatLockdown() then return end
    if not wired then
        SecureHandlerWrapScript(button, "OnClick", button, [[
            if SecureCmdOptionParse("[combat] combat") then return "combat" end
        ]])
        button:HookScript("PreClick", refresh)
        wired = true
    end

    local polestar, macro
    if ns.IsEnabled("guidetarget") then
        local target = _G.PolestarTargetButton
        if target and read(target.GetAttribute, target, "type") == "macro" and
            hasAction(read(target.GetAttribute, target, "macrotext")) then
            polestar = target
        elseif hasAction(read(GetMacroBody, restedMacro)) then
            macro = restedMacro
        end
    end

    button:SetAttribute("clickbutton", polestar)
    button:SetAttribute("*macro1", macro)
    button:SetAttribute("type", polestar and "click" or "macro")
end

ns.RegisterModule("guidetarget", {
    name = "Guide Target",
    setEnabled = refresh,
})

ns.OnEvent("PLAYER_LOGIN", refresh)
ns.OnEvent("PLAYER_REGEN_ENABLED", refresh)
ns.OnEvent("UPDATE_MACROS", refresh)
