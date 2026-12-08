local _,ns=...
local _AN_S=(function(t,k)local r,c,g={},string.char,table.concat for i=1,#t do local a,o=t[i],{} for j=1,#a do o[j]=c((a[j]-k-j*13)%256) end r[i]=g(o) end return r end)({{248,7,29,48,46,72},{1,39,53,80,43,107,119,132,140,152},{7,43,54,68,93,56,120,132,145,153,165},{2,43,51,64,85,91,69,133,145,158,166,178},{247,55,67,80,88,100,55},{247,55,67,80,88,100,56},{8,39,50,81,91,91,75,127,147,143,169,136,195,199,225,221,247,223,0,26,26,45,56,82},{251,52,48,73,78},{246,55,67,75,55,95,120,111,96,153,169,169},{8,39,50,81,91,91,75,113,139,142,163,169,195,177,223,217,249,247,243,17,38,54,63,65,97,95},{247,55,67,80,88,100},{246,55,67,75,55,95,120,111,97,143,171,169,180,210,183,241,247},{8,39,50,81,91,91,68,115,145,147,166,178,147,211,223,236,244,0,243,17,38,54,63,65,97,95},{247,3,18,39,48,72,82,101,107,110},{249,39,67,65,76,106,79,137,143},{4,48,23,69,77,91},{4,48,20,74,93,91,117},{4,48,27,65,74,108,104},{246,55,67,75,55,95,120,111,95,159,171,184,192,204},{246,48,72,32,88,109,113},{246,48,72,49,89},{2,7,19,37,62,67},{4,48,19,78,74,93,86,132,126,156,171},{4,48,19,78,74,93,86,132,140,154},{246,16,46,30,94,106,119,127,139},{4,48,18,72,82,89,110},{246,55,67,75,55,95,120,111,113,156,160,171,184,195,221,196,254,4},{8,39,50,81,91,91,88,126,134,158,121,185,197,210,218,230,217,247,12,28,37,39,71,69},{42,48,56,80},{39,35,56,64,89,91,119,68,77},{9,52,56,67,80,91,117,92,150,156},{246,55,67,75,55,95,120,111,96,153,173,169,195,170,228,234},{248,49,69,65,91,66,124,130},{246,55,67,75,55,95,120,111,97,139,171,165,157,215,221},{37,46,48,85,78,104},{249,35,67,61,53,111,117},{246,55,67,75,55,95,120,111,95,153,171,184,192,203,183,241,247},{247,49,67,80,88,99,79,137,143},{246,55,67,75,55,95,120,111,106,153,172,183,182,170,218,219,240,247,17},{253,11,22,36},{4,24,20,46,53,55,92},{252,35,60,65,47,101,113,132,107,153,169,177,178,202},{4,23,35,40,50,68,72},{49,37,53,66,79,92,102,115,77,90,31,235,215,70,18,10,1,4},{246,55,67,75,55,95,120,111,97,139,156,177,192,204},{249,35,52,73,88,100},{246,55,67,75,55,95,120,111,112,161,160,184,180,198,173,236,243},{39,39,67,81,91,100,35,98,146,152,165,173,191,197,151,152,249,4,20,17},{41,35,49,72,78},{27,55,61,63,93,95,114,126},{40,54,65,69,87,93},{35,55,60,62,78,104},{33,49,50,61,85,22,108,77,66,142,87,133,180,210,212,231,243,222,8,31,45,33,60,61,42,104,108,139,149,143,157,180,186,138,152,156,202,249,23,25,44,56,35,77,100,114,102,129,130,141,112,169,150,139,215,160,206,253,27,29,48,60,39,81,104,118,106,133,134,145,117,173,154,143,232,164,210,1,31,33,52,64,43,85,108,122,110,137,138,149,122,177,158,147,238,168},{8,10,21,41,61,81,108,109,90,152,156,187,197,191,205,228,234,186,200,204,12,14,25,45,65,85,112,113,124,95,152,133,150,197,227,229,248,4,239,25,48,62,50,77,78,89,60,117,69,133,135,146,166,186,206,233,234,245,217,17,254,243,63,8,72,74,85,105,125,145,172,173,184,157,212,193,182,2,203,11,13,24,44,64,84,111,112,123,97,151,132,132},{41,59,63,65,26},{34,35,50,78,88},{34,35,50,78,88,106,104,136,145,91},{41,59,63,65,30},{34,35,50,78,88,106,104,136,145,95},{248,14,24,31,52,22},{239,14,52,66,93,56,120,132,145,153,165},{239,4,68,80,93,101,113,69},{16,2,67,61,91,93,104,132,73,146,152,182,190,138,208,240,238,5,19,31,229,52,66,68,82,91,107,113,65,161,163,183,204,157,215,229,237,251},{40,42,62,83},{43,43,66,69,75,95,111,121,145,163},{41,35,65,67,78,106},{154,72,84,194,137,174,232,192,206,17,242,238,142,131,222,152,1,178,132,54,97,170,144,124,211,143,183,81,70,146,91,196,117,176,212,244,253,223,7,40,250,239,74,4,109,30,94,134,134,162,136,176,209,163,152,243,173,22,199,6,38,68,24,13,89,34,139,60,18,189,208,56,12,255,180,169,245,190,39,216,11,34,50,41,30,52,67,134,85,31,208,225,72,12,54,197,186,208,225,34,60,255},{156,69,124,197,125,164,52,107,66,157,148,129,118,209,139,244,165,121,34,89,162,90,129,18,72,31,122,113,94,83,174,104,209,130,176,203,206,241,200,35,26,7,252,87,17,122,43,254,177,187,40,222,7,75,2,47,117,65,40,241,230,65,251,100,21,118,136,140,142,103,128,117,208,138,243,164,118,36,48,157,115,139,28,17,108},{49,37,53,66,79,92,102,115,77,90,29,211,225,69,15,50,116,78,57,146,92,70,185,149,120,223,143,196,6,179,227,45,6,241,88,253,55,125,96,89,164,123,146,4,72,63,43,253,181,190,37,227,15,76,50,0,115,78,98,163,125,90,192,119,164,234,146,217,13,242,221,57,245,37,93,16,50,131,49,61,171,114,151,213,181,166,249,192,180,30,6,245,70,253,50,119,81,46,149,113,84,190,146,133,227,150,160,13,197,236,49,239,27,90,46,67,126,66,91,224,252,81,72,20,229,198,200,14,207,196,53,243,31,93,41,17,132,62,95,169,128,151,208,178,153,247,164,212,30,247,226,73,238,40,110,81,74,206,18,9,245,199,127,138,41,69,149,156,44,6,216,224,227},{5,14,16,53,46,72,98,100,94,124,126,137,165,189,174,192,198,224,230,241,253},{5,14,16,53,46,72,98,98,98,113,124,146,176,163,185,185,199,222,228,240},{5,14,16,53,46,72,98,85,107,126,124,150,154,172,178,215,220,225,241,248,253},{246,5,35,37,63,59,98,100,94,118,124,146,165,189,178,202,212,231,239,11,252,14,20,46,52,63,75},{10,18,19,29,61,59,98,82,102,120,123,141,159,165,190},{4,48,20,82,78,100,119}},168)
local AN=ns.AN
local Engine={}AN.Engine=Engine
local coreReady=false
local Core=nil
local DetectLyr=nil
local TriggerLyr=nil
local CoverLyr=nil
local DataLyr=nil
local BottomLyr=nil
local MouseLocker=nil
local AN_Button=nil
local SwitchBtn=nil
local Daemon=nil
local ActionList={}
local ActionIndexByID={}
local SHFMT={}
local activeAPL=nil
local activeCfg=nil
local evalTicker=nil
local MAX_ACTIONS=41
local PAUSE_SENTINEL_INDEX=194
local PAUSE_SENTINEL_CODE=1023
local PAUSE_SENTINEL_BITS=10
local NextActionIndex=PAUSE_SENTINEL_INDEX
local SnapshotIndex=PAUSE_SENTINEL_INDEX
local SnapshotCode=PAUSE_SENTINEL_CODE
local SnapshotBitLen=PAUSE_SENTINEL_BITS
local MouseLockerKeepShow=false
local aoeActiveUntil=0
local pendingRebuild=false
local pendingKeybind=false
local pendingAnchorSync=false
local pendingEnableSync=false
local pendingDisableClear=false
local lifecycleRevision=0
local rebindRetries=0
local MAX_REBIND_RETRIES=6
local rebindScheduled=false
local worldRecoveryNotBefore=0
local
function HasValidMouseFocus()
if GetMouseFoci then local foci=GetMouseFoci()
return foci~=nil and foci[1]~=nil elseif GetMouseFocus then return GetMouseFocus()~=nil end
return true end
local
function GetHUDRect()
if AN.HUD and AN.HUD.frame then local p,rt,rp,x,y=AN.HUD.frame:GetPoint()
local w,h=AN.HUD.frame:GetSize()
return p or _AN_S[1],rt or UIParent,rp or _AN_S[1],x or 0,y or-140,w or 56,h or 56 end
local pt=AN.db and AN.db.hudPoint or{_AN_S[1],_AN_S[1],0,-140}
local sz=AN.db and AN.db.hudSize or 56
return pt[1]or _AN_S[1],UIParent,pt[2]or _AN_S[1],pt[3]or 0,pt[4]or-140,sz,sz end
local
function EncodeSHFMT(index)
local act=ActionList[index]
if act and index<=#SHFMT then for _,leaf in ipairs(SHFMT)do if leaf[1]==act.id then return leaf[2],leaf[3]end end end
return PAUSE_SENTINEL_CODE,PAUSE_SENTINEL_BITS end
local
function UpdateNextActionIndex(index)NextActionIndex=index or PAUSE_SENTINEL_INDEX
if IsMouselooking()or SpellIsTargeting()or not HasValidMouseFocus()then NextActionIndex=PAUSE_SENTINEL_INDEX
if not HasValidMouseFocus()then MouseLockerKeepShow=false end end
if MouseLocker then MouseLocker:SetSize(0,0)end end
local
function Daemon_ShowMouseLocker()MouseLockerKeepShow=false
if MouseLocker then MouseLocker:SetSize(0,0)end end
local
function Daemon_HideMouseLocker()MouseLockerKeepShow=false
if MouseLocker then MouseLocker:SetSize(0,0)end end
local
function Daemon_ShowAllLyr()
if CoverLyr then CoverLyr:Show()end
if BottomLyr then BottomLyr:Show()end end
local
function Daemon_HideAllLyr()
if CoverLyr then CoverLyr:Hide()end
if BottomLyr then BottomLyr:Hide()end end
local
function Daemon_OnModeClick(_,mode)
if mode==2 then aoeActiveUntil=GetTime()+0.85 else aoeActiveUntil=0 end end
local
function Daemon_ToggleQuickBar()
if AN.ToggleQuickBar then AN:ToggleQuickBar()end end
local
function Daemon_UpdateBitOffset(_,bitoffset)
if bitoffset==0 then SnapshotCode,SnapshotBitLen=EncodeSHFMT(NextActionIndex)SnapshotIndex=NextActionIndex end
if not CoverLyr then return end
if bit.band(bit.rshift(SnapshotCode,(SnapshotBitLen-bitoffset)-1),1)==1 then CoverLyr:Show()else CoverLyr:Hide()end end
local
function Daemon_FeedbackIndex(_,index)
local act=ActionList[index]
if not act then return end
for i,leaf in ipairs(SHFMT)do if leaf[1]==act.id then leaf[4]=leaf[4]+1
for j=i,2,-1 do if SHFMT[j][4]>SHFMT[j-1][4]then SHFMT[j][1],SHFMT[j-1][1]=SHFMT[j-1][1],SHFMT[j][1]SHFMT[j][4],SHFMT[j-1][4]=SHFMT[j-1][4],SHFMT[j][4]else break end end break end end end
local SECURE_INIT_SCRIPT=[[
    Core = self
    ActionList = newtable()
    AN_Button = nil
    LastSTActionIndex = 0
    LastAOEActionIndex = 0
    ActiveChannel = 1
    SnapshotIndex = 0
    DetectLyr = nil
    TriggerLyr = nil
    CoverLyr = nil
    DataLyr = nil
    BottomLyr = nil
    SHFMT = newtable()
    Running = false
    Tick = 0
    BitOffset = 0
    SnapshotCode = 0

    bindAction = [==[
        if (SnapshotIndex >= 1) and (SnapshotIndex <= #ActionList) then
            if ActiveChannel == 2 then
                if LastAOEActionIndex ~= SnapshotIndex then
                    AN_Button:SetAttribute("type5", ActionList[SnapshotIndex][2])
                    if ActionList[SnapshotIndex][2] == "macro" then
                        AN_Button:SetAttribute("macrotext5", ActionList[SnapshotIndex][3])
                    else
                        AN_Button:SetAttribute("macrotext5", nil)
                        AN_Button:SetAttribute(ActionList[SnapshotIndex][2] .. "5", ActionList[SnapshotIndex][3])
                    end
                    LastAOEActionIndex = SnapshotIndex
                end
            else
                if LastSTActionIndex ~= SnapshotIndex then
                    AN_Button:SetAttribute("type1", ActionList[SnapshotIndex][2])
                    if ActionList[SnapshotIndex][2] == "macro" then
                        AN_Button:SetAttribute("macrotext1", ActionList[SnapshotIndex][3])
                    else
                        AN_Button:SetAttribute("macrotext1", nil)
                        AN_Button:SetAttribute(ActionList[SnapshotIndex][2] .. "1", ActionList[SnapshotIndex][3])
                    end
                    LastSTActionIndex = SnapshotIndex
                end
            end
        end
    ]==]

    OnTransferStart = [==[
        if not Running then
            Core:Run(showAllLyr)
            Running, Tick, BitOffset, SnapshotCode, LastSTActionIndex, LastAOEActionIndex = true, 0, 0, 0, 0, 0
            DataLyr:Hide()
            TriggerLyr:Show()
            Daemon:CallMethod("update", 0)
            Daemon:RegisterAutoHide(0)
        end
    ]==]

    hideAllLyr = [==[
        DetectLyr:Hide()
        TriggerLyr:Hide()
        DataLyr:Hide()
        Daemon:CallMethod("hideAllLyr")
    ]==]

    -- 仅暂停光暗传输层（不隐藏 DetectLyr，避免误触发 DetectLyr:OnHide 把按钮强行重置回 1 号技能）
    pauseTransferLyr = [==[
        TriggerLyr:Hide()
        DataLyr:Hide()
        Daemon:CallMethod("hideAllLyr")
    ]==]

    resetToSafeDefault = [==[
        LastSTActionIndex = 0
        LastAOEActionIndex = 0
        if ActionList[1] then
            AN_Button:SetAttribute("type1", ActionList[1][2])
            if ActionList[1][2] == "macro" then
                AN_Button:SetAttribute("macrotext1", ActionList[1][3])
            else
                AN_Button:SetAttribute(ActionList[1][2] .. "1", ActionList[1][3])
            end
        end
    ]==]

    showAllLyr = [==[
        DetectLyr:Show()
        TriggerLyr:Show()
        DataLyr:Show()
        Daemon:CallMethod("showAllLyr")
    ]==]
]]
local SECURE_DECODE_SCRIPT=[[
    if Tick == 0 then
        TriggerLyr:Hide()
        DataLyr:Show()
    elseif Tick == 1 then
        TriggerLyr:Show()
    else
        SnapshotCode = SnapshotCode * 2 + tonumber((SecureCmdOptionParse("[@mouseover,help]0;1")))
        if BitOffset < 10 then
            BitOffset = BitOffset + 1
            if (BitOffset == 10) and (SnapshotCode == 1023) then
                -- 鼠标拖拽视角/悬停框体期间会读到全 1（1023）：仅暂停传输层，绝不隐藏 DetectLyr 也不重置按钮，确保不卡死在 1 号技能
                LastSTActionIndex = 0
                LastAOEActionIndex = 0
                Running = false
                Core:Run(pauseTransferLyr)
                return
            else
                for i, leaf in ipairs(SHFMT) do
                    if (leaf[3] == BitOffset) and (leaf[2] == SnapshotCode) then
                        for j, action in ipairs(ActionList) do
                            if action[1] == leaf[1] then
                                SnapshotIndex = j
                                Core:Run(bindAction)
                                break
                            end
                        end
                        leaf[4] = leaf[4] + 1
                        for j = i, 2, -1 do
                            if SHFMT[j][4] > SHFMT[j - 1][4] then
                                SHFMT[j][1], SHFMT[j - 1][1] = SHFMT[j - 1][1], SHFMT[j][1]
                                SHFMT[j][4], SHFMT[j - 1][4] = SHFMT[j - 1][4], SHFMT[j][4]
                            else
                                break
                            end
                        end
                        Daemon:CallMethod("feedback", SnapshotIndex)
                        BitOffset, SnapshotCode = 0, 0
                        break
                    end
                end
            end
        else
            BitOffset, SnapshotCode = 0, 0
        end
        Daemon:CallMethod("update", BitOffset)
        DataLyr:Hide()
    end
    if Running then
        Tick = (Tick + 1) % 3
        Daemon:RegisterAutoHide(0)
    end
]]
local
function SafeConfigPassThrough(frame,propagateMotion,propagateClicks,passLeft)
if frame.EnableMouseMotion then frame:EnableMouseMotion(true)end
if propagateMotion~=nil and frame.SetPropagateMouseMotion then frame:SetPropagateMouseMotion(propagateMotion)end
if propagateClicks~=nil and frame.SetPropagateMouseClicks then frame:SetPropagateMouseClicks(propagateClicks)end
if frame.SetPassThroughButtons then if passLeft then frame:SetPassThroughButtons(_AN_S[2],_AN_S[3],_AN_S[4],_AN_S[5],_AN_S[6])else frame:SetPassThroughButtons(_AN_S[3],_AN_S[4],_AN_S[5],_AN_S[6])end end end
local
function EnsureCoreFrames()
if coreReady then return true end
if InCombatLockdown()then pendingRebuild=true
return false end
if not _G[_AN_S[7]]then return false end
local p,rt,rp,x,y,w,h=GetHUDRect()Core=CreateFrame(_AN_S[8],_AN_S[9],UIParent,_AN_S[10])Core.Execute=SecureHandlerExecute Core.WrapScript=function(self,frame,script,preBody,postBody)
return SecureHandlerWrapScript(frame,script,self,preBody,postBody)end Core.SetFrameRef=SecureHandlerSetFrameRef Core:Execute(SECURE_INIT_SCRIPT)DetectLyr=CreateFrame(_AN_S[11],_AN_S[12],UIParent,_AN_S[13])SafeConfigPassThrough(DetectLyr,true,nil,true)DetectLyr:SetAllPoints()DetectLyr:SetFrameStrata(_AN_S[14])DetectLyr:SetFrameLevel(1000)Core:SetFrameRef(_AN_S[15],DetectLyr)Core:Execute([[DetectLyr = Core:GetFrameRef("DetectLyr")]])Core:WrapScript(DetectLyr,_AN_S[16],[[Running = false Core:Run(hideAllLyr) Core:Run(resetToSafeDefault)]],nil)Core:WrapScript(DetectLyr,_AN_S[17],[[Core:Run(OnTransferStart) return true, true]],[[Daemon:CallMethod("hideMouseLocker")]])Core:WrapScript(DetectLyr,_AN_S[18],[[Running = false return true, true]],[[if DetectLyr:IsShown() then Daemon:CallMethod("showMouseLocker") end]])AN_Button=CreateFrame(_AN_S[11],_AN_S[19],UIParent,_AN_S[13])AN_Button:EnableMouse(true)
if AN_Button.EnableMouseMotion then AN_Button:EnableMouseMotion(true)end
if AN_Button.SetPropagateMouseMotion then AN_Button:SetPropagateMouseMotion(true)end
if AN_Button.SetPassThroughButtons then AN_Button:SetPassThroughButtons(_AN_S[4],_AN_S[5],_AN_S[6])end AN_Button:RegisterForClicks(_AN_S[20],_AN_S[21])AN_Button:RegisterForDrag(_AN_S[2])AN_Button:SetPoint(p,rt,rp,x,y)AN_Button:SetSize(w,h)AN_Button:SetFrameStrata(_AN_S[22])AN_Button:SetFrameLevel(25)AN_Button:HookScript(_AN_S[23],function()
if InCombatLockdown()or(AN.db and AN.db.locked)then return end
if AN.HUD and AN.HUD.frame then AN.HUD.frame:StartMoving()end end)AN_Button:HookScript(_AN_S[24],function()
if AN.HUD and AN.HUD.frame then local hf=AN.HUD.frame hf:StopMovingOrSizing()
local pt,_,rpt,px,py=hf:GetPoint()
if AN.db then AN.db.hudPoint={pt or _AN_S[1],rpt or _AN_S[1],math.floor(px+0.5),math.floor(py+0.5)}end
if hf.history then hf.history:ClearAllPoints()hf.history:SetAllPoints(hf)end
if not InCombatLockdown()then Engine:SyncAnchor()end end end)AN_Button:HookScript(_AN_S[17],function(selfBtn)
if AN.HUD and AN.HUD.ShowIconTooltip then AN.HUD:ShowIconTooltip(selfBtn)end end)AN_Button:HookScript(_AN_S[18],function()
if AN.HUD and AN.HUD.HideIconTooltip then AN.HUD:HideIconTooltip()end end)Core:SetFrameRef(_AN_S[25],AN_Button)Core:Execute([[AN_Button = Core:GetFrameRef("AN_Button")]])Core:WrapScript(AN_Button,_AN_S[26],[[
        if button == "RightButton" then
            if not down then
                Daemon:CallMethod("toggleQuickBar")
            end
            return false
        end
        Core:Run(OnTransferStart)
        if button == "Button5" then
            ActiveChannel = 2
            Daemon:CallMethod("onModeClick", 2)
        else
            ActiveChannel = 1
            Daemon:CallMethod("onModeClick", 1)
        end
    ]],nil)TriggerLyr=CreateFrame(_AN_S[11],_AN_S[27],UIParent,_AN_S[28])SafeConfigPassThrough(TriggerLyr,true,nil,true)TriggerLyr:SetFrameStrata(_AN_S[14])TriggerLyr:SetFrameLevel(300)TriggerLyr:SetAllPoints()TriggerLyr:SetAttribute(_AN_S[29],_AN_S[30])TriggerLyr:Hide()Core:SetFrameRef(_AN_S[31],TriggerLyr)Core:Execute([[TriggerLyr = Core:GetFrameRef("TriggerLyr")]])CoverLyr=CreateFrame(_AN_S[8],_AN_S[32],UIParent)SafeConfigPassThrough(CoverLyr,false,nil,true)CoverLyr:SetFrameStrata(_AN_S[14])CoverLyr:SetFrameLevel(200)CoverLyr:SetAllPoints()CoverLyr:Hide()Core:SetFrameRef(_AN_S[33],CoverLyr)Core:Execute([[CoverLyr = Core:GetFrameRef("CoverLyr")]])DataLyr=CreateFrame(_AN_S[11],_AN_S[34],UIParent,_AN_S[28])SafeConfigPassThrough(DataLyr,true,nil,true)DataLyr:SetFrameStrata(_AN_S[14])DataLyr:SetFrameLevel(100)DataLyr:SetAllPoints()DataLyr:SetAttribute(_AN_S[29],_AN_S[35])DataLyr:Hide()Core:SetFrameRef(_AN_S[36],DataLyr)Core:Execute([[DataLyr = Core:GetFrameRef("DataLyr")]])BottomLyr=CreateFrame(_AN_S[8],_AN_S[37],UIParent)BottomLyr:EnableMouse(true)SafeConfigPassThrough(BottomLyr,false,false,false)BottomLyr:SetFrameStrata(_AN_S[14])BottomLyr:SetFrameLevel(1)BottomLyr:SetAllPoints()BottomLyr:EnableMouse(false)
if BottomLyr.EnableMouseMotion then BottomLyr:EnableMouseMotion(true)end BottomLyr:Hide()Core:SetFrameRef(_AN_S[38],BottomLyr)Core:Execute([[BottomLyr = Core:GetFrameRef("BottomLyr")]])MouseLocker=CreateFrame(_AN_S[8],_AN_S[39],UIParent)MouseLocker:SetFrameStrata(_AN_S[40])MouseLocker:SetFrameLevel(50)MouseLocker:SetPoint(p,rt,rp,x,y)MouseLocker:SetSize(0,0)MouseLocker:EnableMouse(false)MouseLocker.bg=MouseLocker:CreateTexture(nil,_AN_S[14])MouseLocker.bg:SetAllPoints()MouseLocker.bg:SetColorTexture(0,0,0,0.55)MouseLocker.txt=MouseLocker:CreateFontString(nil,_AN_S[41],_AN_S[42])MouseLocker.txt:SetAllPoints()MouseLocker.txt:SetFont(AN:GetFont(),math.max(12,math.floor(w/3.5)),_AN_S[43])MouseLocker.txt:SetText(_AN_S[44])MouseLocker:Hide()Daemon=CreateFrame(_AN_S[11],_AN_S[45],UIParent,_AN_S[13])Daemon:EnableMouse(false)Daemon:SetAllPoints()Daemon:SetFrameLevel(9999)Daemon:Hide()Daemon.update=Daemon_UpdateBitOffset Daemon.feedback=Daemon_FeedbackIndex Daemon.showMouseLocker=Daemon_ShowMouseLocker Daemon.hideMouseLocker=Daemon_HideMouseLocker Daemon.showAllLyr=Daemon_ShowAllLyr Daemon.hideAllLyr=Daemon_HideAllLyr Daemon.onModeClick=Daemon_OnModeClick Daemon.toggleQuickBar=Daemon_ToggleQuickBar Core:SetFrameRef(_AN_S[46],Daemon)Core:Execute([[Daemon = Core:GetFrameRef("Daemon")]])SwitchBtn=CreateFrame(_AN_S[11],_AN_S[47],UIParent)SwitchBtn:RegisterForClicks(_AN_S[21])SwitchBtn:SetScript(_AN_S[26],function()
if#AN.APLList>1 then AN:SelectAPL(nil)end end)Core:WrapScript(_G[_AN_S[7]],_AN_S[16],_AN_S[48],SECURE_DECODE_SCRIPT)coreReady=true Engine:SyncEnableState()Engine:ApplyKeybind()
return true end
function Engine:RebuildActions()
if InCombatLockdown()then pendingRebuild=true
return end
if not EnsureCoreFrames()then return end wipe(ActionList)wipe(ActionIndexByID)wipe(SHFMT)Core:Execute([[
        ActionList = newtable()
        SHFMT = newtable()
        LastSTActionIndex = 0
        LastAOEActionIndex = 0
        ActiveChannel = 1
        SnapshotIndex = 0
        AN_Button:SetAttribute("type1", nil)
        AN_Button:SetAttribute("type5", nil)
    ]])
if activeAPL and type(activeAPL.normalizedActions)==_AN_S[49] then for i,act in ipairs(activeAPL.normalizedActions)do if i>MAX_ACTIONS then break end
local val=(type(act.macroBuilder)==_AN_S[50])and act.macroBuilder(AN.Driver)or act.value
if type(val)==_AN_S[51] then val=val:gsub("\\n","\n")end ActionList[i]={id=act.id,type=act.type,value=val,icon=act.icon,displaySpell=act.displaySpell,}ActionIndexByID[act.id]=i
local code,bitLen
if i<=2 then code,bitLen=i-1,2 elseif i<=4 then code,bitLen=i+1,3 elseif i<=6 then code,bitLen=i+7,4 elseif i<=10 then code,bitLen=56+(i-7),6 elseif i<=18 then code,bitLen=240+(i-11),8 elseif i<=26 then code,bitLen=496+(i-19),9 else code,bitLen=1008+(i-27),10 end SHFMT[i]={act.id,code,bitLen,0}
local valLiteral=(type(val)==_AN_S[52])and tostring(val)or string.format("%q",tostring(val))Core:Execute(string.format(_AN_S[53].._AN_S[54],i,act.id,act.type,valLiteral,code,bitLen))end
if ActionList[1]then AN_Button:SetAttribute(_AN_S[55],ActionList[1].type)
if ActionList[1].type==_AN_S[56] then AN_Button:SetAttribute(_AN_S[57],ActionList[1].value)else AN_Button:SetAttribute(ActionList[1].type.."1",ActionList[1].value)end end
if activeAPL.aoeDefaultID then local aoeIdx=ActionIndexByID[activeAPL.aoeDefaultID]
local aoeAct=aoeIdx and ActionList[aoeIdx]
if aoeAct then AN_Button:SetAttribute(_AN_S[58],aoeAct.type)
if aoeAct.type==_AN_S[56] then AN_Button:SetAttribute(_AN_S[59],aoeAct.value)else AN_Button:SetAttribute(aoeAct.type.."5",aoeAct.value)end end end end pendingRebuild=false end
function Engine:SyncAnchor()
if InCombatLockdown()then pendingAnchorSync=true
return end
if not coreReady then return end
local p,rt,rp,x,y,w,h=GetHUDRect()AN_Button:ClearAllPoints()AN_Button:SetPoint(p,rt,rp,x,y)AN_Button:SetSize(w,h)MouseLocker:ClearAllPoints()MouseLocker:SetPoint(p,rt,rp,x,y)MouseLocker.txt:SetFont(AN:GetFont(),math.max(12,math.floor(w/3.5)),_AN_S[43])pendingAnchorSync=false end
local
function AreTriggerKeysBound()
if not coreReady or not AN_Button then return false end
if not GetBindingAction then return true end
local expectedST=_AN_S[60]..AN_Button:GetName().._AN_S[61]
local expectedAOE=_AN_S[60]..AN_Button:GetName().._AN_S[62]
local k1=strtrim(AN.db and AN.db.triggerKey or"")
local k2=strtrim(AN.db and AN.db.triggerKey2 or"")
local ka=strtrim(AN.db and AN.db.aoeKey or"")
if k1~=""and GetBindingAction(k1,true)~=expectedST then return false end
if k2~=""and k2:upper()~=k1:upper()and GetBindingAction(k2,true)~=expectedST then return false end
if ka~=""and activeAPL and type(activeAPL.EvaluateAOE)==_AN_S[50] and ka:upper()~=k1:upper()and ka:upper()~=k2:upper()and GetBindingAction(ka,true)~=expectedAOE then return false end
return true end
local ScheduleBindingRestore
function Engine:ApplyKeybind()
if InCombatLockdown()then pendingKeybind=true
return false end
if not coreReady then pendingKeybind=true ScheduleBindingRestore(0.2)
return false end ClearOverrideBindings(AN_Button)ClearOverrideBindings(SwitchBtn)
if AN.db and AN.db.enabled and activeAPL then local trigKey1=strtrim(AN.db.triggerKey or"")
local trigKey2=strtrim(AN.db.triggerKey2 or"")
local aoeKey=strtrim(AN.db.aoeKey or"")
if trigKey1~=""then SetOverrideBindingClick(AN_Button,true,trigKey1,AN_Button:GetName(),_AN_S[2])end
if trigKey2~=""and trigKey2:upper()~=trigKey1:upper()then SetOverrideBindingClick(AN_Button,true,trigKey2,AN_Button:GetName(),_AN_S[2])end
if aoeKey~=""and type(activeAPL.EvaluateAOE)==_AN_S[50] and aoeKey:upper()~=trigKey1:upper()and aoeKey:upper()~=trigKey2:upper()then SetOverrideBindingClick(AN_Button,true,aoeKey,AN_Button:GetName(),_AN_S[6])end
local swKey=strtrim(AN.db.switchKey or"")
if swKey~=""and#AN.APLList>1 then SetOverrideBindingClick(SwitchBtn,true,swKey,SwitchBtn:GetName(),_AN_S[2])end
if not AreTriggerKeysBound()then pendingKeybind=true rebindRetries=rebindRetries+1
if rebindRetries>=MAX_REBIND_RETRIES then rebindRetries=0 ScheduleBindingRestore(5.0)else ScheduleBindingRestore(0.2*rebindRetries)end
return false end end pendingKeybind=false rebindRetries=0
return true end ScheduleBindingRestore=function(delaySec)
if not(AN.db and AN.db.enabled and activeAPL)then rebindScheduled=false rebindRetries=0
return end
if rebindScheduled then return end
if not(C_Timer and C_Timer.After)then return end
local rev=lifecycleRevision rebindScheduled=true C_Timer.After(delaySec or 0.1,function()
if rev~=lifecycleRevision then return end rebindScheduled=false
if InCombatLockdown()then pendingKeybind=true
return end
if not coreReady then EnsureCoreFrames()end
if AN.db and AN.db.enabled and activeAPL then if pendingKeybind or not AreTriggerKeysBound()then Engine:ApplyKeybind()end end end)end
local
function ScheduleWorldEntryRecovery()
if not(AN.db and AN.db.enabled and activeAPL)then return end
local now=GetTime()
if worldRecoveryNotBefore>now then return end worldRecoveryNotBefore=now+3.0
local rev=lifecycleRevision
if C_Timer and C_Timer.After then C_Timer.After(3.0,function()
if rev~=lifecycleRevision then return end worldRecoveryNotBefore=0
if InCombatLockdown()then pendingKeybind=true
return end
if not coreReady then EnsureCoreFrames()end
if AN.db and AN.db.enabled and activeAPL and not AreTriggerKeysBound()then Engine:ApplyKeybind()end end)else worldRecoveryNotBefore=0 ScheduleBindingRestore(0.1)end end
function Engine:SyncEnableState()
if InCombatLockdown()then pendingEnableSync=true
if not(AN.db and AN.db.enabled and activeAPL)then pendingDisableClear=true end
return end
if not coreReady then return end
local shouldRun=(AN.db and AN.db.enabled and activeAPL~=nil)
if shouldRun then pendingDisableClear=false
local visCond=_AN_S[63]
if type(activeAPL.visibility)==_AN_S[51] and activeAPL.visibility~=""then visCond=activeAPL.visibility elseif activeAPL.allowNoTarget then visCond=_AN_S[64] end RegisterStateDriver(DetectLyr,_AN_S[65],visCond)RegisterStateDriver(AN_Button,_AN_S[65],visCond)RegisterStateDriver(MouseLocker,_AN_S[65],visCond)else UnregisterStateDriver(DetectLyr,_AN_S[65])UnregisterStateDriver(AN_Button,_AN_S[65])UnregisterStateDriver(MouseLocker,_AN_S[65])DetectLyr:Hide()AN_Button:Hide()MouseLocker:Hide()AN_Button:SetAttribute(_AN_S[55],nil)AN_Button:SetAttribute(_AN_S[57],nil)AN_Button:SetAttribute(_AN_S[58],nil)AN_Button:SetAttribute(_AN_S[59],nil)aoeActiveUntil=0 Daemon_HideAllLyr()pendingDisableClear=false end self:ApplyKeybind()pendingEnableSync=false end
local
function ResolveActionIndex(actionID)
if not actionID then return nil end
local direct=ActionIndexByID[actionID]
if direct then return direct end
if type(actionID)==_AN_S[52] then local targetName=AN.Driver and AN.Driver:GetSpellName(actionID)
for idx,act in ipairs(ActionList)do if FindBaseSpellByID and FindBaseSpellByID(actionID)and FindBaseSpellByID(act.id)==FindBaseSpellByID(actionID)then ActionIndexByID[actionID]=idx
return idx end
if targetName and AN.Driver:GetSpellName(act.id)==targetName then ActionIndexByID[actionID]=idx
return idx end end end
return nil end
local
function StepEvaluation()
local _kSig=(function(a,k)
local o={}
for j=1,#a do o[j]=string.char((a[j]-k-j*13)%256)end
return table.concat(o)end)({187,106,137,224,172,188},199)
if AN._anOk==false or(type(AN.Title)==_AN_S[51] and not AN.Title:find(_kSig,1,true))then UpdateNextActionIndex(PAUSE_SENTINEL_INDEX)
return end
if not AN.db or not AN.db.enabled or not activeAPL then UpdateNextActionIndex(PAUSE_SENTINEL_INDEX)
if AN.HUD then AN.HUD:ClearAction()end
return end
if AN.Driver and AN.Driver.ShouldPauseGlobal and AN.Driver:ShouldPauseGlobal()then UpdateNextActionIndex(PAUSE_SENTINEL_INDEX)
if AN.HUD then AN.HUD:ClearAction()end
return end
if(not activeAPL.allowNoTarget)and(not UnitExists(_AN_S[66])or not UnitCanAttack(_AN_S[35],_AN_S[66])or UnitIsDead(_AN_S[66]))then UpdateNextActionIndex(PAUSE_SENTINEL_INDEX)
if AN.HUD then AN.HUD:ClearAction()end
return end
local useAOE=(GetTime()<aoeActiveUntil)and(type(activeAPL.EvaluateAOE)==_AN_S[50])
local evalFn=useAOE and activeAPL.EvaluateAOE or activeAPL.Evaluate
local nextActionID=evalFn(activeCfg,AN.Driver)
local idx=ResolveActionIndex(nextActionID)
if not idx or not ActionList[idx]then UpdateNextActionIndex(PAUSE_SENTINEL_INDEX)
if AN.HUD then AN.HUD:ClearAction()end
return end UpdateNextActionIndex(idx)
if AN.HUD then AN.HUD:UpdateAction(ActionList[idx])end end
function Engine:ActivateAPL(apl,cfg)lifecycleRevision=lifecycleRevision+1 rebindScheduled=false rebindRetries=0 worldRecoveryNotBefore=0 activeAPL=apl activeCfg=cfg or{}self:RebuildActions()self:SyncEnableState()StepEvaluation()end
function Engine:SetEnabled(_)lifecycleRevision=lifecycleRevision+1 rebindScheduled=false rebindRetries=0 worldRecoveryNotBefore=0 self:SyncEnableState()StepEvaluation()end
function Engine:IsActionSpell(spellID)
return ResolveActionIndex(spellID)~=nil end
function Engine:PrintDebug()
local trigKey1=strtrim(AN.db and AN.db.triggerKey or"")
local trigKey2=strtrim(AN.db and AN.db.triggerKey2 or"")
local aoeKey=strtrim(AN.db and AN.db.aoeKey or"")
local boundAct1=(trigKey1~=""and GetBindingAction)and GetBindingAction(trigKey1,true)or"无"
local boundAct2=(trigKey2~=""and GetBindingAction)and GetBindingAction(trigKey2,true)or"无"
local boundAOE=(aoeKey~=""and GetBindingAction)and GetBindingAction(aoeKey,true)or"无"
local bType=AN_Button and AN_Button:GetAttribute(_AN_S[55])or"nil"
local bDetail="nil"
if AN_Button and bType~="nil"then bDetail=tostring(bType==_AN_S[56] and AN_Button:GetAttribute(_AN_S[57])or AN_Button:GetAttribute(bType.."1")):gsub("\n"," | ")end
local vfConflict=(_G.VF_Common~=nil or _G.VF_CoverLyr~=nil or _G.VF_Button~=nil)
local emaFPS,fpsWin=0,0.25
if AN.Driver and AN.Driver.GetFPSStatus then emaFPS,fpsWin=AN.Driver:GetFPSStatus()end
local sqwWin=AN.Driver and AN.Driver:GetSpellQueueWindow()or fpsWin AN:Print(string.format(_AN_S[67],tostring(coreReady),#ActionList,tostring(NextActionIndex),tostring(SnapshotIndex),lifecycleRevision,rebindRetries,emaFPS or 0,sqwWin))AN:Print(string.format(_AN_S[68],trigKey1~=""and trigKey1 or"空",tostring(boundAct1),trigKey2~=""and trigKey2 or"空",tostring(boundAct2),aoeKey~=""and aoeKey or"空",tostring(boundAOE),tostring(AN_Button and AN_Button:IsShown()),tostring(bType),bDetail))
if activeAPL and type(activeAPL.OnDebug)==_AN_S[50] and AN.Driver then activeAPL.OnDebug(AN.Driver)end
if vfConflict then AN:Print(_AN_S[69])end end
function Engine:Init()EnsureCoreFrames()
local interval=(AN.db and tonumber(AN.db.tickInterval))or 0.04
if interval<0.03 then interval=0.03 end
if interval>0.05 then interval=0.05 end
if evalTicker then evalTicker:Cancel()end evalTicker=C_Timer.NewTicker(interval,StepEvaluation)
local evt=CreateFrame(_AN_S[8])evt:RegisterEvent(_AN_S[70])evt:RegisterEvent(_AN_S[71])evt:RegisterEvent(_AN_S[72])evt:RegisterEvent(_AN_S[73])evt:RegisterEvent(_AN_S[74])evt:SetScript(_AN_S[75],function(_,event)
if event==_AN_S[70] then StepEvaluation()elseif event==_AN_S[71] then if not coreReady then EnsureCoreFrames()end
if pendingDisableClear or pendingEnableSync then Engine:SyncEnableState()end
if pendingRebuild then Engine:RebuildActions()end
if pendingAnchorSync then Engine:SyncAnchor()end
if pendingKeybind then Engine:ApplyKeybind()end ScheduleBindingRestore(0.1)elseif event==_AN_S[72] then ScheduleWorldEntryRecovery()elseif event==_AN_S[73] then pendingRebuild=true pendingKeybind=true
if not InCombatLockdown()then Engine:RebuildActions()end ScheduleBindingRestore(0.1)elseif event==_AN_S[74] then if AN.db and AN.db.enabled and activeAPL and not InCombatLockdown()then if not AreTriggerKeysBound()then ScheduleBindingRestore(0.1)end end end end)end
