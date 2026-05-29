modPanel.addModToSelection (Unwrap_UVW ()) ui:on
subobjectLevel = 3
max select all
actionMan.executeAction 2077580866 "40002"  -- Unwrap UVW: Planar map faces/patches
macros.run "Modifier Stack" "Convert_to_Poly"
macros.run "PolyTools" "SharpEdges"
subobjectLevel = 2
------------------------------------------------------------------
obj = selection[1]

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
subobjectlevel = 0
uvEdges = #{}
modPanel.addModToSelection (Unwrap_UVW ()) ui:on
	
for i in edgesToParseArr do 
	(
	subobjectlevel = 1
	obj.modifiers[Unwrap_UVW].setSelectedGeomVerts i
	obj.modifiers[#unwrap_uvw].unwrap6.setSelectedGeomVertsByNode i $
	obj.modifiers[Unwrap_UVW].vertToEdgeSelect()
-- 	subobjectlevel = 2
	uvEdges += obj.modifiers[Unwrap_UVW].getSelectedEdges() 
	)
subobjectlevel = 2
obj.modifiers[Unwrap_UVW].selectEdges uvEdges 
------------------------------------------------------------------		
actionMan.executeAction 2077580866 "40013"	--split edge
macros.run "Modifier Stack" "Convert_to_Poly"
modPanel.addModToSelection (Unwrap_Pro ()) ui:on
actionMan.executeAction 2077580866 "40005"  -- Unwrap UVW: Edit UVW's
subobjectlevel = 2
