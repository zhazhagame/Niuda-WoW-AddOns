local AddonName,ns=...
local _AN_S=(function(t,k)local r,c,g={},string.char,table.concat for i=1,#t do local a,o=t[i],{} for j=1,#a do o[j]=c((a[j]-k-j*13)%256) end r[i]=g(o) end return r end)({{32,232,242,1},{38,26,42,55,33,34,49,72,72,100,135,32,207,238,69,17,33,228,16,19,42,30,46,59,18,31,62,79,92,105,21,249,4,60,7,31,98,67,24,142,70,109,177,135,117,111,114,45},{237,252,18,37,35,61},{248,6,18,22},{36,31,7,31},{240,38,50,69,81,71,57,87,93,128,149,152,154,129,212,225,224},{36,31,24,40},{240,38,50,69,81,71,90,113,119,136,92,105,170,129,180,193,192},{21,38,15,35},{240,38,50,69,81,71,42,53,66,81,90,141,154,153},{28,44,22,38},{240,38,50,69,81,71,62,87,91,121,125,141,165,178,191,176,211,217,194,245,2,1},{240,38,50,69,81,71,62,87,91,121,125,141,165,178,142,193,206,205},{30,24,38,61,67},{16,44,50,52,82,84,103,115},{26,35,37,74,67,93},{24,44,49,51,67,93},{144,90,68,183,147,118,221,141,194,4,208,226,46,8,235,82,2,14,122,46,80,170,132,97,199,166,174,241,157,205,21,199,242,60,236,248,100,24,58,138,112,105,179,103,149,218,173,163,1,188,217,48,10,245,228,216,232,245,204,217,28,41,8,21},{247,248,11,22},{1,248,22,29,45,46,67},{250,9,13,22,49,63},{242,12,18,37,35,61},{1,248,22,35,39,58,74},{252,6,11,38,35},{250,248,16,18,34,52,70},{238,252,5,37,38,54,70,78,89,103,128},{238,9,25,26,34},{253,255,5,30,31,57},{253,39,41,61,74,60,109,106,135,132,131,162,180,183,207,228},{143,110,118,183,157,107,222,185,205,4,234,227,45,225,15,84,39,29,123,54,83,170,132,111,94,82,98,111,70,83,150,163,130,143},{143,110,118,186,101,120,223,194,192,5,182,185,46,214,29,82,21,69,122,65,53,159,133,98,201,172,170,237,206,177,21,237,4,60,19,41,97,11,26},{8,223,233,36,9,20,29,120,60,71,90,102,111,119},{13,38,50,55,71,82},{30,38,43,56,74,80},{143,117,110,184,108,154,221,143,187,5,181,196,43,10,18},{38,26,42,55,14,27,94,107,66,79,17,245,198,56,240,28,246,249},{38,26,42,55,68,81,45,58,71,84,18,211,200,56,225,9,246,249},{22,38,39,60},{144,65,68,185,97,168,221,160,208,5,204,192,42,16,237,84,55,53,121,88,96},{38,26,42,55,68,81,91,104,66,79,21,205,199,56,14,7,246,249},{38,26,42,55,14,27,94,107,66,79,20,224,233,60,244,238,105,67,28,134,61,106,174,96,120,212,134,177,5,223,185,185,188},{21,28,61,2},{21,28,61,3},{30,41,45,56,69,80,106,80,119,152,94},{146,94,106,182,109,124,223,136,191,8,192,231,102,133},{11,38,41,28,67,100},{142,111,87,182,143,137,24,70,97,100,76,32,201,0,73,1,40},{30,41,45,56,69,80,106,80,119,152},{146,94,106,182,109,124,223,136,191,8,192,231,102,132},{145,75,108,183,145,128,231,193,172,78,141,167,175,200,128,216,223,0,180,221,148,71,81,190,118,157,58,236,150,164,95,158,184,192,217,145,233,240,17,215,210,251,178,101,111,220,148,187,88,71,26,201,228,123,151,214,240,248,17,201,23,50,53,253,38,221,144,154,7,191,230,131,65,27,248,93,68,30,133,83,60,231,3,66,92,100,125,53,131,158,161,105,156,156},{237,3,9,18,48},{207,42,169,136,144,211,166,195,246,215,230,40,2,237,220,208,224,237,196,209,18,31,46,59,7,98,120,123},{144,83,110,184,153,124,221,179,172},{28,28,55,54,82},{29,43,37,69,83,94},{145,65,122,183,94,108,53,42,133,63,168,89,46,250,6,82,9,24,125,53,92,248,237,72,2,107,28,74,101,104,25,209,248,148,137,228,158,7,184,138,111,82,177,98,115,52,80,89,87,76,167},{38,26,42,55,14,27,94,107,66,79,20,248,214,59,1,249,94,63,65,29,32},{38,26,42,55,68,81,45,58,71,84,17,240,248,57,250,239,95,8,48,29,32},{144,78,100,182,106,164,225,138,159,4,233,204,43,220,237,85,251,19,120,89,72,162,98,89,35,63,72},{14,28,38,70,69},{143,70,115,184,114,147,221,150,207,3,231,221,53,15,250},{202,215,64,52,68,81,94,107,118,80,92,105,117,180,206,214,239,3,6,193,219,219,174,94,117,212,184,137,54,82,80,34,207,10,77,8,43,115,70,99,153,124,122,194,131,149,230,170,217},{202,215,64,52,68,81,94,107,118,80,92,105,117,180,206,214,239,167,8,16,21,34,52,58,94,97,28,54,54,8,236,189,47,231,19,145,173,171,126,63,52,164,77,117,204,140,186,245,157,228,25,255,248,66,246,36},{202,215,64,52,68,81,94,107,118,80,92,105,117,180,206,214,239,167,0,16,17,38,68,71,2,28,28,242,170,164,21,235,228,119,147,145,102,50,59,142,70,64,177,138,117,216,185,162,0,177,180,41,209,24,77,16,64,117,60,48,154,128,93,196,167,165},{202,215,64,52,68,81,94,107,118,80,92,105,117,180,206,214,239,167,255,6,39,219,4,187,110,120,229,157,196,97,172,175,106,134,132,237,225,241,254,11,24,35,253,9,22,34,97,123,131,156,84,172,179,212,154,149,190,117,40,50,159,87,126,27,102,105,36,62,62,19,230,3,57,28,26,97,45,57,133,60,75,174,87,142,215,143,182,53,83,79,107,105,136},{202,215,64,52,68,81,94,107,118,80,92,105,117,180,206,214,239,167,245,16,19,219,4,187,110,120,229,157,196,97,172,175,106,132,132,89,44,73,127,98,96,163,132,108,203,164,158,45,91,118,121,97,53,222,21,94,22,61},{202,215,64,52,68,81,94,107,118,80,92,105,117,180,206,214,239,167,6,6,33,32,60,81,84,15,41,41,255,170,189,36,7,5,74,251,254,115,27,98,151,90,138,191,134,122,228,202,167,14,241,239,50,19,246,90,50,73,129,88,110},{217,24,57,69,77,89,97,122},{217,24,50,58,83},{235,12,24,32,44,52,77},{240,41,37,62,67},{235,251,8,32,44,74,68,84,83,99,113,125},{250,3,5,42,35,61,87,81,97,102,117,135},{235,250,24,26,52,48,87,89,83,107,113,135,154,178,167,191,201,220,228,0,241,3,9,35,41,52,64},{250,3,5,42,35,61,87,89,83,107,113,135,154,178,181,189,190,200,232,230},{249,37,9,71,67,89,108},{143,110,118,182,104,139,224,194,207,63,168,156,172,185,144,157,224,237,204,217,211,46,68,71,209,171,136,241,189,201,21,204,219,64,248,31,158,7,251,11,24,239,252,61,74,89,102,104,63,154,145,189,192,74,36,253,106,77,47,142,59,104,240,12,75,101,109,134,62,19,230,3,57,28,26,104,66,28,131,45,60},{235,44,56,57,77,93},{254,32,56,61,67},{29,43,54,58,76,82}},157)
local AN={}ns.AN=AN _G.AutoNiu=AN AN.AddonName=AddonName AN.Version=_AN_S[1] AN.Title=_AN_S[2]..AN.Version AN.APLList={}AN.APLByID={}AN.DEFAULTS={enabled=true,aoeEnabled=false,aoeByAPL={},triggerKey="F8",triggerKey2="",aoeKey="",switchKey="F7",locked=false,alwaysShowHUD=true,showQuickBar=true,hudPoint={_AN_S[3],_AN_S[3],0,-140},quickBarPoint=nil,hudSize=56,showHistory=true,showKeyText=true,showHUDTooltip=true,showNiudaLogo=true,showMinimap=true,minimapAngle=192,tickInterval=0.04,selectedAPL={},aplConfig={},commonBurst={enabled=true,items={gloves=true,trinket1=true,trinket2=true,},},commonPotion=_AN_S[4],}
function AN:GetFont()
local locale=GetLocale and GetLocale()or _AN_S[5]
if locale==_AN_S[5] then return _AN_S[6] elseif locale==_AN_S[7] then return _AN_S[8] elseif locale==_AN_S[9] then return _AN_S[10] elseif locale==_AN_S[11] then return _AN_S[12] end
return STANDARD_TEXT_FONT or _AN_S[13] end
function AN:Print(msg)print(self.Title.."："..tostring(msg))end
function AN:PlayClickSound()
if PlaySound and SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON then PlaySound(SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON)end end
local
function CopyDefaults(src,dst)
if type(dst)~=_AN_S[14] then dst={}end
for k,v in pairs(src)do if type(v)==_AN_S[14] then dst[k]=CopyDefaults(v,dst[k])elseif dst[k]==nil then dst[k]=v end end
return dst end
function AN:EnsureAPLConfig(apl)
if not self.db or not apl or not apl.id then return{}end self.db.aplConfig[apl.id]=self.db.aplConfig[apl.id]or{}
local cfg=self.db.aplConfig[apl.id]
if type(apl.options)==_AN_S[14] then for _,opt in ipairs(apl.options)do if opt.key and cfg[opt.key]==nil then cfg[opt.key]=opt.default end end end
return cfg end
function AN:RegisterAPL(specDef)
if type(specDef)~=_AN_S[14] or not specDef.id or type(specDef.Evaluate)~=_AN_S[15] then return false end
local _,playerClass=UnitClass(_AN_S[16])
if specDef.class and playerClass and specDef.class~=playerClass then return false end
if self.APLByID[specDef.id]then return false end
local normalizedActions={}
if type(specDef.actions)==_AN_S[14] then for i,act in ipairs(specDef.actions)do local aID=act.id or act[1]
local aType=act.type or act[2]
local aVal=act.value or act[3]
local aIcon=act.icon or act[4]
local aDisplaySpell=act.displaySpell or act[5]
if aID and aType and(aVal~=nil or type(act.macroBuilder)==_AN_S[15])then table.insert(normalizedActions,{id=tonumber(aID)or i,type=tostring(aType),value=aVal or"",macroBuilder=act.macroBuilder,icon=aIcon,displaySpell=aDisplaySpell,})end end end specDef.normalizedActions=normalizedActions table.insert(self.APLList,specDef)self.APLByID[specDef.id]=specDef
if self.db then self:EnsureAPLConfig(specDef)end
return true end
function AN:GetPrimaryTalentTab()
if not GetTalentTabInfo then return nil end
local activeGroup=GetActiveTalentGroup and GetActiveTalentGroup(false)or 1
local bestTab,bestPts=nil,0
for tab=1,3 do local _,_,r3,_,r5=GetTalentTabInfo(tab,false,false,activeGroup)
local pts=(type(r5)==_AN_S[17] and r5)or(type(r3)==_AN_S[17] and r3)or 0
if pts>bestPts then bestPts=pts bestTab=tab end end
return bestTab end
function AN:GetSpecMatchedAPL()
if#self.APLList==0 then return nil end
local bestTab=self:GetPrimaryTalentTab()
if bestTab then for _,apl in ipairs(self.APLList)do if apl.specTab==bestTab then return apl end end end
return nil end
function AN:GetActiveAPL()
if#self.APLList==0 then return nil end
local _,playerClass=UnitClass(_AN_S[16])
local savedID=self.db and playerClass and self.db.selectedAPL[playerClass]
if savedID and self.APLByID[savedID]then return self.APLByID[savedID]end
if#self.APLList>1 then local matched=self:GetSpecMatchedAPL()
if matched then return matched end end
return self.APLList[1]end
function AN:AutoSwitchAPLBySpec(silent)
if#self.APLList<=1 then self:ApplySpellQueueWindow()
return end
local matched=self:GetSpecMatchedAPL()
if not matched then self:ApplySpellQueueWindow()
return end
local _,playerClass=UnitClass(_AN_S[16])
local prevID=self.db and playerClass and self.db.selectedAPL[playerClass]
if prevID==matched.id then self:ApplySpellQueueWindow(matched)
return end
if self.db and playerClass then self.db.selectedAPL[playerClass]=matched.id end
local cfg=self:EnsureAPLConfig(matched)
if matched.OnInit then matched.OnInit(cfg,self.Driver)end self:ApplySpellQueueWindow(matched)
if self.Engine then self.Engine:ActivateAPL(matched,cfg)end
if self.RefreshConfigUI then self:RefreshConfigUI()end
if not silent then self:Print(_AN_S[18]..(matched.name or matched.id).."|r")end end
function AN:IsRangedSpec(apl)apl=apl or self:GetActiveAPL()
local _,cls=UnitClass(_AN_S[16])
if cls==_AN_S[19] or cls==_AN_S[20] or cls==_AN_S[21] or cls==_AN_S[22] then return true end
if cls==_AN_S[23] or cls==_AN_S[24] or cls==_AN_S[25] or cls==_AN_S[26] then return false end
if cls==_AN_S[27] then if apl and apl.specTab then return apl.specTab~=2 end
if GetTalentTabInfo then local bestTab,bestPts=1,-1
for tab=1,3 do local _,_,_,_,pts=GetTalentTabInfo(tab)
if type(pts)==_AN_S[17] and pts>bestPts then bestPts=pts bestTab=tab end end
return bestTab~=2 end
return false end
if cls==_AN_S[28] then if apl and apl.specTab then return apl.specTab~=2 end
if GetTalentTabInfo then local bestTab,bestPts=1,-1
for tab=1,3 do local _,_,_,_,pts=GetTalentTabInfo(tab)
if type(pts)==_AN_S[17] and pts>bestPts then bestPts=pts bestTab=tab end end
return bestTab~=2 end
return true end
return false end
function AN:ApplySpellQueueWindow(apl)
if not SetCVar or(InCombatLockdown and InCombatLockdown())then return end
local targetMS=self:IsRangedSpec(apl)and 300 or 100
local curMS=GetCVar and tonumber(GetCVar(_AN_S[29]))or nil
if curMS~=targetMS then SetCVar(_AN_S[29],targetMS)end end
function AN:SelectAPL(aplID)
if#self.APLList==0 then return end
local target=aplID and self.APLByID[aplID]
if not target then local cur=self:GetActiveAPL()
local nextIdx=1
for i,apl in ipairs(self.APLList)do if apl==cur then nextIdx=(i%#self.APLList)+1 break end end target=self.APLList[nextIdx]end
if not target then return end
local _,playerClass=UnitClass(_AN_S[16])
if self.db and playerClass then self.db.selectedAPL[playerClass]=target.id end
local cfg=self:EnsureAPLConfig(target)
if target.OnInit then target.OnInit(cfg,self.Driver)end self:ApplySpellQueueWindow(target)
if self.Engine then self.Engine:ActivateAPL(target,cfg)end
if self.RefreshConfigUI then self:RefreshConfigUI()end self:Print(_AN_S[30]..(target.name or target.id).."|r")end
function AN:SetEnabled(flag)
if not self.db then return end self.db.enabled=flag and true or false
if self.Engine then self.Engine:SetEnabled(self.db.enabled)end
if self.HUD then self.HUD:RefreshState()end
if self.RefreshConfigUI then self:RefreshConfigUI()end end
function AN:ResetLayout()
if not self.db then return end self.db.hudPoint={_AN_S[3],_AN_S[3],0,-140}self.db.quickBarPoint=nil self.db.hudSize=56 self.db.locked=false
if self.HUD then self.HUD:ApplyLayout()end
if self.Engine then self.Engine:SyncAnchor()end
if self.ResetQuickBarPosition then self:ResetQuickBarPosition()end
if self.RefreshConfigUI then self:RefreshConfigUI()end self:Print(_AN_S[31])end
local
function HandleSlashCommand(msg)
local raw=strtrim(msg or"")
local cmd,rest=raw:match(_AN_S[32])cmd=(cmd or""):lower()
if cmd==""or cmd==_AN_S[33] or cmd=="opt"then if AN.ToggleConfigFrame then AN:ToggleConfigFrame()end elseif cmd==_AN_S[34] then AN:SetEnabled(not AN.db.enabled)AN:Print(_AN_S[35]..(AN.db.enabled and _AN_S[36] or _AN_S[37]).."。")elseif cmd==_AN_S[38] then AN.db.locked=not AN.db.locked
if AN.HUD then AN.HUD:ApplyLayout()end
if AN.RefreshConfigUI then AN:RefreshConfigUI()end AN:Print(_AN_S[39]..(AN.db.locked and _AN_S[40] or _AN_S[41]).."。")elseif cmd=="key"or cmd==_AN_S[42] or cmd==_AN_S[43] or cmd=="aoe"then local field,label
if cmd==_AN_S[43] then field,label=_AN_S[44],_AN_S[45] elseif cmd=="aoe"then field,label=_AN_S[46],_AN_S[47] else field,label=_AN_S[48],_AN_S[49] end
local newKey=strtrim(rest or""):upper()
if newKey==""then AN:Print(_AN_S[50])else if newKey==_AN_S[4] or newKey==_AN_S[51] then newKey=""end
if newKey~=""then for _,otherField in ipairs({_AN_S[48],_AN_S[44],_AN_S[46]})do if otherField~=field and strtrim(AN.db[otherField]or""):upper()==newKey then AN.db[otherField]=""end end end AN.db[field]=newKey
if AN.Engine then AN.Engine:ApplyKeybind()end
if AN.HUD then AN.HUD:UpdateKeyText()end
if AN.RefreshConfigUI then AN:RefreshConfigUI()end AN:Print(string.format(_AN_S[52],label,newKey~=""and newKey or _AN_S[53]))end elseif cmd==_AN_S[54] then AN:ResetLayout()elseif cmd==_AN_S[55] then local apl=AN:GetActiveAPL()
local k1=strtrim(AN.db.triggerKey or"")
local k2=strtrim(AN.db.triggerKey2 or"")
local ka=strtrim(AN.db.aoeKey or"")
local keySummary=(k1~=""and k2~="")and(k1.." / "..k2)or(k1~=""and k1 or(k2~=""and k2 or _AN_S[53]))AN:Print(string.format(_AN_S[56],AN.db.enabled and _AN_S[57] or _AN_S[58],keySummary,ka~=""and ka or _AN_S[53],apl and apl.name or _AN_S[59]))elseif cmd==_AN_S[60] then if AN.Engine and AN.Engine.PrintDebug then AN.Engine:PrintDebug()end else AN:Print(_AN_S[61])print(_AN_S[62])print(_AN_S[63])print(_AN_S[64])print(_AN_S[65])print(_AN_S[66])print(_AN_S[67])end end SLASH_AUTONIU1=_AN_S[68] SLASH_AUTONIU2=_AN_S[69] SlashCmdList[_AN_S[70]]=HandleSlashCommand
local bootFrame=CreateFrame(_AN_S[71])bootFrame:RegisterEvent(_AN_S[72])bootFrame:RegisterEvent(_AN_S[73])bootFrame:RegisterEvent(_AN_S[74])bootFrame:RegisterEvent(_AN_S[75])bootFrame:SetScript(_AN_S[76],function(_,event,arg1)
if event==_AN_S[72] and arg1==AddonName then AutoNiuDB=CopyDefaults(AN.DEFAULTS,AutoNiuDB)AN.db=AutoNiuDB
for _,apl in ipairs(AN.APLList)do AN:EnsureAPLConfig(apl)end elseif event==_AN_S[74] or event==_AN_S[75] then AN:AutoSwitchAPLBySpec(false)
if event==_AN_S[74] and C_Timer and C_Timer.After then C_Timer.After(0.25,function()AN:AutoSwitchAPLBySpec(false)end)end elseif event==_AN_S[73] then if AN.Driver and AN.Driver.Init then AN.Driver:Init()end
if AN.HUD and AN.HUD.Init then AN.HUD:Init()end
if AN.Engine and AN.Engine.Init then AN.Engine:Init()end
if AN.InitConfigFrame then AN:InitConfigFrame()end
if AN.InitMinimap then AN:InitMinimap()end
local activeAPL=AN:GetActiveAPL()AN:ApplySpellQueueWindow(activeAPL)
if activeAPL then local cfg=AN:EnsureAPLConfig(activeAPL)
if activeAPL.OnInit then activeAPL.OnInit(cfg,AN.Driver)end AN.Engine:ActivateAPL(activeAPL,cfg)
local k1=strtrim(AN.db.triggerKey or"")
local k2=strtrim(AN.db.triggerKey2 or"")
local keySummary=(k1~=""and k2~="")and(k1.." / "..k2)or(k1~=""and k1 or(k2~=""and k2 or _AN_S[53]))AN:Print(string.format(_AN_S[77],activeAPL.name,keySummary))else AN.HUD:RefreshState()end
if AN.RefreshConfigUI then AN:RefreshConfigUI()end end end)
local _anSig=(function(a,k)
local o={}
for j=1,#a do o[j]=string.char((a[j]-k-j*13)%256)end
return table.concat(o)end)({176,95,126,213,161,177},188)
local
function _anChk()
local gm=(C_AddOns and C_AddOns.GetAddOnMetadata)or GetAddOnMetadata
local a=gm and gm(AddonName,_AN_S[78])or""
local t=gm and gm(AddonName,_AN_S[79])or""
if(type(AN.Title)~=_AN_S[80] or not AN.Title:find(_anSig,1,true))or(a~=""and not a:find(_anSig,1,true))or(t~=""and not t:find(_anSig,1,true))then AN._anOk=false else AN._anOk=true end end _anChk()
