local _,ns=...
local _AN_S=(function(t,k)local r,c,g={},string.char,table.concat for i=1,#t do local a,o=t[i],{} for j=1,#a do o[j]=c((a[j]-k-j*13)%256) end r[i]=g(o) end return r end)({{224,233,235,16,9,35},{184,210,216,235,233,3},{87,59,46,125,60,80,162,132,99,203,114,145},{89,22,65,128,60,98,163,90,105,202,162,131,241,178,206,34,252,231,65,239,250,104,16,83,145,78,121,184,116,154},{89,24,14,128,93,97,163,123,92,202,121,186},{88,46,52,126,48,91,166,122,137,206,151,180},{87,5,16,126,38,105,167,100,143,206,138,176},{87,8,12,128,43,63,164,75,106,204,115,170},{89,59,35,128,93,97,163,121,96,203,124,163},{89,24,14,128,93,97,163,121,96,203,124,163},{182,239,235,4,9},{192,201,203,240,233,3,29,16,38,57,55,81,85,103,109,146,151,156,172,179,184},{192,201,203,240,233,3,29,16,41,58,59,79,89,94,116,135,159,144,162,168,194,200,211,223},{192,201,203,240,233,3,29,29,29,44,55,77,107,93,111,134,129,143,166,172,184},{192,201,203,240,233,3,29,29,29,44,55,77,107,94,116,116,130,153,159,171},{192,201,203,240,233,3,29,31,25,49,55,77,96,120,123,131,132,142,174,172},{177,192,222,224,250,246,29,31,25,49,55,77,96,120,109,133,143,162,170,198,183,201,207,233,239,250,6},{179,204,215,217,229,5,29,23,39,44,81,68,98,94,116,135,159,162,168,173,189,205,226,224,250,250,6},{191,235,207,13,9,31,50},{195,205,207,227,240,16,1,12,43,57,81,82,97,92,105,120,147,160},{86,44,28,127,63,56,167,93,97,202,122,185},{122,172,250,252,24,18,50,63,57,72,93,31,103,124,149,160,162,174,206,196,126,176,241,252,27,41,226,42,28,89,91,119,132,126,156,158,169,197,138,208,240,238,5,19,31,22,230,184,151,149,223,140,209,7,192,208,45,231,14,121,171,236,247,22,36,221,37,23,84,86,114,127,121,151,153,164,192,133,203,235,233,0,14,26,17,225,180,109,125,218,148,187},{159,224,235,10,24,209,165,86,90,206,121,141,242,153,184,26,193,248,100,150,215,226,1,15,200,155,95,79,194,113,164,232,161,218,14,242,232,91,141,219,221,249,243,19,32,26,41,62,0,72,93,118,129,131,143,175,165},{159,224,235,10,24,209,223,179,95,143,215,137,180,254,214,183,37,212,21},{221,222,237,9,19},{159,224,235,10,24,209,165,115,139,202,141,185,241,201,170,24,199,8},{87,37,61,124,63,107,163,123,92,202,121,186},{159,224,235,10,24,209,167,102,92,206,171,175,241,201,170,24,199,8},{159,224,235,10,24,209,164,122,106,205,141,134,245,171,175,24,200,7},{159,224,235,10,24,209,164,104,88,203,122,173,241,201,170,24,199,8},{86,26,10,125,44,95,163,123,92,202,121,186},{159,224,235,10,24,209,163,112,125,203,142,174,241,201,170,24,199,8},{85,34,47,125,64,96,163,123,92,202,121,186},{159,224,235,10,24,209,163,111,114,206,121,140,241,201,170,24,199,8},{85,33,36,128,43,62,163,123,92,202,121,186},{159,224,235,10,24,209,25,11,59,90,100,114,123,139,131,83,41,230,17,80,12,50,115,42,57,154,114,83,193,130,158,242,204,183,17,191,202,56,224,35,97,30,73,136,68,106},{159,224,235,10,24,209,25,11,59,90,100,114,123,139,131,83,40,254,4,78,0,43,118,74,89,158,103,132},{227,237,239,3,16},{86,26,10,125,44,95,163,92,149,201,173,163},{159,224,235,10,24,209,165,86,90,206,121,141,242,153,184,26,193,248},{159,224,235,10,24,209,164,75,125,206,114,158,241,201,170,24,199,8,100,150,215,226,1,15,200,158,73,93,194,105,157,232,161,217,15,203,232},{86,253,47,128,36,80,163,123,92,202,121,186},{87,9,24,123,94,107,163,88,136,205,160,175},{88,26,58,127,63,56,163,121,96,203,124,163},{159,224,235,10,24,209,25,11,59,90,100,114,123,139,131,83,36,6,11,76,36,5},{84,54,59,124,84,53},{159,224,235,10,24,209,25,11,62,84,85,116,127,118,70,25,221,205,64,239,34,102,62,31,141,60,125},{159,224,235,10,24,209,25,11,62,84,85,116,127,118,70,25,239,223,66,2,251,106,32,36,141,61,124},{159,224,235,10,24,209,223,179,95,143,215,137,180,254,214,183,37,212,21,113,163,241,243,15,9,41,54,48,63,84,22,94,115,140,151,153,165,197,187},{228,222,252,254,9,37},{210,226,253,11,13,18,42,34,74,70,102,103},{226,222,250,0,8,247,39,61,61},{219,230,246,3,231,32,43,56,57,83,86},{214,236,237,12,23},{184,210,216,235,233,3,29,13,29,38,69,83,89,90,121,135,133,159,179},{85,2,71,126,50,60,165,87,102,201,172,185},{87,6,37,124,72,88},{86,48,58,124,65,87,167,82,101,206,133,183,242,176,220,24,197,214,64,3,1,102,19,88,143,67,77,182,104,119,229,191,170,6,197,187,45,10,14,80,40,9,119,38,103,158,85,95,197,158,124,238,207,213,20,197,236,56,226,240,98,38,22,137,56,107,175,135,104,214,133,198,254,187,219,37,233,217,73,243,1,115,73,57,156,92,85,196,122,126,231,151,214,13,238,208,54,243,23,93,37,52,129,43,57,172,90,101,211,123,190,252,185,228,35,223,5,69,38,9,112,70,76,150,72,115,190,146,161,230,175,204,10,189,197,48,232,246,88,21,73,127,58,113,163,77,91,206,127,131,247,162,182,27,194,225,67,234,33,178,118,29,79,160,68,112,195,155,124,234,153,218,91,31,227,211,70,245,40,108,37,94,146,118,108,188,106,117,225,152,167,11,177,209,47,225,12,84,254,12,124,93,69,164,125,119,6,52,79,82,58,16,200,239,49,219,234},{209,242,254,6,233,41,46,55,71,88,91,117,113,109,152,148,176},{85,59,52,126,50,96,162,131,133,205,121,169,241,163,206,22,192,221,65,239,250,104,16,83,145,78,121,184,116,154,217,131,161,12,230,191,45,13,254,81,24,12,120,43,51,158,86,100,207,169,131},{209,242,254,6,244,32,48,46,77,85,91,109,113},{85,59,52,126,50,96,162,131,133,205,121,169,241,163,206,22,192,221,66,24,30,104,26,69,144,100,115,184,129,158,217,131,161,12,230,191,45,13,254,81,24,12,120,43,51,158,86,100,207,169,131},{229,240,239,228,25,29,50,52,43,77,97,115},{85,10,31,123,97,68,163,137,130,204,128,174,243,194,229,25,207,223,61,231,4,102,50,53,145,60,79,180,140,109,219,138,203,0,170,200},{227,232,243,7,229,35,33,44,70,74,73,104,128,129,104,162,183},{84,58,51,125,44,101,161,75,104,204,176,163,242,177,197,23,249,216,64,231,6,100,14,44,142,76,120,183,147,156,222,194,151,2,207,220,42,237,13,79,48,19,119,44,65,157,131,102,197,145,148,240,155,174},{209,242,254,6,250,26,46,48,74},{84,58,24,127,55,78,173,135,96,199,123,163,62,78,75,34,252,214,66,238,30,102,24,67,141,61,73,178,92,121,222,160,192,5,197,190,41,255,230,81,2,41,117,31,61,158,97,113,200,128,151},{214,236,237,12,23,245,45,63,25,83,86,68,132,126,137,168,180,178},{88,4,52,124,46,89,163,122,145,204,118,165,243,155,223,26,219,251,64,7,251,100,14,43,142,82,66,181,100,151,219,179,148,2,177,242,100,128,126,81,39,23,122,58,51,162,88,92,197,117,180,234,148,178},{85,2,71,126,50,60,165,87,102,205,161,137,242,175,211,34,252,231,66,250,17,190,179,201,216,27,231,244,252,101,22,232,190,189,103,92,183,113,218,139,97,32,22,136,101,105,3,248,68,210,171,137,52,157,78,33,247,231,74,10,3,198,187,209,225,35,61,247,96,17,227,176,189,11,206,238,143,157,163,152,174,190,0,199,48,225,179,127,130,222,137,156,95,109,115,104,126,142,208,151,0,177,135,68,111,174,106,144,20,30,121,60,99,113,119,108,130,146,212,155,4,181,137,109,96,175,110,130,45,34,125}},99)
local AN=ns.AN
if select(2,UnitClass(_AN_S[1]))~=_AN_S[2] then return end
local S={SteadyShot=49052,SerpentSting=49001,KillShot=61006,EagleShot=1284199,ArcaneShot=49045,MultiShot=49048,ExplosiveTrap=425777,PorcupineDecoy=1284198,KillCommand=34026,BestialWrath=19574,RapidFire=3045,HuntersMark=53338,AspectDragon=61847,AspectHawk=27044,AspectViper=34074,Volley=58434,FocusKillShot=9061006,FocusSerpent=9049001,AutoShot=75,BestialBurst=9999801,CommonBurst=9999802,}
local BUFF={EagleShot=1284379,AspectDragon=61847,AspectViper=34074,}
local hasEagleShot=false
local hasPorcupine=false
local hasExplosiveTrap=false
local hasBestialWrath=false
local hasAspectDragon=false
local hasAspectHawk=false
local hasLegendaryBow=false
local lastEagleTime=0
local currEagleTime=0
local lastSerpentTime=0
local
function ScanRangedWeapon()
local link=GetInventoryItemLink and GetInventoryItemLink(_AN_S[1],18)or nil hasLegendaryBow=(link~=nil and string.find(link,_AN_S[3],1,true)~=nil)end
local
function GetSpellCDDual(D,spellName,spellID)
local cd=D:GetRawSpellCD(spellName)
if cd>=999 and spellID then cd=D:GetRawSpellCD(spellID)end
return cd end
local
function RefreshBMSnapshot(D)
if not D then return end
local trapName=D:GetSpellName(S.ExplosiveTrap)or _AN_S[4] hasEagleShot=D:IsPlayerSpell(_AN_S[5])or D:IsPlayerSpell(S.EagleShot)hasPorcupine=D:IsPlayerSpell(_AN_S[6])or D:IsPlayerSpell(S.PorcupineDecoy)hasExplosiveTrap=D:IsPlayerSpell(S.ExplosiveTrap)or D:IsPlayerSpell(trapName)or D:IsPlayerSpell(_AN_S[7])hasBestialWrath=D:IsPlayerSpell(_AN_S[8])or D:IsPlayerSpell(S.BestialWrath)hasAspectDragon=D:IsPlayerSpell(_AN_S[9])or D:IsPlayerSpell(S.AspectDragon)hasAspectHawk=D:IsPlayerSpell(_AN_S[10])or D:IsPlayerSpell(S.AspectHawk)ScanRangedWeapon()end
local
function HasLivingPet()
return UnitExists("pet")and(not UnitIsDead("pet"))end
local stateTracker=CreateFrame(_AN_S[11])stateTracker:RegisterEvent(_AN_S[12])stateTracker:RegisterEvent(_AN_S[13])stateTracker:RegisterEvent(_AN_S[14])stateTracker:RegisterEvent(_AN_S[15])stateTracker:RegisterEvent(_AN_S[16])stateTracker:RegisterEvent(_AN_S[17])stateTracker:RegisterEvent(_AN_S[18])stateTracker:SetScript(_AN_S[19],function(_,event)
if event==_AN_S[18] then local _,subEvent,_,srcGUID,_,_,_,_,_,_,_,spellID,spellName=CombatLogGetCurrentEventInfo()
if srcGUID==UnitGUID(_AN_S[1])and subEvent==_AN_S[20] then if spellID==S.EagleShot or spellName==_AN_S[5] then lastEagleTime=currEagleTime currEagleTime=GetTime()elseif spellID==S.SerpentSting or spellName==_AN_S[21] then lastSerpentTime=GetTime()end end
return elseif event==_AN_S[13] then ScanRangedWeapon()
return elseif event==_AN_S[15] then lastEagleTime=0 currEagleTime=0 lastSerpentTime=0
return end
if AN.Driver then RefreshBMSnapshot(AN.Driver)end end)
local PET_TAIL=_AN_S[22]
local
function BuildBestialBurstMacro(D)
local prefix=D:BuildBurstPrefix()
return prefix.._AN_S[23] end
local
function BuildCommonBurstMacro(D)
local prefix=D:BuildBurstPrefix()
if prefix==""then return _AN_S[24] end
return prefix.._AN_S[24] end
local BMActions={{id=S.SteadyShot,type=_AN_S[25],value=_AN_S[26]..PET_TAIL,icon=_AN_S[27],displaySpell=S.SteadyShot},{id=S.EagleShot,type=_AN_S[25],value=_AN_S[28]..PET_TAIL,icon=S.EagleShot,displaySpell=S.EagleShot},{id=S.SerpentSting,type=_AN_S[25],value=_AN_S[29]..PET_TAIL,icon=_AN_S[21],displaySpell=S.SerpentSting},{id=S.KillShot,type=_AN_S[25],value=_AN_S[30]..PET_TAIL,icon=_AN_S[31],displaySpell=S.KillShot},{id=S.ArcaneShot,type=_AN_S[25],value=_AN_S[32]..PET_TAIL,icon=_AN_S[33],displaySpell=S.ArcaneShot},{id=S.MultiShot,type=_AN_S[25],value=_AN_S[34]..PET_TAIL,icon=_AN_S[35],displaySpell=S.MultiShot},{id=S.ExplosiveTrap,type=_AN_S[25],value=_AN_S[36],icon=S.ExplosiveTrap,displaySpell=S.ExplosiveTrap},{id=S.PorcupineDecoy,type=_AN_S[25],value=_AN_S[37],icon=S.PorcupineDecoy,displaySpell=S.PorcupineDecoy},{id=S.KillCommand,type=_AN_S[38],value=_AN_S[39],icon=_AN_S[39],displaySpell=S.KillCommand},{id=S.BestialBurst,type=_AN_S[25],value=_AN_S[40],macroBuilder=BuildBestialBurstMacro,icon=_AN_S[8],displaySpell=S.BestialWrath},{id=S.BestialWrath,type=_AN_S[25],value=_AN_S[23],icon=_AN_S[8],displaySpell=S.BestialWrath},{id=S.RapidFire,type=_AN_S[25],value=_AN_S[41],icon=_AN_S[42],displaySpell=S.RapidFire},{id=S.HuntersMark,type=_AN_S[38],value=_AN_S[43],icon=_AN_S[43],displaySpell=S.HuntersMark},{id=S.AspectDragon,type=_AN_S[38],value=_AN_S[9],icon=_AN_S[9],displaySpell=S.AspectDragon},{id=S.AspectHawk,type=_AN_S[38],value=_AN_S[10],icon=_AN_S[10],displaySpell=S.AspectHawk},{id=S.AspectViper,type=_AN_S[38],value=_AN_S[44],icon=_AN_S[44],displaySpell=S.AspectViper},{id=S.Volley,type=_AN_S[25],value=_AN_S[45],icon=_AN_S[46],displaySpell=S.Volley},{id=S.FocusKillShot,type=_AN_S[25],value=_AN_S[47],icon=_AN_S[31],displaySpell=S.KillShot},{id=S.FocusSerpent,type=_AN_S[25],value=_AN_S[48],icon=_AN_S[21],displaySpell=S.SerpentSting},{id=S.CommonBurst,type=_AN_S[25],value=_AN_S[24],macroBuilder=BuildCommonBurstMacro,icon=_AN_S[42],displaySpell=S.RapidFire},{id=S.AutoShot,type=_AN_S[25],value=_AN_S[49],icon=S.AutoShot,displaySpell=S.AutoShot},}
local
function EvaluateBeastMastery(cfg,D)
local now=GetTime()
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
local petAlive=HasLivingPet()
if not UnitExists(_AN_S[50])or UnitIsDead(_AN_S[50])or not UnitCanAttack(_AN_S[1],_AN_S[50])then return S.AutoShot end
local targetHP=D:GetHPPercent(_AN_S[50])
local manaPct=D:GetPowerPercent(0)
local trapName=D:GetSpellName(S.ExplosiveTrap)or _AN_S[4]
local ksCD=math.max(0,GetSpellCDDual(D,_AN_S[31],S.KillShot)-effectiveCD)
local eagleCD=hasEagleShot and math.max(0,GetSpellCDDual(D,_AN_S[5],S.EagleShot)-effectiveCD)or 999
local ssCD=math.max(0,GetSpellCDDual(D,_AN_S[21],S.SerpentSting)-effectiveCD)
local trapCD=hasExplosiveTrap and math.max(0,GetSpellCDDual(D,trapName,S.ExplosiveTrap)-effectiveCD)or 999
local decoyCD=hasPorcupine and math.max(0,GetSpellCDDual(D,_AN_S[6],S.PorcupineDecoy)-effectiveCD)or 999
local asCD=math.max(0,GetSpellCDDual(D,_AN_S[33],S.ArcaneShot)-effectiveCD)
local msCD=math.max(0,GetSpellCDDual(D,_AN_S[35],S.MultiShot)-effectiveCD)
local kcCD=GetSpellCDDual(D,_AN_S[39],S.KillCommand)
local bwCD=hasBestialWrath and GetSpellCDDual(D,_AN_S[8],S.BestialWrath)or 999
local rfCD=GetSpellCDDual(D,_AN_S[42],S.RapidFire)
local markCD=math.max(0,GetSpellCDDual(D,_AN_S[43],S.HuntersMark)-effectiveCD)
local _,eagleStacks=D:GetPlayerBuff(BUFF.EagleShot,true)
if(eagleStacks or 0)==0 then _,eagleStacks=D:GetPlayerBuff(_AN_S[5],true)end eagleStacks=eagleStacks or 0
local hasDragon=(D:GetPlayerBuff(_AN_S[9],true)>0)or(D:GetPlayerBuff(BUFF.AspectDragon,true)>0)
local hasHawk=(D:GetPlayerBuff(_AN_S[10],true)>0)or(D:GetPlayerBuff(S.AspectHawk,true)>0)
local hasHawkOrDragon=hasDragon or hasHawk
local hasViper=(D:GetPlayerBuff(_AN_S[44],true)>0)or(D:GetPlayerBuff(BUFF.AspectViper,true)>0)
local markRem=D:GetDebuff(_AN_S[50],_AN_S[43],false)
local serpentRem=math.max(0,D:GetDebuff(_AN_S[50],_AN_S[21],true)-effectiveCD)
local needViper=(cfg.autoViper==true)and inCombat and(manaPct<=25 or(hasViper and manaPct<65))
if needViper then if not hasViper then return S.AspectViper end elseif not hasHawkOrDragon then if hasAspectDragon then return S.AspectDragon elseif hasAspectHawk then return S.AspectHawk end end
if not inCombat then if markRem<=0 and markCD<=castWindow then return S.HuntersMark end
if ssCD<=castWindow then return S.SerpentSting end
return S.AutoShot end
if allowBurst then if hasBestialWrath and D:IsBurstItemEnabled(_AN_S[51])and petAlive and bwCD<=castWindow then local useBurst=D:IsBurstEnabled()or(D:GetSelectedPotion()~=nil)
return useBurst and S.BestialBurst or S.BestialWrath end
if D:IsBurstItemEnabled(_AN_S[52])and rfCD<=castWindow then return S.RapidFire end
if D:IsBurstItemEnabled(_AN_S[53])and petAlive and kcCD<=0 then return S.KillCommand end
if D:HasAnyCommonBurstReady()and(bwCD>15 or targetTTD<25)then return S.CommonBurst end end
if targetHP<20 and ksCD<=castWindow then return S.KillShot end
if cfg.focusDotAndExecute==true and UnitExists(_AN_S[54])and UnitCanAttack(_AN_S[1],_AN_S[54])and(not UnitIsDead(_AN_S[54]))then if D:GetHPPercent(_AN_S[54])<20 and D:IsSpellInRange(_AN_S[31],_AN_S[54])and ksCD<=castWindow then return S.FocusKillShot end end
if markRem<=0 and targetTTD>10 and markCD<=castWindow then return S.HuntersMark end
if hasEagleShot and eagleCD<=castWindow then if eagleStacks<2 or(lastEagleTime>0 and(now-lastEagleTime)>=16.5)then return S.EagleShot end end
if serpentRem<=0 and ssCD<=castWindow and(now-lastSerpentTime)>2.0 and targetTTD>5 then return S.SerpentSting end
if cfg.focusDotAndExecute==true and UnitExists(_AN_S[54])and UnitCanAttack(_AN_S[1],_AN_S[54])and(not UnitIsDead(_AN_S[54]))then local focusSerpent=D:GetDebuff(_AN_S[54],_AN_S[21],true)
if focusSerpent<=0 and D:IsSpellInRange(_AN_S[21],_AN_S[54])and ssCD<=castWindow and(now-lastSerpentTime)>2.0 then return S.FocusSerpent end end
if cfg.autoExplosiveTrap~=false and hasExplosiveTrap and trapCD<=castWindow then return S.ExplosiveTrap end
if cfg.autoPorcupine~=false and hasPorcupine and decoyCD<=castWindow then return S.PorcupineDecoy end
local skipForBow=(cfg.skipArcaneWithBow==true)and hasLegendaryBow
if(not skipForBow)and asCD<=castWindow then return S.ArcaneShot end
if cfg.useMultiShot~=false and((not skipForBow)or aoeAllowed)and msCD<=castWindow then return S.MultiShot end
if isMoving then return S.AutoShot end
return S.SteadyShot end
local
function EvaluateBeastMasteryAOE(cfg,D)
local castWindow=D:GetSpellQueueWindow()
local effectiveCD=math.max(D:GetGCD(),D:GetRemainingCastTime())
local isMoving=(GetUnitSpeed and(GetUnitSpeed(_AN_S[1])or 0)>0)or false
if hasExplosiveTrap and math.max(0,D:GetRawSpellCD(_AN_S[4])-effectiveCD)<=castWindow then return S.ExplosiveTrap end
if hasPorcupine and math.max(0,D:GetRawSpellCD(_AN_S[6])-effectiveCD)<=castWindow then return S.PorcupineDecoy end
if math.max(0,D:GetRawSpellCD(_AN_S[35])-effectiveCD)<=castWindow then return S.MultiShot end
if(not isMoving)and D:IsPlayerSpell(_AN_S[46])then return S.Volley end
return S.AutoShot end AN:RegisterAPL({id=_AN_S[55],name=_AN_S[56],class=_AN_S[2],specTab=1,author=_AN_S[57],desc=_AN_S[58],burstSkills={{key=_AN_S[51],label=_AN_S[8],spellID=S.BestialWrath},{key=_AN_S[52],label=_AN_S[42],spellID=S.RapidFire},{key=_AN_S[53],label=_AN_S[39],spellID=S.KillCommand},},options={{key=_AN_S[59],label=_AN_S[60],default=true},{key=_AN_S[61],label=_AN_S[62],default=true},{key=_AN_S[63],label=_AN_S[64],default=true},{key=_AN_S[65],label=_AN_S[66],default=false},{key=_AN_S[67],label=_AN_S[68],default=false},{key=_AN_S[69],label=_AN_S[70],default=false},},actions=BMActions,aoeDefaultID=S.Volley,OnInit=function(_,driver)RefreshBMSnapshot(driver)end,OnDebug=function(D)
local _,eagleSt=D:GetPlayerBuff(BUFF.EagleShot,true)
local trapName=D:GetSpellName(S.ExplosiveTrap)or _AN_S[4] AN:Print(string.format(_AN_S[71],D:GetPowerPercent(0),HasLivingPet()and"活"or"无",eagleSt or 0,D:GetDebuff(_AN_S[50],_AN_S[21],true),GetSpellCDDual(D,_AN_S[33],S.ArcaneShot),GetSpellCDDual(D,_AN_S[35],S.MultiShot),hasExplosiveTrap and"有"or"无",hasExplosiveTrap and GetSpellCDDual(D,trapName,S.ExplosiveTrap)or-1,hasLegendaryBow and"是"or"否"))end,Evaluate=EvaluateBeastMastery,EvaluateAOE=EvaluateBeastMasteryAOE,})
