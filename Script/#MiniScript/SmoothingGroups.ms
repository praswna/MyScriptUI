	
-- try (cui.unregisterDialogBar SmoothingGroups) catch()
-- try (closeRolloutFloater SmoothingGroups) catch()
try (DestroyDialog SmoothingGroups) catch()

rollout SmoothingGroups "SmoothingGroups" width:200 
(
	
	
	group"Smoothing Groups"(
	button 'SmoothingGroupsDialog_btn' "SmoothingGroupsDialog"  height:30
	slider 'SG_sld' "SG :" width:180 range:[0,100,20] type:#float ticks:10 across:2
	label 'SG_lbl' "20" width:40 align:#left
-- 	spinner 'SG_spn' ""  width:40 range:[0,180,20] type:#float scale: 0.01 fieldWidth: 40	
	)
	
	group"Select By Angle"(	
	spinner 'SelByAngle' "Angle : " width:40 range:[0,180,20] type:#integer scale:1 fieldWidth: 40	 align:#right
-- 	button 'SelByAngle_15' "15"   across:4
-- 	button 'SelByAngle_30' "30"  
-- 	button 'SelByAngle_45' "45"  
-- 	button 'SelByAngle_90' "90"  
	)
	group"Auto Smoothing Groups "(
	spinner 'AutoSG_spn' "Threshold"  width:40 range:[0,180,20] type:#float scale: 1 fieldWidth: 40	align:#right
	)
	
	
	fn SelByAngleFN val= (
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
			(
				max modify mode
				subobjectlevel = 4
				for obj in selection do 
				(
					obj.SelectByAngle = on
					obj.selectAngle = val
					SelByAngle.value = obj.selectAngle
				)
			)
	)
	
	on SmoothingGroupsDialog_btn pressed do
	(
		try 
		(
			if selection.count != 0  and  classOf $.baseobject == Editable_Poly then
			(
				max modify mode
				modPanel.setCurrentObject $.baseObject
				$.EditablePoly.SmGrpFloater()
				hwnd1 = UIAccessor.GetPopupDialogs() 
				windows.setWindowPos hwnd1[1] ( mouse.screenpos.x + 200 ) ( mouse.screenpos.y + 0 ) 180 180 true 
			)
		)
		catch()
	)
	
	on SG_sld changed val do -- buttonup
    (
		SG_lbl.text = SG_sld.value as string
-- 		SG_spn.value = SG_sld.value
		
		get_mod = modPanel.getCurrentObject() as string
		get_panel = getCommandPanelTaskMode()

		if selection.count == 1  and  classOf $.baseobject == Editable_Poly then
		(
			if subobjectlevel == 4 then 
			(
				max select all
				sel = selection as array 
				for obj in sel do 
				(
					obj.autoSmoothThreshold = (SG_sld.value)
					polyop.autoSmooth $
				)
				max select none
			)
			else 
			(
				max modify mode
				modPanel.setCurrentObject $.baseobject
				subobjectlevel = 4
				
				max select all
				sel = selection as array 
				for obj in sel do 
				(
					obj.autoSmoothThreshold = (SG_sld.value)
					polyop.autoSmooth $
				)
				max select none
			)
		)
	)
	on AutoSG_spn changed val do -- buttonup
	(   
		get_mod = modPanel.getCurrentObject() as string
		get_panel = getCommandPanelTaskMode()

		if selection.count != 0  and  classOf $.baseobject == Editable_Poly then
		(
			if subobjectlevel == 4 then 
			(
-- 				max select all
				sel = selection as array 
				for obj in sel do 
				(
					obj.autoSmoothThreshold = (AutoSG_spn.value)
				)

			)
			else 
			(
				max modify mode
				modPanel.setCurrentObject $.baseobject
				subobjectlevel = 4
				
-- 				max select all
				sel = selection as array 
				for obj in sel do 
				(
					obj.autoSmoothThreshold = (AutoSG_spn.value)
				)
			)
		)
		
	)
	
	on SG_spn changed val do -- buttonup
	(   
		SG_lbl.text = SG_spn.value as string
		SG_sld.value = SG_spn.value
		
		get_mod = modPanel.getCurrentObject() as string
		get_panel = getCommandPanelTaskMode()

		if selection.count != 0  and  classOf $.baseobject == Editable_Poly then
		(
			if subobjectlevel == 4 then 
			(
				max select all
				sel = selection as array 
				for obj in sel do 
				(
					obj.autoSmoothThreshold = (SG_spn.value)
					polyop.autoSmooth $
				)
				max select none
				setBySG_FN()
			)
			else 
			(
				max modify mode
				modPanel.setCurrentObject $.baseobject
				subobjectlevel = 4
				
				max select all
				sel = selection as array 
				for obj in sel do 
				(
					obj.autoSmoothThreshold = (SG_spn.value)
					polyop.autoSmooth $
				)
				max select none
				setBySG_FN()
			)
		)
		
	)
	
	on SelByAngle buttonup do
	(
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
		(
			max modify mode
			subobjectlevel = 4
			for obj in selection do 
			(
				obj.SelectByAngle = on
				obj.selectAngle = (SelByAngle.value)
				if SelByAngle.value == 0 then (obj.SelectByAngle = off)
			)
		)
	)
	on SelByAngle_15 pressed do	(	SelByAngleFN 15	)
	on SelByAngle_30 pressed do	(	SelByAngleFN 30 )
	on SelByAngle_45 pressed do	(	SelByAngleFN 45	)
	on SelByAngle_90 pressed do	(	SelByAngleFN 90	)
	
)	
createDialog SmoothingGroups  pos:[( mouse.screenpos.x - 230 ) ,( mouse.screenpos.y + 0 )]
-- cUI.RegisterDialogBar SmoothingGroups 
-- cui.FloatDialogBar SmoothingGroups 
