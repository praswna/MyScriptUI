
try (cui.unregisterDialogBar StackOff) catch()
try (closeRolloutFloater StackOff) catch()
try (DestroyDialog StackOff) catch()

rollout StackOff "Stack Off" --width:150 height:368
(
	group""(
		label StackOn "Shift Pressed : StackOn "
		button StackOff_btn "StackOff" 
	)
	on StackOff_btn pressed do 
	(
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
		(
			local modpanel = GetCommandPanelTaskMode()
			with undo off with redraw off
			(
				for o in selection where o.modifiers.count > 0 do o.modifiers.enabled = keyboard.shiftPressed
					if modpanel == #create then (setCommandPanelTaskMode #modify ; setCommandPanelTaskMode #create)
					else (setCommandPanelTaskMode #create ; setCommandPanelTaskMode #modify)
			)
		)
	)
	
)
	
createDialog StackOff  180 100 ( mouse.screenpos.x - 100 ) ( mouse.screenpos.y - 20 )
cUI.RegisterDialogBar StackOff 
cui.FloatDialogBar StackOff

-- cui.DockDialogBar StackOff
