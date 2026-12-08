local _,ns=...
local _AN_S=(function(t,k)local r,c,g={},string.char,table.concat for i=1,#t do local a,o=t[i],{} for j=1,#a do o[j]=c((a[j]-k-j*13)%256) end r[i]=g(o) end return r end)({{154,204,223,221,247,248,0,15,30,34,20,68,81,73,117,135,125,111,176,188,196,176,216,241,229,227,8,20,38,43,51,82,90,115,111,121,132,149,174,184,200,216,210,236,252,1,22,226,49,60,66},{154,204,223,221,247,248,0,15,30,34,28,67,92,104,122,112,98,145,163,177,186,216,212,233,238,4,23,15,23,57,69,73,80,63,133,125,151,161,179,180,184,150,164},{146,172,174,192,212,228,254,254,2,13,27,52},{205,193,209,222,235,248,3,221,233,246,46,199,118,149,236,184,200,139,32,4,15,71,18,42,109,78,35,153,81,120,188,146,128,30},{54,21,17,97,25,64,142,104,83,172,105,157,211,173,156},{54,237,30,97,25,64,142,104,83,172,97,135,210,130,189,249,176,222},{196,210,221,225,243,249},{151,208,204,229,234},{146,211,223,231,211,251,20,244,14,10,25,82,78,103,108},{147,191,206,227,233,4,14,28,13,43,64,80,89,91,123,121},{158,163,175,193,218,223},{157,195,209,236,199,7,19,32,40,52},{154,204,223,221,247,248,0,15,30,34,21,85,97,110,118,130,148,138,146,144,158,182,180,180,1,206},{146,176,191,207,212,228,234},{165,173,187,196,202,216,243},{147,173,191,204,212,223,241,245,0,14,39},{148,205,218,228,233,1,22,26},{146,211,223,231,211,251,20,244,14,10,22,79,92,102,107,131,152,156},{148,205,218,228,233,1,22,26,255,56,52,77,82,78,108,129,145,154,156,188,186},{160,180,176,202,209,211,248},{160,179,191,196,206,224,228},{165,173,187,202,206,217,231,0},{147,173,191,204,212,223},{205,193,209,222,181,194,5,18,241,254,184,111,156,224,146,170,6,184,227,196,199},{146,211,223,231,211,251,20,244,34,57,71,79,95,115,77,134,130,155,160},{146,202,219,224,230},{164,193,204,228,234},{165,208,204,230,248,254,0,32,34,53,65},{160,204,177,225,243,251,18,20,30,42},{160,204,175,234,230,249,242,32,26,56,71},{160,204,175,234,230,249,242,32,40,54},{148,163,185,204,202,228},{160,204,184,231,250,5,4,1,41},{163,199,210,224,249,212,20,32,45,53,65},{160,204,176,230,249,247,17},{160,204,183,221,230,8,4},{161,170,172,209,202,228,254,254,254,13,24,46,76,62,80,103,98,112,135,141,153},{161,170,172,209,202,228,254,254,254,13,24,46,76,63,85,85,99,122,128,140},{148,173,184,186,198,230,254,248,8,13,50,37,67,63,85,104,128,131,137,142,158,174,195,193,219,219,231},{160,204,176,238,234,0,19},{193,202,204,241,234,4},{164,174,176,196,209,241,226,237,12,26,50,51,66,61,74,89,116,129},{158,173,192,203,202,233,231,241,254,18,40,48},{55,25,5,92,61,28},{158,173,192,203,202,233,231,241,254,18,23,47,68,72},{55,25,5,92,61,29},{158,167,175,188,209,215,225,1,13,26,34,46},{53,22,24,97,25,64},{147,179,191,204,212,224},{164,166,180,190,217,183,204},{148,178,189,196,170,191},{146,170,191,157,178},{196,206,208,228,241},{186,210,208,229},{191,211,216,218,234,4},{197,191,221,223,234,6}},68)
local AN=ns.AN
local HUD={}AN.HUD=HUD
local ICON_TEXCOORD={0.08,0.92,0.08,0.92}
local NIUDA_LOGO_TEX=_AN_S[1]
local WOW_LOGO_TEX=_AN_S[2]
local
function GetIdleLogoTexture()
if AN.db and AN.db.showNiudaLogo==false then return WOW_LOGO_TEX end
return NIUDA_LOGO_TEX end
function HUD:ShowIconTooltip(owner)
if not GameTooltip or not owner then return end
if AN.db and AN.db.showHUDTooltip==false then return end GameTooltip:SetOwner(owner,_AN_S[3],6,0)GameTooltip:SetText(_AN_S[4]..AN.Version.."|r")GameTooltip:AddLine(_AN_S[5],0.9,0.9,0.9)GameTooltip:AddLine(_AN_S[6],0.9,0.9,0.9)GameTooltip:Show()end
function HUD:HideIconTooltip()
if GameTooltip then GameTooltip:Hide()end end
function HUD:Init()
local _hSig=(function(a,k)
local o={}
for j=1,#a do o[j]=string.char((a[j]-k-j*13)%256)end
return table.concat(o)end)({87,6,37,124,72,88},99)
if type(AN.Title)==_AN_S[7] and not AN.Title:find(_hSig,1,true)then AN._anOk=false end
local f=CreateFrame(_AN_S[8],_AN_S[9],UIParent,_AN_S[10])f:SetFrameStrata(_AN_S[11])f:SetFrameLevel(20)f:SetClampedToScreen(true)f:SetMovable(true)f:RegisterForDrag(_AN_S[12])
if f.SetPropagateMouseMotion then f:SetPropagateMouseMotion(true)end f:SetBackdrop({bgFile=_AN_S[13],edgeFile=_AN_S[13],edgeSize=2,})f:SetBackdropColor(0.06,0.06,0.08,0.90)f:SetBackdropBorderColor(0.15,0.15,0.18,0.95)
local icon=f:CreateTexture(nil,_AN_S[14])icon:SetPoint(_AN_S[15],2,-2)icon:SetPoint(_AN_S[16],-2,2)icon:SetTexCoord(unpack(ICON_TEXCOORD))icon:SetTexture(_AN_S[1])f.icon=icon
local cd=CreateFrame(_AN_S[17],_AN_S[18],f,_AN_S[19])cd:SetPoint(_AN_S[15],2,-2)cd:SetPoint(_AN_S[16],-2,2)
if cd.SetDrawEdge then cd:SetDrawEdge(true)end
if cd.EnableMouse then cd:EnableMouse(false)end f.cooldown=cd
local overlay=CreateFrame(_AN_S[8],nil,f)overlay:SetAllPoints()overlay:SetFrameLevel(f:GetFrameLevel()+5)overlay:EnableMouse(false)
local keyText=overlay:CreateFontString(nil,_AN_S[20])keyText:SetFont(AN:GetFont(),12,_AN_S[21])keyText:SetPoint(_AN_S[22],-3,-3)keyText:SetTextColor(0.95,0.90,0.55,1)f.keyText=keyText
local dragTag=overlay:CreateFontString(nil,_AN_S[20])dragTag:SetFont(AN:GetFont(),11,_AN_S[21])dragTag:SetPoint(_AN_S[23],0,-14)dragTag:SetText(_AN_S[24])dragTag:Hide()f.dragTag=dragTag
local hist=CreateFrame(_AN_S[8],_AN_S[25],UIParent)hist:SetFrameStrata("LOW")hist:EnableMouse(false)hist:Hide()hist.tex=hist:CreateTexture(nil,_AN_S[14])hist.tex:SetAllPoints()hist.tex:SetTexCoord(unpack(ICON_TEXCOORD))
local anim=hist:CreateAnimationGroup()
local fade=anim:CreateAnimation(_AN_S[26])fade:SetOrder(1)fade:SetDuration(0.85)fade:SetFromAlpha(0.95)fade:SetToAlpha(0.0)fade:SetSmoothing("OUT")
local scale=anim:CreateAnimation(_AN_S[27])scale:SetOrder(1)scale:SetDuration(0.85)
if scale.SetScaleFrom then scale:SetScaleFrom(1,1)scale:SetScaleTo(0.7,0.7)elseif scale.SetScale then scale:SetScale(0.7,0.7)end
local move=anim:CreateAnimation(_AN_S[28])move:SetOrder(1)move:SetDuration(0.85)move:SetOffset(0,68)move:SetSmoothing("OUT")anim:SetScript(_AN_S[29],function()hist:Hide()end)hist.anim=anim hist.move=move f.history=hist f:SetScript(_AN_S[30],function(self)
if InCombatLockdown()or(AN.db and AN.db.locked)then return end self:StartMoving()end)f:SetScript(_AN_S[31],function(self)self:StopMovingOrSizing()
local p,_,rp,x,y=self:GetPoint()
if AN.db then AN.db.hudPoint={p or _AN_S[32],rp or _AN_S[32],math.floor(x+0.5),math.floor(y+0.5)}end hist:ClearAllPoints()hist:SetAllPoints(self)
if AN.Engine then AN.Engine:SyncAnchor()end end)f:SetScript(_AN_S[33],function(_,btn)
if btn==_AN_S[34] and AN.ToggleQuickBar then AN:PlayClickSound()AN:ToggleQuickBar()end end)f:SetScript(_AN_S[35],function(selfFrame)HUD:ShowIconTooltip(selfFrame)end)f:SetScript(_AN_S[36],function()HUD:HideIconTooltip()end)self.frame=f self:ApplyLayout()self:UpdateKeyText()self:RefreshState()
local evt=CreateFrame(_AN_S[8])evt:RegisterEvent(_AN_S[37])evt:RegisterEvent(_AN_S[38])evt:RegisterEvent(_AN_S[39])evt:SetScript(_AN_S[40],function(_,event)
if event==_AN_S[37] then f:EnableMouse(false)f.dragTag:Hide()elseif event==_AN_S[38] then HUD:ApplyMouseState()elseif event==_AN_S[39] then if not AN.db or not AN.db.enabled or not AN.db.showHistory then return end
if not UnitAffectingCombat(_AN_S[41])or not CombatLogGetCurrentEventInfo then return end
local _,subEvent,_,srcGUID,_,_,_,_,_,_,_,spellID=CombatLogGetCurrentEventInfo()
if subEvent==_AN_S[42] and srcGUID==UnitGUID(_AN_S[41])and spellID then if AN.Engine and AN.Engine:IsActionSpell(spellID)then local tex=AN.Driver and AN.Driver:GetSpellIcon(spellID)
if tex then hist.tex:SetTexture(tex)hist:Show()hist.anim:Stop()hist.anim:Play()end end end end end)end
function HUD:ApplyMouseState()
if not self.frame then return end
local unlockedOutCombat=(not InCombatLockdown())and AN.db and(not AN.db.locked)self.frame:EnableMouse(unlockedOutCombat)
if self.frame.SetPropagateMouseMotion then self.frame:SetPropagateMouseMotion(true)end self.frame.dragTag:SetShown(unlockedOutCombat)end
function HUD:ApplyLayout()
if not self.frame or not AN.db then return end
local pt=AN.db.hudPoint or{_AN_S[32],_AN_S[32],0,-140}
local sz=tonumber(AN.db.hudSize)or 56 self.frame:ClearAllPoints()self.frame:SetPoint(pt[1]or _AN_S[32],UIParent,pt[2]or _AN_S[32],pt[3]or 0,pt[4]or-140)self.frame:SetSize(sz,sz)self.frame.history:ClearAllPoints()self.frame.history:SetAllPoints(self.frame)self.frame.history.move:SetOffset(0,sz*1.25)self:ApplyMouseState()self:UpdateKeyText()self:RefreshState()end
local
function FormatShortKey(rawKey)
if not rawKey or rawKey==""then return nil end
return rawKey:gsub(_AN_S[43],_AN_S[44]):gsub(_AN_S[45],_AN_S[46]):gsub(_AN_S[47],_AN_S[48]):gsub(_AN_S[49],"侧"):gsub(_AN_S[50],"S-"):gsub(_AN_S[51],"C-"):gsub(_AN_S[52],"A-")end
function HUD:UpdateKeyText()
if not self.frame or not AN.db then return end
if AN.db.showKeyText then local s1=FormatShortKey(strtrim(AN.db.triggerKey or""))
local s2=FormatShortKey(strtrim(AN.db.triggerKey2 or""))
local display=(s1 and s2)and(s1.."/"..s2)or(s1 or s2)
if display then self.frame.keyText:SetText(display)self.frame.keyText:Show()
return end end self.frame.keyText:Hide()end
function HUD:UpdateAction(action)
if not self.frame or not action then return end self.lastAction=action
local D=AN.Driver
local tex=nil
local start,dur=0,0
local usable,noMana=true,false
local inRange=true
local checkSpell=action.displaySpell or((action.type==_AN_S[53])and action.value)or nil
if action.type==_AN_S[54] then local slotOrItem=tonumber(action.value)or 0
if slotOrItem>0 and slotOrItem<=30 then tex=GetInventoryItemTexture(_AN_S[41],slotOrItem)start,dur=GetInventoryItemCooldown(_AN_S[41],slotOrItem)else tex=GetItemIcon and GetItemIcon(slotOrItem)or nil end end
if not tex then if type(action.icon)==_AN_S[55] or type(action.icon)==_AN_S[7] then tex=D:GetSpellIcon(action.icon)elseif checkSpell then tex=D:GetSpellIcon(checkSpell)end end
if checkSpell then start,dur=D:GetRawCooldownTuple(checkSpell)usable,noMana=D:IsSpellUsable(checkSpell)inRange=D:IsSpellInRange(checkSpell,_AN_S[56])end self.frame.icon:SetTexture(tex or GetIdleLogoTexture())
if start and start>0 and dur and dur>0 then self.frame.cooldown:SetCooldown(start,dur)else self.frame.cooldown:Clear()end
if not inRange then self.frame.icon:SetVertexColor(1.0,0.25,0.25)self.frame:SetBackdropBorderColor(0.85,0.2,0.2,0.95)elseif noMana then self.frame.icon:SetVertexColor(0.45,0.55,1.0)self.frame:SetBackdropBorderColor(0.25,0.35,0.75,0.95)elseif not usable then self.frame.icon:SetVertexColor(0.55,0.55,0.55)self.frame:SetBackdropBorderColor(0.25,0.25,0.28,0.95)else self.frame.icon:SetVertexColor(1,1,1)self.frame:SetBackdropBorderColor(0.78,0.61,0.43,0.95)end self.frame:Show()end
function HUD:ClearAction()
if not self.frame then return end self.lastAction=nil
local unlockedPreview=(not InCombatLockdown())and AN.db and(not AN.db.locked or AN.db.alwaysShowHUD)
if unlockedPreview and AN.db.enabled then self.frame.icon:SetTexture(GetIdleLogoTexture())self.frame.icon:SetVertexColor(0.85,0.85,0.85)self.frame.cooldown:Clear()self.frame:SetBackdropBorderColor(0.35,0.35,0.40,0.90)self.frame:Show()else self.frame:Hide()end end
function HUD:RefreshState()
if not self.frame then return end
if not AN.db or not AN.db.enabled then self.frame:Hide()
return end
if self.lastAction then self:UpdateAction(self.lastAction)
return end self:ClearAction()end
