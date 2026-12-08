local _,ns=...
local _AN_S=(function(t,k)local r,c,g={},string.char,table.concat for i=1,#t do local a,o=t[i],{} for j=1,#a do o[j]=c((a[j]-k-j*13)%256) end r[i]=g(o) end return r end)({{214,223,225,6,255,25},{189,180,210,217,233,234,255},{77,46,52,115,35,53,153,70,89,193,126,164,231,191,162,14,188,222},{78,3,40,118,52,45,157,67,120,196,123,118,233,164,212,13,243,214},{78,3,40,118,52,45,157,67,120,196,123,118,234,161,212,15,231,0},{79,29,40,114,34,97},{75,35,15,117,87,86,154,116,115,193,104,159},{75,23,39,117,87,86,154,116,115,193,104,159},{75,253,40,114,36,66,155,67,134,192,164,174},{79,46,17,115,52,62,152,122,89,193,136,173},{75,34,18,114,32,87,152,122,89,192,138,136},{79,22,31,114,74,95,157,109,138,195,115,155,231,198,193},{78,44,18,117,81,65,155,91,82,195,137,117,231,146,209,14,230,251},{75,250,47,118,53,94,153,98,108,193,126,164,233,157,167,14,227,211},{75,20,20,117,88,101,154,76,87,192,143,123,233,157,167,14,227,211},{77,6,38,115,37,48,155,123,129,194,118,128,231,188,172},{78,20,0,114,31,100},{75,248,9,115,50,53,157,67,120,191,165,180,234,158,206,14,219,232,54,232,243},{79,46,17,115,52,62,157,67,120,191,165,180,234,152,218,17,200,197,52,21,7},{76,13,52,115,26,57,155,91,82,194,105,170,235,188,158},{77,6,38,115,58,99,157,72,90,193,130,140,231,204,205,15,190,213,53,234,21,95,4,22},{75,34,18,114,32,87,152,122,89,194,120,120},{76,9,47,114,59,59,154,76,87,193,136,177},{78,39,57,114,74,59,154,97,135},{78,3,40,117,41,89,157,91,84},{76,254,6,117,65,74,156,65,83,191,161,128,231,206,159},{79,248,56,114,48,48},{76,244,16,118,77,69},{77,28,63,114,34,97,156,65,83,193,112,125,234,157,199,14,187,206},{149,214,225,0,14,199,154,120,133,193,154,129,232,196,157,15,206,226,90,140,218,220,248,242,18,31,25,40,61,255,71,92,117,128,130,142,174,164,94,144,209,236,251},{149,214,225,0,14,199,156,70,94,195,130,117,230,200,167,16,221,208,90,140,218,220,248,242,18,31,25,40,61,255,71,92,117,128,130,142,174,164},{211,212,227,255,9},{149,214,225,0,14,199,154,91,101,192,165,166,233,189,201,51,101,179,181,209,203,235,248,242,1,22,216,32,53,78,89,91,103,135,125,55,105,170,181,212,226,155,227,213,18,20,48,61,55,85,87,98,126,67,137,169,167,190,204,216,207,159,115,26,81,154,68,125,193,149,161},{76,13,23,114,87,88,155,111,123},{149,214,225,0,14,199,155,68,117,192,152,178,12,62,140,142,170,164,196,209,203,218,239,177,249,14,39,50,52,64,96,86,16,66,131,142,173,187,116,188,174,235,237,9,22,16,46,48,59,87,28,98,130,128,151,165,177,168,120,76,243,42,115,29,86,154,110,122},{77,246,39,114,74,100},{149,214,225,0,14,199,155,72,81,194,107,156,12,62,140,142,170,164,196,209,203,218,239,177,249,14,39,50,52,64,96,86,16,66,131,142,173,187,116,188,174,235,237,9,22,16,46,48,59,87,28,98,130,128,151,165,177,168,120,76,243,42,115,29,86,154,110,122},{77,250,3,116,29,78},{76,42,55,115,76,51,154,118,79,193,128,148},{149,214,225,0,14,199,154,91,101,192,165,166,233,144,216,16,185,234,90,140,218,220,248,242,18,31,25,40,61,255,71,92,117,128,130,142,174,164,94,144,209,220,251,9,194,10,252,57,59,87,100,94,124,126,137,165,106,176,208,206,229,243,255,246,198,154,65,120,193,107,164,232,188,200},{76,13,23,114,87,88,155,66,138,194,107,156},{149,214,225,0,14,199,155,77,124,194,141,162,12,62,140,142,170,164,196,209,203,218,239,177,249,14,39,50,52,64,96,86,16,66,131,142,173,187,116,188,174,235,237,9,22,16,46,48,59,87,28,98,130,128,151,165,177,168,120,76,243,42,115,29,86,154,110,122},{77,255,46,116,63,84},{149,214,225,0,14,199,154,120,133,191,161,166,230,200,167,16,228,240,90,140,218,220,248,242,18,31,25,40,61,255,71,92,117,128,130,142,174,164,94,144,209,220,251,9,194,10,252,57,59,87,100,94,124,126,137,165,106,176,208,206,229,243,255,246,198,154,65,120,193,107,164,232,188,200},{76,42,55,113,83,88,152,122,89,194,150,162},{149,214,225,0,14,199,155,85,109,192,121,178,231,151,162,15,235,196},{77,7,31,114,43,100,153,73,84,193,157,118},{149,214,225,0,14,199,154,91,101,192,165,166,233,146,164,16,186,243},{76,13,23,114,87,88,155,68,86,194,108,165},{149,214,225,0,14,199,15,1,62,71,73,110,103,129,121,73,28,221,231,66,39,40,104,74,41,145,56,87},{76,13,23,114,87,88,152,122,89,193,104,135},{149,214,225,0,14,199,15,1,49,80,90,104,113,129,121,73,28,221,231,66,39,40,104,74,41,145,56,87},{149,214,225,0,14,199,153,79,82,195,167,133,234,190,161,14,200,213},{75,1,4,117,89,55,156,112,83,192,122,135},{149,214,225,0,14,199,15,1,49,80,90,104,113,129,121,73,27,223,0,68,245,40,107,18,73},{75,15,48,116,37,88,155,66,121},{149,214,225,0,14,199,156,70,94,195,130,117,232,171,203},{78,248,16,117,52,39,154,93,125},{78,248,16,117,52,39,152,122,89,194,143,130},{149,231,225,255,1,12,40,38,60,64,85,110,34,106,128,142,151,167,173,184,216,230,236,242,16,24,21,207,1,82,96,90,120,135,129,161,174,168,183,204,120,170,248,250,22,16,48,61,55,70,91,29,101,122,147,158,160,172,204,194,124,174,239,250,25,39,224,40,26,87,89,117,130,124,154,156,167,195,136,206,238,236,3,17,29,20,228,184,95,150,223,137,194,6,218,230},{180,194,206,210},{172,229,225,250,255},{169,194,205,207,219,251,19,13,29,34,71,58,88,84,106,125,149,152,158,163,179,195,216,214,240,240,252},{182,191,193,230,223,249,19,19,19,34,45,67,97,84,106,106,120,143,149,161},{182,191,193,230,223,249,19,21,15,45,47,58,86,110,95,113,119,145,151,162,174},{181,225,197,3,255,21,40},{185,195,197,217,230,6,247,2,33,47,71,72,87,82,95,110,137,150},{218,212,242,244,255,27},{182,194,211,225,249,244,249,21,19,42,58},{167,191,201,212,232,6,0,21},{170,194,213,207,230,236,19,3,35,45,54},{182,197,207,207,223,6,7,3},{185,188,206,212,230,236,19,3,35,45,54},{185,195,197,217,230,6,245,22,32,28,71,54,82,95,104,114,123,135},{185,195,197,217,230,6,245,22,32,28,71,54,82,95,104,114,123,135,175,161,185,202,201},{76,13,23,114,87,88,153,78,126,195,150,165},{74,48,25,116,29,83,153,78,126,195,150,165},{185,195,197,217,230,6,1,10,33,46,45,57},{75,3,56,117,59,39,156,90,121,194,166,153},{75,34,4,116,46,70},{189,180,210,217,233,234,255,32,18,32,59,73,84,100,95,125,127,146,158},{76,34,1,116,27,84,154,93,125,192,139,160},{77,252,27,114,62,78},{76,38,48,114,55,77,157,72,91,196,123,173,232,166,210,14,187,204,54,249,247,93,51,18,133,44,101,171,110,142,219,181,160,249,213,174,32,223,243,70,254,9,110,46,92,151,63,134,187,107,148,226,184,177,9,190,211,122,61,244,254,102,19,28,141,54,103,180,100,157,218,129,143,1,196,239,37,207,221,156,91,52,18,132,50,61,171,88,97,207,180,157,247,164,180,31,224,234,69,42,43,110,66,78,145,59,73,187,124,134,225,198,199,82,20,250,227,62,231,29,99,26,36,219,151,112,78,190,148,145,230,164,208,13,188,235,52,241,21,94,26,65,130,99,88,168,87,151,205,119,133,247,211,172,30,221,241,68,245,6,106,75,45,147,81,103,188,101,127,227,169,186,9,187,234,48,251,16,95,57,22,125,56,96,164,87,89,201,170,146,241,202,196,83,129,156,159,135,93,21,60,130,48,59,167,94,109,207,141,163,248,161,187,31,201,225,70,5,248,105,75,42,147,96,83,182,96,111},{199,232,244,252,224,12,25,53,33,67,73,89,113,134,130,158,168,188},{78,50,17,115,34,63,212,163,87,127,32,21,233,175,157,15,205,249,51,221,250,93,30,40,131,104,105,169,139,106,210,121,152,246,160,190,34,206,254,70,248,35,112,25,60,147,116,84,187,113,143,226,166,199,13,184,200,49,236,35},{199,232,244,252,227,21,26,38,64,73,87},{168,194,211,224,128,47,76,166,87,132,204,178,155,47,78,89,180,121,133,125,81,30,22,121,37,85,157,79,122,196,123,165,235,167,196,16,186,215,57,253,30,98,19,70,137,48,103,172,86,116},{76,34,1,116,27,84,156,112,88,193,126,162,241,203,182,17,237,224,55,3,37,180,169,4,28,208,43,229,78,255,209,129,140,249,213,174,124,188,186,199,171,160,182,198,8,34,220,69,246,204,139,146,240,173,171,110,99,190,120,225,146,103,31,54,227,216,238,253,64,12,25,33,138,59,14,207,217,52,25,26,179,168,244,189,142,116,93,184,97,151,53,42,118,63,168,89,43,228,8,83,22,38,209,198,33}},89)
local AN=ns.AN
if select(2,UnitClass(_AN_S[1]))~=_AN_S[2] then return end
local S={SummonImp=688,FelArmor=47893,LifeTap=57946,CurseOfDoom=47867,Shadowflame=61290,Shadowburn=47827,ChaosMeteor=1295386,ChaosMeteorBurst=-1295386,Conflagrate=17962,Immolate=47811,ChaosBolt=59172,ShadowBolt=47809,Incinerate=47838,ShadowfuryCursor=47847,ShadowfuryPlayer=-47847,Inferno=1122,Corruption=47813,SeedOfCorruption=47836,AOESeedBurst=-47836,AutoAttack=6603,}
local BUFF={FelArmor=47893,LifeTap=63321,Backdraft=54277,EmpoweredImp=47283,}
local DEBUFF={Immolate=47811,Shadowburn=29341,CurseOfDoom=47867,Corruption=47813,Shadowflame=61291,ShadowStack=1295140,AshStack=1295144,}
local ITEM={InfernalStone=5565,}
local NO_LIFETAP_TARGETS={[_AN_S[3]]=true,[_AN_S[4]]=true,[_AN_S[5]]=true,}
local NO_DOOM_TARGETS={[_AN_S[6]]=true,[_AN_S[7]]=true,[_AN_S[8]]=true,[_AN_S[9]]=true,[_AN_S[10]]=true,[_AN_S[11]]=true,[_AN_S[12]]=true,[_AN_S[13]]=true,[_AN_S[14]]=true,[_AN_S[15]]=true,[_AN_S[16]]=true,[_AN_S[17]]=true,[_AN_S[18]]=true,[_AN_S[19]]=true,[_AN_S[20]]=true,[_AN_S[21]]=true,[_AN_S[22]]=true,}
local NO_INFERNO_TARGETS={[_AN_S[20]]=true,[_AN_S[22]]=true,[_AN_S[21]]=true,[_AN_S[23]]=true,[_AN_S[24]]=true,[_AN_S[25]]=true,[_AN_S[26]]=true,[_AN_S[3]]=true,[_AN_S[5]]=true,[_AN_S[27]]=true,[_AN_S[28]]=true,[_AN_S[29]]=true,}
local CHAOS_METEOR_NORMAL=_AN_S[30]
local AOE_SEED_NORMAL=_AN_S[31]
local
function BuildChaosMeteorBurstMacro(D)
return D:BuildBurstPrefix()..CHAOS_METEOR_NORMAL end
local
function BuildAOESeedBurstMacro(D)
return D:BuildBurstPrefix()..AOE_SEED_NORMAL end
local DestructionActions={{id=S.ShadowBolt,type=_AN_S[32],value=_AN_S[33],icon=_AN_S[34],displaySpell=S.ShadowBolt},{id=S.Incinerate,type=_AN_S[32],value=_AN_S[35],icon=_AN_S[36],displaySpell=S.Incinerate},{id=S.Conflagrate,type=_AN_S[32],value=_AN_S[37],icon=_AN_S[38],displaySpell=S.Conflagrate},{id=S.ChaosMeteorBurst,type=_AN_S[32],value=CHAOS_METEOR_NORMAL,macroBuilder=BuildChaosMeteorBurstMacro,icon=_AN_S[39],displaySpell=S.ChaosMeteor},{id=S.ChaosMeteor,type=_AN_S[32],value=CHAOS_METEOR_NORMAL,icon=_AN_S[39],displaySpell=S.ChaosMeteor},{id=S.Shadowburn,type=_AN_S[32],value=_AN_S[40],icon=_AN_S[41],displaySpell=S.Shadowburn},{id=S.Immolate,type=_AN_S[32],value=_AN_S[42],icon=_AN_S[43],displaySpell=S.Immolate},{id=S.ChaosBolt,type=_AN_S[32],value=_AN_S[44],icon=_AN_S[45],displaySpell=S.ChaosBolt},{id=S.LifeTap,type=_AN_S[32],value=_AN_S[46],icon=_AN_S[47],displaySpell=S.LifeTap},{id=S.Shadowflame,type=_AN_S[32],value=_AN_S[48],icon=_AN_S[49],displaySpell=S.Shadowflame},{id=S.ShadowfuryPlayer,type=_AN_S[32],value=_AN_S[50],icon=_AN_S[51],displaySpell=S.ShadowfuryCursor},{id=S.ShadowfuryCursor,type=_AN_S[32],value=_AN_S[52],icon=_AN_S[51],displaySpell=S.ShadowfuryCursor},{id=S.CurseOfDoom,type=_AN_S[32],value=_AN_S[53],icon=_AN_S[54],displaySpell=S.CurseOfDoom},{id=S.Inferno,type=_AN_S[32],value=_AN_S[55],icon=_AN_S[56],displaySpell=S.Inferno},{id=S.Corruption,type=_AN_S[32],value=_AN_S[57],icon=_AN_S[58],displaySpell=S.Corruption},{id=S.SeedOfCorruption,type=_AN_S[32],value=AOE_SEED_NORMAL,icon=_AN_S[59],displaySpell=S.SeedOfCorruption},{id=S.AOESeedBurst,type=_AN_S[32],value=AOE_SEED_NORMAL,macroBuilder=BuildAOESeedBurstMacro,icon=_AN_S[59],displaySpell=S.SeedOfCorruption},{id=S.AutoAttack,type=_AN_S[32],value=_AN_S[60],icon=S.AutoAttack,displaySpell=S.AutoAttack},}
local cycleMode=_AN_S[61]
local probeSBDone=false
local alignLTDone=false
local doubleBurnSBLeft=0
local singleSBCount=0
local singleIncCount=0
local inFlightShadow=0
local inFlightShadowUntil=0
local inFlightAsh=0
local inFlightAshUntil=0
local lastImmCastTime=0
local lastTargetChange=0
local
function ResetCycleState()cycleMode=_AN_S[61] probeSBDone=false alignLTDone=false doubleBurnSBLeft=0 singleSBCount=0 singleIncCount=0 inFlightShadow=0 inFlightShadowUntil=0 inFlightAsh=0 inFlightAshUntil=0 lastImmCastTime=0 end
local stateTracker=CreateFrame(_AN_S[62])stateTracker:RegisterEvent(_AN_S[63])stateTracker:RegisterEvent(_AN_S[64])stateTracker:RegisterEvent(_AN_S[65])stateTracker:SetScript(_AN_S[66],function(_,event)
if event==_AN_S[64] or event==_AN_S[65] then ResetCycleState()
if event==_AN_S[65] then lastTargetChange=GetTime()end
return end
if event~=_AN_S[63] then return end
local _,subEvent,_,srcGUID,_,_,_,destGUID,_,_,_,spellID,spellName=CombatLogGetCurrentEventInfo()
if srcGUID~=UnitGUID(_AN_S[1])then return end
local now=GetTime()
if subEvent==_AN_S[67] then local targetGUID=UnitGUID(_AN_S[68])
local isCurrentTarget=(targetGUID~=nil and destGUID==targetGUID)
if spellID==S.ChaosMeteor or spellName==_AN_S[39] then cycleMode=_AN_S[69] probeSBDone=false alignLTDone=false doubleBurnSBLeft=0 singleSBCount=0 singleIncCount=0
if isCurrentTarget then inFlightShadow=0 inFlightAsh=0 end elseif spellID==S.Conflagrate or spellName==_AN_S[38] then if cycleMode==_AN_S[69] or cycleMode==_AN_S[70] then cycleMode=_AN_S[71] doubleBurnSBLeft=3 elseif cycleMode==_AN_S[71] and doubleBurnSBLeft<=0 then doubleBurnSBLeft=0 end elseif spellID==S.LifeTap or spellName==_AN_S[47] then if cycleMode==_AN_S[70] then alignLTDone=true end elseif spellID==S.ShadowBolt or spellName==_AN_S[34] then if isCurrentTarget then inFlightShadow=math.min(2,inFlightShadow+1)inFlightShadowUntil=now+1.6 end
if cycleMode==_AN_S[69] or cycleMode==_AN_S[72] then cycleMode=_AN_S[72] probeSBDone=true elseif cycleMode==_AN_S[71] and doubleBurnSBLeft>0 then doubleBurnSBLeft=doubleBurnSBLeft-1 elseif cycleMode==_AN_S[73] then singleSBCount=singleSBCount+1 end elseif spellID==S.Incinerate or spellName==_AN_S[36] then if isCurrentTarget then inFlightAsh=math.min(2,inFlightAsh+1)inFlightAshUntil=now+1.6 end
if cycleMode==_AN_S[73] then singleIncCount=singleIncCount+1 end elseif spellID==S.ChaosBolt or spellName==_AN_S[45] then if isCurrentTarget then inFlightAsh=math.min(2,inFlightAsh+1)inFlightAshUntil=now+1.6 end elseif spellID==S.Immolate or spellName==_AN_S[43] then if isCurrentTarget then lastImmCastTime=now inFlightAsh=math.min(2,inFlightAsh+1)inFlightAshUntil=now+0.6 end end elseif(subEvent==_AN_S[74] or subEvent==_AN_S[75])and destGUID==UnitGUID(_AN_S[68])then if spellID==DEBUFF.ShadowStack or spellName==_AN_S[76] then inFlightShadow=math.max(0,inFlightShadow-1)elseif spellID==DEBUFF.AshStack or spellName==_AN_S[77] then inFlightAsh=math.max(0,inFlightAsh-1)end elseif subEvent==_AN_S[78] and destGUID==UnitGUID(_AN_S[68])then if spellID==S.ShadowBolt or spellName==_AN_S[34] then inFlightShadow=math.max(0,inFlightShadow-1)elseif spellID==S.Incinerate or spellName==_AN_S[36] or spellID==S.ChaosBolt or spellName==_AN_S[45] or spellID==S.Immolate or spellName==_AN_S[43] then inFlightAsh=math.max(0,inFlightAsh-1)end end end)
local
function EvaluateDestructionWarlock(cfg,D)
local castWindow=D:GetSpellQueueWindow()
local isCombat=UnitAffectingCombat(_AN_S[1])
local isMoving=(GetUnitSpeed and GetUnitSpeed(_AN_S[1])or 0)>0
local manaPct=D:GetPowerPercent(_AN_S[1],0)
local playerHP=D:GetHPPercent(_AN_S[1])
local now=GetTime()
if now>inFlightShadowUntil then inFlightShadow=0 end
if now>inFlightAshUntil then inFlightAsh=0 end
local gcd=D:GetGCD()
local castingSpellName,_,_,_,endTimeMs
if UnitCastingInfo then castingSpellName,_,_,_,endTimeMs=UnitCastingInfo(_AN_S[1])elseif CastingInfo then castingSpellName,_,_,_,endTimeMs=CastingInfo()end
local effectiveGCD=gcd
if castingSpellName and endTimeMs then effectiveGCD=math.max((endTimeMs/1000)-now,gcd)end
local
function cd(spellID)
local raw=D:GetRawSpellCD(spellID)
if raw>=999 then return 999 end
return math.max(0,raw-effectiveGCD)end
local meteorAction=(D:IsBossFight()and(D:IsBurstEnabled()or D:GetSelectedPotion()~=nil))and S.ChaosMeteorBurst or S.ChaosMeteor
local hasInferno=(cfg.autoInferno~=false)and D:IsPlayerSpell(S.Inferno)
local targetName=UnitName(_AN_S[68])or""
local targetDeadTime=D:GetTTD()
local isEncounterOrDummy=(IsEncounterInProgress and IsEncounterInProgress())or(IsResting and IsResting())
local isBoss=isEncounterOrDummy and D:IsBoss(_AN_S[68])
local minRange,maxRange=D:GetRange(_AN_S[68])
local isSFRange=(maxRange~=nil and maxRange<=10)and(minRange==nil or minRange<10)
local isNear8Yd=(maxRange~=nil and maxRange<=8)
local isCoDRange=D:IsSpellInRange(S.CurseOfDoom,_AN_S[68])
local isNearDown=(isBoss and targetDeadTime<5)
local shadowfuryAction=(cfg.autoFeetShadowfury~=false and isNear8Yd)and S.ShadowfuryPlayer or S.ShadowfuryCursor
local felArmorRem=D:GetPlayerBuff(BUFF.FelArmor,true)
local ltRawRem=D:GetPlayerBuff(BUFF.LifeTap,true)
local ltDuration=math.max(0,ltRawRem-effectiveGCD)
local backdraftDur,backdraftCount=D:GetPlayerBuff(BUFF.Backdraft,true)
local empImpRem=D:GetPlayerBuff(BUFF.EmpoweredImp,true)
local hasVampSwarm=D:GetPlayerDebuff(_AN_S[79])>0
local hasInfest=D:GetPlayerDebuff(_AN_S[80])>0
local canLifeTap=(not NO_LIFETAP_TARGETS[targetName])and(not hasVampSwarm)and(not hasInfest)and(playerHP>30)
local immRawRem=D:GetDebuff(_AN_S[68],DEBUFF.Immolate,true)
local immDuration=math.max(0,immRawRem-effectiveGCD)
local sbRawRem=D:GetDebuff(_AN_S[68],DEBUFF.Shadowburn,true)
local sbDuration=math.max(0,sbRawRem-effectiveGCD)
local codDuration=D:GetDebuff(_AN_S[68],DEBUFF.CurseOfDoom,true)
local corrRawRem=D:GetDebuff(_AN_S[68],DEBUFF.Corruption,true)
local corrDuration=math.max(0,corrRawRem-effectiveGCD)
local sfRawRem=D:GetDebuff(_AN_S[68],DEBUFF.Shadowflame,true)
local sfDuration=math.max(0,sfRawRem-effectiveGCD)
local _,rawShadowCount=D:GetDebuff(_AN_S[68],DEBUFF.ShadowStack,true)
local _,rawAshCount=D:GetDebuff(_AN_S[68],DEBUFF.AshStack,true)
local shadowCount=math.min(6,(rawShadowCount or 0)+inFlightShadow)
local ashCount=math.min(6,(rawAshCount or 0)+inFlightAsh)
local sbCD=cd(S.Shadowburn)
local chaosMeteorCD=cd(S.ChaosMeteor)
local conflagrateCD=cd(S.Conflagrate)
local chaosBoltCD=cd(S.ChaosBolt)
local codCD=cd(S.CurseOfDoom)
local sfCD=cd(S.Shadowflame)
local shadowfuryCD=cd(S.ShadowfuryCursor)
local infernoCD=cd(S.Inferno)
local hastePercent=UnitSpellHaste and UnitSpellHaste(_AN_S[1])or 0
local hasteThreshold=14
local immCT=D:GetSpellCastTime(_AN_S[43],1.5)
local chaosMeteorCT=D:GetSpellCastTime(_AN_S[39],1.5)+0.1
local shadowBoltCT=D:GetSpellCastTime(_AN_S[34],2.5)
local incinerateCT=D:GetSpellCastTime(_AN_S[36],2.25)
local chaosBoltCT=D:GetSpellCastTime(_AN_S[45],2.0)
local gcdScale=150/(100+hastePercent)
local pureShadowBoltCT=shadowBoltCT
local pureIncinerateCT=incinerateCT
if backdraftDur>0 and(ashCount+shadowCount+backdraftCount<12)then pureShadowBoltCT=shadowBoltCT/0.7 pureIncinerateCT=incinerateCT/0.7 end
if castingSpellName==_AN_S[39] then shadowCount=0 ashCount=0 chaosMeteorCD=8 elseif castingSpellName==_AN_S[43] then isCombat=true ashCount=math.min(6,ashCount+1)immDuration=15 elseif castingSpellName==_AN_S[45] then isCombat=true ashCount=math.min(6,ashCount+1)chaosBoltCD=12 elseif castingSpellName==_AN_S[34] then isCombat=true shadowCount=math.min(6,shadowCount+1)elseif castingSpellName==_AN_S[36] then isCombat=true ashCount=math.min(6,ashCount+1)end
if castingSpellName~=nil and sfDuration>0 then shadowCount=math.min(6,shadowCount+1)end
if lastImmCastTime>0 and(now-lastImmCastTime)>=0 and(now-lastImmCastTime)<0.35 then immDuration=math.max(immDuration,14)else lastImmCastTime=0 end
local canConflagTarget=(immDuration>0.4)or(sfDuration>0.4)
local METEOR_SAFETY=0.25
local meteorCover=chaosMeteorCT+castWindow+METEOR_SAFETY
local
function BlocksMeteor(actionSec)
if sbDuration<=0 then return false end
if chaosMeteorCD>(actionSec+castWindow)then return false end
if shadowCount>=6 and ashCount>=6 then return sbDuration<=(actionSec+meteorCover)end
if shadowCount>=5 and ashCount>=5 and(shadowCount+ashCount>=10)then return sbDuration<=(actionSec+meteorCover)end
return false end
if D:HasMagicReflect(_AN_S[68])then return S.AutoAttack end
local
function CanSafelyCast(castSec)
return(not isMoving)and(not D:ShouldStopCast(castSec))end
local justSwitchedTarget=(now-lastTargetChange)<0.30
local meteorReadyNow=CanSafelyCast(chaosMeteorCT)and(sbDuration>chaosMeteorCT)and(chaosMeteorCD<=castWindow)and(not justSwitchedTarget or((rawShadowCount or 0)>=6 and(rawAshCount or 0)>=6))and((shadowCount>=6 and ashCount>=6)or(shadowCount+ashCount>=10 and sbDuration<chaosMeteorCT+1.0))
if not isCombat or not UnitExists(_AN_S[68])or not UnitCanAttack(_AN_S[1],_AN_S[68])or UnitIsDead(_AN_S[68])then if not isMoving then return S.ShadowBolt end
return S.AutoAttack end
if meteorReadyNow then if empImpRem>chaosMeteorCT then return meteorAction end
if backdraftCount<=0 and canConflagTarget and conflagrateCD<=castWindow and not BlocksMeteor(gcdScale)then return S.Conflagrate end
return meteorAction end
if isNearDown then if sbCD<=castWindow then return S.Shadowburn end
if CanSafelyCast(chaosMeteorCT)and(not justSwitchedTarget)and(sbDuration>=chaosMeteorCT or targetDeadTime<3)and chaosMeteorCD<=castWindow and(shadowCount+ashCount>=4)then return meteorAction end
if sfCD<=castWindow and isSFRange and targetDeadTime<1.2 then return S.Shadowflame end end
local hasLTGlyph=D:IsUsingGlyph(_AN_S[47])or D:IsUsingGlyph(63320)
if canLifeTap and((hasLTGlyph and ltDuration<=math.max(3,chaosMeteorCD))or manaPct<=15)and targetDeadTime>10 and not BlocksMeteor(gcdScale)and(sbDuration<=chaosMeteorCD or sbDuration>chaosMeteorCT+3)then return S.LifeTap end
if cycleMode==_AN_S[69] then if canConflagTarget and conflagrateCD<=castWindow then return S.Conflagrate elseif CanSafelyCast(shadowBoltCT)then if shadowCount<6 then return S.ShadowBolt else cycleMode=_AN_S[72] probeSBDone=true end end end
if cycleMode==_AN_S[72] and(probeSBDone or castingSpellName==_AN_S[34])then if conflagrateCD<=1.0 then cycleMode=_AN_S[70] alignLTDone=false else cycleMode=_AN_S[73] singleSBCount=0 singleIncCount=0 end end
if cycleMode==_AN_S[70] then if canConflagTarget and conflagrateCD<=castWindow then return S.Conflagrate elseif not alignLTDone and canLifeTap and conflagrateCD>castWindow and conflagrateCD<=1.2 then return S.LifeTap elseif conflagrateCD>1.2 then cycleMode=_AN_S[73] singleSBCount=0 singleIncCount=0 end end
if canConflagTarget and conflagrateCD<=castWindow and not BlocksMeteor(gcdScale)then if ashCount<6 or backdraftCount<=0 then return S.Conflagrate end end
if sbCD<=castWindow and sbDuration<=0 then local afterSBShadow=math.min(6,shadowCount+2)
local afterSBAsh=ashCount
local canUseConflagInWin=(afterSBAsh<=4)and(conflagrateCD<=4.0)and((immDuration>conflagrateCD)or(sfDuration>conflagrateCD))
local bdStacks=(backdraftDur>gcdScale)and(backdraftCount or 0)or 0
local minTotalAfterSB=canUseConflagInWin and 7 or(bdStacks>=2 and 8 or 9)
if(afterSBShadow+afterSBAsh)>=minTotalAfterSB then local estTime=gcdScale
if canUseConflagInWin then afterSBAsh=math.min(6,afterSBAsh+2)estTime=estTime+gcdScale bdStacks=math.max(bdStacks,3)end
if afterSBShadow<=4 and shadowfuryCD<=3.0 then afterSBShadow=math.min(6,afterSBShadow+2)estTime=estTime+gcdScale end
if(afterSBShadow<=4 or afterSBAsh<=4)and isSFRange and sfCD<=3.0 then afterSBShadow=math.min(6,afterSBShadow+2)afterSBAsh=math.min(6,afterSBAsh+2)estTime=estTime+gcdScale end
if canLifeTap and hasLTGlyph and ltDuration<=8.5 then estTime=estTime+gcdScale end
local needShadow=math.max(0,6-afterSBShadow)
local needAsh=math.max(0,6-afterSBAsh)
local bdForShadow=math.min(needShadow,bdStacks)
local bdForAsh=math.min(needAsh,bdStacks-bdForShadow)
local castShadowTime=bdForShadow*(pureShadowBoltCT*0.7)+(needShadow-bdForShadow)*pureShadowBoltCT
local castAshTime=bdForAsh*(pureIncinerateCT*0.7)+(needAsh-bdForAsh)*pureIncinerateCT
if needAsh>0 and chaosBoltCD<=4.0 and chaosBoltCT<pureIncinerateCT then castAshTime=castAshTime-(pureIncinerateCT-chaosBoltCT)end estTime=estTime+castShadowTime+castAshTime+chaosMeteorCT
if estTime<=8.4 and chaosMeteorCD<=(8.4-chaosMeteorCT)then return S.Shadowburn end end end
if isBoss and not NO_DOOM_TARGETS[targetName]and targetDeadTime>70 and codDuration<=0 and codCD<=castWindow and isCoDRange and not BlocksMeteor(gcdScale)and(isMoving or chaosMeteorCD>0)then return S.CurseOfDoom end
if isMoving then if canConflagTarget and conflagrateCD<=castWindow then return S.Conflagrate end
if sfCD<=castWindow and isSFRange then return S.Shadowflame end
if shadowfuryCD<=castWindow and isSFRange and shadowCount<=4 then return shadowfuryAction end
if sbCD<=castWindow and sbDuration<=0 and(math.min(6,shadowCount+2)+ashCount>=7)then return S.Shadowburn end
if canLifeTap and hasLTGlyph and ltDuration<=15 and targetDeadTime>10 then return S.LifeTap end
if corrDuration<=0 and targetDeadTime>6 then return S.Corruption end
if canLifeTap and manaPct<=90 and targetDeadTime>10 then return S.LifeTap end
return S.AutoAttack end
if hasInferno and isBoss and not NO_INFERNO_TARGETS[targetName]and targetDeadTime>20 and targetDeadTime<65 and infernoCD<=castWindow and not BlocksMeteor(immCT)and D:GetItemCount(ITEM.InfernalStone)>0 then return S.Inferno end
if CanSafelyCast(immCT)and(immDuration+0.05<immCT)and targetDeadTime>=5 and not BlocksMeteor(immCT)then return S.Immolate end
if sfCD<=castWindow and isSFRange and not BlocksMeteor(gcdScale)and(ashCount<6 or shadowCount<6)and(((ashCount<=4 or shadowCount<=4)and sbDuration>chaosMeteorCD and sbDuration<=((6-ashCount)*pureIncinerateCT+(6-shadowCount)*pureShadowBoltCT+chaosMeteorCT))or(ashCount<=4 and shadowCount<=4 and hastePercent<hasteThreshold)or(ashCount<=3 and shadowCount<=3 and sbCD<=castWindow and chaosMeteorCD<=0))then return S.Shadowflame end
if shadowfuryCD<=castWindow and isSFRange and shadowCount<=4 and not BlocksMeteor(gcdScale)then if cycleMode==_AN_S[73] or(sbDuration>chaosMeteorCD and((sbDuration<=((6-ashCount)*pureIncinerateCT+(6-shadowCount)*pureShadowBoltCT+chaosMeteorCT+1.5))or hastePercent<hasteThreshold))then return shadowfuryAction end end
local reserveShadowForSB=(shadowCount>=4)and(sbDuration<=0)and(sbCD<=5.0)
local preferFireOverShadow=reserveShadowForSB and(ashCount<6)
if CanSafelyCast(shadowBoltCT)and cycleMode==_AN_S[71] and doubleBurnSBLeft>0 and backdraftCount>0 and shadowCount<6 and not preferFireOverShadow and not BlocksMeteor(shadowBoltCT)then return S.ShadowBolt end
if CanSafelyCast(chaosBoltCT)and chaosBoltCD<=castWindow and ashCount<6 and not BlocksMeteor(chaosBoltCT)then return S.ChaosBolt end
if cycleMode==_AN_S[73] then if CanSafelyCast(shadowBoltCT)and singleSBCount<2 and shadowCount<6 and not preferFireOverShadow and not BlocksMeteor(shadowBoltCT)then return S.ShadowBolt end
if CanSafelyCast(incinerateCT)and singleIncCount<2 and ashCount<6 and not BlocksMeteor(incinerateCT)then if immDuration<=incinerateCT and targetDeadTime>=5 and CanSafelyCast(immCT)and not BlocksMeteor(immCT)then return S.Immolate end
return S.Incinerate end end
if CanSafelyCast(shadowBoltCT)and shadowCount<=ashCount and shadowCount<=5 and not preferFireOverShadow and not BlocksMeteor(shadowBoltCT)and(shadowCount<=3 or(6-shadowCount)*pureShadowBoltCT<sbCD+gcdScale)then return S.ShadowBolt end
if CanSafelyCast(incinerateCT)and ashCount<=5 and not BlocksMeteor(incinerateCT)and(ashCount<=3 or preferFireOverShadow or(6-ashCount)*pureIncinerateCT<conflagrateCD+gcdScale)then if immDuration<=incinerateCT and targetDeadTime>=5 and CanSafelyCast(immCT)and not BlocksMeteor(immCT)then return S.Immolate end
return S.Incinerate end
if effectiveGCD<castWindow then if(preferFireOverShadow or shadowCount>=6)and ashCount<6 and CanSafelyCast(incinerateCT)and not BlocksMeteor(incinerateCT)then if immDuration<=incinerateCT and targetDeadTime>=5 and CanSafelyCast(immCT)and not BlocksMeteor(immCT)then return S.Immolate end
return S.Incinerate end
if CanSafelyCast(shadowBoltCT)then return S.ShadowBolt end end
return S.AutoAttack end
local
function EvaluateDestructionWarlockAOE(cfg,D)
if D:HasMagicReflect(_AN_S[68])then return S.AutoAttack end
local targetName=UnitName(_AN_S[68])or""
local manaPct=D:GetPowerPercent(_AN_S[1],0)
local playerHP=D:GetHPPercent(_AN_S[1])
local isMoving=(GetUnitSpeed and GetUnitSpeed(_AN_S[1])or 0)>0
local targetDeadTime=D:GetTTD()
local ltRem=D:GetPlayerBuff(BUFF.LifeTap,true)
local hasLTGlyph=D:IsUsingGlyph(_AN_S[47])or D:IsUsingGlyph(63320)
local hasVampSwarm=D:GetPlayerDebuff(_AN_S[79])>0
local hasInfest=D:GetPlayerDebuff(_AN_S[80])>0
local canLifeTap=(not NO_LIFETAP_TARGETS[targetName])and(not hasVampSwarm)and(not hasInfest)and(playerHP>30)
if canLifeTap and(manaPct<=20 or(hasLTGlyph and ltRem<=2 and targetDeadTime>6))then return S.LifeTap end
local seedCT=D:GetSpellCastTime(_AN_S[59],2.0)
if isMoving or D:ShouldStopCast(seedCT)then if canLifeTap and manaPct<=80 and targetDeadTime>6 then return S.LifeTap end
return S.AutoAttack end
return(D:IsBurstEnabled()or D:GetSelectedPotion()~=nil)and S.AOESeedBurst or S.SeedOfCorruption end AN:RegisterAPL({id=_AN_S[81],name=_AN_S[82],class=_AN_S[2],author=_AN_S[83],desc=_AN_S[84],options={{key=_AN_S[85],label=_AN_S[86],default=true},{key=_AN_S[87],label=_AN_S[88],default=true},},actions=DestructionActions,aoeDefaultID=S.AOESeedBurst,OnInit=function()ResetCycleState()end,OnDebug=function(D)
local minR,maxR=D:GetRange(_AN_S[68])
local _,shStk=D:GetDebuff(_AN_S[68],DEBUFF.ShadowStack,true)
local _,asStk=D:GetDebuff(_AN_S[68],DEBUFF.AshStack,true)AN:Print(string.format(_AN_S[89],tostring(minR),tostring(maxR),D:GetPlayerBuff(BUFF.LifeTap,true),(D:IsUsingGlyph(_AN_S[47])or D:IsUsingGlyph(63320))and"有"or"无",D:GetPowerPercent(_AN_S[1],0),shStk or 0,asStk or 0,tostring(cycleMode)))end,Evaluate=EvaluateDestructionWarlock,EvaluateAOE=EvaluateDestructionWarlockAOE,})
