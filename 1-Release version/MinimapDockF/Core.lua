-- Copyright (c) 2026 清纯·牛大. All Rights Reserved. See LICENSE.txt.
local AddonName, ns = ...

local MD = {}
ns.MD = MD
_G.MinimapDockF = MD

MD.AddonName = AddonName
MD.Version = "v1.0"

MD.MODE_COLLECT = "collect"
MD.MODE_HIDE    = "hide"
MD.MODE_EXCLUDE = "exclude"

MD.DEFAULTS = {
    minimapAngle = 155,
    perRow = 6,
    iconSize = 30,
    iconGap = 5,
    modes = {},
}

function MD.GetFont()
    local locale = GetLocale()
    if locale == "zhCN" then
        return "Fonts\\ARKai_T.ttf"
    elseif locale == "zhTW" then
        return "Fonts\\blei00d.TTF"
    end
    return STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF"
end

function MD.PlayClickSound()
    if PlaySound then
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
    end
end

function MD.Print(msg)
    DEFAULT_CHAT_FRAME:AddMessage("|cffC79C6E[牛大]|r |cff00BFFF[小地图收纳盒]|r " .. tostring(msg))
end

function MD.InitDB()
    if type(MinimapDockFDB) ~= "table" then
        MinimapDockFDB = {}
    end
    for k, v in pairs(MD.DEFAULTS) do
        if MinimapDockFDB[k] == nil then
            MinimapDockFDB[k] = type(v) == "table" and {} or v
        end
    end
    if type(MinimapDockFDB.modes) ~= "table" then
        MinimapDockFDB.modes = {}
    end
    MD.db = MinimapDockFDB
end

function MD.RegisterSlashCommands()
    SLASH_MINIMAPDOCKF1 = "/mdockf"
    SLASH_MINIMAPDOCKF2 = "/mdock"
    SLASH_MINIMAPDOCKF3 = "/mmb"
    SlashCmdList["MINIMAPDOCKF"] = function(msg)
        local cmd = strlower(strtrim(msg or ""))
        if cmd == "" or cmd == "config" or cmd == "opt" then
            if MD.ToggleManager then MD.ToggleManager() end
        elseif cmd == "toggle" or cmd == "drawer" then
            if MD.ToggleDrawer then MD.ToggleDrawer() end
        elseif cmd == "scan" then
            if MD.ScanAndApply then
                MD.ScanAndApply()
                MD.Print("已重新扫描小地图图标。")
            end
        elseif cmd == "reset" then
            wipe(MD.db.modes)
            MD.db.minimapAngle = MD.DEFAULTS.minimapAngle
            MD.db.perRow = MD.DEFAULTS.perRow
            if MD.UpdateMasterButtonPosition then MD.UpdateMasterButtonPosition() end
            if MD.ScanAndApply then MD.ScanAndApply() end
            MD.Print("已重置所有图标状态与总按钮位置。")
        else
            MD.Print("命令列表：")
            MD.Print("  /mdock — 打开/关闭图标管理面板")
            MD.Print("  /mdock toggle — 展开/收起小地图收纳盒")
            MD.Print("  /mdock scan — 重新扫描小地图上的插件图标")
            MD.Print("  /mdock reset — 重置所有图标状态与位置")
        end
    end
end

local boot = CreateFrame("Frame")
boot:RegisterEvent("ADDON_LOADED")
boot:RegisterEvent("PLAYER_LOGIN")
boot:SetScript("OnEvent", function(self, event, arg1)
    if event == "ADDON_LOADED" and arg1 == AddonName then
        MD.InitDB()
        self:UnregisterEvent("ADDON_LOADED")
    elseif event == "PLAYER_LOGIN" then
        self:UnregisterEvent("PLAYER_LOGIN")
        if MD.InitUI then MD.InitUI() end
        if MD.InitCollector then MD.InitCollector() end
        MD.RegisterSlashCommands()
    end
end)
