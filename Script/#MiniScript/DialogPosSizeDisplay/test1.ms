iniFilePath = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MiniScript/DialogPosSizeDisplay/"

	

iniFiles = getFiles (iniFilePath + "*.ini")

-- iniFilesName = filenameFromPath (iniFiles[2])
iniFilesName = for f in iniFiles collect (filenameFromPath f)


try (DestroyDialog unnamedRollout) catch()

rollout unnamedRollout "Untitled" width:172 height:140
(
	
	dropdownList 'ddl1' "DropDownList"  items:#("DialogPosSizeDisplay.ini", "DialogPosSizeDisplay2.ini") 
	editText 'edt1' "" text:"DialogPosSizeDisplay" align:#left
	
	on unnamedRollout open do 
	(
		ddl1.items = iniFilesName
-- 		ddl1.height = 5
	)
on ddl1 selected val do
(
	print ddl1.selected
	cleanFileName = substituteString ddl1.selected ".ini" ""
	edt1.text = cleanFileName
)
 
)
CreateDialog unnamedRollout

