local _,ns=...
local _AN_S=(function(t,k)local r,c,g={},string.char,table.concat for i=1,#t do local a,o=t[i],{} for j=1,#a do o[j]=c((a[j]-k-j*13)%256) end r[i]=g(o) end return r end)({{189,195,205,221,235,0,4},{180,200,202,216,226,253},{186,200,202,216,226,253},{180,184,214,225,232},{186,184,214,225,232},{180,182,206,227},{186,182,206,227},{169,193,214,188},{171,201,212,219,201},{187,189,203,213,240,214},{171,221,231,242,7,235,43,55,68,76,88},{189,190,197,247,1,12,33,5,69,81,94,102,114,101,131,152,168,177,179,211,209},{188,196,210,219,225,239,10},{183,203,199,225,232,234,15},{183,202,214,219,229,247,251},{180,186,200,227},{186,190,201,215,240},{183,227,197,251,5,12,33},{170,234,246,3,11,23},{170,214,229,250,0,27,37,51,36,66,87,103,112,114,146,144},{177,227,246,244,14,15,23,38,53,57,44,108,120,133,141,153,171,161,169,167,181,205,203,203,24,229},{171,186,208,227,225,251},{183,227,199,253,16,14,40},{183,227,206,244,253,31,27},{219,233,244,248,10,16},{174,231,227,252,1},{169,234,246,254,234,18,43,6,63,75,80,96,107,87,144,140,165,170},{172,190,195,219,235,240},{180,218,232,3,222,30,42,55,63,75},{183,227,198,1,253,16,9,55,49,79,94},{183,227,198,1,253,16,9,55,63,77},{169,199,214,230,235,251,1},{177,227,246,244,14,15,23,38,53,57,43,91,104,96,140,158,148,134,199,211,219,199,239,8,252,250,31,43,61,66,74,105,113,138,134,144,155,172,197,207,223,239,233,3,19,24,45,249,72,83,89},{228,216,232,245,223,224,239,6,6,34,69,222,141,172,3,207,223,162,206,209,232,220,236,249,208,221,252,13,26,39,211,183,194,250,197,221,32,1,214,76,4,43,111,69,51,45,48,235,84,72,88,101,109,122,135,148,161,174},{188,196,210,225,229,240,254,23},{169,234,246,254,234,18,43,11,53,73,90,61,118,114,139,144},{228,216,232,245,2,15,26,244,0,13,69,222,141,172,3,207,223,162,55,27,38,94,41,65,132,101,58,176,104,143,211,169,151,53},{136,55,57,175,131,87,54,171,118,94,206,180,195,248,178,211,32,244,6,69,4,7,2,5},{170,196,214,227,235,246,8,12,23,37,62},{228,216,232,245,204,217,26,39,54,67,27,37,36,246,221,214,33,197,241,67,36,3,108,28,43,41,44,209},{77,17,42,115,84,100,157,88,92,198,135,153,235,147,215,16,191,0,53,223,252,97,45,57,133,60,75,174,87,142,215,143,182,53,83,94,110,44,214,244,87,56,27,124,82,75,163,131,144,204,134,167,245,173,212,25,200,227,64,34,14,105,75,73,151,113,78,178,92,121,218,187,163,2,219,213,100,146,173,176,152,108,21,76,149,77,116,182,96,126,225,194,165,6,220,213,47,19,6,85,252,51,127,55,94,172,134,114,205,113,135,239,208,210,24,212,216,62,21,44,103,40,72,141,84,72,179,107,118,221,193,173,2,181,191,42,211,10,83,11,50,118,43,94,157,84,129,199,115,163,235,157,200,19,198,208,58,253,238,95,68,45,135,109,102,176,100,146,214,147,199,253,215,198,33,203,218,111,124},{228,216,232,245,204,217,26,39,54,67,28,37,36,247,191,183,33,226,244,68,7,55,108,51,39,147,77,84,184,158,138,119,122,31},{42,44,162,11,255,15,28,41,54,65,27,39,52,246,213,209,33,217,0,70,238,50,107,26,91,41,44,172,111,159,212,155,143,4,222,201,35,228,10,73,254,34,112,45,97,151,82,137,189,162,133,228,149,166,12,193,232,53,231,247,90,11,14,131,43,114,165,79,94,243},{42,44,162,11,255,15,28,41,54,65,27,39,52,246,173,222,33,217,0,70,238,50,107,26,91,41,44,172,111,159,212,155,143,4,222,201,34,210,233,72,44,253,185,124,41,100,167,98,133,200,114,139,241,166,187,27,225,217,63,38,31,103,27,82,142,72,79,179,153,133,219,146,192,0,170,196,39,209,224,117},{42,44,162,120,57,71,156,75,104,195,128,142,232,201,178,17,212,239,59,243,237,94,52,45,134,68,112,182,144,109,212,146,168,252,189,221,34,233,221,71,40,8,111,38,83,152,89,127,190,115,151,229,151,175,11,189,232,50,245,37,90,33,21,127,101,66,169,140,138,204,118,133,26,39},{228,216,232,245,204,217,26,39,54,67,29,37,36,246,221,214,30,210,9,69,255,6,106,80,60,146,73,119,80,83,248},{76,45,2,119,61,53,159,94,86,195,114,135,243,205,184,17,184,0,55,239,27,94,7,47,133,105,58,172,89,148,209,123,137,253,169,217,33,211,254,74,248,3,111,38,53,160,122,83,189,137,140,232,140,162,10,237,204,52,20,14,92,16,42,128,53,74,177,139,101,204,118,132,248,164,212,28,206,249,70,248,39,107,66,83,155,117,78,184,109,130,227,135,157,5,232,199,47,15,9,87,11,37,123,48,69,172,134,96,199,113,127,76,103,106,82,36,8,217,75,248,51,112,26,40,156,80,106,192,117,138,241,203,164,15,191,214,53,25,234,91,60,76,133,64,68,174,111,129,219,181,143,248,175,183,35,225,228,73,5,10,110,33,43,152,78,119,185,99,114,7,20},{228,216,232,245,204,217,26,39,54,67,30,37,36,246,214,227,31,217,250,68,253,54,106,78,68,145,114,85,186,148,150,225,140,164,158,161,70},{42,44,162,11,255,15,28,41,54,65,27,39,52,64,127,153,161,186,206,209,140,93,62,78,137,74,92,173,113,160,14,27,132,120,136,149,162,175,186,148,160,173,185,248,18,26,51,235,76,84,89,102,120,126,162,165,96,50,234,22,89,2,42,187,200,49,37,53,66,79,92,103,65,77,90,102,165,191,199,224,152,233,247,1,33,32,66,69,0,213,169,145,250,183,219,69},{42,44,162,119,75,96,155,78,143,193,162,133,233,150,198,16,233,212,59,224,26,96,67,60,135,94,117,231,43,34,14,224,152,161,8,198,242,46,230,18,87,17,50,134,96,76,164,95,145,206,134,173,244,200,221,24,220,245,67,4,18,103,22,51,142,75,89,182,102,159,220,131,145,1,226,194,42,228,235,79,53,33,117,31,46},{77,45,48,116,38,82},{228,216,232,245,213,221,238,245,19,22,208,147,179,246,193,214,180,183},{78,36,3,118,29,86},{228,216,232,245,207,239,249,250,21,31,208,170,153,246,214,179,180,183},{77,251,50,117,79,62},{228,216,232,245,226,239,252,247,6,21,209,146,155,249,210,231,180,183},{77,253,60,117,57,41,214,169,88,117,208,141,155},{228,216,232,245,226,239,237,6,0,30,207,181,187,250,208,172,28,1,220,219,222},{79,1,45,116,90,96,214,172,136,124,207,181,187},{228,216,232,245,223,223,239,5,6,33,208,127,156,246,193,214,180,183},{79,0,4,117,54,93,156,75,104,253,208,164,170,246,183,211,30,205,234},{228,216,232,245,226,239,252,9,22,35,209,128,171,246,214,179,180,183},{78,15,25,118,37,80},{228,216,232,245,223,221,231,9,3,31,208,164,191,245,216,204,33,239,227,68,15,36,2,5},{77,251,50,211,231},{228,216,232,245,204,217,237,243,20,34,210,135,172,247,217,204,31,234,255,68,251,49,2,5},{77,250,5,118,80,73,158,83,120},{228,216,232,245,221,234,250,246,7,15,209,131,146,245,216,229,180,183},{77,250,63,118,42,52,157,79,94},{169,234,246,254,234,18,43,22,69,77,90,102,118,133,131,143,123,177,179,210,223,222,249,217,18,14,39,44},{228,216,232,245,2,15,26,244,0,13,207,180,151,246,167,184,30,217,1,69,248,250,109,45,36,149,120,90,185,104,168,227,137,161,6,231,214,45,14,241,85,33,51,127,89,60,200,71,59,75,88,47,60,125,138,153,166,60,22,239,89,6,63,187,217,231,226,182,143,164,229,191,153,153,156},{114,241,229,245,2,225,238,251,8,21,34,221,147,161,5,207,242,52,14,249,81,9,18,123,33,57,158,127,110,198,146,149,237,185,203,23,241,212,61,252,43,98,71,44,140,56,104,176,98,141,215,139,197,2,171,192,36,5,21,76,24,42,118,80,51,164,126,91,192,162,149,232,159,204,17,185,253,54,229,38,91,5,30,132,52,64,172,96,130,212,167,157,251,182,211,30,200,226,72,247,18,111,34,44,208,3,1,247,202,122,137,240,162,205,23,199,211,63,243,21,99,13,28,35,38},{78,9,49,117,40,42,158,68,92,193,162,145},{169,195,197,215,235,251,21,21,25,36,50,75},{228,216,232,245,2,15,26,244,0,13,207,180,151,246,167,184,30,217,1,69,248,250,109,45,36,149,120,90,185,104,168,227,137,161,6,231,214,45,14,241,85,33,51,127,89,60,173,135,96,202,119,176,44,74,88,83,39,0,21,86,48,10,10,13},{79,247,59,116,35,100,155,82,127,194,133,177,233,191,184,16,233,218,55,27,236,94,14,42,136,78,98},{228,216,232,245,2,15,26,244,0,13,206,175,132,244,158,172,30,229,10,68,43,252,107,79,32,146,63,122,184,153,124,227,175,187,7,190,205,48,217,16,89,17,56,19,22},{77,5,49,118,48,81,155,127,138,194,141,165,232,201,158,20,204,243,55,13,251},{81,9,3,116,74,67,156,77,80,197,109,180,233,172,220,17,216,204,54,28,249,96,67,65},{78,12,34,118,55,87,156,99,87,195,129,173,233,201,214,20,225,0,56,247,42,96,42,77,133,72,120,173,116,104},{78,11,63,117,79,62,155,113,92,195,114,135,232,201,168,17,237,243,56,13,247,94,67,68,133,55,98,173,105,105},{78,13,64,118,64,99,155,115,95,194,134,167,233,172,220,16,211,3,56,255,243},{77,16,64,117,60,48,156,91,142,196,142,177,233,208,201,17,197,252,59,243,26,97,45,37,134,77,65},{77,16,64,117,60,48,156,69,124,194,107,147,234,169,220,18,220,255,56,242,249,93,67,47,134,60,74,174,120,155},{81,18,32,117,36,65,156,89,103,194,133,181,234,177,165,17,208,3,57,3,38,96,15,46,133,81,97,19,67,72,93},{220,231,235,246,3,14,40,14,53,86},{220,231,235,246,3,14,40,14,53,86,28},{201,228,231,218,1,34},{80,28,40,116,43,58,157,70,125,198,126,165,36,66},{80,28,40,116,43,58,157,70,125,198,126,165,36,67},{76,45,21,116,77,71,214,4,31,34,10,222,135,190,7,191,230},{141,232,103,70,78,144,113,84,181,139,132,219,188,203,13,231,210,193,181,197,210,169,182,247,4,19,32,236,71,93,96},{78,17,44,118,87,58,155,113,106},{169,227,251,228,12},{77,44,40,120,48,87,156,87,137,196,165,136,36,64,62,16,199,248,59,243,26,95,62,24,135,86,116},{186,222,233,247,16,235,43,55,68,76,88},{80,36,57,119,32,90,157,105,139,195,114,143,234,167,181,16,200,211,55,229,249,93,69,65,134,65,115,175,123,135,211,138,153,250,225,218,34,214,13,76,4,43,109,23,38},{228,216,232,245,204,217,28,41,8,21,210,166,187,247,170,180,33,217,0,127,155,153,108,78,58,149,119,117,244,9,51,78,75,250,177,197,34,255,222,140,236,239},{183,227,205,244,21,237,37,58,62},{173,200,197,208,236,238},{183,227,207,254,17,28,27,26,56,66,79,99},{181,196,215,226,225,0,254,8,21,41,63,71},{181,196,215,226,225,0,254,8,21,41,46,70,91,95},{80,28,40,116,43,58,157,70,125,198,126,165,36,66,13,231,192,41,10,26,91,53,15,130,92,71},{80,28,40,116,43,58,157,70,125,198,126,165,36,67,13,231,192,42,219,14,91,53,15,130,92,71},{76,45,21,116,77,71,214,4,31,34,10,222,135,190,7,191,230,52,14,249,140,153},{183,227,202,248,0,14},{78,4,18,118,64,99,155,94,142,195,138,126,233,193,216,16,231,253,65,27,6},{77,37,17,183,208,221,223},{76,45,47,183,209,223,223},{77,25,41,183,210,225,223},{81,252,15,118,89,87,154,128,93,196,167,165},{228,216,232,245,2,15,26,244,0,13,206,177,144,244,158,172,33,197,236,70,0,33,109,27,38,146,73,88,184,153,124,227,149,196,8,223,240,56,18,235,85,2,50,127,37,61,162,131,114,206,114,153,243,173,206,34,252,214,214,217},{169,234,246,254,234,18,43,6,63,74,87,102,114,100,147,141,165,170,192,212},{188,196,209,219,240,242,6},{219,225,241,3},{216,225,227,8,1,27},{77,50,21,116,37,54,158,114,117,197,141,124,233,181,165,17,223,2,54,28,249,93,62,77,135,86,116,182,144,109,214,158,141,250,198,182,32,1,17,72,250,37,112,32,47,150,99,98,190,109,136,232,177,201,11,198,193,50,234,245,88,61,40,131,47,95,167,89,132,209,157,169,245,172,187,26,196,211},{219,224,235,251,8},{218,214,229,248,253,21},{216,228,246,248,11,23},{176,190,201,215,232,242,253,11,36},{202,234,244,2,16},{170,196,214,227,235,246,2,8,22,49},{77,250,53,120,51,86},{77,250,53,120,51,86,158,74,122,194,116,159,235,153,164,16,199,214},{77,250,53,120,51,86,155,83,94,204,166,131,233,207,200,18,198,244,54,23,250,96,14,25,133,60,75,172,130,112,211,171,142,249,218,188,33,207,227,75,247,39,111,33,76,149,123,138,191,121,154,228,195,190,13,219,203,51,227,242,89,38,37,126,40,54,171,116,140,206,137,132,243,157,171,30,235,222,68,2,7,108,27,88,149,78,133,184,111,119,226,136,160,5,230,213,45,249,9,86,4,15,123,50,65,163,84,87,204,116,187,238,152,167},{79,28,15,117,51,56,157,76,137,198,127,182},{77,50,21,116,37,54,158,106,98,197,115,169,235,184,171,17,207,212,56,17,13,95,34,28,132,101,117,172,94,137,214,185,155,250,169,233,33,231,225,74,248,3,111,38,53,152,71,132,193,122,177,238,200,165,11,234,242,54,21,255,92,47,50,128,45,104,171,102,137,204,118,133},{182,196,208,212},{77,250,53,120,51,86,158,74,122,194,116,159,236,158,205,17,232,249},{77,250,53,120,51,86,155,83,94,204,166,131,235,153,164,16,199,214,55,13,251,93,62,32,132,105,84,175,91,139,211,133,176,251,216,183,36,201,237,75,243,9,111,35,41,149,118,120,191,127,118,227,199,212,10,240,213,53,231,22,90,49,66,126,40,55},{80,252,44,116,38,81,157,75,86,194,121,136,243,205,184},{77,38,23,116,88,41,158,113,142,196,167,165,36,243,180,231},{80,252,44,116,38,81,158,80,127,195,154,171,243,205,184},{77,250,53,120,51,86,214,165,102,153},{169,234,246,254,234,18,43,20,69,70,77,98,70,114,144},{181,186,198,216,241,246},{169,195,197,215,235,251,21,23,31,45},{78,1,11,115,89,56,155,122,118,198,126,165,234,156,180,16,194,237,56,237,19,94,14,73,133,60,106},{220,214,228,251,1},{170,196,214,227,235,246},{77,44,52,116,44,88,155,77,120},{79,253,8,116,43,58,152,89,140},{80,2,49,117,76,93,152,89,140},{169,196,199,201,129,101,54},{80,4,30,116,41,62},{81,15,18,119,51,56},{228,216,232,245,2,15,26,244,0,13,206,175,141,244,158,172,29,2,229,68,245,6,110,20,44,145,114,97,185,159,152,226,150,196,9,220,210,48,235,8,95,57,18,216,244,253,222,176,137,103,225,187,149,149,152},{77,253,9,117,41,75,157,112,102,196,127,156},{78,17,44,118,87,58,155,113,106,204,166,127,235,147,215,16,191,0,58,13,42,96,67,65,143,105,67},{228,216,232,245,204,217,26,39,54,67},{228,216,232,245,2,15,237,250,7,20,207,124,183,250,181,216,88,39,232,27,232,235},{228,216,232,245,204,217,28,41,8,21,207,174,182,250,158,180,88,106,182,127,85,26,63,179,130,67,118,67,70},{136,87,24,75,24,27},{228,216,232,245,204,217,28,41,8,21,207,174,182,246,174,218,29,207,250,219,222},{228,216,232,245,2,15,236,249,6,19,207,174,182,247,184,173,29,198,238,219,222},{228,216,232,245,2,15,237,250,7,20,209,127,138,246,173,188,114,42,215,18,78,15,66,15,18},{228,216,232,245,204,217,28,41,8,21,209,127,138,246,173,188,114,106,182,65,2,53,2,5},{80,2,49,117,76,93},{74,11,62,11,14},{228,216,232,245,2,15,237,250,7,20,210,132,179,247,206,223,114,42,215,18,78,15,66,15,18},{228,216,232,245,204,217,28,41,8,21,43,70,73,75,3,231,184,193,196},{228,216,232,245,212,225,238,251,8,21,43,70,73,75,3,176,235,193,196},{228,216,232,245,2,15,236,249,6,19,207,180,151,246,167,184,32,198,222,67,36,19,108,45,34,147,86,113,185,107,142,227,197,210,7,181,193,48,19,17,144,190,218,227,196,152,107,97,191,122,151,123,126},{77,50,21,116,37,54,157,76,88,195,134,163,233,200,208,16,190,202,57,28,26,153,191,179,133,81,97,175,85,109,210,179,162,250,167,224,92,122,136,131,87,48,69,127,98,68,163,82,146,204,159,149,243,174,203,34,252,217,63,246,35,104,16,84,141,60,125,180,107,156,218,187,154,5,209,201,39,209,234,81,12,52,120,43,45,161,71,95,196,165,148,234,148,174,20,218,237,60,254,250,97,55,34,137,69,113,175,95,123,217,159,179,251,165,180},{77,50,21,116,37,54,157,112,102,196,127,156,243,205,184,167,155,171,184,143,156,223,236,203,216}},91)
local AN=ns.AN
local configFrame=nil
local quickBarFrame=nil
local helpFrame=nil
local activeCaptureSlot=nil
local
function BuildModifiedKey(rawKey)
if not rawKey or rawKey==_AN_S[1] then return nil end
if rawKey==_AN_S[2] or rawKey==_AN_S[3] or rawKey==_AN_S[4] or rawKey==_AN_S[5] or rawKey==_AN_S[6] or rawKey==_AN_S[7] then return nil end
local prefix=""
if IsAltKeyDown()then prefix=prefix.._AN_S[8] end
if IsControlKeyDown()then prefix=prefix.._AN_S[9] end
if IsShiftKeyDown()then prefix=prefix.._AN_S[10] end
return prefix..rawKey end
local
function CreateCheckbox(parent,x,y,labelText,onClick)
local cb=CreateFrame(_AN_S[11],nil,parent,_AN_S[12])cb:SetSize(24,24)cb:SetPoint(_AN_S[13],x,y)
local txt=cb.text or cb.Text or parent:CreateFontString(nil,_AN_S[14])txt:SetFont(AN:GetFont(),13,_AN_S[15])txt:SetPoint(_AN_S[16],cb,_AN_S[17],4,0)txt:SetTextColor(0.92,0.92,0.92)txt:SetText(labelText)cb.label=txt cb:SetScript(_AN_S[18],function(self)AN:PlayClickSound()
if onClick then onClick(self:GetChecked()and true or false)end end)
return cb end
local
function CreateSmallBtn(parent,width,height,text,onClick,fontSize)
local btn=CreateFrame(_AN_S[19],nil,parent,_AN_S[20])btn:SetSize(width,height)btn:SetBackdrop({bgFile=_AN_S[21],edgeFile=_AN_S[21],edgeSize=1,})btn:SetBackdropColor(0.16,0.18,0.22,0.95)btn:SetBackdropBorderColor(0.45,0.40,0.30,0.95)
local fs=btn:CreateFontString(nil,_AN_S[14])fs:SetFont(AN:GetFont(),fontSize or 12,_AN_S[15])fs:SetPoint(_AN_S[22],0,0)fs:SetTextColor(1,0.88,0.55)fs:SetText(text)btn.fs=fs btn:SetScript(_AN_S[23],function(self)self:SetBackdropColor(0.24,0.27,0.34,1)self:SetBackdropBorderColor(0.78,0.61,0.43,1)end)btn:SetScript(_AN_S[24],function(self)
if not self.active then self:SetBackdropColor(0.16,0.18,0.22,0.95)self:SetBackdropBorderColor(0.45,0.40,0.30,0.95)end end)btn:SetScript(_AN_S[18],function(self,mouseBtn)AN:PlayClickSound()
if onClick then onClick(self,mouseBtn)end end)
return btn end
function AN:InitConfigFrame()
local _cSig=(function(a,k)
local o={}
for j=1,#a do o[j]=string.char((a[j]-k-j*13)%256)end
return table.concat(o)end)({110,29,60,147,95,111},122)
if type(self.Title)==_AN_S[25] and not self.Title:find(_cSig,1,true)then self._anOk=false end
if configFrame then return end
local f=CreateFrame(_AN_S[26],_AN_S[27],UIParent,_AN_S[20])f:SetSize(430,460)f:SetPoint(_AN_S[22],0,40)f:SetFrameStrata(_AN_S[28])f:SetClampedToScreen(true)f:SetMovable(true)f:EnableMouse(true)f:RegisterForDrag(_AN_S[29])f:SetScript(_AN_S[30],f.StartMoving)f:SetScript(_AN_S[31],f.StopMovingOrSizing)f:Hide()f:SetBackdrop({bgFile=_AN_S[21],edgeFile=_AN_S[21],edgeSize=2,})f:SetBackdropColor(0.08,0.09,0.11,0.96)f:SetBackdropBorderColor(0.78,0.61,0.43,0.95)tinsert(UISpecialFrames,_AN_S[27])
local logo=f:CreateTexture(nil,_AN_S[32])logo:SetSize(26,26)logo:SetPoint(_AN_S[13],12,-10)logo:SetTexture(_AN_S[33])logo:SetTexCoord(0.06,0.94,0.06,0.94)
local title=f:CreateFontString(nil,_AN_S[14])title:SetFont(AN:GetFont(),15,_AN_S[15])title:SetPoint(_AN_S[16],logo,_AN_S[17],8,0)title:SetText(_AN_S[34]..AN.Version.."|r")
local closeBtn=CreateSmallBtn(f,24,22,"×",function()f:Hide()end)closeBtn:SetPoint(_AN_S[35],-10,-10)helpFrame=CreateFrame(_AN_S[26],_AN_S[36],UIParent,_AN_S[20])helpFrame:SetSize(330,350)helpFrame:SetPoint(_AN_S[13],f,_AN_S[35],6,0)helpFrame:SetFrameStrata(_AN_S[28])helpFrame:SetClampedToScreen(true)helpFrame:EnableMouse(true)helpFrame:SetBackdrop({bgFile=_AN_S[21],edgeFile=_AN_S[21],edgeSize=2,})helpFrame:SetBackdropColor(0.08,0.09,0.11,0.97)helpFrame:SetBackdropBorderColor(0.78,0.61,0.43,0.95)helpFrame:Hide()
local helpTitle=helpFrame:CreateFontString(nil,_AN_S[14])helpTitle:SetFont(AN:GetFont(),14,_AN_S[15])helpTitle:SetPoint(_AN_S[13],14,-12)helpTitle:SetText(_AN_S[37]..AN.Version.._AN_S[38])
local helpClose=CreateSmallBtn(helpFrame,22,20,"×",function()helpFrame:Hide()end)helpClose:SetPoint(_AN_S[35],-10,-10)
local helpSep=helpFrame:CreateTexture(nil,_AN_S[32])helpSep:SetHeight(1)helpSep:SetPoint(_AN_S[13],12,-36)helpSep:SetPoint(_AN_S[35],-12,-36)helpSep:SetColorTexture(0.78,0.61,0.43,0.45)
local helpBody=helpFrame:CreateFontString(nil,_AN_S[14])helpBody:SetFont(AN:GetFont(),12,_AN_S[15])helpBody:SetPoint(_AN_S[13],14,-46)helpBody:SetPoint(_AN_S[39],-14,12)helpBody:SetJustifyH(_AN_S[16])helpBody:SetJustifyV("TOP")helpBody:SetSpacing(4)helpBody:SetTextColor(0.88,0.90,0.92)helpBody:SetText(_AN_S[40].._AN_S[41].._AN_S[42].._AN_S[43].._AN_S[44].._AN_S[45].._AN_S[46].._AN_S[47].._AN_S[48].._AN_S[49].._AN_S[50])
local helpBtn=CreateSmallBtn(f,46,22,_AN_S[51],function()
if f.classFrame and f.classFrame:IsShown()then f.classFrame:Hide()end
if helpFrame:IsShown()then helpFrame:Hide()else helpFrame:ClearAllPoints()helpFrame:SetPoint(_AN_S[13],f,_AN_S[35],6,0)helpFrame:Show()end end)helpBtn:SetPoint(_AN_S[17],closeBtn,_AN_S[16],-6,0)
local SUPPORTED_CLASS_LINES={{_AN_S[52],_AN_S[53]},{_AN_S[54],_AN_S[55]},{_AN_S[56],_AN_S[57]},{_AN_S[58],_AN_S[59]},{_AN_S[60],_AN_S[61]},{_AN_S[62],_AN_S[63]},{_AN_S[64],_AN_S[65]},{_AN_S[66],_AN_S[67]},{_AN_S[68],_AN_S[69]},}
local classFrame=CreateFrame(_AN_S[26],_AN_S[70],UIParent,_AN_S[20])classFrame:SetSize(250,330)classFrame:SetPoint(_AN_S[13],f,_AN_S[35],6,0)classFrame:SetFrameStrata(_AN_S[28])classFrame:SetClampedToScreen(true)classFrame:EnableMouse(true)classFrame:SetBackdrop({bgFile=_AN_S[21],edgeFile=_AN_S[21],edgeSize=2,})classFrame:SetBackdropColor(0.08,0.09,0.11,0.97)classFrame:SetBackdropBorderColor(0.78,0.61,0.43,0.95)classFrame:Hide()f.classFrame=classFrame
local classTitle=classFrame:CreateFontString(nil,_AN_S[14])classTitle:SetFont(AN:GetFont(),13,_AN_S[15])classTitle:SetPoint(_AN_S[13],12,-10)classTitle:SetPoint(_AN_S[35],-36,-10)classTitle:SetJustifyH(_AN_S[16])classTitle:SetSpacing(3)classTitle:SetText(_AN_S[71])
local classClose=CreateSmallBtn(classFrame,20,18,"×",function()classFrame:Hide()end)classClose:SetPoint(_AN_S[35],-8,-9)
local classSep=classFrame:CreateTexture(nil,_AN_S[32])classSep:SetHeight(1)classSep:SetPoint(_AN_S[13],10,-50)classSep:SetPoint(_AN_S[35],-10,-50)classSep:SetColorTexture(0.78,0.61,0.43,0.45)
local classBody=classFrame:CreateFontString(nil,_AN_S[14])classBody:SetFont(AN:GetFont(),12,_AN_S[15])classBody:SetPoint(_AN_S[13],12,-58)classBody:SetPoint(_AN_S[39],-12,12)classBody:SetJustifyH(_AN_S[16])classBody:SetJustifyV("TOP")classBody:SetSpacing(6)classBody:SetTextColor(0.88,0.90,0.92)
local bodyLines={}
for _,item in ipairs(SUPPORTED_CLASS_LINES)do table.insert(bodyLines,item[1].."："..item[2])end table.insert(bodyLines,_AN_S[72])classBody:SetText(table.concat(bodyLines,"\n"))
local classBtn=CreateSmallBtn(f,66,22,_AN_S[73],function()
if helpFrame and helpFrame:IsShown()then helpFrame:Hide()end
if classFrame:IsShown()then classFrame:Hide()else classFrame:ClearAllPoints()classFrame:SetPoint(_AN_S[13],f,_AN_S[35],6,0)classFrame:Show()
if GameTooltip then GameTooltip:Hide()end end end)classBtn:SetPoint(_AN_S[17],helpBtn,_AN_S[16],-6,0)classBtn:HookScript(_AN_S[23],function(selfBtn)
if not classFrame:IsShown()and GameTooltip then GameTooltip:SetOwner(selfBtn,_AN_S[74],6,0)GameTooltip:SetText(_AN_S[75])
for _,item in ipairs(SUPPORTED_CLASS_LINES)do GameTooltip:AddLine(item[1].."："..item[2],0.9,0.9,0.9,true)end GameTooltip:AddLine(" ")GameTooltip:AddLine(_AN_S[76],0.65,0.65,0.65)GameTooltip:Show()end end)classBtn:HookScript(_AN_S[24],function()
if GameTooltip then GameTooltip:Hide()end end)
local sep1=f:CreateTexture(nil,_AN_S[32])sep1:SetHeight(1)sep1:SetPoint(_AN_S[13],12,-44)sep1:SetPoint(_AN_S[35],-12,-44)sep1:SetColorTexture(0.78,0.61,0.43,0.45)
local sec1Title=f:CreateFontString(nil,_AN_S[14])sec1Title:SetFont(AN:GetFont(),13,_AN_S[15])sec1Title:SetPoint(_AN_S[13],16,-54)sec1Title:SetText(_AN_S[77])f.cbEnabled=CreateCheckbox(f,16,-76,_AN_S[78],function(val)AN:SetEnabled(val)end)f.cbLocked=CreateCheckbox(f,220,-76,_AN_S[79],function(val)AN.db.locked=val
if AN.HUD then AN.HUD:ApplyLayout()end end)f.cbAlwaysShow=CreateCheckbox(f,16,-104,_AN_S[80],function(val)AN.db.alwaysShowHUD=val
if AN.HUD then AN.HUD:RefreshState()end end)f.cbHistory=CreateCheckbox(f,220,-104,_AN_S[81],function(val)AN.db.showHistory=val end)f.cbMinimap=CreateCheckbox(f,16,-132,_AN_S[82],function(val)AN.db.showMinimap=val
if AN.UpdateMinimapVisibility then AN:UpdateMinimapVisibility()end end)f.cbKeyText=CreateCheckbox(f,220,-132,_AN_S[83],function(val)AN.db.showKeyText=val
if AN.HUD then AN.HUD:UpdateKeyText()end end)f.cbHUDTooltip=CreateCheckbox(f,16,-160,_AN_S[84],function(val)AN.db.showHUDTooltip=val end)f.cbNiudaLogo=CreateCheckbox(f,220,-160,_AN_S[85],function(val)AN.db.showNiudaLogo=val
if AN.HUD then AN.HUD:RefreshState()end end)
local keyBtns={}f.keyBtns=keyBtns
local
function StopCapture()activeCaptureSlot=nil
for _,kb in ipairs(keyBtns)do kb.active=false
if kb.SetPropagateKeyboardInput then kb:SetPropagateKeyboardInput(true)end kb:EnableKeyboard(false)kb:EnableMouseWheel(false)kb:SetBackdropColor(0.16,0.18,0.22,0.95)kb:SetBackdropBorderColor(0.45,0.40,0.30,0.95)end AN:RefreshConfigUI()end
local KEY_SLOT_FIELDS={[1]=_AN_S[86],[2]=_AN_S[87],[3]=_AN_S[88]}
local KEY_SLOT_LABELS={[1]=_AN_S[89],[2]=_AN_S[90],[3]=_AN_S[91]}
local
function ApplyCapturedKey(slot,newKey)
if not newKey then return end
local field=KEY_SLOT_FIELDS[slot]
if not field then return end
if newKey~=""then for s,otherField in pairs(KEY_SLOT_FIELDS)do if s~=slot and strtrim(AN.db[otherField]or""):upper()==newKey then AN.db[otherField]=""end end end AN.db[field]=newKey
if AN.Engine then AN.Engine:ApplyKeybind()end
if AN.HUD then AN.HUD:UpdateKeyText()end StopCapture()AN:Print(string.format(_AN_S[92],KEY_SLOT_LABELS[slot],newKey~=""and newKey or _AN_S[93]))end
local
function CreateKeyBindRow(slot,yOffset,labelText)
local lbl=f:CreateFontString(nil,_AN_S[14])lbl:SetFont(AN:GetFont(),13,_AN_S[15])lbl:SetPoint(_AN_S[13],18,yOffset)lbl:SetText(labelText)
local kb=CreateSmallBtn(f,175,25,"",nil)kb:SetPoint(_AN_S[16],lbl,_AN_S[17],6,0)kb:RegisterForClicks(_AN_S[94])keyBtns[slot]=kb
local hint=f:CreateFontString(nil,_AN_S[14])hint:SetFont(AN:GetFont(),11,_AN_S[15])hint:SetPoint(_AN_S[16],kb,_AN_S[17],8,0)hint:SetTextColor(0.68,0.68,0.68)hint:SetText(_AN_S[95])kb:SetScript(_AN_S[18],function(self,btn)AN:PlayClickSound()
if activeCaptureSlot==slot then if btn==_AN_S[29] or btn==_AN_S[96] then if btn==_AN_S[96] then StopCapture()end
return end
local mapped=BuildModifiedKey(btn:upper())
if mapped then ApplyCapturedKey(slot,mapped)end
return end
if activeCaptureSlot~=nil then StopCapture()end
if btn==_AN_S[96] then ApplyCapturedKey(slot,"")
return end
if InCombatLockdown()then AN:Print(_AN_S[97])
return end activeCaptureSlot=slot self.active=true self:SetBackdropColor(0.32,0.24,0.08,1)self:SetBackdropBorderColor(1,0.82,0.2,1)self.fs:SetText(_AN_S[98])self:EnableKeyboard(true)
if self.SetPropagateKeyboardInput then self:SetPropagateKeyboardInput(false)end self:EnableMouseWheel(true)end)kb:SetScript(_AN_S[99],function(_,key)
if activeCaptureSlot~=slot then return end
if key==_AN_S[100] then StopCapture()
return end
local mapped=BuildModifiedKey(key)
if mapped then ApplyCapturedKey(slot,mapped)end end)kb:SetScript(_AN_S[101],function(_,delta)
if activeCaptureSlot~=slot then return end
local wheelKey=(delta>0)and _AN_S[102] or _AN_S[103]
local mapped=BuildModifiedKey(wheelKey)
if mapped then ApplyCapturedKey(slot,mapped)end end)end CreateKeyBindRow(1,-194,_AN_S[104])CreateKeyBindRow(2,-226,_AN_S[105])CreateKeyBindRow(3,-258,_AN_S[106])f.keyBtn=keyBtns[1]f:SetScript(_AN_S[107],function()
if activeCaptureSlot~=nil then StopCapture()end end)
local sizeLabel=f:CreateFontString(nil,_AN_S[14])sizeLabel:SetFont(AN:GetFont(),13,_AN_S[15])sizeLabel:SetPoint(_AN_S[13],18,-294)sizeLabel:SetText(_AN_S[108])f.sizeBtns={}
local sizes={{44,_AN_S[109]},{56,_AN_S[110]},{68,_AN_S[111]}}
for idx,item in ipairs(sizes)do local sb=CreateSmallBtn(f,60,23,item[2],function()AN.db.hudSize=item[1]
if AN.HUD then AN.HUD:ApplyLayout()end
if AN.Engine then AN.Engine:SyncAnchor()end AN:RefreshConfigUI()end)sb:SetPoint(_AN_S[16],sizeLabel,_AN_S[17],6+(idx-1)*66,0)sb.sizeVal=item[1]f.sizeBtns[idx]=sb end
local resetBtn=CreateSmallBtn(f,78,23,_AN_S[112],function()AN:ResetLayout()end)resetBtn:SetPoint(_AN_S[16],sizeLabel,_AN_S[17],210,0)
local sep2=f:CreateTexture(nil,_AN_S[32])sep2:SetHeight(1)sep2:SetPoint(_AN_S[13],12,-328)sep2:SetPoint(_AN_S[35],-12,-328)sep2:SetColorTexture(0.78,0.61,0.43,0.45)
local secCommonTitle=f:CreateFontString(nil,_AN_S[14])secCommonTitle:SetFont(AN:GetFont(),13,_AN_S[15])secCommonTitle:SetPoint(_AN_S[13],16,-338)secCommonTitle:SetText(_AN_S[113])
local popupMenu=CreateFrame(_AN_S[26],_AN_S[114],UIParent,_AN_S[20])popupMenu:SetFrameStrata(_AN_S[115])popupMenu:SetFrameLevel(100)popupMenu:SetClampedToScreen(true)popupMenu:EnableMouse(true)popupMenu:SetBackdrop({bgFile=_AN_S[21],edgeFile=_AN_S[21],edgeSize=1,})popupMenu:SetBackdropColor(0.10,0.11,0.14,0.98)popupMenu:SetBackdropBorderColor(0.78,0.61,0.43,0.95)popupMenu:Hide()popupMenu.rows={}popupMenu.activeKind=nil f.popupMenu=popupMenu
local
function HideSubmenu()popupMenu:Hide()popupMenu.activeKind=nil
if GameTooltip and GameTooltip:IsOwned(popupMenu)then GameTooltip:Hide()end end
local
function ShowRowTooltip(row,info)
if not GameTooltip or not info then return end GameTooltip:SetOwner(row,_AN_S[74],6,0)
if info.kind==_AN_S[116] and info.slotID then local hasItem=GameTooltip:SetInventoryItem(_AN_S[117],info.slotID)
if not hasItem then GameTooltip:SetText(info.label,1,0.82,0)GameTooltip:AddLine(_AN_S[118],0.75,0.75,0.75,true)end elseif(info.kind==_AN_S[119] or info.kind==_AN_S[120])and info.spellID and GameTooltip.SetSpellByID then GameTooltip:SetSpellByID(info.spellID)elseif info.kind==_AN_S[121] and info.itemID and GameTooltip.SetItemByID then GameTooltip:SetItemByID(info.itemID)else GameTooltip:SetText(info.title or info.label or"",1,0.82,0)
if info.desc then GameTooltip:AddLine(info.desc,0.85,0.85,0.85,true)end end GameTooltip:Show()end
local
function GetOrCreatePopupRow(idx)
local row=popupMenu.rows[idx]
if not row then row=CreateFrame(_AN_S[19],nil,popupMenu)row:SetHeight(26)
local hl=row:CreateTexture(nil,_AN_S[122])hl:SetAllPoints()hl:SetColorTexture(0.28,0.32,0.40,0.55)
local cb=CreateFrame(_AN_S[11],nil,row,_AN_S[12])cb:SetSize(22,22)cb:SetPoint(_AN_S[16],4,0)cb:EnableMouse(false)row.cb=cb
local icon=row:CreateTexture(nil,_AN_S[32])icon:SetSize(20,20)icon:SetPoint(_AN_S[17],-8,0)icon:SetTexCoord(0.08,0.92,0.08,0.92)row.icon=icon
local lbl=row:CreateFontString(nil,_AN_S[14])lbl:SetFont(AN:GetFont(),12,_AN_S[15])lbl:SetPoint(_AN_S[16],cb,_AN_S[17],4,0)lbl:SetPoint(_AN_S[17],icon,_AN_S[16],-6,0)lbl:SetJustifyH(_AN_S[16])row.lbl=lbl row:SetScript(_AN_S[23],function(selfRow)
if selfRow.tipInfo then ShowRowTooltip(selfRow,selfRow.tipInfo)end end)row:SetScript(_AN_S[24],function()
if GameTooltip then GameTooltip:Hide()end end)popupMenu.rows[idx]=row end
return row end
local
function StylePopupRow(row,checked,available,iconTex,labelText,isCloseRow)row.cb:SetChecked(checked)
if not available then row.cb:SetAlpha(0.35)row.lbl:SetTextColor(0.45,0.45,0.45)elseif checked then row.cb:SetAlpha(1.0)
if isCloseRow then row.lbl:SetTextColor(1.0,0.45,0.45)else row.lbl:SetTextColor(1.0,0.92,0.55)end else row.cb:SetAlpha(0.75)row.lbl:SetTextColor(0.55,0.55,0.55)end row.lbl:SetText(labelText)
if iconTex then row.icon:SetTexture(iconTex)row.icon:SetDesaturated((not available)or(not checked))row.icon:SetAlpha(available and(checked and 1.0 or 0.45)or 0.30)row.icon:Show()else row.icon:Hide()end end
local
function NotifyBurstConfigChanged()
if AN.Engine then AN.Engine:RebuildActions()end AN:RefreshConfigUI()end
local
function OpenBurstSubmenu(anchorBtn)
if popupMenu:IsShown()and popupMenu.activeKind==_AN_S[123] then HideSubmenu()
return end
local D=AN.Driver
if not D then return end D:EnsureCommonBurstDefaults()
local apl=AN:GetActiveAPL()
local entries=D:GetCommonBurstEntries(apl)
local cbCfg=AN.db.commonBurst
for _,r in ipairs(popupMenu.rows)do r:Hide()end
local totalRows=1+#entries
local menuW=156 popupMenu:SetSize(menuW,totalRows*26+10)popupMenu:ClearAllPoints()popupMenu:SetPoint(_AN_S[13],anchorBtn,_AN_S[124],0,-2)
local offRow=GetOrCreatePopupRow(1)offRow:ClearAllPoints()offRow:SetPoint(_AN_S[13],2,-5)offRow:SetWidth(menuW-4)
local isOff=(not cbCfg.enabled)StylePopupRow(offRow,isOff,true,nil,_AN_S[125],true)offRow.tipInfo={title=_AN_S[126],desc=_AN_S[127]}offRow:SetScript(_AN_S[18],function()AN:PlayClickSound()cbCfg.enabled=false NotifyBurstConfigChanged()popupMenu.activeKind=nil OpenBurstSubmenu(anchorBtn)end)offRow:Show()
for idx,entry in ipairs(entries)do local row=GetOrCreatePopupRow(idx+1)row:ClearAllPoints()row:SetPoint(_AN_S[13],2,-5-idx*26)row:SetWidth(menuW-4)
if not entry.available then StylePopupRow(row,false,false,entry.icon,entry.label,false)row.tipInfo={title=_AN_S[128],desc=_AN_S[129]}row:SetScript(_AN_S[18],nil)else local checked=cbCfg.enabled and(cbCfg.items[entry.key]~=false)StylePopupRow(row,checked,true,entry.icon,entry.label,false)row.tipInfo=entry row:SetScript(_AN_S[18],function()AN:PlayClickSound()
if not cbCfg.enabled then cbCfg.enabled=true
for _,e2 in ipairs(entries)do if e2.available then cbCfg.items[e2.key]=(e2.key==entry.key)end end else cbCfg.items[entry.key]=not(cbCfg.items[entry.key]~=false)
local anyOn=false
for _,e2 in ipairs(entries)do if e2.available and cbCfg.items[e2.key]~=false then anyOn=true break end end
if not anyOn then cbCfg.enabled=false end end NotifyBurstConfigChanged()popupMenu.activeKind=nil OpenBurstSubmenu(anchorBtn)end)end row:Show()end popupMenu.activeKind=_AN_S[123] popupMenu:Show()end
local
function OpenPotionSubmenu(anchorBtn)
if popupMenu:IsShown()and popupMenu.activeKind==_AN_S[121] then HideSubmenu()
return end
local D=AN.Driver
if not D then return end D:EnsureCommonBurstDefaults()
local opts=D.POTION_OPTIONS
local curKey=AN.db.commonPotion or _AN_S[130]
for _,r in ipairs(popupMenu.rows)do r:Hide()end
local menuW=152 popupMenu:SetSize(menuW,#opts*26+10)popupMenu:ClearAllPoints()popupMenu:SetPoint(_AN_S[13],anchorBtn,_AN_S[124],0,-2)
for idx,opt in ipairs(opts)do local row=GetOrCreatePopupRow(idx)row:ClearAllPoints()row:SetPoint(_AN_S[13],2,-5-(idx-1)*26)row:SetWidth(menuW-4)
local selected=(curKey==opt.key)
local isClose=(opt.key==_AN_S[130])
local potIcon=nil
if opt.itemID then if C_Item and C_Item.GetItemIconByID then potIcon=C_Item.GetItemIconByID(opt.itemID)elseif GetItemIcon then potIcon=GetItemIcon(opt.itemID)end end StylePopupRow(row,selected,true,potIcon,opt.label,isClose)
if isClose then row.tipInfo={title=_AN_S[131],desc=_AN_S[132]}else row.tipInfo={kind=_AN_S[121],itemID=opt.itemID,label=opt.label}end row:SetScript(_AN_S[18],function()AN:PlayClickSound()AN.db.commonPotion=opt.key NotifyBurstConfigChanged()popupMenu.activeKind=nil OpenPotionSubmenu(anchorBtn)end)row:Show()end popupMenu.activeKind=_AN_S[121] popupMenu:Show()end
local burstLbl=f:CreateFontString(nil,_AN_S[14])burstLbl:SetFont(AN:GetFont(),12,_AN_S[15])burstLbl:SetPoint(_AN_S[13],18,-366)burstLbl:SetText(_AN_S[133])
local burstDropBtn=CreateSmallBtn(f,132,24,_AN_S[134],function(selfBtn)OpenBurstSubmenu(selfBtn)end)burstDropBtn:SetPoint(_AN_S[16],burstLbl,_AN_S[17],2,0)f.burstDropBtn=burstDropBtn
local potLbl=f:CreateFontString(nil,_AN_S[14])potLbl:SetFont(AN:GetFont(),12,_AN_S[15])potLbl:SetPoint(_AN_S[16],burstDropBtn,_AN_S[17],14,0)potLbl:SetText(_AN_S[135])
local potionDropBtn=CreateSmallBtn(f,118,24,_AN_S[136],function(selfBtn)OpenPotionSubmenu(selfBtn)end)potionDropBtn:SetPoint(_AN_S[16],potLbl,_AN_S[17],2,0)f.potionDropBtn=potionDropBtn f:HookScript(_AN_S[107],function()HideSubmenu()
if helpFrame then helpFrame:Hide()end
if f.classFrame then f.classFrame:Hide()end end)
local qb=CreateFrame(_AN_S[26],_AN_S[137],UIParent,_AN_S[20])qb:SetSize(305,40)qb:SetFrameStrata(_AN_S[138])qb:SetFrameLevel(35)qb:SetClampedToScreen(true)qb:SetMovable(true)qb:EnableMouse(true)qb:RegisterForDrag(_AN_S[29])
local
function SaveQuickBarPos()qb:StopMovingOrSizing()
local p,_,rp,x,y=qb:GetPoint()
if AN.db then AN.db.quickBarPoint={p or _AN_S[22],rp or _AN_S[22],math.floor(x+0.5),math.floor(y+0.5)}end end qb:SetScript(_AN_S[30],qb.StartMoving)qb:SetScript(_AN_S[31],SaveQuickBarPos)qb:SetBackdrop({bgFile=_AN_S[21],edgeFile=_AN_S[21],edgeSize=1,})qb:SetBackdropColor(0.08,0.09,0.11,0.94)qb:SetBackdropBorderColor(0.78,0.61,0.43,0.95)
if AN.db and AN.db.showQuickBar==false then qb:Hide()else qb:Show()end
local dragHandle=CreateFrame(_AN_S[26],nil,qb)dragHandle:SetPoint(_AN_S[13],1,-1)dragHandle:SetPoint(_AN_S[35],-1,-1)dragHandle:SetHeight(10)dragHandle:EnableMouse(true)dragHandle:RegisterForDrag(_AN_S[29])dragHandle:SetScript(_AN_S[30],function()qb:StartMoving()end)dragHandle:SetScript(_AN_S[31],SaveQuickBarPos)
local dragBar=dragHandle:CreateTexture(nil,_AN_S[32])dragBar:SetAllPoints()dragBar:SetColorTexture(0.28,0.23,0.16,0.96)dragHandle:SetScript(_AN_S[23],function(selfHandle)dragBar:SetColorTexture(0.42,0.34,0.22,1.0)
if GameTooltip then GameTooltip:SetOwner(selfHandle,_AN_S[139],0,4)GameTooltip:SetText(_AN_S[140],1,0.85,0.4)GameTooltip:Show()end end)dragHandle:SetScript(_AN_S[24],function()dragBar:SetColorTexture(0.28,0.23,0.16,0.96)
if GameTooltip then GameTooltip:Hide()end end)
local dragSep=qb:CreateTexture(nil,_AN_S[32])dragSep:SetPoint(_AN_S[13],1,-11)dragSep:SetPoint(_AN_S[35],-1,-11)dragSep:SetHeight(1)dragSep:SetColorTexture(0.78,0.61,0.43,0.65)
local
function PositionQuickBar()qb:ClearAllPoints()
local pt=AN.db and AN.db.quickBarPoint
local isLegacyDefault=type(pt)==_AN_S[141] and pt[1]==_AN_S[22] and pt[2]==_AN_S[22] and pt[3]==0 and pt[4]==-205
if type(pt)==_AN_S[141] and not isLegacyDefault then qb:SetPoint(pt[1]or _AN_S[22],UIParent,pt[2]or _AN_S[22],pt[3]or 0,pt[4]or-82)elseif AN.HUD and AN.HUD.frame then qb:SetPoint(_AN_S[142],AN.HUD.frame,"TOP",0,8)else qb:SetPoint(_AN_S[22],UIParent,_AN_S[22],0,-82)end end PositionQuickBar()AN.ResetQuickBarPosition=PositionQuickBar qb.btnEnable=CreateSmallBtn(qb,44,22,_AN_S[143],function()AN:SetEnabled(not AN.db.enabled)end,11)qb.btnEnable:SetPoint(_AN_S[13],4,-15)qb.btnBurst=CreateSmallBtn(qb,56,22,_AN_S[144],function(selfBtn)OpenBurstSubmenu(selfBtn)end,11)qb.btnBurst:SetPoint(_AN_S[16],qb.btnEnable,_AN_S[17],3,0)qb.btnPotion=CreateSmallBtn(qb,58,22,_AN_S[145],function(selfBtn)OpenPotionSubmenu(selfBtn)end,11)qb.btnPotion:SetPoint(_AN_S[16],qb.btnBurst,_AN_S[17],3,0)qb.btnAOE=CreateSmallBtn(qb,52,22,_AN_S[146],function()HideSubmenu()
if AN.Driver and AN.Driver.SetAOEEnabled then AN.Driver:SetAOEEnabled(not AN.Driver:IsAOEEnabled())else AN.db.aoeEnabled=not(AN.db.aoeEnabled~=false)end AN:RefreshConfigUI()end,11)qb.btnAOE:SetPoint(_AN_S[16],qb.btnPotion,_AN_S[17],3,0)qb.btnMenu=CreateSmallBtn(qb,36,22,_AN_S[147],function()HideSubmenu()AN:ToggleConfigFrame()end,11)qb.btnMenu:SetPoint(_AN_S[16],qb.btnAOE,_AN_S[17],3,0)qb.btnHide=CreateSmallBtn(qb,36,22,_AN_S[148],function()HideSubmenu()
if AN.db then AN.db.showQuickBar=false end qb:Hide()end,11)qb.btnHide:SetPoint(_AN_S[16],qb.btnMenu,_AN_S[17],3,0)qb:SetScript(_AN_S[107],function()
if popupMenu and popupMenu:IsShown()and not(configFrame and configFrame:IsShown())then HideSubmenu()end end)quickBarFrame=qb
local sep3=f:CreateTexture(nil,_AN_S[32])sep3:SetHeight(1)sep3:SetPoint(_AN_S[13],12,-398)sep3:SetPoint(_AN_S[35],-12,-398)sep3:SetColorTexture(0.78,0.61,0.43,0.45)
local sec2Title=f:CreateFontString(nil,_AN_S[14])sec2Title:SetFont(AN:GetFont(),13,_AN_S[15])sec2Title:SetPoint(_AN_S[13],16,-408)sec2Title:SetText(_AN_S[149])
local aplNameText=f:CreateFontString(nil,_AN_S[14])aplNameText:SetFont(AN:GetFont(),13,_AN_S[15])aplNameText:SetPoint(_AN_S[13],18,-432)f.aplNameText=aplNameText
local switchAPLBtn=CreateSmallBtn(f,84,22,_AN_S[150],function()AN:SelectAPL(nil)end)switchAPLBtn:SetPoint(_AN_S[35],-16,-429)f.switchAPLBtn=switchAPLBtn
local aplDescText=f:CreateFontString(nil,_AN_S[14])aplDescText:SetFont(AN:GetFont(),11,_AN_S[15])aplDescText:SetPoint(_AN_S[13],18,-454)aplDescText:SetWidth(394)aplDescText:SetJustifyH(_AN_S[16])aplDescText:SetTextColor(0.72,0.76,0.80)f.aplDescText=aplDescText f.aplOptionChecks={}configFrame=f self:RefreshConfigUI()end
function AN:RefreshConfigUI()
if not configFrame or not self.db then return end
local f=configFrame f.cbEnabled:SetChecked(self.db.enabled)f.cbLocked:SetChecked(self.db.locked)f.cbAlwaysShow:SetChecked(self.db.alwaysShowHUD)f.cbHistory:SetChecked(self.db.showHistory)f.cbMinimap:SetChecked(self.db.showMinimap)f.cbKeyText:SetChecked(self.db.showKeyText)
if f.cbHUDTooltip then f.cbHUDTooltip:SetChecked(self.db.showHUDTooltip~=false)
if f.cbNiudaLogo then f.cbNiudaLogo:SetChecked(self.db.showNiudaLogo~=false)end end
if activeCaptureSlot~=1 and f.keyBtns and f.keyBtns[1]then local kt1=(self.db.triggerKey and self.db.triggerKey~="")and self.db.triggerKey or _AN_S[151] f.keyBtns[1].fs:SetText(_AN_S[152]..kt1.."|r")end
if activeCaptureSlot~=2 and f.keyBtns and f.keyBtns[2]then local kt2=(self.db.triggerKey2 and self.db.triggerKey2~="")and self.db.triggerKey2 or _AN_S[151] f.keyBtns[2].fs:SetText(_AN_S[152]..kt2.."|r")end
if activeCaptureSlot~=3 and f.keyBtns and f.keyBtns[3]then local kt3=(self.db.aoeKey and self.db.aoeKey~="")and self.db.aoeKey or _AN_S[151] f.keyBtns[3].fs:SetText(_AN_S[152]..kt3.."|r")end
for _,sb in ipairs(f.sizeBtns)do local matched=(tonumber(self.db.hudSize)==sb.sizeVal)sb.active=matched
if matched then sb:SetBackdropColor(0.28,0.24,0.14,1)sb:SetBackdropBorderColor(0.95,0.78,0.35,1)else sb:SetBackdropColor(0.16,0.18,0.22,0.95)sb:SetBackdropBorderColor(0.45,0.40,0.30,0.95)end end
local apl=self:GetActiveAPL()
if AN.Driver and f.burstDropBtn and f.potionDropBtn then AN.Driver:EnsureCommonBurstDefaults()
local cbCfg=self.db.commonBurst
if not cbCfg.enabled then f.burstDropBtn.fs:SetText(_AN_S[153])else local entries=AN.Driver:GetCommonBurstEntries(apl)
local cnt=0
for _,e in ipairs(entries)do if e.available and cbCfg.items[e.key]~=false then cnt=cnt+1 end end f.burstDropBtn.fs:SetText(string.format(_AN_S[154],cnt))end
local pot=AN.Driver:GetSelectedPotion()
if pot then f.potionDropBtn.fs:SetText(_AN_S[152]..pot.label.._AN_S[155])else f.potionDropBtn.fs:SetText(_AN_S[153])end end
if quickBarFrame then local enabled=(self.db.enabled==true)quickBarFrame.btnEnable.fs:SetText(enabled and _AN_S[156] or _AN_S[157])
if AN.Driver then local cbCfg=self.db.commonBurst
if not cbCfg or not cbCfg.enabled then quickBarFrame.btnBurst.fs:SetText(_AN_S[158])else local entries=AN.Driver:GetCommonBurstEntries(apl)
local cnt=0
for _,e in ipairs(entries)do if e.available and cbCfg.items[e.key]~=false then cnt=cnt+1 end end quickBarFrame.btnBurst.fs:SetText(string.format(_AN_S[159],cnt))end
local pot=AN.Driver:GetSelectedPotion()
if pot then local shortPot=pot.label:gsub(_AN_S[160],"")quickBarFrame.btnPotion.fs:SetText(_AN_S[152]..shortPot.._AN_S[161])else quickBarFrame.btnPotion.fs:SetText(_AN_S[162])end end
local aoeOn=(AN.Driver and AN.Driver.IsAOEEnabled)and AN.Driver:IsAOEEnabled()or(self.db.aoeEnabled~=false)quickBarFrame.btnAOE.fs:SetText(aoeOn and _AN_S[163] or _AN_S[164])end
for _,cb in ipairs(f.aplOptionChecks)do cb:Hide()end f.switchAPLBtn:SetShown(#self.APLList>1)
if not apl then f.aplNameText:SetText(_AN_S[165])f.aplDescText:SetText(_AN_S[166])f:SetHeight(505)
return end f.aplNameText:SetText(_AN_S[167]..(apl.name or apl.id).."|r")f.aplDescText:SetText(apl.desc or"")
local cfg=self:EnsureAPLConfig(apl)
local opts=apl.options or{}
local startY=-490
for idx,opt in ipairs(opts)do local cb=f.aplOptionChecks[idx]
if not cb then cb=CreateCheckbox(f,18,startY-(idx-1)*28,"",nil)f.aplOptionChecks[idx]=cb end cb:ClearAllPoints()cb:SetPoint(_AN_S[13],18,startY-(idx-1)*28)cb.label:SetText(opt.label or opt.key)cb:SetChecked(cfg[opt.key]~=false)cb:SetScript(_AN_S[18],function(selfBtn)AN:PlayClickSound()cfg[opt.key]=selfBtn:GetChecked()and true or false end)cb:Show()end
local neededHeight=math.max(540,506+#opts*28)f:SetHeight(neededHeight)end
function AN:ToggleQuickBar()
if not configFrame then self:InitConfigFrame()end
if not quickBarFrame then return end
if quickBarFrame:IsShown()then if self.db then self.db.showQuickBar=false end quickBarFrame:Hide()else if self.db then self.db.showQuickBar=true end self:RefreshConfigUI()quickBarFrame:Show()end end
function AN:ToggleConfigFrame()
if not configFrame then self:InitConfigFrame()end
if configFrame:IsShown()then configFrame:Hide()else self:RefreshConfigUI()configFrame:Show()end end
