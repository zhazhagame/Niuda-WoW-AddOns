local _,ns=...
local _AN_S=(function(t,k)local r,c,g={},string.char,table.concat for i=1,#t do local a,o=t[i],{} for j=1,#a do o[j]=c((a[j]-k-j*13)%256) end r[i]=g(o) end return r end)({{178,187,189,226,219,245},{149,151,157,182,183,209},{41,208,7,78,39,52},{41,208,7,78,251,6,119,81,74,156,95,143,198,112,182},{39,212,223,80,42,35,118,43,54,157,83,114},{39,212,223,80,42,35,119,55,46,156,83,125,195,127,156},{39,243,5,79,246,21,117,56,104,159,73,143},{41,208,7,78,251,6,119,81,74},{136,184,206,206,150,200,252,2,23,28,50,69,63,87},{136,193,189,214,219},{146,155,157,194,187,213,239,226,248,11,9,35,39,57,63,100,105,110,126,133,138},{146,155,157,194,187,213,239,239,239,254,9,31,61,47,65,88,83,97,120,126,138},{146,155,157,194,187,213,239,241,235,3,9,31,50,74,77,85,86,96,128,126},{131,146,176,178,204,200,239,241,235,3,9,31,50,74,63,87,97,116,124,152,137,155,161,187,193,204,216},{145,189,161,223,219,241,4},{113,178,189,220,234,163,117,34,45,158,120,113,196,121,132,235,161,192,54,104,169,180,211,225,154,110,26,53,147,109,113,188,106,117,228,172,152},{113,178,189,220,234,163,121,52,84,158,88,134,197,153,165},{181,191,193,213,226},{43,230,6,80,10,56,119,75,87},{41,213,240,78,40,44,119,37,48,159,103,83},{41,210,228,80,250,51,121,57,49,156,75,140},{43,230,6,80,10,56,121,48,104},{175,176,191,219,229},{113,178,189,220,234,163,235,221,13,44,54,68,77,93,85,37,249,160,215,30,247,4},{43,234,19,82,18,9,121,64,56,157,94,133},{41,208,7,80,250,51,118,51,90,157,92,112},{41,213,240,78,40,44,117,56,104,159,73,143},{39,213,12,82,18,31,121,57,49,156,75,140},{40,255,16,77,47,14,118,39,78,158,95,143},{43,242,234,78,255,45},{113,194,208,202,232,247,241,17,30,24,39,60},{182,176,206,208,219,247},{167,187,193,214,219,241,4,254,22,4,37,68,82,80,106,126},{168,184,206,206,187,239,245,10,15,37,56,50,74},{184,190,200,204,215,241,255},{149,151,157,182,183,209,239,226,246,252,17,22,44,63,57,81},{39,212,223,80,42,35,120,45,82,157,127,114},{41,216,247,78,26,42},{40,2,12,78,19,41,121,36,55,160,87,137,196,130,174,234,151,168,18,213,211,56,229,240,97,59,52,137,62,99,183,145,124,214,184,195,251,199,217,35,202,233,72,45,22,112,29,45,150,119,76,194,122,161,230,156,172,12,207,220,51,246,38,93,7,77,127,41,55,170,83,101,209,123,180,250,186,178,29,204,13,70,30,55,107,26,38,148,117,116,186,130,145,223,199,178,11,201,216,48,220,247,85,47,51,126,44,55,166,110,90,202,177,132,243,161,172,22,192,206,63,236,247,104,66,59,142,67,78,181,107,138,33,236,144,183,17,203,236,56,230,241,93,20,35,202,147,63,90,184,146,150,225,143,154,9,209,189,45,229,238,88,16,55,125,65,92,162,89,104,199,113,127,242,153,208,23,240,253,61,30,1,103,14,69,140,57,68,181,143,136,220,138,149,1,184,199,43,209,241,79,1,44,116,30,44,156,125,101,196,157,151,38,84,111,114,90,48,232,15,81,251,10},{184,190,200,204,215,241,255,224,31,41,55,64,80},{37,207,236,80,247,46,117,78,91,154,68,98,194,168,183,236,166,199,21,245,230,57,0,244,96,19,27,134,62,76,174,107,159,213,144,199,5,223,184,152,138,186,217,227,241,250,10,2,161,123,85},{163,196,208,216,202,235,5,11,14,28,54,68,82,90,106,114},{42,226,249,82,253,18,116,90,56,155,126,95,254,33,40,42,50,7,179,227,43,221,8,80,250,23,125,60,101,164,100,91,203,146,138,239,176,215,19,189,219,60,255,15,102,30,53},{163,196,208,216,205,228,4,2,28,10,44,58,67,87,92},{40,215,244,79,12,26,116,85,87,160,97,111,197,115,126,234,161,176,18,213,229,58,28,39,97,34,82,137,53,101,173,95,138,215,157,174,249,163,192,35,250,11,72,42,9,113,34,73,153,90,138,188,102,132},{163,196,208,216,205,236,254,1,253,31,41,50,80},{42,214,6,78,0,43,115,29,58,160,103,95,195,116,162,232,146,176,18,194,217,57,246,26,95,68,39,134,55,72,175,112,144,213,156,144,254,210,235,35,231,248},{39,212,223,80,42,35,120,45,82,159,115,91,196,129,165,244,206,185,18,193,222,57,246,4,183,172,7,193,42,219,176,104,127,216,131,152,83,72,94,109,176,124,137,145,250,171,125,73,91,165,76,107,35,24,115,45,1,168,223,38,233,25,80,250,64,204,193,28,222,170,81,136,207,124,135,248,210,203,117,106,197,136,140,245,166,122,35,53,161,75,132,30,19,41,57,123,149,87,127,141,147,136,158,174,240,192,196,45,222,178,94,121,215,177,181,92,106,112,101,123,139,205,148,253,174,130,41,96,167,128,141,44,58,64,53,75,91,157,100,205,126,80,253,8,121,83,76,159,84,95,198,124,155,74,88,94,83,105,121,187}},53)
local AN=ns.AN
if select(2,UnitClass(_AN_S[1]))~=_AN_S[2] then return end
local S={LightningBolt=49238,LavaBurst=60043,FlameShock=49233,ChainLightning=49271,CallOfElements=66842,WrathTotem=57722,Volcano=1320276,VolcanoCursor=9999703,ElementalMastery=16166,FireElemental=2894,Thunderstorm=59159,FireNova=61657,MagmaTotem=58734,FrostShock=49236,WaterShield=57960,WindShear=57994,AutoAttack=6603,EMBurst=9999701,CommonBurst=9999702,}
local BUFF={ElementalMasteryInstant=16166,ElementalMasteryHaste=64701,Bloodlust=2825,Heroism=32182,Berserking=26297,BloodFury=33697,Hyperspeed=54758,}
local hasVolcano=false
local hasFireElemental=false
local hasElemMastery=false
local hasCallOfElements=false
local hasWrathTotem=false
local
function RefreshEleSnapshot(D)
if not D then return end hasVolcano=D:IsPlayerSpell(_AN_S[3])or D:IsPlayerSpell(S.Volcano)hasFireElemental=D:IsPlayerSpell(_AN_S[4])or D:IsPlayerSpell(S.FireElemental)hasElemMastery=D:IsPlayerSpell(_AN_S[5])or D:IsPlayerSpell(S.ElementalMastery)hasCallOfElements=D:IsPlayerSpell(_AN_S[6])or D:IsPlayerSpell(S.CallOfElements)hasWrathTotem=D:IsPlayerSpell(_AN_S[7])or D:IsPlayerSpell(S.WrathTotem)end
local
function GetFireTotemStatus()
if not GetTotemInfo then return false,false end
local haveTotem,totemName,startTime,duration=GetTotemInfo(1)
if not haveTotem or not totemName or totemName==""then return false,false end
local rem=(startTime and duration and duration>0)and math.max(0,(startTime+duration)-GetTime())or 0
if rem<=1.0 then return false,false end
local isFireElem=(totemName:find(_AN_S[8])~=nil)or(totemName:find(_AN_S[9])~=nil)
return true,isFireElem end
local
function HasWrathOfAirOrTotemOfWrath(D)
if D:GetPlayerBuff(_AN_S[7],false)>0 then return true end
if D:GetPlayerBuff(57663,false)>0 then return true end
if D:GetPlayerBuff(57722,false)>0 then return true end
return false end
local
function InBurstWindow(D)
if D:GetPlayerBuff(BUFF.ElementalMasteryHaste,false)>0 then return true end
if D:GetPlayerBuff(BUFF.Bloodlust,false)>0 then return true end
if D:GetPlayerBuff(BUFF.Heroism,false)>0 then return true end
if D:GetPlayerBuff(BUFF.Berserking,false)>0 then return true end
if D:GetPlayerBuff(BUFF.BloodFury,false)>0 then return true end
if D:GetPlayerBuff(BUFF.Hyperspeed,false)>0 then return true end
return false end
local stateTracker=CreateFrame(_AN_S[10])stateTracker:RegisterEvent(_AN_S[11])stateTracker:RegisterEvent(_AN_S[12])stateTracker:RegisterEvent(_AN_S[13])stateTracker:RegisterEvent(_AN_S[14])stateTracker:SetScript(_AN_S[15],function()
if AN.Driver then RefreshEleSnapshot(AN.Driver)end end)
local
function BuildEMBurstMacro(D)
local prefix=D:BuildBurstPrefix()
return prefix.._AN_S[16] end
local
function BuildCommonBurstMacro(D)
local prefix=D:BuildBurstPrefix()
if prefix==""then return _AN_S[17] end
return prefix.._AN_S[17] end
local EleActions={{id=S.LightningBolt,type=_AN_S[18],value=_AN_S[19],icon=_AN_S[19],displaySpell=S.LightningBolt},{id=S.LavaBurst,type=_AN_S[18],value=_AN_S[20],icon=_AN_S[20],displaySpell=S.LavaBurst},{id=S.FlameShock,type=_AN_S[18],value=_AN_S[21],icon=_AN_S[21],displaySpell=S.FlameShock},{id=S.ChainLightning,type=_AN_S[18],value=_AN_S[22],icon=_AN_S[22],displaySpell=S.ChainLightning},{id=S.CallOfElements,type=_AN_S[18],value=_AN_S[6],icon=_AN_S[6],displaySpell=S.CallOfElements},{id=S.WrathTotem,type=_AN_S[18],value=_AN_S[7],icon=_AN_S[7],displaySpell=S.WrathTotem},{id=S.VolcanoCursor,type=_AN_S[23],value=_AN_S[24],icon=S.Volcano,displaySpell=S.Volcano},{id=S.Volcano,type=_AN_S[18],value=_AN_S[3],icon=S.Volcano,displaySpell=S.Volcano},{id=S.EMBurst,type=_AN_S[23],value=_AN_S[16],macroBuilder=BuildEMBurstMacro,icon=_AN_S[5],displaySpell=S.ElementalMastery},{id=S.ElementalMastery,type=_AN_S[23],value=_AN_S[16],icon=_AN_S[5],displaySpell=S.ElementalMastery},{id=S.FireElemental,type=_AN_S[18],value=_AN_S[4],icon=_AN_S[4],displaySpell=S.FireElemental},{id=S.Thunderstorm,type=_AN_S[18],value=_AN_S[25],icon=_AN_S[25],displaySpell=S.Thunderstorm},{id=S.FireNova,type=_AN_S[18],value=_AN_S[26],icon=_AN_S[26],displaySpell=S.FireNova},{id=S.MagmaTotem,type=_AN_S[18],value=_AN_S[27],icon=_AN_S[27],displaySpell=S.MagmaTotem},{id=S.FrostShock,type=_AN_S[18],value=_AN_S[28],icon=_AN_S[28],displaySpell=S.FrostShock},{id=S.WaterShield,type=_AN_S[18],value=_AN_S[29],icon=_AN_S[29],displaySpell=S.WaterShield},{id=S.WindShear,type=_AN_S[18],value=_AN_S[30],icon=_AN_S[30],displaySpell=S.WindShear},{id=S.CommonBurst,type=_AN_S[23],value=_AN_S[17],macroBuilder=BuildCommonBurstMacro,icon=_AN_S[5],displaySpell=S.ElementalMastery},{id=S.AutoAttack,type=_AN_S[23],value=_AN_S[31],icon=S.AutoAttack,displaySpell=S.AutoAttack},}
local
function EvaluateElemental(cfg,D)
local castWindow=D:GetSpellQueueWindow()
local gcd=D:GetGCD()
local remCast=D:GetRemainingCastTime()
local effectiveCD=math.max(gcd,remCast)
local inCombat=UnitAffectingCombat(_AN_S[1])
local isBossFight=D:IsBossFight()
local allowBurst=isBossFight
local targetTTD=D:GetTTD()
local aoeAllowed=D:IsAOEEnabled()
local isMoving=(GetUnitSpeed and(GetUnitSpeed(_AN_S[1])or 0)>0)or false
if not UnitExists(_AN_S[32])or UnitIsDead(_AN_S[32])or not UnitCanAttack(_AN_S[1],_AN_S[32])then return S.AutoAttack end
local hasFireTotem,isFireElemActive=GetFireTotemStatus()
if(not hasFireTotem)and(not isFireElemActive)then if hasCallOfElements then return S.CallOfElements elseif hasWrathTotem then return S.WrathTotem end end
local castingName=UnitCastingInfo and UnitCastingInfo(_AN_S[1])or nil
if castingName==_AN_S[19] then inCombat=true end
if not inCombat then if isMoving and D:GetSpellCD(_AN_S[21])<=castWindow then return S.FlameShock end
return S.LightningBolt end
local fsRem=math.max(0,D:GetDebuff(_AN_S[32],_AN_S[21],true)-effectiveCD)
local fsCD=math.max(0,D:GetRawSpellCD(_AN_S[21])-effectiveCD)
local lvbCD=math.max(0,D:GetRawSpellCD(_AN_S[20])-effectiveCD)
local clCD=math.max(0,D:GetRawSpellCD(_AN_S[22])-effectiveCD)
local volcanoCD=hasVolcano and math.max(0,D:GetRawSpellCD(_AN_S[3])-effectiveCD)or 999
local emCD=hasElemMastery and D:GetRawSpellCD(_AN_S[5])or 999
local feCD=hasFireElemental and math.max(0,D:GetRawSpellCD(_AN_S[4])-effectiveCD)or 999
local tsCD=math.max(0,D:GetRawSpellCD(_AN_S[25])-effectiveCD)
local fnCD=math.max(0,D:GetRawSpellCD(_AN_S[26])-effectiveCD)
local wsCD=D:GetRawSpellCD(_AN_S[30])
local lvbCT=D:GetSpellCastTime(_AN_S[20],1.5)
local volcanoCT=hasVolcano and D:GetSpellCastTime(_AN_S[3],1.5)or 1.5
local hasEMInst=(D:GetPlayerBuff(BUFF.ElementalMasteryInstant,true)>0)
local wsDur=D:GetPlayerBuff(_AN_S[29],true)
local manaMax=UnitPowerMax(_AN_S[1],0)or 1
local manaPct=(manaMax>0)and((UnitPower(_AN_S[1],0)or 0)/manaMax*100)or 100
if cfg.autoWindShear==true and wsCD<=0 then if D:GetInterruptible(_AN_S[32],0.25)then return S.WindShear end end
if fsRem<=0 and fsCD<=castWindow then return S.FlameShock end
if lvbCD<=1.0 and fsRem<(lvbCD+lvbCT)and fsCD<=castWindow then return S.FlameShock end
if allowBurst then if hasElemMastery and D:IsBurstItemEnabled(_AN_S[33])and emCD<=castWindow and lvbCD<=castWindow and fsRem>lvbCT then local useBurst=D:IsBurstEnabled()or(D:GetSelectedPotion()~=nil)
return useBurst and S.EMBurst or S.ElementalMastery end
if D:HasAnyCommonBurstReady()and(emCD>15 or targetTTD<25)and fsRem>lvbCT then return S.CommonBurst end
if hasFireElemental and D:IsBurstItemEnabled(_AN_S[34])and feCD<=castWindow and targetTTD>30 and(not isFireElemActive)then return S.FireElemental end
if hasVolcano and D:IsBurstItemEnabled(_AN_S[35])and volcanoCD<=castWindow and lvbCD>volcanoCT and(not isMoving)then return(cfg.volcanoCursor~=false)and S.VolcanoCursor or S.Volcano end end
if lvbCD<=castWindow and fsRem>lvbCT and((not isMoving)or hasEMInst)then return S.LavaBurst end
if cfg.autoThunderstorm==true and manaPct<60 and tsCD<=castWindow then return S.Thunderstorm end
if cfg.autoWaterShield==true and wsDur<=0 and(not InBurstWindow(D))then return S.WaterShield end
if aoeAllowed then local aoeCount30=D:GetAOECount(30,false)
if aoeCount30>=2 and clCD<=castWindow and((not isMoving)or hasEMInst)then return S.ChainLightning end
local aoeCount10=D:GetAOECount(10,false)
if aoeCount10>=3 and hasFireTotem and fnCD<=castWindow then return S.FireNova end end
if isMoving and(not hasEMInst)then if fsRem<6.0 and fsCD<=castWindow then return S.FlameShock end
if math.max(0,D:GetRawSpellCD(_AN_S[28])-effectiveCD)<=castWindow then return S.FrostShock end
return S.AutoAttack end
return S.LightningBolt end
local
function EvaluateElementalAOE(cfg,D)
local castWindow=D:GetSpellQueueWindow()
local effectiveCD=math.max(D:GetGCD(),D:GetRemainingCastTime())
local isMoving=(GetUnitSpeed and(GetUnitSpeed(_AN_S[1])or 0)>0)or false
local hasFireTotem,isFireElemActive=GetFireTotemStatus()
local aoeCount10=D:GetAOECount(10,false)
if(not hasFireTotem)and(not isFireElemActive)and aoeCount10>=1 and math.max(0,D:GetRawSpellCD(_AN_S[27])-effectiveCD)<=castWindow then return S.MagmaTotem end
if hasFireTotem and math.max(0,D:GetRawSpellCD(_AN_S[26])-effectiveCD)<=castWindow then return S.FireNova end
if(not isMoving)and math.max(0,D:GetRawSpellCD(_AN_S[22])-effectiveCD)<=castWindow then return S.ChainLightning end
if aoeCount10>=2 and math.max(0,D:GetRawSpellCD(_AN_S[25])-effectiveCD)<=castWindow then return S.Thunderstorm end
if isMoving then if math.max(0,D:GetRawSpellCD(_AN_S[21])-effectiveCD)<=castWindow then return S.FlameShock end
return S.AutoAttack end
return S.LightningBolt end AN:RegisterAPL({id=_AN_S[36],name=_AN_S[37],class=_AN_S[2],specTab=1,author=_AN_S[38],desc=_AN_S[39],burstSkills={{key=_AN_S[33],label=_AN_S[5],spellID=S.ElementalMastery},{key=_AN_S[35],label=_AN_S[3],spellID=S.Volcano},{key=_AN_S[34],label=_AN_S[4],spellID=S.FireElemental},},options={{key=_AN_S[40],label=_AN_S[41],default=true},{key=_AN_S[42],label=_AN_S[43],default=false},{key=_AN_S[44],label=_AN_S[45],default=true},{key=_AN_S[46],label=_AN_S[47],default=false},},actions=EleActions,aoeDefaultID=S.ChainLightning,OnInit=function(_,driver)RefreshEleSnapshot(driver)end,OnDebug=function(D)
local hasFT,isFE=GetFireTotemStatus()
local manaMax=UnitPowerMax(_AN_S[1],0)or 1
local manaPct=(manaMax>0)and((UnitPower(_AN_S[1],0)or 0)/manaMax*100)or 100 AN:Print(string.format(_AN_S[48],UnitAffectingCombat(_AN_S[1])and"是"or"否",manaPct,HasWrathOfAirOrTotemOfWrath(D)and"有"or"无",hasFT and"有"or"无",isFE and"是"or"否",D:GetDebuff(_AN_S[32],_AN_S[21],true),D:GetRawSpellCD(_AN_S[21]),D:GetRawSpellCD(_AN_S[20]),hasVolcano and D:GetRawSpellCD(_AN_S[3])or-1,hasElemMastery and D:GetRawSpellCD(_AN_S[5])or-1))end,Evaluate=EvaluateElemental,EvaluateAOE=EvaluateElementalAOE,})
