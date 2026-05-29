try (destroydialog PointColor) catch()
rollout PointColor "PointColor" 
(
group"PointColor"(
colorpicker clr_wirecolor "Set Color:" color:[14,255,2] modal:false across:2
button btn_applyColor "Apply" width:50 height:22 align:#right offset:[-10,0] tooltip:"Applies the picked color to selected helpers."
)

on btn_applyColor pressed do
(
	for obj in selection do
	(
		if classOf obj.baseobject != Dummy then 
		(
		messagebox "Select Dummy object first!" title:"Warning" beep:off 
		)
		else
		(	
		dummy_scale = obj.boxsize
		create_point =point()
		obj.baseobject=create_point.baseobject
		delete create_point
		
		obj.cross = on
		obj.axistripod = off
		obj.centermarker = off
		obj.Box =  on
			
		obj.wirecolor = clr_wirecolor.color
		obj.size = dummy_scale[1] * 2
		
		deselect
		)
	)
)


)
CreateDialog PointColor
 