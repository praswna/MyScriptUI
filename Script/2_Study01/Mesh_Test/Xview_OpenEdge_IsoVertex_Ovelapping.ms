LcT = getLocalTime() 
LCTStr = (LcT[1] as string) + "_" + (LcT[2] as string) + "_" + (LcT[4] as string) +  "__" +(LcT[5] as string) + "_" + (LcT[6] as string) + "_" + (LcT[7] as string) 

out_name = ("C:/Users/" + sysInfo.username +  "/Desktop/Test_txt/" + "xVCount__" + LCTStr +".txt")
out_file = createfile out_name

xText = #()
out_Text = ("Obj Name;Tri Count;Open Edge;Isolated Vertice;Overlapping;"+ "\n")
xViewChecker.on = on
xViewChecker.autoUpdate = on	

for obj in $* do
(
	select obj
	oName_tri = (obj.name + ";" + obj.mesh.numfaces as string + ";")
	
	xViewChecker.activeIndex = 3
	oEdge = (xViewChecker.getCurrentOutputCount() as string + ";")
	
	xViewChecker.activeIndex = 5
	iVertex = (xViewChecker.getCurrentOutputCount() as string + ";")
	
	xViewChecker.activeIndex = 6
	Overlapping = (xViewChecker.getCurrentOutputCount() as string + ";"+"\n")
	
	EV =  oName_tri + oEdge + iVertex + Overlapping
	
	append xText EV
)
xViewChecker.on = off

sort xText

for i in xText do
(
	arr_Text = i as string
	append out_Text arr_Text
)

format "%" out_Text to:out_file
close out_file

shellLaunch "scalc.exe" out_name	
