try (DestroyDialog PickSurfaceToolRollout) catch()
rollout PickSurfaceToolRollout "PickSurfaceTool"  width:220
(
	label lbl1 "PickSurfaceTool"
	group ""(
	button 'btn_Sel' "Select" 
	button 'btn_Hide' "Hide" 
	button 'btn_Freeze' "Freeze" 
	button 'btn_unFreezeAll' "UnFreezeAll" )
	group ""(
	button 'btn_Xray' "Xray"
    button 'btn_Visibility' "Visibility 0.5" 
    button 'btn_DispEdges' "Disp Edges" )
	group ""(
	spinner 'spn_PolyDrawOffset' ""  range:[0,10,0] type: #float scale: 0.01 fieldWidth: 60 tooltip:"PolyDrawOffset")
	
-- 		label lbl000 "0.00"
-- 		button spn_PolyDrawOffset_001 "0.01" across:5
--         button spn_PolyDrawOffset_002 "0.02"
--         button spn_PolyDrawOffset_003 "0.03"
--         button spn_PolyDrawOffset_004 "0.04"
--         button spn_PolyDrawOffset_005 "0.05"
--         button spn_PolyDrawOffset_006 "0.06" across:5
--         button spn_PolyDrawOffset_007 "0.07"
--         button spn_PolyDrawOffset_008 "0.08"
--         button spn_PolyDrawOffset_009 "0.09"
--         button spn_PolyDrawOffset_010 "0.10"
-- 		label lbl00 "0.0"
--         button spn_PolyDrawOffset_0100 "0.1" across:5
--         button spn_PolyDrawOffset_0200 "0.2"
--         button spn_PolyDrawOffset_0300 "0.3"
--         button spn_PolyDrawOffset_0400 "0.4"
--         button spn_PolyDrawOffset_0500 "0.5"
--         button spn_PolyDrawOffset_0600 "0.6" across:5
--         button spn_PolyDrawOffset_0700 "0.7"
--         button spn_PolyDrawOffset_0800 "0.8"
--         button spn_PolyDrawOffset_0900 "0.9"
--         button spn_PolyDrawOffset_1000 "1.0"
-- 		label lbl0 "0"
-- 		 button spn_PolyDrawOffset_01000 "1.0" across:5
-- 		 
-- 	on spn_PolyDrawOffset_001 pressed do () 
	on spn_PolyDrawOffset changed val do 
	(
		PolyToolsPolyDraw.offset = val
		PolyToolsUI.PDoffset = val
		print( PolyToolsPolyDraw.offset )
		
		if PolyToolsUI.PDButtons[17] == false then 
			( 
				macros.run "PolyTools" "PolyDrawConform"
				max move
			)
		else 
			( 
				macros.run "PolyTools" "PolyDrawConform" 
				max move
			)
	)	
	on btn_unFreezeAll pressed do (max unfreeze all)
    on btn_DispEdges pressed do ( actionMan.executeAction 0 "40608" )
	
	on btn_Sel pressed do
    (
		try
        (
			PickNodeSelection = execute ("$" + PolyBoost.PolyDrawPicktext)
			select PickNodeSelection
		)
		catch()	
	)
	
	on btn_Hide pressed do
    (
		try
        (
		PickNodeHideSelection = execute ("$" + PolyBoost.PolyDrawPicktext)
		if PickNodeHideSelection.isHidden == true  then  (unhide PickNodeHideSelection ) else (hide PickNodeHideSelection)
		) 
		catch()
    )
	
    on btn_Freeze pressed do
    (
        try
        (
			PickNodeFrozenSelection = execute ("$" + PolyBoost.PolyDrawPicktext)
			PickNodeFrozenSelection.showFrozenInGray = off
			if PickNodeFrozenSelection.isFrozen == true  then  (unfreeze PickNodeFrozenSelection ) else (freeze PickNodeFrozenSelection)
			deselect
        )
        catch()
    )
	
    on btn_Visibility pressed do
    (
        try
        (
            PickNodeVisibilitSelection = execute ("$" + PolyBoost.PolyDrawPicktext)
			if 	(PickNodeVisibilitSelection.visibility = Bezier_Float() ;PickNodeVisibilitSelection.visibility.controller.value) == 1.0   then  
			(PickNodeVisibilitSelection.visibility = Bezier_Float() ;PickNodeVisibilitSelection.visibility.controller.value = 0.5) 
			else (PickNodeVisibilitSelection.visibility = Bezier_Float() ;PickNodeVisibilitSelection.visibility.controller.value = 1.0)
        )
        catch()
    )
    
	on btn_Xray pressed do
    (
        try
        (
            PickNodeVisibilitSelection = execute ("$" + PolyBoost.PolyDrawPicktext)
			if PickNodeVisibilitSelection.xray == on  then  (PickNodeVisibilitSelection.xray = off) else (PickNodeVisibilitSelection.xray = on)
        )
        catch()
    )
    
	
    on btn_CloseGroup pressed do
    (
        try
        (
            max group close
        )
        catch()
    )
    
	    on btn_attach pressed do
    (
        try
        (
            max group attach	
        )
        catch()
    )
	    on btn_detach pressed do
    (
        try
        (
            max group detach	
        )
        catch()
    )
	


)

createDialog PickSurfaceToolRollout pos:[( mouse.screenpos.x + 700 ) ,( mouse.screenpos.y + 50 )]