
macroScript MaxCUI_Macro
category:"#MyUI"
toolTip:"MaxCUI"


(
global ScriptRepository = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#ScriptRepository/"
global ScriptCUI = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MaxScript/"

global MaxCUI
(
try (destroydialog MaxCUI) catch()
   	(
        try (cui.unregisterDialogBar MaxCUI) catch()
        try (closeRolloutFloater MaxCUI) catch()
		MaxCUI = undefined
    )

if (MaxCUI == undefined) then 
(

--■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■	MaxCUI

rollout MS "MaxCUI" width:210 
(
	
	--■■■■■■■■■■■■■■■■■■■■■■■■■■■■ UnitSetup ■■■■■■■■■■■■■■■■■■■■■■■■■■■■■
	group"Unit"(
	button 'UnitSetup_btn' "UnitSetup" height:15 align:#left 
	Checkbutton 'ConvertToCentimeters_btn' "Convert CM"  height:15 align:#left		)
		
	on UnitSetup_btn pressed do	( max unitsetup )
	on ConvertToCentimeters_btn changed val do
	(
		units.SystemType = #Centimeters
		units.displayType = #Metric
		units.metricType = #Centimeters
		ConvertToCentimeters_btn.highlightColor = (color 120 200 60)
		ConvertToCentimeters_btn.checked = true
	)
	
	on MS open do (
		unit_state = units.SystemType as string
		if units.SystemType  == #centimeters and units.displayType == #metric and units.metricType  == #centimeters then
		(
			ConvertToCentimeters_btn.highlightColor = (color 100 170 100)
			ConvertToCentimeters_btn.checked = true
		)
		else
		(	
			ConvertToCentimeters_btn.highlightColor = red
			ConvertToCentimeters_btn.checked = true
		)
	)
	

	--■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■
	group"Tools"(
	button 'Weld001_btn' "Weld  0.001" height:15 align:#left 
	button 'Chamfer001_btn' "Chamfer 0.001" height:15 align:#left
	button 'NormalFlip_btn' "Normal Flip"  height:15 align:#left	
	button 'Pivot0_btn' "Pivot 0" height:15 align:#left
		
	button 'Path_con' "Path Constraint" height:15 align:#left
		
	button 'Position_con' "Position XYZ" height:15 align:#left 
	button 'node_lock' "Node Lock" height:15 align:#left 
		)

	on Weld001_btn pressed do
	(
		i = subObjectLevel
		if i == 5 then 
			($.EditablePoly.ConvertSelectionToBorder #Element #Vertex)
		else if i == 4 then 
			($.EditablePoly.ConvertSelectionToBorder #Face #vertex)
		$.weldThreshold = 0.001
		polyop.weldVertsByThreshold $ #selection
	-- 	$.popupDialog #WeldSelected
	-- 	$.weldThreshold = 0.001
	)
	
	on Chamfer001_btn pressed do
	(
		modPanel.addModToSelection (Chamfer ()) ui:on
		$.modifiers[#Chamfer].amount = 0.001
		$.modifiers[#Chamfer].smooth = off
	)
	on NormalFlip_btn pressed do
	(
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else 
		(		
			max create mode
			for obj in selection do 
			(
				nm = Normalmodifier ()
				addModifier obj nm 
				obj.modifiers[#Normal].flip = on
				ConvertTo obj Editable_Poly			
			)
			max create mode
			completeredraw()
		)
	)
	
	on Pivot0_btn pressed do
	(
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else 
		(	
			$.pivot = [0,0,0]
			macros.run "Tools" "PivotMode_Toggle"
			macros.run "Tools" "PivotMode_Toggle"
		)
	)
	
	on Path_con pressed do	( 	$.pos.controller = Path_Constraint () ; 	max motion mode )
	
	on Position_con pressed do	(	$.pos.controller = Position_XYZ() ;	max motion mode )
	
	
	on node_lock pressed do	( 	setTransformLockFlags selection #all	; 	$.wirecolor = color 255 0 0	)
	on node_lock rightClick do	( 	setTransformLockFlags selection #none ; 	$.wirecolor = color (random 0 255) (random 0 255) (random 0 255)	)

	--■■■■■■■■■■■■■■■■■■■■■■■■ File ■■■■■■■■■■■■■■■■■■■■■■■■■■


	group"File"(
	button 'save_plus' "+" height:100  width:100  iconName:"Common/SaveAs"  iconSize:[30,30]  
	
	button 'open_btn' "Open" height:15 align:#left 
	button 'merge_btn' "Merge" height:15 align:#left 
	button 'save_as' "Save As.." height:15 align:#left 
	button 'save_sel' "Save Selection" height:15 align:#left
	button 'import_btn' "Import"  height:15 align:#left 
	button 'exp_sel' "Export Selection" height:15 align:#left		
		
	
	)
	
	on save_plus pressed do	(max saveplus)
	on open_btn pressed do	(max file open)
	on merge_btn pressed do	(max file merge)
	on save_as pressed do	(max file saveas)
	on save_sel pressed do		(max file save selected)
	on import_btn pressed do	(max file import)
	on exp_sel pressed do	(max file export selected)
	
--■■■■■■■■■■■■■■■■■■■■■■■■■ Explorer ■■■■■■■■■■■■■■■■■■■■■■■■■■■
	group"Explorer"(
	button 'ToggleLayerExplorer_btn' "Open" height:30 width:30  align:#left iconName:"MainUI/ToggleLayerExplorer" iconSize:[24,24] across: 2
	button 'MaxScript_btn' "Open" height:30 width:30  align:#left iconName:"StateSets/MaxScript" iconSize:[24,24] 	)
	
	on ToggleLayerExplorer_btn pressed do 
	(
	macros.run "Scene Explorer" "SELayerExplorer"
	SceneExplorerManager.CloseExplorer "Layer Explorer"
	SceneExplorerManager.OpenExplorer "Layer Explorer"
	SceneExplorerManager.SetExplorerPosition "Layer Explorer" [1913 ,0]
	SceneExplorerManager.SetExplorerSize "Layer Explorer" [500,1000]
	)
	on MaxScript_btn pressed do 
	(
		for child in (windows.getChildrenHWND 0 parent:#max) where (child[5] == "MAXScript Listener")  do                
		(
			UIAccessor.CloseDialog child[1]
			actionMan.executeAction 0 "40472"  -- MAX Script: MAXScript Listener
			windPosAndSize = windows.getWindowPos child[1]
			windows.setWindowPos child[1] 3230 0 600 1000 true
		)

		for child in (windows.getChildrenHWND 0) where (child[4] == "MXS_SciTEWindow")  do                
		(
			UIAccessor.CloseDialog child[1]
			actionMan.executeAction 0 "40839"  -- MAX Script: MAXScript Editor
			windPosAndSize = windows.getWindowPos child[1]
			windows.setWindowPos child[1] 2430 0 800 1000 true
		)
	)
		
)

	rollout Interface_rollout "Interface" width:130 height:308
	(
		group"Interface"(
		button 'TimeSlider_btn' "TimeSlider" height:15 align:#left
		button 'statusPanel_btn' "StatusPanel" height:15 align:#left
		button 'command_panel_btn' "Command Panel" height:15 align:#left
		
		button 'expert_mode_btn' "Expert_Mod" height:30 align:#left	 
		)
		group"Preference"(
		button 'preferences_btn' "Preferences" height:15 align:#left
		button 'vptconfig_btn' "Viewport Configuration" height:15 align:#left	 
		button 'properties_btn' "Object Properties" height:15 align:#left	 
		 
		)
		group"Setup"(
		button 'gamma_setup_btn' "Gamma Setup" height:15 align:#left	 
		button 'unitsetup_btn' "Unit Setup" height:15 align:#left	 
				
		)
		group"Utill"(
		button 'TransformTypeInDialog_btn' "Transform Type-In Dialog" height:15 align:#left	 
		button 'channer_info_btn' "Channel_Info" height:15 align:#left	 
		button 'asset_tracking_btn' "Asset Tracking" height:15 align:#left	 
		)
		------------------------------------------------------------------------------------------------
		------------------------------------------------------------------------------------------------
		on TransformTypeInDialog_btn pressed do 
		(
		actionMan.executeAction 0 "40093"  -- Edit: Transform Type-In Dialog Toggle	
		)
		
		on TimeSlider_btn pressed do 
		(
			if trackbar.visible == false then 
			( 
				trackbar.visible = true 
				timeSlider.setVisible on	
			) 
			else 
			(
				trackbar.visible = false 
				timeSlider.setVisible off
			)
		)
		on statusPanel_btn pressed do
		(
			if statusPanel.visible == false then 
			( 
				statusPanel.visible = on
			) 
			else 
			(
				statusPanel.visible = off
			)	
		)		
		on expert_mode_btn pressed do 
		(
			if cui.commandPanelOpen == false then 
				( 
	-- 				trackbar.visible = true 
	-- 				timeSlider.setVisible on	
					statusPanel.visible = on
					cui.commandPanelOpen = on
				) 
			else 
				(
	-- 				trackbar.visible = false 
	-- 				timeSlider.setVisible off
					statusPanel.visible = off
					cui.commandPanelOpen = off
				)
		)
		on command_panel_btn pressed do  (max hide command panel toggle )
		
		on preferences_btn pressed do 	( max file preferences )
		on vptconfig_btn pressed do 	( max vptconfig )
		on properties_btn pressed do 	( max properties )	
		
		on gamma_setup_btn pressed do 	( max file preferences gamma )	
		on unitsetup_btn pressed do 	( max unitsetup )	
		
		on channer_info_btn pressed do 	( channelInfo.Dialog () )	
		on asset_tracking_btn pressed do  (ATSOps.visible = true )

	)
		
MaxCUI = newRolloutFloater "MaxCUI" 140 400

addRollout MS MaxCUI rolledUp:false border:true
addRollout Interface_rollout MaxCUI rolledUp:true border:true
	
cui.RegisterDialogBar MaxCUI escapeEnable:false
cui.dockDialogBar MaxCUI #cui_dock_left

)

)
)

macros.run "#MyUI" "MaxCUI_Macro"
