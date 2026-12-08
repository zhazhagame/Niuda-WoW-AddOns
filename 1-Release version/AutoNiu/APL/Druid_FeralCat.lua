local _,ns=...
local _AN_S=(function(t,k)local r,c,g={},string.char,table.concat for i=1,#t do local a,o=t[i],{} for j=1,#a do o[j]=c((a[j]-k-j*13)%256) end r[i]=g(o) end return r end)({{228,237,239,20,13,39},{184,211,227,228,236},{92,36,16,127,100,89,177,139,100,209,167,188,255,217,179},{92,36,16,127,100,89,177,139,100,208,124,141,255,217,179},{89,9,41,127,100,89},{89,10,64,131,75,55},{90,23,42,129,54,85},{93,8,27,127,100,89},{91,40,31,132,66,59,167,89,124,207,119,172},{89,56,52,131,47,55},{89,16,65,131,47,55},{89,34,34,131,103,95,166,136,104,207,140,178},{186,243,239,8,13},{196,205,207,244,237,7,33,33,33,48,59,81,111,97,115,138,133,147,170,176,188},{196,205,207,244,237,7,33,33,33,48,59,81,111,98,120,120,134,157,163,175},{196,205,207,244,237,7,33,20,45,62,63,83,93,98,120,139,163,148,166,172,198,204,215,227},{196,205,207,244,237,7,33,35,29,59,61,72,100,124,109,127,133,159,165,176,188},{201,202,237,224,250,7,17,33,59,54,59,86,99,94,113,124},{183,208,219,221,233,9,33,27,43,48,85,72,102,98,120,139,163,166,172,177,193,209,230,228,254,254,10},{195,239,211,17,13,35,54},{231,245,0,4,22,28},{92,4,26,128,56,67},{232,226,0,2,13,41},{199,209,211,231,244,20,5,16,47,61,85,86,101,96,109,124,151,164},{163,244,2,252,26,41,35,67,80,74,89,110},{163,228,239,14,28,213,168,119,134,207,127,174,255,217,178,31,245,10,77,39,1,143,193,18,32,26,56,71,65,97,110,104,119,140},{225,226,241,13,23},{163,244,2,252,26,41,35,67,80,74,89,110,26,76,141,152,183,197,126,83,27,7,118,91,80,168,130,91,200,158,179,246,208,170},{163,244,2,252,26,41,35,67,80,74,89,110,26,76,141,152,183,197,126,81,10,26,121,65,58},{90,19,35,130,74,67},{163,244,2,252,26,41,35,67,80,74,89,110,26,76,141,152,183,197,126,81,14,33,120,45,76},{163,244,2,252,26,41,35,67,80,74,89,110,26,76,141,152,183,197,126,80,1,55,122,66,46},{163,244,2,252,26,41,35,67,80,74,89,110,26,76,141,152,183,197,126,84,255,19,122,58,90,158,88,89,197,128,168},{93,8,28,131,67,99,167,97,98,206,137,177},{163,244,2,252,26,41,35,67,80,74,89,110,26,76,141,152,183,197,126,80,255,59,121,43,71,159,88,104,197,127,166},{89,8,68,130,52,80,168,97,113,206,136,175},{163,228,239,14,28,213,169,91,119,209,143,145,244,214,181,29,196,227,104,154,235,249,243,17,32,26,58,71,65,80,101},{91,13,41,131,65,67,166,136,103,207,118,149},{163,228,239,14,28,213,169,90,94,207,144,183,26,76,157,171,165,195,210,204,236,249,243,2,23},{91,12,16,129,66,105},{163,228,239,14,28,213,169,129,154,208,119,184,244,214,181,30,197,252,77,39,0,110,25,45,146,57,109,194,156,118,4,54,135,149,143,173,188,182,214,227,221,236,1},{91,51,76,130,41,106,166,136,103,208,119,174,255,217,178,32,203,223,68,235,31,116,78,40},{163,244,2,252,26,41,35,67,80,74,89,110,26,76,141,152,183,197,126,81,32,47,120,40,87,168,130,91,200,158,179,246,208,170},{90,41,56,129,49,96,177,139,100,209,167,188,255,217,179},{163,228,239,14,28,213,171,86,106,207,118,170,245,163,220,32,216,220,126,152,152,109,67,88,182,232,41,52,83,97,26,240,155,175,20,187,239,58,232,33,101,29,33,146,108,69,178,136,157,224,186,148,34,84,165,179,173,203,218,212,244,1,251,10,31},{163,228,239,14,28,213,168,119,134,207,127,174,255,217,178,31,245,10,77,39,1},{231,241,243,7,20},{91,13,28,131,89,110,167,140,126,207,118,132},{218,230,0,252,20,248,42,48,78,80,91},{232,226,0,2,13,41,54,48,78,80,91,119},{232,234,245,0,26,40,8,68,78,98},{214,230,0,14,13,39,45},{184,211,227,228,236,20,8,20,46,42,66,98,83,94,126},{93,8,28,129,40,92,167,141,147,210,168,132,244,217,180},{91,10,41,128,76,92},{90,52,62,128,69,91,171,86,105,210,137,187,246,180,224,28,201,218,68,7,5,108,30,74,145,119,125,194,156,135,223,145,188,7,174,188,48,216,31,88,3,24,124,84,80,162,86,109,199,113,127,240,170,171,23,210,250,61,30,1,101,22,76,143,87,67,183,111,129,218,181,191,255,169,183,43,218,223,82,250,65,119,52,104,158,120,103,200,132,171,236,200,202,21,238,0,55,225,239,98,20,48,138,72,74,174,133,156,217,186,154,254,175,179,36,229,12,72,242,0,114,70,73,156,93,111,192,113,153,234,162,180,16,188,236,52,230,17,91,30,46,134,42,55,172,116,96,207,180,169,245,159,173,29,254,230,69,30,24,167,213,240,243,219,177,105,144,214,135,139,252,189,228,35,242,1,74,250,41,110,24,39},{93,8,28,129,40,92,167,85,142,210,138,142},{91,13,57,128,102,108,170,126,102,207,140,176,255,217,196,31,199,14,71,242,7,194,183,3,204,53,230,185,120,140,55,44,120,65,170,91,45,231,232,84,15,55,211,200,222,238,48,74,4,109,30,240,161,215,26,226,206,150,139,161,177,243,13,199,48,225,180,113,132,219,144,175,89,78,100,116,182,208,138,243,164,121,65,45,156,129,118,28,17,39,55,121,147,77,182,103,60,235,240,99,11,82,223,212,234,250,60,86,16,121,42,254,175,179,36,229,12,162,151,173,189,255,25}},103)
local AN=ns.AN
if select(2,UnitClass(_AN_S[1]))~=_AN_S[2] then return end
local S={Shred=48572,MangleCat=48566,Rake=48574,Rip=49800,SavageRoar=52610,FerociousBite=48577,TigersFury=50213,Berserk=50334,FaerieFireFeral=16857,SwipeCat=62078,FeralChargeCat=49376,CatForm=768,AutoAttack=6603,CommonBurst=9999931,SwipeBurst=9999932,}
local BUFF={SavageRoar=52610,TigersFury=50213,Berserk=50334,OmenOfClarity=16870,IdolCryingMoon=71175,CatForm=768,}
local DEBUFF={Rip=49800,Rake=48574,}
local MANGLE_DEBUFFS={48566,33983,48564,33987,46854,46855,46856,46857,_AN_S[3],_AN_S[4],_AN_S[5],}
local BLEED_DEBUFFS={49800,48574,48568,48672,48676,1284409,47465,413763,_AN_S[6],_AN_S[7],_AN_S[8],}
local NO_BACK_TARGETS={[_AN_S[9]]=true,[_AN_S[10]]=true,[_AN_S[11]]=true,[_AN_S[12]]=true,}
local T10_ITEMS={[51140]=true,[51141]=true,[51142]=true,[51143]=true,[51144]=true,[50824]=true,[50825]=true,[50826]=true,[50827]=true,[50828]=true,[51295]=true,[51296]=true,[51297]=true,[51298]=true,[51299]=true,}
local hasT10TwoPiece=false
local frontErrGUID=nil
local frontErrUntil=0
local lostRakeAt=0
local lastCastSpell=nil
local
function RefreshCatSnapshot(D)
if not D then return end
local cnt=0
for slot=1,18 do local itemID=D:GetEquippedItemID(slot)
if itemID and T10_ITEMS[itemID]then cnt=cnt+1 end end hasT10TwoPiece=(cnt>=2)end
local stateTracker=CreateFrame(_AN_S[13])stateTracker:RegisterEvent(_AN_S[14])stateTracker:RegisterEvent(_AN_S[15])stateTracker:RegisterEvent(_AN_S[16])stateTracker:RegisterEvent(_AN_S[17])stateTracker:RegisterEvent(_AN_S[18])stateTracker:RegisterEvent(_AN_S[19])stateTracker:SetScript(_AN_S[20],function(_,event,_,msg)
if event==_AN_S[15] or event==_AN_S[17] then frontErrGUID=nil frontErrUntil=0 lostRakeAt=0
if event==_AN_S[15] then lastCastSpell=nil end
return elseif event==_AN_S[18] then if type(msg)==_AN_S[21] and string.find(msg,_AN_S[22],1,true)then frontErrGUID=UnitGUID(_AN_S[23])frontErrUntil=GetTime()+1.2 end
return elseif event==_AN_S[19] then local _,subEvent,_,srcGUID,_,_,_,_,_,_,_,spellID,spellName=CombatLogGetCurrentEventInfo()
if subEvent==_AN_S[24] and srcGUID==UnitGUID(_AN_S[1])then lastCastSpell=spellID or spellName end
return end
if AN.Driver then RefreshCatSnapshot(AN.Driver)end end)
local
function GetSharedMangleRem(D)
local best=0
for _,key in ipairs(MANGLE_DEBUFFS)do local r=D:GetDebuff(_AN_S[23],key,false)
if r>best then best=r end end
return best end
local
function IsTargetBleeding(D)
for _,key in ipairs(BLEED_DEBUFFS)do if D:GetDebuff(_AN_S[23],key,false)>0 then return true end end
return false end
local
function BuildCommonBurstMacro(D)
local prefix=D:BuildBurstPrefix()
if prefix==""then return _AN_S[25] end
return prefix.._AN_S[25] end
local
function BuildSwipeBurstMacro(D)
local prefix=D:BuildBurstPrefix()
return prefix.._AN_S[26] end
local CatActions={{id=S.MangleCat,type=_AN_S[27],value=_AN_S[28],icon=_AN_S[3],displaySpell=S.MangleCat},{id=S.Shred,type=_AN_S[27],value=_AN_S[29],icon=_AN_S[30],displaySpell=S.Shred},{id=S.Rake,type=_AN_S[27],value=_AN_S[31],icon=_AN_S[7],displaySpell=S.Rake},{id=S.Rip,type=_AN_S[27],value=_AN_S[32],icon=_AN_S[6],displaySpell=S.Rip},{id=S.SavageRoar,type=_AN_S[27],value=_AN_S[33],icon=_AN_S[34],displaySpell=S.SavageRoar},{id=S.FerociousBite,type=_AN_S[27],value=_AN_S[35],icon=_AN_S[36],displaySpell=S.FerociousBite},{id=S.TigersFury,type=_AN_S[27],value=_AN_S[37],icon=_AN_S[38],displaySpell=S.TigersFury},{id=S.Berserk,type=_AN_S[27],value=_AN_S[39],icon=_AN_S[40],displaySpell=S.Berserk},{id=S.FaerieFireFeral,type=_AN_S[27],value=_AN_S[41],icon=_AN_S[42],displaySpell=S.FaerieFireFeral},{id=S.SwipeCat,type=_AN_S[27],value=_AN_S[43],icon=_AN_S[44],displaySpell=S.SwipeCat},{id=S.FeralChargeCat,type=_AN_S[27],value=_AN_S[45],icon=S.FeralChargeCat,displaySpell=S.FeralChargeCat},{id=S.SwipeBurst,type=_AN_S[27],value=_AN_S[46],macroBuilder=BuildSwipeBurstMacro,icon=_AN_S[44],displaySpell=S.SwipeCat},{id=S.CatForm,type=_AN_S[47],value=_AN_S[48],icon=_AN_S[48],displaySpell=S.CatForm},{id=S.CommonBurst,type=_AN_S[27],value=_AN_S[25],macroBuilder=BuildCommonBurstMacro,icon=S.Berserk,displaySpell=S.Berserk},{id=S.AutoAttack,type=_AN_S[27],value=_AN_S[25],icon=S.AutoAttack,displaySpell=S.AutoAttack},}
local
function EvaluateFeralCat(cfg,D)
local castWindow=D:GetSpellQueueWindow()
local now=GetTime()
local inCombat=UnitAffectingCombat(_AN_S[1])
local isBossFight=D:IsBossFight()
local isInRaid=IsInRaid and IsInRaid()or false
local isInGroup=(IsInGroup and IsInGroup())or isInRaid
local targetName=UnitName(_AN_S[23])or""
local targetGUID=UnitGUID(_AN_S[23])
local targetTTD=D:GetTTD()
local inCatForm=(GetShapeshiftFormID and GetShapeshiftFormID()==1)or(D:GetPlayerBuff(BUFF.CatForm,false)>0)or(D:GetPlayerBuff(_AN_S[48],false)>0)
if not inCombat then if inCatForm then if D:IsBurstItemEnabled(_AN_S[49])and D:IsPlayerSpell(S.FeralChargeCat)and D:GetSpellCD(S.FeralChargeCat)<=castWindow and D:IsSpellUsable(S.FeralChargeCat)and D:IsSpellInRange(S.FeralChargeCat,_AN_S[23])then return S.FeralChargeCat end
local ooc=D:GetPlayerBuff(BUFF.OmenOfClarity,true)
if ooc<=0 and D:GetSpellCD(S.FaerieFireFeral)<=castWindow then return S.FaerieFireFeral end
return S.MangleCat end
return S.AutoAttack end
if not inCatForm then return S.CatForm end
local gcd=D:GetGCD()
local energy=UnitPower(_AN_S[1],3)or 0
local effEnergy=math.min(100,energy+math.ceil(gcd*10))
local cp=GetComboPoints(_AN_S[1],_AN_S[23])or 0
local _,maxRange=D:GetRange(_AN_S[23])
local inMelee=D:IsSpellInRange(S.MangleCat,_AN_S[23])or(maxRange~=nil and maxRange<=8)
local aoeAllowed=D:IsAOEEnabled()
local aoeCount8=aoeAllowed and D:GetAOECount(8,false)or 1
local roarRem=math.max(0,D:GetPlayerBuff(BUFF.SavageRoar,true)-gcd)
local furyRem=math.max(0,D:GetPlayerBuff(BUFF.TigersFury,true)-gcd)
local berserkRem=math.max(0,D:GetPlayerBuff(BUFF.Berserk,true)-gcd)
local oocRem=D:GetPlayerBuff(BUFF.OmenOfClarity,true)
local idolMoonRem=D:GetPlayerBuff(BUFF.IdolCryingMoon,true)
local mangleRem=math.max(0,GetSharedMangleRem(D)-gcd)
local ripRem=math.max(0,D:GetDebuff(_AN_S[23],DEBUFF.Rip,true)-gcd)
local rakeRem=math.max(0,D:GetDebuff(_AN_S[23],DEBUFF.Rake,true)-gcd)
local isBleeding=IsTargetBleeding(D)
if rakeRem>0 then lostRakeAt=0 elseif lostRakeAt==0 then lostRakeAt=now end
local lostRakeDur=(lostRakeAt>0)and(now-lostRakeAt)or 0
local furyCD=D:GetSpellCD(S.TigersFury)
local berserkCD=D:GetSpellCD(S.Berserk)
local fffCD=D:GetSpellCD(S.FaerieFireFeral)
local soloTanking=(not isInGroup)and UnitIsUnit(_AN_S[50],_AN_S[1])
local cannotBack=NO_BACK_TARGETS[targetName]or(frontErrGUID==targetGUID and now<frontErrUntil)or soloTanking
local shredOrMangle=cannotBack and S.MangleCat or S.Shred
if(not inMelee)and D:IsBurstItemEnabled(_AN_S[49])and D:IsPlayerSpell(S.FeralChargeCat)and D:GetSpellCD(S.FeralChargeCat)<=castWindow and D:IsSpellUsable(S.FeralChargeCat)and D:IsSpellInRange(S.FeralChargeCat,_AN_S[23])then return S.FeralChargeCat end
local allowBurst=isBossFight
if inMelee then local tfEnergyGate=(fffCD<1.0)and math.max(10,20-fffCD*10)or 30
if D:IsBurstItemEnabled(_AN_S[51])and furyCD<=castWindow and berserkRem<=0 and oocRem<=0 and energy<tfEnergyGate then return S.TigersFury end
local tfEnabled=D:IsBurstItemEnabled(_AN_S[51])
if D:IsBurstItemEnabled(_AN_S[52])and allowBurst and berserkCD<=castWindow and roarRem>5.0 and(furyRem>0 or(not tfEnabled)or(furyCD>15 and targetTTD<=25))then return S.Berserk end
if allowBurst and roarRem>2.0 and D:HasAnyCommonBurstReady()and(berserkRem>0 or furyRem>0 or targetTTD<25)then return S.CommonBurst end end
if cp>=1 and roarRem<=2.0 and targetTTD>6 then return S.SavageRoar end
if aoeAllowed and aoeCount8>=3 and inMelee then if fffCD<=castWindow and oocRem<=0 and berserkRem<=0 and energy<=55 then return S.FaerieFireFeral end
if roarRem<=0 and cp==0 and oocRem<=0 and energy>=35 then return S.Rake end
local swipeCost=(berserkRem>0)and 23 or 45
if oocRem>0 or energy>=swipeCost then return S.SwipeCat end
return S.AutoAttack end
if inMelee and(mangleRem<=1.5 or(mangleRem<(5-cp)and mangleRem<ripRem+castWindow))then return S.MangleCat end
if inMelee and cp>=5 and ripRem<=0 and mangleRem>0 and roarRem>0 and targetTTD>=10 then return S.Rip end
if cp>=1 and ripRem>0 and roarRem>0 and targetTTD>10 then if ripRem<=(5*cp-16)and roarRem<=(ripRem+4.0)then return S.SavageRoar end end
local shredNow=false
if inMelee then if(cp>=5 and targetTTD>0 and targetTTD<10)or(cp>=4 and targetTTD>0 and targetTTD<3)then return S.FerociousBite end
if cp>=5 and mangleRem>0 and isBleeding and furyCD<28 then if berserkRem>0 and ripRem>=8.0 and roarRem>=6.0 then if(oocRem>0 and effEnergy<7)or(oocRem<=0 and effEnergy<28)then return S.FerociousBite else shredNow=true end elseif berserkRem<=0 and ripRem>=12.0 and roarRem>=10.0 then local biteMaxE=(rakeRem>0)and 60 or 55
if(oocRem>0 and effEnergy<25)or(oocRem<=0 and effEnergy>20 and effEnergy<biteMaxE)then return S.FerociousBite elseif effEnergy>=biteMaxE then shredNow=true end end end end
if fffCD<=castWindow and oocRem<=0 and(not shredNow)and lastCastSpell~=S.TigersFury then if(not inMelee)or(berserkRem<=0 and effEnergy<=84 and(cp<5 or ripRem>gcd))or(berserkRem>0 and effEnergy<=20)then return S.FaerieFireFeral end end
if inMelee and rakeRem<=0 and targetTTD>9 and mangleRem>0 and(roarRem>0 or cp==0)then if oocRem<=0 or(not isBleeding)or lostRakeDur>=2.0 or(idolMoonRem>0 and idolMoonRem<=9.0)then return S.Rake end end
if inMelee then if oocRem>0 or shredNow or(cp==0 and roarRem<=0 and rakeRem>0)then return shredOrMangle end
if berserkRem>0 and(cp<5 or effEnergy>=27)then return shredOrMangle end
if cp>=5 then if ripRem>0 and ripRem<=4.0 and oocRem<=0 then if effEnergy>=85 then return shredOrMangle end else local capThreshold=hasT10TwoPiece and 72 or(57+math.ceil(math.min(2,furyCD,fffCD)*15))
if effEnergy>=capThreshold then return shredOrMangle end end else local poolThreshold=42+math.ceil(math.min(2,furyCD,fffCD,(ripRem>0 and ripRem or 2))*15)
if effEnergy>=poolThreshold then return shredOrMangle end end end
return S.AutoAttack end
local
function EvaluateFeralCatAOE(cfg,D)
local castWindow=D:GetSpellQueueWindow()
local inCatForm=(GetShapeshiftFormID and GetShapeshiftFormID()==1)or(D:GetPlayerBuff(BUFF.CatForm,false)>0)or(D:GetPlayerBuff(_AN_S[48],false)>0)
if not inCatForm then return S.CatForm end
local energy=UnitPower(_AN_S[1],3)or 0
local cp=GetComboPoints(_AN_S[1],_AN_S[23])or 0
local targetTTD=D:GetTTD()
local roarRem=D:GetPlayerBuff(BUFF.SavageRoar,true)
local furyRem=D:GetPlayerBuff(BUFF.TigersFury,true)
local berserkRem=D:GetPlayerBuff(BUFF.Berserk,true)
local oocRem=D:GetPlayerBuff(BUFF.OmenOfClarity,true)
if D:IsBurstItemEnabled(_AN_S[51])and D:GetSpellCD(S.TigersFury)<=castWindow and berserkRem<=0 and oocRem<=0 and energy<30 then return S.TigersFury end
if D:IsBurstItemEnabled(_AN_S[52])and D:GetSpellCD(S.Berserk)<=castWindow and furyRem>0 and roarRem>5.0 then return S.Berserk end
if cp>=1 then if roarRem<=1.5 then return S.SavageRoar end
if targetTTD>0 and targetTTD<4.0 and((9+5*cp)-roarRem)>=10 then return S.SavageRoar end end
if D:GetSpellCD(S.FaerieFireFeral)<=castWindow and oocRem<=0 and berserkRem<=0 and energy<=55 then return S.FaerieFireFeral end
if roarRem<=0 and cp==0 and oocRem<=0 and energy>=35 then return S.Rake end
local swipeCost=(berserkRem>0)and 23 or 45
if oocRem>0 or energy>=swipeCost then return(D:IsBurstEnabled()or D:GetSelectedPotion()~=nil)and S.SwipeBurst or S.SwipeCat end
return S.AutoAttack end AN:RegisterAPL({id=_AN_S[53],name=_AN_S[54],class=_AN_S[2],specTab=2,defaultAOE=false,author=_AN_S[55],desc=_AN_S[56],burstSkills={{key=_AN_S[51],label=_AN_S[38],spellID=S.TigersFury},{key=_AN_S[52],label=_AN_S[40],spellID=S.Berserk},{key=_AN_S[49],label=_AN_S[57],spellID=S.FeralChargeCat},},options={},actions=CatActions,aoeDefaultID=S.SwipeCat,OnInit=function(_,driver)RefreshCatSnapshot(driver)end,OnDebug=function(D)AN:Print(string.format(_AN_S[58],UnitPower(_AN_S[1],3)or 0,GetComboPoints(_AN_S[1],_AN_S[23])or 0,D:GetPlayerBuff(BUFF.SavageRoar,true),D:GetDebuff(_AN_S[23],DEBUFF.Rip,true),D:GetDebuff(_AN_S[23],DEBUFF.Rake,true),GetSharedMangleRem(D),D:GetPlayerBuff(BUFF.OmenOfClarity,true),D:GetPlayerBuff(BUFF.Berserk,true)))end,Evaluate=EvaluateFeralCat,EvaluateAOE=EvaluateFeralCatAOE,})
