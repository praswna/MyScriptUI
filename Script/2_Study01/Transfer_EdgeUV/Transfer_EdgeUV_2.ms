
--GET SELECTED GEO VERTS FROM SELECTED UV VERTS
uvMod = modPanel.getCurrentObject()
selVerts = uvMod.getSelectedGeomVerts()

--COPY TO A MESH SO WE DON'T HAVE TO DEAL WITH EDIT POLY/MESH/MODS
objMesh = selection[1].mesh
objOffset = selection[1].pos

--PRINT THE WORLD POSITIONS OF THE SELECTED GEO VERTS
for i in getInterfaces uvMod do showInterface i
	(
		print((meshOp.getVert objMesh i) + objOffset)
	)
