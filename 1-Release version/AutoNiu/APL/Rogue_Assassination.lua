local _,ns=...
local _AN_S=(function(t,k)local r,c,g={},string.char,table.concat for i=1,#t do local a,o=t[i],{} for j=1,#a do o[j]=c((a[j]-k-j*13)%256) end r[i]=g(o) end return r end)({{230,239,241,22,15,41},{200,210,215,242,239},{91,12,66,129,102,91},{95,10,29,129,102,91},{91,12,66,133,77,57},{95,23,17,130,64,64},{189,228,2,15,25,43,41},{95,27,79,130,52,97,169,136,146,209,131,142,247,164,183},{91,9,64,130,58,115},{93,62,68,131,51,69,169,86,105,209,142,180,247,207,178,30,204,238},{93,52,67,132,91,106,169,129,114,212,146,139},{91,51,52,131,74,115,241,185,110,147,225,159,152},{95,27,79,130,52,87,173,107,100},{94,66,24,130,47,66,170,103,141,210,178,184},{92,55,43,131,86,94,169,114,124,208,176,136},{94,19,56,133,57,105,173,107,100},{92,14,25,131,74,115,171,139,145,210,181,156,248,181,219},{90,59,29,132,82,106,169,127,120,210,146,137,248,212,227,30,0,249,70,3,41},{93,30,66,132,70,115,172,81,99,211,134,182,248,203,211,32,215,242,70,248,3,109,42,80},{91,10,63,130,90,75,172,97,134,209,142,180,212,214,21,185,214,57,247,18,98,7,25},{188,245,241,10,15},{198,207,209,246,239,9,35,22,44,63,61,87,91,109,115,152,157,162,178,185,190},{198,207,209,246,239,9,35,35,35,50,61,83,113,99,117,140,135,149,172,178,190},{198,207,209,246,239,9,35,22,47,64,65,85,95,100,122,141,165,150,168,174,200,206,217,229},{198,207,209,246,239,9,35,37,31,55,61,83,102,126,129,137,138,148,180,178},{183,198,228,230,0,252,35,37,31,55,61,83,102,126,115,139,149,168,176,204,189,207,213,239,245,0,12},{197,241,213,19,15,37,56},{234,228,2,4,15,43},{94,10,68,130,59,116,172,94,141,211,126,148},{91,18,40,130,102,57,170,90,113,208,127,192},{165,246,4,254,28,43,37,69,82,76,91,112},{165,230,241,16,30,215,169,89,94,209,129,140,28,78,159,173,167,197,212,206,238,251,245,4,25},{227,228,243,15,25},{165,246,4,254,28,43,37,69,82,76,91,112,28,78,143,154,185,199,128,83,41,8,120,93,82},{92,50,17,129,102,91},{165,246,4,254,28,43,37,69,82,76,91,112,28,78,143,154,185,199,128,83,41,25,120,93,82},{92,50,34,129,102,91},{165,246,4,254,28,43,37,69,82,76,91,112,28,78,143,154,185,199,128,82,2,14,121,42,96},{91,11,23,130,51,105},{165,246,4,254,28,43,37,69,82,76,91,112,28,78,143,154,185,199,128,85,27,7,120,90,57,164,109,122,200,167,176},{94,36,16,129,99,66,173,118,131,209,176,185},{165,246,4,254,28,43,37,69,82,76,91,112,28,78,143,154,185,199,128,82,3,57,124,68,48},{165,230,241,16,30,215,173,101,95,208,142,142,28,78,143,154,185,199,128,180,219,249,6,16,34,32},{165,246,4,254,28,43,37,69,82,76,91,112,28,78,143,154,185,199,128,85,55,51,121,76,47},{165,246,4,254,28,43,37,69,82,76,91,112,28,78,143,154,185,199,128,82,3,24,121,41,49,159,129,134,202,119,154},{91,12,33,130,50,58,168,138,143,211,128,163},{233,243,245,9,22},{92,57,24,130,78,104},{165,230,241,16,30,215,169,87,149,211,153,133,28,78,143,154,185,199,128,83,41,25,120,93,82},{91,9,71,133,75,55},{165,230,241,16,30,215,31,17,68,90,91,122,133,75,148,158,178,195,140,219,233,235,249,2,18,24,35,21,86,80,110,112,123,151,164,158,188,190,201,229,170,243,253,17,34,235,58,72,74,88,97,113,119,71,25,236,207,66,13,45,106,62,28,144,96,80},{91,46,17,132,79,111,172,128,94,210,162,146},{165,246,4,254,28,43,37,69,82,76,91,112,28,78,143,154,185,199,128,82,2,7,122,42,53},{91,11,16,131,51,62},{165,230,241,16,30,215,169,89,94,209,129,140},{94,7,42,133,98,89},{165,246,4,254,28,43,37,69,82,76,91,112,28,78,143,154,185,199,128,84,26,59,123,53,96},{93,35,68,132,62,105},{165,246,4,254,28,43,37,69,82,76,91,112,28,78,143,154,185,199,128,82,2,65,125,75,86},{91,11,74,134,84,95},{220,242,243,18,29},{234,228,2,4,15,43,56,50,80,82,93,121},{216,239,241,1,15,253,48,70,80,93,113},{236,228,254,6,29,31},{217,242,252,1,236,35,51,64,66},{200,210,215,242,239,22,5,36,49,44,75,88,91,109,109,141,143,162,174},{91,11,74,131,71,55,171,108,117,211,172,193},{93,12,43,130,78,94},{92,54,64,130,71,93,173,88,107,212,139,189,248,182,226,30,203,220,70,9,7,109,67,34,146,119,108,189,150,171,235,197,176,8,181,249,47,5,29,87,53,60,125,45,108,165,105,89,206,148,128,241,211,178,29,230,243,65,32,41,102,71,42,141,111,116,184,101,136,221,179,146,2,231,220,42,225,235,82,46,7,121,84,107,169,131,96,199,130,170,238,161,163,23,249,245,59,14,241,100,69,62,138,58,125,177,112,132,216,148,188,252,166,180,39,246,17,79,51,62,117,39,67,155,75,98,194,152,136,231,204,193,17,242,241,54,230,242,93,14,68,130,44,58,175,107,146,211,169,153,248,221,210,35,238,219,73,10,18,109,78,49,153,85,124,189,159,146,230,142,213,14,185,206,47,217,231,87,56,32,127,88,82,225,15,42,45,21,235,163,202,17,215,195,52,22,245,96,41,54,132,99,108,170,90,95,210,130,141,246,160,175},{91,9,71,133,75,55,179,141,102,31,118,58,248,183,203,31,245,229,68,41,30,118,80,42},{92,57,24,130,78,104,179,141,102,211,159,171,247,174,189,32,199,0,71,40,23,118,80,42},{91,12,33,130,50,58,168,138,143,211,128,163,1,219,180,33,209,248,71,239,51,108,27,91,157,119,81},{215,248,4,12,254,41,45,52,73,94},{93,62,20,134,66,86,170,104,148,211,127,175,247,169,212,30,245,12,71,241,32,110,22,90,221,160,101,123,199,116,135,239,172,224,22,209,8,58,228,1,99,54,25,140,87,119,180,136,102,218,170,154,253,167,197},{215,248,4,12,239,47,52,64,81,80,57,119,127,142,158},{184,210,227,240,202,158,128,139,195,155,137,37,71,63,17,234,200,58,0,33,97,27,70,135,69,113,176,92,140,212,134,177,254,196,213,32,202,231,75,17,50,114,44,87,149,63,93},{215,239,252,12,33,234,7,33,35,89,110,106,128,142,153},{91,8,17,133,88,111,228,4,254,209,144,164,250,198,210,30,213,228,67,237,10,109,67,51,146,119,108,184,98,128,235,197,158,12,235,213,50,5,8,145,178,9,205,197,152,87,107,191,149,133,228,201,190,22,240,202},{215,248,4,12,245,32,39,60},{94,10,58,130,52,95,167,81,110,211,124,159,250,215,206,28,198,228,70,246,13,109,42,78,147,120,91,186,107,124,227,164,196,9,208,196,50,6,31,87,27,44,135,97,58,165,88,98,207,143,128,242,214,167,25,209,253,74,36,254},{91,11,74,131,71,55,172,128,104,209,142,178,1,219,198,33,201,16,73,244,9,196,185,5,221,224,44,245,94,15,226,161,181,96,85,161,106,211,132,86,6,18,125,46,100,252,241,7,23,89,115,45,150,71,26,240,224,63,36,25,196,4,2,15,243,232,254,14,80,106,36,141,62,19,217,197,54,24,247,98,43,56,134,101,110,4,249,15,31,97,123,53,158,79,36,208,10,72,1,58,114,36,83,153,68,90,21,10,86,228,189,155,78,88,110,126,192,218,157,161,10,187,142,106,67,183,125,105,51,40,131,61,166,87,44,14,10,80,35,6,207,196,16}},105)
local AN=ns.AN
if select(2,UnitClass(_AN_S[1]))~=_AN_S[2] then return end
local S={Mutilate=48666,Envenom=57993,SliceAndDice=6774,HungerForBlood=51662,Rupture=48672,Garrote=48676,GarroteNew=1284409,Redirect=1282540,BladeFlurry=13877,Vanish=26889,ColdBlood=14177,Tricks=57934,FanOfKnives=51723,Kick=1766,ExposeArmor=8647,Eviscerate=48668,AutoAttack=6603,CommonBurst=9999901,FoKBurst=9999902,}
local BUFF={SliceAndDice=6774,Envenom=57993,HungerForBlood=63848,Overkill=58427,ColdBlood=14177,Stealth=1784,BladeFlurry=13877,RedirectCharge=1282539,T9Clearcast=67210,}
local DEBUFF={DeadlyPoison=57970,Rupture=48672,ExposeArmor=8647,SunderArmor=7386,}
local BLEED_DEBUFFS={48672,48676,1284409,48574,49800,413763,47465,_AN_S[3],_AN_S[4],_AN_S[5],_AN_S[6],_AN_S[7],}
local VANISH_BLACKLIST={[_AN_S[8]]=true,[_AN_S[9]]=true,[_AN_S[10]]=true,[_AN_S[11]]=true,[_AN_S[12]]=true,[_AN_S[13]]=true,[_AN_S[14]]=true,[_AN_S[15]]=true,[_AN_S[16]]=true,[_AN_S[17]]=true,[_AN_S[18]]=true,[_AN_S[19]]=true,[_AN_S[20]]=true,}
local MUT_DISCOUNT_ITEM=19617
local ENV_DISCOUNT_SET={[19617]=true,[19834]=true,[19835]=true,[19836]=true}
local hasHfB=false
local hasBladeFlurry=false
local hasCutToChase=false
local hasRedirect=false
local hasColdBlood=false
local mutCost=55
local envCost=35
local
function RefreshAssaSnapshot(D)
if not D then return end hasHfB=D:IsPlayerSpell(S.HungerForBlood)hasBladeFlurry=D:IsPlayerSpell(S.BladeFlurry)hasCutToChase=(D:GetTalentRank(1,26)>0)or D:IsPlayerSpell(51669)hasRedirect=D:IsPlayerSpell(S.Redirect)hasColdBlood=D:IsPlayerSpell(S.ColdBlood)
local envCount=0
local hasMutItem=false
for slot=1,18 do local itemID=D:GetEquippedItemID(slot)
if itemID then if itemID==MUT_DISCOUNT_ITEM then hasMutItem=true end
if ENV_DISCOUNT_SET[itemID]then envCount=envCount+1 end end end mutCost=hasMutItem and 53 or 55 envCost=(envCount>=2)and 31 or 35 end
local stateTracker=CreateFrame(_AN_S[21])stateTracker:RegisterEvent(_AN_S[22])stateTracker:RegisterEvent(_AN_S[23])stateTracker:RegisterEvent(_AN_S[24])stateTracker:RegisterEvent(_AN_S[25])stateTracker:RegisterEvent(_AN_S[26])stateTracker:SetScript(_AN_S[27],function()
if AN.Driver then RefreshAssaSnapshot(AN.Driver)end end)
local
function HasDeadlyPoison(D)
local rem,stacks=D:GetDebuff(_AN_S[28],DEBUFF.DeadlyPoison,true)
if rem>0 then return rem,stacks end
return D:GetDebuff(_AN_S[28],_AN_S[29],true)end
local
function IsTargetBleeding(D)
for _,bleed in ipairs(BLEED_DEBUFFS)do if D:GetDebuff(_AN_S[28],bleed,false)>0 then return true end end
return false end
local
function NeedsExposeArmor(D)
local expRem=D:GetDebuff(_AN_S[28],DEBUFF.ExposeArmor,false)
if expRem>=2.0 then return false end
local sunderRem,sunderStacks=D:GetDebuff(_AN_S[28],DEBUFF.SunderArmor,false)
if sunderRem>=2.0 and sunderStacks>=5 then return false end
if D:GetDebuff(_AN_S[28],_AN_S[30],false)>=2.0 then return false end
return true end
local
function BuildCommonBurstMacro(D)
local prefix=D:BuildBurstPrefix()
if prefix==""then return _AN_S[31] end
return prefix.._AN_S[31] end
local
function BuildFoKBurstMacro(D)
local prefix=D:BuildBurstPrefix()
return prefix.._AN_S[32] end
local AssaActions={{id=S.Mutilate,type=_AN_S[33],value=_AN_S[34],icon=_AN_S[35],displaySpell=S.Mutilate},{id=S.Envenom,type=_AN_S[33],value=_AN_S[36],icon=_AN_S[37],displaySpell=S.Envenom},{id=S.SliceAndDice,type=_AN_S[33],value=_AN_S[38],icon=_AN_S[39],displaySpell=S.SliceAndDice},{id=S.HungerForBlood,type=_AN_S[33],value=_AN_S[40],icon=_AN_S[41],displaySpell=S.HungerForBlood},{id=S.Rupture,type=_AN_S[33],value=_AN_S[42],icon=_AN_S[5],displaySpell=S.Rupture},{id=S.Garrote,type=_AN_S[33],value=_AN_S[43],icon=132297,displaySpell=S.Garrote},{id=S.Redirect,type=_AN_S[33],value=_AN_S[44],icon=458733,displaySpell=S.Redirect},{id=S.BladeFlurry,type=_AN_S[33],value=_AN_S[45],icon=_AN_S[46],displaySpell=S.BladeFlurry},{id=S.Vanish,type=_AN_S[47],value=_AN_S[48],icon=_AN_S[48],displaySpell=S.Vanish},{id=S.ColdBlood,type=_AN_S[33],value=_AN_S[49],icon=_AN_S[50],displaySpell=S.ColdBlood},{id=S.Tricks,type=_AN_S[33],value=_AN_S[51],icon=_AN_S[52],displaySpell=S.Tricks},{id=S.FanOfKnives,type=_AN_S[33],value=_AN_S[53],icon=_AN_S[54],displaySpell=S.FanOfKnives},{id=S.FoKBurst,type=_AN_S[33],value=_AN_S[55],macroBuilder=BuildFoKBurstMacro,icon=_AN_S[54],displaySpell=S.FanOfKnives},{id=S.Kick,type=_AN_S[47],value=_AN_S[56],icon=_AN_S[56],displaySpell=S.Kick},{id=S.ExposeArmor,type=_AN_S[33],value=_AN_S[57],icon=_AN_S[58],displaySpell=S.ExposeArmor},{id=S.Eviscerate,type=_AN_S[33],value=_AN_S[59],icon=_AN_S[60],displaySpell=S.Eviscerate},{id=S.CommonBurst,type=_AN_S[33],value=_AN_S[31],macroBuilder=BuildCommonBurstMacro,icon=S.ColdBlood,displaySpell=S.ColdBlood},{id=S.AutoAttack,type=_AN_S[33],value=_AN_S[31],icon=S.AutoAttack,displaySpell=S.AutoAttack},}
local
function EvaluateAssassinationRogue(cfg,D)
local castWindow=D:GetSpellQueueWindow()
local inCombat=UnitAffectingCombat(_AN_S[1])
local isBoss=D:IsBoss(_AN_S[28])
local isBossFight=D:IsBossFight()
local isInRaid=IsInRaid and IsInRaid()or false
local isInGroup=(IsInGroup and IsInGroup())or isInRaid
local targetName=UnitName(_AN_S[28])or""
local targetTTD=D:GetTTD()
local aoeAllowed=D:IsAOEEnabled()
local gcd=D:GetGCD()
local energy=UnitPower(_AN_S[1],3)or 0
local energyMax=UnitPowerMax(_AN_S[1],3)or 100
local hasT9Proc=D:GetPlayerBuff(BUFF.T9Clearcast,true)>0
local effEnergy=math.min(energyMax,energy+math.ceil(gcd*10))+(hasT9Proc and 40 or 0)
local cp=GetComboPoints(_AN_S[1],_AN_S[28])or 0
local _,maxRange=D:GetRange(_AN_S[28])
local inMelee=D:IsSpellInRange(S.Mutilate,_AN_S[28])or(maxRange~=nil and maxRange<=8)
local aoeCount8=D:GetAOECount(8,false)
local isStealthed=(IsStealthed and IsStealthed())or(D:GetPlayerBuff(BUFF.Stealth,false)>0)or(D:GetPlayerBuff(S.Vanish,false)>0)
local sndRem=math.max(0,D:GetPlayerBuff(BUFF.SliceAndDice,true)-gcd)
local envBuffRem=math.max(0,D:GetPlayerBuff(BUFF.Envenom,true)-gcd)
local hfbRem=math.max(0,D:GetPlayerBuff(BUFF.HungerForBlood,true)-gcd)
local overkillRem=D:GetPlayerBuff(BUFF.Overkill,true)
local coldBloodOn=D:GetPlayerBuff(BUFF.ColdBlood,true)>0
local bfRem=D:GetPlayerBuff(BUFF.BladeFlurry,true)
local rdDur,redirectStacks=D:GetPlayerBuff(BUFF.RedirectCharge,true)redirectStacks=(rdDur>0 and redirectStacks)or 0
local dpRem=HasDeadlyPoison(D)
local isBleeding=IsTargetBleeding(D)
local kickCD=D:GetSpellCD(S.Kick)
local redirectCD=hasRedirect and D:GetSpellCD(S.Redirect)or 999
local tricksCD=D:GetSpellCD(S.Tricks)
local vanishCD=D:GetSpellCD(S.Vanish)
local coldBloodCD=D:GetSpellCD(S.ColdBlood)
local bfCD=hasBladeFlurry and D:GetSpellCD(S.BladeFlurry)or 999
if not inCombat then if isStealthed and hasHfB and(not isBleeding)and energy>=50 and inMelee then return S.Garrote end
if inMelee and energy>=mutCost then return S.Mutilate end
return S.AutoAttack end
if cfg.autoKick==true and kickCD<=castWindow and energy>=25 and inMelee then if D:GetInterruptible(_AN_S[28],0.25)then return S.Kick end end
if hasRedirect and redirectStacks>cp and redirectCD<=castWindow and cp<5 then return S.Redirect end
if cfg.autoTricks~=false and isInGroup and tricksCD<=castWindow and energy>=15 and(sndRem>=1.0 or isStealthed)then local hasFocusHelp=UnitExists(_AN_S[61])and UnitIsFriend(_AN_S[1],_AN_S[61])and not UnitIsDead(_AN_S[61])
local hasTTHelp=UnitExists(_AN_S[62])and UnitIsFriend(_AN_S[1],_AN_S[62])and not UnitIsDead(_AN_S[62])and not UnitIsUnit(_AN_S[1],_AN_S[62])
if hasFocusHelp or hasTTHelp then return S.Tricks end end
if cfg.autoExposeArmor==true and isBoss and inMelee and NeedsExposeArmor(D)and targetTTD>=10 then if cp>=1 and energy>=25 then return S.ExposeArmor elseif cp==0 and energy>=mutCost then return S.Mutilate end end
if isStealthed and hasHfB and(not isBleeding)and energy>=50 and inMelee then return S.Garrote end
if hasHfB then if isBleeding and hfbRem<5.0 and energy>=15 then return S.HungerForBlood elseif(not isBleeding)and hfbRem<=0 and cp>=1 and energy>=25 and inMelee and targetTTD>8 then return S.Rupture end end
if cp>=1 and targetTTD>=5 then if hasCutToChase and sndRem>0 and sndRem<3.0 and dpRem>0 and energy>=envCost and inMelee then return S.Envenom end
if sndRem<2.0 and energy>=25 then return S.SliceAndDice end end
local allowBurst=isBossFight
if inMelee and sndRem>4.0 and allowBurst then if hasBladeFlurry and D:IsBurstItemEnabled(_AN_S[63])and bfCD<=castWindow and energy>=25 then if(aoeAllowed and aoeCount8>=2)or(sndRem>=14 and effEnergy>=(energyMax-15))then return S.BladeFlurry end end
if D:HasAnyCommonBurstReady()then return S.CommonBurst end
if D:IsBurstItemEnabled(_AN_S[64])and(not isStealthed)and(not VANISH_BLACKLIST[targetName])and vanishCD<=castWindow and overkillRem<=0 and energy>=60 and sndRem>5.0 and targetTTD>12 then return S.Vanish end
if hasColdBlood and D:IsBurstItemEnabled(_AN_S[65])and(not isStealthed)and coldBloodCD<=castWindow and(not coldBloodOn)and dpRem>0 and energy>=envCost and(cp>=4 or(cp>=3 and targetTTD<8))then return S.ColdBlood end end
if aoeAllowed and aoeCount8>=4 and inMelee then if cp>=4 and dpRem>0 and envBuffRem<=0 and energy>=envCost and targetTTD>6 and aoeCount8<=6 then return S.Envenom end
if energy>=50 then return S.FanOfKnives end
return S.AutoAttack end
if targetTTD>0 and targetTTD<3.5 and cp>=1 and inMelee then if dpRem>0 and energy>=envCost then return S.Envenom elseif energy>=35 then return S.Eviscerate end end
local capHigh=energyMax-12
local capFull=energyMax-10
if inMelee and dpRem>0 and energy>=envCost then if coldBloodOn and cp>=4 then return S.Envenom end
if bfRem>0 and aoeCount8>=2 and cp>=2 then return S.Envenom end
local holdForColdBlood=hasColdBlood and D:IsBurstItemEnabled(_AN_S[65])and allowBurst and coldBloodCD<=castWindow and(not coldBloodOn)and cp<4 and targetTTD>=8
if not holdForColdBlood then if cp>=5 then if effEnergy>=capHigh or envBuffRem<0.5 then return S.Envenom end elseif cp==4 then if effEnergy>=capFull or(effEnergy>=(energyMax-25)and envBuffRem<0.5)or envBuffRem<=0 then return S.Envenom end elseif cp==3 and(cfg.allow3CPEnvenom==true)then if effEnergy>=capFull or(effEnergy>=(energyMax-30)and envBuffRem<0.2)or(envBuffRem<=0 and effEnergy>=50)then return S.Envenom end end end elseif inMelee and dpRem<=0 and cp>=5 and energy>=35 then return S.Eviscerate end
if inMelee and energy>=mutCost then if dpRem<=0 and cp<5 then return S.Mutilate end
if cp<=2 then return S.Mutilate end
if cp==3 then if(cfg.allow3CPEnvenom~=true)or effEnergy>=85 or envBuffRem>1.2 then return S.Mutilate end end end
return S.AutoAttack end
local
function EvaluateAssassinationRogueAOE(cfg,D)
local castWindow=D:GetSpellQueueWindow()
local energy=UnitPower(_AN_S[1],3)or 0
local cp=GetComboPoints(_AN_S[1],_AN_S[28])or 0
local aoeCount8=D:GetAOECount(8,false)
local sndRem=D:GetPlayerBuff(BUFF.SliceAndDice,true)
local envBuffRem=D:GetPlayerBuff(BUFF.Envenom,true)
local hfbRem=D:GetPlayerBuff(BUFF.HungerForBlood,true)
local dpRem=HasDeadlyPoison(D)
local targetTTD=D:GetTTD()
local _,redirectStacks=D:GetPlayerBuff(BUFF.RedirectCharge,true)
if cfg.autoKick==true and D:GetSpellCD(S.Kick)<=castWindow and energy>=25 then if D:GetInterruptible(_AN_S[28],0.25)then return S.Kick end end
if hasRedirect and(redirectStacks or 0)>cp and D:GetSpellCD(S.Redirect)<=castWindow and cp<5 then return S.Redirect end
if hasHfB and IsTargetBleeding(D)and hfbRem<5.0 and energy>=15 then return S.HungerForBlood end
if hasBladeFlurry and D:IsBossFight()and D:IsBurstItemEnabled(_AN_S[63])and D:GetSpellCD(S.BladeFlurry)<=castWindow and energy>=25 and sndRem>2.0 then return S.BladeFlurry end
if sndRem<1.0 and cp>=1 and energy>=25 and targetTTD>6 then return S.SliceAndDice end
if cp>=4 and dpRem>0 and envBuffRem<=0 and energy>=envCost and targetTTD>6 and aoeCount8<=6 then return S.Envenom end
if energy>=50 then return(D:IsBossFight()and(D:IsBurstEnabled()or D:GetSelectedPotion()~=nil))and S.FoKBurst or S.FanOfKnives end
return S.AutoAttack end AN:RegisterAPL({id=_AN_S[66],name=_AN_S[67],class=_AN_S[2],specTab=1,author=_AN_S[68],desc=_AN_S[69],burstSkills={{key=_AN_S[65],label=_AN_S[70],spellID=S.ColdBlood},{key=_AN_S[64],label=_AN_S[71],spellID=S.Vanish},{key=_AN_S[63],label=_AN_S[72],spellID=S.BladeFlurry},},options={{key=_AN_S[73],label=_AN_S[74],default=true},{key=_AN_S[75],label=_AN_S[76],default=false},{key=_AN_S[77],label=_AN_S[78],default=false},{key=_AN_S[79],label=_AN_S[80],default=false},},actions=AssaActions,aoeDefaultID=S.FanOfKnives,OnInit=function(_,driver)RefreshAssaSnapshot(driver)end,OnDebug=function(D)
local dpRem,dpStk=HasDeadlyPoison(D)
local rdDur,rdStk=D:GetPlayerBuff(BUFF.RedirectCharge,true)AN:Print(string.format(_AN_S[81],UnitPower(_AN_S[1],3)or 0,UnitPowerMax(_AN_S[1],3)or 100,GetComboPoints(_AN_S[1],_AN_S[28])or 0,D:GetPlayerBuff(BUFF.SliceAndDice,true),D:GetPlayerBuff(BUFF.Envenom,true),D:GetPlayerBuff(BUFF.HungerForBlood,true),dpStk or 0,dpRem or 0,IsTargetBleeding(D)and"有"or"无",(rdDur>0 and rdStk or 0)))end,Evaluate=EvaluateAssassinationRogue,EvaluateAOE=EvaluateAssassinationRogueAOE,})
