clearListener()
modPanel.addModToSelection (Unwrap_UVW ()) ui:on
$.modifiers[Unwrap_UVW].faceToVertSelect() 
$.modifiers[#unwrap_uvw].unwrap2.ScaleSelectedCenter 0.0001 0
$.modifiers[#unwrap_uvw].unwrap.moveX 0.16
$.modifiers[#unwrap_uvw].unwrap.moveY 0.95
convertToPoly $
subobjectLevel = 5

	
	
	
-- obj = selection[1]
-- unwMod = obj.modifiers[Unwrap_UVW]



-- if subObjectLevel = 5 then 
-- (
-- 	$.EditablePoly.ConvertSelection #Element #Vertex 
-- 	subobjectLevel = 1
-- )
-- else if  subObjectLevel = 4 then
-- (
-- 	$.EditablePoly.ConvertSelection #Face #Vertex
-- 	subobjectLevel = 1
-- )

-- modPanel.addModToSelection (Unwrap_UVW ()) ui:on
-- subobjectlevel = 3
-- unwMod.faceToVertSelect() 
-- subobjectlevel = 1
-- vertsAll = unwMod.getSelectedGeomVerts()
	
-- vert = polyop.getVertSelection $

-- print vert.count

-- for i=1 to vert.count do (polyop.setMapVert $ 1 i [0,0,0] )

	
	

-- obj = selection[1]

-- VertSel = obj.GetSelection #vertex
-- VertArr = VertSel as array

-- uvEdges = #{}

-- for i in VertArr do 
-- 	(
-- 	subobjectlevel = 3
-- 	obj.modifiers[Unwrap_UVW].setSelectedGeomVerts i
-- 	obj.modifiers[#unwrap_uvw].unwrap6.setSelectedGeomVertsByNode i $
-- 	obj.modifiers[Unwrap_UVW].MoveSelected [0,0]
-- 	obj.modifiers[Unwrap_UVW].vertToEdgeSelect()
-- 	subobjectlevel = 2
-- 	uvEdges += obj.modifiers[Unwrap_UVW].getSelectedEdges() 
	)

-- subobjectlevel = 2
-- obj.modifiers[Unwrap_UVW].selectEdges uvEdges 

-- setArrowCursor()
-- clearlistener()
-- format "time: % ms" (timestamp()-ts1)