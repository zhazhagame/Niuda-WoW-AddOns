local _,ns=...
local _AN_S=(function(t,k)local r,c,g={},string.char,table.concat for i=1,#t do local a,o=t[i],{} for j=1,#a do o[j]=c((a[j]-k-j*13)%256) end r[i]=g(o) end return r end)({{59,68,70,107,100,126},{34,25,55,68,72,91,107},{176,151,104,217,128,193,254,214,201,37,226,18},{178,93,162,215,137,180,255,169,189,38,206,234},{177,89,117,215,143,159},{178,120,153,218,130,146,255,166,197,37,221,22},{177,89,117,216,130,179},{177,89,117,216,132,152},{175,149,115,216,177,149,254,184,185,37,224,8},{177,89,117,216,130,179,255,166,197,37,221,22},{177,91,111,219,169,147,254,214,201,37,226,18},{17,74,70,95,100},{27,36,38,75,68,94,120,120,120,135,146,168,198,184,202,225,220,234,1,7,19},{27,36,38,75,68,94,120,120,120,135,146,168,198,185,207,207,221,244,250,6},{27,36,38,75,68,94,120,107,132,149,150,170,180,185,207,226,250,235,253,3,29,35,46,58},{14,39,50,52,64,96,120,114,130,135,172,159,189,185,207,226,250,253,3,8,24,40,61,59,85,85,97},{26,70,42,104,100,122,141},{30,40,42,62,75,107,92,103,134,148,172,173,188,183,196,211,238,251},{176,96,142,215,135,143,2,201,193,38,231,14},{17,29,38,68},{17,29,38,68,94,89,94,105,123,129,155,163,170},{63,57,87,89,100,128},{176,103,125,215,187,142,255,175,198,37,212,21},{250,75,89,83,113,128,122,154,167,161,176,197},{250,59,70,101,115,44,254,174,220,37,213,221,80,23,15,116,53,92,191,241,66,80,74,104,119,113,145,158,152,167,188},{56,57,72,100,110},{250,75,89,83,113,128,122,154,167,161,176,197,113,163,228,239,14,28,213,170,86,144,207,163,190,246,166,189,28,203,12},{179,95,153,216,172,199,255,175,198,37,212,21},{250,75,89,83,113,128,122,154,167,161,176,197,113,163,228,239,14,28,213,167,93,103,206,126,185},{176,102,112,215,135,194},{250,75,89,83,113,128,122,154,167,161,176,197,113,163,228,239,14,28,213,227,183,103,154,219,142,151,3,179,202,41,216,25,117,167,232,243,18,32,217,174,90,148,211,167,194,250,170,193,32,207,16},{250,75,89,83,113,128,122,154,167,161,176,197,113,163,228,239,14,28,213,227,183,103,154,219,142,151,3,179,202,41,216,25,117,167,232,243,18,32,217,171,97,107,210,130,189},{250,75,89,83,113,128,122,154,167,161,176,197,113,163,228,239,14,28,213,227,184,125,163,219,141,152,3,192,224,78,128,193,204,235,249,178,135,51,109,172,128,155,211,131,154,249,168,233},{250,75,89,83,113,128,122,154,167,161,176,197,113,163,228,239,14,28,213,227,184,125,163,219,141,152,3,192,224,78,128,193,204,235,249,178,132,58,68,171,91,150},{250,75,89,83,113,128,122,154,167,161,176,197,113,163,228,239,14,28,213,168,97,113,209,153,133},{177,106,122,218,162,142},{250,75,89,83,113,128,122,154,167,161,176,197,113,163,228,239,14,28,213,227,183,103,154,219,142,151,3,179,202,41,216,25,117,167,232,243,18,32,217,172,101,117,213,157,137},{250,75,89,83,113,128,122,154,167,161,176,197,113,163,228,239,14,28,213,227,184,125,163,219,141,152,3,192,224,78,128,193,204,235,249,178,133,62,78,174,118,98},{250,75,89,83,113,128,122,154,167,161,176,197,113,163,228,239,14,28,213,168,101,133,207,147,131},{177,110,142,216,156,140},{250,75,89,83,113,128,122,154,167,161,176,197,113,163,228,239,14,28,213,227,183,103,154,219,142,151,3,179,202,41,216,25,117,167,232,243,18,32,217,172,105,137,211,151,135},{250,75,89,83,113,128,122,154,167,161,176,197,113,163,228,239,14,28,213,227,184,125,163,219,141,152,3,192,224,78,128,193,204,235,249,178,133,66,98,172,112,96},{250,75,89,83,113,128,122,154,167,161,176,197,113,163,228,239,14,28,213,169,91,119,206,125,190},{178,100,128,215,134,199},{250,75,89,83,113,128,122,154,167,161,176,197,113,163,228,239,14,28,213,227,183,103,154,219,142,151,3,179,202,41,216,25,117,167,232,243,18,32,217,173,95,123,210,129,194},{250,75,89,83,113,128,122,154,167,161,176,197,113,163,228,239,14,28,213,227,184,125,163,219,141,152,3,192,224,78,128,193,204,235,249,178,134,56,84,171,90,155},{250,75,89,83,113,128,122,154,167,161,176,197,113,163,228,239,14,28,213,167,87,133,206,126,134,249,192,184,29,222,5},{250,59,70,101,115,44,254,174,220,37,213,221,80,23,15,116,53,92},{250,75,89,83,113,128,122,154,167,161,176,197,113,163,228,239,14,28,213,168,119,134,207,127,174,246,177,229,28,203,12},{177,128,143,216,136,183,255,186,238,37,212,21},{250,75,89,83,113,128,122,154,167,161,176,197,113,163,228,239,14,28,213,227,183,103,154,219,142,151,3,179,202,41,216,25},{179,99,150,215,138,147,255,175,198,37,212,21},{250,75,89,83,113,128,122,154,167,161,176,197,113,163,228,239,14,28,213,227,184,125,163,219,141,152,3,192,224},{180,121,159,215,137,148,255,188,220},{250,75,89,83,113,128,122,154,167,161,176,197,113,163,228,239,14,28,213,171,106,147,210,146,137,244,213,170,28,203,12},{180,115,156,219,155,146,253,222,179,37,212,21},{62,72,74,94,107},{179,99,150,215,138,147,255,176,200,38,219,17},{250,75,89,83,113,128,122,154,167,161,176,197,113,163,228,239,14,28,213,166,136,116,209,121,159,248,220,231,28,203,12},{175,145,125,218,130,168,1,229,240,37,212,21},{250,59,70,101,115,44,0,177,181,38,231,14,76,27,64,116,27,41,191,241,50,61,92,106,35,249,207,171,31,210,14},{180,138,102,218,141,201},{178,122,115,218,162,142,255,176,200,38,219,17},{250,75,89,83,113,128,122,154,167,161,176,197,113,163,228,239,14,28,213,169,111,144,208,138,181,246,177,229,28,203,12},{178,120,153,217,147,190,255,186,238,37,212,21},{177,96,125,216,149,163,255,166,197,37,221,22},{176,105,162,214,186,176,255,166,197,37,221,22},{178,99,103,216,153,192,253,223,190,38,205,236},{179,121,101,216,127,179,0,177,181,38,231,14},{250,59,70,101,115,44,0,177,181,38,231,14,76,27,64,116,27,41,191,241,50,61,92,106,35,246,168,221,28,203,12},{177,99,152,215,134,199},{177,96,125,216,149,163,254,205,242,38,205,219},{176,98,128,219,134,155,0,203,208,39,243,233},{176,148,159,216,148,148,254,176,206,41,212,233,78,25,30,117,65,55},{45,68,70,86,100,127,141,149,165,173},{61,61,72,93,107,113,140,153,161,165,192,205},{62,79,74,87,111,117,135,141,134,180,191,195,210,217,244},{62,64,70,102,115,113,139,143,161,167,161,194,217,227,248},{34,25,55,68,72,91,107,133,116,146,154,173},{177,133,139,215,152,180,255,174,203,37,240,5},{178,97,128,215,163,179},{177,139,149,215,156,178,2,173,192,41,224,18,77,11,55,115,32,49,155,94,92,194,150,156,232,169,197,16,191,220,64,26,5,94,25,65,133,56,58,230,6,14,37,42,53,70,65,21,219,252,58,255,254,100,12,83,137,57,72,175,101,111,214,134,193,252,221,192,36,219,229,76,255,1,114,34,45,154,85,125,190,104,118,235,193,157,17,196,0,54,249,9,93,14,34,131,51,110,170,96,106,209,129,188,246,160,174,32,239,254,71,247,38,109,36,46,150,87,119,188,131,119,226,146,158,12,188,239,48,227,236,85,255,13,186,142,62,113,178,101,110,35,34,247,188,226,26,204,215,69,1,40,104,31,51,144,109,76,182,140,122,219,133,147,3,228,204,43,4,254,141,187,214,217,193,151,79,118,187,138,153,226,146,193,12,211,203,50,20,10,84,254,13},{44,77,89,97,82,116,136,155,167},{178,148,159,215,175,157,254,176,206,41,212,233,78,25,30,117,65,55,155,89,133,196,112,160,232,154,197,18,216,233,52,222,251,94,13,42,133,66,80,172,83,114,210,138,195,247,161,191},{44,77,89,97,82,129,135,138,152,178},{13,39,56,69,31,243,213,224,24,240,222,122,156,148,102,63,29,143,85,118,182,112,155,220,154,198,5,177,225,41,219,6,83,25,42,117,31,60,160,102,135,199,129,172,237,168,220,19,194,3,56,226,0},{44,77,89,97,79,129,134,147,152,172},{179,95,143,215,137,180,254,174,186,39,216,220,77,14,53,115,66,103,155,66,80,191,105,134,233,155,208,15,190,255,52,222,252,94,14,37,133,66,102,174,130,155,211,151,168}},190)
local AN=ns.AN
if select(2,UnitClass(_AN_S[1]))~=_AN_S[2] then return end
local S={MortalStrike=47486,Overpower=7384,Rend=47465,Execute=47471,Slam=47475,Bladestorm=46924,SweepingStrikes=12328,HeroicStrike=47450,Cleave=47520,ThunderClap=47502,HeroicThrow=57755,VictoryRush=34428,Recklessness=1719,ShatteringThrow=64382,SunderArmor=7386,BattleShout=47436,CommandingShout=47440,BerserkerRage=18499,Bloodrage=2687,Pummel=6552,BattleStance=2457,AutoAttack=6603,MS_HS=9999801,MS_Cleave=9999802,OP_HS=9999803,OP_Cleave=9999804,Exec_HS=9999805,Exec_Cleave=9999806,Rend_HS=9999807,Rend_Cleave=9999808,Slam_HS=9999809,Slam_Cleave=9999810,BladestormBurst=9999811,CommonBurst=9999812,}
local BUFF={TasteForBlood=60503,SuddenDeath=52437,Juggernaut=65156,Destroyer=1283507,SweepingStrikes=12328,Bladestorm=46924,Recklessness=1719,BattleShout=47436,CommandingShout=47440,Bloodlust=2825,Heroism=32182,}
local DEBUFF={Rend=47465,SunderArmor=7386,ExposeArmor=8647,ShatteringThrow=64382,}
local FEAR_DEBUFFS={_AN_S[3],_AN_S[4],_AN_S[5],_AN_S[6],_AN_S[7],_AN_S[8],_AN_S[9],_AN_S[10],_AN_S[11],}
local isDualWield=false
local bladestormUntil=0
local
function RefreshArmsSnapshot(D)
if not D then return end
local ohID=D:GetEquippedItemID(INVSLOT_SECONDARYHAND)
if ohID and GetItemInfoInstant then local _,_,_,_,_,classID=GetItemInfoInstant(ohID)isDualWield=(classID==2)else isDualWield=false end end
local stateTracker=CreateFrame(_AN_S[12])stateTracker:RegisterEvent(_AN_S[13])stateTracker:RegisterEvent(_AN_S[14])stateTracker:RegisterEvent(_AN_S[15])stateTracker:RegisterEvent(_AN_S[16])stateTracker:SetScript(_AN_S[17],function(_,event)
if event==_AN_S[14] then bladestormUntil=0
return elseif event==_AN_S[16] then local _,subEvent,_,srcGUID,_,_,_,_,_,_,_,spellID,spellName=CombatLogGetCurrentEventInfo()
if subEvent==_AN_S[18] and srcGUID==UnitGUID(_AN_S[1])then if spellID==S.Bladestorm or spellName==_AN_S[19] then bladestormUntil=GetTime()+6.0 end end
return end
if AN.Driver then RefreshArmsSnapshot(AN.Driver)end end)
local
function IsFeared(D)
if C_LossOfControl and C_LossOfControl.GetActiveLossOfControlDataCount then local cnt=C_LossOfControl.GetActiveLossOfControlDataCount()or 0
for i=1,cnt do local data=C_LossOfControl.GetActiveLossOfControlData(i)
if data and(data.locType==_AN_S[20] or data.locType==_AN_S[21])then return true end end end
for _,name in ipairs(FEAR_DEBUFFS)do if D:GetPlayerDebuff(name)>0 then return true end end
return false end
local
function NeedsSunderArmor(D)
if D:GetDebuff(_AN_S[22],DEBUFF.ExposeArmor,false)>=2.0 then return false end
if D:GetDebuff(_AN_S[22],_AN_S[23],false)>=2.0 then return false end
local rem,stacks=D:GetDebuff(_AN_S[22],DEBUFF.SunderArmor,false)
return(stacks<5 or rem<5.0)end
local
function BuildCommonBurstMacro(D)
local prefix=D:BuildBurstPrefix()
if prefix==""then return _AN_S[24] end
return prefix.._AN_S[24] end
local
function BuildBladestormBurstMacro(D)
local prefix=D:BuildBurstPrefix()
return prefix.._AN_S[25] end
local ArmsActions={{id=S.MortalStrike,type=_AN_S[26],value=_AN_S[27],icon=_AN_S[28],displaySpell=S.MortalStrike},{id=S.Overpower,type=_AN_S[26],value=_AN_S[29],icon=_AN_S[30],displaySpell=S.Overpower},{id=S.MS_HS,type=_AN_S[26],value=_AN_S[31],icon=_AN_S[28],displaySpell=S.MortalStrike},{id=S.OP_HS,type=_AN_S[26],value=_AN_S[32],icon=_AN_S[30],displaySpell=S.Overpower},{id=S.MS_Cleave,type=_AN_S[26],value=_AN_S[33],icon=_AN_S[28],displaySpell=S.MortalStrike},{id=S.OP_Cleave,type=_AN_S[26],value=_AN_S[34],icon=_AN_S[30],displaySpell=S.Overpower},{id=S.Rend,type=_AN_S[26],value=_AN_S[35],icon=_AN_S[36],displaySpell=S.Rend},{id=S.Rend_HS,type=_AN_S[26],value=_AN_S[37],icon=_AN_S[36],displaySpell=S.Rend},{id=S.Rend_Cleave,type=_AN_S[26],value=_AN_S[38],icon=_AN_S[36],displaySpell=S.Rend},{id=S.Execute,type=_AN_S[26],value=_AN_S[39],icon=_AN_S[40],displaySpell=S.Execute},{id=S.Exec_HS,type=_AN_S[26],value=_AN_S[41],icon=_AN_S[40],displaySpell=S.Execute},{id=S.Exec_Cleave,type=_AN_S[26],value=_AN_S[42],icon=_AN_S[40],displaySpell=S.Execute},{id=S.Slam,type=_AN_S[26],value=_AN_S[43],icon=_AN_S[44],displaySpell=S.Slam},{id=S.Slam_HS,type=_AN_S[26],value=_AN_S[45],icon=_AN_S[44],displaySpell=S.Slam},{id=S.Slam_Cleave,type=_AN_S[26],value=_AN_S[46],icon=_AN_S[44],displaySpell=S.Slam},{id=S.Bladestorm,type=_AN_S[26],value=_AN_S[47],icon=_AN_S[19],displaySpell=S.Bladestorm},{id=S.BladestormBurst,type=_AN_S[26],value=_AN_S[48],macroBuilder=BuildBladestormBurstMacro,icon=_AN_S[19],displaySpell=S.Bladestorm},{id=S.SweepingStrikes,type=_AN_S[26],value=_AN_S[49],icon=_AN_S[50],displaySpell=S.SweepingStrikes},{id=S.HeroicStrike,type=_AN_S[26],value=_AN_S[51],icon=_AN_S[52],displaySpell=S.HeroicStrike},{id=S.Cleave,type=_AN_S[26],value=_AN_S[53],icon=_AN_S[54],displaySpell=S.Cleave},{id=S.ThunderClap,type=_AN_S[26],value=_AN_S[55],icon=_AN_S[56],displaySpell=S.ThunderClap},{id=S.HeroicThrow,type=_AN_S[57],value=_AN_S[58],icon=_AN_S[58],displaySpell=S.HeroicThrow},{id=S.VictoryRush,type=_AN_S[26],value=_AN_S[59],icon=_AN_S[60],displaySpell=S.VictoryRush},{id=S.Recklessness,type=_AN_S[26],value=_AN_S[61],icon=_AN_S[62],displaySpell=S.Recklessness},{id=S.ShatteringThrow,type=_AN_S[57],value=_AN_S[63],icon=_AN_S[63],displaySpell=S.ShatteringThrow},{id=S.SunderArmor,type=_AN_S[26],value=_AN_S[64],icon=_AN_S[65],displaySpell=S.SunderArmor},{id=S.BattleShout,type=_AN_S[57],value=_AN_S[66],icon=_AN_S[66],displaySpell=S.BattleShout},{id=S.CommandingShout,type=_AN_S[57],value=_AN_S[67],icon=_AN_S[67],displaySpell=S.CommandingShout},{id=S.BerserkerRage,type=_AN_S[57],value=_AN_S[68],icon=_AN_S[68],displaySpell=S.BerserkerRage},{id=S.Bloodrage,type=_AN_S[57],value=_AN_S[69],icon=_AN_S[69],displaySpell=S.Bloodrage},{id=S.Pummel,type=_AN_S[26],value=_AN_S[70],icon=_AN_S[71],displaySpell=S.Pummel},{id=S.BattleStance,type=_AN_S[57],value=_AN_S[72],icon=_AN_S[72],displaySpell=S.BattleStance},{id=S.CommonBurst,type=_AN_S[26],value=_AN_S[24],macroBuilder=BuildCommonBurstMacro,icon=S.Recklessness,displaySpell=S.Recklessness},{id=S.AutoAttack,type=_AN_S[26],value=_AN_S[24],icon=S.AutoAttack,displaySpell=S.AutoAttack},}
local
function EvaluateArmsWarrior(cfg,D)
local castWindow=D:GetSpellQueueWindow()
local now=GetTime()
local inCombat=UnitAffectingCombat(_AN_S[1])
local isBoss=D:IsBoss(_AN_S[22])
local isBossFight=D:IsBossFight()
local isInRaid=IsInRaid and IsInRaid()or false
local targetName=UnitName(_AN_S[22])or""
local targetHP=D:GetHPPercent(_AN_S[22])
local targetTTD=D:GetTTD()
local aoeAllowed=D:IsAOEEnabled()
local rage=UnitPower(_AN_S[1],1)or 0
local stance=GetShapeshiftForm and GetShapeshiftForm()or 1
local _,maxRange=D:GetRange(_AN_S[22])
local inMelee=(maxRange==nil or maxRange<=8)
local aoeCount8=D:GetAOECount(8,false)
if D:GetPlayerBuff(BUFF.Bladestorm,true)>0 or now<bladestormUntil then return S.AutoAttack end
if not inCombat then if inMelee and rage>=30 then return S.MortalStrike end
return S.AutoAttack end
local tfbRem=D:GetPlayerBuff(BUFF.TasteForBlood,true)
local sdRem=D:GetPlayerBuff(BUFF.SuddenDeath,true)
local juggRem=D:GetPlayerBuff(BUFF.Juggernaut,true)
local _,destroyerStacks=D:GetPlayerBuff(BUFF.Destroyer,true)destroyerStacks=destroyerStacks or 0
local ssRem=D:GetPlayerBuff(BUFF.SweepingStrikes,true)
local reckRem=D:GetPlayerBuff(BUFF.Recklessness,true)
local hasLust=(D:GetPlayerBuff(BUFF.Bloodlust,false)>0)or(D:GetPlayerBuff(BUFF.Heroism,false)>0)
local bsRem=D:GetPlayerBuff(BUFF.BattleShout,false)
local csRem=D:GetPlayerBuff(BUFF.CommandingShout,false)
local hasMight=(D:GetPlayerBuff(_AN_S[73],false)>0)or(D:GetPlayerBuff(_AN_S[74],false)>0)
local rendRem=D:GetDebuff(_AN_S[22],DEBUFF.Rend,true)
local shatRem=D:GetDebuff(_AN_S[22],DEBUFF.ShatteringThrow,false)
local msCD=D:GetSpellCD(S.MortalStrike)
local opCD=D:GetSpellCD(S.Overpower)
local bsCD=D:GetSpellCD(S.Bladestorm)
local ssCD=D:GetSpellCD(S.SweepingStrikes)
local tcCD=D:GetSpellCD(S.ThunderClap)
local reckCD=D:GetSpellCD(S.Recklessness)
local shatCD=D:GetSpellCD(S.ShatteringThrow)
local bloodrageCD=D:GetSpellCD(S.Bloodrage)
local bersRageCD=D:GetSpellCD(S.BerserkerRage)
local pummelCD=D:GetSpellCD(S.Pummel)
local htCD=D:GetSpellCD(S.HeroicThrow)
local hsThreshold=(isDualWield or hasLust)and 50 or 65
local useCleave=aoeAllowed and(aoeCount8>=3 or(aoeCount8==2 and ssRem<=0))
local wantDump=(useCleave and rage>=(isDualWield and 40 or 45))or((not useCleave)and rage>=hsThreshold)
if bsCD<=1.5 and rage<70 and D:IsBurstItemEnabled(_AN_S[75])then wantDump=false end
local
function WithDump(baseID,hsID,clvID)
if not wantDump then return baseID end
return useCleave and clvID or hsID end
if bersRageCD<=castWindow and IsFeared(D)then return S.BerserkerRage end
if cfg.autoPummel==true and pummelCD<=castWindow and rage>=10 and inMelee then if D:GetInterruptible(_AN_S[22],0.25)then return S.Pummel end end
if bloodrageCD<=castWindow and rage<=50 then return S.Bloodrage end
if stance~=1 then if stance==3 and D:IsBurstItemEnabled(_AN_S[76])and reckCD<=castWindow and isBossFight then return S.Recklessness end
return S.BattleStance end
if cfg.autoShout~=false and rage>=10 then if(not hasMight)and bsRem<5.0 and csRem<=0 then return S.BattleShout end end
if cfg.autoSunder==true and isBoss and inMelee and rage>=15 and NeedsSunderArmor(D)and targetTTD>10 then return S.SunderArmor end
local allowBurst=isBossFight
if inMelee then if aoeAllowed and aoeCount8>=2 and D:IsBurstItemEnabled(_AN_S[77])and ssCD<=castWindow and ssRem<=0 and rage>=30 then return S.SweepingStrikes end
if allowBurst and D:IsBurstItemEnabled(_AN_S[76])and reckCD<=castWindow and reckRem<=0 and targetTTD>10 then return S.Recklessness end
if allowBurst and D:HasAnyCommonBurstReady()and(reckRem>0 or bsCD<=2.0 or targetTTD<25)then return S.CommonBurst end end
if D:IsBurstItemEnabled(_AN_S[78])and allowBurst and shatCD<=castWindow and shatRem<=0 and rage>=25 and targetTTD>12 and D:IsSpellUsable(S.ShatteringThrow)and(not D:ShouldStopCast(1.5))then return S.ShatteringThrow end
if inMelee and rendRem<=0 and targetTTD>6 and rage>=10 then return WithDump(S.Rend,S.Rend_HS,S.Rend_Cleave)end
if inMelee and juggRem>0 and msCD<=castWindow and rage>=30 then return WithDump(S.MortalStrike,S.MS_HS,S.MS_Cleave)end
if inMelee and rage>=15 then if(sdRem>0 and sdRem<=3.0)or(isDualWield and(sdRem>0 or targetHP<=20))then return WithDump(S.Execute,S.Exec_HS,S.Exec_Cleave)end end
if inMelee and tfbRem>0 and destroyerStacks>0 and reckRem<=0 and opCD<=castWindow and rage>=5 then return WithDump(S.Overpower,S.OP_HS,S.OP_Cleave)end
if inMelee and msCD<=castWindow and rage>=30 then return WithDump(S.MortalStrike,S.MS_HS,S.MS_Cleave)end
if inMelee and opCD<=castWindow and rage>=5 and(tfbRem>0 or D:IsSpellUsable(S.Overpower))then if reckRem<=0 or(tfbRem>0 and tfbRem<2.0)then return WithDump(S.Overpower,S.OP_HS,S.OP_Cleave)end end
if inMelee and msCD>1.0 then if sdRem>0 and rage>=20 then return WithDump(S.Execute,S.Exec_HS,S.Exec_Cleave)end
if targetHP<=20 and rage>=40 then return WithDump(S.Execute,S.Exec_HS,S.Exec_Cleave)end end
if inMelee and D:IsBurstItemEnabled(_AN_S[75])and bsCD<=castWindow and rage>=25 and targetTTD>4 then if aoeAllowed and aoeCount8>=2 and(ssRem>0 or ssCD>5.0 or aoeCount8>=5)then return(D:IsBurstEnabled()or D:GetSelectedPotion()~=nil)and S.BladestormBurst or S.Bladestorm elseif allowBurst and msCD>1.0 and rendRem>6.0 and tfbRem<=0 and sdRem<=0 then return(D:IsBurstEnabled()or D:GetSelectedPotion()~=nil)and S.BladestormBurst or S.Bladestorm end end
if aoeAllowed and aoeCount8>=4 and tcCD<=castWindow and rage>=30 then return S.ThunderClap end
if(not isDualWield)and inMelee and msCD>1.0 and rage>=20 and destroyerStacks<3 and(tfbRem<=0 or tfbRem>=2.5)and(not D:ShouldStopCast(0.5))then return WithDump(S.Slam,S.Slam_HS,S.Slam_Cleave)end
if(not inMelee)and htCD<=castWindow and(maxRange==nil or maxRange<=30)then return S.HeroicThrow end
if inMelee and D:IsSpellUsable(S.VictoryRush)then return S.VictoryRush end
if inMelee and wantDump then return useCleave and S.Cleave or S.HeroicStrike end
return S.AutoAttack end
local
function EvaluateArmsWarriorAOE(cfg,D)
local castWindow=D:GetSpellQueueWindow()
local now=GetTime()
local rage=UnitPower(_AN_S[1],1)or 0
local stance=GetShapeshiftForm and GetShapeshiftForm()or 1
local aoeCount8=D:GetAOECount(8,false)
local targetTTD=D:GetTTD()
local ssRem=D:GetPlayerBuff(BUFF.SweepingStrikes,true)
local tfbRem=D:GetPlayerBuff(BUFF.TasteForBlood,true)
local rendRem=D:GetDebuff(_AN_S[22],DEBUFF.Rend,true)
if D:GetPlayerBuff(BUFF.Bladestorm,true)>0 or now<bladestormUntil then return S.AutoAttack end
if stance~=1 then return S.BattleStance end
if D:GetSpellCD(S.Bloodrage)<=castWindow and rage<=50 then return S.Bloodrage end
if D:IsBurstItemEnabled(_AN_S[77])and D:GetSpellCD(S.SweepingStrikes)<=castWindow and ssRem<=0 and rage>=30 then return S.SweepingStrikes end
if D:IsBurstItemEnabled(_AN_S[75])and D:GetSpellCD(S.Bladestorm)<=castWindow and rage>=25 and targetTTD>4 then return(D:IsBurstEnabled()or D:GetSelectedPotion()~=nil)and S.BladestormBurst or S.Bladestorm end
if aoeCount8>=4 and D:GetSpellCD(S.ThunderClap)<=castWindow and rage>=25 then return S.ThunderClap end
local useCleave=(ssRem<=0 or aoeCount8==0 or aoeCount8>=3)
local dumpOK=(rage>=40)
if rendRem<=0 and targetTTD>8 and rage>=25 then return dumpOK and(useCleave and S.Rend_Cleave or S.Rend_HS)or S.Rend end
if D:GetSpellCD(S.MortalStrike)<=castWindow and rage>=40 then return dumpOK and(useCleave and S.MS_Cleave or S.MS_HS)or S.MortalStrike end
if tfbRem>0 and D:GetSpellCD(S.Overpower)<=castWindow and rage>=20 then return dumpOK and(useCleave and S.OP_Cleave or S.OP_HS)or S.Overpower end
if dumpOK then return useCleave and S.Cleave or S.HeroicStrike end
return S.AutoAttack end AN:RegisterAPL({id=_AN_S[79],name=_AN_S[80],class=_AN_S[2],specTab=1,defaultAOE=true,author=_AN_S[81],desc=_AN_S[82],burstSkills={{key=_AN_S[75],label=_AN_S[19],spellID=S.Bladestorm},{key=_AN_S[77],label=_AN_S[50],spellID=S.SweepingStrikes},{key=_AN_S[76],label=_AN_S[62],spellID=S.Recklessness},{key=_AN_S[78],label=_AN_S[63],spellID=S.ShatteringThrow},},options={{key=_AN_S[83],label=_AN_S[84],default=true},{key=_AN_S[85],label=_AN_S[86],default=false},{key=_AN_S[87],label=_AN_S[88],default=false},},actions=ArmsActions,aoeDefaultID=S.Bladestorm,OnInit=function(_,driver)RefreshArmsSnapshot(driver)end,Evaluate=EvaluateArmsWarrior,EvaluateAOE=EvaluateArmsWarriorAOE,})
