-- Copyright (c) 2026 清纯·牛大. All Rights Reserved. See LICENSE.txt.

local _, ns = ...
local RBC = ns.RBC

RBC.roster = {}
RBC.rosterByGUID = {}
RBC.rosterByName = {}
RBC.talentCache = {}
RBC.auraCache = {}
RBC.observedAuras = {}
RBC.demoMode = false

local scanQueue = {}
local scanIndex = 0
local scanTotal = 0
local scanActive = false
local scanElapsed = 0
local SCAN_INTERVAL = 1.35
local CACHE_TTL = 180

local scanFrame = CreateFrame("Frame")
scanFrame:Hide()

local function InspectFrameVisible()
    return InspectFrame and InspectFrame:IsVisible()
end

local function ReadTalentTree(classFile, isInspect)
    if not GetTalentTabInfo or not GetTalentInfo then
        return nil
    end
    local talentGroup = GetActiveTalentGroup and GetActiveTalentGroup(isInspect) or 1
    local trees = { 0, 0, 0 }
    local talents = {}
    local totalPoints = 0
    local maxPoints = -1
    local specIndex = nil

    for tab = 1, 3 do
        local points = select(5, GetTalentTabInfo(tab, isInspect, nil, talentGroup)) or 0
        trees[tab] = points
        totalPoints = totalPoints + points
        if points > maxPoints then
            maxPoints = points
            specIndex = tab
        end

        local numTalents = (GetNumTalents and GetNumTalents(tab, isInspect)) or 31
        if numTalents <= 0 then numTalents = 31 end
        for index = 1, numTalents do
            local talentName, _, tier, column, rank, maxRank = GetTalentInfo(tab, index, isInspect, nil, talentGroup)
            if talentName and rank and rank > 0 then
                talents[talentName] = {
                    rank = rank,
                    maxRank = maxRank or 0,
                    tab = tab,
                    tier = tier,
                    column = column,
                }
            end
        end
    end

    if totalPoints <= 0 then
        return nil
    end

    if classFile == "DEATHKNIGHT" and specIndex == 1 then

        specIndex = 4
        for _, info in pairs(talents) do
            if info.tab == 1 and info.tier == 9 and info.column == 1 and info.rank > 0 then
                specIndex = 1
                break
            end
        end
    elseif classFile == "PALADIN" and specIndex == 3 then

        for _, info in pairs(talents) do
            if info.tab == 2 and info.tier == 3 and info.column == 1 and info.rank > 0 then
                specIndex = 4
                break
            end
        end
    elseif classFile == "WARRIOR" and specIndex == 1 then

        for _, info in pairs(talents) do
            if info.tab == 3 and info.tier == 3 and info.column == 2 and info.rank > 0 then
                specIndex = 3
                break
            end
        end
    end

    return {
        class = classFile,
        spec = specIndex,
        trees = trees,
        talents = talents,
        updateTime = GetTime(),
    }
end

function RBC.ReadPlayerSelfTalents()
    local guid = UnitGUID("player")
    local _, classFile = UnitClass("player")
    if not guid or not classFile then return end
    local info = ReadTalentTree(classFile, false)
    if info then
        RBC.talentCache[guid] = info
    end
end

local function RebuildAuraCache()
    wipe(RBC.auraCache)
    for _, list in pairs(RBC.observedAuras) do
        for _, rec in ipairs(list) do
            if rec.sourceGUID and rec.spellID then
                local bucket = RBC.auraCache[rec.sourceGUID]
                if not bucket then
                    bucket = {}
                    RBC.auraCache[rec.sourceGUID] = bucket
                end
                bucket[rec.spellID] = true
            end
        end
    end
end

local function ScanUnitAuras(unit, guid, deferRebuild)
    if not unit or not guid or not UnitExists(unit) then return end
    local list = RBC.observedAuras[guid]
    if not list then
        list = {}
        RBC.observedAuras[guid] = list
    else
        wipe(list)
    end
    for i = 1, 40 do
        local name, sourceUnit, spellID
        if UnitBuff then
            local n, _, _, _, _, _, src, _, _, sid = UnitBuff(unit, i)
            name, sourceUnit, spellID = n, src, sid
        elseif C_UnitAuras and C_UnitAuras.GetBuffDataByIndex then
            local aura = C_UnitAuras.GetBuffDataByIndex(unit, i)
            if aura then
                name, sourceUnit, spellID = aura.name, aura.sourceUnit, aura.spellId
            end
        end
        if not name then break end
        if spellID and sourceUnit then
            local srcGUID
            if UnitIsUnit and UnitIsUnit(sourceUnit, unit) then
                srcGUID = guid
            elseif UnitExists(sourceUnit) then
                srcGUID = UnitGUID(sourceUnit)
            end
            if srcGUID then
                table.insert(list, { spellID = spellID, sourceGUID = srcGUID })
            end
        end
    end
    if not deferRebuild then
        RebuildAuraCache()
    end
end

function RBC.GetMemberSpec(member)
    if not member or not member.guid then return nil end
    local cached = RBC.talentCache[member.guid]
    if cached and cached.class == member.class and cached.spec then
        return cached.spec
    end
    local auras = RBC.auraCache[member.guid]
    if auras then
        for spellID, info in pairs(RBC.SELF_AURA_SPEC) do
            if auras[spellID] and info.class == member.class then
                return info.spec
            end
        end
    end
    return nil
end

function RBC.GetMemberSpecName(member)
    local spec = RBC.GetMemberSpec(member)
    if spec and RBC.SPEC_NAMES[member.class] then
        return RBC.SPEC_NAMES[member.class][spec]
    end
    return nil
end

local function BuildDemoRoster()
    local demo = {
        { name = "泰坦防骑",   class = "PALADIN",     combatRole = "TANK",    role = "MAINTANK", online = true, spec = 2, spells = { 20911, 53696 } },
        { name = "双光环DKT",  class = "DEATHKNIGHT", combatRole = "TANK",    role = "MAINTANK", online = true, spec = 1, spells = { 53138, 55610 } },
        { name = "圣光奶骑",   class = "PALADIN",     combatRole = "HEALER",  online = true, spec = 1, spells = {} },
        { name = "盾盾戒律",   class = "PRIEST",      combatRole = "HEALER",  online = true, spec = 1, spells = { 57472 } },
        { name = "大树奶德",   class = "DRUID",       combatRole = "HEALER",  online = true, spec = 3, spells = {} },
        { name = "链子奶萨",   class = "SHAMAN",      combatRole = "HEALER",  online = true, spec = 3, spells = {} },
        { name = "翅膀惩戒",   class = "PALADIN",     combatRole = "DAMAGER", online = true, spec = 3, spells = { 31869, 53379, 20337, 31878, 26016 } },
        { name = "破甲战斗贼", class = "ROGUE",       combatRole = "DAMAGER", online = true, spec = 2, spells = { 58413 } },
        { name = "天鬼邪DK",   class = "DEATHKNIGHT", combatRole = "DAMAGER", online = true, spec = 3, spells = { 51161, 49632 } },
        { name = "星落鸟德",   class = "DRUID",       combatRole = "DAMAGER", online = true, spec = 1, spells = { 24858, 33602, 48511, 48396 } },
        { name = "恶魔术士",   class = "WARLOCK",     combatRole = "DAMAGER", online = true, spec = 2, spells = { 47240, 17803 } },
        { name = "火球法师",   class = "MAGE",        combatRole = "DAMAGER", online = true, spec = 2, spells = { 12873 } },
        { name = "精准射击猎", class = "HUNTER",      combatRole = "DAMAGER", online = true, spec = 2, spells = { 19506 } },

        { name = "远方战士",   class = "WARRIOR",     combatRole = "DAMAGER", online = true, uninspected = true },
    }

    wipe(RBC.roster)
    wipe(RBC.rosterByGUID)
    wipe(RBC.rosterByName)

    for i, item in ipairs(demo) do
        local guid = "DEMO-GUID-" .. i
        local member = {
            name = item.name,
            shortName = item.name,
            class = item.class,
            unit = nil,
            guid = guid,
            subgroup = math.floor((i - 1) / 5) + 1,
            role = item.role or "NONE",
            combatRole = item.combatRole or "NONE",
            online = item.online,
            isDemo = true,
        }
        table.insert(RBC.roster, member)
        RBC.rosterByGUID[guid] = member
        RBC.rosterByName[member.name] = member

        if not item.uninspected then
            local demoSpellMap = {}
            for _, sid in ipairs(item.spells) do
                demoSpellMap[sid] = true
            end
            RBC.talentCache[guid] = {
                class = item.class,
                spec = item.spec,
                trees = { 0, 0, 0 },
                talents = {},
                demoSpellIDs = demoSpellMap,
                updateTime = GetTime(),
            }
        else
            RBC.talentCache[guid] = nil
        end
    end
end

function RBC.UpdateRoster()
    if RBC.demoMode then
        BuildDemoRoster()
        if RBC.RefreshUI then RBC.RefreshUI() end
        return
    end

    wipe(RBC.roster)
    wipe(RBC.rosterByGUID)
    wipe(RBC.rosterByName)

    local activeGUIDs = {}

    local function AddUnit(unit, name, subgroup, classFile, online, role, combatRole)
        if not name then return end
        local guid = unit and UnitGUID(unit)
        local member = {
            unit = unit,
            name = name,
            shortName = RBC.ShortName(name),
            subgroup = subgroup or 1,
            class = classFile,
            online = online ~= false,
            role = role or "NONE",
            combatRole = combatRole or (unit and UnitGroupRolesAssigned and UnitGroupRolesAssigned(unit)) or "NONE",
            guid = guid,
        }
        table.insert(RBC.roster, member)
        RBC.rosterByName[name] = member
        if guid then
            RBC.rosterByGUID[guid] = member
            activeGUIDs[guid] = true
            if unit and UnitExists(unit) then
                ScanUnitAuras(unit, guid, true)
            end
        end
    end

    if IsInRaid() then
        local count = GetNumGroupMembers()
        for i = 1, count do
            local name, _, subgroup, _, _, classFile, _, online, _, role, _, combatRole = GetRaidRosterInfo(i)
            if name then
                AddUnit("raid" .. i, name, subgroup, classFile, online, role, combatRole)
            end
        end
    elseif IsInGroup() then
        local myName = GetUnitName("player", true) or UnitName("player")
        local _, myClass = UnitClass("player")
        AddUnit("player", myName, 1, myClass, true, "NONE", UnitGroupRolesAssigned and UnitGroupRolesAssigned("player"))
        for i = 1, 4 do
            local unit = "party" .. i
            if UnitExists(unit) then
                local name = GetUnitName(unit, true) or UnitName(unit)
                local _, classFile = UnitClass(unit)
                local online = UnitIsConnected(unit)
                local combatRole = UnitGroupRolesAssigned and UnitGroupRolesAssigned(unit)
                AddUnit(unit, name, 1, classFile, online, "NONE", combatRole)
            end
        end
    else
        local myName = GetUnitName("player", true) or UnitName("player")
        local _, myClass = UnitClass("player")
        AddUnit("player", myName, 1, myClass, true, "NONE", UnitGroupRolesAssigned and UnitGroupRolesAssigned("player"))
    end

    local now = GetTime()
    for guid, info in pairs(RBC.talentCache) do
        if not activeGUIDs[guid] and (info.demoSpellIDs or (now - (info.updateTime or 0) > 600)) then
            RBC.talentCache[guid] = nil
        end
    end

    for guid in pairs(RBC.observedAuras) do
        if not activeGUIDs[guid] then
            RBC.observedAuras[guid] = nil
        end
    end
    RebuildAuraCache()

    RBC.ReadPlayerSelfTalents()

    if RBC.RefreshUI then
        RBC.RefreshUI()
    end
end

function RBC.StartTalentScan(forceAll)
    if RBC.demoMode then
        RBC.Print("当前处于演示模式，输入 /rbc test 可切回实时团队检测。")
        return
    end

    RBC.ReadPlayerSelfTalents()
    RBC.UpdateRoster()

    if InCombatLockdown() then
        if forceAll then
            RBC.Print("战斗中无法检视队友天赋，脱战后将自动继续。")
        end
        return
    end

    if not IsInGroup() and not IsInRaid() then
        if RBC.RefreshUI then RBC.RefreshUI() end
        return
    end

    if forceAll and InspectFrameVisible() then
        HideUIPanel(InspectFrame)
    elseif InspectFrameVisible() then
        return
    end

    wipe(scanQueue)
    local now = GetTime()
    local myGUID = UnitGUID("player")

    for _, member in ipairs(RBC.roster) do
        if member.unit and member.guid and member.guid ~= myGUID and member.online then
            local cached = RBC.talentCache[member.guid]
            local needScan = forceAll or not cached or (now - (cached.updateTime or 0) >= CACHE_TTL)
            if needScan then
                table.insert(scanQueue, member.unit)
            end
        end
    end

    scanIndex = 0
    scanTotal = #scanQueue
    if scanTotal == 0 then
        scanActive = false
        scanFrame:Hide()
        if RBC.UpdateScanButtonState then RBC.UpdateScanButtonState(false, 0, 0) end
        return
    end

    scanActive = true
    scanElapsed = SCAN_INTERVAL
    scanFrame:Show()
    if RBC.UpdateScanButtonState then RBC.UpdateScanButtonState(true, 0, scanTotal) end
end

scanFrame:SetScript("OnUpdate", function(self, elapsed)
    if not scanActive then
        self:Hide()
        return
    end
    if InCombatLockdown() or InspectFrameVisible() then
        return
    end

    scanElapsed = scanElapsed + elapsed
    if scanElapsed < SCAN_INTERVAL then
        return
    end

    while scanIndex < scanTotal do
        scanIndex = scanIndex + 1
        local unit = scanQueue[scanIndex]
        if unit and UnitExists(unit) and UnitIsConnected(unit)
            and CheckInteractDistance(unit, 1)
            and (not CanInspect or CanInspect(unit, false)) then
            scanElapsed = 0
            NotifyInspect(unit)
            if RBC.UpdateScanButtonState then
                RBC.UpdateScanButtonState(true, scanIndex, scanTotal)
            end
            return
        end
    end

    scanActive = false
    self:Hide()
    if RBC.UpdateScanButtonState then RBC.UpdateScanButtonState(false, scanTotal, scanTotal) end
    if RBC.RefreshUI then RBC.RefreshUI() end
end)

local function TalentInList(spec, list)
    if not spec or not list then return false end
    for _, v in ipairs(list) do
        if spec == v then return true end
    end
    return false
end

local function MatchInspectedTalent(member, provider)
    if not provider.talentSpellIDs or not member.guid then return false, false end
    local cached = RBC.talentCache[member.guid]
    if not cached or cached.class ~= member.class then return false, false end

    if cached.demoSpellIDs then
        for _, spellID in ipairs(provider.talentSpellIDs) do
            if cached.demoSpellIDs[spellID] then
                return true, true
            end
        end
        return true, false
    end

    if not cached.talents then return false, false end
    for _, spellID in ipairs(provider.talentSpellIDs) do
        local talentName = RBC.GetSpellName(spellID)
        local tInfo = talentName and cached.talents[talentName]
        if tInfo and tInfo.maxRank > 0 and tInfo.rank >= tInfo.maxRank then
            return true, true
        end
    end
    return true, false
end

local function MatchLiveAura(member, provider)
    if not provider.auraSpellIDs or not member.guid then return false end
    local auras = RBC.auraCache[member.guid]
    if not auras then return false end
    for _, spellID in ipairs(provider.auraSpellIDs) do
        if auras[spellID] then
            return true
        end
    end
    return false
end

local function MatchProvider(member, provider)
    if member.class ~= provider.class then
        return nil
    end

    if not provider.talents then
        return RBC.STATE_YES, "职业自带"
    end

    local inspected, hasTalent = MatchInspectedTalent(member, provider)
    if inspected then
        if hasTalent then
            return RBC.STATE_YES, "天赋已验证"
        end
        return nil
    end

    if MatchLiveAura(member, provider) then
        return RBC.STATE_YES, "光环生效"
    end

    local spec = RBC.GetMemberSpec(member)
    if spec then
        if TalentInList(spec, provider.talents) then
            if provider.talentSpellIDs and #provider.talentSpellIDs > 0 then
                return RBC.STATE_MAYBE, "形态识别(待查天赋)"
            end
            return RBC.STATE_YES, "形态识别"
        end
        return nil
    end

    if provider.fallback and provider.fallback(member) then
        return RBC.STATE_MAYBE, "职责推测"
    end
    if provider.possible and provider.possible(member) then
        return RBC.STATE_MAYBE, "待查天赋"
    end

    if member.combatRole == "NONE" or not member.combatRole then
        return RBC.STATE_MAYBE, "待查天赋"
    end

    return nil
end

function RBC.EvaluateEntry(entry)
    local confirmed = {}
    local possible = {}
    local confirmedSeen = {}
    local possibleSeen = {}

    for _, member in ipairs(RBC.roster) do
        for _, provider in ipairs(entry.providers) do
            local state, reason = MatchProvider(member, provider)
            if state == RBC.STATE_YES then
                if not confirmedSeen[member.name] then
                    confirmedSeen[member.name] = true
                    table.insert(confirmed, { member = member, reason = reason })
                end
                break
            elseif state == RBC.STATE_MAYBE then
                if not possibleSeen[member.name] then
                    possibleSeen[member.name] = true
                    table.insert(possible, { member = member, reason = reason })
                end
            end
        end
    end

    if #confirmed > 0 then
        return RBC.STATE_YES, confirmed, possible
    elseif #possible > 0 then
        return RBC.STATE_MAYBE, confirmed, possible
    end
    return RBC.STATE_NO, confirmed, possible
end

function RBC.GetRosterSummary()
    local total = #RBC.roster
    local online = 0
    local inspected = 0
    local tanks, healers, melee, caster = 0, 0, 0, 0
    local uninspected = {}

    for _, member in ipairs(RBC.roster) do
        if member.online then
            online = online + 1
        end
        if member.guid and RBC.talentCache[member.guid] then
            inspected = inspected + 1
        else
            table.insert(uninspected, member)
        end

        if RBC.IsTank(member) then
            tanks = tanks + 1
        elseif RBC.IsHealer(member) then
            healers = healers + 1
        elseif RBC.IsMelee(member) then
            melee = melee + 1
        elseif RBC.IsCaster(member) then
            caster = caster + 1
        end
    end

    return {
        total = total,
        online = online,
        inspected = inspected,
        tanks = tanks,
        healers = healers,
        melee = melee,
        caster = caster,
        uninspected = uninspected,
    }
end

function RBC.ToggleDemoMode(forceState)
    if forceState ~= nil then
        RBC.demoMode = forceState
    else
        RBC.demoMode = not RBC.demoMode
    end
    RBC.UpdateRoster()
    if RBC.SetMainFrameShown and RBC.demoMode then
        RBC.SetMainFrameShown(true)
    end
    RBC.Print(RBC.demoMode and "已开启演示模式（模拟14人团队，含已点亮/待确认/缺失状态）。" or "已关闭演示模式，恢复实时团队检测。")
end

function RBC.InitScanner()
    local evFrame = CreateFrame("Frame")
    evFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
    evFrame:RegisterEvent("GROUP_ROSTER_UPDATE")
    evFrame:RegisterEvent("UNIT_CONNECTION")
    evFrame:RegisterEvent("PLAYER_TALENT_UPDATE")
    evFrame:RegisterEvent("ACTIVE_TALENT_GROUP_CHANGED")
    evFrame:RegisterEvent("CHARACTER_POINTS_CHANGED")
    evFrame:RegisterEvent("INSPECT_READY")
    evFrame:RegisterEvent("UNIT_AURA")
    evFrame:RegisterEvent("PLAYER_REGEN_ENABLED")

    local rosterTimerPending = false
    local auraTimerPending = false

    local function ScheduleRosterUpdate(triggerScan)
        if rosterTimerPending then return end
        rosterTimerPending = true
        C_Timer.After(0.4, function()
            rosterTimerPending = false

            if RBC.demoMode and (IsInRaid() or IsInGroup()) then
                RBC.demoMode = false
            end
            RBC.UpdateRoster()
            if triggerScan then
                RBC.StartTalentScan(false)
            end
        end)
    end

    evFrame:SetScript("OnEvent", function(_, event, arg1)
        if event == "PLAYER_ENTERING_WORLD" then
            RBC.ReadPlayerSelfTalents()
            ScheduleRosterUpdate(true)
        elseif event == "GROUP_ROSTER_UPDATE" or event == "UNIT_CONNECTION" then
            ScheduleRosterUpdate(true)
        elseif event == "PLAYER_TALENT_UPDATE" or event == "ACTIVE_TALENT_GROUP_CHANGED" or event == "CHARACTER_POINTS_CHANGED" then
            RBC.ReadPlayerSelfTalents()
            if RBC.RefreshUI then RBC.RefreshUI() end
        elseif event == "INSPECT_READY" then
            local guid = arg1
            if not guid or InCombatLockdown() then return end
            local member = RBC.rosterByGUID[guid]
            if not member then return end
            local info = ReadTalentTree(member.class, true)
            if info then
                RBC.talentCache[guid] = info
                if RBC.RefreshUI then RBC.RefreshUI() end
            end
        elseif event == "UNIT_AURA" then
            local unit = arg1
            if not unit or RBC.demoMode then return end
            if unit == "player" or strsub(unit, 1, 4) == "raid" or strsub(unit, 1, 5) == "party" then
                local guid = UnitGUID(unit)
                if guid and RBC.rosterByGUID[guid] then
                    ScanUnitAuras(unit, guid)
                    if not auraTimerPending and RBC.MainFrame and RBC.MainFrame:IsShown() then
                        auraTimerPending = true
                        C_Timer.After(0.6, function()
                            auraTimerPending = false
                            if RBC.RefreshUI then RBC.RefreshUI() end
                        end)
                    end
                end
            end
        elseif event == "PLAYER_REGEN_ENABLED" then

            if (IsInRaid() or IsInGroup()) and not scanActive then
                C_Timer.After(1.5, function()
                    RBC.StartTalentScan(false)
                end)
            end
        end
    end)

    C_Timer.NewTicker(60, function()
        if not RBC.demoMode and (IsInRaid() or IsInGroup()) and not InCombatLockdown() and not scanActive then
            RBC.StartTalentScan(false)
        end
    end)

    C_Timer.NewTicker(4, function()
        if RBC.MainFrame and RBC.MainFrame:IsShown() and not RBC.demoMode then
            RBC.UpdateRoster()
        end
    end)
end
