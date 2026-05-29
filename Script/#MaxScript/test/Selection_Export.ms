if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
(
	sel = selection as array
	fPath = "C:/Users/" + sysInfo.username +  "/Desktop/TEST/" 
	for obj in sel do
	(
		select obj
		oPath = (fPath + obj.name + ".obj")
		exportFile (oPath) #noPrompt selectedOnly:true using:ObjExp
	)
	select sel
	ShellLaunch fPath ""
)
