	theObj = selection[1]
	faceSel = getFaceSelection theObj
	faceSel = faceSel as array
	edgesArr = #()

	for theFace in faceSel do
		(	
		edgesFromFace = (polyop.getEdgesUsingFace theObj theFace) as array
		vertsFromEdges = (polyop.getVertsUsingEdge theObj edgesFromFace[1]) as array
		in coordsys world vert1 = polyop.getVert theObj vertsFromEdges[1]
		in coordsys world vert2 = polyop.getVert theObj vertsFromEdges[2]
		edge1 = length (vert2 - vert1)
		vertsFromEdges = (polyop.getVertsUsingEdge theObj edgesFromFace[2]) as array
		in coordsys world vert1 = polyop.getVert theObj vertsFromEdges[1]
		in coordsys world vert2 = polyop.getVert theObj vertsFromEdges[2]
		edge2 = length (vert2 - vert1)
		vertsFromEdges = (polyop.getVertsUsingEdge theObj edgesFromFace[3]) as array
		in coordsys world vert1 = polyop.getVert theObj vertsFromEdges[1]
		in coordsys world vert2 = polyop.getVert theObj vertsFromEdges[2]
		edge3 = length (vert2 - vert1)
		
		edge_length = if (temp = if edge1 > edge2 then edge1 else edge2) > edge3 then temp else edge3
		edge_number = if edge_length == edge1 then 1 else if edge_length == edge2 then 2 else if edge_length == edge3 do 3

		
		)
