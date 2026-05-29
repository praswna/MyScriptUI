LcT = getLocalTime() 
LCTStr = (LcT[1] as string) + "_" + (LcT[2] as string) + "_" + (LcT[4] as string) +  "__" +(LcT[5] as string) + "_" + (LcT[6] as string) + "_" + (LcT[7] as string) 
out_name = ("C:/Users/" + sysInfo.username +  "/Desktop/Test_txt/"  + "RLTest__" + LCTStr +".txt")
out_file = createfile out_name
RLTest = #()
out_Text =( "ObjName,RL" + "\n")
sel_all = select $*
pos = (($.max + $.min)/2)
pt = point()
pt.pos = pos

CenterPivot $
sel = selection as array

for obj in sel do 
(
	objname = obj.name
	objRL = (objname[12]+ objname[13] + objname[14] as string) 
	i = "OK(none)"
	if objRL == "_R_" then 
		if obj.pos.x < pt.pos.x then
			i = "OK"
		else if obj.pos.x > pt.pos.x then
			i = "XXXXX"
	if objRL == "_L_" then 
		if obj.pos.x > pt.pos.x then
			i = "OK"
		else if obj.pos.x < pt.pos.x then
			i = "XXXXX"
	OK_none_X = (objname +"," + i +"," + "\n")
	append RLTest OK_none_X
)

delete pt	
deselect $
sort RLTest

for i in RLTest do 
(	
	arr_Text = i as string
	append out_Text arr_Text
)	


format "%" out_Text to:out_file
close out_file
notepad = ("C:/Program Files (x86)/Notepad++\notepad")
shellLaunch "scalc.exe" out_name

