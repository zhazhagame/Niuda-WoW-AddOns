--[[
================================================================================
文件名称：Core.lua
模块职责：插件核心入口、全局命名空间、SavedVariables 持久化配置、
          魔兽世界 3.80.2 (泰坦重铸时光服) 兼容工具函数与斜杠命令注册。
加载顺序：第 1 个加载（为 Data / Scanner / UI / Minimap 提供基础能力）。
================================================================================
]]

local AddonName, ns = ...

local RBC = {}
ns.RBC = RBC
_G.RaidBuffCheck = RBC -- 暴露全局表，方便宏或调试访问

RBC.AddonName = AddonName
RBC.Version = "1.0"

-- 状态常量
RBC.STATE_YES = 1     -- 已点亮（确认拥有）
RBC.STATE_MAYBE = 2   -- 待确认（同职业但尚未检查天赋）
RBC.STATE_NO = 0      -- 灰色（当前缺失）

-- 图标裁切比例（去除默认黑边）
RBC.ICON_TEXCOORD = { 0.08, 0.92, 0.08, 0.92 }

-- 默认配置
RBC.DEFAULTS = {
    point = { "CENTER", "CENTER", 0, 0 },
    scale = 1.0,
    locked = false,
    showBasic = true,
    minimapAngle = 215,
    showMinimap = true,
    shownOnLogin = false,
}

-- 字体选择
function RBC.GetFont()
    local locale = GetLocale()
    if locale == "zhCN" then
        return "Fonts\\ARKai_T.ttf"
    elseif locale == "zhTW" then
        return "Fonts\\blei00d.TTF"
    elseif locale == "koKR" then
        return "Fonts\\2002.TTF"
    elseif locale == "ruRU" then
        return "Fonts\\FRIZQT___CYR.TTF"
    end
    return STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF"
end

-- 兼容 3.80.2 / WLK 的技能 API 封装
function RBC.GetSpellName(spellID)
    if not spellID then return nil end
    if C_Spell and C_Spell.GetSpellName then
        return C_Spell.GetSpellName(spellID)
    elseif GetSpellInfo then
        return (GetSpellInfo(spellID))
    end
end

function RBC.GetSpellIcon(spellID)
    if not spellID then return 134400 end
    local tex
    if C_Spell and C_Spell.GetSpellTexture then
        tex = C_Spell.GetSpellTexture(spellID)
    elseif GetSpellTexture then
        tex = GetSpellTexture(spellID)
    end
    return tex or 134400
end

function RBC.GetSpellLink(spellID)
    if not spellID then return nil end
    if C_Spell and C_Spell.GetSpellLink then
        return C_Spell.GetSpellLink(spellID)
    elseif GetSpellLink then
        return GetSpellLink(spellID)
    end
end

-- 职业颜色
function RBC.GetClassRGB(classFile)
    if classFile then
        if GetClassColor then
            local r, g, b = GetClassColor(classFile)
            if r then return r, g, b end
        end
        if RAID_CLASS_COLORS and RAID_CLASS_COLORS[classFile] then
            local c = RAID_CLASS_COLORS[classFile]
            return c.r, c.g, c.b
        end
    end
    return 1, 1, 1
end

function RBC.GetClassHex(classFile)
    if classFile then
        if GetClassColor then
            local _, _, _, hex = GetClassColor(classFile)
            if hex then return hex end
        end
        if RAID_CLASS_COLORS and RAID_CLASS_COLORS[classFile] then
            return RAID_CLASS_COLORS[classFile].colorStr or "ffffffff"
        end
    end
    return "ffffffff"
end

function RBC.ColorByClass(classFile, text)
    if not text then return "" end
    return "|c" .. RBC.GetClassHex(classFile) .. text .. "|r"
end

function RBC.StripColors(text)
    if not text then return "" end
    return text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
end

function RBC.ShortName(name)
    if not name then return "" end
    return (strsplit("-", name))
end

function RBC.PlayClickSound()
    if PlaySound then
        PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
    end
end

function RBC.Print(msg)
    DEFAULT_CHAT_FRAME:AddMessage("|cff00BFFF[团队增益助手]|r " .. tostring(msg))
end

-- 初始化 SavedVariables
function RBC.InitDB()
    if type(RaidBuffCheckDB) ~= "table" then
        RaidBuffCheckDB = {}
    end
    for k, v in pairs(RBC.DEFAULTS) do
        if RaidBuffCheckDB[k] == nil then
            if type(v) == "table" then
                local copy = {}
                for i, val in ipairs(v) do copy[i] = val end
                RaidBuffCheckDB[k] = copy
            else
                RaidBuffCheckDB[k] = v
            end
        end
    end
    RBC.db = RaidBuffCheckDB
end

-- 聊天框插入文本（支持 Shift+左键发送缺口到聊天栏）
function RBC.InsertToChat(text)
    if not text or text == "" then return end
    local editBox = ChatEdit_GetActiveWindow and ChatEdit_GetActiveWindow()
    if editBox then
        editBox:Insert(text)
    else
        if ChatFrame_OpenChat then
            ChatFrame_OpenChat(text)
        else
            RBC.Print(text)
        end
    end
end

-- 生命周期启动器
local initFrame = CreateFrame("Frame")
initFrame:RegisterEvent("ADDON_LOADED")
initFrame:RegisterEvent("PLAYER_LOGIN")
initFrame:SetScript("OnEvent", function(self, event, arg1)
    if event == "ADDON_LOADED" and arg1 == AddonName then
        RBC.InitDB()
        self:UnregisterEvent("ADDON_LOADED")
    elseif event == "PLAYER_LOGIN" then
        self:UnregisterEvent("PLAYER_LOGIN")
        if RBC.InitData then RBC.InitData() end
        if RBC.InitScanner then RBC.InitScanner() end
        if RBC.InitUI then RBC.InitUI() end
        if RBC.InitMinimap then RBC.InitMinimap() end
        RBC.RegisterSlashCommands()
    end
end)

-- 斜杠命令
function RBC.RegisterSlashCommands()
    SLASH_RAIDBUFFCHECK1 = "/rbc"
    SLASH_RAIDBUFFCHECK2 = "/raidbuff"
    SLASH_RAIDBUFFCHECK3 = "/tzy"
    SlashCmdList["RAIDBUFFCHECK"] = function(msg)
        local raw = strtrim(msg or "")
        local cmd, arg = strsplit(" ", raw, 2)
        cmd = strlower(cmd or "")

        if cmd == "" then
            if RBC.ToggleMainFrame then RBC.ToggleMainFrame() end
        elseif cmd == "show" then
            if RBC.SetMainFrameShown then RBC.SetMainFrameShown(true) end
        elseif cmd == "hide" then
            if RBC.SetMainFrameShown then RBC.SetMainFrameShown(false) end
        elseif cmd == "scan" or cmd == "refresh" then
            if RBC.StartTalentScan then
                RBC.StartTalentScan(true)
            end
        elseif cmd == "test" or cmd == "demo" then
            if RBC.ToggleDemoMode then
                RBC.ToggleDemoMode()
            end
        elseif cmd == "reset" then
            RBC.db.point = { "CENTER", "CENTER", 0, 0 }
            RBC.db.scale = 1.0
            RBC.db.locked = false
            if RBC.ApplyFrameSettings then RBC.ApplyFrameSettings() end
            if RBC.SetMainFrameShown then RBC.SetMainFrameShown(true) end
            RBC.Print("窗口位置与缩放已重置。")
        elseif cmd == "scale" then
            local val = tonumber(arg)
            if val and val >= 0.7 and val <= 1.5 then
                RBC.db.scale = val
                if RBC.ApplyFrameSettings then RBC.ApplyFrameSettings() end
                RBC.Print(string.format("窗口缩放已设为 %.0f%%。", val * 100))
            else
                RBC.Print("用法：/rbc scale 0.7~1.5（例如 /rbc scale 1.1）")
            end
        elseif cmd == "minimap" then
            RBC.db.showMinimap = not RBC.db.showMinimap
            if RBC.UpdateMinimapVisibility then RBC.UpdateMinimapVisibility() end
            RBC.Print(RBC.db.showMinimap and "已显示小地图按钮。" or "已隐藏小地图按钮。")
        else
            RBC.Print("命令列表：")
            RBC.Print("  /rbc — 打开/关闭团队增益面板")
            RBC.Print("  /rbc scan — 立即扫描全团天赋")
            RBC.Print("  /rbc test — 开启/关闭演示模式（单人预览效果）")
            RBC.Print("  /rbc scale 1.0 — 设置窗口缩放（0.7 ~ 1.5）")
            RBC.Print("  /rbc minimap — 显示/隐藏小地图图标")
            RBC.Print("  /rbc reset — 重置窗口位置与缩放")
        end
    end
end
