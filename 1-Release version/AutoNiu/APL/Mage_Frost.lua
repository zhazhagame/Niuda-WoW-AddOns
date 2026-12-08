local _,ns=...
local _AN_S=(function(t,k)local r,c,g={},string.char,table.concat for i=1,#t do local a,o=t[i],{} for j=1,#a do o[j]=c((a[j]-k-j*13)%256) end r[i]=g(o) end return r end)({{165,174,176,213,206,232},{130,131,150,161},{27,224,208,65,24,8,104,75,83,142,115,124},{118,180,178,208,210,217,163,226,2,11,26,44},{26,200,255,66,7,32},{30,215,14,66,7,32},{26,241,225,65,239,38,104,62,58,145,70,100},{123,180,176,201,206},{133,142,144,181,174,200,226,213,235,254,252,22,26,44,50,87,92,97,113,120,125},{133,142,144,181,174,200,226,226,226,241,252,18,48,34,52,75,70,84,107,113,125},{133,142,144,181,174,200,226,226,226,241,252,18,48,35,57,57,71,94,100,112},{133,142,144,181,174,200,226,213,238,255,0,20,30,35,57,76,100,85,103,109,135,141,152,164},{133,142,144,181,174,200,226,228,222,246,252,18,37,61,64,72,73,83,115,113},{118,133,163,165,191,187,226,228,222,246,252,18,37,61,50,74,84,103,111,139,124,142,148,174,180,191,203},{138,144,152,176,200,201,211,213,233,246,250,5,36,50,74,75,90,85,98,113,126,138,152,164},{132,176,148,210,206,228,247},{26,241,225,65,239,38,106,62,74},{26,200,255,66,7,32,105,44,76},{26,200,255,69,253,27,105,44,76},{26,200,255,69,5,18,105,38,77,144,79,99},{27,249,0,65,35,28,104,22,88,145,114,87},{30,222,235,67,234,33,103,73,40,145,101,113},{28,195,250,67,249,249,114,76,30},{28,195,250,67,249,249,164},{27,194,236,67,36,42,104,22,84,143,68,120},{30,222,235,67,234,33,114,76,30},{169,163,193,195,206,234},{26,241,225,69,5,18,104,24,87,147,97,108},{100,178,180,208,202,234,247,241,0,21,215,31,52,77,88,90,102,134,124},{100,165,176,207,221,150,222,208,0,31,41,55,64,80,72,24,235,172,211,21,220,212,60,251,23,132,182,4,6,34,28,60,73,67,82,103,41,113,134,159,170,172,184,216,206},{162,163,178,206,216},{100,165,176,207,221,150,104,63,47,143,61,116,184,140,152,2,52,130,132,160,154,186,199,193,208,229,167,239,4,29,40,42,54,86,76},{100,165,176,207,221,150,104,22,77,144,85,110,183,122,154,2,52,130,132,160,154,186,199,193,208,229,167,239,4,29,40,42,54,86,76},{100,165,176,207,221,150,105,71,78,143,113,106,182,100,166,223,192,165,41,91,169,171,199,193,225,238,232,247,12,206,22,43,68,79,81,93,125,115},{100,165,176,207,221,150,108,44,57,145,56,111,181,151,118,223,179,191,41,91,169,171,199,193,225,238,232,247,12,206,22,43,68,79,81,93,125,115},{100,165,176,207,221,150,106,17,72,145,59,116,182,100,157,221,140,205,41,91,169,171,199,193,225,238,232,247,12,206,22,43,68,79,81,93,125,115},{28,195,250,67,237,38,104,22,79,143,62,127},{100,165,176,207,221,150,104,22,77,147,75,105,183,122,154,2,52,130,132,160,154,186,199,193,208,229,167,239,4,29,40,42,54,86,76},{100,165,176,207,221,150,104,22,77,147,83,96,183,116,155,222,157,177,41,91,169,171,199,193,225,238,232,247,12,206,22,43,68,79,81,93,125,115},{100,165,176,207,221,150,104,63,47,143,61,116,182,140,136,223,148,178,41,91,169,171,199,193,225,238,232,247,12,206,22,43,68,79,81,93,125,115},{100,165,176,207,221,150,104,22,77,143,61,123,185,127,107,224,137,155,41,91,169,171,199,193,225,238,232,247,12,206,22,43,68,79,81,93,125,115},{26,200,255,65,239,45,107,49,29,146,59,77},{100,165,176,207,221,150,105,16,66,147,55,99,182,100,162,221,146,198,41,91,169,171,199,193,225,238,232,247,12,206,22,43,68,79,81,93,125,115,45,95,160,171,202,216,145,99,58,42,138,56,111,179,135,147},{27,194,244,69,233,21,104,22,84,143,68,120},{100,165,176,207,221,150,108,37,57,143,58,83,219,13,91,93,121,115,147,160,154,169,190,128,200,221,246,1,3,15,47,37},{30,215,235,65,236,5},{100,165,192,207},{27,220,3,69,12,4,108,43,71},{100,165,176,207,221,150,222,208,0,31,41,55,64,80,72,24,235,172,211,21,220,212,60,251,23},{100,165,176,207,221,150,108,61,49,145,63,74,183,122,154,2,52,130,132,160,154,186,199,193,208,229,167,239,4,29,40,42,54,86,76},{30,239,227,67,241,252,105,44,76},{100,181,195,203,217,217,228,3,17,19,37,43,219,13,78,89,120,134,63,18,236,219,57,252,28,95,22,33,134,54,113},{27,245,228,66,5,37,104,31,42,143,63,122},{100,165,176,207,221,150,104,31,73,143,75,104,183,142,159,221,138,149,6,224,217,80,130,208,210,238,232,8,21,15,30,51,245,61,82,107,118,120,132,164,154},{26,209,251,65,253,26,105,64,81,143,60,71,184,146,139},{168,178,180,200,213},{28,200,227,65,27,31,105,26,65,145,75,118},{100,183,194,193,137,92,54,37,130,52,82,173,110,112,210,134,142,28,78,161,172,171,115,70,32,15,108,30,60,147,67,98,188,112,120,6,56,134,136,164,158,190,203,197,212,233,171,243,8,33,44,46,58,90,80},{26,202,5,69,233,22,105,67,50,143,65,95,182,140,136,223,164,197},{28,221,231,68,4,253,108,53,77,143,111,106},{26,231,244,66,5,37,105,77,57,146,58,129},{26,217,235,68,10,246},{29,205,0,65,244,253},{158,165,200,178,206,223,241,3},{162,171,193,206,216,232,204,253,254,17,28},{152,177,187,192,188,228,228,0},{130,131,150,161,200,188,213,223,240,254},{26,200,255,69,5,18,105,67,50,143,111,76},{28,203,234,65,13,29},{27,245,255,65,6,28,108,23,42,147,74,124,183,117,161,221,138,155,5,200,198,43,217,16,83,45,28,131,93,72,237,243,6,201,145,138,238,156,211,21,204,214,61,254,37,97,11,25,138,66,120,181,124,116,219,174,182,254,228,193,39,5,12,79,48,21,114,28,42,155,73,128,197,110,128,237,169,208,16,197,230,131,70,19,11,205,214,228,144,58,72,185,144,128,224,142,197,7,221,217,48,229,3,83,253,11,126,75,108,163,85,128,202,119,167,243,183,210,24,207,222,63,8,31,102,19,32,140,109,80,180,140,167,219,139,144,3,190,237,41,1,28,90,52,17,120,51,91,159,82,84,196,165,141,236,197,191,78,124,151,154,130,88,16,55,125,43,54,162,89,104,202,139,178,244,187,179,27,218,246,60,230,245},{30,215,235,65,236,5,114,76,37,143,78,96,185,127,107,39,234,152,207,20,189,207,57,252,12,105,67,29},{150,183,195,203,172,229,248,254,17,15,41,55,65,67,87,100},{29,201,249,65,243,30,102,16,45,144,106,89,183,122,154,221,148,159,4,180,239,41,211,241,83,3,26,122,55,91,160,133,104,199,120,137,240,177,209,22,221,209,63,19,44,100,40,57,148,110,71,177,116,136,217,156,185,0,179,189,42,234,219,77,49,2,116,44,88,165,127,89},{26,200,255,66,28,11,107,63,39,144,77,113,192,154,133,221,180,164,4,178,233,44,223,231,170,159,235,180,29,206,161,72,114,201,170,176,238,156,218,21,202,254,148,137,159,175,241,11,197,46,223,180,136,161,217,157,174,255,176,221,37,11,244,165,154,176,193,2,28,214,63,240,194,153,137,233,151,206,18,230,242,58,14,39,95,35,52,221,210,232,249,58,84,14,119,40,253,217,204,35,239,17,160,149,240,170,19,196,150,68,123,190,131,156,228,176,194,14,232,203,138,127,203,148,253,174,129,70,54,167,126,110,206,177,185,244,217,226,116,105,181}},40)
local AN=ns.AN
if select(2,UnitClass(_AN_S[1]))~=_AN_S[2] then return end
local S={Frostbolt=42842,IceLance=42914,DeepFreeze=44572,FrostfireBolt=47610,FireBlast=42873,IcyVeins=12472,ColdSnap=11958,MirrorImage=55342,WaterElemental=31687,ConeOfCold=42931,FrostNova=42917,FrozenOrb=1284421,Blizzard=42940,ArcaneExplosion=42921,Counterspell=2139,MoltenArmor=43046,AutoAttack=6603,CommonBurst=9999997,BlizzardBurst=9999995,}
local BUFF={BrainFreeze=57761,FingersOfFrost=74396,MoltenArmor=43046,IcyVeins=12472,SerpentCoilBuff=37445,T7GemBuff=61245,Bloodlust=2825,Heroism=32182,}
local DEBUFF={Exhaustion=57723,Sated=57724,DeepFreeze=44572,Frostbite=12494,FrostNova=42917,PetFreeze=33395,}
local ITEM={ManaSapphire=33312,SerpentCoilBraid=30720,}
local T7_SET_SLOTS={[INVSLOT_HEAD]=40416,[INVSLOT_SHOULDER]=40419,[INVSLOT_CHEST]=40418,[INVSLOT_HAND]=40415,[INVSLOT_LEGS]=40417,}
local hasT7TwoPiece=false
local hasSerpentBraid=false
local talentChangqiang=0
local talentArcticReach=0
local hasFrozenOrb=false
local lastFrostboltEndAt=0
local fbCastHadOneFoF=false
local
function RefreshMageSnapshot(driver)
if not driver then return end talentChangqiang=driver:GetTalentRank(3,32)talentArcticReach=0
if GetNumTalents and GetTalentInfo then local num=GetNumTalents(3)or 0
for i=1,num do local tName,_,_,_,curRank=GetTalentInfo(3,i)
if tName then if string.find(tName,_AN_S[3],1,true)or string.find(tName,_AN_S[4],1,true)then talentArcticReach=curRank or 0 elseif talentChangqiang==0 and(string.find(tName,_AN_S[5],1,true)or string.find(tName,_AN_S[6],1,true))then talentChangqiang=curRank or 0 end end end end hasT7TwoPiece=(driver:CountEquippedItems(T7_SET_SLOTS)>=2)
local t1=driver:GetEquippedItemID(INVSLOT_TRINKET1)
local t2=driver:GetEquippedItemID(INVSLOT_TRINKET2)hasSerpentBraid=(t1==ITEM.SerpentCoilBraid or t2==ITEM.SerpentCoilBraid)hasFrozenOrb=driver:IsPlayerSpell(S.FrozenOrb)or driver:IsPlayerSpell(_AN_S[7])end
local stateTracker=CreateFrame(_AN_S[8])stateTracker:RegisterEvent(_AN_S[9])stateTracker:RegisterEvent(_AN_S[10])stateTracker:RegisterEvent(_AN_S[11])stateTracker:RegisterEvent(_AN_S[12])stateTracker:RegisterEvent(_AN_S[13])stateTracker:RegisterEvent(_AN_S[14])stateTracker:RegisterEvent(_AN_S[15])stateTracker:SetScript(_AN_S[16],function(_,event,unit,_,spellID)
if event==_AN_S[15] then if unit~=_AN_S[1] then return end
local sName=(spellID and AN.Driver)and AN.Driver:GetSpellName(spellID)or nil
if spellID==S.Frostbolt or sName==_AN_S[17] then if fbCastHadOneFoF then lastFrostboltEndAt=GetTime()end fbCastHadOneFoF=false elseif spellID==S.IceLance or sName==_AN_S[18] or spellID==S.ConeOfCold or sName==_AN_S[19] or spellID==S.FrostNova or sName==_AN_S[20] or spellID==S.DeepFreeze or sName==_AN_S[21] or spellID==S.FrostfireBolt or sName==_AN_S[22] then lastFrostboltEndAt=0 fbCastHadOneFoF=false end
return elseif event==_AN_S[11] then lastFrostboltEndAt=0 fbCastHadOneFoF=false
return end
if AN.Driver then RefreshMageSnapshot(AN.Driver)end end)
local
function CheckSelfBuff(driver,spellID,fallbackName)
local rem,stacks=driver:GetPlayerBuff(spellID,false)
if rem==0 and fallbackName then rem,stacks=driver:GetPlayerBuff(fallbackName,false)end
return rem,stacks end
local
function CheckBrainFreeze(driver)
local rem=driver:GetPlayerBuff(BUFF.BrainFreeze,false)
if rem<=0 then rem=driver:GetPlayerBuff(44549,false)end
if rem<=0 then rem=driver:GetPlayerBuff(_AN_S[23],false)end
if rem<=0 then rem=driver:GetPlayerBuff(_AN_S[24],false)end
if rem<=0 then rem=driver:GetPlayerBuff(_AN_S[25],false)end
if rem<=0 then rem=driver:GetPlayerBuff(_AN_S[26],false)end
return rem end
local
function CheckFingersOfFrostStacks(driver)
local rem,stacks=driver:GetPlayerBuff(BUFF.FingersOfFrost,true)
if rem<=0 then return 0,0 end
return(stacks and stacks>0)and stacks or 1,rem end
local
function IsTargetFrozen(driver)
if driver:GetDebuff(_AN_S[27],DEBUFF.DeepFreeze,false)>0 or driver:GetDebuff(_AN_S[27],_AN_S[21],false)>0 or driver:GetDebuff(_AN_S[27],DEBUFF.Frostbite,false)>0 or driver:GetDebuff(_AN_S[27],_AN_S[28],false)>0 or driver:GetDebuff(_AN_S[27],DEBUFF.FrostNova,false)>0 or driver:GetDebuff(_AN_S[27],DEBUFF.PetFreeze,false)>0 then return true end
return false end
local
function BuildCommonBurstMacro(D)
local prefix=D:BuildBurstPrefix()
if prefix==""then return _AN_S[29] end
return prefix.._AN_S[29] end
local
function BuildBlizzardBurstMacro(D)
local prefix=D:BuildBurstPrefix()
return prefix.._AN_S[30] end
local FrostActions={{id=S.Frostbolt,type=_AN_S[31],value=_AN_S[32],icon=_AN_S[17],displaySpell=S.Frostbolt},{id=S.IceLance,type=_AN_S[31],value=_AN_S[33],icon=_AN_S[18],displaySpell=S.IceLance},{id=S.DeepFreeze,type=_AN_S[31],value=_AN_S[34],icon=_AN_S[21],displaySpell=S.DeepFreeze},{id=S.FrostfireBolt,type=_AN_S[31],value=_AN_S[35],icon=_AN_S[22],displaySpell=S.FrostfireBolt},{id=S.FireBlast,type=_AN_S[31],value=_AN_S[36],icon=_AN_S[37],displaySpell=S.FireBlast},{id=S.ConeOfCold,type=_AN_S[31],value=_AN_S[38],icon=_AN_S[19],displaySpell=S.ConeOfCold},{id=S.FrostNova,type=_AN_S[31],value=_AN_S[39],icon=_AN_S[20],displaySpell=S.FrostNova},{id=S.FrozenOrb,type=_AN_S[31],value=_AN_S[40],icon=_AN_S[7],displaySpell=S.FrozenOrb},{id=S.IcyVeins,type=_AN_S[31],value=_AN_S[41],icon=_AN_S[42],displaySpell=S.IcyVeins},{id=S.ColdSnap,type=_AN_S[31],value=_AN_S[43],icon=_AN_S[44],displaySpell=S.ColdSnap},{id=S.MirrorImage,type=_AN_S[31],value=_AN_S[45],icon=_AN_S[46],displaySpell=S.MirrorImage},{id=S.CommonBurst,type=_AN_S[31],value=_AN_S[47],macroBuilder=BuildCommonBurstMacro,icon=S.IcyVeins,displaySpell=S.IcyVeins},{id=S.Blizzard,type=_AN_S[31],value=_AN_S[30],icon=_AN_S[48],displaySpell=S.Blizzard},{id=S.BlizzardBurst,type=_AN_S[31],value=_AN_S[49],macroBuilder=BuildBlizzardBurstMacro,icon=_AN_S[48],displaySpell=S.Blizzard},{id=S.ArcaneExplosion,type=_AN_S[31],value=_AN_S[50],icon=_AN_S[51],displaySpell=S.ArcaneExplosion},{id=S.Counterspell,type=_AN_S[31],value=_AN_S[52],icon=_AN_S[53],displaySpell=S.Counterspell},{id=S.WaterElemental,type=_AN_S[31],value=_AN_S[54],icon=_AN_S[55],displaySpell=S.WaterElemental},{id=S.MoltenArmor,type=_AN_S[56],value=_AN_S[57],icon=_AN_S[57],displaySpell=S.MoltenArmor},{id=ITEM.ManaSapphire,type=_AN_S[31],value=_AN_S[58],icon=_AN_S[59],displaySpell=ITEM.ManaSapphire},{id=S.AutoAttack,type=_AN_S[31],value=_AN_S[29],icon=S.AutoAttack,displaySpell=S.AutoAttack},}
local
function EvaluateFrostMage(cfg,D)
local castWindow=D:GetSpellQueueWindow()
local inCombat=UnitAffectingCombat(_AN_S[1])
local isMoving=(GetUnitSpeed and GetUnitSpeed(_AN_S[1])or 0)>0
local isBoss=D:IsBoss(_AN_S[27])
local isBossFight=D:IsBossFight()
local isInRaid=IsInRaid and IsInRaid()or false
local aoeAllowed=D:IsAOEEnabled()
local manaPct=D:GetPowerPercent(_AN_S[1],0)
local targetTTD=D:GetTTD()
local targetHP=D:GetHPPercent(_AN_S[27])
local petReady=IsMounted()or(UnitExists("pet")and not UnitIsDead("pet"))
local _,maxRange=D:GetRange(_AN_S[27])maxRange=maxRange or 28
local aoeBossCount8=D:GetAOECount(8,true)
local aoeCount10=D:GetAOECount(10,false)
local castingRem=D:GetRemainingCastTime(_AN_S[1])
local isCastingNow=(castingRem>0)
if D:HasMagicReflect(_AN_S[27])then return S.AutoAttack end
local frostboltCastSec=D:GetSpellCastTime(_AN_S[17],2.0)
local
function CanSafelyCast(castSec)
return(not isMoving)and(not D:ShouldStopCast(castSec))end
if not inCombat or not UnitExists(_AN_S[27])or not UnitCanAttack(_AN_S[1],_AN_S[27])or UnitIsDead(_AN_S[27])then if CanSafelyCast(frostboltCastSec)then return S.Frostbolt end
return S.AutoAttack end
local iceLanceCD=D:GetSpellCD(_AN_S[18])
local deepFreezeCD=D:GetSpellCD(S.DeepFreeze)
local fireBlastCD=D:GetSpellCD(S.FireBlast)
local coneOfColdCD=D:GetSpellCD(S.ConeOfCold)
local frostNovaCD=D:GetSpellCD(S.FrostNova)
local frozenOrbCD=hasFrozenOrb and D:GetSpellCD(S.FrozenOrb)or 999
local icyVeinsCD=D:GetSpellCD(S.IcyVeins)
local coldSnapCD=D:GetSpellCD(S.ColdSnap)
local mirrorImageCD=D:GetSpellCD(S.MirrorImage)
local waterElemCD=D:GetSpellCD(S.WaterElemental)
local moltenArmorCD=D:GetSpellCD(S.MoltenArmor)
local counterspellCD=D:GetSpellCD(S.Counterspell)
local fofStacks,_=CheckFingersOfFrostStacks(D)
local brainFreezeRem=CheckBrainFreeze(D)
local moltenArmorRem=CheckSelfBuff(D,BUFF.MoltenArmor,_AN_S[57])
local icyVeinsRem=CheckSelfBuff(D,BUFF.IcyVeins,_AN_S[42])
local hasGemSpBuff=(CheckSelfBuff(D,BUFF.SerpentCoilBuff,_AN_S[60])>0)or(CheckSelfBuff(D,BUFF.T7GemBuff,_AN_S[61])>0)
local hasLustNow=(CheckSelfBuff(D,BUFF.Bloodlust,_AN_S[62])>0)or(CheckSelfBuff(D,BUFF.Heroism,_AN_S[63])>0)
local exhaustionRem=D:GetPlayerDebuff(DEBUFF.Exhaustion)
local satedRem=D:GetPlayerDebuff(DEBUFF.Sated)
local targetFrozen=IsTargetFrozen(D)
if isCastingNow then if fofStacks==1 then fbCastHadOneFoF=true elseif fofStacks>=2 or fofStacks==0 then fbCastHadOneFoF=false end end
local justFinishedFB2=(GetTime()-lastFrostboltEndAt)<=0.45
local protect21Combo=(fofStacks==1 and isCastingNow)or justFinishedFB2
local blockFor21=protect21Combo or(fofStacks==1)
local holdCoCForDF=(fofStacks>=1 and deepFreezeCD<=castWindow)
local manaGemCount=D:GetItemCount(ITEM.ManaSapphire)
local manaGemCD=(manaGemCount>0)and D:GetItemCD(ITEM.ManaSapphire)or 999
if cfg.autoCounterspell==true and counterspellCD<=castWindow then local canInt=D:GetInterruptible(_AN_S[27],0.25)
if canInt then return S.Counterspell end end
local meleeAoeRange=(talentArcticReach>=1)and 10 or 8
if protect21Combo then if deepFreezeCD<=castWindow and(fofStacks>=1 or targetFrozen)then return S.DeepFreeze end
if brainFreezeRem>0 then return S.FrostfireBolt end
if iceLanceCD<=castWindow and maxRange>=15 and talentChangqiang>=1 and frostboltCastSec>=1.20 then return S.IceLance end
if aoeAllowed and maxRange<=meleeAoeRange and frostboltCastSec>=1.00 then if coneOfColdCD<=castWindow and not holdCoCForDF then return S.ConeOfCold end
if frostNovaCD<=castWindow and not holdCoCForDF then return S.FrostNova end end end
if fofStacks>=1 and deepFreezeCD<=castWindow and(frostboltCastSec<1.00 or aoeBossCount8>=2)then return S.DeepFreeze end
if targetTTD>0 and targetTTD<2.2 then if deepFreezeCD<=castWindow and(fofStacks>=1 or targetFrozen)then return S.DeepFreeze end
if brainFreezeRem>0 then return S.FrostfireBolt end
if fireBlastCD<=castWindow and maxRange<=20 then return S.FireBlast end
if iceLanceCD<=castWindow and(fofStacks>=1 or targetFrozen)then return S.IceLance end end
if not blockFor21 then if not petReady and waterElemCD<=castWindow then return S.WaterElemental end
if moltenArmorRem<=0 and moltenArmorCD<=castWindow then return S.MoltenArmor end end
if not blockFor21 and targetHP>0 then local allowBurstTarget=isBossFight
if D:IsBurstItemEnabled(_AN_S[64])and icyVeinsCD<=castWindow and icyVeinsRem<=0 and allowBurstTarget and((frostboltCastSec/1.2)>=1.0 or targetTTD<22)then return S.IcyVeins end
if allowBurstTarget and D:HasAnyCommonBurstReady()and(icyVeinsRem>0 or icyVeinsCD>0 or targetTTD<25)then return S.CommonBurst end
if D:IsBurstItemEnabled(_AN_S[65])and mirrorImageCD<=castWindow and allowBurstTarget and(hasLustNow or exhaustionRem>0 or satedRem>0 or icyVeinsRem>0)then return S.MirrorImage end
if D:IsBurstItemEnabled(_AN_S[66])and coldSnapCD<=castWindow and allowBurstTarget and icyVeinsCD>0 and deepFreezeCD>10.0 then return S.ColdSnap end end
if not blockFor21 and manaGemCD<=0 then local burstGem=(hasT7TwoPiece or hasSerpentBraid)and(not hasGemSpBuff)and isBossFight and manaPct<98 and(icyVeinsRem>0 or icyVeinsCD>0)
local regenGem=(manaPct<=65)
if burstGem or regenGem then return ITEM.ManaSapphire end end
if aoeAllowed and hasFrozenOrb and frozenOrbCD<=castWindow and not blockFor21 then if aoeCount10>=2 or(isBossFight and maxRange<=15)then return S.FrozenOrb end end
if fofStacks==0 then if brainFreezeRem>0 then return S.FrostfireBolt end elseif brainFreezeRem>0 and brainFreezeRem<=frostboltCastSec+0.5 then return S.FrostfireBolt end
if isMoving then if deepFreezeCD<=castWindow and(fofStacks>=1 or targetFrozen)then return S.DeepFreeze end
if brainFreezeRem>0 then return S.FrostfireBolt end
if protect21Combo and aoeAllowed and maxRange<=meleeAoeRange then if coneOfColdCD<=castWindow and not holdCoCForDF then return S.ConeOfCold end
if frostNovaCD<=castWindow and not holdCoCForDF then return S.FrostNova end end
if fireBlastCD<=castWindow and maxRange<=20 then return S.FireBlast end
if iceLanceCD<=castWindow then return S.IceLance end
return S.AutoAttack end
if D:ShouldStopCast(frostboltCastSec)then if deepFreezeCD<=castWindow and(fofStacks>=1 or targetFrozen)then return S.DeepFreeze elseif brainFreezeRem>0 then return S.FrostfireBolt elseif fireBlastCD<=castWindow and maxRange<=20 then return S.FireBlast elseif iceLanceCD<=castWindow then return S.IceLance end
return S.AutoAttack end
return S.Frostbolt end
local
function EvaluateFrostMageAOE(cfg,D)
if D:HasMagicReflect(_AN_S[27])then return S.AutoAttack end
local castWindow=D:GetSpellQueueWindow()
local isMoving=(GetUnitSpeed and GetUnitSpeed(_AN_S[1])or 0)>0
local _,maxRange=D:GetRange(_AN_S[27])maxRange=maxRange or 28
local aoeCount10=D:GetAOECount(10,false)
local icyVeinsCD=D:GetSpellCD(S.IcyVeins)
local icyVeinsRem=CheckSelfBuff(D,BUFF.IcyVeins,_AN_S[42])
local frozenOrbCD=hasFrozenOrb and D:GetSpellCD(S.FrozenOrb)or 999
local coneOfColdCD=D:GetSpellCD(S.ConeOfCold)
local frostNovaCD=D:GetSpellCD(S.FrostNova)
local fofStacks=CheckFingersOfFrostStacks(D)
local deepFreezeCD=D:GetSpellCD(S.DeepFreeze)
local brainFreezeRem=CheckBrainFreeze(D)
if D:IsBurstItemEnabled(_AN_S[64])and icyVeinsCD<=castWindow and icyVeinsRem<=0 then return S.IcyVeins end
if D:HasAnyCommonBurstReady()then return S.CommonBurst end
if hasFrozenOrb and frozenOrbCD<=castWindow then return S.FrozenOrb end
if maxRange<=10 or aoeCount10>=2 then if coneOfColdCD<=castWindow then return S.ConeOfCold end
if frostNovaCD<=castWindow and aoeCount10>=3 then return S.FrostNova end end
if isMoving or D:ShouldStopCast(2.0)then if aoeCount10>=2 then return S.ArcaneExplosion end
if deepFreezeCD<=castWindow and fofStacks>=1 then return S.DeepFreeze end
if brainFreezeRem>0 then return S.FrostfireBolt end
return S.IceLance end
return(D:IsBurstEnabled()or D:GetSelectedPotion()~=nil)and S.BlizzardBurst or S.Blizzard end AN:RegisterAPL({id=_AN_S[67],name=_AN_S[68],class=_AN_S[2],author=_AN_S[69],desc=_AN_S[70],burstSkills={{key=_AN_S[64],label=_AN_S[42],spellID=S.IcyVeins},{key=_AN_S[66],label=_AN_S[44],spellID=S.ColdSnap},{key=_AN_S[65],label=_AN_S[71],spellID=S.MirrorImage},},options={{key=_AN_S[72],label=_AN_S[73],default=false},},actions=FrostActions,aoeDefaultID=S.Blizzard,OnInit=function(_,driver)RefreshMageSnapshot(driver)end,OnDebug=function(D)
local fof=CheckFingersOfFrostStacks(D)
local _,maxR=D:GetRange(_AN_S[27])AN:Print(string.format(_AN_S[74],fof,CheckBrainFreeze(D),D:GetRemainingCastTime(_AN_S[1]),D:GetSpellCastTime(_AN_S[17],2.0),tostring(maxR),talentChangqiang or 0,talentArcticReach or 0))end,Evaluate=EvaluateFrostMage,EvaluateAOE=EvaluateFrostMageAOE,})
