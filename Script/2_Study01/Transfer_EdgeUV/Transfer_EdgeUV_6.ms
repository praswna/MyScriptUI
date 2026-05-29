ts1=timestamp()
setWaitCursor()
clearlistener()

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

setArrowCursor()
clearlistener()
format "time: % ms" (timestamp()-ts1)