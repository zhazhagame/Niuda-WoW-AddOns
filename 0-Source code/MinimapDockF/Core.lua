--[[
================================================================================
文件名称：Core.lua
模块职责：MinimapDock（小地图收纳盒）核心命名空间、SavedVariables 持久化配置、
          字体与工具函数、斜杠命令与初始化入口。
作者：清纯·牛大 | 版本：v1.0
================================================================================
]]

local AddonName, ns = ...

local MD = {}
ns.MD = MD
_G.MinimapDockF = MD

MD.AddonName = AddonName
MD.Version = "v1.0"

-- 图标管理三态常量
MD.MODE_COLLECT = "collect"  -- 收纳到收纳盒显示（默认）
MD.MODE_HIDE    = "hide"     -- 彻底隐藏不显示
MD.MODE_EXCLUDE = "exclude"  -- 排除收纳，保留为独立小地图标

MD.DEFAULTS = {
    minimapAngle = 155,      -- 总图标在小地图上的默认角度
    perRow = 6,              -- 收纳盒每行显示图标数量
    iconSize = 30,           -- 收纳盒内单个图标大小
    iconGap = 5,             -- 图标间距
    modes = {},              -- [buttonName] = "collect" | "hide" | "exclude"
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

-- 注册斜杠命令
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

-- 启动生命周期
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
