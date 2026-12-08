local _,ns=...
local _AN_S=(function(t,k)local r,c,g={},string.char,table.concat for i=1,#t do local a,o=t[i],{} for j=1,#a do o[j]=c((a[j]-k-j*13)%256) end r[i]=g(o) end return r end)({{82,91,93,130,123,149},{50,65,69,78,105,119},{202,164,162,238,155,176},{200,137,147,241,190,163,22,217,249,70,32,11,100,67,34},{40,97,93,118,123},{50,59,61,98,91,117,143,130,152,171,169,195,199,217,223,4,9,14,30,37,42},{50,59,61,98,91,117,143,143,143,158,169,191,221,207,225,248,243,1,24,30,42},{50,59,61,98,91,117,143,143,143,158,169,191,221,208,230,230,244,11,17,29},{50,59,61,98,91,117,143,130,155,172,173,193,203,208,230,249,17,2,20,26,52,58,69,81},{50,59,61,98,91,117,143,145,139,169,171,182,210,234,219,237,243,13,19,30,42},{55,61,69,93,117,118,128,130,150,163,167,178,209,223,247,232,250,0,26,39,43,63,95,96,110,104,134,149},{37,62,73,75,87,119,143,137,153,158,195,182,212,208,230,249,17,20,26,31,47,63,84,82,108,108,120},{49,93,65,127,123,145,164},{201,161,186,240,187,193,25,219,247,62,16,15},{53,63,65,85,98,130,115,126,157,171,195,196,211,206,219,234,5,18},{72,94,95,126,137},{199,136,168,240,151,216,23,211,245,62,251,246},{200,137,147,241,190,163,22,217,249,70,32,11,101,34,51},{17,82,109,124},{73,91,107,127,123,150},{17,100,111,110,54,126,158,172,173,191,197,223,236,240,4,14,32,38,41,249,23,35},{86,97,101,119,129,136,164,110},{17,100,111,110,54,126,158,172,173,191,197,223,236,240,4,14,32,38,41,249,23,38},{86,97,101,119,129,136,164,111},{17,100,111,110,54,126,158,172,173,191,197,223,236,240,4,14,32,38,41,249,23,39},{84,80,95,114,119,143},{17,82,93,124,138,67,139,171,185,186,204,210,236,249,253,17,27,45,51,54,6},{10,214,163,150,252,186,191,36,211,16,77,6,61,180},{17,100,111,110,54,126,158,172,173,191,197,223,236,240,4,14,32,38,41,249},{17,82,109,124,32},{236,30,95,122,137},{17,82,93,124,138,67,139,171,185,186,204,210,236,249,253,17,27,45,51,54,6,218,178,203,1,204,210,40,207,23,79,248,41},{79,80,95,123,133},{17,82,93,124,138,67,139,171,185,186,204,210,236,249,253,17,27,45,51,54,6,218,178,203,1,204,210,42,236,8,79,33,32},{17,82,93,124,138,67,139,171,185,186,204,210,236,249,253,17,27,45,51,54,6,216,144,197,2,200,180,42,250,23,76,46,13,119,67,79},{199,127,180,241,183,163,25,233,6,59,29,252,102,50,62},{17,82,109,124,32,82,147,158,189,203,132,204,236,250,251,13,19,45,58,62,82,92,110,116,119,71,25,218,250,66,233,42,105,37,71,144,77,72},{17,82,93,124,138,67,139,171,185,186,204,210,236,249,253,17,27,45,51,54,6,216,191,144,1,168,233,42,234,226,79,253,8},{199,174,127,240,151,216,25,217,209,62,236,247},{17,82,93,124,138,67,139,171,185,186,204,210,236,249,253,17,27,45,51,54,6,217,154,164,2,207,180,39,234,10,87,49,28,118,51,68},{17,82,109,124,32,82,147,158,189,203,132,204,236,250,251,13,19,45,58,62,82,92,110,116,119,71,26,219,229,67,16,245,104,43,75,152,114,93,183,94,151},{200,137,147,241,190,163,22,217,249,70,32,11,101,12,69},{17,82,109,124,32,82,147,158,189,203,132,204,236,250,251,13,19,45,58,62,82,92,110,116,119,71,25,0,209,66,233,42,102,71,47,143,105,107,218,12,77,88,119,133,62,134,166,180,181,199,205,231,244,248,12,22,40,46,49,1,212,149,159,253,202,175,34,229,5,82,44,23,113,24,81},{199,174,127,240,151,216,20,245,221,61,23,25},{17,82,93,124,138,67,139,171,185,186,204,210,236,249,253,17,27,45,51,54,6,217,154,164,2,207,180,39,234,10,87,49,28,117,84,51},{17,82,93,124,138,67,139,171,185,186,204,210,236,249,253,17,27,45,51,54,6,217,154,164,255,228,229,42,251,239,114,164,242,244,16,10,42,55,49,64,85,23,95,116,141,152,154,166,198,188},{200,137,147,238,211,212,25,234,222},{17,82,93,124,138,67,139,171,185,186,204,210,236,249,253,17,27,45,51,19,204,141,151,245,194,167,26,221,253,74,36,15,104,71,38,6,214,168,96,149,210,152,132,250,202,231,28,254,221,71,19,31},{17,82,109,124,32,82,147,158,189,203,132,204,236,250,251,13,19,45,58,62,82,92,110,116,84,13,206,216,54,3,232,91,30,62,139,101,80,169,136,103,71,23,233,170,202,18,185,250,57,245,23,96,29,24},{17,82,93,124,138,67,139,171,185,186,204,210,236,249,253,17,27,45,51,19,204,141,151,245,194,167,26,221,253,74,36,15,104,71,38,6,214,168,143,96,209,120,185,250,186,178,31,205,216},{17,82,93,124,138,67,139,171,185,186,204,210,236,249,253,17,27,45,51,19,204,141,151,245,194,167,26,221,253,74,36,15,104,71,38,6,214,169,106,116,210,159,132,247,186,218,39,1,236,70,3,20},{17,82,109,124,32,82,147,158,189,203,132,204,236,250,251,13,19,45,58,62,82,92,110,116,84,13,206,216,54,3,232,91,30,62,139,101,80,169,136,103,71,23,234,171,181,19,224,197,56,251,27,104,66,45,135,46,103},{17,82,109,124,32,82,147,158,189,203,132,204,236,250,251,13,19,45,58,62,82,92,110,116,84,13,206,216,54,3,232,91,30,62,139,101,80,169,136,103,71,23,233,208,161,18,185,250,54,23,255,95,57,59,170,220,29,40,71,85,14,86,118,132,133,151,157,183,196,200,220,230,248,254,222,151,88,98,192,141,114,229,168,200,21,239,218,51,18,241,209,161,116,53,63,157,106,79,194,133,165,242,204,183,17,184,241},{17,82,93,124,138,67,139,171,185,186,204,210,236,249,253,17,27,45,51,19,204,141,151,245,194,167,26,221,253,74,36,15,104,71,38,6,214,169,106,116,210,159,132,247,186,218,39,1,236,69,36,3},{17,82,93,124,138,67,139,171,185,186,204,210,236,249,253,17,27,45,51,19,204,141,151,245,194,167,26,221,253,74,36,15,104,71,38,6,214,169,106,116,207,180,181,250,203,191,66,116,194,196,224,218,250,7,1,16,37,231,47,68,93,104,106,118,150,140},{17,82,93,124,138,67,139,125,176,198,199,230,241,183,6,20,21,39,45,71,84,88,108,118,136,142,110,39,232,242,80,29,2,117,56,88,165,127,106,195,162,129,97,49,5,221,246,44,247,253,85,23,51,122,76,75},{17,82,93,124,138,67,139,125,176,198,199,230,241,183,6,20,21,39,45,71,84,88,108,118,136,142,145,97,52,245,255,93,42,15,130,69,101,178,140,119,209,142,159},{17,82,93,124,138,67,139,125,176,198,199,230,241,183,6,20,21,39,45,71,84,88,108,118,136,142,110,39,232,242,80,29,2,117,56,88,165,127,106,195,162,129,97,49,4,197,207,45,250,223,82,21,53,130,92,71,161,94,111},{17,82,93,124,138,67,139,125,176,198,199,230,241,183,6,20,21,39,45,71,84,88,108,118,136,142,145,97,51,235,32,93,35,15,133,85,114,167,137,104,210,158,170},{17,82,93,124,138,67,139,125,176,198,199,230,241,183,6,20,21,39,45,71,84,88,108,118,136,142,110,39,232,242,80,29,2,117,56,88,165,127,106,195,162,129,97,49,3,187,240,45,243,223,85,37,66,119,89,56,162,110,122},{201,161,186,240,187,193,23,190,6,62,231,24},{85,95,97,117,130},{200,137,147,238,211,212,21,250,236,61,228,242},{17,95,97,125,119,151,164,158,173,194,132,204,225,250,5,7,19,51,41},{80,94,106,110},{69,91,101,121},{89,80,101,125},{86,80,110,112,123,151},{85,87,93,109,133,154,118,166,175,197,200},{75,93,106,110,136,105,159,160,191,202},{50,65,69,78,105,119,143,144,146,152,168,192,213},{200,137,147,238,211,212,23,198,241,60,28,249},{201,120,151,238,186,202},{200,162,172,238,179,201,25,196,215,64,247,41,100,34,78,138,55,72,178,117,115,217,154,164,1,176,219,48,10,245,78,15,25,119,68,41,156,95,127,204,166,145,234,201,168,16,197,204,57,8,38,95,21,37,134,56,85,170,84,98,210,181,148,251,208,228,37,231,3,74,34,59,111,30,42,151,84,120,193,131,159,226,140,154,91,83,37,254,220,77,14,24,115,88,89,153,124,115,195,164,125,234,167,184,16,209,248,54,229,38,93,68,61,134,49,96,169,83,97,211,167,194,251,198,204,33,205,221,72,241,46,109,78,54,150,112,114,190,101,158,225,139,153,12,182,229,51,219,31,88,15,25,129,66,98,167,110,98,205,163,139,244,161,209,86,135,191,177,77,247,5,117,86,62,157,118,112,198,158,183,237,184,190,20,187,3,59,228,21,155,201,228,231,207,165,93,132,198,112,127},{67,100,112,120,92,146,147,178,189,155,211,229},{199,156,148,238,178,203,22,210,214,60,19,42,101,15,62,140,52,120,178,112,156,219,135,183,255,177,220,40,9,15,78,255,38,118,32,79,157,69,137,192,106,135,235,168,185,90,32,236,248,66,236,10},{200,137,147,240,159,202,24,236,212,61,250,30,109,71,50,249,232,237,1,1,24,215,187,195,67,100,89,180,110,215,136,89,60,51,131,100,61,0,245,65,10,115,36,247,163,179,30,199,4,156,145,167,183,249,19,205,54,231,187,120,137,56,45,67,83,149,175,113,59,34,27,100,15,62,201,223,239,49,253,10,27,31,136,57,14,218,230,138,127,149,165,231,1,187,36,213,169,101,135,208,141,136,77,66,88,104,170,196,126,231,152,107,74,41,239,253,3,248,14,30,96,122,52,157,78,34,201,2,165,179,185,174,196,212,22,48}},213)
local AN=ns.AN
if select(2,UnitClass(_AN_S[1]))~=_AN_S[2] then return end
local S={MindFlay=48156,VampiricTouch=48160,DevouringPlague=48300,MindBlast=48127,ShadowWordPain=48125,ShadowWordDeath=48158,InnerFocus=14751,ShadowWordAbyss=1299469,ShadowFiend=34433,MindSear=53023,Shadowform=15473,AutoAttack=6603,CommonBurst=9999701,MindSearBurst=9999702,}
local BUFF={ShadowWeaving=15258,ReaperMercy=1303678,Shadowform=15473,}
local CLIP_OFFSET=100000
local FOCUS_OFFSET=200000
local hasP5TwoPiece=false
local hasShadowWordAbyss=false
local swaLiftoffDP=0
local swaLiftoffTime=0
local painCritRecorded=0
local focusPainCritRecorded=0
local highPrioSinceTime=0
local mfLockUntil=0
local
function HasT65PieceInSlot(D,slot,expectedID)
local id=D:GetEquippedItemID(slot)
if not id then return false end
if id==expectedID then return true end
local itemName=GetItemInfo and GetItemInfo(id)or nil
if itemName and string.find(itemName,_AN_S[3],1,true)then return true end
return false end
local
function RefreshShadowSnapshot(D)
if not D then return end
local cnt=0
if HasT65PieceInSlot(D,INVSLOT_WRIST,34434)then cnt=cnt+1 end
if HasT65PieceInSlot(D,INVSLOT_WAIST,34528)then cnt=cnt+1 end
if HasT65PieceInSlot(D,INVSLOT_FEET,34563)then cnt=cnt+1 end hasP5TwoPiece=(cnt>=2)hasShadowWordAbyss=D:IsPlayerSpell(S.ShadowWordAbyss)or D:IsPlayerSpell(_AN_S[4])end
local
function GetChannelInfoSafe()
local name,startMS,endMS
if UnitChannelInfo then name,_,_,startMS,endMS=UnitChannelInfo(_AN_S[1])end
if not name and ChannelInfo then name,_,_,startMS,endMS=ChannelInfo()end
return name,startMS,endMS end
local stateTracker=CreateFrame(_AN_S[5])stateTracker:RegisterEvent(_AN_S[6])stateTracker:RegisterEvent(_AN_S[7])stateTracker:RegisterEvent(_AN_S[8])stateTracker:RegisterEvent(_AN_S[9])stateTracker:RegisterEvent(_AN_S[10])stateTracker:RegisterEvent(_AN_S[11])stateTracker:RegisterEvent(_AN_S[12])stateTracker:SetScript(_AN_S[13],function(_,event,unit)
local now=GetTime()
if event==_AN_S[8] then swaLiftoffDP=0 swaLiftoffTime=0 painCritRecorded=0 focusPainCritRecorded=0 highPrioSinceTime=0 mfLockUntil=0
return elseif event==_AN_S[10] then painCritRecorded=0 highPrioSinceTime=0 mfLockUntil=0
return elseif event==_AN_S[11] then if unit~=_AN_S[1] then return end
local chName,_,chEndMS=GetChannelInfoSafe()
if chName==_AN_S[14] then highPrioSinceTime=0
local swDur,swStk=0,0
if AN.Driver then swDur,swStk=AN.Driver:GetPlayerBuff(BUFF.ShadowWeaving,true)end
local curSW=(swDur>0 and swStk)or 0
if curSW<5 and chEndMS then mfLockUntil=(chEndMS/1000)+0.30 end elseif chName==_AN_S[4] then if(now-swaLiftoffTime)>=0.20 then swaLiftoffDP=0 swaLiftoffTime=0 end end
return elseif event==_AN_S[12] then local _,subEvent,_,srcGUID,_,_,_,destGUID,_,_,_,spellID,spellName=CombatLogGetCurrentEventInfo()
if srcGUID~=UnitGUID(_AN_S[1])then return end
if subEvent==_AN_S[15] then local focusGUID=UnitGUID(_AN_S[16])
if spellID==S.DevouringPlague or spellName==_AN_S[17] then if swaLiftoffDP==1 then swaLiftoffDP=2 end elseif spellID==S.ShadowWordAbyss or spellName==_AN_S[4] then swaLiftoffDP=1 swaLiftoffTime=now elseif spellID==S.ShadowWordPain or spellName==_AN_S[18] then local critNow=GetSpellCritChance and(GetSpellCritChance(6)or 0)or 0
if focusGUID and destGUID==focusGUID then focusPainCritRecorded=critNow else painCritRecorded=critNow end end end
return end
if AN.Driver then RefreshShadowSnapshot(AN.Driver)end end)
local
function BuildCommonBurstMacro(D)
local prefix=D:BuildBurstPrefix()
if prefix==""then return _AN_S[19] end
return prefix.._AN_S[19] end
local
function BuildCommonBurstNoChannelMacro(D)
local lines={}
if D:IsBurstEnabled()then if D:IsBurstItemEnabled(_AN_S[20])and D:HasEngineeringGloves()then table.insert(lines,_AN_S[21])end
if D:IsBurstItemEnabled(_AN_S[22])then table.insert(lines,_AN_S[23])end
if D:IsBurstItemEnabled(_AN_S[24])then table.insert(lines,_AN_S[25])end
if D:IsBurstItemEnabled(_AN_S[26])then local rName=D:GetRacialAbility()
if rName then table.insert(lines,_AN_S[27]..rName.._AN_S[28])table.insert(lines,_AN_S[27]..rName)end end end
local pot=D:GetSelectedPotion()
if pot and pot.itemName then table.insert(lines,_AN_S[29]..pot.itemName)end
if#lines==0 then return _AN_S[19] end
return _AN_S[30]..table.concat(lines,"\n").._AN_S[31] end
local
function BuildMindSearBurstMacro(D)
local prefix=D:BuildBurstPrefix()
return prefix.._AN_S[32] end
local ShadowActions={{id=S.MindFlay,type=_AN_S[33],value=_AN_S[34],icon=_AN_S[14],displaySpell=S.MindFlay},{id=S.VampiricTouch,type=_AN_S[33],value=_AN_S[35],icon=_AN_S[36],displaySpell=S.VampiricTouch},{id=S.DevouringPlague,type=_AN_S[33],value=_AN_S[37],icon=_AN_S[17],displaySpell=S.DevouringPlague},{id=S.MindBlast,type=_AN_S[33],value=_AN_S[38],icon=_AN_S[39],displaySpell=S.MindBlast},{id=S.ShadowWordPain,type=_AN_S[33],value=_AN_S[40],icon=_AN_S[18],displaySpell=S.ShadowWordPain},{id=S.ShadowWordDeath,type=_AN_S[33],value=_AN_S[41],icon=_AN_S[42],displaySpell=S.ShadowWordDeath},{id=S.InnerFocus,type=_AN_S[33],value=_AN_S[43],icon=_AN_S[44],displaySpell=S.ShadowWordDeath},{id=S.ShadowWordAbyss,type=_AN_S[33],value=_AN_S[45],icon=S.ShadowWordAbyss,displaySpell=S.ShadowWordAbyss},{id=S.ShadowFiend,type=_AN_S[33],value=_AN_S[46],icon=_AN_S[47],displaySpell=S.ShadowFiend},{id=S.CommonBurst,type=_AN_S[33],value=_AN_S[19],macroBuilder=BuildCommonBurstNoChannelMacro,icon=S.ShadowFiend,displaySpell=S.ShadowFiend},{id=S.VampiricTouch+CLIP_OFFSET,type=_AN_S[33],value=_AN_S[48],icon=_AN_S[36],displaySpell=S.VampiricTouch},{id=S.DevouringPlague+CLIP_OFFSET,type=_AN_S[33],value=_AN_S[49],icon=_AN_S[17],displaySpell=S.DevouringPlague},{id=S.MindBlast+CLIP_OFFSET,type=_AN_S[33],value=_AN_S[50],icon=_AN_S[39],displaySpell=S.MindBlast},{id=S.ShadowWordPain+CLIP_OFFSET,type=_AN_S[33],value=_AN_S[51],icon=_AN_S[18],displaySpell=S.ShadowWordPain},{id=S.ShadowWordDeath+CLIP_OFFSET,type=_AN_S[33],value=_AN_S[52],icon=_AN_S[42],displaySpell=S.ShadowWordDeath},{id=S.InnerFocus+CLIP_OFFSET,type=_AN_S[33],value=_AN_S[53],icon=_AN_S[44],displaySpell=S.ShadowWordDeath},{id=S.ShadowWordAbyss+CLIP_OFFSET,type=_AN_S[33],value=_AN_S[54],icon=S.ShadowWordAbyss,displaySpell=S.ShadowWordAbyss},{id=S.ShadowFiend+CLIP_OFFSET,type=_AN_S[33],value=_AN_S[55],icon=_AN_S[47],displaySpell=S.ShadowFiend},{id=S.CommonBurst+CLIP_OFFSET,type=_AN_S[33],value=_AN_S[19],macroBuilder=BuildCommonBurstMacro,icon=S.ShadowFiend,displaySpell=S.ShadowFiend},{id=S.MindFlay+FOCUS_OFFSET,type=_AN_S[33],value=_AN_S[56],icon=_AN_S[14],displaySpell=S.MindFlay},{id=S.ShadowWordPain+FOCUS_OFFSET,type=_AN_S[33],value=_AN_S[57],icon=_AN_S[18],displaySpell=S.ShadowWordPain},{id=S.ShadowWordPain+FOCUS_OFFSET+CLIP_OFFSET,type=_AN_S[33],value=_AN_S[58],icon=_AN_S[18],displaySpell=S.ShadowWordPain},{id=S.VampiricTouch+FOCUS_OFFSET,type=_AN_S[33],value=_AN_S[59],icon=_AN_S[36],displaySpell=S.VampiricTouch},{id=S.VampiricTouch+FOCUS_OFFSET+CLIP_OFFSET,type=_AN_S[33],value=_AN_S[60],icon=_AN_S[36],displaySpell=S.VampiricTouch},{id=S.MindSear,type=_AN_S[33],value=_AN_S[32],icon=_AN_S[61],displaySpell=S.MindSear},{id=S.MindSearBurst,type=_AN_S[33],value=_AN_S[32],macroBuilder=BuildMindSearBurstMacro,icon=_AN_S[61],displaySpell=S.MindSear},{id=S.Shadowform,type=_AN_S[62],value=_AN_S[63],icon=_AN_S[63],displaySpell=S.Shadowform},{id=S.AutoAttack,type=_AN_S[33],value=_AN_S[64],icon=S.AutoAttack,displaySpell=S.AutoAttack},}
local
function GetClipDecision()
local chName,startMS,endMS=GetChannelInfoSafe()
if chName~=_AN_S[14] or not startMS or not endMS or endMS<=startMS then return _AN_S[65],0 end
local tickInterval=(endMS-startMS)/3000
local remaining=(endMS/1000)-GetTime()
local tick2EndTime=(startMS/1000)+2*tickInterval
if remaining<tickInterval then return _AN_S[66],tick2EndTime end
return _AN_S[67],tick2EndTime end
local
function DecideShadowPriority(cfg,D)
local castWindow=D:GetSpellQueueWindow()
local now=GetTime()
local inCombat=UnitAffectingCombat(_AN_S[1])
local isMoving=(GetUnitSpeed and GetUnitSpeed(_AN_S[1])or 0)>0
local isBossFight=D:IsBossFight()
local isInRaid=IsInRaid and IsInRaid()or false
local allowBurst=isBossFight
local targetTTD=D:GetTTD()
if D:HasMagicReflect(_AN_S[68])then return S.AutoAttack end
local
function CanSafelyCast(castSec)
return(not isMoving)and(not D:ShouldStopCast(castSec))end
local gcd=D:GetGCD()
local castingSpellName,_,_,_,castEndMS
if UnitCastingInfo then castingSpellName,_,_,_,castEndMS=UnitCastingInfo(_AN_S[1])end
if not castingSpellName and CastingInfo then castingSpellName,_,_,_,castEndMS=CastingInfo()end
local effGCD=gcd
if castingSpellName and castEndMS then effGCD=math.max((castEndMS/1000)-now,gcd)else local chName=GetChannelInfoSafe()
if chName then castingSpellName=chName end end
if castingSpellName==_AN_S[39] or castingSpellName==_AN_S[36] then inCombat=true end
if not UnitExists(_AN_S[68])or not UnitCanAttack(_AN_S[1],_AN_S[68])or UnitIsDead(_AN_S[68])then return S.AutoAttack end
if not inCombat then local mbCT=D:GetSpellCastTime(_AN_S[39],1.5)
if CanSafelyCast(mbCT)then return S.MindBlast end
return S.AutoAttack end
local inShadowform=(D:GetPlayerBuff(BUFF.Shadowform,false)>0)or(D:GetPlayerBuff(_AN_S[63],false)>0)
if not inShadowform and D:IsPlayerSpell(S.Shadowform)then return S.Shadowform end
local swDur,swStk=D:GetPlayerBuff(BUFF.ShadowWeaving,true)
local swStack=(swDur>0 and swStk)or 0
local reaperDur=math.max(0,D:GetPlayerBuff(BUFF.ReaperMercy,true)-effGCD)
local rawVT=D:GetDebuff(_AN_S[68],S.VampiricTouch,true)
if rawVT<=0 then rawVT=D:GetDebuff(_AN_S[68],_AN_S[36],true)end
local rawSWP=D:GetDebuff(_AN_S[68],S.ShadowWordPain,true)
if rawSWP<=0 then rawSWP=D:GetDebuff(_AN_S[68],_AN_S[18],true)end
local rawDP=D:GetDebuff(_AN_S[68],S.DevouringPlague,true)
if rawDP<=0 then rawDP=D:GetDebuff(_AN_S[68],_AN_S[17],true)end
local vtDur=math.max(0,rawVT-effGCD)
local swpDur=math.max(0,rawSWP-effGCD)
local dpDur=math.max(0,rawDP-effGCD)
local swdCD=math.max(0,D:GetRawSpellCD(S.ShadowWordDeath)-effGCD)
local swaCD=hasShadowWordAbyss and math.max(0,D:GetRawSpellCD(S.ShadowWordAbyss)-effGCD)or 999
local mbCD=math.max(0,D:GetRawSpellCD(S.MindBlast)-effGCD)
local fiendCD=math.max(0,D:GetRawSpellCD(S.ShadowFiend)-effGCD)
local vtCT=D:GetSpellCastTime(_AN_S[36],1.5)
local mbCT=D:GetSpellCastTime(_AN_S[39],1.5)
local curCrit=GetSpellCritChance and(GetSpellCritChance(6)or 0)or 0
local hasFocus=(cfg.autoFocusDot~=false)and UnitExists(_AN_S[16])and UnitCanAttack(_AN_S[1],_AN_S[16])and(not UnitIsDead(_AN_S[16]))and(UnitGUID(_AN_S[16])~=UnitGUID(_AN_S[68]))and D:IsSpellInRange(S.ShadowWordPain,_AN_S[16])
local focusVTDur,focusSWPDur=999,999
if hasFocus then local fVT=D:GetDebuff(_AN_S[16],S.VampiricTouch,true)
if fVT<=0 then fVT=D:GetDebuff(_AN_S[16],_AN_S[36],true)end
local fSWP=D:GetDebuff(_AN_S[16],S.ShadowWordPain,true)
if fSWP<=0 then fSWP=D:GetDebuff(_AN_S[16],_AN_S[18],true)end focusVTDur=math.max(0,fVT-effGCD)focusSWPDur=math.max(0,fSWP-effGCD)end
if castingSpellName==_AN_S[39] then swStack=math.min(5,swStack+1)elseif castingSpellName==_AN_S[36] then vtDur=15 focusVTDur=15 swStack=math.min(5,swStack+1)elseif castingSpellName==_AN_S[4] then swaLiftoffDP=0 swaLiftoffTime=0
return S.AutoAttack end
if isMoving then if swdCD<=castWindow and(reaperDur>0 or targetTTD<4)then return S.ShadowWordDeath end
if dpDur<=0 and targetTTD>4 then return S.DevouringPlague end
if swpDur<=0 and targetTTD>4 then return S.ShadowWordPain end
if swdCD<=castWindow then return S.ShadowWordDeath end
return S.DevouringPlague end
if swaLiftoffDP>0 then if swaLiftoffTime>0 and(now-swaLiftoffTime)>0.8 then swaLiftoffDP=0 swaLiftoffTime=0 elseif swaLiftoffDP==1 then local hasteFactor=1+((UnitSpellHaste and UnitSpellHaste(_AN_S[1])or 0)/100)
local swaTotal=(8/hasteFactor)+2.6
if swpDur<=0 and swStack==5 then return S.ShadowWordPain end
if hasFocus and focusSWPDur<=0 and swStack==5 then return S.ShadowWordPain+FOCUS_OFFSET end
if dpDur<=swaTotal then return S.DevouringPlague end
if swdCD<=castWindow then return S.ShadowWordDeath end else return S.AutoAttack end end
if swpDur>0 and swpDur<2.5 and CanSafelyCast(1.0)then return S.MindFlay end
if swdCD<=castWindow and reaperDur>0 and reaperDur<2.0 then return S.ShadowWordDeath end
if swStack==5 and targetTTD>6 then if swpDur<=0 or(curCrit>painCritRecorded+1.0)then return S.ShadowWordPain end end
if hasFocus then if focusSWPDur>0 and focusSWPDur<4.0 and CanSafelyCast(1.0)then return S.MindFlay+FOCUS_OFFSET end
if swStack==5 and(focusSWPDur<=0 or curCrit>focusPainCritRecorded+1.0)then return S.ShadowWordPain+FOCUS_OFFSET end end
if hasShadowWordAbyss and swaCD<=2.0 and swStack==5 and hasFocus then local _,fMaxR=D:GetRange(_AN_S[16])
local fThr=(fMaxR and fMaxR<=20)and(5+swaCD)or(7+swaCD)
if focusSWPDur>0 and focusSWPDur<=fThr and CanSafelyCast(1.0)then return S.MindFlay+FOCUS_OFFSET end
if focusVTDur<=fThr and CanSafelyCast(vtCT)then return S.VampiricTouch+FOCUS_OFFSET end end
if hasShadowWordAbyss and swaCD<=castWindow and swStack==5 and targetTTD>6 and CanSafelyCast(2.0)then local _,tMaxR=D:GetRange(_AN_S[68])
local swaThr=(tMaxR and tMaxR<=20)and(5+swaCD)or(7+swaCD)
if swpDur<=swaThr then return S.MindFlay end
if vtDur>swaThr then return S.ShadowWordAbyss else return S.VampiricTouch end end
if hasP5TwoPiece and swdCD<=castWindow then return S.ShadowWordDeath end
if D:IsBurstItemEnabled(_AN_S[69])and allowBurst and fiendCD<=castWindow and targetTTD>12 then return S.ShadowFiend end
if allowBurst and isBossFight and targetTTD>0 and targetTTD<20 and D:HasAnyCommonBurstReady()then return S.CommonBurst end
if vtDur<=vtCT and targetTTD>6 and CanSafelyCast(vtCT)then if allowBurst and D:HasAnyCommonBurstReady()then return S.CommonBurst end
return S.VampiricTouch end
if hasFocus and focusVTDur<=vtCT and CanSafelyCast(vtCT)then return S.VampiricTouch+FOCUS_OFFSET end
if swaCD>castWindow and dpDur<=0 and targetTTD>6 then return S.DevouringPlague end
if mbCD<=castWindow and CanSafelyCast(mbCT)then return S.MindBlast end
if swdCD<=castWindow and(reaperDur>0 or(targetTTD>0 and targetTTD<3.0))then return S.ShadowWordDeath end
if CanSafelyCast(1.0)and castingSpellName==nil then if now<mfLockUntil then return S.AutoAttack end
return S.MindFlay end
return S.AutoAttack end
local
function EvaluateShadowPriest(cfg,D)
local spell=DecideShadowPriority(cfg,D)
if spell==S.AutoAttack or spell==S.Shadowform then return spell end
if spell==S.MindFlay or spell==(S.MindFlay+FOCUS_OFFSET)then highPrioSinceTime=0
return spell end
if spell==S.ShadowWordDeath and D:IsBurstItemEnabled(_AN_S[70])and D:GetPlayerBuff(BUFF.ReaperMercy,true)>0 and D:GetSpellCD(S.InnerFocus)<=0 then spell=S.InnerFocus end
if highPrioSinceTime==0 then highPrioSinceTime=GetTime()end
local clipState,tick2EndTime=GetClipDecision()
if clipState==_AN_S[66] and highPrioSinceTime<=tick2EndTime then return spell+CLIP_OFFSET end
return spell end
local
function EvaluateShadowPriestAOE(_,D)
if D:HasMagicReflect(_AN_S[68])then return S.AutoAttack end
local castWindow=D:GetSpellQueueWindow()
local isMoving=(GetUnitSpeed and GetUnitSpeed(_AN_S[1])or 0)>0
local inShadowform=(D:GetPlayerBuff(BUFF.Shadowform,false)>0)or(D:GetPlayerBuff(_AN_S[63],false)>0)
if not inShadowform and D:IsPlayerSpell(S.Shadowform)then return S.Shadowform end
if D:IsBurstItemEnabled(_AN_S[69])and D:GetSpellCD(S.ShadowFiend)<=castWindow then return S.ShadowFiend end
if isMoving or D:ShouldStopCast(1.5)then if D:GetDebuff(_AN_S[68],S.DevouringPlague,true)<=0 then return S.DevouringPlague end
if D:GetDebuff(_AN_S[68],S.ShadowWordPain,true)<=0 then return S.ShadowWordPain end
if D:GetSpellCD(S.ShadowWordDeath)<=castWindow then return S.ShadowWordDeath end
return S.AutoAttack end
return(D:IsBurstEnabled()or D:GetSelectedPotion()~=nil)and S.MindSearBurst or S.MindSear end AN:RegisterAPL({id=_AN_S[71],name=_AN_S[72],class=_AN_S[2],specTab=3,author=_AN_S[73],desc=_AN_S[74],burstSkills={{key=_AN_S[69],label=_AN_S[47],spellID=S.ShadowFiend},{key=_AN_S[70],label=_AN_S[44],spellID=S.InnerFocus},},options={{key=_AN_S[75],label=_AN_S[76],default=true},},actions=ShadowActions,aoeDefaultID=S.MindSear,OnInit=function(_,driver)RefreshShadowSnapshot(driver)end,OnDebug=function(D)
local swDur,swStk=D:GetPlayerBuff(BUFF.ShadowWeaving,true)AN:Print(string.format(_AN_S[77],hasP5TwoPiece and"是"or"否",(swDur>0 and swStk or 0),D:GetPlayerBuff(BUFF.ReaperMercy,true),D:GetDebuff(_AN_S[68],S.ShadowWordPain,true),painCritRecorded or 0,D:GetDebuff(_AN_S[68],S.VampiricTouch,true),D:GetDebuff(_AN_S[68],S.DevouringPlague,true),hasShadowWordAbyss and D:GetRawSpellCD(S.ShadowWordAbyss)or-1,D:GetRawSpellCD(S.ShadowWordDeath)))end,Evaluate=EvaluateShadowPriest,EvaluateAOE=EvaluateShadowPriestAOE,})
