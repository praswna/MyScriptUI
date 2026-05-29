
-- try (cui.unregisterDialogBar HelpSet) catch()
-- try (closeRolloutFloater HelpSet) catch()
try (DestroyDialog HelpSet) catch()

rollout HelpSet "Help" width:400 height:1000
(
	group"symmetry"(
	label 'lbl1' "symmetry zero -- Ctrl + Shift + S" align:#left
	label 'lbl2' "symmetry flip changer -- Ctrl + Shift + F" align:#left
	label 'lbl3' "auto symmetry -- Shift + S" align:#left)
	group"Styx"(
	label 'lbl4' "Z Exp Hotkey -- [" align:#left
	label 'lbl5' "Z Imp Hotkey -- ]" align:#left
	label 'lbl6' "Z_Exp_PLY_Hotkey -- Ctrl + [" align:#left
	label 'lbl7' "Z_Imp_PLY_Hotkey -- Ctrl + ]" align:#left)


	
	group"SoftSelection"(
	
	label 'lbl99' "Use SS -- B" align:#left
	label 'lbl9' "SS EdgeDistOnOff -- J" align:#left
	label 'lbl10' "SS Initialized	-- K" align:#left)
	
	group"Axis"(
	label 'lbl11' "Local_View -- Y" align:#left
	label 'lbl12' "Screen_View -- Shift + Y" align:#left
	label 'lbl13' "AlignPivotBasachi -- U" align:#left
	label 'lbl14' "CreMod_switcher -- Tab" align:#left )
	
	
	label 'lbl18' "collapseTo -- Shift + Q " align:#left
	label 'lbl21' "Sel_Baseobject -- `" align:#left
	
	group"Window"(
	label 'lbl22' "Material_Window -- M" align:#left
	label 'lbl23' "Layer_Window -- F8" align:#left
	label 'lbl24' "Sciprt_Window -- F9" align:#left)
	

	
	group"Rotate"(
	label 'lbl26' "Rotate_right_90 -- right" align:#left
	label 'lbl27' "Rotate_left_90 -- left" align:#left
	label 'lbl28' "Rotate_up_90 -- up" align:#left
	label 'lbl29' "Rotate_down_90 -- down" align:#left)
	
	group"AttachDetach"(
	label 'lbl30' "Attach_hotket -- Shift + A" align:#left
	label 'lbl31' "Attach_Mode_hotket -- Ctrl + Shift + A" align:#left
	label 'lbl32' "Detach_hotket -- Ctrl + Shift + D" align:#left
	label 'lbl33' "Detach_clone_hotket -- Ctrl + Shift +Alt + D" align:#left)
	
	group"Legacy"(
	label 'lbl8' "bridge2 -- Shift + B" align:#left
	label 'lbl34' "split_Edges -- Ctrl + B" align:#left
	label 'lbl25' "Normal_mod -- Shift + N" align:#left
	label 'lbl17' "Snap_Mode -- s" align:#left
	label 'lbl15' "UnwrapUVW_Editor_AutOOpen --F5" align:#left
	label 'lbl16' "TurboSmooth_mod -- 6 " align:#left
	label 'lbl20' "Legacy_Chamfer -- Ctrl + Shift + L" align:#left
	label 'lbl19' "createShape -- Shift + L" align:#left)
	
	
	label 'lbl35' "Poly Shift -- Alt + S" align:#left
	label 'lbl37' "PSUseSelectedSwitcher -- Spcae" align:#left
	label 'lbl36' "ExtendOptimizeSwitcher  -- Ctrl + Space" align:#left
	



)

	
createDialog HelpSet  pos:[ ( mouse.screenpos.x + 30 ), ( mouse.screenpos.y - 300 )]

