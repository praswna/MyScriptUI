try destroyDialog ::SplinePolyBind catch()
rollout SplinePolyBind "SplinePolyBind" width:162 height:85
(
	label lblBind "Bind:" across:2 width:25 offset:[-21, 0]
	radioButtons rbSubObjType labels:#("Knots Only", "Knots+Tangents", "Tangents Only") default:2 offset:[-19, 0]
	button btnCreate "Create Linked Poly Object"

	local meshCapture = attributes meshCapture attribID:#(0x121ea0f8, 0x104f28eb) \
	(
		parameters data
		(
			mesh type:#maxObject
			splines type:#nodeTab tabSizeVariable:on
			subType type:#integer animatable:off
		)

		fn lengthSquared vec = dot vec vec

		fn emeshFromTriMesh triMesh =
		(
			local eMesh = createInstance Editable_mesh
			eMesh.mesh = triMesh
			eMesh
		)

		fn getOwner =
			(refs.dependentNodes (custAttributes.getOwner this))[1]

		fn setMesh triMesh =
			this.mesh.AppendItem (emeshFromTriMesh triMesh)

		fn setShapes objs =
			for i = 1 to objs.count do this.splines[i] = objs[i]

		fn setType type =
			this.subType = type

		fn updateShapes obj =
		(
			local index = 0
			local startPt = case subType of (1: 2; 2: 1; 3: 1);
			local step = case subType of (1: 3; 2: 1; 3: 3);
			local origMesh = mesh.GetItem 1

			for spline in this.splines do
			(
				local shapeMaster = spline.baseObject[#Master]
				local shapeInvTM = inverse spline.objectTransform
				local numPts = numPoints spline

				for p = startPt to numPts by step do
				(
					local newPos = getPointPos obj (index += 1)
					if lengthSquared (newPos - meshop.getVert origMesh index) > 0 do
					(
						shapeMaster[p].value = newPos * shapeInvTM
						meshop.setVert origMesh index newPos
					)
				)
			)
			true
		)

		on postLoad do if isValidNode (local obj = this.getOwner()) do
			when geometry obj changes o do o.meshCapture.updateShapes o

		on postCreate do this.mesh = RefTargContainer()
	)

	on btnCreate pressed do
	(
		if selection.count == 0 do
			return messageBox "Nothing selected."

		local objs = getCurrentSelection()
		local allShapes = true
		for obj in objs while allShapes do allShapes = isKindOf obj Shape and isDeformable obj

		if not allShapes do
			return messageBox "Not all selected objects are editable shapes.\nConvert non-editable shapes to splines first."

		local modified = false
		for obj in objs while not modified do modified = obj.modifiers.count > 0

		if modified do
			return messageBox "Only works on splines without modifiers."

		if (makeUniqueArray (for obj in objs collect obj.baseObject)).count != objs.count do
			return messageBox "All spline base objects have to be unique."

		local startPt = case rbSubObjType.state of (1: 2; 2: 1; 3: 1);
		local step = case rbSubObjType.state of (1: 3; 2: 1; 3: 3);
		local points = #()

		for spline in objs do
		(
			for p = startPt to numPoints spline by step do append points (getPointPos spline p)
			animateVertex spline #all
		)

		local controlObj = convertToPoly (Mesh vertices:points faces:#() prefix:"PolyBind")
		custAttributes.add controlObj meshCapture

		controlObj.meshCapture.setMesh (snapshotAsMesh controlObj)
		controlObj.meshCapture.setType rbSubObjType.state
		controlObj.meshCapture.setShapes objs

		when geometry controlObj changes obj do obj.meshCapture.updateShapes obj
		select controlObj
		setCommandPanelTaskMode #modify
	)
)
createDialog SplinePolyBind
