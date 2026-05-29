   obj = selection[1]
   edgesSel = obj.GetSelection #Edge


	ts1=timestamp()
	setWaitCursor()

	subobjectlevel = 1 
	obj.EditablePoly.ConvertSelection #Edge #Vertex
	vertsAll =  obj.GetSelection #Vertex 
	obj.EditablePoly.ConvertSelection #Vertex #Edge 
	edgesAll = obj.GetSelection #Edge
	
	edgesExclude = edgesAll - edgesSel 
	
	print "---------numberset---------"
	print edgesAll.numberset
	print edgesSel.numberset 
	print edgesExclude.numberset
	
	
	print "---------betterToExclude---------"
	betterToExclude = edgesExclude.numberset < edgesSel.numberset 
	
	edgesToParse = if betterToExclude then edgesExclude else edgesSel
	edgesToParseArr = edgesToParse as array
	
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

-- 	obj.SetSelection #Edge edgesSel                      
-- 	subobjectlevel = 0
-- 	
-- 	print "---------uvEdges ---------"
-- 	uvEdges = #{}
-- 	modPanel.addModToSelection (Unwrap_UVW ()) ui:on
-- 	subobjectlevel = 12
-- 	obj.modifiers[Unwrap_UVW].setSelectedGeomVerts edgesToParseArr
		
-- 	if betterToExclude then
-- 		(
-- 		obj.modifiers[Unwrap_UVW].setSelectedGeomVerts vertsAll
-- 		obj.modifiers[Unwrap_UVW].vertToEdgeSelect()
-- 		uvEdges = obj.modifiers[Unwrap_UVW].getSelectedEdges() 
-- 		)

-- 	for vPair in edgesToParseArr do 
-- 		(
-- 		obj.modifiers[Unwrap_UVW].setSelectedGeomVerts vPair
-- 		obj.modifiers[Unwrap_UVW].vertToEdgeSelect()
-- 			
-- 		if betterToExclude then uvEdges -= obj.modifiers[Unwrap_UVW].getSelectedEdges()
-- 		else uvEdges += obj.modifiers[Unwrap_UVW].getSelectedEdges()
-- 		)

-- 	obj.modifiers[Unwrap_UVW].setSelectedGeomVerts uvEdges 
-- 	subobjectlevel = 2

--       setArrowCursor()
--       clearlistener()
--       format "time: % ms" (timestamp()-ts1)