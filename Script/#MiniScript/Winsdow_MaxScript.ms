-- iniFilePath = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MiniScript/DialogPosSizeDisplay.ini"

iniForderPath = scriptsPath
iniFilePath = iniForderPath + "WindowPositionMemory.ini"

fn MaxScriptWindowFn = (
	
	try
	(
		
	iniArr = #()	
	for i = 1 to 12 do
	(
		valueStr = getIniSetting iniFilePath "Array" ("Value" + i as string)
		if valueStr != undefined do append iniArr valueStr
	)
		
	for child in (windows.getChildrenHWND 0 parent:#max) where (child[5] == "MAXScript Listener")  do (
		UIAccessor.CloseDialog child[1]
		actionMan.executeAction 0 "40472"  -- MAX Script: MAXScript Listener
		windPosAndSize = windows.getWindowPos child[1]
		windows.setWindowPos child[1] (iniArr[5] as integer) (iniArr[6] as integer) (iniArr[7] as integer) (iniArr[8] as integer) true 
		) 

	for child in (windows.getChildrenHWND 0) where (child[4] == "MXS_SciTEWindow")  do (
		UIAccessor.CloseDialog child[1]
		actionMan.executeAction 0 "40839"  -- MAX Script: MAXScript Editor
		windPosAndSize = windows.getWindowPos child[1]
	 	windows.setWindowPos child[1] (iniArr[1] as integer) (iniArr[2] as integer) (iniArr[3] as integer) (iniArr[4] as integer) true
		)
	)
	catch()
	
)
	
MaxScriptWindowFn()