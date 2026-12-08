local _,ns=...
local _AN_S=(function(t,k)local r,c,g={},string.char,table.concat for i=1,#t do local a,o=t[i],{} for j=1,#a do o[j]=c((a[j]-k-j*13)%256) end r[i]=g(o) end return r end)({{231,225,239,6,12},{230,244,255,3,21,27},{225,245,250,252,12,38},{231,225,255,1,12,40},{198,240,242,6,19,5,54,51,80,77,76,107,125,128,152,173},{227,236,238,19,12,38},{187,197,217,234,237,9,13,74,43,52,54,91,84,110},{187,197,217,234,237,9,13},{187,193,223,231,237,9,13,74,43,52,54,91,84,110},{187,193,223,231,237,9,13},{185,197,206,236},{191,233,239,236,8,34,40,51,30,80,90,101,122,73,92,100,115},{191,233,239,236,8,34,40,51,30,80,90,101,122,73,91,100,115},{182,242,242,251,27,41,51,51},{201,229,245,3,10,32,38},{217,239,240,15,26},{91,46,58,129,98,55,166,79,98,204,175,188},{199,242,238,3,21,29,47,53,251,44,106,111,124,149},{225,225,250,255,23,32,34,66,64},{88,55,56,127,77,74,168,92,102},{88,22,42,128,87,104},{91,63,40,131,74,83},{92,37,59,129,59,92},{91,63,40,131,74,83,170,115,137,206,165,182},{92,35,44,129,48,93},{92,37,59,128,61,77},{92,35,44,129,48,93,166,96,103,209,154,176,245,178,194},{92,37,59,128,87,104},{88,1,20,128,84,111},{88,61,62,131,40,53},{91,16,53,131,65,58,165,136,117,207,143,134,246,192,229,29,204,249},{90,22,60,129,50,54,166,101,119,208,150,130},{88,16,69,127,54,74,168,79,144,209,162,132},{90,1,56,129,43,100,165,135,102,209,144,170},{88,16,69,127,54,74,168,98,122,205,134,191},{88,16,69,127,54,74,167,129,112,205,127,157},{88,28,61,129,50,101,168,81,99,207,121,178},{87,57,62,127,87,56},{89,26,65,131,74,66,170,105,133},{88,37,50,128,67,99,170,113,121,205,177,187},{90,50,75,129,76,82,170,108,136,207,161,160},{90,50,75,129,76,82,168,79,151,207,120,169},{89,26,36,130,79,52,167,106,138,215,177,156,245,212,179},{92,35,32,131,74,66},{89,1,29,128,39,74,166,96,97,205,136,176},{90,3,21,129,43,100,166,100,146,205,165,134},{88,36,52,127,67,100,170,106,98,209,151,166},{92,28,20,130,39,103,166,96,97,205,136,176},{215,229,238,254},{231,225,255,1,12,40,42,60,66},{233,229,245,3,10,32,38},{224,239,2,8,27,25,37},{214,232,238,8,21,25,45,55,73,79},{217,239,252,254},{230,244,242,251,19,40,41,45,74,90,84,104,116,133,144,164},{230,244,252,10,6,24,38,48,80,78,91},{92,45,33,128,90,73,166,93,104,205,165,134},{213,239,0,13},{199,242,252,6,19},{90,11,15,128,65,104},{91,33,13,128,39,91,168,89,93,206,117,148},{187,245,250,251,21},{90,11,59,127,102,55},{183,247,238,12,13},{90,31,64,127,42,67,166,139,125,206,117,131},{193,207,219,223},{88,5,64,131,62,97},{187,193,224,238,236},{92,0,44,127,97,90,169,91,138,206,165,182},{202,201,217,222,6,1,2,21,36,43},{90,11,15,131,46,66,170,123,111,206,168,151,247,169,216,28,243,4},{188,206,209,223,250,8,19,35,30,60,62,68,91,97},{87,56,26,129,40,97,169,91,138,206,165,182},{192,193,219,219},{90,44,51,128,61,59,167,129,112,205,127,157,247,169,216,28,243,4},{230,235,246,6,19},{218,236,252,16,12,39},{88,55,50,129,79,63,167,87,102,205,154,153},{230,236,252,14},{231,242,246,8,18,25,53,255},{92,37,61,127,58,53,225,255},{231,242,246,8,18,25,53,0},{92,37,61,127,58,53,225,0},{229,225,240,3,8,32},{90,39,26,128,62,67,176,138,117},{162,245,0,255,199,229,241},{162,245,0,255,199,229,244},{162,245,0,255,199,229,245},{162,227,238,13,27,212},{155,103,52,39,141,75,80,181,100,161,222,151,206,69},{162,245,0,255,199},{162,227,254,13,177},{185,242,238,7,12},{195,204,206,243,236,6,32,32,32,47,58,80,110,96,114,137,132,146,169,175,187},{195,204,206,243,236,6,32,32,32,47,58,80,110,97,119,119,133,156,162,174},{195,204,206,243,236,6,32,34,28,58,60,71,99,123,108,126,132,158,164,175,187},{195,204,206,243,236,6,32,26,32,62,58,78,110,113,121},{195,204,206,243,236,6,32,19,41,60,58,84,88,106,112,149,154,159,175,182,187},{180,195,225,227,253,249,32,34,28,52,58,80,99,123,112,136,146,165,173,201,186,204,210,236,242,253,9},{186,204,230,234,239,19,2,18,31,45,57},{186,204,230,234,239,19,19,19,40,55,75,71,83},{186,204,230,234,239,19,22,30,31,41,73,71,83},{194,238,210,16,12,34,53}},102)
local AN=ns.AN
local Driver={}AN.Driver=Driver Driver.PRIORITY_NPC_IDS={[31144]=true,[32546]=true,[12142]=true,[11661]=true,[11662]=true,[11664]=true,[11663]=true,[21873]=true,[21806]=true,[21966]=true,[21964]=true,[21965]=true,[22120]=true,[18806]=true,[20064]=true,[20063]=true,[20062]=true,[20060]=true,[21362]=true,[21364]=true,[21268]=true,[21269]=true,[21270]=true,[21271]=true,[21272]=true,[21273]=true,[21274]=true,[30249]=true,[30084]=true,[30245]=true,[31218]=true,[30643]=true,[31214]=true,[16573]=true,[16505]=true,[15930]=true,[15929]=true,[34780]=true,[34826]=true,[34825]=true,[34815]=true,[34607]=true,[14988]=true,[11348]=true,[11347]=true,[14826]=true,[14986]=true,}
function Driver:AddPriorityNPCs(idList)
if type(idList)~=_AN_S[1] then return end
for _,npcID in ipairs(idList)do self.PRIORITY_NPC_IDS[npcID]=true end end
local GLOBAL_CD_SPELL_ID=61304
function Driver:GetSpellName(spell)
if not spell then return nil end
if type(spell)==_AN_S[2] then return spell end
if C_Spell and C_Spell.GetSpellName then return C_Spell.GetSpellName(spell)elseif GetSpellInfo then return(GetSpellInfo(spell))end
return nil end
function Driver:GetSpellIcon(spell)
if not spell then return 134400 end
if type(spell)==_AN_S[3] and spell>100000 and not(C_Spell and C_Spell.GetSpellInfo and C_Spell.GetSpellInfo(spell))and not(GetSpellInfo and GetSpellInfo(spell))then return spell end
local tex
if C_Spell and C_Spell.GetSpellTexture then tex=C_Spell.GetSpellTexture(spell)elseif GetSpellTexture then tex=GetSpellTexture(spell)end
return tex or 134400 end
function Driver:GetSpellCastTime(spell,fallbackSec)fallbackSec=fallbackSec or 0
if not spell then return fallbackSec end
if C_Spell and C_Spell.GetSpellInfo then local info=C_Spell.GetSpellInfo(spell)
if info and info.castTime then return info.castTime/1000 end end
if GetSpellInfo then local castTimeMS=select(4,GetSpellInfo(spell))
if castTimeMS then return castTimeMS/1000 end end
return fallbackSec end
function Driver:GetRawCooldownTuple(spell)
if not spell then return 0,0,false end
if C_Spell and C_Spell.GetSpellCooldown then local info=C_Spell.GetSpellCooldown(spell)
if info then local enabled=(info.isEnabled==true or info.isEnabled==1)
return info.startTime or 0,info.duration or 0,enabled end end
if GetSpellCooldown then local start,duration,enabled=GetSpellCooldown(spell)
return start or 0,duration or 0,(enabled==1 or enabled==true)end
return 0,0,false end
function Driver:GetRawSpellCD(spell)
local start,duration,enabled=self:GetRawCooldownTuple(spell)
if not enabled then return 999 end
if start>0 and duration>0 then return math.max(0,start+duration-GetTime())end
return 0 end
function Driver:GetGCD()
local start,duration=self:GetRawCooldownTuple(GLOBAL_CD_SPELL_ID)
if start>0 and duration>0 then return math.max(0,start+duration-GetTime())end
return 0 end
function Driver:GetSpellCD(spell)
local raw=self:GetRawSpellCD(spell)
if raw>=999 then return 999 end
return math.max(0,raw-self:GetGCD())end
function Driver:IsSpellUsable(spell)
if not spell then return false,false end
if C_Spell and C_Spell.IsSpellUsable then return C_Spell.IsSpellUsable(spell)elseif IsUsableSpell then return IsUsableSpell(spell)end
return true,false end
function Driver:IsSpellInRange(spell,unit)unit=unit or _AN_S[4]
if not spell or not UnitExists(unit)then return false end
local sName=(type(spell)==_AN_S[3])and self:GetSpellName(spell)or spell
if C_Spell and C_Spell.IsSpellInRange then local res=C_Spell.IsSpellInRange(spell,unit)
if res==nil and sName then res=C_Spell.IsSpellInRange(sName,unit)end
if res~=nil then return(res==true or res==1)end end
if IsSpellInRange and sName then local res=IsSpellInRange(sName,unit)
if res~=nil then return(res==1 or res==true)end end
return true end
function Driver:IsPlayerSpell(spellIdOrName)
if not spellIdOrName then return false end
if type(spellIdOrName)==_AN_S[2] then if GetSpellInfo and GetSpellInfo(spellIdOrName)~=nil then return true end
if C_Spell and C_Spell.GetSpellInfo then local info=C_Spell.GetSpellInfo(spellIdOrName)
if info and info.spellID then if(IsPlayerSpell and IsPlayerSpell(info.spellID))or(IsSpellKnown and IsSpellKnown(info.spellID))or(C_SpellBook and C_SpellBook.IsSpellKnown and C_SpellBook.IsSpellKnown(info.spellID))then return true end end end
return false end
if IsPlayerSpell and IsPlayerSpell(spellIdOrName)then return true end
if IsSpellKnown and IsSpellKnown(spellIdOrName)then return true end
if C_SpellBook and C_SpellBook.IsSpellKnown and C_SpellBook.IsSpellKnown(spellIdOrName)then return true end
return false end Driver.HasSpell=Driver.IsPlayerSpell
local FPS_UPDATE_INTERVAL=1.0
local FPS_EMA_ALPHA=0.3
local FPS_WARMUP_SAMPLES=3
local FPS_TIERS={{fps=60,win=0.25},{fps=45,win=0.30},{fps=30,win=0.35},{fps=0,win=0.40},}
local fpsEMA=nil
local fpsSampleCount=0
local fpsAdaptiveWindow=0.25
local fpsTicker=nil
local
function MapFPSToWindow(fps)
for _,tier in ipairs(FPS_TIERS)do if fps>=tier.fps then return tier.win end end
return 0.40 end
local
function UpdateFPSAdaptiveWindow()
local raw=GetFramerate and GetFramerate()or 0
if not raw or raw<1 then return end
if fpsEMA==nil then fpsEMA=raw else fpsEMA=fpsEMA+FPS_EMA_ALPHA*(raw-fpsEMA)end fpsSampleCount=fpsSampleCount+1
if fpsSampleCount>=FPS_WARMUP_SAMPLES then fpsAdaptiveWindow=MapFPSToWindow(fpsEMA)end end
function Driver:GetAdaptiveWindow()
return fpsAdaptiveWindow end
function Driver:GetFPSStatus()
local raw=GetFramerate and GetFramerate()or 0
return fpsEMA or raw,fpsAdaptiveWindow,raw end
function Driver:GetSpellQueueWindow()
local sqw=GetCVar and tonumber(GetCVar(_AN_S[5]))or 300
local sqwSec=math.max(0.10,math.min(0.45,(sqw or 300)/1000))
return math.max(sqwSec,fpsAdaptiveWindow)end
function Driver:GetItemCD(itemOrSlot)
if not itemOrSlot then return 999 end
local start,duration,enable
if itemOrSlot<=30 then start,duration,enable=GetInventoryItemCooldown(_AN_S[6],itemOrSlot)elseif C_Container and C_Container.GetItemCooldown then start,duration,enable=C_Container.GetItemCooldown(itemOrSlot)elseif GetItemCooldown then start,duration,enable=GetItemCooldown(itemOrSlot)end
if enable==1 or enable==true then if start and start>0 and duration and duration>0 then return math.max(0,start+duration-GetTime())end
return 0 end
return 999 end
function Driver:GetItemCount(itemID,includeBank,includeCharges)
if not itemID then return 0 end
if C_Item and C_Item.GetItemCount then return C_Item.GetItemCount(itemID,includeBank or false,includeCharges or false)or 0 elseif GetItemCount then return GetItemCount(itemID,includeBank or false,includeCharges or false)or 0 end
return 0 end
function Driver:GetEquippedItemID(slotID)
return GetInventoryItemID and GetInventoryItemID(_AN_S[6],slotID)or nil end
function Driver:CountEquippedItems(slotToItemID)
if type(slotToItemID)~=_AN_S[1] then return 0 end
local count=0
for slotID,expectedID in pairs(slotToItemID)do local equipped=self:GetEquippedItemID(slotID)
if equipped and equipped==expectedID then count=count+1 end end
return count end
local auraCacheTime=-1
local auraBuckets={}
local
function GetUnitAuraBucket(unit,filter)
local now=GetTime()
if now~=auraCacheTime then auraCacheTime=now end
local key=unit.."\0"..filter
local bucket=auraBuckets[key]
if not bucket then bucket={stamp=-1,byID={},byName={},pool={}}auraBuckets[key]=bucket end
if bucket.stamp==now then return bucket end bucket.stamp=now wipe(bucket.byID)wipe(bucket.byName)
local useModern=(C_UnitAuras and C_UnitAuras.GetAuraDataByIndex~=nil)
local pool=bucket.pool
local idx=0
for i=1,40 do local name,applications,duration,expirationTime,sourceUnit,spellId
if useModern then local data=C_UnitAuras.GetAuraDataByIndex(unit,i,filter)
if not data then break end name=data.name applications=data.applications duration=data.duration expirationTime=data.expirationTime sourceUnit=data.sourceUnit spellId=data.spellId elseif UnitAura then local _,cnt,_,dur,exp,src,_,_,sid name,_,cnt,_,dur,exp,src,_,_,sid=UnitAura(unit,i,filter)
if not name then break end applications=cnt duration=dur expirationTime=exp sourceUnit=src spellId=sid else break end idx=idx+1
local entry=pool[idx]
if not entry then entry={}pool[idx]=entry end
local stacks=(applications and applications>0)and applications or 1
local rem
if not duration or duration==0 then rem=999 else rem=math.max(0,(expirationTime or 0)-now)end entry.rem=rem entry.cnt=stacks entry.dur=duration or 0 entry.exp=expirationTime or 0 entry.src=sourceUnit
if spellId and not bucket.byID[spellId]then bucket.byID[spellId]=entry end
if name and not bucket.byName[name]then bucket.byName[name]=entry end end
return bucket end
local
function ScanUnitAura(unit,spellIdOrName,filter)
if not unit or not spellIdOrName or not UnitExists(unit)then return 0,0,0,0,nil end
local bucket=GetUnitAuraBucket(unit,filter)
local entry=(type(spellIdOrName)==_AN_S[3])and bucket.byID[spellIdOrName]or bucket.byName[spellIdOrName]
if entry then return entry.rem,entry.cnt,entry.dur,entry.exp,entry.src end
return 0,0,0,0,nil end
function Driver:GetBuff(unit,spellIdOrName,playerOnly)
local filter=playerOnly and _AN_S[7] or _AN_S[8]
return ScanUnitAura(unit,spellIdOrName,filter)end
function Driver:GetDebuff(unit,spellIdOrName,playerOnly)
local filter=playerOnly and _AN_S[9] or _AN_S[10]
return ScanUnitAura(unit,spellIdOrName,filter)end
function Driver:GetPlayerBuff(spellIdOrName,playerOnly)
return self:GetBuff(_AN_S[6],spellIdOrName,playerOnly)end
function Driver:GetPlayerDebuff(spellIdOrName)
return ScanUnitAura(_AN_S[6],spellIdOrName,_AN_S[10])end
function Driver:HasFear()
if not C_LossOfControl or not C_LossOfControl.GetActiveLossOfControlDataCountByUnit then return false end
local count=C_LossOfControl.GetActiveLossOfControlDataCountByUnit(_AN_S[6])or 0
for i=1,count do local data=C_LossOfControl.GetActiveLossOfControlDataByUnit(_AN_S[6],i)
if data and data.locType==_AN_S[11] then return true end end
return false end
function Driver:GetHPPercent(unit)unit=unit or _AN_S[4]
if not UnitExists(unit)then return 0 end
local cur=UnitHealth(unit)or 0
local max=UnitHealthMax(unit)or 0
if max<=0 then return 0 end
local pct=math.floor((cur/max)*1000)/10
return math.max(0,math.min(100,pct))end
function Driver:GetPowerPercent(unit,powerType)unit=unit or _AN_S[6] powerType=powerType or 0
local cur=UnitPower(unit,powerType)or 0
local max=UnitPowerMax(unit,powerType)or 0
if max<=0 then return 100 end
return(cur/max)*100 end
function Driver:GetRemainingCastTime(unit)unit=unit or _AN_S[6]
local name,_,_,startMS,endMS
if UnitCastingInfo then name,_,_,startMS,endMS=UnitCastingInfo(unit)end
if not name and unit==_AN_S[6] and CastingInfo then name,_,_,startMS,endMS=CastingInfo()end
if not name and UnitChannelInfo then name,_,_,startMS,endMS=UnitChannelInfo(unit)end
if not name and unit==_AN_S[6] and ChannelInfo then name,_,_,startMS,endMS=ChannelInfo()end
if not name or not endMS then return 0 end
return math.max(0,(endMS/1000)-GetTime())end
function Driver:GetTalentRank(tab,index,optionalName)
if not GetTalentInfo then return 0 end
local activeGroup=GetActiveTalentGroup and GetActiveTalentGroup(false)or 1
if optionalName and GetNumTalents then local num=GetNumTalents(tab,false)or 35
for i=1,num do local tName,_,_,_,rank=GetTalentInfo(tab,i,false,false,activeGroup)
if tName==optionalName then return rank or 0 end end end
local tName,_,_,_,rank=GetTalentInfo(tab,index,false,false,activeGroup)
if tName==nil then tName,_,_,_,rank=GetTalentInfo(tab,index)end
return rank or 0 end
local RANGE_CHECK_ITEMS={{range=5,items={37727}},{range=8,items={34368,63427}},{range=10,items={32321}},{range=15,items={33069,34722}},{range=20,items={10645}},{range=25,items={24268,31463}},{range=30,items={835,21713}},{range=35,items={24501}},{range=40,items={28767}},}
local
function CheckItemRangeSafe(itemID,unit)
if C_Item and C_Item.IsItemInRange then local res=C_Item.IsItemInRange(itemID,unit)
if res~=nil then return(res==true or res==1)end elseif IsItemInRange then local res=IsItemInRange(itemID,unit)
if res~=nil then return(res==true or res==1)end end
return nil end
local rangeCacheTime=-1
local rangeCacheMin={}
local rangeCacheMax={}
local
function ComputeRangeUncached(self,unit)
if LibStub then local lrc=LibStub(_AN_S[12],true)or LibStub(_AN_S[13],true)
if lrc and lrc.GetRange then local minR,maxR=lrc:GetRange(unit)
if maxR then return minR or 0,maxR end end end
if _G.WeakAuras and _G.WeakAuras.GetRange then local minR,maxR=_G.WeakAuras.GetRange(unit)
if maxR then return minR or 0,maxR end end
local prevRange=0
local anyChecked=false
for _,tier in ipairs(RANGE_CHECK_ITEMS)do for _,itemID in ipairs(tier.items)do local inR=CheckItemRangeSafe(itemID,unit)
if inR~=nil then anyChecked=true
if inR then return prevRange,tier.range end prevRange=tier.range break end end end
if self:IsSpellInRange(2136,unit)then return 0,20 elseif self:IsSpellInRange(2139,unit)then return 20,30 elseif self:IsSpellInRange(42842,unit)then return 30,36 end
if anyChecked then return prevRange,45 end
return 0,28 end
function Driver:GetRange(unit)unit=unit or _AN_S[4]
if not UnitExists(unit)then return nil,nil end
local now=GetTime()
if now~=rangeCacheTime then rangeCacheTime=now wipe(rangeCacheMin)wipe(rangeCacheMax)end
local cachedMax=rangeCacheMax[unit]
if cachedMax~=nil then return rangeCacheMin[unit],cachedMax end
local minR,maxR=ComputeRangeUncached(self,unit)rangeCacheMin[unit]=minR rangeCacheMax[unit]=maxR
return minR,maxR end
function Driver:GetUnitNPCID(unit)
if not unit or not UnitExists(unit)then return nil end
local guid=UnitGUID(unit)
if not guid then return nil end
local unitType,_,_,_,_,npcIDStr=strsplit("-",guid)
if unitType==_AN_S[14] or unitType==_AN_S[15] then return tonumber(npcIDStr)end
return nil end
function Driver:IsBoss(unit)unit=unit or _AN_S[4]
return UnitExists(unit)and UnitLevel(unit)==-1 end
function Driver:IsBossOrPriorityUnit(unit)
if not unit or not UnitExists(unit)then return false end
if UnitLevel(unit)==-1 then return true end
local npcID=self:GetUnitNPCID(unit)
return(npcID~=nil and self.PRIORITY_NPC_IDS[npcID]==true)end
function Driver:IsBossFight()
if IsEncounterInProgress and IsEncounterInProgress()then return true end
if self:IsBossOrPriorityUnit(_AN_S[4])or self:IsBossOrPriorityUnit(_AN_S[16])then return true end
local tName=UnitExists(_AN_S[4])and UnitName(_AN_S[4])or nil
if tName and(string.find(tName,_AN_S[17],1,true)or string.find(tName,_AN_S[18],1,true))then return true end
return false end
function Driver:GetAOECount(maxRangeYd,onlyBossOrPriority)maxRangeYd=maxRangeYd or 10
local count=0
for i=1,40 do local unit=_AN_S[19]..i
if UnitExists(unit)and UnitCanAttack(_AN_S[6],unit)and not UnitIsDead(unit)then if not onlyBossOrPriority or self:IsBossOrPriorityUnit(unit)then local _,maxR=self:GetRange(unit)
if maxR and maxR<=maxRangeYd then count=count+1 end end end end
return count end
local TTD_FREQ=0.5
local TTD_WINDOW_SEC=10
local TTD_MAX_SAMPLES=math.ceil(TTD_WINDOW_SEC/TTD_FREQ)
local ttdTicker=nil
local combatStartTime=0
local hpSamples={}
local sampleIdx=1
local trackedGUID=nil
local cachedTTD=999
local hpScale=10000
local
function RefreshHPScale()
local lvl=UnitLevel(_AN_S[6])or 80
if lvl>=90 then hpScale=100000 elseif lvl>=80 then hpScale=10000 elseif lvl>=70 then hpScale=100 else hpScale=1 end end
local
function NormalizeHealth(unit)
local cur=UnitHealth(unit)or 0
local max=UnitHealthMax(unit)or 0
local name=UnitName(unit)
if name==_AN_S[20] and cur>0.1*max then return math.max(0,math.ceil((cur-0.1*max)/hpScale))end
return math.ceil(cur/hpScale)end
local
function CalcTTD_AVG()
if#hpSamples<2 then return 999 end
local oldestIdx=(sampleIdx==#hpSamples)and 1 or(sampleIdx+1)
local curPt=hpSamples[sampleIdx]
local oldPt=hpSamples[oldestIdx]
local dHP=oldPt.hp-curPt.hp
local dt=curPt.t-oldPt.t
if dHP<=0 or dt<=0 then return 999 end
local res=curPt.hp*dt/dHP
if res<=0 or res==math.huge then return 999 end
return res end
local
function CalcTTD_LSE()
local n=#hpSamples
if n<2 then return 999 end
local sumX,sumY,sumXX,sumXY=0,0,0,0
for _,pt in ipairs(hpSamples)do sumX=sumX+pt.t sumY=sumY+pt.hp sumXX=sumXX+pt.t*pt.t sumXY=sumXY+pt.t*pt.hp end
local denom=sumXX-(sumX*sumX/n)
if denom==0 then return 999 end
local slope=(sumXY-(sumX*sumY/n))/denom
if slope>=0 then return 999 end
local res=hpSamples[sampleIdx].hp/(-slope)
if res<=0 or res==math.huge then return 999 end
return res end
local
function UpdateTTDSample()
if not UnitExists(_AN_S[4])or not UnitCanAttack(_AN_S[6],_AN_S[4])or UnitIsDead(_AN_S[4])then return end
local guid=UnitGUID(_AN_S[4])
if trackedGUID~=guid then wipe(hpSamples)sampleIdx=1 trackedGUID=guid cachedTTD=999 end hpSamples[sampleIdx]=hpSamples[sampleIdx]or{}hpSamples[sampleIdx].t=GetTime()-combatStartTime hpSamples[sampleIdx].hp=NormalizeHealth(_AN_S[4])
if(IsEncounterInProgress and IsEncounterInProgress())or UnitLevel(_AN_S[4])==-1 then cachedTTD=CalcTTD_LSE()else cachedTTD=CalcTTD_AVG()end sampleIdx=(sampleIdx%TTD_MAX_SAMPLES)+1 end
function Driver:GetTTD(targetHPPercent)
if not UnitExists(_AN_S[4])or UnitGUID(_AN_S[4])~=trackedGUID then return 999 end
if not targetHPPercent or type(targetHPPercent)~=_AN_S[3] or targetHPPercent==0 then return cachedTTD end
if targetHPPercent<0 or targetHPPercent>99 then return 999 end
local maxScaled=(UnitHealthMax(_AN_S[4])or 0)/hpScale
local curScaled=(UnitHealth(_AN_S[4])or 0)/hpScale
if curScaled<=0 then return 999 end
local remainScaled=curScaled-(targetHPPercent/100)*maxScaled
if remainScaled<=0 then return 0 end
return cachedTTD*remainScaled/curScaled end
local PAUSE_FOOD_BUFFS={[_AN_S[21]]=true,[_AN_S[22]]=true,[_AN_S[23]]=true,[_AN_S[24]]=true,[_AN_S[25]]=true,[_AN_S[26]]=true,[_AN_S[27]]=true,[_AN_S[28]]=true,}
local PAUSE_SAFE_BUFFS={[_AN_S[29]]=true,[_AN_S[30]]=true,}
local PAUSE_STOP_DEBUFFS={[_AN_S[29]]=true,[_AN_S[31]]=true,[_AN_S[32]]=true,}
local ALLOWED_CHANNEL_SPELLS={[_AN_S[33]]=true,[_AN_S[34]]=true,[_AN_S[35]]=true,[_AN_S[36]]=true,[_AN_S[37]]=true,[_AN_S[38]]=true,[_AN_S[39]]=true,[_AN_S[40]]=true,[_AN_S[41]]=true,[_AN_S[42]]=true,[_AN_S[43]]=true,[_AN_S[44]]=true,}Driver.BOSS_INTERRUPT_CASTS={[_AN_S[45]]=true,[_AN_S[46]]=true,[_AN_S[47]]=true,[_AN_S[48]]=true,}
function Driver:AddBossInterruptCasts(nameList)
if type(nameList)~=_AN_S[1] then return end
for _,spellName in ipairs(nameList)do self.BOSS_INTERRUPT_CASTS[spellName]=true end end
local
function HasAnyAuraInSet(unit,nameSet,filter)
if not UnitExists(unit)then return false end
local bucket=GetUnitAuraBucket(unit,filter)
local byName=bucket.byName
for name in pairs(nameSet)do if byName[name]then return true end end
return false end
function Driver:ShouldPauseGlobal()
if UnitIsDeadOrGhost(_AN_S[6])then return true,_AN_S[49] end
if SpellIsTargeting and SpellIsTargeting()then return true,_AN_S[50] end
if UnitInVehicle and UnitHasVehicleUI and UnitInVehicle(_AN_S[6])and UnitHasVehicleUI(_AN_S[6])then return true,_AN_S[51] end
local inInstance=IsInInstance and IsInInstance()or false
if not inInstance then if(IsFlying and IsFlying())or(IsMounted and IsMounted())then return true,_AN_S[52] end end
local channelName
if UnitChannelInfo then channelName=UnitChannelInfo(_AN_S[6])elseif ChannelInfo then channelName=ChannelInfo()end
if channelName and not ALLOWED_CHANNEL_SPELLS[channelName]then return true,_AN_S[53] end
if(not inInstance)and HasAnyAuraInSet(_AN_S[6],PAUSE_FOOD_BUFFS,_AN_S[8])then return true,_AN_S[54] end
if HasAnyAuraInSet(_AN_S[6],PAUSE_SAFE_BUFFS,_AN_S[8])then return true,_AN_S[55] end
if HasAnyAuraInSet(_AN_S[6],PAUSE_STOP_DEBUFFS,_AN_S[10])then return true,_AN_S[56] end
return false,nil end
function Driver:HasMagicReflect(unit)unit=unit or _AN_S[4]
if not UnitExists(unit)then return false end
if self:GetBuff(unit,_AN_S[57],false)>0 then return true end
if self:GetBuff(unit,22067,false)>0 then return true end
return false end
local stopCastCacheTime=-1
local stopCastCacheValue=999
local
function CheckUnitBossInterruptCast(unit,now,maxRangeYd)
if not UnitExists(unit)or not UnitCanAttack(_AN_S[6],unit)or UnitIsDead(unit)then return 999 end
local spellName,_,_,_,endTimeMS
if UnitCastingInfo then spellName,_,_,_,endTimeMS=UnitCastingInfo(unit)end
if not spellName or not Driver.BOSS_INTERRUPT_CASTS[spellName]or not endTimeMS then return 999 end
if maxRangeYd and unit~=_AN_S[4] then local _,maxR=Driver:GetRange(unit)
if maxR and maxR>maxRangeYd then return 999 end end
return math.max(0,(endTimeMS/1000)-now)end
function Driver:GetBossInterruptRemaining(maxRangeYd)
local now=GetTime()
if now==stopCastCacheTime then return stopCastCacheValue end maxRangeYd=maxRangeYd or 45
local minRem=999
local r=CheckUnitBossInterruptCast(_AN_S[4],now,maxRangeYd)
if r<minRem then minRem=r end r=CheckUnitBossInterruptCast(_AN_S[16],now,maxRangeYd)
if r<minRem then minRem=r end
for i=1,5 do r=CheckUnitBossInterruptCast(_AN_S[58]..i,now,maxRangeYd)
if r<minRem then minRem=r end end
if minRem>=999 then for i=1,40 do r=CheckUnitBossInterruptCast(_AN_S[19]..i,now,maxRangeYd)
if r<minRem then minRem=r end end end stopCastCacheTime=now stopCastCacheValue=minRem
return minRem end
function Driver:ShouldStopCast(castTimeSec)castTimeSec=castTimeSec or 0
if self:GetBossInterruptRemaining(45)<(castTimeSec+0.4)then return true end
return false end
function Driver:ShouldHoldCast(spellNameOrID,customCastSec)
local ct=customCastSec or self:GetSpellCastTime(spellNameOrID,0)
return self:ShouldStopCast(ct)end
local targetCombatStartByGUID={}
local targetCombatCount=0
local TARGET_COMBAT_LIMIT=64
local reanchorTargetGUID=nil
local reanchorWasAttackable=nil
local reanchorDoneThisCombat=false
local
function CheckBossEngageReanchor()
if not UnitAffectingCombat(_AN_S[6])then reanchorDoneThisCombat=false reanchorTargetGUID=nil reanchorWasAttackable=nil
return end
if reanchorDoneThisCombat or not UnitExists(_AN_S[4])then return end
local guid=UnitGUID(_AN_S[4])
local attackable=UnitCanAttack(_AN_S[6],_AN_S[4])and true or false
if guid~=reanchorTargetGUID then reanchorTargetGUID=guid reanchorWasAttackable=attackable
return end
if attackable==reanchorWasAttackable then return end reanchorWasAttackable=attackable
if not attackable then return end
if UnitLevel(_AN_S[4])==-1 and UnitHealth(_AN_S[4])==UnitHealthMax(_AN_S[4])then local now=GetTime()reanchorDoneThisCombat=true combatStartTime=now
if guid then targetCombatStartByGUID[guid]=now end end end
function Driver:GetCombatTime()
if not UnitAffectingCombat(_AN_S[6])then return 0 end CheckBossEngageReanchor()
if combatStartTime<=0 then combatStartTime=GetTime()end
return math.max(0,GetTime()-combatStartTime)end
function Driver:GetTargetCombatTime(unit)unit=unit or _AN_S[4]
if not UnitAffectingCombat(_AN_S[6])or not UnitExists(unit)or not UnitAffectingCombat(unit)then return 0 end
if unit==_AN_S[4] then CheckBossEngageReanchor()end
local guid=UnitGUID(unit)
if not guid then return 0 end
local now=GetTime()
local started=targetCombatStartByGUID[guid]
if not started then if targetCombatCount>=TARGET_COMBAT_LIMIT then wipe(targetCombatStartByGUID)targetCombatCount=0 end targetCombatStartByGUID[guid]=now targetCombatCount=targetCombatCount+1
return 0 end
return math.max(0,now-started)end
local RACIAL_CANDIDATES={{race=_AN_S[59],name=_AN_S[60],ids={26297}},{race="Orc",name=_AN_S[61],ids={20572,33697,33702}},{race=_AN_S[62],name=_AN_S[63],ids={20599}},{race=_AN_S[64],name=_AN_S[65],ids={20594}},}
local racialChecked=false
local racialName=nil
local racialID=nil
function Driver:GetRacialAbility()
if not racialChecked then racialChecked=true
local _,raceFile=UnitRace(_AN_S[6])
for _,entry in ipairs(RACIAL_CANDIDATES)do if(not entry.race)or(raceFile==entry.race)then for _,sid in ipairs(entry.ids)do if self:IsPlayerSpell(sid)then racialName=entry.name racialID=sid break end end
if racialName then break end
if self:IsPlayerSpell(entry.name)then racialName=entry.name racialID=entry.ids[1]break end end end end
return racialName,racialID end
function Driver:IsRacialReady()
local name,sid=self:GetRacialAbility()
if not name then return false end
return self:GetSpellCD(sid or name)<=self:GetSpellQueueWindow()end
function Driver:GetInterruptible(unit,threshold)unit=unit or _AN_S[4] threshold=threshold or 0.35
if not UnitExists(unit)or not UnitCanAttack(_AN_S[6],unit)or UnitIsDead(unit)then return false,nil,0 end
local now=GetTime()
if UnitCastingInfo then local name,_,_,startMS,endMS,_,_,notInterruptible=UnitCastingInfo(unit)
if name and startMS and endMS and endMS>startMS then if notInterruptible then return false,name,math.max(0,endMS/1000-now)end
local total=(endMS-startMS)/1000
local elapsed=math.max(0,now-startMS/1000)
local remain=math.max(0,endMS/1000-now)
return(elapsed/total>=threshold),name,remain end end
if UnitChannelInfo then local name,_,_,startMS,endMS,_,notInterruptible=UnitChannelInfo(unit)
if name and startMS and endMS and endMS>startMS then if notInterruptible then return false,name,math.max(0,endMS/1000-now)end
local elapsed=math.max(0,now-startMS/1000)
local remain=math.max(0,endMS/1000-now)
return(elapsed>=threshold),name,remain end end
return false,nil,0 end
local glyphCacheDirty=true
local glyphCacheByID={}
local glyphCacheByName={}
local glyphCacheFoundAny=false
local lastGlyphRetryTime=0
local
function RefreshGlyphCache()wipe(glyphCacheByID)wipe(glyphCacheByName)glyphCacheDirty=false glyphCacheFoundAny=false
if not GetGlyphSocketInfo then return end
local numSockets=(GetNumGlyphSockets and GetNumGlyphSockets())or 6
local activeGroup=(GetActiveTalentGroup and GetActiveTalentGroup(false))or 1
for i=1,numSockets do local enabled,_,r3,r4=GetGlyphSocketInfo(i,activeGroup)
local glyphSpellID=(type(r4)==_AN_S[3] and r4>=1000)and r4 or((type(r3)==_AN_S[3] and r3>=1000)and r3)or nil
if enabled and glyphSpellID then glyphCacheFoundAny=true glyphCacheByID[glyphSpellID]=true
local sName=Driver:GetSpellName(glyphSpellID)
if sName and sName~=""then glyphCacheByName[sName]=true end end end end
function Driver:IsUsingGlyph(glyphNameOrID)
if not glyphNameOrID then return false end
if glyphCacheDirty or(not glyphCacheFoundAny and(GetTime()-lastGlyphRetryTime)>=3.0)then lastGlyphRetryTime=GetTime()RefreshGlyphCache()end
if type(glyphNameOrID)==_AN_S[3] then return glyphCacheByID[glyphNameOrID]==true end
if glyphCacheByName[glyphNameOrID]then return true end
for cachedName in pairs(glyphCacheByName)do if string.find(cachedName,glyphNameOrID,1,true)then return true end end
return false end Driver.POTION_OPTIONS={{key=_AN_S[66],label=_AN_S[67],itemID=nil,itemName=nil},{key=_AN_S[68],label=_AN_S[69],itemID=40211,itemName=_AN_S[69]},{key=_AN_S[70],label=_AN_S[71],itemID=40212,itemName=_AN_S[71]},{key=_AN_S[72],label=_AN_S[73],itemID=40093,itemName=_AN_S[73]},{key=_AN_S[74],label=_AN_S[75],itemID=33448,itemName=_AN_S[75]},}
function Driver:EnsureCommonBurstDefaults()
if not AN.db then return end AN.db.commonBurst=AN.db.commonBurst or{enabled=true,items={}}AN.db.commonBurst.items=AN.db.commonBurst.items or{}
local items=AN.db.commonBurst.items
if items.gloves==nil then items.gloves=true end
if items.trinket1==nil then items.trinket1=true end
if items.trinket2==nil then items.trinket2=true end
local rName=self:GetRacialAbility()
if not rName then items.racial=false elseif items.racial==nil then items.racial=true end
if not AN.db.commonPotion then AN.db.commonPotion=_AN_S[66] end end
function Driver:HasEngineeringGloves()
if not GetInventoryItemID or not GetInventoryItemID(_AN_S[6],10)then return false end
if GetInventoryItemCooldown then local _,_,enable=GetInventoryItemCooldown(_AN_S[6],10)
return(enable==1 or enable==true)end
return false end
function Driver:GetCommonBurstEntries(apl)self:EnsureCommonBurstDefaults()
local entries={}
if apl and type(apl.burstSkills)==_AN_S[1] then for _,sk in ipairs(apl.burstSkills)do if sk.key and sk.label then local icon=sk.icon or(sk.spellID and self:GetSpellIcon(sk.spellID))or self:GetSpellIcon(sk.label)table.insert(entries,{key=sk.key,label=sk.label,kind=_AN_S[76],spellID=sk.spellID,icon=icon,desc=sk.desc,available=true,})end end end
local
function GetSlotIcon(slotID,fallbackIcon)
local tex=GetInventoryItemTexture and GetInventoryItemTexture(_AN_S[6],slotID)
return tex or fallbackIcon end
if self:HasEngineeringGloves()then table.insert(entries,{key=_AN_S[77],label=_AN_S[78],kind=_AN_S[79],slotID=10,icon=GetSlotIcon(10,132962),available=true})end table.insert(entries,{key=_AN_S[80],label=_AN_S[81],kind=_AN_S[79],slotID=13,icon=GetSlotIcon(13,136243),available=true})table.insert(entries,{key=_AN_S[82],label=_AN_S[83],kind=_AN_S[79],slotID=14,icon=GetSlotIcon(14,136243),available=true})
local rName,rID=self:GetRacialAbility()
if rName then local rIcon=self:GetSpellIcon(rID or rName)table.insert(entries,{key=_AN_S[84],label=_AN_S[85]..rName,kind=_AN_S[84],spellID=rID,icon=rIcon,available=true})end
return entries end
function Driver:IsBurstEnabled()self:EnsureCommonBurstDefaults()
return AN.db and AN.db.commonBurst and AN.db.commonBurst.enabled==true end
function Driver:IsAOEEnabled()
if not AN.db then return false end
local apl=AN.GetActiveAPL and AN:GetActiveAPL()or nil
if apl and apl.id then AN.db.aoeByAPL=AN.db.aoeByAPL or{}
local saved=AN.db.aoeByAPL[apl.id]
if saved~=nil then return saved==true end
return apl.defaultAOE==true end
return AN.db.aoeEnabled==true end
function Driver:SetAOEEnabled(flag)
if not AN.db then return end
local val=(flag==true)
local apl=AN.GetActiveAPL and AN:GetActiveAPL()or nil
if apl and apl.id then AN.db.aoeByAPL=AN.db.aoeByAPL or{}AN.db.aoeByAPL[apl.id]=val end AN.db.aoeEnabled=val end
function Driver:IsBurstItemEnabled(key)
if not self:IsBurstEnabled()then return false end
local items=AN.db.commonBurst.items
if key==_AN_S[84] then if not self:GetRacialAbility()then return false end
return items.racial==true end
if items[key]==nil then return true end
return items[key]==true end
function Driver:GetSelectedPotion()
local pKey=(AN.db and AN.db.commonPotion)or _AN_S[66]
if pKey==_AN_S[66] then return nil end
for _,opt in ipairs(self.POTION_OPTIONS)do if opt.key==pKey then return opt end end
return nil end
function Driver:BuildBurstPrefix()
local lines={}
if self:IsBurstEnabled()then if self:IsBurstItemEnabled(_AN_S[77])and self:HasEngineeringGloves()then table.insert(lines,_AN_S[86])end
if self:IsBurstItemEnabled(_AN_S[80])then table.insert(lines,_AN_S[87])end
if self:IsBurstItemEnabled(_AN_S[82])then table.insert(lines,_AN_S[88])end
if self:IsBurstItemEnabled(_AN_S[84])then local rName=self:GetRacialAbility()
if rName then table.insert(lines,_AN_S[89]..rName.._AN_S[90])table.insert(lines,_AN_S[89]..rName)end end end
local pot=self:GetSelectedPotion()
if pot and pot.itemName then table.insert(lines,_AN_S[91]..pot.itemName)end
if#lines==0 then return""end
return _AN_S[92]..table.concat(lines,"\n").."\n"end
function Driver:HasAnyCommonBurstReady()
if not self:IsBossFight()then return false end
if self:IsBurstEnabled()then if self:IsBurstItemEnabled(_AN_S[77])and self:HasEngineeringGloves()and self:GetItemCD(10)<=0 then return true end
if self:IsBurstItemEnabled(_AN_S[80])and self:GetItemCD(13)<=0 then return true end
if self:IsBurstItemEnabled(_AN_S[82])and self:GetItemCD(14)<=0 then return true end
if self:IsBurstItemEnabled(_AN_S[84])and self:IsRacialReady()then return true end end
local pot=self:GetSelectedPotion()
if pot and pot.itemID and self:GetItemCount(pot.itemID)>0 and self:GetItemCD(pot.itemID)<=0 then return true end
return false end
function Driver:Init()RefreshHPScale()RefreshGlyphCache()self:EnsureCommonBurstDefaults()
if not fpsTicker and C_Timer and C_Timer.NewTicker then fpsTicker=C_Timer.NewTicker(FPS_UPDATE_INTERVAL,UpdateFPSAdaptiveWindow)end
if C_Item and C_Item.RequestLoadItemDataByID then for _,tier in ipairs(RANGE_CHECK_ITEMS)do for _,itemID in ipairs(tier.items)do C_Item.RequestLoadItemDataByID(itemID)end end end
local evtFrame=CreateFrame(_AN_S[93])evtFrame:RegisterEvent(_AN_S[94])evtFrame:RegisterEvent(_AN_S[95])evtFrame:RegisterEvent(_AN_S[96])evtFrame:RegisterEvent(_AN_S[97])evtFrame:RegisterEvent(_AN_S[98])evtFrame:RegisterEvent(_AN_S[99])
local
function TryRegisterEvent(frame,ev)
if not C_EventUtils or not C_EventUtils.IsEventValid or C_EventUtils.IsEventValid(ev)then frame:RegisterEvent(ev)end end TryRegisterEvent(evtFrame,_AN_S[100])TryRegisterEvent(evtFrame,_AN_S[101])TryRegisterEvent(evtFrame,_AN_S[102])evtFrame:SetScript(_AN_S[103],function(_,event)
if event==_AN_S[96] then wipe(hpSamples)sampleIdx=1 trackedGUID=nil cachedTTD=999 rangeCacheTime=-1
for _,b in pairs(auraBuckets)do b.stamp=-1 end elseif event==_AN_S[94] then combatStartTime=GetTime()reanchorDoneThisCombat=false reanchorTargetGUID=nil reanchorWasAttackable=nil wipe(targetCombatStartByGUID)targetCombatCount=0 wipe(hpSamples)sampleIdx=1 trackedGUID=nil cachedTTD=999
if not ttdTicker and C_Timer and C_Timer.NewTicker then ttdTicker=C_Timer.NewTicker(TTD_FREQ,UpdateTTDSample)end elseif event==_AN_S[95] then if ttdTicker then ttdTicker:Cancel()ttdTicker=nil end combatStartTime=0 reanchorDoneThisCombat=false reanchorTargetGUID=nil reanchorWasAttackable=nil wipe(targetCombatStartByGUID)targetCombatCount=0 cachedTTD=999 elseif event==_AN_S[97] then RefreshHPScale()else glyphCacheDirty=true end end)end
