--[[
================================================================================
文件名称：Minimap.lua
模块职责：零依赖原生小地图按钮，支持：
          - 左键点击：打开 / 关闭团队增益主面板；
          - 右键点击：立即触发全团天赋扫描；
          - Shift + 右键：重置主面板位置与缩放；
          - 左键拖拽：沿小地图边缘自由旋转位置并持久化保存角度。
加载顺序：第 5 个加载。
================================================================================
]]

local _, ns = ...
local RBC = ns.RBC

-- 零依赖原生小地图按钮（支持拖动保存角度、左键开关、右键扫天赋）
local MINIMAP_RADIUS = 80

local function UpdateButtonPosition(bt, angleDeg)
    local rad = math.rad(angleDeg or 215)
    local x = math.cos(rad) * MINIMAP_RADIUS
    local y = math.sin(rad) * MINIMAP_RADIUS
    bt:ClearAllPoints()
    bt:SetPoint("CENTER", Minimap, "CENTER", x, y)
end

function RBC.UpdateMinimapVisibility()
    if RBC.MinimapButton and RBC.db then
        RBC.MinimapButton:SetShown(RBC.db.showMinimap ~= false)
    end
end

function RBC.InitMinimap()
    if not Minimap then return end

    local bt = CreateFrame("Button", "RaidBuffCheckMinimapButton", Minimap)
    bt:SetSize(32, 32)
    bt:SetFrameStrata("MEDIUM")
    bt:SetFrameLevel(8)
    bt:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    bt:RegisterForDrag("LeftButton")
    bt:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

    -- 圆形背景
    local bg = bt:CreateTexture(nil, "BACKGROUND")
    bg:SetSize(20, 20)
    bg:SetPoint("CENTER", 0, 0)
    bg:SetTexture("Interface\\Minimap\\UI-Minimap-Background")

    -- 图标（牛大牛头人战士专属 Logo）
    local icon = bt:CreateTexture(nil, "ARTWORK")
    icon:SetSize(20, 20)
    icon:SetPoint("CENTER", 0, 0)
    icon:SetTexture("Interface\\AddOns\\RaidBuffCheck\\Media\\niuda_logo.png")
    icon:SetTexCoord(0.06, 0.94, 0.06, 0.94)
    bt.icon = icon

    -- 经典小地图外框
    local border = bt:CreateTexture(nil, "OVERLAY")
    border:SetSize(53, 53)
    border:SetPoint("TOPLEFT", 0, 0)
    border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")

    -- 拖拽旋转
    bt:SetScript("OnDragStart", function(self)
        self:SetScript("OnUpdate", function(btn)
            local mx, my = Minimap:GetCenter()
            local cx, cy = GetCursorPosition()
            local scale = Minimap:GetEffectiveScale()
            cx, cy = cx / scale, cy / scale
            local angle = math.deg(math.atan2(cy - my, cx - mx))
            RBC.db.minimapAngle = angle
            UpdateButtonPosition(btn, angle)
        end)
    end)

    bt:SetScript("OnDragStop", function(self)
        self:SetScript("OnUpdate", nil)
    end)

    bt:SetScript("OnClick", function(_, button)
        RBC.PlayClickSound()
        if button == "LeftButton" then
            RBC.ToggleMainFrame()
        elseif button == "RightButton" then
            if IsShiftKeyDown() then
                RBC.db.point = { "CENTER", "CENTER", 0, 0 }
                RBC.db.scale = 1.0
                RBC.ApplyFrameSettings()
                RBC.SetMainFrameShown(true)
                RBC.Print("已重置窗口位置。")
            else
                RBC.StartTalentScan(true)
                RBC.Print("已触发全团天赋扫描。")
            end
        end
    end)

    bt:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:ClearLines()
        GameTooltip:AddLine("|cffC79C6E[牛大]|r |cff00BFFF团队增益助手|r (RaidBuffCheck)", 1, 1, 1)
        if RBC.lastCoverageText then
            GameTooltip:AddLine("当前覆盖率：" .. RBC.lastCoverageText, 0.3, 1, 0.4)
        end
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine("左键：打开 / 关闭团队增益面板", 1, 0.85, 0.3)
        GameTooltip:AddLine("右键：立即扫描全团天赋", 1, 0.85, 0.3)
        GameTooltip:AddLine("Shift+右键：重置窗口位置", 0.75, 0.75, 0.75)
        GameTooltip:AddLine("左键拖拽：移动小地图图标位置", 0.75, 0.75, 0.75)
        GameTooltip:Show()
    end)

    bt:SetScript("OnLeave", GameTooltip_Hide)

    RBC.MinimapButton = bt
    UpdateButtonPosition(bt, RBC.db and RBC.db.minimapAngle or 215)
    RBC.UpdateMinimapVisibility()
end
