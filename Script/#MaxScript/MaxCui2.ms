macroScript MaxCui2_Macro
category:"#MyUI"
toolTip:"MaxCui2"

(
global MaxCui2
try (cui.unregisterDialogBar MaxCui2) catch()
try (closeRolloutFloater MaxCui2) catch()
try (DestroyDialog MaxCui2) catch()

rollout MaxCui2 "MaxCui2" width: 30 height: 200
(
	
	local ScriptRepository = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#ScriptRepository/"
	local MaxScriptDir = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MaxScript/"
	local MiniScriptDir = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MiniScript/"

	local iconSize = [22,22]
	local wSize = 28
	local hSize = 28
	
	
	checkbutton 'TurboSmooth_Pro_btn2' "TB Pro #2" width: wSize height: hSize  highlightColor:(color 80 150 200) checked: true iconName:"MainUI/TurboSmooth" iconSize: iconSize Tooltip: "TurboSmooth Pro"
	
	label 'empty1' 
	
	button 'Modifyer_btn' "Modifyer_btn" width:wSize height:150 iconName:"CommandPanel/Modify" iconSize: iconSize Tooltip: "Modify Set"
	label 'empty2' 
	
	button 'SplineSet_btn' "Sp" width:wSize height:hSize Tooltip: "SplineSet" iconName:"CommandPanel/CreateTypes/Shapes" iconSize: iconSize 
	button 'PrimitiveSet_btn' "Pr" width:wSize height:hSize Tooltip: "PrimitiveSet" iconName:"CommandPanel/CreateTypes/Geometry" iconSize: iconSize 
-- 	button 'FFDSet_btn' "FF" width:wSize height:hSize Tooltip: "FFDSet" iconName:"MainUI/PointSurface" iconSize: iconSize 

	label 'empty3' 
	button 'MariusSilaghi_btn' "Ms" width:wSize height:hSize Tooltip: "MariusSilaghi Script"
	button 'VojtechCada_btn' "Vc" width:wSize height:hSize Tooltip: "VojtechCada Script"
	label 'empty4' 
	button 'ScriptRepository_btn' "Sc" width:wSize height:hSize Tooltip: "Script Repository" iconName:"StateSets/MaxScript"
	button 'OxTools' "Ox" width:wSize height:hSize Tooltip: "Ornatrix Tools" --iconName:"StateSets/MaxScript"
	button 'GroupTools' "Gr" width:wSize height:hSize Tooltip: "GroupTools" 
	button 'HideMeshTool' "Hi" width:wSize height:hSize Tooltip: "HideMeshTool" 
	button 'SmoothingGroupTool' "Sg" width:wSize height:hSize Tooltip: "SmoothingGroupTool" 
	button 'xViewTools' "Xv" width:wSize height:hSize Tooltip: "xViewTools" 
-- 	button 'OptimizeSet_btn' "Op" width:wSize height:hSize Tooltip: "OptimizeSet"
-- 	button 'CompoundSet_btn' "Cp" width:wSize height:hSize Tooltip: "CompoundSet"


	fn TurboSmoothPro_FN iterations creaseValue  =
	(
		TurboSmooth_Pro_btn2.checked = true
		try
		(	
			for obj in selection do 
			(
				if modPanel.setCurrentObject obj.modifiers[#TurboSmooth_Pro] == ok then 
				(	
					modPanel.setcurrentObject $.modifiers[#TurboSmooth_Pro]
					$.modifiers[#TurboSmooth_Pro].enabled = true
				)
			)
		)
		catch
		(
			for obj in selection do 
			(
				TurboPro = TurboSmooth_Pro()
				addModifier obj TurboPro 
				obj.modifiers[#TurboSmooth_Pro].creaseSmmoothingGroups = 1
				obj.modifiers[#TurboSmooth_Pro].creaseVertexWeights = 0
				obj.modifiers[#TurboSmooth_Pro].creaseEdgeWeights = 0
				obj.modifiers[#TurboSmooth_Pro].linearUVs = 1
				obj.modifiers[#TurboSmooth_Pro].creaseValue = creaseValue
				obj.modifiers[#TurboSmooth_Pro].iterations = iterations
			)
		)
	)
	
	on TurboSmooth_Pro_btn changed val do	(TurboSmoothPro_FN 2 3  )
	on TurboSmooth_Pro_btn2 changed val do	(TurboSmoothPro_FN 4 3  )	
	on TurboSmooth_Pro_btn2 rightClick do ( fileIn(MiniScriptDir +  "TurboSmoothPro_OPT.ms" ) )

	
	on xViewTools pressed do (fileIn(MiniScriptDir +  "xViewTools.ms" ) )
	on SmoothingGroupTool pressed do (fileIn(MiniScriptDir +  "SmoothingGroups.ms" ) )
	on HideMeshTool pressed do ( fileIn(MiniScriptDir +  "HideMesh.ms" ) )
	on GroupTools pressed do ( fileIn(MiniScriptDir +  "GroupTools.ms" ) )
	on OxTools pressed do  ( fileIn(MiniScriptDir +  "CloseRolloutFn.ms" ) ; fileIn(MiniScriptDir +  "OxTools.ms" ) ) 
	on Modifyer_btn pressed do  ( fileIn(MiniScriptDir +  "CloseRolloutFn.ms" ) ; fileIn(MiniScriptDir +  "Modifyer.ms" ) ) 
	on MariusSilaghi_btn pressed do  ( fileIn(MiniScriptDir +  "CloseRolloutFn.ms" ) ; fileIn(MiniScriptDir +  "MariusSilaghi.ms" ) ) 
	on MariusSilaghi_btn rightClick do  (	forder_path = "C:\Users\\" + sysInfo.username +  "\Dropbox\MyScriptUI\Script\#ScriptRepository\@MariusSilaghi" ; shelllaunch "c:\\windows\\explorer" (forder_path)   )
	
	on VojtechCada_btn pressed do  ( fileIn(MiniScriptDir +  "CloseRolloutFn.ms" ) ; fileIn(MiniScriptDir +  "VojtechCada.ms" ) ) 
	on VojtechCada_btn rightClick do (	forder_path = "C:\Users\\" + sysInfo.username +  "\Dropbox\MyScriptUI\Script\#ScriptRepository\@Vojtech_Cada" ; shelllaunch "c:\\windows\\explorer" (forder_path)   )
	
	on ScriptRepository_btn pressed do  ( fileIn(MiniScriptDir +  "CloseRolloutFn.ms" ) ; fileIn(MiniScriptDir +  "ScriptSet.ms" ) )
	
	on SplineSet_btn pressed do  ( fileIn(MiniScriptDir +  "CloseRolloutFn.ms" ) ; fileIn(MiniScriptDir +  "SplineSet.ms" ) ) 
	on FFDSet_btn pressed do  ( fileIn(MiniScriptDir +  "CloseRolloutFn.ms" ) ; fileIn(MiniScriptDir +  "FFDSet.ms" ) ) 
	on PrimitiveSet_btn pressed do  ( fileIn(MiniScriptDir +  "CloseRolloutFn.ms" ) ; fileIn(MiniScriptDir +  "PrimitiveSet.ms" ) ) 
	on OptimizeSet_btn pressed do  ( fileIn(MiniScriptDir +  "CloseRolloutFn.ms" ) ; fileIn(MiniScriptDir +  "OptimizeSet.ms" ) ) 
	on CompoundSet_btn pressed do  ( fileIn(MiniScriptDir +  "CloseRolloutFn.ms" ) ; fileIn(MiniScriptDir +  "CompoundSet.ms" ) ) 
)
createDialog MaxCui2 style:#(#style_border,#style_sysmenu, #style_minimizebox,#style_maximizebox)
cUI.RegisterDialogBar MaxCui2 style:#(#cui_dock_right)
cui.dockDialogBar MaxCui2 #cui_dock_right
)

macros.run "#MyUI" "MaxCui2_Macro"
