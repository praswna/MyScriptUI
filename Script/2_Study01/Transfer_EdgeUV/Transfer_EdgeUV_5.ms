--   	ts1=timestamp()
-- 	setWaitCursor()
clearlistener()
obj = selection[1]
edgesSel = obj.GetSelection #Edge
print "---------edgesSel---------"
print edgesSel

print "---------numberset---------"
print edgesSel.numberset 

edgesToParseArr = edgesSel as array

print "---------edgesToParseArr.count ---------"
print edgesToParseArr.count



for i=1 to edgesToParseArr.count do 
	(
	ed = edgesToParseArr[i]
	obj.SetSelection #Edge #{ed}
	obj.EditablePoly.ConvertSelection #Edge #Vertex
	edgesToParseArr[i] = obj.GetSelection #Vertex
	)
print "---------edgesToParseArr ---------"
print edgesToParseArr
obj.SetSelection #Edge edgesSel    
	
print "---------subobjectlevel = 0 ---------"
subobjectlevel = 0

print "---------uvEdges ---------"
uvEdges = #{}
modPanel.addModToSelection (Unwrap_UVW ()) ui:on
	
print "---------edgesToParseArr ---------"
print edgesToParseArr
-- 	obj.modifiers[Unwrap_UVW].setSelectedGeomVerts edgesToParseArr
-- subobjectlevel = 1
-- 	obj.modifiers[Unwrap_UVW].setSelectedGeomVerts edgesToParseArr[1]
-- 	obj.modifiers[#unwrap_uvw].unwrap6.setSelectedGeomVertsByNode edgesToParseArr[1] $
-- 	obj.modifiers[Unwrap_UVW].vertToEdgeSelect()
-- subobjectlevel = 2
for i in edgesToParseArr do 
	(
	subobjectlevel = 1
	obj.modifiers[Unwrap_UVW].setSelectedGeomVerts i
	obj.modifiers[#unwrap_uvw].unwrap6.setSelectedGeomVertsByNode i $
	obj.modifiers[Unwrap_UVW].vertToEdgeSelect()
	subobjectlevel = 2
	uvEdges += obj.modifiers[Unwrap_UVW].getSelectedEdges() 
	)
print "---------uvEdges ---------"
print uvEdges
	
subobjectlevel = 2
obj.modifiers[Unwrap_UVW].selectEdges uvEdges 
	

--       setArrowCursor()
--       clearlistener()
--       format "time: % ms" (timestamp()-ts1)