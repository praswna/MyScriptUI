(
	
	
fn sym_flip_fn FlipX = 
(
	$.modifiers.enabled = false
	modPanel.addModToSelection (symmetry ()) ui:on        

	$.modifiers[#Symmetry].PlanarX = on
	$.modifiers[#Symmetry].PlanarZ = off
	$.modifiers[#Symmetry].PlanarY = off
	$.modifiers[#Symmetry].PlanarFlipX = FlipX
	$.modifiers[#Symmetry].slice = 1
	$.modifiers[#Symmetry].weld = 1
	$.modifiers[#Symmetry].threshold = 0.01
	$.modifiers.enabled = true	
)

if subobjectLevel == undefined or subobjectLevel == 0 then  --create mode stmmetry
(
	print ("create mode symmetry")
	$.modifiers.enabled = false
	max create mode
	
	subobjectLevel = 0
	selection.pivot.x = 0        
	selection.pivot.y = 0
	
	sel = selection as array
	
	for obj in sel do
	(
		modPanel.setCurrentObject obj.baseObject
		base_obj = obj.baseObject as string
		
		if base_obj == "Editable Spline" then 
		(
			sym_flip_fn on	
		)
		else if base_obj == "Editable Poly" then 
		(
			num_vert = polyop.getNumVerts $
			sum_vert = 0
			print (num_vert)
			for i=1 to	num_vert do
			(
				get_vert = polyop.getVert $ i
				sum_vert += get_vert.x
			)
			print(sum_vert)
			if sum_vert < 0 then 
			(
				print "-0"
				sym_flip_fn off
			)
			else 
			( 
				print "+0"
				sym_flip_fn on
			)
		)
	)
)	
else --edge selection stmmetry
(
	print ("edge selection symmetry")
	$.modifiers.enabled = false
	num_vert = polyop.getNumVerts $
	sum_vert = 0
	
	for i=1 to	num_vert do
	(
		get_vert = polyop.getVert $ i
		sum_vert += get_vert.x
	)
	
	sel_edge = polyOp.getEdgeSelection $ as array
	get_vert = polyop.getEdgeVerts $ sel_edge[1]
	get_pos = polyop.getVert $ get_vert[1]
	avg_pos = (sum_vert/num_vert) 
	print (avg_pos)
	print(abs(get_pos.x))
	if avg_pos > 0 then
	(
		print "-0"
		if avg_pos > abs(get_pos.x) then 
		(sym_flip_fn on)
		else 
		(sym_flip_fn off)
	)
	else
	(
		print "+0"
		if avg_pos < abs(get_pos.x) then 
		(sym_flip_fn on)
		else 
		(sym_flip_fn off)
		
	)
)
	

)