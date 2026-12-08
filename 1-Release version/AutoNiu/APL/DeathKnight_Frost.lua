local _,ns=...
local _AN_S=(function(t,k)local r,c,g={},string.char,table.concat for i=1,#t do local a,o=t[i],{} for j=1,#a do o[j]=c((a[j]-k-j*13)%256) end r[i]=g(o) end return r end)({{169,178,180,217,210,236},{125,139,148,180,181,197,213,221,232,246,15},{32,220,17,71,4,255},{30,204,3,73,9,22,109,29,52,147,66,131},{31,243,14,68,40,8,108,56,74,151,84,85},{173,167,197,199,210,238},{127,184,180,205,210},{137,146,148,185,178,204,230,217,239,2,0,26,30,48,54,91,96,101,117,124,129},{137,146,148,185,178,204,230,217,242,3,4,24,34,39,61,80,104,89,107,113,139,145,156,168},{137,146,148,185,178,204,230,230,230,245,0,22,52,38,56,79,74,88,111,117,129},{137,146,148,185,178,204,230,230,230,245,0,22,52,39,61,61,75,98,104,116},{137,146,148,185,178,204,230,232,226,250,0,22,41,65,68,76,77,87,119,117},{122,137,167,169,195,191,230,232,226,250,0,22,41,65,54,78,88,107,115,143,128,146,152,178,184,195,207},{128,146,172,176,181,217,220,228,229,239,15,13,25},{126,148,150,175,194,200,219,217,243,13,14,28,22,52,67},{126,148,150,175,194,200,219,217,243,13,0,22,25},{124,149,160,162,174,206,230,224,240,245,26,13,43,39,61,80,104,107,113,118,134,150,171,169,195,195,207},{136,180,152,214,210,232,251},{140,150,152,172,185,217,202,213,244,2,26,27,42,37,50,65,92,105},{29,2,243,70,12,13},{34,217,239,69,15,19,112,39,34,147,94,73},{104,185,199,193,223,238,232,8,21,15,30,51,223},{104,169,180,211,225,154,112,39,61,147,93,97,190,117,112,225,172,151,45,95,160,171,202,216,145,100,68,70,139,100,96,214,8,86,88,116,110,142,155,149,164,185,123,195,216,241,252,254,10,42,32},{104,169,180,211,225,154,112,39,61,147,93,97,190,117,112,225,172,151,45,95,160,171,202,216,145,99,18,51,142,85,77,177,95,152,216,135,200,36,86,164,166,194,188,220,233,227,242,7,201,17,38,63,74,76,88,120,110},{104,185,199,193,223,238,232,8,21,15,30,51},{166,167,182,210,220},{104,185,199,193,223,238,232,8,21,15,30,51,223,17,82,93,124,138,67,22,246,248,61,22,18,136,186,8,10,38,32,64,77,71,86,107,45,117,138,163,174,176,188,220,210},{31,255,1,70,31,27},{104,185,199,193,223,238,232,8,21,15,30,51,223,17,82,93,124,138,67,21,195,250,64,0,13,100,20,43,138,57,122,214,8,86,88,116,110,142,155,149,164,185,123,195,216,241,252,254,10,42,32},{104,185,199,193,223,238,232,8,21,15,30,51,223,17,82,93,124,138,67,25,239,230,63,5,241,100,20,43,138,57,122,214,8,86,88,116,110,142,155,149,164,185,123,195,216,241,252,254,10,42,32},{34,248,239,72,14,250,109,29,52,147,66,131},{104,185,199,193,223,238,232,8,21,15,30,51,223,17,82,93,124,138,67,20,249,234,61,3,4},{104,185,199,193,223,238,232,8,21,15,30,51,223,17,82,93,124,138,67,21,196,229,64,7,255,99,17,74,138,57,122},{30,205,238,73,16,8,108,26,83,147,66,131},{104,185,199,193,223,238,232,8,21,15,30,51,223,17,82,93,124,138,67,21,195,250,60,234,40,102,50,62,139,67,119,214,8,86,88,116,110,142,155,149,164,185,123,195,216,241,252,254,10,42,32},{30,204,3,69,243,49,111,59,71,148,76,128},{104,185,199,193,223,238,232,8,21,15,30,51,223,17,82,93,124,138,67,22,215,225,60,33,34,100,20,43,138,57,122,214,8,86,88,116,110,142,155,149,164,185,123,195,216,241,252,254,10,42,32},{31,224,234,69,42,43,109,29,52,147,66,131},{104,185,199,193,223,238,232,8,21,15,30,51,223,17,82,93,124,138,67,22,234,5,59,31,255,99,47,65,142,75,76},{104,169,180,211,225,154,112,39,61,147,93,97,190,117,112,225,172,151,45,95,160,171,202,216,145,100,68,70,139,100,96},{104,169,180,211,225,154,112,39,61,147,93,97,190,117,112,225,172,151,45,95,160,171,202,216,145,99,18,51,142,85,77,177,95,152,216,135,200},{104,169,180,211,225,154,112,39,61,147,93,97,190,117,112,225,172,151,45,95,160,171,202,216,145,100,68,70,139,100,96,214,8,89,103,97,127,142,136,168,181,175,190,211},{104,185,199,193,223,238,232,8,21,15,30,51,223,17,82,93,124,138,67,23,233,240,61,250,248,100,56,62,138,75,103,177,123,132,217,149,149,36,86,151,162,193,207,136,91,59,61,130,91,87},{32,242,249,70,3,1,109,65,71,147,84,112,186,132,141,226,158,158},{172,182,184,204,217},{31,250,14,69,247,21,108,28,39,148,112,73},{104,169,180,206,208,223,243,245,22,32,28,232,187,150,170,225,147,177,8,184,195,48,12,229},{29,0,244,72,237,255,108,56,46,149,79,103},{34,1,228,73,1,5,108,26,81,147,106,90},{30,245,229,69,243,38,108,35,88,150,98,90},{104,169,180,211,225,154,226,212,17,26,28,65,58,84,76,28,239,180,210,24,205,216,60,235,252,103,38,78},{31,228,2,72,253,8,108,27,44,151,86,126},{30,5,214,71,238,47,108,26,81,147,65,131},{34,248,239,72,14,250,110,21,86,148,107,92},{104,171,196,213,214,234,167,124,78,84,163,111,94,203,156,144,238,163,211},{104,185,199,193,223,238,232,8,21,15,30,51,223,17,95,97,125,119,151,164,158,173,194,132,204,225,250,5,7,19,51,41},{174,180,181,210,210,219,242,213,19,27,42,58},{159,184,194,211,225,209,0,6,14},{157,171,180,212,213,221,239,253,13,26},{158,179,195,207,228,223,249,230,22,28,32},{171,167,188,211,210,190,236,245,5},{125,139,148,180,181,197,213,221,232,246,15,39,27,52,62,79,93},{30,204,3,73,9,22,109,65,92,146,117,105,190,140,128,225,172,193},{32,207,238,69,17,33},{31,249,3,69,10,32,112,27,46,151,78,128,187,121,165,225,142,159,9,204,202,47,221,20,181,201,122,84,63,154,96,76,190,108,163,47,246,156,209,25,199,254,63,32,3,180,227,213,145,61,109,185,93,108,220,190,165,1,171,185,46,229,251,81,27,31,190,134,102,104,173,134,130,29,224,170,179,8,196,196,116,60,28,30,99,60,56,141,76,116,176,147,155,218,190,171,254,182,191,41,225,8,76,34,16,113,27,41,156,74,85,193,120,135,235,196,197,19,190,211,57,13,239,93,13,24,132,54,97,172,83,97,211,142,197,250,206,233,31,3,227,71,19,37,114,47,48,147,61,75,188,136,170,227,202,155,11,207,191,50,225,20,88,6,61,128,48,71,165,134,105,209,141,180,245,214,203,27,202,10,70,12,251,107,38,55,142,56,70,182,151,127,222,183,177,97,124,127,48,232,15,81,251,10},{171,171,198,208,210,221,251,235,26,32,40,10,65,67,82,103,117,127,150,164},{30,225,245,70,9,38,110,29,90,147,105,98,245,36,94,111,124,54,7,239,218,49,236,253,84,254,27,126,82,109,163,135,103,203,151,169,246,179,180,23,193,223,74,36,253,103,63,43,142,114,125,255,194,116,151,232,203,184,19,198,246,129,70,21,255,111,69,33,220,159,102,142,198,158,143,237,159,194,19,244,2,69,31,249},{154,187,199,207,177,232,203},{122,149,152,128,82,54,7,120,89,66,219,170,94,135,36,28,240,177,209,22,221,209,61,251,39,102,18,66,138,60,103,178,109,164,214,128,157,0,197,227,41,222,233,77,252,13,120,55,95,153,67,97},{172,175,186,201,217,206,254,253,20,34,36,54,60},{123,181,198,211,141,96,15,44,134,61,71,177,130,118,212,137,185,254,171,206,44,6,223,76,24,36,112,39,54,152,64,130,191,106,130,229,157,168,15,187,235,51,229,16,90,10,22,132,86,92,171,119,102,211,164,152,246,171,219,39,1,219},{154,187,199,207,186,227,245,248,231,32,32,45,79,71},{33,205,253,69,247,34,106,20,49,147,122,75,188,99,164,225,143,198,8,182,248,45,215,245,87,7,30,126,59,95,164,137,108,203,124,141,244,181,213,26,225,213,67,23,48,104,44,61},{30,204,3,164,184,98,54,30,135,68,104,183,145,124,214,168,175,254,166,237,122,111,187,132,237,158,114,68,75,152,85,83,249,206,148,128,50,126,86,25,199,254,128,204,164,107,17,70,206,26,242,182,138,165,28,104,49,154,75,29,203,2,70,3,254,195,184,206,222,32,58,244,199,136,146,239,172,167,108,97,119,135,201,227,157,6,183,141,68,90,176,122,126,47,36,58,74,140,166,96,201,122,76,250,49,119,89,65,248,6,12,1,23,39,105,131,61,166,87,118,165,151,168,157,248,178,134,66,119,173,106,101,214,149,156,250,183,181,120,109,200,130,84,2,57,124,44,67,166,101,108,202,135,133,72,61,152}},44)
local AN=ns.AN
if select(2,UnitClass(_AN_S[1]))~=_AN_S[2] then return end
local S={Obliterate=51425,FrostStrike=55268,BloodStrike=49930,Pestilence=50842,HowlingBlast=51411,IcyTouch=49909,PlagueStrike=49921,UnbreakArmor=51271,FrostWyrm=1314847,BloodTap=45529,CancelBloodTap=-45529,EmpowerRune=47568,RaiseDead=46584,Deathchill=49796,WinterHorn=57623,BloodPres=48266,MindFreeze=47528,DeathDecay=49938,EquipVigilance=-40207,AutoAttack=6603,UnbreakOblit=9999601,UnbreakHB=9999602,CommonBurst=9999603,}
local BUFF={UnholyStrength=53365,KillingMachine=51124,FreezingFog=59052,WinterHorn=57623,UnbreakArmor=51271,BloodTap=45529,UnholyForce=67383,UnholyMight=67117,CombatInsight=45041,DeathChoiceN=67703,DeathChoiceH=67708,GreatnessStr=60229,CoasterBuff=1259910,BloodPres=48266,}
local DEBUFF={FrostFever=55095,BloodPlague=55078,}
local NO_FROST_WYRM_ENCOUNTERS={[645]=true,[1192]=true,[1191]=true,[728]=true,[729]=true,}
local MUST_BURST_NPCS={[33329]=true,[33136]=true,}
local DK_T9_IDS={[48481]=true,[48482]=true,[48483]=true,[48484]=true,[48485]=true,[48496]=true,[48497]=true,[48498]=true,[48499]=true,[48500]=true,}
local hasDiseaseGlyph=false
local hasFSGlyph=false
local hasFrostWyrm=false
local hasDeathchill=false
local equipped2T9=false
local diseaseDurMax=15
local currentEncounterID=0
local lastUnbreakArmorTime=0
local lastPestilenceTime=0
local
function Scan2T9()
local cnt=0
local slots={1,3,5,7,10}
for _,slot in ipairs(slots)do local itemID=GetInventoryItemID(_AN_S[1],slot)
if itemID and DK_T9_IDS[itemID]then cnt=cnt+1 end end equipped2T9=(cnt>=2)end
local
function RefreshFrostDKSnapshot(D)
if not D then return end
if D:IsPlayerSpell(49562)then diseaseDurMax=21 elseif D:IsPlayerSpell(49036)then diseaseDurMax=18 else diseaseDurMax=15 end hasDiseaseGlyph=D:IsUsingGlyph(63334)or D:IsUsingGlyph(_AN_S[3])hasFSGlyph=D:IsUsingGlyph(58647)or D:IsUsingGlyph(58715)or D:IsUsingGlyph(_AN_S[4])hasFrostWyrm=D:IsPlayerSpell(S.FrostWyrm)or D:IsPlayerSpell(_AN_S[5])hasDeathchill=D:IsPlayerSpell(S.Deathchill)Scan2T9()end
local
function GetRuneCD(index)
if not GetRuneCooldown then return 1 end
local start,dur,isReady=GetRuneCooldown(index)
if isReady then return 0 elseif start and start>0 and dur and dur>0 then return math.max(0,(start+dur)-GetTime())end
return 1 end
local
function GetTargetNPCID()
local guid=UnitGUID(_AN_S[6])
if not guid then return nil end
local _,_,_,_,_,npcID=strsplit("-",guid)
return tonumber(npcID)end
local stateTracker=CreateFrame(_AN_S[7])stateTracker:RegisterEvent(_AN_S[8])stateTracker:RegisterEvent(_AN_S[9])stateTracker:RegisterEvent(_AN_S[10])stateTracker:RegisterEvent(_AN_S[11])stateTracker:RegisterEvent(_AN_S[12])stateTracker:RegisterEvent(_AN_S[13])stateTracker:RegisterEvent(_AN_S[14])stateTracker:RegisterEvent(_AN_S[15])stateTracker:RegisterEvent(_AN_S[16])stateTracker:RegisterEvent(_AN_S[17])stateTracker:SetScript(_AN_S[18],function(_,event,...)
if event==_AN_S[17] then local _,subEvent,_,srcGUID,_,_,_,_,_,_,_,spellID,spellName=CombatLogGetCurrentEventInfo()
if srcGUID==UnitGUID(_AN_S[1])and subEvent==_AN_S[19] then if spellID==S.Pestilence or spellName==_AN_S[20] then lastPestilenceTime=GetTime()elseif spellID==S.UnbreakArmor or spellName==_AN_S[21] then lastUnbreakArmorTime=GetTime()end end
return elseif event==_AN_S[15] then local encID=...
if encID and encID>0 then currentEncounterID=encID end
return elseif event==_AN_S[16] then currentEncounterID=0
return elseif event==_AN_S[11] then lastPestilenceTime=0
return elseif event==_AN_S[9] then Scan2T9()
return end
if AN.Driver then RefreshFrostDKSnapshot(AN.Driver)end end)
local
function BuildUnbreakOblitMacro(D)
local prefix=D:BuildBurstPrefix()
return _AN_S[22]..prefix.._AN_S[23] end
local
function BuildUnbreakHBMacro(D)
local prefix=D:BuildBurstPrefix()
return _AN_S[22]..prefix.._AN_S[24] end
local
function BuildCommonBurstMacro(D)
local prefix=D:BuildBurstPrefix()
if prefix==""then return _AN_S[25] end
return prefix.._AN_S[25] end
local FrostDKActions={{id=S.Obliterate,type=_AN_S[26],value=_AN_S[27],icon=_AN_S[28],displaySpell=S.Obliterate},{id=S.FrostStrike,type=_AN_S[26],value=_AN_S[29],icon=_AN_S[4],displaySpell=S.FrostStrike},{id=S.BloodStrike,type=_AN_S[26],value=_AN_S[30],icon=_AN_S[31],displaySpell=S.BloodStrike},{id=S.Pestilence,type=_AN_S[26],value=_AN_S[32],icon=_AN_S[20],displaySpell=S.Pestilence},{id=S.HowlingBlast,type=_AN_S[26],value=_AN_S[33],icon=_AN_S[34],displaySpell=S.HowlingBlast},{id=S.IcyTouch,type=_AN_S[26],value=_AN_S[35],icon=_AN_S[36],displaySpell=S.IcyTouch},{id=S.PlagueStrike,type=_AN_S[26],value=_AN_S[37],icon=_AN_S[38],displaySpell=S.PlagueStrike},{id=S.FrostWyrm,type=_AN_S[26],value=_AN_S[39],icon=S.FrostWyrm,displaySpell=S.FrostWyrm},{id=S.UnbreakOblit,type=_AN_S[26],value=_AN_S[40],macroBuilder=BuildUnbreakOblitMacro,icon=_AN_S[21],displaySpell=S.UnbreakArmor},{id=S.UnbreakHB,type=_AN_S[26],value=_AN_S[41],macroBuilder=BuildUnbreakHBMacro,icon=_AN_S[21],displaySpell=S.UnbreakArmor},{id=S.UnbreakArmor,type=_AN_S[26],value=_AN_S[42],icon=_AN_S[21],displaySpell=S.UnbreakArmor},{id=S.EmpowerRune,type=_AN_S[26],value=_AN_S[43],icon=_AN_S[44],displaySpell=S.EmpowerRune},{id=S.BloodTap,type=_AN_S[45],value=_AN_S[46],icon=_AN_S[46],displaySpell=S.BloodTap},{id=S.CancelBloodTap,type=_AN_S[26],value=_AN_S[47],icon=S.BloodTap,displaySpell=S.BloodTap},{id=S.RaiseDead,type=_AN_S[45],value=_AN_S[48],icon=_AN_S[48],displaySpell=S.RaiseDead},{id=S.Deathchill,type=_AN_S[45],value=_AN_S[49],icon=_AN_S[49],displaySpell=S.Deathchill},{id=S.WinterHorn,type=_AN_S[45],value=_AN_S[50],icon=_AN_S[50],displaySpell=S.WinterHorn},{id=S.DeathDecay,type=_AN_S[26],value=_AN_S[51],icon=_AN_S[52],displaySpell=S.DeathDecay},{id=S.MindFreeze,type=_AN_S[45],value=_AN_S[53],icon=_AN_S[53],displaySpell=S.MindFreeze},{id=S.BloodPres,type=_AN_S[45],value=_AN_S[54],icon=_AN_S[54],displaySpell=S.BloodPres},{id=S.EquipVigilance,type=_AN_S[26],value=_AN_S[55],icon=S.Obliterate,displaySpell=S.Obliterate},{id=S.CommonBurst,type=_AN_S[26],value=_AN_S[25],macroBuilder=BuildCommonBurstMacro,icon=S.UnbreakArmor,displaySpell=S.UnbreakArmor},{id=S.AutoAttack,type=_AN_S[26],value=_AN_S[56],icon=S.AutoAttack,displaySpell=S.AutoAttack},}
local
function EvaluateFrostDK(cfg,D)
local now=GetTime()
local castWindow=math.max(0.18,D:GetSpellQueueWindow())
local gcd=D:GetGCD()
local inCombat=UnitAffectingCombat(_AN_S[1])
local npcID=GetTargetNPCID()
local isMustBurst=(npcID~=nil and MUST_BURST_NPCS[npcID]==true)
local isBossFight=D:IsBossFight()
local allowBurst=isBossFight or isMustBurst
local targetTTD=D:GetTTD()
local aoeAllowed=D:IsAOEEnabled()
local aoeCount10=D:GetAOECount(10,false)
local autoDnD=(cfg.autoDnD==true)
local wyrmBlocked=(cfg.respectWyrmBlacklist~=false)and(NO_FROST_WYRM_ENCOUNTERS[currentEncounterID]==true)
local rpMax=UnitPowerMax(_AN_S[1],6)or 130
local rp=UnitPower(_AN_S[1],6)or 0
local fsCost=hasFSGlyph and 32 or 40
local _,maxRange=D:GetRange(_AN_S[6])
local inMelee=D:IsSpellInRange(S.FrostStrike,_AN_S[6])or D:IsSpellInRange(S.Obliterate,_AN_S[6])or(maxRange~=nil and maxRange<=8)
if not UnitExists(_AN_S[6])or UnitIsDead(_AN_S[6])or not UnitCanAttack(_AN_S[1],_AN_S[6])then return S.AutoAttack end
if not inCombat then if D:GetSpellCD(S.IcyTouch)<=castWindow then return S.IcyTouch end
return S.AutoAttack end
local inBloodPres=(GetShapeshiftForm and GetShapeshiftForm()==1)or(D:GetPlayerBuff(BUFF.BloodPres,false)>0)or(D:GetPlayerBuff(_AN_S[54],false)>0)
if not inBloodPres and D:IsPlayerSpell(S.BloodPres)then return S.BloodPres end
local itCD=D:GetSpellCD(S.IcyTouch)
local psCD=D:GetSpellCD(S.PlagueStrike)
local obCD=D:GetSpellCD(S.Obliterate)
local hbCD=D:GetSpellCD(S.HowlingBlast)
local pestCD=D:GetSpellCD(S.Pestilence)
local rdCD=D:GetSpellCD(S.RaiseDead)
local hornCD=D:GetSpellCD(S.WinterHorn)
local dndCD=D:GetSpellCD(S.DeathDecay)
local wyrmCD=hasFrostWyrm and D:GetSpellCD(S.FrostWyrm)or 999
local uaCD=D:GetRawSpellCD(S.UnbreakArmor)
local dcCD=hasDeathchill and D:GetRawSpellCD(S.Deathchill)or 999
local btCD=D:GetRawSpellCD(S.BloodTap)
local erwCD=D:GetRawSpellCD(S.EmpowerRune)
local mfCD=D:GetRawSpellCD(S.MindFreeze)
local crusaderDur=math.max(0,D:GetPlayerBuff(BUFF.UnholyStrength,false)-gcd)
local kmDur=math.max(0,D:GetPlayerBuff(BUFF.KillingMachine,true)-gcd)
local rimeDur=math.max(0,D:GetPlayerBuff(BUFF.FreezingFog,true)-gcd)
local hornDur=math.max(0,D:GetPlayerBuff(BUFF.WinterHorn,false)-gcd)
local uaDur=math.max(0,D:GetPlayerBuff(BUFF.UnbreakArmor,true)-gcd)
local btDur=D:GetPlayerBuff(BUFF.BloodTap,true)
local sigilDur=math.max(0,D:GetPlayerBuff(BUFF.UnholyForce,false)-gcd)
local t9Dur=math.max(0,D:GetPlayerBuff(BUFF.UnholyMight,false)-gcd)
local _,insightSt=D:GetPlayerBuff(BUFF.CombatInsight,false)
local ffDur=math.max(0,D:GetDebuff(_AN_S[6],DEBUFF.FrostFever,true)-gcd)
local bpDur=math.max(0,D:GetDebuff(_AN_S[6],DEBUFF.BloodPlague,true)-gcd)
local diseaseDur=math.min(ffDur,bpDur)
local bRune,fRune,uRune,dRune=0,0,0,0
for i=1,6 do if math.max(0,GetRuneCD(i)-gcd)<=0 then local rType=(GetRuneType and GetRuneType(i))or math.ceil(i/2)
if rType==1 then bRune=bRune+1 elseif rType==2 then fRune=fRune+1 elseif rType==3 then uRune=uRune+1 elseif rType==4 then dRune=dRune+1 end end end
local rune1CD=math.max(0,GetRuneCD(1)-gcd)
local rune2CD=math.max(0,GetRuneCD(2)-gcd)
local rune3CD=math.max(0,GetRuneCD(3)-gcd)
local rune4CD=math.max(0,GetRuneCD(4)-gcd)
local isUASoon=allowBurst and D:IsBurstItemEnabled(_AN_S[57])and(obCD>(uaCD-3))and(uaCD<=6)
local isWyrmSoon=allowBurst and hasFrostWyrm and D:IsBurstItemEnabled(_AN_S[58])and(not wyrmBlocked)and(wyrmCD<=3)
local burstQuality=0
if hasFrostWyrm and wyrmCD<=0 then if D:GetPlayerBuff(BUFF.DeathChoiceN,false)>0 then burstQuality=burstQuality+5 end
if D:GetPlayerBuff(BUFF.DeathChoiceH,false)>0 then burstQuality=burstQuality+5 end
if D:GetPlayerBuff(BUFF.CoasterBuff,false)>0 then burstQuality=burstQuality+5 end
if uaDur>0 then burstQuality=burstQuality+4 end
if(insightSt or 0)>0 then burstQuality=burstQuality+(insightSt*0.4)end
if crusaderDur>0 then burstQuality=burstQuality+3 end
if D:GetPlayerBuff(BUFF.GreatnessStr,false)>0 then burstQuality=burstQuality+3 end
if t9Dur>0 then burstQuality=burstQuality+2 end
if sigilDur>0 then burstQuality=burstQuality+2 end end
if cfg.autoMindFreeze==true and inMelee and mfCD<=0 and rp>=20 then if D:GetInterruptible(_AN_S[6],0.25)then return S.MindFreeze end end
if cfg.sigilTwisting==true and allowBurst and sigilDur>0 and D:GetEquippedItemID(18)~=40207 and GetItemCount and(GetItemCount(40207)or 0)>0 then return S.EquipVigilance end
if hasDiseaseGlyph and inMelee and diseaseDur>0 then if diseaseDur<=3.0 and pestCD<=castWindow then return S.Pestilence end
if allowBurst and D:IsBurstItemEnabled(_AN_S[57])and uaCD<=1.5 and diseaseDur<=5.5 and pestCD<=castWindow then return S.Pestilence end
if diseaseDur<=1.8 and math.min(rune1CD,rune2CD)<diseaseDur then return S.Pestilence end
if diseaseDur<=(0.3+math.min(rune1CD,rune2CD))and(bRune+dRune)==0 and btCD<=castWindow then return S.BloodTap end end
local diseaseCut=hasDiseaseGlyph and 0 or 3
if ffDur<=diseaseCut and(fRune>=1 or(not hasDiseaseGlyph and itCD<=castWindow))and itCD<=castWindow then return S.IcyTouch end
if inMelee and bpDur<=diseaseCut and(uRune>=1 or(not hasDiseaseGlyph and psCD<=castWindow))and psCD<=castWindow then return S.PlagueStrike end
if allowBurst and inMelee and D:IsBurstItemEnabled(_AN_S[57])and uaCD<=castWindow and diseaseDur>3.0 then if(fRune+dRune)>=2 and uRune>=1 then if gcd>0.05 then return S.AutoAttack end
local useBurstMacro=D:IsBurstEnabled()or(D:GetSelectedPotion()~=nil)
if aoeAllowed and aoeCount10>=3 and hbCD<=castWindow then return useBurstMacro and S.UnbreakHB or S.HowlingBlast end
return useBurstMacro and S.UnbreakOblit or S.UnbreakArmor end
if(fRune+dRune)==1 and uRune>=1 and btCD<=castWindow then return S.BloodTap end
if fRune>=1 or dRune>=1 then local useBurstMacro=D:IsBurstEnabled()or(D:GetSelectedPotion()~=nil)
return useBurstMacro and S.UnbreakOblit or S.UnbreakArmor end end
if allowBurst and inMelee and D:HasAnyCommonBurstReady()and(uaDur>0 or uaCD>15 or targetTTD<25)then return S.CommonBurst end
if aoeAllowed then if aoeCount10>=3 and diseaseDur>3.0 and(now-lastPestilenceTime)>8.0 and pestCD<=castWindow and inMelee then return S.Pestilence end
if aoeCount10>=3 and rimeDur>0 and hbCD<=castWindow then return S.HowlingBlast end
if autoDnD and inMelee and aoeCount10>=5 and dndCD<=castWindow and(not allowBurst or uaCD>=3)then return S.DeathDecay end end
if inMelee and uaDur>0 and obCD<=0.7 then if allowBurst and hasDeathchill and D:IsBurstItemEnabled(_AN_S[59])and dcCD<=0 and crusaderDur>0 then return S.Deathchill end
if aoeAllowed and aoeCount10>=3 and hbCD<=castWindow then return S.HowlingBlast end
if(not aoeAllowed)or aoeCount10<5 or(not(autoDnD and dndCD==pestCD))then return S.Obliterate end end
if uaDur<=0 and obCD<castWindow and math.max(rune3CD,rune4CD)>7.5 then if inMelee and kmDur>0 and rp>=fsCost then return S.FrostStrike end
if rimeDur>0 and hbCD<=castWindow and rp<(rpMax-45)then return S.HowlingBlast end end
if inMelee and fRune>=1 and uRune>=1 then if aoeAllowed and aoeCount10>=3 and hbCD<=castWindow then return S.HowlingBlast end
if(not aoeAllowed)or aoeCount10<5 or(not(autoDnD and dndCD==pestCD))then return S.Obliterate end end
if inMelee and(dRune>=2 or(dRune>=1 and(fRune>=1 or uRune>=1)))and(diseaseDur>5.0 or diseaseDur<=0)then if aoeAllowed and aoeCount10>=3 and hbCD<=castWindow then return S.HowlingBlast end
return S.Obliterate end
if allowBurst and hasFrostWyrm and(not wyrmBlocked)and D:IsBurstItemEnabled(_AN_S[58])and wyrmCD<=0 and uaDur>0 and rp>=40 and erwCD<=0 then return S.FrostWyrm end
if inMelee and uaDur>0 then if bRune>=1 and diseaseDur>4.0 then return S.BloodStrike end
if dRune==1 and btCD>0 and diseaseDur>5.0 then return S.BloodStrike end
if btCD<=castWindow and dRune==1 and(bRune+fRune+uRune==0)then return S.BloodTap end end
if allowBurst and inMelee then if hasFrostWyrm and(not wyrmBlocked)and D:IsBurstItemEnabled(_AN_S[58])and wyrmCD<=0 and uaDur>0 and rp>=40 then if burstQuality>(uaDur-8)or uaDur<12 then return S.FrostWyrm end end
if D:IsBurstItemEnabled(_AN_S[60])and erwCD<=castWindow and bRune==0 and dRune==0 and(fRune+uRune<=1)and(uaDur>0 or uaCD>30)then return S.EmpowerRune end
if D:IsBurstItemEnabled(_AN_S[61])and targetTTD>12 and rdCD<=castWindow then if(uaDur>0 and(crusaderDur>0 or uaDur<16))or(uaDur<=0 and uaCD>15)then return S.RaiseDead end end end
if btDur>0 and dRune<=0 and erwCD>10 then return S.CancelBloodTap end
if uaDur<=0 and inMelee and rp>=(rpMax-62)then return S.FrostStrike end
if inMelee and bRune>=2 and diseaseDur>4.0 then return S.BloodStrike end
local rpReserve=0
if allowBurst then if isUASoon then rpReserve=55 elseif isWyrmSoon then rpReserve=40 end end
if inMelee and(kmDur>0 or uaDur>0)and rp>=(fsCost+rpReserve)then return S.FrostStrike end
if rimeDur>0 and hbCD<=castWindow and rp<(rpMax-25)then return S.HowlingBlast end
if hornDur<=20 and hornCD<=castWindow and rp<(rpMax-10)then return S.WinterHorn end
if inMelee and rp>=(fsCost+rpReserve)then return S.FrostStrike end
if inMelee and(bRune>=1 or dRune>=1)and(fRune+uRune<4)and diseaseDur>(math.max(rune1CD,rune2CD)+3.2)then if(not aoeAllowed)or aoeCount10<5 or(not(autoDnD and dndCD==pestCD))then return S.BloodStrike end end
if hornCD<=castWindow and rp<(rpMax-10)then return S.WinterHorn end
if(not inMelee)and rimeDur>0 and hbCD<=castWindow then return S.HowlingBlast end
return S.AutoAttack end
local
function EvaluateFrostDKAOE(cfg,D)
local castWindow=math.max(0.18,D:GetSpellQueueWindow())
local gcd=D:GetGCD()
local rp=UnitPower(_AN_S[1],6)or 0
local fsCost=hasFSGlyph and 32 or 40
local inBloodPres=(GetShapeshiftForm and GetShapeshiftForm()==1)or(D:GetPlayerBuff(BUFF.BloodPres,false)>0)or(D:GetPlayerBuff(_AN_S[54],false)>0)
if not inBloodPres and D:IsPlayerSpell(S.BloodPres)then return S.BloodPres end
local ffDur=math.max(0,D:GetDebuff(_AN_S[6],DEBUFF.FrostFever,true)-gcd)
local bpDur=math.max(0,D:GetDebuff(_AN_S[6],DEBUFF.BloodPlague,true)-gcd)
local rimeDur=math.max(0,D:GetPlayerBuff(BUFF.FreezingFog,true)-gcd)
if ffDur<=0 and D:GetSpellCD(S.IcyTouch)<=castWindow then return S.IcyTouch end
if bpDur<=0 and D:GetSpellCD(S.PlagueStrike)<=castWindow then return S.PlagueStrike end
if ffDur>1 and bpDur>1 and D:GetSpellCD(S.Pestilence)<=castWindow and(GetTime()-lastPestilenceTime)>6.0 then return S.Pestilence end
if rimeDur>0 and D:GetSpellCD(S.HowlingBlast)<=castWindow then return S.HowlingBlast end
if D:GetSpellCD(S.DeathDecay)<=castWindow then return S.DeathDecay end
if D:GetSpellCD(S.HowlingBlast)<=castWindow then return S.HowlingBlast end
if rp>=fsCost then return S.FrostStrike end
if D:GetSpellCD(S.BloodStrike)<=castWindow then return S.BloodStrike end
return S.AutoAttack end AN:RegisterAPL({id=_AN_S[62],name=_AN_S[63],class=_AN_S[2],specTab=2,defaultAOE=true,author=_AN_S[64],desc=_AN_S[65],burstSkills={{key=_AN_S[57],label=_AN_S[21],spellID=S.UnbreakArmor},{key=_AN_S[58],label=_AN_S[5],spellID=S.FrostWyrm},{key=_AN_S[60],label=_AN_S[44],spellID=S.EmpowerRune},{key=_AN_S[61],label=_AN_S[48],spellID=S.RaiseDead},{key=_AN_S[59],label=_AN_S[49],spellID=S.Deathchill},},options={{key=_AN_S[66],label=_AN_S[67],default=true},{key=_AN_S[68],label=_AN_S[69],default=false},{key=_AN_S[70],label=_AN_S[71],default=false},{key=_AN_S[72],label=_AN_S[73],default=false},},actions=FrostDKActions,aoeDefaultID=S.HowlingBlast,OnInit=function(_,driver)RefreshFrostDKSnapshot(driver)end,OnDebug=function(D)
local gcd=D:GetGCD()
local bR,fR,uR,dR=0,0,0,0
for i=1,6 do if math.max(0,GetRuneCD(i)-gcd)<=0 then local rt=(GetRuneType and GetRuneType(i))or math.ceil(i/2)
if rt==1 then bR=bR+1 elseif rt==2 then fR=fR+1 elseif rt==3 then uR=uR+1 elseif rt==4 then dR=dR+1 end end end AN:Print(string.format(_AN_S[74],UnitPower(_AN_S[1],6)or 0,bR,fR,uR,dR,D:GetDebuff(_AN_S[6],DEBUFF.FrostFever,true),D:GetDebuff(_AN_S[6],DEBUFF.BloodPlague,true),D:GetPlayerBuff(BUFF.UnbreakArmor,true),hasFrostWyrm and D:GetSpellCD(S.FrostWyrm)or-1,equipped2T9 and"有"or"无",hasDiseaseGlyph and"有"or"无",hasFSGlyph and"有"or"无"))end,Evaluate=EvaluateFrostDK,EvaluateAOE=EvaluateFrostDKAOE,})
