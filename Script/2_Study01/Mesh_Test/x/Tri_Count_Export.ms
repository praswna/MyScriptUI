with printAllElements on 
(
LcT = getLocalTime() 
LCTStr = (LcT[1] as string) + "_" + (LcT[2] as string) + "_" + (LcT[4] as string) +  "__" +(LcT[5] as string) + "_" + (LcT[6] as string) + "_" + (LcT[7] as string) 

out_name = ("C:/Users/" + sysInfo.username +  "/Desktop/" + "TriCount__" + LCTStr +".txt")
out_file = createfile out_name

TriText = #()
outText = "ObjName,TriCount," + "\n"
	
for i in  $* do 
	(
		TriTotal = ( i.name  + "," + i.mesh.numfaces as string + "," +"\n" )
		append TriText TriTotal
	)
sort TriText

print TriText[1]

for i in TriText do
(
	arrText = i as string
	append outText arrText
)


format "%" outText to:out_file
close out_file

shellLaunch "notepad.exe" out_name

)