--[[
================================================================================
文件名称：UI.lua
模块职责：主面板界面构建与刷新，包括：
          - 顶部标题栏与覆盖率徽标；
          - 工具栏（刷新天赋、常规开关、通报/复制缺口、演示模式、锁定）；
          - 双列增益卡片网格（绿=已点亮、琥珀=待确认、灰=缺失）与详细 Tooltip；
          - Shift+左键插入缺口到聊天栏、右键弹窗一键复制招募文本；
          - 底部团队人数/职责/天赋扫描进度状态栏。
加载顺序：第 4 个加载。
================================================================================
]]

local _, ns = ...
local RBC = ns.RBC

local PAD_X = 10
local ROW_W = 166
local ROW_H = 32
local ROW_GAP = 3
local COL_GAP = 8
local FRAME_W = PAD_X * 2 + ROW_W * 2 + COL_GAP -- 360

local HEADER_H = 20
local SEC_TOP_Y = -60
local SEC_MID_Y = -333
local SEC_BOT_Y = -466
local FOOTER_H = 26

local COMPACT_H = 492
local FULL_H = 660

-- 工具函数：创建简洁暗色按钮
local function CreateFlatButton(parent, width, height, text)
    local fontPath = RBC.GetFont()
    local bt = CreateFrame("Button", nil, parent, "BackdropTemplate")
    bt:SetSize(width, height)
    bt:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8x8",
        edgeFile = "Interface\\Buttons\\WHITE8x8",
        edgeSize = 1,
    })
    bt:SetBackdropColor(0.12, 0.13, 0.16, 0.9)
    bt:SetBackdropBorderColor(0.32, 0.35, 0.40, 0.9)

    local fs = bt:CreateFontString(nil, "OVERLAY")
    fs:SetPoint("CENTER", 0, 0)
    fs:SetFont(fontPath, 11.5, "OUTLINE")
    fs:SetTextColor(0.95, 0.86, 0.45)
    fs:SetText(text or "")
    bt:SetFontString(fs)
    bt.label = fs

    bt:SetScript("OnEnter", function(self)
        if not self._active then
            self:SetBackdropColor(0.20, 0.24, 0.30, 0.95)
            self:SetBackdropBorderColor(0.45, 0.72, 1.0, 0.95)
        end
        if self._tooltipTitle then
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            GameTooltip:ClearLines()
            GameTooltip:AddLine(self._tooltipTitle, 1, 1, 1)
            if self._tooltipLines then
                for _, line in ipairs(self._tooltipLines) do
                    GameTooltip:AddLine(line, 0.85, 0.85, 0.85, true)
                end
            end
            GameTooltip:Show()
        end
    end)

    bt:SetScript("OnLeave", function(self)
        if not self._active then
            self:SetBackdropColor(0.12, 0.13, 0.16, 0.9)
            self:SetBackdropBorderColor(0.32, 0.35, 0.40, 0.9)
        end
        GameTooltip:Hide()
    end)

    function bt:SetActiveStyle(active)
        self._active = active
        if active then
            self:SetBackdropColor(0.08, 0.28, 0.42, 0.95)
            self:SetBackdropBorderColor(0.25, 0.75, 1.0, 1.0)
            self.label:SetTextColor(1, 1, 1)
        else
            self:SetBackdropColor(0.12, 0.13, 0.16, 0.9)
            self:SetBackdropBorderColor(0.32, 0.35, 0.40, 0.9)
            self.label:SetTextColor(0.95, 0.86, 0.45)
        end
    end

    return bt
end

-- 格式化成员列表
local function FormatMemberList(items, includeReason)
    local out = {}
    for _, item in ipairs(items) do
        local m = item.member
        local colored = RBC.ColorByClass(m.class, m.shortName or m.name)
        if includeReason then
            local specName = RBC.GetMemberSpecName(m)
            local tag = specName and (specName .. "·" .. item.reason) or item.reason
            table.insert(out, colored .. " |cff999999(" .. tag .. ")|r")
        else
            table.insert(out, colored)
        end
    end
    return table.concat(out, "、")
end

-- 创建复制招募文本弹窗
local function GetCopyDialog()
    if RBC.CopyDialog then return RBC.CopyDialog end
    local fontPath = RBC.GetFont()
    local dlg = CreateFrame("Frame", "RaidBuffCheckCopyDialog", UIParent, "BackdropTemplate")
    dlg:SetSize(400, 140)
    dlg:SetPoint("CENTER")
    dlg:SetFrameStrata("DIALOG")
    dlg:SetMovable(true)
    dlg:EnableMouse(true)
    dlg:RegisterForDrag("LeftButton")
    dlg:SetScript("OnDragStart", dlg.StartMoving)
    dlg:SetScript("OnDragStop", dlg.StopMovingOrSizing)
    dlg:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8x8",
        edgeFile = "Interface\\Buttons\\WHITE8x8",
        edgeSize = 1,
    })
    dlg:SetBackdropColor(0.05, 0.06, 0.08, 0.96)
    dlg:SetBackdropBorderColor(0.2, 0.65, 1.0, 0.9)
    dlg:Hide()

    local title = dlg:CreateFontString(nil, "OVERLAY")
    title:SetPoint("TOPLEFT", 12, -10)
    title:SetFont(fontPath, 13, "OUTLINE")
    title:SetTextColor(0, 0.78, 1)
    title:SetText("团队缺失增益（按 Ctrl+C 复制用于组人喊话）")

    local closeBt = CreateFrame("Button", nil, dlg, "UIPanelCloseButton")
    closeBt:SetPoint("TOPRIGHT", 2, 2)
    closeBt:SetSize(24, 24)

    local boxBg = CreateFrame("Frame", nil, dlg, "BackdropTemplate")
    boxBg:SetPoint("TOPLEFT", 12, -32)
    boxBg:SetPoint("BOTTOMRIGHT", -12, 12)
    boxBg:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8x8",
        edgeFile = "Interface\\Buttons\\WHITE8x8",
        edgeSize = 1,
    })
    boxBg:SetBackdropColor(0.02, 0.02, 0.03, 0.95)
    boxBg:SetBackdropBorderColor(0.3, 0.3, 0.35, 0.8)

    local edit = CreateFrame("EditBox", nil, boxBg)
    edit:SetPoint("TOPLEFT", 6, -6)
    edit:SetPoint("BOTTOMRIGHT", -6, 6)
    edit:SetMultiLine(true)
    edit:SetAutoFocus(true)
    edit:SetFont(fontPath, 12, "")
    edit:SetTextColor(1, 1, 1)
    edit:SetScript("OnEscapePressed", function() dlg:Hide() end)
    dlg.edit = edit

    tinsert(UISpecialFrames, "RaidBuffCheckCopyDialog")
    RBC.CopyDialog = dlg
    return dlg
end

-- 生成缺失增益文本与安全分段数组（用于通报或组人复制，避免按 UTF-8 字节误切中文标点）
function RBC.BuildMissingReport()
    local missingCore = {}
    local missingBasic = {}
    local maybeCount = 0

    local function Collect(groups, target)
        for _, group in ipairs(groups) do
            for _, entry in ipairs(group.entries) do
                local state = RBC.EvaluateEntry(entry)
                if state == RBC.STATE_NO then
                    table.insert(target, entry.text .. "(" .. RBC.StripColors(entry.source) .. ")")
                elseif state == RBC.STATE_MAYBE then
                    maybeCount = maybeCount + 1
                end
            end
        end
    end

    Collect(RBC.CORE_GROUPS, missingCore)
    if RBC.db and RBC.db.showBasic then
        Collect(RBC.BASIC_GROUPS, missingBasic)
    end

    if #missingCore == 0 and #missingBasic == 0 then
        if maybeCount > 0 then
            local msg = "当前暂无明确缺失，仍有 " .. maybeCount .. " 项增益待查（请靠近队友点击重扫天赋）"
            return msg, { msg }
        end
        local msg = "当前团队增益已全部覆盖！"
        return msg, { msg }
    end

    local parts = {}
    local segments = {}
    if #missingCore > 0 then
        table.insert(parts, "缺失核心增益(" .. #missingCore .. ")：" .. table.concat(missingCore, "，"))
        for i, item in ipairs(missingCore) do
            table.insert(segments, (i == 1) and ("缺失核心增益(" .. #missingCore .. ")：" .. item) or item)
        end
    end
    if #missingBasic > 0 then
        table.insert(parts, "缺失常规增益(" .. #missingBasic .. ")：" .. table.concat(missingBasic, "，"))
        for i, item in ipairs(missingBasic) do
            table.insert(segments, (i == 1) and ("缺失常规增益(" .. #missingBasic .. ")：" .. item) or item)
        end
    end
    if maybeCount > 0 then
        local tail = "另有 " .. maybeCount .. " 项待查"
        table.insert(parts, tail)
        table.insert(segments, tail)
    end
    return table.concat(parts, " | "), segments
end

-- 通报或弹窗复制缺失增益
local function HandleBroadcast(button)
    local text, segments = RBC.BuildMissingReport()
    if button == "RightButton" then
        local dlg = GetCopyDialog()
        dlg:Show()
        dlg.edit:SetText(text)
        dlg.edit:HighlightText()
        dlg.edit:SetFocus()
        return
    end

    -- 左键：如果在团队/小队中直接发送频道，否则在聊天框打印
    local channel
    if not RBC.demoMode then
        if IsInRaid() then
            channel = "RAID"
        elseif IsInGroup() then
            channel = "PARTY"
        end
    end

    if channel then
        -- WoW 单条聊天上限 255 字节，按完整条目数组安全组装分段，绝不拆断 UTF-8 中文字符
        local prefix = "[团队增益] "
        if #(prefix .. text) <= 240 then
            SendChatMessage(prefix .. text, channel)
        else
            local lines = {}
            local cur = prefix
            for _, item in ipairs(segments or {}) do
                local sep = (cur == prefix) and "" or "，"
                if #(cur .. sep .. item) > 235 then
                    if cur ~= prefix then
                        table.insert(lines, cur)
                    end
                    cur = prefix .. item
                else
                    cur = cur .. sep .. item
                end
            end
            if cur ~= "" and cur ~= prefix then
                table.insert(lines, cur)
            end
            for i, line in ipairs(lines) do
                C_Timer.After((i - 1) * 0.25, function()
                    SendChatMessage(line, channel)
                end)
            end
        end
    else
        RBC.Print(text)
        RBC.Print("提示：右键点击“通报缺口”可打开一键复制窗口。")
    end
end

-- 创建单个增益卡片
local function CreateBuffRow(parent, entry, x, y)
    local fontPath = RBC.GetFont()
    local row = CreateFrame("Button", nil, parent, "BackdropTemplate")
    row:SetPoint("TOPLEFT", parent, "TOPLEFT", x, y)
    row:SetSize(ROW_W, ROW_H)
    row:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8x8",
        edgeFile = "Interface\\Buttons\\WHITE8x8",
        edgeSize = 1,
    })
    row:SetBackdropColor(0.07, 0.07, 0.08, 0.72)
    row:SetBackdropBorderColor(0.22, 0.22, 0.24, 0.75)
    row:RegisterForClicks("LeftButtonUp")
    row:RegisterForDrag("LeftButton")
    row.entry = entry

    -- 允许拖拽卡片直接移动主窗口
    row:SetScript("OnDragStart", function()
        if not RBC.db.locked and RBC.MainFrame then
            RBC.MainFrame:StartMoving()
        end
    end)
    row:SetScript("OnDragStop", function()
        if RBC.MainFrame then
            RBC.MainFrame:StopMovingOrSizing()
            RBC.SaveFramePosition()
        end
    end)

    -- 左侧图标边框容器
    local iconWrap = CreateFrame("Frame", nil, row, "BackdropTemplate")
    iconWrap:SetPoint("LEFT", row, "LEFT", 4, 0)
    iconWrap:SetSize(25, 25)
    iconWrap:SetBackdrop({
        edgeFile = "Interface\\Buttons\\WHITE8x8",
        edgeSize = 1,
    })
    iconWrap:SetBackdropBorderColor(0.3, 0.3, 0.3, 0.8)
    row.iconWrap = iconWrap

    local icon = iconWrap:CreateTexture(nil, "ARTWORK")
    icon:SetPoint("TOPLEFT", 1, -1)
    icon:SetPoint("BOTTOMRIGHT", -1, 1)
    icon:SetTexture(RBC.GetSpellIcon(entry.spellID))
    icon:SetTexCoord(unpack(RBC.ICON_TEXCOORD))
    row.icon = icon

    -- 增益名称
    local nameText = row:CreateFontString(nil, "OVERLAY")
    nameText:SetPoint("TOPLEFT", iconWrap, "TOPRIGHT", 5, -1)
    nameText:SetSize(102, 14)
    nameText:SetFont(fontPath, 12.5, "OUTLINE")
    nameText:SetJustifyH("LEFT")
    nameText:SetWordWrap(false)
    nameText:SetText(entry.text)
    row.nameText = nameText

    -- 右上状态标记（√ / √2 / ? / ×）
    local stateText = row:CreateFontString(nil, "OVERLAY")
    stateText:SetPoint("TOPRIGHT", row, "TOPRIGHT", -5, -2)
    stateText:SetFont(fontPath, 12, "OUTLINE")
    stateText:SetJustifyH("RIGHT")
    row.stateText = stateText

    -- 底部成员/缺口说明
    local subText = row:CreateFontString(nil, "OVERLAY")
    subText:SetPoint("BOTTOMLEFT", iconWrap, "BOTTOMRIGHT", 5, 1)
    subText:SetSize(128, 12)
    subText:SetFont(fontPath, 10.5, "OUTLINE")
    subText:SetJustifyH("LEFT")
    subText:SetWordWrap(false)
    row.subText = subText

    -- 鼠标悬停高亮与详细 Tooltip
    row:SetScript("OnEnter", function(self)
        if self.state == RBC.STATE_YES then
            self:SetBackdropColor(0.06, 0.40, 0.12, 0.92)
            self:SetBackdropBorderColor(0.30, 0.92, 0.38, 1.0)
        elseif self.state == RBC.STATE_MAYBE then
            self:SetBackdropColor(0.28, 0.21, 0.04, 0.90)
            self:SetBackdropBorderColor(1.0, 0.80, 0.20, 1.0)
        else
            self:SetBackdropColor(0.16, 0.16, 0.18, 0.90)
            self:SetBackdropBorderColor(0.45, 0.45, 0.50, 0.95)
        end

        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:ClearLines()
        GameTooltip:AddLine(self.entry.text, 1, 1, 1)
        if self.entry.desc then
            GameTooltip:AddLine(self.entry.desc, 0.82, 0.82, 0.82, true)
        end
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine("可提供职业：" .. self.entry.source, 1, 0.88, 0.55)

        if self.confirmed and #self.confirmed > 0 then
            GameTooltip:AddLine("当前已拥有：" .. FormatMemberList(self.confirmed, true), 0.25, 1.0, 0.35, true)
        end
        if self.possible and #self.possible > 0 then
            GameTooltip:AddLine("待天赋确认：" .. FormatMemberList(self.possible, true), 1.0, 0.82, 0.20, true)
        end
        if (not self.confirmed or #self.confirmed == 0) and (not self.possible or #self.possible == 0) then
            GameTooltip:AddLine("当前团队缺失该增益", 1.0, 0.30, 0.30)
        end

        GameTooltip:AddLine(" ")
        GameTooltip:AddLine("Shift+左键：将此增益缺口插入聊天框", 0.55, 0.78, 1.0)
        GameTooltip:Show()
    end)

    row:SetScript("OnLeave", function(self)
        self:ApplyVisualState()
        GameTooltip:Hide()
    end)

    -- Shift+左键插入招募文本到聊天栏
    row:SetScript("OnClick", function(self)
        if IsShiftKeyDown() then
            RBC.PlayClickSound()
            local plainSource = RBC.StripColors(self.entry.source)
            if self.state == RBC.STATE_YES then
                RBC.InsertToChat(string.format("已有[%s]：%s", self.entry.text, RBC.StripColors(FormatMemberList(self.confirmed, false))))
            else
                RBC.InsertToChat(string.format("缺[%s](%s)", self.entry.text, plainSource))
            end
        end
    end)

    function row:ApplyVisualState()
        if self.state == RBC.STATE_YES then
            self:SetBackdropColor(0.04, 0.28, 0.08, 0.84)
            self:SetBackdropBorderColor(0.18, 0.72, 0.26, 0.90)
            self.iconWrap:SetBackdropBorderColor(0.22, 0.88, 0.32, 0.95)
            self.icon:SetDesaturated(false)
            self.icon:SetAlpha(1.0)
            self.nameText:SetTextColor(0.88, 1.0, 0.88)
            local count = self.confirmed and #self.confirmed or 1
            self.stateText:SetText(count > 1 and ("√" .. count) or "√")
            self.stateText:SetTextColor(0.22, 1.0, 0.32)
            self.subText:SetText(FormatMemberList(self.confirmed, false))
            self.subText:SetTextColor(0.75, 0.95, 0.75)
        elseif self.state == RBC.STATE_MAYBE then
            self:SetBackdropColor(0.18, 0.13, 0.02, 0.78)
            self:SetBackdropBorderColor(0.72, 0.56, 0.12, 0.85)
            self.iconWrap:SetBackdropBorderColor(0.95, 0.76, 0.18, 0.85)
            self.icon:SetDesaturated(true)
            self.icon:SetAlpha(0.76)
            self.nameText:SetTextColor(1.0, 0.86, 0.38)
            self.stateText:SetText("?")
            self.stateText:SetTextColor(1.0, 0.82, 0.15)
            self.subText:SetText("待查:" .. FormatMemberList(self.possible, false))
            self.subText:SetTextColor(0.96, 0.78, 0.30)
        else
            self:SetBackdropColor(0.07, 0.07, 0.08, 0.72)
            self:SetBackdropBorderColor(0.20, 0.20, 0.23, 0.75)
            self.iconWrap:SetBackdropBorderColor(0.28, 0.28, 0.30, 0.65)
            self.icon:SetDesaturated(true)
            self.icon:SetAlpha(0.38)
            self.nameText:SetTextColor(0.55, 0.55, 0.58)
            self.stateText:SetText("×")
            self.stateText:SetTextColor(0.50, 0.32, 0.32)
            self.subText:SetText("缺:" .. RBC.StripColors(self.entry.source))
            self.subText:SetTextColor(0.46, 0.46, 0.48)
        end
    end

    return row
end

-- 保存窗口位置
function RBC.SaveFramePosition()
    if not RBC.MainFrame or not RBC.db then return end
    local point, _, relativePoint, x, y = RBC.MainFrame:GetPoint(1)
    if point then
        RBC.db.point = { point, relativePoint or point, math.floor(x + 0.5), math.floor(y + 0.5) }
    end
end

-- 应用保存的位置、缩放与展开状态
function RBC.ApplyFrameSettings()
    local f = RBC.MainFrame
    if not f or not RBC.db then return end

    f:SetScale(RBC.db.scale or 1.0)
    f:ClearAllPoints()
    local p = RBC.db.point or RBC.DEFAULTS.point
    f:SetPoint(p[1] or "CENTER", UIParent, p[2] or "CENTER", p[3] or 0, p[4] or 0)

    local showBasic = RBC.db.showBasic
    if f.basicContainer then
        f.basicContainer:SetShown(showBasic)
    end
    f:SetSize(FRAME_W, showBasic and FULL_H or COMPACT_H)

    if f.basicBtn then
        f.basicBtn:SetText(showBasic and "常规:开" or "常规:关")
        f.basicBtn:SetActiveStyle(showBasic)
    end
    if f.lockBtn then
        f.lockBtn:SetText(RBC.db.locked and "已锁" or "解锁")
        f.lockBtn:SetActiveStyle(RBC.db.locked)
    end
    if f.demoBtn then
        f.demoBtn:SetActiveStyle(RBC.demoMode)
    end
    if f.minimapToggleBtn then
        local showMM = RBC.db.showMinimap ~= false
        f.minimapToggleBtn:SetText(showMM and "地图:开" or "地图:关")
        f.minimapToggleBtn:SetActiveStyle(showMM)
    end
end

-- 更新扫描按钮文字状态
function RBC.UpdateScanButtonState(active, current, total)
    local f = RBC.MainFrame
    if not f or not f.scanBtn then return end
    if active and total > 0 then
        f.scanBtn:SetText(string.format("扫描 %d/%d", current, total))
        f.scanBtn:SetActiveStyle(true)
    else
        f.scanBtn:SetText("刷新天赋")
        f.scanBtn:SetActiveStyle(false)
    end
end

-- 刷新整个界面数据与视觉状态
function RBC.RefreshUI()
    local f = RBC.MainFrame
    if not f then return end

    local totalShown = 0
    local litShown = 0

    local function UpdateGroupWidgets(groupWidgets, countInTotal)
        for _, gw in ipairs(groupWidgets) do
            local groupLit = 0
            local groupTotal = #gw.rows
            for _, row in ipairs(gw.rows) do
                local state, confirmed, possible = RBC.EvaluateEntry(row.entry)
                row.state = state
                row.confirmed = confirmed
                row.possible = possible
                row:ApplyVisualState()

                if state == RBC.STATE_YES then
                    groupLit = groupLit + 1
                end
            end

            gw.header:SetText(string.format("%s  |cffaaaaaa(%d/%d)|r", gw.group.title, groupLit, groupTotal))

            if countInTotal then
                totalShown = totalShown + groupTotal
                litShown = litShown + groupLit
            end
        end
    end

    UpdateGroupWidgets(f.coreGroupWidgets, true)
    UpdateGroupWidgets(f.basicGroupWidgets, RBC.db and RBC.db.showBasic)

    -- 更新标题栏覆盖率徽标
    local ratio = totalShown > 0 and (litShown / totalShown) or 0
    local badgeColor
    if ratio >= 0.85 then
        badgeColor = "|cff33ff55"
    elseif ratio >= 0.55 then
        badgeColor = "|cffffd233"
    else
        badgeColor = "|cffff5555"
    end
    f.coverageText:SetText(string.format("%s%d/%d|r", badgeColor, litShown, totalShown))
    RBC.lastCoverageText = string.format("%d/%d", litShown, totalShown)

    -- 更新演示按钮样式
    if f.demoBtn then
        f.demoBtn:SetActiveStyle(RBC.demoMode)
    end

    -- 更新底部团队概况栏
    local summary = RBC.GetRosterSummary()
    local modeLabel
    if RBC.demoMode then
        modeLabel = "|cff33ccff[演示]|r"
    elseif IsInRaid() then
        modeLabel = "团队"
    elseif IsInGroup() then
        modeLabel = "小队"
    else
        modeLabel = "单人"
    end

    f.footerLeft:SetText(string.format("%s %d人  |cff88bbff坦%d|r |cff55ee77治%d|r |cffffaa44近%d|r |cffcc88ff远%d|r",
        modeLabel, summary.total, summary.tanks, summary.healers, summary.melee, summary.caster))

    local inspColor = (summary.inspected >= summary.total and summary.total > 0) and "|cff44ee66" or "|cffffcc44"
    f.footerRight:SetText(string.format("天赋 %s%d/%d|r", inspColor, summary.inspected, summary.total))
    f.footerSummary = summary
end

function RBC.SetMainFrameShown(show)
    if not RBC.MainFrame then return end
    if show then
        RBC.MainFrame:Show()
        RBC.UpdateRoster()
    else
        RBC.MainFrame:Hide()
    end
end

function RBC.ToggleMainFrame()
    if not RBC.MainFrame then return end
    RBC.SetMainFrameShown(not RBC.MainFrame:IsShown())
end

-- 构建主界面
function RBC.InitUI()
    local fontPath = RBC.GetFont()
    local _, playerClass = UnitClass("player")
    local cr, cg, cb = RBC.GetClassRGB(playerClass)

    local f = CreateFrame("Frame", "RaidBuffCheckMainFrame", UIParent, "BackdropTemplate")
    f:SetSize(FRAME_W, FULL_H)
    f:SetFrameStrata("MEDIUM")
    f:SetClampedToScreen(true)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:SetToplevel(true)
    f:RegisterForDrag("LeftButton")
    f:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8x8",
        edgeFile = "Interface\\Buttons\\WHITE8x8",
        edgeSize = 1,
    })
    f:SetBackdropColor(0.03, 0.035, 0.045, 0.90)
    f:SetBackdropBorderColor(cr, cg, cb, 0.65)
    f:Hide()

    f:SetScript("OnDragStart", function(self)
        if not RBC.db.locked then
            self:StartMoving()
        end
    end)
    f:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        RBC.SaveFramePosition()
    end)

    tinsert(UISpecialFrames, "RaidBuffCheckMainFrame")
    RBC.MainFrame = f

    -- 标题栏背景（职业色柔和渐变）
    local titleBg = f:CreateTexture(nil, "BACKGROUND", nil, 1)
    titleBg:SetPoint("TOPLEFT", 1, -1)
    titleBg:SetPoint("BOTTOMRIGHT", f, "TOPRIGHT", -1, -26)
    titleBg:SetTexture("Interface\\Buttons\\WHITE8x8")
    if titleBg.SetGradient and CreateColor then
        titleBg:SetGradient("VERTICAL", CreateColor(cr, cg, cb, 0.22), CreateColor(cr, cg, cb, 0.04))
    else
        titleBg:SetColorTexture(cr, cg, cb, 0.16)
    end

    local titleLine = f:CreateTexture(nil, "BORDER")
    titleLine:SetPoint("TOPLEFT", 1, -26)
    titleLine:SetPoint("TOPRIGHT", -1, -26)
    titleLine:SetHeight(1)
    titleLine:SetColorTexture(cr, cg, cb, 0.50)

    local titleIcon = f:CreateTexture(nil, "ARTWORK")
    titleIcon:SetSize(18, 18)
    titleIcon:SetPoint("TOPLEFT", 7, -4)
    titleIcon:SetTexture("Interface\\AddOns\\RaidBuffCheck\\Media\\niuda_color_logo.png")
    titleIcon:SetTexCoord(unpack(RBC.ICON_TEXCOORD))

    local titleText = f:CreateFontString(nil, "OVERLAY")
    titleText:SetPoint("LEFT", titleIcon, "RIGHT", 6, 0)
    titleText:SetFont(fontPath, 13.5, "OUTLINE")
    titleText:SetTextColor(1, 0.92, 0.60)
    titleText:SetText("|cffC79C6E[牛大]|r 团队增益覆盖")

    local coverageText = f:CreateFontString(nil, "OVERLAY")
    coverageText:SetPoint("LEFT", titleText, "RIGHT", 8, 0)
    coverageText:SetFont(fontPath, 13, "OUTLINE")
    f.coverageText = coverageText

    local closeBtn = CreateFrame("Button", nil, f, "UIPanelCloseButton")
    closeBtn:SetPoint("TOPRIGHT", 3, 3)
    closeBtn:SetSize(26, 26)
    closeBtn:SetScript("OnClick", function()
        RBC.PlayClickSound()
        f:Hide()
    end)

    -- 标题栏右侧：小地图图标显示开关
    local minimapToggleBtn = CreateFlatButton(f, 52, 18, "地图:开")
    minimapToggleBtn:SetPoint("RIGHT", closeBtn, "LEFT", -2, 0)
    minimapToggleBtn._tooltipTitle = "显示/隐藏小地图图标"
    minimapToggleBtn._tooltipLines = {
        "关闭后隐藏小地图边缘图标，可随时输入 /rbc 重新打开主面板或再次开启图标。",
    }
    minimapToggleBtn:SetScript("OnClick", function()
        RBC.PlayClickSound()
        RBC.db.showMinimap = not (RBC.db.showMinimap ~= false)
        if RBC.UpdateMinimapVisibility then RBC.UpdateMinimapVisibility() end
        RBC.ApplyFrameSettings()
    end)
    f.minimapToggleBtn = minimapToggleBtn

    -- 工具栏（5个紧凑功能按钮，总宽 340px）
    local barY = -31
    local scanBtn = CreateFlatButton(f, 76, 22, "刷新天赋")
    scanBtn:SetPoint("TOPLEFT", PAD_X, barY)
    scanBtn._tooltipTitle = "扫描全团天赋"
    scanBtn._tooltipLines = {
        "逐一检视范围内队友的完整天赋树，精确识别双光环DK、强化风怒、增伤天赋等。",
        "战斗中或打开角色观察窗口时会自动暂停，不会打断你的操作。",
    }
    scanBtn:SetScript("OnClick", function()
        RBC.PlayClickSound()
        RBC.StartTalentScan(true)
    end)
    f.scanBtn = scanBtn

    local basicBtn = CreateFlatButton(f, 74, 22, "常规:开")
    basicBtn:SetPoint("LEFT", scanBtn, "RIGHT", 5, 0)
    basicBtn._tooltipTitle = "显示/隐藏常规与防御增益"
    basicBtn._tooltipLines = {
        "开启：显示王者/爪子/耐力/智力/小破甲/减攻速/挫志/战复。",
        "关闭：仅显示精简版20项核心增伤与辅助。",
    }
    basicBtn:SetScript("OnClick", function()
        RBC.PlayClickSound()
        RBC.db.showBasic = not RBC.db.showBasic
        RBC.ApplyFrameSettings()
        RBC.RefreshUI()
    end)
    f.basicBtn = basicBtn

    local reportBtn = CreateFlatButton(f, 74, 22, "通报缺口")
    reportBtn:SetPoint("LEFT", basicBtn, "RIGHT", 5, 0)
    reportBtn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    reportBtn._tooltipTitle = "通报或复制缺失增益"
    reportBtn._tooltipLines = {
        "左键：直接发送到当前团队/小队频道。",
        "右键：弹出可一键复制的文本窗口（适合世界频道喊人补缺）。",
    }
    reportBtn:SetScript("OnClick", function(_, button)
        RBC.PlayClickSound()
        HandleBroadcast(button)
    end)
    f.reportBtn = reportBtn

    local demoBtn = CreateFlatButton(f, 48, 22, "演示")
    demoBtn:SetPoint("LEFT", reportBtn, "RIGHT", 5, 0)
    demoBtn._tooltipTitle = "演示模式"
    demoBtn._tooltipLines = {
        "单人未进团时，可点击模拟一个团队来预览点亮、待确认与灰色的效果。",
        "加入真实队伍或团队时会自动退出。",
    }
    demoBtn:SetScript("OnClick", function()
        RBC.PlayClickSound()
        RBC.ToggleDemoMode()
    end)
    f.demoBtn = demoBtn

    local lockBtn = CreateFlatButton(f, 48, 22, "解锁")
    lockBtn:SetPoint("LEFT", demoBtn, "RIGHT", 5, 0)
    lockBtn._tooltipTitle = "锁定/解锁窗口拖拽"
    lockBtn._tooltipLines = { "锁定后防止误拖窗口位置。" }
    lockBtn:SetScript("OnClick", function()
        RBC.PlayClickSound()
        RBC.db.locked = not RBC.db.locked
        RBC.ApplyFrameSettings()
    end)
    f.lockBtn = lockBtn

    -- 构建分组卡片的辅助函数
    local function BuildGroupWidgets(parent, groups, rowGroupToY)
        local widgets = {}
        for _, group in ipairs(groups) do
            local x = PAD_X + (group.col - 1) * (ROW_W + COL_GAP)
            local baseY = rowGroupToY[group.rowGroup]

            local header = parent:CreateFontString(nil, "OVERLAY")
            header:SetPoint("TOPLEFT", parent, "TOPLEFT", x + 2, baseY)
            header:SetFont(fontPath, 13, "OUTLINE")
            header:SetTextColor(group.color[1], group.color[2], group.color[3])
            header:SetText(group.title)

            local rows = {}
            for idx, entry in ipairs(group.entries) do
                local ry = baseY - HEADER_H - (idx - 1) * (ROW_H + ROW_GAP)
                local row = CreateBuffRow(parent, entry, x, ry)
                table.insert(rows, row)
            end

            table.insert(widgets, {
                group = group,
                header = header,
                rows = rows,
            })
        end
        return widgets
    end

    -- 核心区（物理7 + 法系7 + 全系3 + 核心辅助3）
    f.coreGroupWidgets = BuildGroupWidgets(f, RBC.CORE_GROUPS, {
        [1] = SEC_TOP_Y,
        [2] = SEC_MID_Y,
    })

    -- 可折叠的常规与防御区（8项）
    local basicContainer = CreateFrame("Frame", nil, f)
    basicContainer:SetAllPoints(f)
    f.basicContainer = basicContainer

    local sepLine = basicContainer:CreateTexture(nil, "BORDER")
    sepLine:SetPoint("TOPLEFT", f, "TOPLEFT", PAD_X, SEC_BOT_Y + 6)
    sepLine:SetPoint("TOPRIGHT", f, "TOPRIGHT", -PAD_X, SEC_BOT_Y + 6)
    sepLine:SetHeight(1)
    sepLine:SetColorTexture(1, 1, 1, 0.12)

    f.basicGroupWidgets = BuildGroupWidgets(basicContainer, RBC.BASIC_GROUPS, {
        [3] = SEC_BOT_Y,
    })

    -- 底部团队状态栏
    local footer = CreateFrame("Frame", nil, f, "BackdropTemplate")
    footer:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 1, 1)
    footer:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -1, 1)
    footer:SetHeight(FOOTER_H)
    footer:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8x8",
    })
    footer:SetBackdropColor(0.06, 0.07, 0.09, 0.92)
    footer:EnableMouse(true)

    local footerTopLine = footer:CreateTexture(nil, "BORDER")
    footerTopLine:SetPoint("TOPLEFT", 0, 0)
    footerTopLine:SetPoint("TOPRIGHT", 0, 0)
    footerTopLine:SetHeight(1)
    footerTopLine:SetColorTexture(1, 1, 1, 0.12)

    local footerLeft = footer:CreateFontString(nil, "OVERLAY")
    footerLeft:SetPoint("LEFT", 10, 0)
    footerLeft:SetFont(fontPath, 11.5, "OUTLINE")
    footerLeft:SetTextColor(0.85, 0.85, 0.88)
    f.footerLeft = footerLeft

    local footerRight = footer:CreateFontString(nil, "OVERLAY")
    footerRight:SetPoint("RIGHT", -10, 0)
    footerRight:SetFont(fontPath, 11.5, "OUTLINE")
    footerRight:SetTextColor(0.85, 0.85, 0.88)
    f.footerRight = footerRight

    footer:SetScript("OnEnter", function(self)
        local summary = f.footerSummary
        if not summary then return end
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:ClearLines()
        GameTooltip:AddLine("团队成员与天赋扫描详情", 1, 1, 1)
        GameTooltip:AddLine(string.format("总人数：%d（在线 %d） | 已查天赋：%d/%d",
            summary.total, summary.online, summary.inspected, summary.total), 0.85, 0.85, 0.85)
        if #summary.uninspected > 0 then
            GameTooltip:AddLine(" ")
            GameTooltip:AddLine("尚未读取天赋的成员（距离过远或离线）：", 1, 0.82, 0.2)
            local names = {}
            for _, m in ipairs(summary.uninspected) do
                table.insert(names, RBC.ColorByClass(m.class, m.shortName or m.name))
            end
            GameTooltip:AddLine(table.concat(names, "、"), 1, 1, 1, true)
        else
            GameTooltip:AddLine("所有成员的天赋均已读取完成！", 0.25, 1, 0.35)
        end
        GameTooltip:Show()
    end)
    footer:SetScript("OnLeave", GameTooltip_Hide)

    RBC.ApplyFrameSettings()
    RBC.UpdateRoster()
end
