try (DestroyDialog miniScriptSet) catch()

rollout miniScriptSet "miniScriptSet" --width:150 height:368
(
	
	group""(
	button 'Weld001_btn' "Weld  0.001"  align:#left height:15
	button 'Chamfer001_btn' "Chamfer 0.001"  align:#left  height:15)
group""(
	button 'NormalFlip_btn' "Normal Flip"   align:#left	  height:15
	button 'BackFaceFlip_btn' "BackFaceFlip"  align:#left height:15)
group""(
	button 'Pivot0_btn' "Pivot 0"  align:#left height:15)
group""(
	button 'Path_con' "PathConstraint"  align:#left height:15
	button 'Position_con' "PositionXYZ"  align:#left height:15
	button 'node_lock' "NodeLock"   align:#left height:15)
group""(
	button 'StackOff_btn' "StackOff"   align:#left height:15)
group""(
	button 'UVx1' "UV +1 "   align:#left height:15)
group""(
		button 'Rename_btn' "Rename "   align:#left height:15
		button 'Snapshot_btn' "Snapshot "   align:#left height:15
)
on Rename_btn pressed do( macros.run "Tools" "RenameObjects" )
on Snapshot_btn pressed do( try(max snapshot) catch()  )
	on UVx1 pressed do ( try ($.modifiers[#unwrap_uvw].unwrap2.MoveSelected [1,0,0]) catch() ) 
	on StackOff_btn pressed do (fileIn(MiniScriptDir +  "StackOff.ms" ) )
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
	
	on BackFaceFlip_btn pressed do 
	(
	for obj in selection do 	(		if obj.backfacecull == off then obj.backfacecull = on else obj.backfacecull = off			)
	)
)
	
createDialog miniScriptSet  pos:[( mouse.screenpos.x + 40 ),( mouse.screenpos.y + 10 )]
