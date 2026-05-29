--$.EditablePoly.SetVertexColor (255 1 1) #VertexColor
$.EditablePoly.SetFaceColor (255 1 1) #VertexColor
faceVerts

defaultVCFaces obj
for f = 1 to getNumfaces obj do
(
	local col = random blue red
	local faceVerts = getFace obj f
	for i = 1 to faceVerts.count do 
	(
		local v = faceVerts[i]
		setVertColor obj v col
	)
	update obj
)