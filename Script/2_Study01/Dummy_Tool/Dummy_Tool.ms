try (destroydialog Dummy_Tool) catch()
rollout Dummy_Tool "DummyTool" 
(
	group"Status"(
-- 	label 'lb1' "           Status C" style_sunkenedge:true width:130 height:16 
	checkbutton 'check_class1' "Dummy" width:60 highlightColor:(color 0 200 62) checked: true across:2
	checkbutton 'check_class2' "Point" width:60 highlightColor: (color 225 54 0) checked: true
	
	)
	group"Dummy size"(
	button Dum "Create Dummy"
	spinner l "Length :"range:[-1000000,1000000,10] align:#center 
	spinner w " Width :"range:[-1000000,1000000,10]align:#center
	spinner h "Height :"  range:[-1000000,1000000,10]align:#center
	)
	
	group"Dummy / Point changer"(
	checkbutton btn_applyColor "Dummy <> Point"  highlightColor: (color 125 125 125) checked: false
	)
	group"Point color"(
-- 	label 'lb2' "    Point only" style_sunkenedge:true width:130 height:16 
	colorpicker clr_wirecolor "Set Color:" color:[45,255,40] modal:false )
	
	
	fn Dummy_size_callBack a b = 
	(
		if selection.count == 1 and classOf $.baseobject == Dummy  then
		(	
			check_class1.checked = true
			check_class2.checked = false
			
			btn_applyColor.checked = true 
			btn_applyColor.highlightColor = (color 0 200 62)
			
			l.value = $.boxsize[1]
			w.value = $.boxsize[2]
			h.value =  $.boxsize[3]

		)
		if selection.count == 1 and classOf $.baseobject == Point  then
		(	
			check_class1.checked = false
			check_class2.checked = true
			
			btn_applyColor.checked = true 
			btn_applyColor.highlightColor = (color 225 54 0)
			
			clr_wirecolor.color = $.wirecolor
		)
		if selection.count == 0 then 
		(
			check_class1.checked = false
			check_class2.checked = false
			btn_applyColor.checked = false 
			btn_applyColor.highlightColor = (color 125 125 125)
			l.value = 0
			w.value = 0
			h.value =  0
		)
	)
	
	on Dummy_Tool open do
	(
	nodeChange = nodeEventCallback selectionChanged:Dummy_size_callBack
	)
	on Dummy_Tool close do 
	(
   nodeChange = undefined
   gc light:true	
	)
	
	fn Dummy_boxsize size1 size2 size3= (
		
	)
	
	on Dum pressed do	
	(	
		dum1 = StartObjectCreation Dummy isSelected:on 
		check_class1.checked = true
		check_class2.checked = false
	)
	
	on l changed state do	( if classOf $.baseobject == Dummy then $.boxsize=[l.value, w.value, h.value]	)
	on w changed state do	(	 if classOf $.baseobject == Dummy then$.boxsize=[l.value, w.value, h.value]	)
	on h changed state do	(	 if classOf $.baseobject == Dummy then$.boxsize=[l.value, w.value, h.value]	)

	on clr_wirecolor changed nColor do
	(
		if selection.count == 1 and classOf $.baseobject == Point  then
		(	
		$.wirecolor = nColor
		)
	)
	
	on btn_applyColor changed value do
	(
		sel = selection as array 
		for obj in sel do
		(
			if classOf obj.baseobject == Dummy then 
			(	
			dummy_scale = obj.boxsize
				
			create_point =point()
			obj.baseobject=create_point.baseobject
			delete create_point
			obj.cross = off
			obj.axistripod = off
			obj.centermarker = off
			obj.Box =  on
			obj.wirecolor = clr_wirecolor.color
			
			obj.size = 1
			obj.scale = [dummy_scale[1]*2, dummy_scale[2]*2,dummy_scale[3]*2]

			clearSelection()
-- 			select sel
			print "Point"
			)
			
			else if classOf obj.baseobject == Point then 
			(
			sel = selection as array 
			point_scale = obj.scale

				
			create_dummy =dummy()
			obj.baseobject = create_dummy.baseobject
			delete create_dummy
				
			obj.scale = [1,1,1]
			obj.boxsize =[ (point_scale[1] / 2 as integer), (point_scale[2] / 2 as integer), (point_scale[3] /2 as integer) ]
			clearSelection()
-- 			select sel
			print "Dummy"
			)
			
		)
	)
)

createDialog Dummy_Tool