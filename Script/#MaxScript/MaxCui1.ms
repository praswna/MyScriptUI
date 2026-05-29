macroScript MaxCui1_Macro
category:"#MyUI"
toolTip:"MaxCui1"

(
global MaxCui1

try (cui.unregisterDialogBar MaxCui1) catch()
try (closeRolloutFloater MaxCui1) catch()
try (DestroyDialog MaxCui1) catch()

rollout MaxCui1 "MaxCui1" width: 40 height: 200
(
	local ScriptRepository = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#ScriptRepository/"
	local MaxScriptDir = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MaxScript/"
	local MiniScriptDir = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MiniScript/"
	
	local iconSize = [22,22]
	local wSize = 28
	local hSize = 28

	button 'maxStart_btn' "maxStart" width:wSize height:hSize iconName:"Common/Save" iconSize: iconSize	toolTip: " UnitSetup" 
	Checkbutton 'ConvertToCentimeters_btn' "Convert CM"  width:wSize height:hSize 	iconName:"StatusBar\ViewControlPanel/ExtentsAllSelected" iconSize: iconSize toolTip: "Convert To Centimeters"
	
	Checkbutton 'Grid_btn' "Grid" width:wSize height:hSize iconName:"SnapTools\MaxSDK\Grid/GridLines" iconSize: iconSize	toolTip: " Grid"
	
-- 	label 'empty1' 
	button 'miniScriptSet_btn' "miniScriptSet" width:wSize height:hSize iconName:"StateSets/MaxScript" iconSize: iconSize toolTip: " miniScriptSet "
	
	label 'empty2' 
	button 'save_plus' "+" width: wSize height: 150 iconName:"Common/SaveAs"  iconSize: iconSize toolTip: "Save Plus"
	
	label 'empty3'
	button 'File_btn' "File ::" width: wSize height: 50 iconName:"GameExporter/SavePreset"  iconSize: iconSize toolTip: " File Menu" 
	
	label 'empty4' 
	button 'ToggleLayerExplorer_btn' "Open" height:hSize width:wSize  iconName:"MainUI/ToggleLayerExplorer" iconSize: iconSize toolTip: "ToggleLayerExplorer"
	button 'MaxScript_btn' "Open" height:hSize width:wSize  iconName:"StateSets/MaxScript" iconSize: iconSize toolTip: "MaxScript"
	button 'Material_btn' "Material" height:hSize width:wSize  iconName:"MainUI/SlateMaterialEditor" iconSize: iconSize toolTip: "Material"
-- 	label 'empty5' 
	button 'InterfaceSet_btn' "InterfaceSet" height:hSize width:wSize  iconName:"CommandPanel/CreateTypes/Systems" iconSize: iconSize toolTip: "InterfaceSet"
	
		--button 'Mzp_btn' "Mzp" height:hSize width:wSize  iconName:"GameExporter/GameFbxExporterHelp" iconSize: iconSize toolTip: "mzp"
-- 	label 'empty6' 
	button 'WindowPositionMemory_Load' "Win" height:hSize width:wSize  iconSize: iconSize 
		
	fn open_chk =
	(
		if units.SystemType  == #Centimeters and units.displayType == #Metric and units.metricType  == #Centimeters then
		(	ConvertToCentimeters_btn.highlightColor = (color 100 170 100) ; ConvertToCentimeters_btn.checked = true	)
		else
		(	ConvertToCentimeters_btn.highlightColor = red ; ConvertToCentimeters_btn.checked = true	)	
		
		if getGridSpacing() == 10.0 and getGridMajorLines() == 10 then 
		( Grid_btn.highlightColor = (color 100 170 100) ; Grid_btn.checked = true	)	
		else
		( Grid_btn.highlightColor = red ; Grid_btn.checked = true	)	
		
	)
	on maxStart_btn pressed do 
	(
		MaxVer = maxVersion()
		savePath  = "C:/Users/" + sysInfo.username + "/Documents/" + "3ds Max " + (MaxVer[8] as string) + "/scenes/maxstart.max"
		saveMaxFile savePath
		print ("maxstartup.max")	
	)

	on ConvertToCentimeters_btn changed val do
	(
		units.SystemType = #Centimeters
		units.displayType = #Metric
		units.metricType = #Centimeters
		ConvertToCentimeters_btn.highlightColor = (color 100 170 100)
		ConvertToCentimeters_btn.checked = true
	)
	on ConvertToCentimeters_btn rightclick do (max unitsetup )
	on Grid_btn changed val do 
	(
		viewport.setGridVisibility #all true
		SetGridSpacing  10.0
		SetGridMajorLines 10	
		Grid_btn.highlightColor = (color 100 170 100)
		Grid_btn.checked = true
	)
	on MaxCui1 open do (
		open_chk() )
	
	on miniScriptSet_btn pressed do  ( fileIn(MiniScriptDir +  "CloseRolloutFn.ms" ) ;fileIn(MiniScriptDir +  "miniScriptSet.ms" ) ) 
	
-- 	fn OpenRecentText = 
-- 	(
-- 		dotNet.loadAssembly "system.xml"
-- 		xmlDoc=dotNetObject "system.xml.xmlDocument"
-- 		filename="C:\Users\user\AppData\Local\Autodesk\3dsMax\2022 - 64bit\ENU\RecentDocuments.xml"
-- 		xmlDoc.load filename
-- 		myNodes = xmlDoc.selectNodes("//MaxApp.RecentDocument/FilePath")
-- 		FilePath = (for i = 0 to myNodes.count-1 collect myNodes.itemOf[i].innertext)
-- 		theFS = filterString FilePath[1] "\\"
-- 		print theFS[theFS.count]
-- 		MaxCui3.OpenRecent.text = theFS[theFS.count]
-- 	)
		
	on File_btn pressed do 
	(	 
		rcMenu rcMapSize
		(
			menuItem open_btn "Open"
			menuItem merge_btn "Merge"
			menuItem empty1 "-----------"
			menuItem save_as "Save As.."
			menuItem save_sel "Save Selection"
			menuItem empty2  "-----------"
			menuItem import_btn "Import"
			menuItem exp_sel "Export Selection"	
			menuItem empty3  "-----------"
			menuItem xref_btn "xRef"
	
			on open_btn picked do	(max file open)
			on merge_btn picked do	(max file merge)
			on save_as picked do	(max file saveas)
			on save_sel picked do		(max file save selected)
			on import_btn picked do	(max file import)
			on exp_sel picked do	(max file export selected)
			on xref_btn picked do	(max file xref object) 
		)
		popUpMenu rcMapSize
	)	 

	on save_plus pressed do	(max saveplus #nodialog) 
	
	
	on MaxScript_btn pressed do   ( fileIn(MiniScriptDir +  "CloseRolloutFn.ms" ) ; fileIn(MiniScriptDir +  "Winsdow_MaxScript.ms" ) ) 
	on MaxScript_btn rightclick do 
		(	
			forder_path1 = "C:\Users\\" + sysInfo.username +  "\Dropbox\MyScriptUI\Script\#ScriptRepository\@ScriptEditor"
			shelllaunch "c:\\windows\\explorer" (forder_path1)   	
-- 			forder_path2 = "C:\Program Files\Autodesk\\" + "3ds Max " + (MaxVersion())[8] as string + "\ApplicationPlugins"
-- 			shelllaunch "c:\\windows\\explorer" (forder_path2)   
		)
	
	on ToggleLayerExplorer_btn pressed do  ( fileIn(MiniScriptDir +  "CloseRolloutFn.ms" ) ; fileIn(MiniScriptDir +  "Window_LayerExplorer.ms" ) ) 
	on Material_btn pressed do (  fileIn(MiniScriptDir +  "CloseRolloutFn.ms" ) ;fileIn(MiniScriptDir +  "WirecolorToMaterial.ms" ) ) 
	on InterfaceSet_btn pressed do ( fileIn(MiniScriptDir +  "CloseRolloutFn.ms" ) ; fileIn(MiniScriptDir +  "InterfaceSet.ms" ) ) 
	on mzp_btn pressed do ( fileIn("C:\Users\\" + sysInfo.username +  "\Dropbox\MyScriptUI\Script\#MaxScript\StartUpMzp\\" +  "StartUpMzp.mzp" ) ) 
		
	on WindowPositionMemory_Load pressed do 
	(
		iniForderPath = scriptsPath
		iniFilePath = iniForderPath + "WindowPositionMemory.ini"
		try
		(
			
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
		
)
	
createDialog MaxCui1 style:#(#style_border,#style_sysmenu, #style_minimizebox,#style_maximizebox)
cUI.RegisterDialogBar MaxCui1 style:#(#cui_dock_left)
cui.dockDialogBar MaxCui1 #cui_dock_left



)

macros.run "#MyUI" "MaxCui1_Macro"
