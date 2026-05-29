plugin simpleMeshMod SGsToEdgeSel
	name:"SGs to EdgeSel"
	classID:#(0x15d25e23, 0x19ee8ef5)
(
	fn faceFromEdge edge = (edge - 1) / 3 + 1

	on modifyMesh do
	(
		local edges = mesh.edges as bitarray
		local edgeSel = #{}

		for edge in edges do
		(
			local reverseEdge = (meshop.getEdgesReverseEdge mesh edge as array)[1]
			if reverseEdge != undefined and
			   bit.and (getFaceSmoothGroup mesh (faceFromEdge edge)) \
			           (getFaceSmoothGroup mesh (faceFromEdge reverseEdge)) == 0 do
			(
				append edgeSel edge
				edges[reverseEdge] = off
			)
		)

		mesh.selectedEdges = edgeSel
	)
)