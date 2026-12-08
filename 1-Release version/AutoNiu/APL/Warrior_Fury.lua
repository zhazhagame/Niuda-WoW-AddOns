local _,ns=...
local _AN_S=(function(t,k)local r,c,g={},string.char,table.concat for i=1,#t do local a,o=t[i],{} for j=1,#a do o[j]=c((a[j]-k-j*13)%256) end r[i]=g(o) end return r end)({{50,59,61,98,91,117},{25,16,46,59,63,82,98},{167,142,95,208,119,184,245,205,192,28,217,9},{169,84,153,206,128,171,246,160,180,29,197,225},{168,80,108,206,134,150},{169,111,144,209,121,137,246,157,188,28,212,13},{168,80,108,207,121,170},{168,80,108,207,123,143},{166,140,106,207,168,140,245,175,176,28,215,255},{168,80,108,207,121,170,246,157,188,28,212,13},{168,82,102,210,160,138,245,205,192,28,217,9},{8,65,61,86,91},{18,27,29,66,59,85,111,111,111,126,137,159,189,175,193,216,211,225,248,254,10},{18,27,29,66,59,85,111,113,107,131,137,159,178,202,205,213,214,224,0,254},{3,18,48,50,76,72,111,113,107,131,137,159,178,202,191,215,225,244,252,24,9,27,33,59,65,76,88},{17,61,33,95,91,113,132},{8,20,29,59},{8,20,29,59,85,80,85,96,114,120,146,154,161},{54,48,78,80,91,119},{167,94,116,206,178,133,246,166,189,28,203,12},{241,66,80,74,104,119,113,145,158,152,167,188},{241,66,80,74,104,119,113,145,158,152,167,188,104,154,219,230,5,19,204,159,115,142,196,167,155,235,205,172,20,191,7},{47,48,63,91,101},{241,66,80,74,104,119,113,145,158,152,167,188,104,154,219,230,5,19,204,158,93,111,200,142,122},{167,102,120,209,151,131},{241,66,80,74,104,119,113,145,158,152,167,188,104,154,219,230,5,19,204,159,93,94,201,144,136,237,170,202},{168,102,103,210,153,145,246,179,211},{241,66,80,74,104,119,113,145,158,152,167,188,104,154,219,230,5,19,204,218,174,94,145,210,133,142,250,170,193,32,207,16,108,158,223,234,9,23,208,162,97,115,204,146,126},{241,66,80,74,104,119,113,145,158,152,167,188,104,154,219,230,5,19,204,218,174,94,145,210,133,142,250,170,193,32,207,16,108,158,223,234,9,23,208,163,97,98,205,148,140,241,174,206},{241,66,80,74,104,119,113,145,158,152,167,188,104,154,219,230,5,19,204,218,175,116,154,210,132,143,250,183,215,69,119,184,195,226,240,169,123,58,76,165,107,87},{241,66,80,74,104,119,113,145,158,152,167,188,104,154,219,230,5,19,204,218,175,116,154,210,132,143,250,183,215,69,119,184,195,226,240,169,124,58,59,166,109,101,202,135,167},{241,66,80,74,104,119,113,145,158,152,167,188,104,154,219,230,5,19,204,160,82,110,197,116,181},{169,91,119,206,125,190},{241,66,80,74,104,119,113,145,158,152,167,188,104,154,219,230,5,19,204,218,174,94,145,210,133,142,250,170,193,32,207,16,108,158,223,234,9,23,208,164,86,114,201,120,185},{241,66,80,74,104,119,113,145,158,152,167,188,104,154,219,230,5,19,204,218,175,116,154,210,132,143,250,183,215,69,119,184,195,226,240,169,125,47,75,162,81,146},{241,66,80,74,104,119,113,145,158,152,167,188,104,154,219,230,5,19,204,159,92,124,198,138,122},{168,101,133,207,147,131},{241,66,80,74,104,119,113,145,158,152,167,188,104,154,219,230,5,19,204,218,174,94,145,210,133,142,250,170,193,32,207,16,108,158,223,234,9,23,208,163,96,128,202,142,126},{241,66,80,74,104,119,113,145,158,152,167,188,104,154,219,230,5,19,204,218,175,116,154,210,132,143,250,183,215,69,119,184,195,226,240,169,124,57,89,163,103,87},{241,66,80,74,104,119,113,145,158,152,167,188,104,154,219,230,5,19,204,218,174,94,145,210,133,142,250,170,193,32,207,16},{170,90,141,206,129,138,246,166,189,28,203,12},{241,66,80,74,104,119,113,145,158,152,167,188,104,154,219,230,5,19,204,218,175,116,154,210,132,143,250,183,215},{171,112,150,206,128,139,246,179,211},{241,66,80,74,104,119,113,145,158,152,167,188,104,154,219,230,5,19,204,157,127,107,200,112,150,239,211,222,19,194,3},{166,136,116,209,121,159,248,220,231,28,203,12},{53,63,65,85,98},{170,90,141,206,129,138,246,167,191,29,210,8},{168,124,151,205,176,164,244,214,181,29,200,16},{241,50,61,92,106,35,246,202,229,27,254,242,66,36,3,107,22,94},{241,66,80,74,104,119,113,145,158,152,167,188,104,154,219,230,5,19,204,162,120,84,200,123,183},{171,129,93,209,132,192},{170,112,92,207,118,170,247,168,172,29,222,5},{169,90,94,207,144,183,244,214,181,29,196,227},{241,66,80,74,104,119,113,145,158,152,167,188,104,154,219,230,5,19,204,160,102,135,199,129,172,237,168,220,19,194,3},{169,111,144,208,138,181,246,177,229,28,203,12},{169,113,106,209,153,133,246,167,191,29,210,8},{168,90,143,206,125,190},{168,87,116,207,140,154,246,157,188,28,212,13},{169,90,94,207,144,183,245,196,233,29,196,210},{169,91,119,206,125,190,255,217,171},{167,89,119,210,125,146,247,194,199,30,234,224},{167,139,150,207,139,139,245,167,197,32,203,224,69,16,21,108,56,46},{38,52,61,93,94,90,121,144,146},{52,52,63,84,98,104,131,144,152,156,183,196},{53,55,61,93,106,104,130,134,152,158,152,185,208,218,239},{25,16,46,59,63,82,98,124,112,140,150,170},{169,90,94,207,144,183,246,165,194,28,231,252},{169,88,119,206,154,170},{168,130,140,206,147,169,249,164,183,32,215,9,68,2,46,106,23,40,146,85,83,186,107,111,224,161,200,7,182,211,55,17,252,84,9,30,122,96,67,161,130,124,202,145,186,240,175,193,26,224,204,151,76,10,11,118,61,53,242,168,108,135,205,132,147,246,168,196,27,202,11,64,234,248,104,73,43,146,89,113,187,115,109,222,157,175,8,206,186,44,16,225,84,40,67,123,38,110,165,123,87,203,126,186,237,151,165,114,141,144,120,74,247,50,115,84,67,151,120,90,192,112,135,234,175,213,13,191,202,53,242,18,101,63,24,130,57,97,170,90,113,211,131,182,247,170,179,31,207,230,69,244,53,118,80,42,145,59,73,185,154,130,225,186,180,67,113,140,143,119,77,5,44,113,47,48,155,98,90,194,135,173,229,151,162,10,180,195},{35,68,80,88,73,107,127,146,158},{169,139,150,206,166,148,245,167,197,32,203,224,69,16,21,108,56,46,146,80,124,187,103,151,223,145,188,9,207,224,43,213,242,85,4,33,124,57,71,163,74,105,201,129,186,238,152,182},{35,68,80,88,73,120,126,129,143,169},{4,30,47,60,22,234,204,215,15,231,213,113,147,139,93,54,20,134,76,109,173,103,146,211,145,189,252,168,216,32,210,253,74,16,33,108,22,51,151,93,126,190,120,163,228,159,211,10,185,250,47,217,247},{35,68,80,88,70,120,125,138,143,163},{170,86,134,206,128,171,243,157,186,29,207,4,67,242,51,104,18,48,146,66,89,185,118,154,223,196,167,6,183,200,47,240,16,85,28,16,126,82,107,163,103,120}},181)
local AN=ns.AN
if select(2,UnitClass(_AN_S[1]))~=_AN_S[2] then return end
local S={Bloodthirst=23881,Whirlwind=1680,Slam=47475,HeroicStrike=47450,Cleave=47520,Execute=47471,VictoryRush=34428,HeroicThrow=57755,DeathWish=12292,Recklessness=1719,Bloodrage=2687,BerserkerRage=18499,SunderArmor=7386,ShatteringThrow=64382,Pummel=6552,BattleShout=47436,BerserkerStance=2458,AutoAttack=6603,BT_HS=9999821,BT_Cleave=9999822,WW_HS=9999823,WW_Cleave=9999824,Slam_HS=9999825,Slam_Cleave=9999826,Exec_HS=9999827,Exec_Cleave=9999828,CommonBurst=9999829,DeathWishBurst=9999830,}
local BUFF={Bloodsurge=46916,DeathWish=12292,Recklessness=1719,BattleShout=47436,CommandingShout=47440,}
local DEBUFF={SunderArmor=7386,ExposeArmor=8647,ShatteringThrow=64382,}
local FEAR_DEBUFFS={_AN_S[3],_AN_S[4],_AN_S[5],_AN_S[6],_AN_S[7],_AN_S[8],_AN_S[9],_AN_S[10],_AN_S[11],}
local hasImpBersRage=false
local
function RefreshFurySnapshot(D)
if not D then return end hasImpBersRage=(D:GetTalentRank(2,16)>0)or(D:GetTalentRank(2,15)>0)end
local stateTracker=CreateFrame(_AN_S[12])stateTracker:RegisterEvent(_AN_S[13])stateTracker:RegisterEvent(_AN_S[14])stateTracker:RegisterEvent(_AN_S[15])stateTracker:SetScript(_AN_S[16],function()
if AN.Driver then RefreshFurySnapshot(AN.Driver)end end)
local
function IsFeared(D)
if C_LossOfControl and C_LossOfControl.GetActiveLossOfControlDataCount then local cnt=C_LossOfControl.GetActiveLossOfControlDataCount()or 0
for i=1,cnt do local data=C_LossOfControl.GetActiveLossOfControlData(i)
if data and(data.locType==_AN_S[17] or data.locType==_AN_S[18])then return true end end end
for _,name in ipairs(FEAR_DEBUFFS)do if D:GetPlayerDebuff(name)>0 then return true end end
return false end
local
function GetSunderState(D)
if D:GetDebuff(_AN_S[19],DEBUFF.ExposeArmor,false)>=2.0 then return false,false end
if D:GetDebuff(_AN_S[19],_AN_S[20],false)>=2.0 then return false,false end
local rem,stacks=D:GetDebuff(_AN_S[19],DEBUFF.SunderArmor,false)
local needRefresh=(stacks>0 and rem<5.0)
local needStack=(stacks<5)
return needRefresh,needStack end
local
function BuildCommonBurstMacro(D)
local prefix=D:BuildBurstPrefix()
if prefix==""then return _AN_S[21] end
return prefix.._AN_S[21] end
local
function BuildDeathWishBurstMacro(D)
local prefix=D:BuildBurstPrefix()
return prefix.._AN_S[22] end
local FuryActions={{id=S.Bloodthirst,type=_AN_S[23],value=_AN_S[24],icon=_AN_S[25],displaySpell=S.Bloodthirst},{id=S.Whirlwind,type=_AN_S[23],value=_AN_S[26],icon=_AN_S[27],displaySpell=S.Whirlwind},{id=S.BT_HS,type=_AN_S[23],value=_AN_S[28],icon=_AN_S[25],displaySpell=S.Bloodthirst},{id=S.WW_HS,type=_AN_S[23],value=_AN_S[29],icon=_AN_S[27],displaySpell=S.Whirlwind},{id=S.BT_Cleave,type=_AN_S[23],value=_AN_S[30],icon=_AN_S[25],displaySpell=S.Bloodthirst},{id=S.WW_Cleave,type=_AN_S[23],value=_AN_S[31],icon=_AN_S[27],displaySpell=S.Whirlwind},{id=S.Slam,type=_AN_S[23],value=_AN_S[32],icon=_AN_S[33],displaySpell=S.Slam},{id=S.Slam_HS,type=_AN_S[23],value=_AN_S[34],icon=_AN_S[33],displaySpell=S.Slam},{id=S.Slam_Cleave,type=_AN_S[23],value=_AN_S[35],icon=_AN_S[33],displaySpell=S.Slam},{id=S.Execute,type=_AN_S[23],value=_AN_S[36],icon=_AN_S[37],displaySpell=S.Execute},{id=S.Exec_HS,type=_AN_S[23],value=_AN_S[38],icon=_AN_S[37],displaySpell=S.Execute},{id=S.Exec_Cleave,type=_AN_S[23],value=_AN_S[39],icon=_AN_S[37],displaySpell=S.Execute},{id=S.HeroicStrike,type=_AN_S[23],value=_AN_S[40],icon=_AN_S[41],displaySpell=S.HeroicStrike},{id=S.Cleave,type=_AN_S[23],value=_AN_S[42],icon=_AN_S[43],displaySpell=S.Cleave},{id=S.VictoryRush,type=_AN_S[23],value=_AN_S[44],icon=_AN_S[45],displaySpell=S.VictoryRush},{id=S.HeroicThrow,type=_AN_S[46],value=_AN_S[47],icon=_AN_S[47],displaySpell=S.HeroicThrow},{id=S.DeathWish,type=_AN_S[23],value=_AN_S[22],icon=_AN_S[48],displaySpell=S.DeathWish},{id=S.DeathWishBurst,type=_AN_S[23],value=_AN_S[49],macroBuilder=BuildDeathWishBurstMacro,icon=_AN_S[48],displaySpell=S.DeathWish},{id=S.Recklessness,type=_AN_S[23],value=_AN_S[50],icon=_AN_S[51],displaySpell=S.Recklessness},{id=S.Bloodrage,type=_AN_S[46],value=_AN_S[52],icon=_AN_S[52],displaySpell=S.Bloodrage},{id=S.BerserkerRage,type=_AN_S[46],value=_AN_S[53],icon=_AN_S[53],displaySpell=S.BerserkerRage},{id=S.SunderArmor,type=_AN_S[23],value=_AN_S[54],icon=_AN_S[55],displaySpell=S.SunderArmor},{id=S.ShatteringThrow,type=_AN_S[46],value=_AN_S[56],icon=_AN_S[56],displaySpell=S.ShatteringThrow},{id=S.Pummel,type=_AN_S[46],value=_AN_S[57],icon=_AN_S[57],displaySpell=S.Pummel},{id=S.BattleShout,type=_AN_S[46],value=_AN_S[58],icon=_AN_S[58],displaySpell=S.BattleShout},{id=S.BerserkerStance,type=_AN_S[46],value=_AN_S[59],icon=_AN_S[59],displaySpell=S.BerserkerStance},{id=S.CommonBurst,type=_AN_S[23],value=_AN_S[21],macroBuilder=BuildCommonBurstMacro,icon=S.DeathWish,displaySpell=S.DeathWish},{id=S.AutoAttack,type=_AN_S[23],value=_AN_S[21],icon=S.AutoAttack,displaySpell=S.AutoAttack},}
local
function EvaluateFuryWarrior(cfg,D)
local castWindow=D:GetSpellQueueWindow()
local inCombat=UnitAffectingCombat(_AN_S[1])
local isBoss=D:IsBoss(_AN_S[19])
local isBossFight=D:IsBossFight()
local isInRaid=IsInRaid and IsInRaid()or false
local targetHP=D:GetHPPercent(_AN_S[19])
local targetTTD=D:GetTTD()
local aoeAllowed=D:IsAOEEnabled()
local rage=UnitPower(_AN_S[1],1)or 0
local stance=GetShapeshiftForm and GetShapeshiftForm()or 3
local _,maxRange=D:GetRange(_AN_S[19])
local inMelee=D:IsSpellInRange(S.Bloodthirst,_AN_S[19])or(maxRange~=nil and maxRange<=8)
local aoeCount8=D:GetAOECount(8,false)
if not inCombat then if inMelee and rage>=20 then return S.Bloodthirst end
return S.AutoAttack end
if stance~=3 then return S.BerserkerStance end
local bsProcRem=D:GetPlayerBuff(BUFF.Bloodsurge,true)
if bsProcRem==0 then bsProcRem=D:GetPlayerBuff(_AN_S[60],true)end
local dwRem=D:GetPlayerBuff(BUFF.DeathWish,true)
if dwRem==0 then dwRem=D:GetPlayerBuff(_AN_S[48],true)end
local bsShoutRem=D:GetPlayerBuff(BUFF.BattleShout,false)
local csShoutRem=D:GetPlayerBuff(BUFF.CommandingShout,false)
local hasMight=(D:GetPlayerBuff(_AN_S[61],false)>0)or(D:GetPlayerBuff(_AN_S[62],false)>0)
local shatRem=D:GetDebuff(_AN_S[19],DEBUFF.ShatteringThrow,false)
local btCD=D:GetSpellCD(S.Bloodthirst)
local wwCD=D:GetSpellCD(S.Whirlwind)
local dwCD=D:GetSpellCD(S.DeathWish)
local reckCD=D:GetSpellCD(S.Recklessness)
local bloodrageCD=D:GetSpellCD(S.Bloodrage)
local bersRageCD=D:GetSpellCD(S.BerserkerRage)
local pummelCD=D:GetSpellCD(S.Pummel)
local shatCD=D:GetSpellCD(S.ShatteringThrow)
local htCD=D:GetSpellCD(S.HeroicThrow)
local useCleave=aoeAllowed and(aoeCount8>=2)
local wantDump=(rage>=50)or(rage>=40 and btCD>1.5 and wwCD>1.5)
local
function WithDump(baseID,hsID,clvID)
if not wantDump then return baseID end
return useCleave and clvID or hsID end
if bersRageCD<=castWindow and(IsFeared(D)or(hasImpBersRage and rage<=65))then return S.BerserkerRage end
if cfg.autoPummel==true and pummelCD<=castWindow and rage>=10 and inMelee then if D:GetInterruptible(_AN_S[19],0.25)then return S.Pummel end end
if bloodrageCD<=castWindow and rage<=45 and(btCD<1.5 or wwCD<1.5)then return S.Bloodrage end
local allowBurst=isBossFight
if inMelee and allowBurst then local dwEnabled=D:IsBurstItemEnabled(_AN_S[63])and D:IsPlayerSpell(S.DeathWish)
if dwEnabled and dwCD<=castWindow and dwRem<=0 and rage>=10 then return(D:IsBurstEnabled()or D:GetSelectedPotion()~=nil)and S.DeathWishBurst or S.DeathWish end
if D:IsBurstItemEnabled(_AN_S[64])and reckCD<=castWindow and(dwRem>0 or(not dwEnabled)or dwCD>25 or targetTTD<25)then return S.Recklessness end
if D:HasAnyCommonBurstReady()and(dwRem>0 or(not dwEnabled)or dwCD>20 or targetTTD<25)then return S.CommonBurst end end
if D:IsBurstItemEnabled(_AN_S[65])and allowBurst and shatCD<=castWindow and shatRem<=0 and rage>=25 and btCD>=1.5 and wwCD>=1.5 and D:IsSpellUsable(S.ShatteringThrow)and(not D:ShouldStopCast(1.5))then return S.ShatteringThrow end
if cfg.autoShout~=false and rage>=10 and(not hasMight)and bsShoutRem<5.0 and csShoutRem<=0 then return S.BattleShout end
local needSunderRefresh,needSunderStack=false,false
if cfg.autoSunder==true and isBoss and inMelee and targetTTD>10 then needSunderRefresh,needSunderStack=GetSunderState(D)
if needSunderRefresh and rage>=15 then return S.SunderArmor end end
if inMelee then if useCleave then if wwCD<=castWindow and rage>=25 then return WithDump(S.Whirlwind,S.WW_HS,S.WW_Cleave)end
if btCD<=castWindow and rage>=((wwCD<2.0)and 35 or 20)then return WithDump(S.Bloodthirst,S.BT_HS,S.BT_Cleave)end else if btCD<=castWindow and rage>=20 then return WithDump(S.Bloodthirst,S.BT_HS,S.BT_Cleave)end
if wwCD<=castWindow and rage>=25 then return WithDump(S.Whirlwind,S.WW_HS,S.WW_Cleave)end end end
if inMelee and bsProcRem>0.25 and rage>=15 then if(btCD>=1.2 and wwCD>=1.2)or bsProcRem<1.5 then return WithDump(S.Slam,S.Slam_HS,S.Slam_Cleave)end end
if needSunderStack and rage>=15 and btCD>=1.5 and wwCD>=1.5 then return S.SunderArmor end
if inMelee and targetHP<20 and bsProcRem<=0.25 and btCD>=1.5 and wwCD>=1.5 then local execRage=(targetTTD>0 and targetTTD<3.0)and 45 or 60
if rage>=execRage then return WithDump(S.Execute,S.Exec_HS,S.Exec_Cleave)end end
if inMelee and btCD>=1.5 and wwCD>=1.5 and D:IsSpellUsable(S.VictoryRush)then return S.VictoryRush end
if htCD<=castWindow and((not inMelee)or(btCD>=1.5 and wwCD>=1.5))and(maxRange==nil or maxRange<=30)then return S.HeroicThrow end
if inMelee and wantDump then return useCleave and S.Cleave or S.HeroicStrike end
return S.AutoAttack end
local
function EvaluateFuryWarriorAOE(cfg,D)
local castWindow=D:GetSpellQueueWindow()
local rage=UnitPower(_AN_S[1],1)or 0
local stance=GetShapeshiftForm and GetShapeshiftForm()or 3
local aoeCount8=D:GetAOECount(8,false)
local targetHP=D:GetHPPercent(_AN_S[19])
if stance~=3 then return S.BerserkerStance end
if D:GetSpellCD(S.Bloodrage)<=castWindow and rage<=45 then return S.Bloodrage end
local dwRem=D:GetPlayerBuff(BUFF.DeathWish,true)
local bsProcRem=D:GetPlayerBuff(BUFF.Bloodsurge,true)
if bsProcRem==0 then bsProcRem=D:GetPlayerBuff(_AN_S[60],true)end
local btCD=D:GetSpellCD(S.Bloodthirst)
local wwCD=D:GetSpellCD(S.Whirlwind)
if D:IsBurstItemEnabled(_AN_S[63])and D:GetSpellCD(S.DeathWish)<=castWindow and dwRem<=0 and rage>=10 then return S.DeathWish end
if D:IsBurstItemEnabled(_AN_S[64])and D:GetSpellCD(S.Recklessness)<=castWindow and dwRem>0 then return S.Recklessness end
if D:HasAnyCommonBurstReady()then return S.CommonBurst end
local useCleave=true
local wantDump=(rage>=45)
local
function WithAOEDump(baseID,hsID,clvID)
if not wantDump then return baseID end
return useCleave and clvID or hsID end
if wwCD<=castWindow and rage>=25 then return WithAOEDump(S.Whirlwind,S.WW_HS,S.WW_Cleave)end
if btCD<=castWindow and rage>=((wwCD<2.0)and 35 or 20)then return WithAOEDump(S.Bloodthirst,S.BT_HS,S.BT_Cleave)end
if bsProcRem>0.25 and wwCD>=1.2 and btCD>=1.0 and rage>=35 then return WithAOEDump(S.Slam,S.Slam_HS,S.Slam_Cleave)end
if aoeCount8==2 and targetHP<20 and bsProcRem<=0.25 and wwCD>=1.5 and btCD>=1.5 and rage>=70 then return WithAOEDump(S.Execute,S.Exec_HS,S.Exec_Cleave)end
if wantDump then return useCleave and S.Cleave or S.HeroicStrike end
return S.AutoAttack end AN:RegisterAPL({id=_AN_S[66],name=_AN_S[67],class=_AN_S[2],specTab=2,defaultAOE=true,author=_AN_S[68],desc=_AN_S[69],burstSkills={{key=_AN_S[63],label=_AN_S[48],spellID=S.DeathWish},{key=_AN_S[64],label=_AN_S[51],spellID=S.Recklessness},{key=_AN_S[65],label=_AN_S[56],spellID=S.ShatteringThrow},},options={{key=_AN_S[70],label=_AN_S[71],default=true},{key=_AN_S[72],label=_AN_S[73],default=false},{key=_AN_S[74],label=_AN_S[75],default=false},},actions=FuryActions,aoeDefaultID=S.WW_Cleave,OnInit=function(_,driver)RefreshFurySnapshot(driver)end,Evaluate=EvaluateFuryWarrior,EvaluateAOE=EvaluateFuryWarriorAOE,})
