
-- iniFilePath = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MiniScript/DialogPosSizeDisplay.ini"

iniForderPath = scriptsPath
iniFilePath = iniForderPath + "WindowPositionMemory.ini"

fn LayerExplorerFn = (
	
	try
	(
		iniArr = #()	
		for i = 1 to 12 do
		(
			valueStr = getIniSetting iniFilePath "Array" ("Value" + i as string)
			if valueStr != undefined do append iniArr valueStr
		)

	macros.run "Scene Explorer" "SELayerExplorer"
	SceneExplorerManager.CloseExplorer "Layer Explorer"
	SceneExplorerManager.OpenExplorer "Layer Explorer"
	
	
	SceneExplorerManager.SetExplorerPosition "Layer Explorer" [(iniArr[9] as float) ,(iniArr[10] as float)]
	SceneExplorerManager.SetExplorerSize "Layer Explorer" [(iniArr[11]  as float),(iniArr[12] as float)] 
-- 	SceneExplorerManager.GetExplorerPosition "Layer Explorer"
		
	)
	catch()
	)
	
LayerExplorerFn()
	
	
