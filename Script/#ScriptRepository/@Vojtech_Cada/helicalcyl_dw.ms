macroScript HelicalCylinder 
            category:"Objects Primitives"
            internalCategory:"Objects Primitives" 
            tooltip:"HelicalCylinder"
			ButtonText:"HelicalCylinder"
            icon:#("standard", 2)
(
	on execute do StartObjectCreation HelicalCylinder
    on isChecked return (mcrUtils.IsCreating HelicalCylinder)
)

plugin simpleObject HelicalCylinder
name:"Helical Cyl" 
category:"Examples"
classID:#(0x603e68e4, 0x2cbaaa56)
(
	local flipMeshNormals = meshOp.flipNormals
	local delIsoMeshVerts = meshOp.deleteIsoVerts
	local topoHandler
	local geomHandler

	fn filterShapes obj = isKindOf obj Shape AND findItem shape.classes (classOf obj) < 4

	fn deleteHandlers =
		try
		(
			deleteChangeHandler topoHandler
			deleteChangeHandler geomHandler
		)
		catch()

	fn createHandlers = if isValidNode this.profile do
	(
		geomHandler = when geometry this.profile changes handleAt:#redrawViews do this.getProfilePts()
		topoHandler = when topology this.profile changes handleAt:#redrawViews do this.getProfilePts()
	)

	fn updateTM tm rot =
	(
		tm.row1 *= rot
		tm.row2 *= rot
		tm.row3 *= rot
	)
	
	fn getRotQuat vec1 vec2 =
		quat (acos (dot vec1 vec2)) (normalize (cross vec1 vec2))
	
	fn getTransformMatrix rotTM pos =
		transMatrix -pos * rotTM * transMatrix pos
	
	fn getTMAlongPath path param prevTM pathTM pathRot =
	(
		updateTM prevTM (getRotQuat (tangentCurve3D path 1 param * pathRot) prevTM.row3)
		prevTM * transMatrix (interpCurve3D path 1 param * pathTM)
	)

	fn getProfilePts profile:this.profile =
	(
		this.linePts = #()

		local tm = inverse profile.transform
		local knotCount = numKnots profile 1
		local first = (getKnotPoint profile 1 1) * tm
		local last = (getKnotPoint profile 1 knotCount) * tm
		local dist = distance first last

		for knot = 2 to knotCount - 1 do
		(
			local vec = (getKnotPoint profile 1 knot) * tm - first

			append this.linePts (dot vec x_axis / dist)
			append this.linePts (dot vec y_axis / dist)
		)
	)

	parameters main rollout:params
	(
		radius type:#worldUnits ui:spnRadius default:10
		segments type:#integer ui:spnSegmentCount default:12
		turns type:#float ui:spnTurns default:4
		segHeight type:#worldUnits ui:spnSegHeight default:1
		direction type:#radiobtnIndex ui:rbDirection default:2

		useProfile type:#boolean ui:chxUseProfile default:false
		profile type:#node ui:pbProfile
		linePts type:#floatTab tabSize:0 tabSizeVariable:true animatable:false invisibleInTV:true
		interactive type:#boolean ui:chbInteractiveProfile default:false animatable:false

		usePath type:#boolean ui:chxUsePath default:false
		path type:#node ui:pbPath

		changed default:true type:#boolean invisibleInTV:true
 
		on profile set obj do if isValidNode obj do
		(
			this.changed = false
			deleteHandlers()
			getProfilePts profile:obj
			if this.interactive do createHandlers()
			this.changed = true
		)

	)

	rollout params "Parameters"
	(
		group "Base Shape"
		(
			spinner spnRadius "Radius: " range:[1e-9,1e9,10] type:#worldUnits
			spinner spnSegmentCount "Segments: " range:[3,1e6,12] type:#integer
			spinner spnSegHeight "Seg. Height: " range:[0,1e9,1] type:#worldUnits
			spinner spnTurns "Turns: " range:[1e-9,1e9,4] scale:0.02 type:#float
			radioButtons rbDirection labels:#("left", "right")
		)

		group "Profile"
		(
			checkBox chxUseProfile "Active:" across:2
			pickButton pbProfile "None" width:75 offset:[0,-3] autoDisplay:true filter:filterShapes enabled:chxUseProfile.checked
			button btnUpdateProfile "Update" width:100 height:22 offset:[14,0] enabled:chxUseProfile.checked across:2
			checkButton chbInteractiveProfile "AUTO" width:40 height:22 offset:[17,0] enabled:chxUseProfile.checked
		)

		group "Path"
		(
			checkBox chxUsePath "Active:" across:2
			pickButton pbPath "None" width:75 offset:[0,-3] autoDisplay:true filter:filterShapes enabled:chxUsePath.checked
		)

		on chxUseProfile changed state do pbProfile.enabled = chbInteractiveProfile.enabled = btnUpdateProfile.enabled = state
		on chbInteractiveProfile changed state do if state then createHandlers() else deleteHandlers()
		on btnUpdateProfile pressed do getProfilePts()
		on chxUsePath changed state do pbPath.enabled = state
	)

	on buildMesh do if changed do
	(
		local angleStep = 360. / segments * (direction * 2 - 3)
		local heightStep = segHeight / segments
		local totalSegs = int(segments * (turns + 1))
		local segParts = if useProfile then linePts.count / 2 + 1 else 1

		local vertList = #()
		for seg = 0 to totalSegs do
		(
			append vertList [radius * cos (seg * angleStep), radius * sin (seg * angleStep), seg * heightStep]

			for i = 1 to 2 * (segParts - 1) by 2 do
				append vertList [(radius + linePts[i+1] * segHeight) * cos (seg * angleStep), \
				                 (radius + linePts[i+1] * segHeight) * sin (seg * angleStep), \
				                 linePts[i] * segHeight + seg * heightStep]
		)

		if usePath AND isValidNode path do
		(
			local totalLength = curveLength path
			local vertCount = vertList.count
			local pathTM = inverse path.transform
			local pathRot = pathTM as quat
			local prevTM = arbAxis (tangentCurve3D path 1 0 * pathRot)

			vertList = for vert in vertList collect
				[vert.x, vert.y, amax (vert.z - totalLength) 0] * getTMAlongPath path (amin 1.0 (vert.z / totalLength)) prevTM pathTM pathRot
		)

		local faceList = #()
		for s = 1 to segParts * (totalSegs - segments) by segParts do
		(
			for p = 1 to segParts do
				if p < segParts then
				(
					append faceList [s + p - 1, s + segParts + p - 1, s + segParts + p]
					append faceList [s + segParts + p, s + p, s + p - 1]
				)
				else
				(
					append faceList [s + p - 1, s + segParts + p - 1, s + segments * p + p]
					append faceList [s + segments * p + p, s + segments * p, s + p - 1]
				)
		)

		setMesh mesh vertices:vertList faces:faceList
		for face in mesh.faces do setEdgeVis mesh face.index 3 false
		delIsoMeshVerts mesh
		if direction == 1 do flipMeshNormals mesh #all
	)

	tool create numPoints:3
	(
		on mousePoint click do if click == 1 do
			nodeTM.translation = worldPoint

		on mouseMove click do case click of
		(
			2: radius = (gridDist.x^2+gridDist.y^2)^.5
			3: segHeight = gridDist.z / turns
		)
	)
)