-- Copyright (c) 2026 清纯·牛大. All Rights Reserved. See LICENSE.txt.
local _, ns = ...
local MD = ns.MD

local IGNORE_NAMES = {
    ["MinimapDockFMasterButton"] = true,
    ["GameTimeFrame"] = true,
    ["HelpOpenWebTicketButton"] = true,
    ["MinimapBackdrop"] = true,
    ["MinimapBorder"] = true,
    ["MinimapBorderTop"] = true,
    ["MinimapZoomIn"] = true,
    ["MinimapZoomOut"] = true,
    ["MiniMapWorldMapButton"] = true,
    ["MiniMapMailFrame"] = true,
    ["MiniMapTracking"] = true,
    ["MiniMapTrackingButton"] = true,
    ["MiniMapBattlefieldFrame"] = true,
    ["MiniMapLFGFrame"] = true,
    ["QueueStatusMinimapButton"] = true,
    ["TimeManagerClockButton"] = true,
    ["MinimapZoneTextButton"] = true,
    ["MiniMapVoiceChatFrame"] = true,
    ["MiniMapInstanceDifficulty"] = true,
    ["GuildInstanceDifficulty"] = true,
    ["MiniMapChallengeMode"] = true,
    ["MinimapToggleButton"] = true,
    ["MinimapCompassTexture"] = true,
}

local IGNORE_PATTERNS = {
    "^GatherMatePin%d+$",
    "^HandyNotesPin",
    "^QuestieFrame%d+$",
    "^HereBeDragons",
    "^TTMinimapButton%d+$",
    "^DugisArrow",
}

MD.buttons = {}
MD.buttonByName = {}

local function IsIgnoredName(name)
    if not name or name == "" then return true end
    if IGNORE_NAMES[name] then return true end
    for _, pat in ipairs(IGNORE_PATTERNS) do
        if string.match(name, pat) then
            return true
        end
    end
    return false
end

local function HasVisibleTexture(frame)
    if frame.icon then
        local t = type(frame.icon)
        if t == "table" and frame.icon.GetTexture and frame.icon:GetTexture() then
            return true
        elseif t == "number" or (t == "string" and frame.icon ~= "") then
            return true
        end
    end
    if frame.GetNormalTexture then
        local nt = frame:GetNormalTexture()
        if nt and nt:GetTexture() then return true end
    end
    local regions = { frame:GetRegions() }
    for _, r in ipairs(regions) do
        if r and r:IsObjectType("Texture") and r:IsShown() and r:GetTexture() then
            return true
        end
    end
    return false
end

local function IsMinimapAddonButton(frame, fromLDBI)
    if not frame or type(frame) ~= "table" then return false end
    if frame.IsForbidden and frame:IsForbidden() then return false end
    if frame.IsProtected and frame:IsProtected() then return false end
    local name = frame.GetName and frame:GetName()
    if IsIgnoredName(name) then return false end

    if fromLDBI or string.sub(name, 1, 12) == "LibDBIcon10_" then
        if not frame:IsShown() and not strfind(strlower(name), "weakauras", 1, true) then
            return false
        end
        return HasVisibleTexture(frame)
    end

    if not frame:IsShown() or (frame:GetAlpha() or 1) <= 0.05 then
        return false
    end

    local isButton = frame.IsObjectType and frame:IsObjectType("Button")
    local hasClick = isButton
        or (frame.HasScript and (
            (frame:HasScript("OnClick") and frame:GetScript("OnClick"))
            or (frame:HasScript("OnMouseUp") and frame:GetScript("OnMouseUp"))
            or (frame:HasScript("OnMouseDown") and frame:GetScript("OnMouseDown"))
        ))
    if not hasClick then return false end

    local w, h = frame:GetSize()
    if not w or not h or w < 16 or h < 16 or w > 64 or h > 64 then
        return false
    end

    return HasVisibleTexture(frame)
end

local function GetDisplayName(rawName)
    if string.sub(rawName, 1, 12) == "LibDBIcon10_" then
        return string.sub(rawName, 13)
    end
    return rawName
end

local function ExtractIconTexture(btn)
    if btn.icon then
        local t = type(btn.icon)
        if t == "table" and btn.icon.GetTexture then
            local tex = btn.icon:GetTexture()
            if tex then return tex end
        elseif t == "number" or (t == "string" and btn.icon ~= "") then
            return btn.icon
        end
    end
    local name = btn:GetName()
    if name and _G[name .. "Icon"] and _G[name .. "Icon"].GetTexture then
        local tex = _G[name .. "Icon"]:GetTexture()
        if tex then return tex end
    end
    if btn.GetNormalTexture then
        local nt = btn:GetNormalTexture()
        if nt and nt:GetTexture() then
            return nt:GetTexture()
        end
    end

    local regions = { btn:GetRegions() }
    for _, r in ipairs(regions) do
        if r and r:IsObjectType("Texture") then
            local tex = r:GetTexture()
            if tex and type(tex) == "string" then
                local low = strlower(tex)
                if not strfind(low, "trackingborder", 1, true)
                    and not strfind(low, "minimap-background", 1, true)
                    and not strfind(low, "zoombutton-highlight", 1, true) then
                    return tex
                end
            elseif type(tex) == "number" and tex ~= 136430 and tex ~= 136467 then
                return tex
            end
        end
    end
    return 134400
end

local function SaveOriginalState(entry, force)
    if entry.saved and not force then return end
    local btn = entry.button
    local points = {}
    for i = 1, btn:GetNumPoints() do
        points[i] = { btn:GetPoint(i) }
    end
    local w, h = btn:GetSize()
    local iconShown = nil
    if type(btn.icon) == "table" and btn.icon.IsShown then
        iconShown = btn.icon:IsShown() and true or false
    end
    entry.saved = {
        parent = btn:GetParent() or Minimap,
        points = points,
        width = w,
        height = h,
        scale = btn:GetScale(),
        alpha = btn:GetAlpha(),
        strata = btn:GetFrameStrata(),
        level = btn:GetFrameLevel(),
        fixedStrata = btn.HasFixedFrameStrata and btn:HasFixedFrameStrata() or false,
        fixedLevel = btn.HasFixedFrameLevel and btn:HasFixedFrameLevel() or false,
        ignoreParentScale = btn.IsIgnoringParentScale and btn:IsIgnoringParentScale() or false,
        iconShown = iconShown,
        shown = btn:IsShown(),
    }
end

local function RestoreToMinimap(entry)
    local btn = entry.button
    local s = entry.saved
    if not btn or not s then return end
    btn:SetParent(s.parent or Minimap)
    btn:SetScale(s.scale or 1)
    btn:SetAlpha(s.alpha or 1)
    btn:SetSize(s.width or 32, s.height or 32)
    if s.strata then btn:SetFrameStrata(s.strata) end
    if s.level then btn:SetFrameLevel(s.level) end
    if btn.SetFixedFrameStrata then btn:SetFixedFrameStrata(s.fixedStrata and true or false) end
    if btn.SetFixedFrameLevel then btn:SetFixedFrameLevel(s.fixedLevel and true or false) end
    if btn.SetIgnoreParentScale then btn:SetIgnoreParentScale(s.ignoreParentScale and true or false) end
    btn:ClearAllPoints()
    if #s.points > 0 then
        for _, pt in ipairs(s.points) do
            btn:SetPoint(pt[1], pt[2], pt[3], pt[4], pt[5])
        end
    else
        btn:SetPoint("CENTER", Minimap, "CENTER", -80, 0)
    end
    if s.iconShown ~= nil and type(btn.icon) == "table" then
        if s.iconShown then
            if btn.icon.Show then btn.icon:Show() end
        elseif btn.icon.Hide then
            btn.icon:Hide()
        end
    end
    btn:Show()
end

function MD.GetButtonMode(name)
    if not MD.db or not MD.db.modes then return MD.MODE_COLLECT end
    return MD.db.modes[name] or MD.MODE_COLLECT
end

function MD.SetButtonMode(name, mode)
    if not MD.db then return end
    MD.db.modes[name] = mode
    MD.ApplyAllModes()
end

local function RetireFallbackWeakAurasButton()
    local fallback = MD.buttonByName["MinimapDockF_WeakAuras"]
    if not fallback then return end
    if fallback.button then
        if MD.HiddenHolder then
            fallback.button:SetParent(MD.HiddenHolder)
        end
        fallback.button:ClearAllPoints()
        fallback.button:Hide()
    end
    MD.buttonByName["MinimapDockF_WeakAuras"] = nil
    for i = #MD.buttons, 1, -1 do
        if MD.buttons[i].name == "MinimapDockF_WeakAuras" then
            table.remove(MD.buttons, i)
            break
        end
    end
end

local function RegisterButton(child, fromLDBI)
    if not IsMinimapAddonButton(child, fromLDBI) then return false end
    local name = child:GetName()
    if MD.buttonByName[name] then return false end

    if name ~= "MinimapDockF_WeakAuras" and strfind(strlower(name), "weakauras", 1, true) then
        RetireFallbackWeakAurasButton()
    end

    local entry = {
        name = name,
        displayName = GetDisplayName(name),
        button = child,
        iconTexture = ExtractIconTexture(child),
        appliedMode = nil,
    }
    SaveOriginalState(entry)
    MD.buttonByName[name] = entry
    table.insert(MD.buttons, entry)
    return true
end

local function EnsureWeakAurasButton()
    local isLoaded = (_G.WeakAuras ~= nil)
        or (C_AddOns and C_AddOns.IsAddOnLoaded and C_AddOns.IsAddOnLoaded("WeakAuras"))
        or (IsAddOnLoaded and IsAddOnLoaded("WeakAuras"))
    if not isLoaded then return false end

    for _, entry in ipairs(MD.buttons) do
        if strfind(strlower(entry.name), "weakauras", 1, true) then
            return false
        end
    end

    local btn = _G["MinimapDockF_WeakAuras"]
    if not btn then
        btn = CreateFrame("Button", "MinimapDockF_WeakAuras", Minimap)
        btn:SetSize(30, 30)
        btn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
        local icon = btn:CreateTexture(nil, "ARTWORK")
        icon:SetAllPoints()
        icon:SetTexture("Interface\\AddOns\\WeakAuras\\Media\\Textures\\icon.blp")
        icon:SetTexCoord(0.06, 0.94, 0.06, 0.94)
        btn.icon = icon
        btn:SetScript("OnClick", function()
            if SlashCmdList["WEAKAURAS"] then
                SlashCmdList["WEAKAURAS"]("")
            elseif _G.WeakAuras and _G.WeakAuras.OpenOptions then
                _G.WeakAuras.OpenOptions()
            end
        end)
        btn:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_NONE")
            GameTooltip:ClearAllPoints()
            GameTooltip:SetPoint("TOPLEFT", self, "BOTTOMRIGHT", 4, -4)
            GameTooltip:ClearLines()
            GameTooltip:AddLine("WeakAuras", 1, 1, 1)
            GameTooltip:AddLine("左键：打开 /wa", 1, 0.85, 0.3)
            GameTooltip:Show()
        end)
        btn:SetScript("OnLeave", GameTooltip_Hide)
        btn:SetPoint("CENTER", Minimap, "CENTER", -75, -25)
    end

    if not MD.buttonByName["MinimapDockF_WeakAuras"] then
        local entry = {
            name = "MinimapDockF_WeakAuras",
            displayName = "WeakAuras",
            button = btn,
            iconTexture = "Interface\\AddOns\\WeakAuras\\Media\\Textures\\icon.blp",
        }
        SaveOriginalState(entry)
        MD.buttonByName[entry.name] = entry
        table.insert(MD.buttons, entry)
        return true
    end
    return false
end

function MD.ScanMinimapButtons()
    local containers = { Minimap, MinimapBackdrop }
    local foundNew = false

    for _, container in ipairs(containers) do
        if container and container.GetChildren then
            local children = { container:GetChildren() }
            for _, child in ipairs(children) do
                if RegisterButton(child, false) then
                    foundNew = true
                end
            end
        end
    end

    local ldbi = LibStub and LibStub("LibDBIcon-1.0", true)
    if ldbi and ldbi.GetButtonList and ldbi.GetMinimapButton then
        for _, iconName in ipairs(ldbi:GetButtonList()) do
            local btn = ldbi:GetMinimapButton(iconName)
            if btn and RegisterButton(btn, true) then
                foundNew = true
            end
        end
    end

    if EnsureWeakAurasButton() then
        foundNew = true
    end

    if foundNew then
        table.sort(MD.buttons, function(a, b)
            return strlower(a.displayName) < strlower(b.displayName)
        end)
    end
end

function MD.ApplyAllModes()
    if not MD.DrawerFrame then return end

    local collected = {}
    for _, entry in ipairs(MD.buttons) do
        local mode = MD.GetButtonMode(entry.name)
        local btn = entry.button
        if btn then
            if mode == MD.MODE_EXCLUDE then

                local curParent = btn:GetParent()
                if entry.appliedMode ~= MD.MODE_EXCLUDE or curParent == MD.DrawerFrame or curParent == MD.HiddenHolder then
                    RestoreToMinimap(entry)
                end
                entry.appliedMode = MD.MODE_EXCLUDE
            elseif mode == MD.MODE_HIDE then

                local curParent = btn:GetParent()
                if entry.appliedMode == MD.MODE_EXCLUDE and curParent ~= MD.DrawerFrame and curParent ~= MD.HiddenHolder then
                    SaveOriginalState(entry, true)
                end
                btn:SetParent(MD.HiddenHolder)
                btn:ClearAllPoints()
                btn:Hide()
                entry.appliedMode = MD.MODE_HIDE
            else

                local curParent = btn:GetParent()
                if entry.appliedMode == MD.MODE_EXCLUDE and curParent ~= MD.DrawerFrame and curParent ~= MD.HiddenHolder then
                    SaveOriginalState(entry, true)
                end
                table.insert(collected, entry)
                entry.appliedMode = MD.MODE_COLLECT
            end
        end
    end

    local perRow = MD.db.perRow or 6
    local iconSize = MD.db.iconSize or 30
    local gap = MD.db.iconGap or 5
    local pad = 8
    local count = #collected

    for i, entry in ipairs(collected) do
        local btn = entry.button
        local col = (i - 1) % perRow
        local row = math.floor((i - 1) / perRow)
        local x = pad + col * (iconSize + gap)
        local y = -pad - row * (iconSize + gap)

        if btn.SetFixedFrameStrata then btn:SetFixedFrameStrata(false) end
        if btn.SetFixedFrameLevel then btn:SetFixedFrameLevel(false) end
        if btn.SetIgnoreParentScale then btn:SetIgnoreParentScale(false) end
        btn:SetParent(MD.DrawerFrame)
        btn:SetScale(1)
        btn:SetAlpha(1)
        btn:SetSize(iconSize, iconSize)
        btn:SetFrameStrata("DIALOG")
        btn:SetFrameLevel(MD.DrawerFrame:GetFrameLevel() + 2)
        btn:ClearAllPoints()
        btn:SetPoint("TOPLEFT", MD.DrawerFrame, "TOPLEFT", x, y)
        btn:Show()
        if type(btn.icon) == "table" and btn.icon.Show then
            btn.icon:Show()
        end
    end

    if count == 0 then
        MD.DrawerFrame:SetSize(160, 40)
        if MD.DrawerEmptyText then MD.DrawerEmptyText:Show() end
    else
        local cols = math.min(count, perRow)
        local rows = math.ceil(count / perRow)
        local w = pad * 2 + cols * iconSize + (cols - 1) * gap
        local h = pad * 2 + rows * iconSize + (rows - 1) * gap
        MD.DrawerFrame:SetSize(w, h)
        if MD.DrawerEmptyText then MD.DrawerEmptyText:Hide() end
    end

    if MD.RefreshManagerList then
        MD.RefreshManagerList()
    end
end

function MD.ScanAndApply()
    MD.ScanMinimapButtons()
    MD.ApplyAllModes()
end

local function SuppressCompetingCollectors()
    local u1 = _G.U1CoreAPI
    if type(u1) == "table" then
        if type(u1.SetIndepentMMB) == "function" then
            pcall(u1.SetIndepentMMB, "MinimapDockFMasterButton", true)
        end
        if type(u1.UIUnCollectAllMinimapButtons) == "function" then
            pcall(u1.UIUnCollectAllMinimapButtons)
        end
    end
    if type(_G.U1ChangeCfg) == "function" and type(_G.U1GetCfgValue) == "function" then
        local candidates = {
            { "!!!163ui!!!", "minimap_collect" },
            { "!!!163ui!!!", "minimap" },
            { "163ui_minimap", "enable" },
        }
        for _, pair in ipairs(candidates) do
            local ok, val = pcall(_G.U1GetCfgValue, pair[1], pair[2])
            if ok and val then
                pcall(_G.U1ChangeCfg, pair[1] .. "/" .. pair[2], false)
            end
        end
    end
end

function MD.InitCollector()

    local hidden = CreateFrame("Frame", nil, UIParent)
    hidden:Hide()
    MD.HiddenHolder = hidden

    SuppressCompetingCollectors()

    local ldbi = LibStub and LibStub("LibDBIcon-1.0", true)
    if ldbi and ldbi.RegisterCallback then
        ldbi.RegisterCallback(MD, "LibDBIcon_IconCreated", function()
            C_Timer.After(0.1, MD.ScanAndApply)
        end)
    end

    C_Timer.After(1.0, function()
        SuppressCompetingCollectors()
        MD.ScanAndApply()
    end)
    C_Timer.After(3.5, function()
        SuppressCompetingCollectors()
        MD.ScanAndApply()
    end)
    C_Timer.After(8.0, MD.ScanAndApply)
end
