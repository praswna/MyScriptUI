setWaitCursor()  
sel = selection as array 
for obj in sel do 
(		
	convertTo obj Editable_Poly
	uvmod = Unwrap_UVW()
	AddModifier obj uvmod
-- 	uvmod.flattenMapNoParams()
-- 	obj.modifiers[Unwrap_UVW].reset() 
-- 	actionMan.executeAction 2077580866 "40002"  -- Unwrap UVW: Planar map faces/patches
	obj.modifiers[Unwrap_UVW].SelectFaces #{1..(PolyOp.GetNumFaces obj)} --select all faces
	obj.modifiers[Unwrap_UVW].mappingMode 1

	maxOps.CollapseNode obj	 true
	print  ( obj.name + "  ___UV Initialize___"	
	
	if getCommandPanelTaskMode() != #modify do max modify mode
	if modPanel.getCurrentObject() != Editable_poly then 	modPanel.setCurrentObject obj.baseobject
	if subobjectLevel != 2 then subobjectLevel = 2		
	PolyToolsSelect.HardEdges () 		 
	print ( obj.name + " __ hardEdges __"+(((polyop.getEdgeSelection obj) as array).count  as string) )
		
----------------
	edgesSel = obj.GetSelection #Edge		
	edgesToParseArr = edgesSel as array

	for i=1 to edgesToParseArr.count do 
	(
		ed = edgesToParseArr[i]
		obj.SetSelection #Edge #{ed}
		obj.EditablePoly.ConvertSelection #Edge #Vertex
		edgesToParseArr[i] = obj.GetSelection #Vertex
	)
	obj.SetSelection #Edge edgesSel    
	print  ( obj.name + " __ EdgeToVertex __" + ((edgesToParseArr.count)as string) )
	
	subobjectlevel = 0
	uvEdges = #{}	
	AddModifier obj uvmod
		
	for i in edgesToParseArr do 	
		(		
		subobjectlevel = 1
		obj.modifiers[Unwrap_UVW].setSelectedGeomVerts i	
		obj.modifiers[#unwrap_uvw].unwrap6.setSelectedGeomVertsByNode i $
		obj.modifiers[Unwrap_UVW].vertToEdgeSelect()	
		uvEdges += obj.modifiers[Unwrap_UVW].getSelectedEdges() 
		)
	subobjectlevel = 2
	obj.modifiers[Unwrap_UVW].selectEdges uvEdges 	
	obj.modifiers[Unwrap_UVW].breakSelected()
	print  ( obj.name + " __UV break __" + ((uvEdges.count)as string) )	

select sel	
)
setArrowCursor()	
print  "End HardEdgeUvCutAutomation "
