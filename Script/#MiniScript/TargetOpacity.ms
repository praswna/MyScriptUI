try (DestroyDialog TargetOpacity) catch()

rollout TargetOpacity "Target Opacity"
(
	 local pickedNode = undefined

	Group "Selection"	
	(
	label 'visVal' "1" align:#right 
	button 'visVal000' "0" across:4
	button 'visVal020' "0.2"
	button 'visVal050' "0.5"
	button 'visVal100' "1"
	slider 'visibility_sld' align:#left range:[0,1,1] type:#float scale:0.01
	
	)
	

	
	fn VisValFN a = 
	(
		sel = selection as array 
		for obj in sel do
			if selection.count != 0 do   with redraw off  (obj.visibility = Bezier_Float() ;obj.visibility.controller.value = a ) ; visibility_sld.value = a    ;visVal.text = (a as string )    
	)
	
	
	on visVal000 pressed do ( VisValFN(0) )
	on visVal020 pressed do ( VisValFN(0.2) )
	on visVal050 pressed do ( VisValFN(0.5) )
	on visVal100 pressed do ( VisValFN(1) )
	
	on visibility_sld changed val do
	(
		actionMan.executeAction -844228238 "13"  -- Viewport Lighting and Shadows: Standard
		sel = selection as array 
		for obj in sel do 
			if selection.count != 0 do  with redraw off (obj.visibility = Bezier_Float() ;obj.visibility.controller.value = val ;visVal.text = ((obj.visibility.controller.value)as string))
	)
	
	on visibility_sld rightClick do
	(
		sel = selection as array 
		for obj in sel do
			if selection.count != 0 do   with redraw off  (obj.visibility = Bezier_Float() ;obj.visibility.controller.value = 1 ) ; visibility_sld.value = 1    ;visVal.text = "1"    
	)
--------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------
    Group "Pick"
    (
	pickbutton btn_pick "Pick Object" autoDisplay:true
	checkbutton 'chk_freeze' "Freeze"  
	
	label visVal2 "1" align:#right 
	button visVal0002 "0" across:4
	button visVal0202 "0.2"
	button visVal0502 "0.5"
	button visVal1002 "1"
	slider visibility_sld2 range:[0,1,1] type:#float scale:0.01
    )
    
    fn VisValFN2 a = 
    (
        if isValidNode pickedNode do
        (
            with redraw off
            (
                pickedNode.visibility = Bezier_Float()
                pickedNode.visibility.controller.value = a
            )
			
            visibility_sld2.value = a
            visVal2.text = (a as string)
        )
    )
    
    -- Pick ¿Ã∫•∆Æ
    on btn_pick picked obj do
    (
        pickedNode = obj
        visibility_sld2.value = obj.visibility.controller.value
        visVal2.text = (obj.visibility.controller.value as string)
		chk_freeze.state = obj.isFrozen
    )
	
	on chk_freeze changed state do
    (
        if isValidNode pickedNode do
        (
			pickedNode.showFrozenInGray = off
            pickedNode.isFrozen = state
        )
		
    )
    
    on visVal0002 pressed do ( VisValFN2 0 )
    on visVal0202 pressed do ( VisValFN2 0.2 )
    on visVal0502 pressed do ( VisValFN2 0.5 )
    on visVal1002 pressed do ( VisValFN2 1 )
    
    on visibility_sld2 changed val do
    (
        if isValidNode pickedNode do
        (
            with redraw off
            (
                pickedNode.visibility = Bezier_Float()
                pickedNode.visibility.controller.value = val
            )
            visVal.text = (val as string)
        )
    )
    
    on visibility_sld rightClick do
    (
        VisValFN 1
    )

)
	
createDialog TargetOpacity  pos:[ ( mouse.screenpos.x + 10 ), ( mouse.screenpos.y + 20 )]

