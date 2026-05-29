
-- try (cui.unregisterDialogBar InterfaceSet) catch()
-- try (closeRolloutFloater InterfaceSet) catch()
try (DestroyDialog InterfaceSet) catch()

rollout InterfaceSet "Interface"
(
	group"Interface"(
	button 'HotkeyEditor_btn' "HotkeyEditor" height:15 align:#left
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
	group"AutoSave"(
	spinner NumberOfFiles "NumberOfFiles"  range:[1,99,0] type: #integer scale: 10 fieldWidth: 30 
	spinner AutoSaveInterval "Interval" range:[1,60,0] type: #integer scale: 10 fieldWidth: 30 
	button ChangeAutoSave "ChangeAutoSave" 
	)

on InterfaceSet  open do 
(
	NumberOfFiles.value = autosave.NumberOfFiles
	AutoSaveInterval.value = autosave.Interval 
)

on ChangeAutoSave pressed do 
(
	autosave.Enable
	autosave.NumberOfFiles = NumberOfFiles.value
	autosave.Interval = AutoSaveInterval.value
)

	------------------------------------------------------------------------------------------------
	------------------------------------------------------------------------------------------------
	on HotkeyEditor_btn pressed do (actionMan.executeAction 0 "59245" )-- Customize User Interface: Hotkey Editor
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

	
createDialog InterfaceSet  pos:[ ( mouse.screenpos.x + 30 ), ( mouse.screenpos.y - 300 )]

