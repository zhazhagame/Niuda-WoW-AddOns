local _,ns=...
local _AN_S=(function(t,k)local r,c,g={},string.char,table.concat for i=1,#t do local a,o=t[i],{} for j=1,#a do o[j]=c((a[j]-k-j*13)%256) end r[i]=g(o) end return r end)({{212,221,223,4,253,23},{168,195,211,212,220},{170,227,223,248,253},{167,192,203,205,217,249,17,11,27,32,69,56,86,82,104,123,147,150,156,161,177,193,214,212,238,238,250},{180,189,191,228,221,247,17,17,17,32,43,65,95,82,104,104,118,141,147,159},{180,189,191,228,221,247,17,19,13,43,45,56,84,108,93,111,117,143,149,160,172},{179,223,195,1,253,19,38},{183,193,195,215,228,4,245,0,31,45,69,70,85,80,93,108,135,148},{74,13,6,114,61,67,154,124,116,194,103,134,231,143,200},{77,20,17,116,59,51},{147,212,223,254,12,197,152,91,84,192,139,145,232,202,194,16,181,212,53,221,22},{147,212,239,254},{147,212,223,254,12,197,13,255,47,78,88,102,111,127,119,71,29,228,225,68,11,3},{215,225,227,247,4},{74,245,34,113,24,55},{74,9,29,114,25,80,152,91,123},{209,210,225,253,7},{76,10,41,114,86,73},{74,13,6,114,25,80,152,91,123},{74,9,29,115,86,85,151,92,108,193,118,176},{147,212,223,254,12,197,13,255,47,78,88,102,111,127,119,71,28,200,248,66,236,43,102,72,39,142,64,94,218,12,90,92,120,114,146,159,153,168,189,127,199,220,245,0,2,14,46,36},{76,248,40,114,28,91,150,120,87,190,112,142},{75,35,60,114,25,90,150,120,87,192,103,158},{73,0,46,116,59,51},{74,15,43,112,29,98,151,124,110,191,102,116},{147,212,223,254,12,197,13,255,60,69,71,108,101,127,119,71,26,0,206,65,28,48},{74,48,254,113,76,96},{147,225,227,255,249,25,38,32,47,68,6,78,99,124,135,137,149,181,171},{216,210,240,242,253,25},{74,13,6,112,60,65,152,93,121,190,107,176,229,202,188,13,180,194},{75,35,60,114,25,90,150,120,87,192,103,158,239,201,162,16,187,207,52,219,15,100,62,24},{202,224,240,238,253,244,24,13,45,77,91,101,101},{211,227,224,244,12,6,30,18,64,75,79,94,101},{215,229,223,253,254,6,30,43},{168,195,211,212,220,4,244,0,24,26,52,54,69},{73,42,49,115,57,70,151,125,131,194,152,116,228,201,164},{75,250,25,112,60,76},{74,36,46,112,53,75,155,70,89,194,121,171,230,164,208,12,185,202,52,247,245,94,58,46,129,103,109,178,140,119,29,34,55,49,6,174,245,46,217,238,78,255,24,121,60,53,162,97,84,195,116,141,238,177,170,22,225,231,62,32,24,102,11,42,139,51,108,173,94,119,216,155,148,0,203,209,41,205,227,77,36,18,115,54,67,158,90,133,194,151,171,234,154,211,16,183,197,55,250,37,91,5,19,135,51,99,173,87,150,209,179,146,252,214,190,33,224,244,73,240,39,112,63,98,150,76,92,186,100,114,230,200,192,14,179,210,51,219,20,88,9,26,131,73,56,169,111,128,205,132,142,47,96,152,138,99,52,21,248,92,63,71,134,106,87,174,106,145,211,162,197,249,175,191,29,199,213,69,38,14,109,70,64,207,253,24,27,3,217,145,184,253,188,208,38,219,21,78,21,18,117,60,52,150,64,79},{197,230,242,250,225,19,32,36,62,79,71,103,101},{76,4,27,116,31,52,210,161,85,125,26,40,37,45,0,190,234,41,213,5,77,255,42,116,75,98,158,74,122,194,161,168,237,152,168,17,204,3,53,223,252,95,69,19,134,97,117,170,84,114},{197,230,242,250,222,6,23,49,53,62,44,92,114,114},{166,192,209,222,184,140,110,121,177,137,119,218,178,203,1,168,233,37,7,230,79,246,45,117,51,95,158,74,122,194,116,159,236,178,195,14,184,213,57,17,42,96,7,72,132,102,69,174,85,140,209,123,153},{197,230,242,250,236,30,34,39,59,72,84},{73,246,255,115,70,93,154,70,118,190,112,155,228,202,217,14,200,233,49,219,248,90,17,63,133,76,68,166,80,110,217,179,140,247,209,211,30,201,225,68,243,52,111,19,32,156,118,83,186,109,119,228,164,149,7,235,188,46,230,18,95,57,19},{77,41,29,112,86,92,154,110,86,191,124,160,239,201,180,13,208,201,54,222,37,178,167,243,196,206,228,244,54,80,19,23,128,49,4,194,221,45,213,28,169,158,234,187,197,219,235,45,71,10,14,119,40,251,190,183,36,227,214,160,149,171,187,253,23,209,58,235,193,101,123,229,188,170,99,88,110,126,192,218,148,253,174,129,64,84,168,79,110,38,27,103,48,153,74,31,207,222,69,20,49,194,183,3,204,53,230,186,98,155,61,75,81,70,92,108,174,200}},87)
local AN=ns.AN
if select(2,UnitClass(_AN_S[1]))~=_AN_S[2] then return end
local S={Wrath=48461,Starfire=48465,OrbitalStrike=1309397,InsectSwarm=48468,Moonfire=48463,Starfall=53201,ForceOfNature=33831,FaerieFire=770,Typhoon=53227,Hurricane=48467,MoonkinForm=24858,Innervate=29166,AutoAttack=6603,OrbitalBurst=9999941,CommonBurst=9999942,HurricaneBurst=9999943,}
local BUFF={LunarEnergy=1309554,SolarEnergy=1309555,Eclipse=1309556,MoonChosen=1309557,WrathEmpowered=1309558,StarEmpowered=1309559,InstantOrbital=1281615,NaturesGrace=16886,MoonkinForm=24858,}
local DEBUFF={InsectSwarm=48468,Moonfire=48463,FaerieFire=770,FaerieFireFeral=16857,}
local orbitalPendingUntil=0
local hurricaneChannelStart=0
local stateTracker=CreateFrame(_AN_S[3])stateTracker:RegisterEvent(_AN_S[4])stateTracker:RegisterEvent(_AN_S[5])stateTracker:RegisterEvent(_AN_S[6])stateTracker:SetScript(_AN_S[7],function(_,event)
if event==_AN_S[5] or event==_AN_S[6] then orbitalPendingUntil=0 hurricaneChannelStart=0
return end
local _,subEvent,_,srcGUID,_,_,_,_,_,_,_,spellID,spellName=CombatLogGetCurrentEventInfo()
if srcGUID~=UnitGUID(_AN_S[1])then return end
if subEvent==_AN_S[8] then if spellID==S.OrbitalStrike or spellName==_AN_S[9] then orbitalPendingUntil=0 elseif spellID==S.Hurricane or spellName==_AN_S[10] then hurricaneChannelStart=GetTime()end end end)
local
function BuildOrbitalBurstMacro(D)
local prefix=D:BuildBurstPrefix()
return prefix.._AN_S[11] end
local
function BuildCommonBurstMacro(D)
local prefix=D:BuildBurstPrefix()
if prefix==""then return _AN_S[12] end
return prefix.._AN_S[12] end
local
function BuildHurricaneBurstMacro(D)
local prefix=D:BuildBurstPrefix()
return prefix.._AN_S[13] end
local BalanceActions={{id=S.Wrath,type=_AN_S[14],value=_AN_S[15],icon=_AN_S[15],displaySpell=S.Wrath},{id=S.Starfire,type=_AN_S[14],value=_AN_S[16],icon=_AN_S[16],displaySpell=S.Starfire},{id=S.OrbitalStrike,type=_AN_S[14],value=_AN_S[9],icon=236168,displaySpell=S.OrbitalStrike},{id=S.OrbitalBurst,type=_AN_S[17],value=_AN_S[11],macroBuilder=BuildOrbitalBurstMacro,icon=236168,displaySpell=S.OrbitalStrike},{id=S.InsectSwarm,type=_AN_S[14],value=_AN_S[18],icon=_AN_S[18],displaySpell=S.InsectSwarm},{id=S.Moonfire,type=_AN_S[14],value=_AN_S[19],icon=_AN_S[19],displaySpell=S.Moonfire},{id=S.Starfall,type=_AN_S[14],value=_AN_S[20],icon=_AN_S[20],displaySpell=S.Starfall},{id=S.ForceOfNature,type=_AN_S[17],value=_AN_S[21],icon=_AN_S[22],displaySpell=S.ForceOfNature},{id=S.FaerieFire,type=_AN_S[14],value=_AN_S[23],icon=_AN_S[23],displaySpell=S.FaerieFire},{id=S.Typhoon,type=_AN_S[14],value=_AN_S[24],icon=_AN_S[24],displaySpell=S.Typhoon},{id=S.Hurricane,type=_AN_S[17],value=_AN_S[13],icon=_AN_S[10],displaySpell=S.Hurricane},{id=S.HurricaneBurst,type=_AN_S[17],value=_AN_S[13],macroBuilder=BuildHurricaneBurstMacro,icon=_AN_S[10],displaySpell=S.Hurricane},{id=S.MoonkinForm,type=_AN_S[14],value=_AN_S[25],icon=_AN_S[25],displaySpell=S.MoonkinForm},{id=S.Innervate,type=_AN_S[17],value=_AN_S[26],icon=_AN_S[27],displaySpell=S.Innervate},{id=S.CommonBurst,type=_AN_S[17],value=_AN_S[12],macroBuilder=BuildCommonBurstMacro,icon=S.Starfall,displaySpell=S.Starfall},{id=S.AutoAttack,type=_AN_S[17],value=_AN_S[28],icon=S.AutoAttack,displaySpell=S.AutoAttack},}
local
function EvaluateBalanceDruid(cfg,D)
local castWindow=D:GetSpellQueueWindow()
local now=GetTime()
local inCombat=UnitAffectingCombat(_AN_S[1])
local isMoving=(GetUnitSpeed and GetUnitSpeed(_AN_S[1])or 0)>0
local isBoss=D:IsBoss(_AN_S[29])
local isBossFight=D:IsBossFight()
local isInRaid=IsInRaid and IsInRaid()or false
local manaPct=D:GetPowerPercent(_AN_S[1],0)
local targetTTD=D:GetTTD()
local aoeAllowed=D:IsAOEEnabled()
if D:HasMagicReflect(_AN_S[29])then return S.AutoAttack end
local
function CanSafelyCast(castSec)
return(not isMoving)and(not D:ShouldStopCast(castSec))end
local gcd=D:GetGCD()
local wrathCT=D:GetSpellCastTime(_AN_S[15],1.5)
local starfireCT=D:GetSpellCastTime(_AN_S[16],2.5)
local orbitalCT=D:GetSpellCastTime(_AN_S[9],5.0)
local castingSpellName,_,_,_,endTimeMs
if UnitCastingInfo then castingSpellName,_,_,_,endTimeMs=UnitCastingInfo(_AN_S[1])elseif CastingInfo then castingSpellName,_,_,_,endTimeMs=CastingInfo()end
local effectiveGCD=gcd
if castingSpellName and endTimeMs then effectiveGCD=math.max((endTimeMs/1000)-now,gcd)end
if castingSpellName==_AN_S[16] or castingSpellName==_AN_S[15] or castingSpellName==_AN_S[9] then inCombat=true end
local inMoonkin=(D:GetPlayerBuff(BUFF.MoonkinForm,false)>0)or(D:GetPlayerBuff(_AN_S[25],false)>0)or(D:GetPlayerBuff(_AN_S[30],false)>0)
if not UnitExists(_AN_S[29])or not UnitCanAttack(_AN_S[1],_AN_S[29])or UnitIsDead(_AN_S[29])then return S.AutoAttack end
if not inMoonkin and D:IsPlayerSpell(S.MoonkinForm)then if inCombat then return S.MoonkinForm end end
if not inCombat then if CanSafelyCast(starfireCT)then return S.Starfire end
return S.AutoAttack end
local lunarDur,lunarStacks=D:GetPlayerBuff(BUFF.LunarEnergy,true)
local solarDur,solarStacks=D:GetPlayerBuff(BUFF.SolarEnergy,true)
local eclipseDur=math.max(0,D:GetPlayerBuff(BUFF.Eclipse,true)-effectiveGCD)
local moonChosenDur=math.max(0,D:GetPlayerBuff(BUFF.MoonChosen,true)-effectiveGCD)
local _,wrathEmpStacks=D:GetPlayerBuff(BUFF.WrathEmpowered,true)
local _,starEmpStacks=D:GetPlayerBuff(BUFF.StarEmpowered,true)
local instantOrbitalRem=D:GetPlayerBuff(BUFF.InstantOrbital,true)
local naturesGraceRem=math.max(0,D:GetPlayerBuff(BUFF.NaturesGrace,true)-effectiveGCD)lunarDur=math.max(0,lunarDur-effectiveGCD)solarDur=math.max(0,solarDur-effectiveGCD)lunarStacks=(lunarDur>0 and lunarStacks)or 0 solarStacks=(solarDur>0 and solarStacks)or 0 wrathEmpStacks=wrathEmpStacks or 0 starEmpStacks=starEmpStacks or 0
local orbitalCD=math.max(0,D:GetRawSpellCD(S.OrbitalStrike)-effectiveGCD)
local starfallCD=math.max(0,D:GetRawSpellCD(S.Starfall)-effectiveGCD)
local treesCD=math.max(0,D:GetRawSpellCD(S.ForceOfNature)-effectiveGCD)
local typhoonCD=math.max(0,D:GetRawSpellCD(S.Typhoon)-effectiveGCD)
local innervateCD=math.max(0,D:GetRawSpellCD(S.Innervate)-effectiveGCD)
if castingSpellName==_AN_S[9] then orbitalCD=60 eclipseDur=0 lunarDur=0 solarDur=0 lunarStacks=0 solarStacks=0 moonChosenDur=20 wrathEmpStacks=5 starEmpStacks=5 elseif castingSpellName==_AN_S[15] then if moonChosenDur>0 then wrathEmpStacks=math.max(0,wrathEmpStacks-1)elseif eclipseDur<=0 then if lunarDur>0 and lunarStacks==2 and solarDur>0 and solarStacks>=3 then eclipseDur=20 end lunarStacks=math.min(3,lunarStacks+1)lunarDur=20 end elseif castingSpellName==_AN_S[16] then if moonChosenDur>0 then starEmpStacks=math.max(0,starEmpStacks-1)elseif eclipseDur<=0 then if solarDur>0 and solarStacks==2 and lunarDur>0 and lunarStacks>=3 then eclipseDur=20 end solarStacks=math.min(3,solarStacks+1)solarDur=20 end end
local dotOffset=math.max(0,effectiveGCD-0.1)
local rawIS=D:GetDebuff(_AN_S[29],DEBUFF.InsectSwarm,true)
if rawIS<=0 then rawIS=D:GetDebuff(_AN_S[29],_AN_S[18],true)end
local rawMF=D:GetDebuff(_AN_S[29],DEBUFF.Moonfire,true)
if rawMF<=0 then rawMF=D:GetDebuff(_AN_S[29],_AN_S[19],true)end
local isDur=math.max(0,rawIS-dotOffset)
local mfDur=math.max(0,rawMF-dotOffset)
local ff1=D:GetDebuff(_AN_S[29],DEBUFF.FaerieFire,false)
local ff2=D:GetDebuff(_AN_S[29],DEBUFF.FaerieFireFeral,false)
local ff3=D:GetDebuff(_AN_S[29],_AN_S[23],false)
local ff4=D:GetDebuff(_AN_S[29],_AN_S[31],false)
local ffDur=math.max(ff1,ff2,ff3,ff4)
local noDOT=(targetTTD>0 and targetTTD<5)
local preferStarfire=(wrathCT<1.0)or(naturesGraceRem>math.min(starfireCT,2*wrathCT))or(naturesGraceRem>0 and naturesGraceRem<wrathCT)
local allowBurst=isBossFight
local orbitalAction=(allowBurst and(D:IsBurstEnabled()or D:GetSelectedPotion()~=nil))and S.OrbitalBurst or S.OrbitalStrike
if allowBurst and D:HasAnyCommonBurstReady()and(moonChosenDur>0 or castingSpellName==_AN_S[9] or(isBoss and targetTTD<20))then return S.CommonBurst end
if D:IsBurstItemEnabled(_AN_S[32])and allowBurst and treesCD<=castWindow and targetTTD>15 then return S.ForceOfNature end
if eclipseDur<=0 and moonChosenDur<=0 then if cfg.autoInnervate~=false and manaPct<=45 and innervateCD<=castWindow and targetTTD>15 then return S.Innervate end
if cfg.autoFaerieFire~=false and(isBoss or targetTTD>20)and ffDur<=0 then return S.FaerieFire end end
if not noDOT and castingSpellName~=_AN_S[9] then if isDur<=0 then return S.InsectSwarm end
if mfDur<=0 then return S.Moonfire end end
if isMoving then if allowBurst and D:IsBurstItemEnabled(_AN_S[33])and instantOrbitalRem>0 and orbitalCD<=castWindow then return orbitalAction end
if allowBurst and D:IsBurstItemEnabled(_AN_S[34])and starfallCD<=castWindow and moonChosenDur>0 then return S.Starfall end
if cfg.autoTyphoon==true and aoeAllowed and typhoonCD<=castWindow then local _,maxR=D:GetRange(_AN_S[29])
if maxR and maxR<=28 then return S.Typhoon end end
return S.Moonfire end
if allowBurst and D:IsBurstItemEnabled(_AN_S[33])then if instantOrbitalRem>0 and orbitalCD<=castWindow then return orbitalAction end
if eclipseDur>(orbitalCT+orbitalCD)and orbitalCD<=castWindow and targetTTD>6 and CanSafelyCast(orbitalCT)then if solarStacks<3 then return S.Moonfire end
if lunarStacks<3 then return S.InsectSwarm end
return orbitalAction end end
if moonChosenDur>0 then if allowBurst and D:IsBurstItemEnabled(_AN_S[34])and starfallCD<=castWindow then return S.Starfall end
if starEmpStacks>0 or wrathEmpStacks<=0 then if moonChosenDur>starfireCT and preferStarfire and CanSafelyCast(starfireCT)then return S.Starfire end
if CanSafelyCast(wrathCT)then return S.Wrath end end
if wrathEmpStacks>0 and CanSafelyCast(wrathCT)then return S.Wrath end
return S.Moonfire end
if eclipseDur>0 then if solarDur>0 and solarDur<=(starfireCT+0.5)and CanSafelyCast(starfireCT)then return S.Starfire end
if lunarDur>0 and lunarDur<=(starfireCT+0.5)and CanSafelyCast(wrathCT)then return S.Wrath end
if orbitalCD<=3.0 and not noDOT then local threshold=orbitalCT+orbitalCD
if isDur<threshold then return S.InsectSwarm end
if mfDur<threshold then return S.Moonfire end end
if eclipseDur>starfireCT and preferStarfire and CanSafelyCast(starfireCT)then return S.Starfire end
if CanSafelyCast(wrathCT)then return S.Wrath end
return S.Moonfire end
if solarDur>0 and solarDur<=(starfireCT+0.5)and CanSafelyCast(starfireCT)then return S.Starfire end
if lunarDur>0 and lunarDur<=(starfireCT+0.5)and CanSafelyCast(wrathCT)then return S.Wrath end
if orbitalCD<=3.0 and not noDOT then local threshold=orbitalCT+orbitalCD
if isDur<threshold then return S.InsectSwarm end
if mfDur<threshold then return S.Moonfire end end
if solarStacks<3 and preferStarfire and CanSafelyCast(starfireCT)then return S.Starfire end
if lunarStacks<3 and CanSafelyCast(wrathCT)then return S.Wrath end
if solarStacks<3 and CanSafelyCast(starfireCT)then return S.Starfire end
if CanSafelyCast(wrathCT)then return S.Wrath end
return S.Moonfire end
local
function EvaluateBalanceDruidAOE(cfg,D)
if D:HasMagicReflect(_AN_S[29])then return S.AutoAttack end
local castWindow=D:GetSpellQueueWindow()
local isMoving=(GetUnitSpeed and GetUnitSpeed(_AN_S[1])or 0)>0
local inMoonkin=(D:GetPlayerBuff(BUFF.MoonkinForm,true)>0)or(D:GetPlayerBuff(_AN_S[30],true)>0)
if not inMoonkin and D:IsPlayerSpell(S.MoonkinForm)then return S.MoonkinForm end
local chSpell
if UnitChannelInfo then chSpell=UnitChannelInfo(_AN_S[1])elseif ChannelInfo then chSpell=ChannelInfo()end
if chSpell==_AN_S[10] and(GetTime()-hurricaneChannelStart)<1.5 then return S.Hurricane end
if D:IsBurstItemEnabled(_AN_S[34])and D:GetSpellCD(S.Starfall)<=castWindow then return S.Starfall end
if D:HasAnyCommonBurstReady()then return S.CommonBurst end
if cfg.autoTyphoon==true and D:GetSpellCD(S.Typhoon)<=castWindow then local _,maxR=D:GetRange(_AN_S[29])
if maxR and maxR<=28 then return S.Typhoon end end
if isMoving or D:ShouldStopCast(2.0)then if D:GetDebuff(_AN_S[29],DEBUFF.InsectSwarm,true)<=0 then return S.InsectSwarm end
return S.Moonfire end
return(D:IsBurstEnabled()or D:GetSelectedPotion()~=nil)and S.HurricaneBurst or S.Hurricane end AN:RegisterAPL({id=_AN_S[35],name=_AN_S[36],class=_AN_S[2],specTab=1,author=_AN_S[37],desc=_AN_S[38],burstSkills={{key=_AN_S[33],label=_AN_S[9],spellID=S.OrbitalStrike},{key=_AN_S[34],label=_AN_S[20],spellID=S.Starfall},{key=_AN_S[32],label=_AN_S[22],spellID=S.ForceOfNature},},options={{key=_AN_S[39],label=_AN_S[40],default=true},{key=_AN_S[41],label=_AN_S[42],default=true},{key=_AN_S[43],label=_AN_S[44],default=false},},actions=BalanceActions,aoeDefaultID=S.Hurricane,OnDebug=function(D)
local lDur,lStk=D:GetPlayerBuff(BUFF.LunarEnergy,true)
local sDur,sStk=D:GetPlayerBuff(BUFF.SolarEnergy,true)
local ec=D:GetPlayerBuff(BUFF.Eclipse,true)
local mc=D:GetPlayerBuff(BUFF.MoonChosen,true)
local _,wStk=D:GetPlayerBuff(BUFF.WrathEmpowered,true)
local _,hStk=D:GetPlayerBuff(BUFF.StarEmpowered,true)AN:Print(string.format(_AN_S[45],(lDur>0 and lStk or 0),lDur,(sDur>0 and sStk or 0),sDur,ec,mc,wStk or 0,hStk or 0,D:GetRawSpellCD(S.OrbitalStrike)))end,Evaluate=EvaluateBalanceDruid,EvaluateAOE=EvaluateBalanceDruidAOE,})
