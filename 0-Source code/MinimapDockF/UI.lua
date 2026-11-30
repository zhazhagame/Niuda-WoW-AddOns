--[[
================================================================================
文件名称：UI.lua
模块职责：构建 MinimapDock（小地图收纳盒）的全部界面：
          1. 小地图总按钮（牛大专属 Logo，左键展开收纳盒、右键打开管理列表）；
          2. 极简图标收纳盒网格；
          3. 极简管理面板（每行一个插件图标 +「收纳 / 隐藏 / 独立」三态按钮）。
作者：清纯·牛大 | 版本：v1.0
================================================================================
]]

local _, ns = ...
local MD = ns.MD

local MINIMAP_RADIUS = 80

-- 创建扁平暗色小按钮
local function CreateFlatBtn(parent, w, h, text)
    local fontPath = MD.GetFont()
    local bt = CreateFrame("Button", nil, parent, "BackdropTemplate")
    bt:SetSize(w, h)
    bt:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8x8",
        edgeFile = "Interface\\Buttons\\WHITE8x8",
        edgeSize = 1,
    })
    bt:SetBackdropColor(0.12, 0.13, 0.16, 0.9)
    bt:SetBackdropBorderColor(0.30, 0.32, 0.36, 0.9)

    local fs = bt:CreateFontString(nil, "OVERLAY")
    fs:SetPoint("CENTER")
    fs:SetFont(fontPath, 11.5, "OUTLINE")
    fs:SetTextColor(0.85, 0.85, 0.88)
    fs:SetText(text or "")
    bt:SetFontString(fs)
    bt.label = fs

    function bt:SetStateColor(active, r, g, b)
        self._active = active
        if active then
            self:SetBackdropColor(r * 0.35, g * 0.35, b * 0.35, 0.95)
            self:SetBackdropBorderColor(r, g, b, 1.0)
            self.label:SetTextColor(1, 1, 1)
        else
            self:SetBackdropColor(0.12, 0.13, 0.16, 0.88)
            self:SetBackdropBorderColor(0.28, 0.30, 0.34, 0.85)
            self.label:SetTextColor(0.70, 0.70, 0.74)
        end
    end

    bt:SetScript("OnEnter", function(self)
        if not self._active then
            self:SetBackdropColor(0.20, 0.22, 0.27, 0.95)
            self:SetBackdropBorderColor(0.50, 0.65, 0.85, 0.95)
        end
    end)
    bt:SetScript("OnLeave", function(self)
        if not self._active then
            self:SetBackdropColor(0.12, 0.13, 0.16, 0.88)
            self:SetBackdropBorderColor(0.28, 0.30, 0.34, 0.85)
        end
    end)

    return bt
end

-- 更新总按钮在小地图边缘的角度
function MD.UpdateMasterButtonPosition()
    if not MD.MasterButton or not Minimap then return end
    local rad = math.rad((MD.db and MD.db.minimapAngle) or 155)
    local radius = ((Minimap:GetWidth() or 198) / 2) + 8
    local x = math.cos(rad) * radius
    local y = math.sin(rad) * radius
    MD.MasterButton:ClearAllPoints()
    MD.MasterButton:SetPoint("CENTER", Minimap, "CENTER", x, y)
end

-- 收纳盒悬停自动收起监控（仅在非点击固定状态下生效）
local hoverWatcher = CreateFrame("Frame")
hoverWatcher:Hide()
local hoverLeaveElapsed = 0
local HOVER_HIDE_DELAY = 0.45

local function PositionDrawerLeft()
    if not MD.DrawerFrame or not MD.MasterButton then return end
    MD.DrawerFrame:ClearAllPoints()
    MD.DrawerFrame:SetPoint("RIGHT", MD.MasterButton, "LEFT", -6, 0)
end

-- 向左打开收纳盒（pinned=true 为点击固定，false 为悬停临时展开）
function MD.OpenDrawer(pinned)
    if not MD.DrawerFrame then return end
    if pinned then
        MD.drawerPinned = true
    end
    MD.ScanAndApply()
    PositionDrawerLeft()
    MD.DrawerFrame:Show()
    hoverLeaveElapsed = 0
    if not MD.drawerPinned then
        hoverWatcher:Show()
    else
        hoverWatcher:Hide()
    end
end

function MD.CloseDrawer()
    MD.drawerPinned = false
    hoverWatcher:Hide()
    if MD.DrawerFrame then
        MD.DrawerFrame:Hide()
    end
end

function MD.ToggleDrawer()
    if not MD.DrawerFrame then return end
    if MD.DrawerFrame:IsShown() and MD.drawerPinned then
        MD.CloseDrawer()
    else
        MD.OpenDrawer(true)
    end
end

hoverWatcher:SetScript("OnUpdate", function(self, elapsed)
    if not MD.DrawerFrame or not MD.DrawerFrame:IsShown() or MD.drawerPinned then
        self:Hide()
        return
    end
    local overMaster = MD.MasterButton and MD.MasterButton:IsMouseOver()
    local overDrawer = MD.DrawerFrame:IsMouseOver()
    if overMaster or overDrawer then
        hoverLeaveElapsed = 0
    else
        hoverLeaveElapsed = hoverLeaveElapsed + elapsed
        if hoverLeaveElapsed >= HOVER_HIDE_DELAY then
            MD.CloseDrawer()
        end
    end
end)

function MD.ToggleManager()
    if not MD.ManagerFrame then return end
    if MD.ManagerFrame:IsShown() then
        MD.ManagerFrame:Hide()
    else
        MD.ScanAndApply()
        MD.ManagerFrame:Show()
    end
end

-- 刷新管理面板中的图标列表
function MD.RefreshManagerList()
    local f = MD.ManagerFrame
    if not f or not f.scrollChild then return end

    local fontPath = MD.GetFont()
    f.rows = f.rows or {}

    local total = #MD.buttons
    local cntCollect, cntHide, cntExclude = 0, 0, 0

    for i, entry in ipairs(MD.buttons) do
        local mode = MD.GetButtonMode(entry.name)
        if mode == MD.MODE_COLLECT then cntCollect = cntCollect + 1
        elseif mode == MD.MODE_HIDE then cntHide = cntHide + 1
        else cntExclude = cntExclude + 1 end

        local row = f.rows[i]
        if not row then
            row = CreateFrame("Frame", nil, f.scrollChild, "BackdropTemplate")
            row:SetSize(320, 30)
            row:SetPoint("TOPLEFT", f.scrollChild, "TOPLEFT", 0, -(i - 1) * 33)
            row:SetBackdrop({
                bgFile = "Interface\\Buttons\\WHITE8x8",
                edgeFile = "Interface\\Buttons\\WHITE8x8",
                edgeSize = 1,
            })
            row:SetBackdropColor(0.08, 0.09, 0.11, 0.85)
            row:SetBackdropBorderColor(0.20, 0.22, 0.26, 0.8)

            local icon = row:CreateTexture(nil, "ARTWORK")
            icon:SetSize(22, 22)
            icon:SetPoint("LEFT", 6, 0)
            icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
            row.icon = icon

            local nameFs = row:CreateFontString(nil, "OVERLAY")
            nameFs:SetPoint("LEFT", icon, "RIGHT", 8, 0)
            nameFs:SetSize(134, 16)
            nameFs:SetFont(fontPath, 12, "OUTLINE")
            nameFs:SetJustifyH("LEFT")
            nameFs:SetWordWrap(false)
            nameFs:SetTextColor(0.95, 0.95, 0.95)
            row.nameFs = nameFs

            local btnCollect = CreateFlatBtn(row, 44, 22, "收纳")
            btnCollect:SetPoint("RIGHT", row, "RIGHT", -100, 0)
            row.btnCollect = btnCollect

            local btnHide = CreateFlatBtn(row, 44, 22, "隐藏")
            btnHide:SetPoint("LEFT", btnCollect, "RIGHT", 4, 0)
            row.btnHide = btnHide

            local btnExclude = CreateFlatBtn(row, 44, 22, "独立")
            btnExclude:SetPoint("LEFT", btnHide, "RIGHT", 4, 0)
            row.btnExclude = btnExclude

            f.rows[i] = row
        end

        row.icon:SetTexture(entry.iconTexture or 134400)
        row.nameFs:SetText(entry.displayName)

        row.btnCollect:SetStateColor(mode == MD.MODE_COLLECT, 0.25, 0.88, 0.35)
        row.btnHide:SetStateColor(mode == MD.MODE_HIDE, 0.65, 0.65, 0.70)
        row.btnExclude:SetStateColor(mode == MD.MODE_EXCLUDE, 0.25, 0.72, 1.0)

        local btnName = entry.name
        row.btnCollect:SetScript("OnClick", function()
            MD.PlayClickSound()
            MD.SetButtonMode(btnName, MD.MODE_COLLECT)
        end)
        row.btnHide:SetScript("OnClick", function()
            MD.PlayClickSound()
            MD.SetButtonMode(btnName, MD.MODE_HIDE)
        end)
        row.btnExclude:SetScript("OnClick", function()
            MD.PlayClickSound()
            MD.SetButtonMode(btnName, MD.MODE_EXCLUDE)
        end)

        row:Show()
    end

    -- 隐藏多余行
    for i = total + 1, #f.rows do
        f.rows[i]:Hide()
    end

    f.scrollChild:SetHeight(math.max(1, total * 33))
    f.summaryText:SetText(string.format("共发现 %d 个图标：|cff44ee66收纳 %d|r  |cffaaaaaa隐藏 %d|r  |cff44bbff独立 %d|r",
        total, cntCollect, cntHide, cntExclude))

    if f.perRowBtns then
        for cols, bt in pairs(f.perRowBtns) do
            bt:SetStateColor((MD.db.perRow or 6) == cols, 0.25, 0.75, 1.0)
        end
    end
end

-- 初始化小地图总按钮、收纳盒与管理窗口
function MD.InitUI()
    local fontPath = MD.GetFont()

    -- 1. 小地图总按钮
    if Minimap then
        local bt = CreateFrame("Button", "MinimapDockFMasterButton", Minimap)
        bt:SetSize(32, 32)
        bt:SetFrameStrata("MEDIUM")
        bt:SetFrameLevel(9)
        bt:RegisterForClicks("LeftButtonUp", "RightButtonUp")
        bt:RegisterForDrag("LeftButton")
        bt:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

        local bg = bt:CreateTexture(nil, "BACKGROUND")
        bg:SetSize(20, 20)
        bg:SetPoint("CENTER", 0, 0)
        bg:SetTexture("Interface\\Minimap\\UI-Minimap-Background")

        local icon = bt:CreateTexture(nil, "ARTWORK")
        icon:SetSize(20, 20)
        icon:SetPoint("CENTER", 0, 0)
        icon:SetTexture("Interface\\AddOns\\MinimapDockF\\Media\\niuda_logo.png")
        icon:SetTexCoord(0.06, 0.94, 0.06, 0.94)

        local border = bt:CreateTexture(nil, "OVERLAY")
        border:SetSize(53, 53)
        border:SetPoint("TOPLEFT", 0, 0)
        border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")

        bt:SetScript("OnDragStart", function(self)
            self:SetScript("OnUpdate", function()
                local mx, my = Minimap:GetCenter()
                local cx, cy = GetCursorPosition()
                local scale = Minimap:GetEffectiveScale()
                cx, cy = cx / scale, cy / scale
                MD.db.minimapAngle = math.deg(math.atan2(cy - my, cx - mx))
                MD.UpdateMasterButtonPosition()
            end)
        end)
        bt:SetScript("OnDragStop", function(self)
            self:SetScript("OnUpdate", nil)
        end)

        bt:SetScript("OnClick", function(_, button)
            MD.PlayClickSound()
            if button == "LeftButton" then
                MD.ToggleDrawer()
            elseif button == "RightButton" then
                MD.ToggleManager()
            end
        end)

        bt:SetScript("OnEnter", function(self)
            -- 悬停向左自动展开收纳盒
            if not (MD.DrawerFrame and MD.DrawerFrame:IsShown()) then
                MD.OpenDrawer(false)
            end
            GameTooltip:SetOwner(self, "ANCHOR_NONE")
            GameTooltip:ClearAllPoints()
            GameTooltip:SetPoint("TOPLEFT", self, "BOTTOMRIGHT", 4, -4)
            GameTooltip:ClearLines()
            GameTooltip:AddLine("|cffC79C6E[牛大]|r 小地图收纳盒", 1, 1, 1)
            GameTooltip:AddLine("悬停：打开", 0.45, 0.95, 0.55)
            GameTooltip:AddLine("左键：打开", 1, 0.85, 0.3)
            GameTooltip:AddLine("右键：设置", 1, 0.85, 0.3)
            GameTooltip:Show()
        end)
        bt:SetScript("OnLeave", GameTooltip_Hide)

        MD.MasterButton = bt
        MD.UpdateMasterButtonPosition()
    end

    -- 2. 展开式图标收纳盒
    local drawer = CreateFrame("Frame", "MinimapDockFDrawerFrame", UIParent, "BackdropTemplate")
    drawer:SetSize(180, 48)
    drawer:SetFrameStrata("DIALOG")
    drawer:SetClampedToScreen(true)
    drawer:EnableMouse(true)
    drawer:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8x8",
        edgeFile = "Interface\\Buttons\\WHITE8x8",
        edgeSize = 1,
    })
    drawer:SetBackdropColor(0.04, 0.045, 0.06, 0.92)
    drawer:SetBackdropBorderColor(0.78, 0.61, 0.43, 0.75)
    drawer:Hide()
    drawer:SetScript("OnHide", function()
        MD.drawerPinned = false
        hoverWatcher:Hide()
    end)
    tinsert(UISpecialFrames, "MinimapDockFDrawerFrame")
    MD.DrawerFrame = drawer

    local emptyText = drawer:CreateFontString(nil, "OVERLAY")
    emptyText:SetPoint("CENTER")
    emptyText:SetFont(fontPath, 12, "OUTLINE")
    emptyText:SetTextColor(0.65, 0.65, 0.70)
    emptyText:SetText("暂无收纳的图标")
    emptyText:Hide()
    MD.DrawerEmptyText = emptyText

    -- 3. 简洁管理列表窗口
    local mgr = CreateFrame("Frame", "MinimapDockFManagerFrame", UIParent, "BackdropTemplate")
    mgr:SetSize(372, 420)
    mgr:SetPoint("CENTER")
    mgr:SetFrameStrata("HIGH")
    mgr:SetClampedToScreen(true)
    mgr:SetMovable(true)
    mgr:EnableMouse(true)
    mgr:RegisterForDrag("LeftButton")
    mgr:SetScript("OnDragStart", mgr.StartMoving)
    mgr:SetScript("OnDragStop", mgr.StopMovingOrSizing)
    mgr:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8x8",
        edgeFile = "Interface\\Buttons\\WHITE8x8",
        edgeSize = 1,
    })
    mgr:SetBackdropColor(0.035, 0.04, 0.05, 0.94)
    mgr:SetBackdropBorderColor(0.78, 0.61, 0.43, 0.75)
    mgr:Hide()
    tinsert(UISpecialFrames, "MinimapDockFManagerFrame")
    MD.ManagerFrame = mgr

    -- 标题栏
    local tIcon = mgr:CreateTexture(nil, "ARTWORK")
    tIcon:SetSize(18, 18)
    tIcon:SetPoint("TOPLEFT", 10, -7)
    tIcon:SetTexture("Interface\\AddOns\\MinimapDockF\\Media\\niuda_color_logo.png")
    tIcon:SetTexCoord(0.06, 0.94, 0.06, 0.94)

    local tText = mgr:CreateFontString(nil, "OVERLAY")
    tText:SetPoint("LEFT", tIcon, "RIGHT", 6, 0)
    tText:SetFont(fontPath, 13.5, "OUTLINE")
    tText:SetTextColor(1, 0.92, 0.60)
    tText:SetText("|cffC79C6E[牛大]|r 小地图图标管理")

    local closeBt = CreateFrame("Button", nil, mgr, "UIPanelCloseButton")
    closeBt:SetPoint("TOPRIGHT", 2, 2)
    closeBt:SetSize(26, 26)

    -- 顶部操作栏
    local scanBtn = CreateFlatBtn(mgr, 76, 22, "重新扫描")
    scanBtn:SetPoint("TOPLEFT", 12, -34)
    scanBtn:SetScript("OnClick", function()
        MD.PlayClickSound()
        MD.ScanAndApply()
    end)

    local perRowLabel = mgr:CreateFontString(nil, "OVERLAY")
    perRowLabel:SetPoint("LEFT", scanBtn, "RIGHT", 14, 0)
    perRowLabel:SetFont(fontPath, 11.5, "OUTLINE")
    perRowLabel:SetTextColor(0.82, 0.82, 0.86)
    perRowLabel:SetText("每行图标：")

    mgr.perRowBtns = {}
    local lastBt
    for _, cols in ipairs({ 6, 7, 8 }) do
        local bt = CreateFlatBtn(mgr, 28, 22, tostring(cols))
        if not lastBt then
            bt:SetPoint("LEFT", perRowLabel, "RIGHT", 2, 0)
        else
            bt:SetPoint("LEFT", lastBt, "RIGHT", 4, 0)
        end
        bt:SetScript("OnClick", function()
            MD.PlayClickSound()
            MD.db.perRow = cols
            MD.ApplyAllModes()
        end)
        mgr.perRowBtns[cols] = bt
        lastBt = bt
    end

    -- 使用帮助按钮与弹窗
    local helpBtn = CreateFlatBtn(mgr, 62, 22, "使用帮助")
    helpBtn:SetPoint("TOPRIGHT", mgr, "TOPRIGHT", -12, -34)
    helpBtn:SetScript("OnClick", function()
        MD.PlayClickSound()
        if MD.HelpFrame then
            if MD.HelpFrame:IsShown() then
                MD.HelpFrame:Hide()
            else
                MD.HelpFrame:Show()
            end
        end
    end)

    local help = CreateFrame("Frame", "MinimapDockFHelpFrame", UIParent, "BackdropTemplate")
    help:SetSize(390, 320)
    help:SetPoint("CENTER", 0, 20)
    help:SetFrameStrata("DIALOG")
    help:SetClampedToScreen(true)
    help:SetMovable(true)
    help:EnableMouse(true)
    help:RegisterForDrag("LeftButton")
    help:SetScript("OnDragStart", help.StartMoving)
    help:SetScript("OnDragStop", help.StopMovingOrSizing)
    help:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8x8",
        edgeFile = "Interface\\Buttons\\WHITE8x8",
        edgeSize = 1,
    })
    help:SetBackdropColor(0.04, 0.045, 0.06, 0.96)
    help:SetBackdropBorderColor(0.78, 0.61, 0.43, 0.90)
    help:Hide()
    tinsert(UISpecialFrames, "MinimapDockFHelpFrame")
    MD.HelpFrame = help

    local hIcon = help:CreateTexture(nil, "ARTWORK")
    hIcon:SetSize(20, 20)
    hIcon:SetPoint("TOPLEFT", 12, -10)
    hIcon:SetTexture("Interface\\AddOns\\MinimapDockF\\Media\\niuda_color_logo.png")
    hIcon:SetTexCoord(0.06, 0.94, 0.06, 0.94)

    local hTitle = help:CreateFontString(nil, "OVERLAY")
    hTitle:SetPoint("LEFT", hIcon, "RIGHT", 6, 0)
    hTitle:SetFont(fontPath, 14, "OUTLINE")
    hTitle:SetTextColor(1, 0.92, 0.60)
    hTitle:SetText("|cffC79C6E[牛大]|r 小地图收纳盒·无限版 — 使用帮助")

    local hClose = CreateFrame("Button", nil, help, "UIPanelCloseButton")
    hClose:SetPoint("TOPRIGHT", 2, 2)
    hClose:SetSize(26, 26)

    local hSep = help:CreateTexture(nil, "ARTWORK")
    hSep:SetHeight(1)
    hSep:SetPoint("TOPLEFT", 12, -38)
    hSep:SetPoint("TOPRIGHT", -12, -38)
    hSep:SetColorTexture(0.78, 0.61, 0.43, 0.45)

    local hBody = help:CreateFontString(nil, "OVERLAY")
    hBody:SetPoint("TOPLEFT", 14, -48)
    hBody:SetWidth(362)
    hBody:SetJustifyH("LEFT")
    hBody:SetSpacing(4)
    hBody:SetFont(fontPath, 12, "OUTLINE")
    hBody:SetTextColor(0.90, 0.92, 0.95)
    hBody:SetText(
        "|cffffd100一、小地图宝箱总按钮|r\n"
        .. "• 鼠标悬停：自动向左展开收纳盒，移开 0.45 秒自动收起\n"
        .. "• 左键点击：固定展开 / 收起收纳盒（按 Esc 可关闭）\n"
        .. "• 右键点击：打开 / 关闭本管理设置面板\n"
        .. "• 左键拖拽：沿小地图边缘自由移动位置（自动保存）\n\n"
        .. "|cffffd100二、三态图标管理|r\n"
        .. "• |cff44ee66收纳|r：收入宝箱网格统一排布（默认，支持每行 6/7/8）\n"
        .. "• |cffaaaaaa隐藏|r：彻底隐藏不显示\n"
        .. "• |cff44bbff独立|r：无损还原回小地图边缘自由拖动\n\n"
        .. "|cffffd100三、常用斜杠命令|r\n"
        .. "• /mdockf — 开关设置面板  • /mdockf toggle — 开关收纳盒\n"
        .. "• /mdockf scan — 重新扫描 • /mdockf reset — 重置位置与状态"
    )

    -- 统计提示
    local summaryText = mgr:CreateFontString(nil, "OVERLAY")
    summaryText:SetPoint("TOPLEFT", 12, -62)
    summaryText:SetFont(fontPath, 11.5, "OUTLINE")
    summaryText:SetTextColor(0.85, 0.85, 0.88)
    mgr.summaryText = summaryText

    -- 滚动列表容器
    local scroll = CreateFrame("ScrollFrame", "MinimapDockFScrollFrame", mgr, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", 12, -82)
    scroll:SetPoint("BOTTOMRIGHT", -30, 14)

    local scrollChild = CreateFrame("Frame", nil, scroll)
    scrollChild:SetSize(320, 1)
    scroll:SetScrollChild(scrollChild)
    mgr.scrollChild = scrollChild
end
