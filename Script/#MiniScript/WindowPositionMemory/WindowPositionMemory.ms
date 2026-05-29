
try (DestroyDialog WindowPositionMemory) catch()
rollout WindowPositionMemory "3dsMax Window Position Memory" width: 500
(
    local MXSPosAndSizeArr 
    local ListenerdPosAndSizeArr
	local MaterialEditorPosAndSizeArr
	local LayerExplorerPosArr
	local LayerExplorerSizeArr
	local saveArr = #()
	
	local iniForderPath = scriptsPath
-- 	local iniForderPath = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MiniScript/DialogPosSizeDisplay/"
	
-- 	on OpenForder_StartUp picked do (	forder_path = scriptsPath + "Startup\\"  ; shelllaunch "c:\\windows\\explorer" (forder_path)   )

	
	local iniPathList = getFiles (iniForderPath + "*.ini")
	local iniFilesName = for f in iniPathList collect (filenameFromPath f)
	
	label 'aaa' "" across:5 
	label 'x' "x" 
	label 'y' "y"
	label 'w' "w" 
	label 'h' "h"
	
    label 'MXS_SciTEWindow' "MaxScript" across:5
    label 'MXS_SciTEWindow_x' 
    label 'MXS_SciTEWindow_y' 
	label 'MXS_SciTEWindow_w' 
	label 'MXS_SciTEWindow_h' 

    label 'MAXScriptListener' "MaxScript Listener" across:5
    label 'MAXScriptListener_x'
    label 'MAXScriptListener_y' 
	label 'MAXScriptListener_w' 
	label 'MAXScriptListener_h' 
	
	label 'Layer Explorer' "Layer Explorer" across:5
    label 'LayerExplorerArr_x'
    label 'LayerExplorerArr_y' 
	label 'LayerExplorerArr_w' 
	label 'LayerExplorerArr_h' 
	
	label 'Material Editor' "Material Editor" across:5
    label 'MaterialEditorPosAndSize_x'
    label 'MaterialEditorPosAndSize_y' 
	label 'MaterialEditorPosAndSize_w' 
	label 'MaterialEditorPosAndSize_h'
	label 'empty1'
	
	
	editText 'edt1'  text: (iniForderPath + "WindowPositionMemory.ini") align:#left  
	
	button 'SaveDialog' "Save"  across:4
	button 'UpdateValue' "Update" 
	button 'LoadDialog' "Load"
	button 'OpenForder' "Open .ini Forder"
	
	fn getWindowPosition = 
	(
	try(
		saveArr = #() 
		
        for child in (windows.getChildrenHWND 0) where (child[4] == "MXS_SciTEWindow") do 
        (
            MXSPosAndSize = windows.getWindowPos child[1]
			MXSPosAndSize = MXSPosAndSize as string
			MXSPosAndSize = substituteString MXSPosAndSize "Box2" ""
			MXSPosAndSize = substituteString MXSPosAndSize ")" ""
			MXSPosAndSize = substituteString MXSPosAndSize "(" ""
            MXSPosAndSizeArr = filterString MXSPosAndSize " "
            
            MXS_SciTEWindow_x.text = MXSPosAndSizeArr[1] as string
            MXS_SciTEWindow_y.text = MXSPosAndSizeArr[2] as string
			MXS_SciTEWindow_w.text = MXSPosAndSizeArr[3] as string
			MXS_SciTEWindow_h.text = MXSPosAndSizeArr[4] as string
        )

        for child in (windows.getChildrenHWND 0 parent:#max) where (child[5] == "MAXScript Listener") do
        (
            ListenerdPosAndSize = windows.getWindowPos child[1]
			ListenerdPosAndSize = ListenerdPosAndSize as string
			ListenerdPosAndSize = substituteString ListenerdPosAndSize "Box2" ""
			ListenerdPosAndSize = substituteString ListenerdPosAndSize ")" ""
			ListenerdPosAndSize = substituteString ListenerdPosAndSize "(" ""
            ListenerdPosAndSizeArr = filterString ListenerdPosAndSize " "
            
            MAXScriptListener_x.text = ListenerdPosAndSizeArr[1] as string
            MAXScriptListener_y.text = ListenerdPosAndSizeArr[2] as string
			MAXScriptListener_w.text = ListenerdPosAndSizeArr[3] as string
			MAXScriptListener_h.text = ListenerdPosAndSizeArr[4] as string
        )	
		
		LayerExplorerPos = SceneExplorerManager.GetExplorerPosition "Layer Explorer"
		LayerExplorerSize = SceneExplorerManager.GetExplorerSize "Layer Explorer"
		
		LayerExplorerPos = LayerExplorerPos as string
		LayerExplorerPos = substituteString LayerExplorerPos "[" ""
		LayerExplorerPos = substituteString LayerExplorerPos "]" ""
		LayerExplorerPosArr = filterString LayerExplorerPos ","
		
		LayerExplorerSize = LayerExplorerSize as string
		LayerExplorerSize = substituteString LayerExplorerSize "[" ""
		LayerExplorerSize = substituteString LayerExplorerSize "]" ""
		LayerExplorerSizeArr = filterString LayerExplorerSize ","
		
		
		LayerExplorerArr_x.text = LayerExplorerPosArr[1] as string
		LayerExplorerArr_y.text = LayerExplorerPosArr[2] as string
		LayerExplorerArr_w.text = LayerExplorerSizeArr[1] as string
		LayerExplorerArr_h.text = LayerExplorerSizeArr[2] as string
		
		for child in (windows.getChildrenHWND 0 ) where (child[5] == "Slate Material Editor")  do                
		(
			MaterialEditorPosAndSize = windows.getWindowPos child[1]
			MaterialEditorPosAndSize = MaterialEditorPosAndSize as string
			MaterialEditorPosAndSize = substituteString MaterialEditorPosAndSize "Box2" ""
			MaterialEditorPosAndSize = substituteString MaterialEditorPosAndSize ")" ""
			MaterialEditorPosAndSize = substituteString MaterialEditorPosAndSize "(" ""
			MaterialEditorPosAndSizeArr = filterString MaterialEditorPosAndSize " "
		
			MaterialEditorPosAndSize_x.text = MaterialEditorPosAndSizeArr[1] as string
			MaterialEditorPosAndSize_y.text = MaterialEditorPosAndSizeArr[2] as string
			MaterialEditorPosAndSize_w.text = MaterialEditorPosAndSizeArr[3] as string
			MaterialEditorPosAndSize_h.text = MaterialEditorPosAndSizeArr[4] as string	
			
		)

		join saveArr MXSPosAndSizeArr
		join saveArr ListenerdPosAndSizeArr
		join saveArr LayerExplorerPosArr
		join saveArr LayerExplorerSizeArr
		join saveArr MaterialEditorPosAndSizeArr
	)
	catch()
	)
	
	fn iniSave = 
    (

		IniName = iniForderPath + "WindowPositionMemory.ini"
		if doesFileExist IniName do deleteFile IniName
		for i = 1 to saveArr.count do
		( 
			setIniSetting IniName "Array" ("Value" + i as string) (saveArr[i] as string) 
			print IniName
		)
		iniPathList = getFiles (iniForderPath + "*.ini")
		iniFilesName = for f in iniPathList collect (filenameFromPath f)

		
    )
	
	fn iniLoad =
	(
		try
		(
			iniFilePath = iniForderPath + "WindowPositionMemory.ini"
			iniArr = #()
			
			for i = 1 to 16 do
			(
				valueStr = getIniSetting iniFilePath "Array" ("Value" + i as string)
				if valueStr != undefined do append iniArr valueStr
			)
			
			for child in (windows.getChildrenHWND 0) where (child[5] == "Slate Material Editor")  do 
			(
				UIAccessor.CloseDialog child[1]
				windows.setWindowPos child[1] (iniArr[13] as float) (iniArr[14] as float) (iniArr[15] as float) (iniArr[16] as float) true 
			)
			if MatEditor.isOpen() == false then MatEditor.Open() else MatEditor.Close() 

			for child in (windows.getChildrenHWND 0) where (child[4] == "MXS_SciTEWindow")  do 
			(
				UIAccessor.CloseDialog child[1]
				actionMan.executeAction 0 "40839"  -- MAX Script: MAXScript Editor
				windows.setWindowPos child[1] (iniArr[1] as integer) (iniArr[2] as integer) (iniArr[3] as integer) (iniArr[4] as integer) true 
			)
			
			for child in (windows.getChildrenHWND 0 parent:#max) where (child[5] == "MAXScript Listener")  do 
			(
				UIAccessor.CloseDialog child[1]
				actionMan.executeAction 0 "40472"  -- MAX Script: MAXScript Listener
				windows.setWindowPos child[1] (iniArr[5] as integer) (iniArr[6] as integer) (iniArr[7] as integer) (iniArr[8] as integer) true 
			)
			
			macros.run "Scene Explorer" "SELayerExplorer"
			SceneExplorerManager.CloseExplorer "Layer Explorer"
			SceneExplorerManager.OpenExplorer "Layer Explorer"
			
			SceneExplorerManager.SetExplorerPosition "Layer Explorer" [(iniArr[9] as float) ,(iniArr[10] as float)]
			SceneExplorerManager.SetExplorerSize "Layer Explorer" [(iniArr[11]  as float),(iniArr[12] as float)] 
		)
		catch()
			
	)
	
	on OpenForder pressed do (	forder_path = scriptsPath  ; shelllaunch "c:\\windows\\explorer" (forder_path)   )
	
    on WindowPositionMemory open do ( getWindowPosition() )
	
	on UpdateValue pressed do ( getWindowPosition() )
		
	on SaveDialog pressed do ( getWindowPosition(); iniSave() )
	
	on LoadDialog pressed do ( iniLoad() )

)

CreateDialog WindowPositionMemory
