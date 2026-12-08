local _,ns=...
local _AN_S=(function(t,k)local r,c,g={},string.char,table.concat for i=1,#t do local a,o=t[i],{} for j=1,#a do o[j]=c((a[j]-k-j*13)%256) end r[i]=g(o) end return r end)({{45,54,56,93,86,112},{15,25,30,57,54},{162,107,107,204,176,168,239,209,177,24,213,251},{164,113,104,205,139,132,240,162,197,24,192,245},{162,122,123,202,145,186,56,0,181,218,40,230,223},{164,133,139,202,122,140,240,157,176,24,213,251,62,22,249,101,19,53},{164,123,138,203,162,177,240,200,185,27,217,210},{163,85,96,202,145,186,242,210,216,25,252,227,63,252,34},{3,60,56,81,86},{13,22,24,61,54,80,106,93,115,134,132,158,162,180,186,223,228,233,249,0,5},{13,22,24,61,54,80,106,106,106,121,132,154,184,170,188,211,206,220,243,249,5},{13,22,24,61,54,80,106,93,118,135,136,156,166,171,193,212,236,221,239,245,15,21,32,44},{13,22,24,61,54,80,106,108,102,126,132,154,173,197,200,208,209,219,251,249},{254,13,43,45,71,67,106,108,102,126,132,154,173,197,186,210,220,239,247,19,4,22,28,54,60,71,83},{18,19,54,41,67,80,90,106,132,127,132,159,172,167,186,197},{12,56,28,90,86,108,127},{48,62,73,77,95,101},{165,77,99,201,129,140},{49,43,73,75,86,114},{162,89,111,201,173,128,241,161,184,23,198,7},{236,61,75,69,99,114,108,140,153,147,162,183},{236,45,56,87,101,30,240,160,165,24,200,211,99,149,230,244,238,12,27,21,53,66,60,75,96},{42,43,58,86,96},{236,61,75,69,99,114,108,140,153,147,162,183,99,149,214,225,0,14,199,153,126,127,195,138,162},{162,135,136,204,147,171},{236,61,75,69,99,114,108,140,153,147,162,183,99,149,214,225,0,14,199,156,68,90,192,112,175},{165,77,99,201,121,184},{236,61,75,69,99,114,108,140,153,147,162,183,99,149,214,225,0,14,199,153,73,136,196,146,157},{162,82,145,205,155,166},{236,61,75,69,99,114,108,140,153,147,162,183,99,149,214,225,0,14,199,153,74,128,195,139,119},{162,83,137,204,148,128},{236,61,75,69,99,114,108,140,153,147,162,183,99,149,214,225,0,14,199,153,73,85,192,113,167},{162,82,94,201,122,176},{236,61,75,69,99,114,108,140,153,147,162,183,99,149,214,225,0,14,199,155,97,130,194,124,167},{164,106,139,203,133,176},{236,61,75,69,99,114,108,140,153,147,162,183,99,149,214,225,0,14,199,156,126,122,192,147,118},{236,61,75,69,99,114,108,140,153,147,162,183,99,149,214,225,0,14,199,154,94,78,193,112,163,233,170,183,16,227,248},{163,103,87,202,121,172,242,179,192,25,236,1},{236,61,75,69,99,114,108,140,153,147,162,183,99,149,214,225,0,14,199,153,71,128,192,114,157},{162,80,137,201,123,166},{236,61,75,69,99,114,108,140,153,147,162,183,99,149,214,225,0,14,199,153,74,95,192,112,120,230,200,205,17,190,225},{162,83,104,201,121,129,239,209,214,26,199,234},{236,45,56,87,101,30,102,88,139,161,162,193,204,146,219,229,249,10,211,34,48,50,64,73,89,95,106,92,157,151,181,183,194,222,235,229,3,5,16,44,241,58,68,88,105,50,129,143,145,159,168,184,190,142,96,51,22,137,84,116,177,133,99,215,167,151},{162,117,88,203,150,182,243,199,165,25,233,217},{236,61,75,69,99,114,108,140,153,147,162,183,99,149,214,225,0,14,199,153,73,78,193,113,124},{162,82,87,202,122,133},{236,45,56,87,101,30,240,160,165,24,200,211},{48,58,60,80,93},{165,78,113,204,169,160},{35,57,58,89,100},{49,43,73,75,86,114,127,121,151,153,164,192},{31,54,56,72,86,68,119,141,151,164,184},{40,51,67,80,90,108,114,107,149,164,164,177},{30,46,73,73,95,95,119,129,147,151,145,193,204,206},{15,25,30,57,54,93,78,103,114,116,128,160},{163,82,111,202,135,149,242,179,188,26,243,8},{164,83,114,201,149,165},{163,125,135,201,142,164,244,159,178,27,210,4,63,253,41,101,18,35,141,80,78,180,99,128,219,152,166,4,221,242,50,12,247,81,41,66,118,37,49,156,126,131,199,116,151,232,153,178,19,237,203,60,228,43,97,37,21,136,55,106,171,92,117,213,131,188,252,174,217,37,211,222,74,1,16,116,86,90,150,64,78,191,118,128,232,169,201,14,213,201,51,21,26,94,11,46,130,50,113,173,123,134,212,153,191,247,169,180,28,198,212,70,1,41,109,32,34,151,102,96,188,130,163,227,195,197,8,184,247,51,1,12,87,38,44,125,97,65,163,132,103,206,176,172,242,197,168,27,252,245,65,241,52,104,39,59,143,75,115,179,93,107,219,188,164,3,220,214,101,147,174,177,153,111,39,78,145,115,120,188,105,140,225,165,149,8,183,234,46,222,227,86,6,17,122,36,51},{45,63,73,73,54,116,116,139,136,151,177,173,205,203},{166,117,111,203,145,178,242,172,215,25,249,251,60,230,3,101,21,84,144,94,105,177,91,121,219,170,176,1,229,197,50,12,229,78,47,17,119,39,62,157,78,132,199,143,123,245,207,169},{30,63,75,83,69,112,116,123,144,165},{164,133,91,205,137,157,241,175,219,26,198,246,62,240,27,101,60,83,142,56,103,181,93,161,36,231,172,194,14,187,206,54,243,39,93,24,79,129,43,72,170,125,96,211,158,190,251,207,173,33,241,225,68,238,12},{30,63,75,83,54,118,123,135,152,151,128,190,198,213,229},{255,25,42,55,17,229,199,210,10,226,208,108,142,134,88,49,15,129,71,104,168,98,141,206,140,184,247,163,211,27,205,248,69,11,28,103,17,46,146,88,121,185,115,158,220,134,164},{30,63,75,83,60,103,110,131},{165,81,129,201,123,166,238,152,181,26,195,230,65,30,21,99,13,43,141,61,84,180,113,149,218,191,162,1,178,195,42,235,11,80,23,11,121,77,102,158,98,115,206,168,129,236,159,169,22,214,199,57,29,238,96,24,68,145,107,69},{163,82,111,202,135,149,243,199,175,24,213,249,72,34,13,104,16,87,144,59,80,11,0,76,36,39,115,60,165,86,41,232,252,167,156,232,177,26,203,157,77,89,196,117,171,67,56,78,94,160,186,116,221,142,96,17,71,138,82,62,6,251,17,33,99,125,55,160,81,34,4,9,77,250,29,201,190,212,228,38,64,250,99,20,230,148,205,13,191,234,140,129,151,167,233,3,189,38,215,170,110,94,209,128,179,85,99,105,94,116,132,198,224}},176)
local AN=ns.AN
if select(2,UnitClass(_AN_S[1]))~=_AN_S[2] then return end
local S={SinisterStrike=48638,Backstab=48657,Eviscerate=48668,Rupture=48672,SliceAndDice=6774,ExposeArmor=8647,Redirect=1282540,KillingSpree=51690,AdrenalineRush=13750,BladeFlurry=13877,Tricks=57934,FanOfKnives=51723,Kick=1766,AutoAttack=6603,CommonBurst=9999911,FoKBurst=9999912,}
local BUFF={SliceAndDice=6774,BladeFlurry=13877,AdrenalineRush=13750,TricksBuff=59628,Stealth=1784,RedirectCharge=1282539,T9Clearcast=67210,Bloodlust=2825,Heroism=32182,}
local DEBUFF={Rupture=48672,ExposeArmor=8647,SunderArmor=7386,}
local KS_BLACKLIST={[_AN_S[3]]=true,[_AN_S[4]]=true,[_AN_S[5]]=true,[_AN_S[6]]=true,[_AN_S[7]]=true,[_AN_S[8]]=true,}
local hasRedirect=false
local isMHDagger=false
local frontErrTime=0
local
function RefreshCombatSnapshot(D)
if not D then return end hasRedirect=D:IsPlayerSpell(S.Redirect)
local mhID=D:GetEquippedItemID(INVSLOT_MAINHAND)
if mhID and GetItemInfoInstant then local _,_,_,_,_,classID,subClassID=GetItemInfoInstant(mhID)isMHDagger=(classID==2 and subClassID==15)else isMHDagger=false end end
local stateTracker=CreateFrame(_AN_S[9])stateTracker:RegisterEvent(_AN_S[10])stateTracker:RegisterEvent(_AN_S[11])stateTracker:RegisterEvent(_AN_S[12])stateTracker:RegisterEvent(_AN_S[13])stateTracker:RegisterEvent(_AN_S[14])stateTracker:RegisterEvent(_AN_S[15])stateTracker:SetScript(_AN_S[16],function(_,event,_,msg)
if event==_AN_S[15] then if type(msg)==_AN_S[17] and string.find(msg,_AN_S[18],1,true)then frontErrTime=GetTime()end
return end
if AN.Driver then RefreshCombatSnapshot(AN.Driver)end end)
local
function NeedsExposeArmor(D)
local expRem=D:GetDebuff(_AN_S[19],DEBUFF.ExposeArmor,false)
if expRem>=2.0 then return false end
local sunderRem,sunderStacks=D:GetDebuff(_AN_S[19],DEBUFF.SunderArmor,false)
if sunderRem>=2.0 and sunderStacks>=5 then return false end
if D:GetDebuff(_AN_S[19],_AN_S[20],false)>=2.0 then return false end
return true end
local
function BuildCommonBurstMacro(D)
local prefix=D:BuildBurstPrefix()
if prefix==""then return _AN_S[21] end
return prefix.._AN_S[21] end
local
function BuildFoKBurstMacro(D)
local prefix=D:BuildBurstPrefix()
return prefix.._AN_S[22] end
local CombatActions={{id=S.SinisterStrike,type=_AN_S[23],value=_AN_S[24],icon=_AN_S[25],displaySpell=S.SinisterStrike},{id=S.Backstab,type=_AN_S[23],value=_AN_S[26],icon=_AN_S[27],displaySpell=S.Backstab},{id=S.Eviscerate,type=_AN_S[23],value=_AN_S[28],icon=_AN_S[29],displaySpell=S.Eviscerate},{id=S.Rupture,type=_AN_S[23],value=_AN_S[30],icon=_AN_S[31],displaySpell=S.Rupture},{id=S.SliceAndDice,type=_AN_S[23],value=_AN_S[32],icon=_AN_S[33],displaySpell=S.SliceAndDice},{id=S.ExposeArmor,type=_AN_S[23],value=_AN_S[34],icon=_AN_S[35],displaySpell=S.ExposeArmor},{id=S.Redirect,type=_AN_S[23],value=_AN_S[36],icon=458733,displaySpell=S.Redirect},{id=S.KillingSpree,type=_AN_S[23],value=_AN_S[37],icon=_AN_S[38],displaySpell=S.KillingSpree},{id=S.AdrenalineRush,type=_AN_S[23],value=_AN_S[39],icon=_AN_S[40],displaySpell=S.AdrenalineRush},{id=S.BladeFlurry,type=_AN_S[23],value=_AN_S[41],icon=_AN_S[42],displaySpell=S.BladeFlurry},{id=S.Tricks,type=_AN_S[23],value=_AN_S[43],icon=_AN_S[44],displaySpell=S.Tricks},{id=S.FanOfKnives,type=_AN_S[23],value=_AN_S[45],icon=_AN_S[46],displaySpell=S.FanOfKnives},{id=S.FoKBurst,type=_AN_S[23],value=_AN_S[47],macroBuilder=BuildFoKBurstMacro,icon=_AN_S[46],displaySpell=S.FanOfKnives},{id=S.Kick,type=_AN_S[48],value=_AN_S[49],icon=_AN_S[49],displaySpell=S.Kick},{id=S.CommonBurst,type=_AN_S[23],value=_AN_S[21],macroBuilder=BuildCommonBurstMacro,icon=S.AdrenalineRush,displaySpell=S.AdrenalineRush},{id=S.AutoAttack,type=_AN_S[23],value=_AN_S[21],icon=S.AutoAttack,displaySpell=S.AutoAttack},}
local
function EvaluateCombatRogue(cfg,D)
local castWindow=D:GetSpellQueueWindow()
local inCombat=UnitAffectingCombat(_AN_S[1])
local isBoss=D:IsBoss(_AN_S[19])
local isBossFight=D:IsBossFight()
local isInRaid=IsInRaid and IsInRaid()or false
local isInGroup=(IsInGroup and IsInGroup())or isInRaid
local targetName=UnitName(_AN_S[19])or""
local targetTTD=D:GetTTD()
local aoeAllowed=D:IsAOEEnabled()
local pureEvis=(cfg.pureEviscerate==true)
local gcd=D:GetGCD()
local energy=UnitPower(_AN_S[1],3)or 0
local energyMax=UnitPowerMax(_AN_S[1],3)or 100
local hasT9Proc=D:GetPlayerBuff(BUFF.T9Clearcast,true)>0
local effEnergy=math.min(energyMax,energy+math.ceil(gcd*10))+(hasT9Proc and 40 or 0)
local cp=GetComboPoints(_AN_S[1],_AN_S[19])or 0
local _,maxRange=D:GetRange(_AN_S[19])
local inMelee=D:IsSpellInRange(S.SinisterStrike,_AN_S[19])or(maxRange~=nil and maxRange<=8)
local aoeCount8=D:GetAOECount(8,false)
local isStealthed=(IsStealthed and IsStealthed())or(D:GetPlayerBuff(BUFF.Stealth,false)>0)
local sndRem=math.max(0,D:GetPlayerBuff(BUFF.SliceAndDice,true)-gcd)
local bfRem=math.max(0,D:GetPlayerBuff(BUFF.BladeFlurry,true)-gcd)
local arRem=math.max(0,D:GetPlayerBuff(BUFF.AdrenalineRush,true)-gcd)
local tricksBuff=D:GetPlayerBuff(BUFF.TricksBuff,true)
local hasLust=(D:GetPlayerBuff(BUFF.Bloodlust,false)>0)or(D:GetPlayerBuff(BUFF.Heroism,false)>0)
local rdDur,redirectStacks=D:GetPlayerBuff(BUFF.RedirectCharge,true)redirectStacks=(rdDur>0 and redirectStacks)or 0
local rupRem=math.max(0,D:GetDebuff(_AN_S[19],DEBUFF.Rupture,true)-gcd)
local kickCD=D:GetSpellCD(S.Kick)
local redirectCD=hasRedirect and D:GetSpellCD(S.Redirect)or 999
local tricksCD=D:GetSpellCD(S.Tricks)
local ksCD=D:GetSpellCD(S.KillingSpree)
local arCD=D:GetSpellCD(S.AdrenalineRush)
local bfCD=D:GetSpellCD(S.BladeFlurry)
local useBuilder=(isMHDagger and(GetTime()-frontErrTime)>1.5 and energy>=60)and S.Backstab or S.SinisterStrike
local builderCost=(useBuilder==S.Backstab)and 60 or 40
if not inCombat then if inMelee and energy>=builderCost then return useBuilder end
return S.AutoAttack end
if cfg.autoKick==true and kickCD<=castWindow and energy>=25 and inMelee then if D:GetInterruptible(_AN_S[19],0.25)then return S.Kick end end
if hasRedirect and redirectStacks>cp and redirectCD<=castWindow and cp<5 then return S.Redirect end
if targetTTD>=5 then local sndNeedRefresh=(cp>=1 and sndRem<=math.max(2.5,cp-1))or(cp>=1 and(not pureEvis)and bfRem<=0 and rupRem>4 and sndRem<4.0 and effEnergy>70)
if sndNeedRefresh then if energy>=25 then return S.SliceAndDice else return S.AutoAttack end end end
local hasTricksTarget=false
if cfg.autoTricks~=false and isInGroup then local hasFocusHelp=UnitExists(_AN_S[50])and UnitIsFriend(_AN_S[1],_AN_S[50])and not UnitIsDead(_AN_S[50])
local hasTTHelp=UnitExists(_AN_S[51])and UnitIsFriend(_AN_S[1],_AN_S[51])and not UnitIsDead(_AN_S[51])and not UnitIsUnit(_AN_S[1],_AN_S[51])hasTricksTarget=hasFocusHelp or hasTTHelp
if hasTricksTarget and tricksCD<=castWindow and energy>=15 and(sndRem>=1.0 or isStealthed)then return S.Tricks end end
if cfg.autoExposeArmor==true and isBoss and inMelee and NeedsExposeArmor(D)and targetTTD>=cp*4.5 then if cp>=1 and energy>=25 then return S.ExposeArmor elseif cp==0 and energy>=builderCost then return useBuilder end end
local allowBurst=isBossFight
if inMelee and(not isStealthed)and allowBurst then if D:IsBurstItemEnabled(_AN_S[52])and bfCD<=castWindow and energy>=25 and sndRem>3.0 then if(aoeAllowed and aoeCount8>=2)or(cp>=1)then return S.BladeFlurry end end
if D:IsBurstItemEnabled(_AN_S[53])and ksCD<=castWindow and(not KS_BLACKLIST[targetName])and sndRem>2.5 and arRem<=0 and energy<38 and((not hasTricksTarget)or tricksBuff>0 or tricksCD>10)then return S.KillingSpree end
if D:IsBurstItemEnabled(_AN_S[54])and arCD<=castWindow and ksCD>5.0 and energy<=40 and(bfRem>0 or bfCD>15 or targetTTD<20)then return S.AdrenalineRush end
if D:HasAnyCommonBurstReady()and(bfRem>0 or arRem>0 or ksCD>5 or targetTTD<25)then return S.CommonBurst end end
if aoeAllowed and aoeCount8>=4 and inMelee then if energy>=50 then return S.FanOfKnives end
return S.AutoAttack end
if cp>=5 and inMelee and(sndRem>4.5 or targetTTD<=6)then if bfRem>0 and aoeCount8>=2 and energy>=35 then return S.Eviscerate end
if(not pureEvis)and rupRem<=0 and targetTTD>10 and energy>=25 then return S.Rupture end
if energy>=35 then if pureEvis or targetTTD<=10 then return S.Eviscerate elseif arRem>0 and sndRem>3 and rupRem>3 and(sndRem+rupRem>8)and effEnergy>=50 then return S.Eviscerate elseif sndRem>6 and rupRem>6 and(sndRem+rupRem>16)and effEnergy>=65 then return S.Eviscerate elseif effEnergy>=energyMax-10 then return S.Eviscerate end end end
if targetTTD>0 and targetTTD<=2.0 and cp>=3 and energy>=35 and inMelee then return S.Eviscerate end
if cp<5 and inMelee and energy>=builderCost then if cp==0 and sndRem<=4.5 then return useBuilder end
local energyRes=energyMax-25
if(cp<=3 and bfCD>4)or sndRem<=3.0 or((not pureEvis)and rupRem<=1)then energyRes=energyRes-20 end
if hasLust then energyRes=energyRes-15 end
if effEnergy>=energyRes or(D:IsBurstItemEnabled(_AN_S[53])and ksCD<4.0 and allowBurst)or targetTTD<=4 then return useBuilder end end
if inMelee and effEnergy>=energyMax-5 and energy>=builderCost then return useBuilder end
return S.AutoAttack end
local
function EvaluateCombatRogueAOE(cfg,D)
local castWindow=D:GetSpellQueueWindow()
local energy=UnitPower(_AN_S[1],3)or 0
local cp=GetComboPoints(_AN_S[1],_AN_S[19])or 0
local targetName=UnitName(_AN_S[19])or""
local targetTTD=D:GetTTD()
local aoeCount8=D:GetAOECount(8,false)
local sndRem=D:GetPlayerBuff(BUFF.SliceAndDice,true)
local bfRem=D:GetPlayerBuff(BUFF.BladeFlurry,true)
local arRem=D:GetPlayerBuff(BUFF.AdrenalineRush,true)
if cfg.autoKick==true and D:GetSpellCD(S.Kick)<=castWindow and energy>=25 then if D:GetInterruptible(_AN_S[19],0.25)then return S.Kick end end
if sndRem<1.0 and cp>=1 and energy>=25 and targetTTD>6 then return S.SliceAndDice end
if sndRem<=0 and cp==0 and aoeCount8<=5 and energy>=40 and targetTTD>8 then return S.SinisterStrike end
local allowBurst=D:IsBossFight()
if allowBurst then if D:IsBurstItemEnabled(_AN_S[52])and D:GetSpellCD(S.BladeFlurry)<=castWindow and energy>=25 and sndRem>2.0 then return S.BladeFlurry end
if D:IsBurstItemEnabled(_AN_S[53])and D:GetSpellCD(S.KillingSpree)<=castWindow and(not KS_BLACKLIST[targetName])and arRem<=0 and sndRem>2.5 and energy<38 and(bfRem>0 or D:GetSpellCD(S.BladeFlurry)>15)then return S.KillingSpree end
if D:IsBurstItemEnabled(_AN_S[54])and D:GetSpellCD(S.AdrenalineRush)<=castWindow and D:GetSpellCD(S.KillingSpree)>5.0 and energy<=40 then return S.AdrenalineRush end end
if energy>=50 then return(allowBurst and(D:IsBurstEnabled()or D:GetSelectedPotion()~=nil))and S.FoKBurst or S.FanOfKnives end
return S.AutoAttack end AN:RegisterAPL({id=_AN_S[55],name=_AN_S[56],class=_AN_S[2],specTab=2,author=_AN_S[57],desc=_AN_S[58],burstSkills={{key=_AN_S[52],label=_AN_S[42],spellID=S.BladeFlurry},{key=_AN_S[53],label=_AN_S[38],spellID=S.KillingSpree},{key=_AN_S[54],label=_AN_S[40],spellID=S.AdrenalineRush},},options={{key=_AN_S[59],label=_AN_S[60],default=false},{key=_AN_S[61],label=_AN_S[62],default=true},{key=_AN_S[63],label=_AN_S[64],default=false},{key=_AN_S[65],label=_AN_S[66],default=false},},actions=CombatActions,aoeDefaultID=S.FanOfKnives,OnInit=function(_,driver)RefreshCombatSnapshot(driver)end,OnDebug=function(D)AN:Print(string.format(_AN_S[67],UnitPower(_AN_S[1],3)or 0,UnitPowerMax(_AN_S[1],3)or 100,GetComboPoints(_AN_S[1],_AN_S[19])or 0,D:GetPlayerBuff(BUFF.SliceAndDice,true),D:GetDebuff(_AN_S[19],DEBUFF.Rupture,true),D:GetPlayerBuff(BUFF.BladeFlurry,true),D:GetPlayerBuff(BUFF.AdrenalineRush,true),D:GetSpellCD(S.KillingSpree)))end,Evaluate=EvaluateCombatRogue,EvaluateAOE=EvaluateCombatRogueAOE,})
