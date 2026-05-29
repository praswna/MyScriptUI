try destroydialog UVtoMESH_ROL catch()

rollout UVtoMESH_ROL "UV to Mesh"
(
	button Separate_BTN	"Separate  from  Seams" 	width:120 align:#center	toolTip:"Separate elements from UV seams"
	button Detach_BTN	"Detach  from  Seams"		width:120 align:#center	toolTip:"Detach elements from UV seams, in new objects"
	button Process_BTN "FLATTEN  from  UV" offset:[0,10] width:120 height:30	toolTip:"Flatten MESH from UV"
	
	on Separate_BTN pressed do
	(
		sel = (selection as array)[1]
		
		if sel != undefined and superclassof sel == GeometryClass do
		(

			(--break verts along uv seams
				BreakMesh = copy sel
				converttomesh BreakMesh
				redrawviews()
				
				function getOpenMapEdges node channel:1 debug:off = if iskindof node GeometryClass and canconvertto node editable_mesh do
				(

					local mesh = snapshotasmesh node


					local _getEdgesUsingVert = meshop.getEdgesUsingVert

					if meshop.getmapsupport mesh channel do
					(
					numtverts = meshop.getnummapverts mesh channel
					getmapface = meshop.getmapface

					tfaces = for f=1 to mesh.numfaces collect (getmapface mesh channel f)

					local emesh = TriMesh()
					setmesh emesh numverts:numtverts numfaces:mesh.numfaces 
					setmesh emesh faces:tfaces

					seamed = meshop.getopenedges emesh 


					free mesh
					free emesh
					)

					seamed
				)



				selEdges = getOpenMapEdges BreakMesh channel:1

				setEdgeSelection BreakMesh selEdges
				
				converttopoly BreakMesh
				EdgeSEL = polyop.getEdgeSelection BreakMesh
				polyop.splitEdges BreakMesh EdgeSEL
				converttomesh BreakMesh
				
				BB = nodeLocalBoundingBox sel
				move BreakMesh ( [ BB[2].X - BB[1].X, 0.0, 0.0 ]  )
				
				select BreakMesh

-- 				meshop.breakVerts BreakMesh selVerts
			)
			
			
		)
	)
	
	on Detach_BTN pressed do
	(
		sel = (selection as array)[1]
		
		if sel != undefined and superclassof sel == GeometryClass do
		(

			(--break verts along uv seams
				BreakMesh = copy sel
				converttomesh BreakMesh
				redrawviews()
				
				function getOpenMapEdges node channel:1 debug:off = if iskindof node GeometryClass and canconvertto node editable_mesh do
				(

					local mesh = snapshotasmesh node


					local _getEdgesUsingVert = meshop.getEdgesUsingVert

					if meshop.getmapsupport mesh channel do
					(
					numtverts = meshop.getnummapverts mesh channel
					getmapface = meshop.getmapface

					tfaces = for f=1 to mesh.numfaces collect (getmapface mesh channel f)

					local emesh = TriMesh()
					setmesh emesh numverts:numtverts numfaces:mesh.numfaces 
					setmesh emesh faces:tfaces

					seamed = meshop.getopenedges emesh 


					free mesh
					free emesh
					)

					seamed
				)



				selEdges = getOpenMapEdges BreakMesh channel:1

				setEdgeSelection BreakMesh selEdges
				
				converttopoly BreakMesh
				EdgeSEL = polyop.getEdgeSelection BreakMesh
				polyop.splitEdges BreakMesh EdgeSEL
-- 				converttomesh BreakMesh
				
				BB = nodeLocalBoundingBox sel
				move BreakMesh ( [ BB[2].X - BB[1].X, 0.0, 0.0 ]  )
				
				select BreakMesh


			)
			
			fn detachSeparate node name: delit:off = if iskindof node Editable_Poly do
			(
				local act = on
				local element = polyop.getElementsUsingFace
				local detach = polyop.detachfaces
				while node.numfaces > 0 and act do
				(
					elem = element node 1
					act = detach node elem delete:on asnode:on name:name
					if act do 
					(
						obj = objects[objects.count]
						centerPivot obj -- or whatever you need
						if not delit do obj.parent = node
					)
				)
				if delit and (node.numfaces == 0) do delete node
			)
			
			detachSeparate BreakMesh name:"detached_" delit:off
			
			

			
		)
	)
	
	on Process_BTN pressed do
	(
		sel = (selection as array)[1]
		
		if sel != undefined and superclassof sel == GeometryClass do
		(
			
			(--break verts along uv seams
				BreakMesh = copy sel
				converttomesh BreakMesh
				redrawviews()
				
				function getOpenMapEdges node channel:1 debug:off = if iskindof node GeometryClass and canconvertto node editable_mesh do
				(

					local mesh = snapshotasmesh node
-- 					local verts = #()

					local _getEdgesUsingVert = meshop.getEdgesUsingVert

					if meshop.getmapsupport mesh channel do
					(
						numtverts = meshop.getnummapverts mesh channel
						getmapface = meshop.getmapface

						tfaces = for f=1 to mesh.numfaces collect (getmapface mesh channel f)

						local emesh = TriMesh()
						setmesh emesh numverts:numtverts numfaces:mesh.numfaces 
						setmesh emesh faces:tfaces

						seamed = meshop.getopenedges emesh 


						free mesh
						free emesh
					)

					seamed
				)



				selEdges = getOpenMapEdges BreakMesh channel:1

				setEdgeSelection BreakMesh selEdges
				
				converttopoly BreakMesh
				EdgeSEL = polyop.getEdgeSelection BreakMesh
				polyop.splitEdges BreakMesh EdgeSEL
				converttomesh BreakMesh

-- 				meshop.breakVerts BreakMesh selVerts
			)

			(--FLATTEN
				
-- 				addmodifier Detached (Unwrap_UVW ())
-- 				converttomesh Detached
				
				FlattenCOP = copy BreakMesh
				
-- 				NumVerts= getNumVerts FlattenCOP
				
				NumFaces = getNumfaces FlattenCOP
				
-- 				NumVerts = meshop.getNumMapVerts FlattenCOP 1


				processedVerts =  #()
				for f = 1 to NumFaces  do
				(
					verts = (getFace  FlattenCOP f )  --les vertex de la face
					texindices = getTVFace FlattenCOP f  --3 indices de texture vertex
					
					 		
					
					for v=1 to 3 where finditem processedVerts verts[v] == 0 do
					(
						
						texID = texindices[v]
						
						the_tvert = getTVert FlattenCOP texID
			
						setVert FlattenCOP verts[v] [the_tvert.X, the_tvert.Y, 0.0]
						
						append processedVerts verts[v]
					)
					
				)
				
				update FlattenCOP
				
				centerpivot FlattenCOP
				
				BB = nodeLocalBoundingBox BreakMesh
				LENX = abs ( BB[2].X - BB[1].X)
				LENY = abs ( BB[2].Y - BB[1].Y)
				LENZ = abs ( BB[2].Z - BB[1].Z)
				LENGTHS  = #(LENX, LENY, LENZ)
				
				LEN = amax LENGTHS
				
				
				scale FlattenCOP [LEN, LEN, LEN]
				resetXform FlattenCOP
				convertToMesh FlattenCOP
			)
			
			
			(--MORPH
				M = (morpher())
				
				select BreakMesh	
				addmodifier BreakMesh M
					
				WM3_MC_BuildFromNode BreakMesh.modifiers[1] 1 FlattenCOP	
				
				delete FlattenCOP
					
					
				--Create a teapot. Run:
				Offset = BreakMesh.max.X - BreakMesh.min.X	
				move BreakMesh ([Offset ,0,0] )
			)
			
		)
	)
	
	
	
	
)
createdialog UVtoMESH_ROL 140 120