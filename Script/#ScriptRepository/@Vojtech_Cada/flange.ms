plugin simpleObject flange
	name:"Flange"
	category:"Examples"
	classID:#(0x6bb3fa09, 0x14a66f76)
--	author:"Vojtech Cada"
(
	parameters main rollout:params
	(
		holeCount default:8 type:#integer ui:spnHoleCount
		holeRadius default:4 type:#worldUnits ui:spnHoleRadius
		bias default:.5 type:#float ui:spnBias

		outerRadius default:30 type:#worldUnits ui:spnOuterRadius
		innerRadius default:10 type:#worldUnits ui:spnInnerRadius
		thickness default:4 type:#worldUnits ui:spnThickness
		neckThickness default:4 type:#worldUnits ui:spnNeckThickness
		topNeckHeight default:5 type:#worldUnits ui:spnTopNeckHeight
		bottomNeckHeight default:0 type:#worldUnits ui:spnBottomNeckHeight
		outline default:1 type:#worldUnits ui:spnOutline

		smooth default:true type:#boolean ui:chxSmooth
		threshold default:46 type:#float ui:spnThreshold 
	)

	rollout params "Parameters"
	(
		group "Bolt Holes"
		(
			spinner spnHoleCount "Hole Count: " type:#integer fieldWidth:50 range:[3, 1e6, 8]
			spinner spnHoleRadius "Hole Radius: " type:#worldUnits fieldWidth:50 range:[1e-9, 1e9, 4]
			spinner spnBias "Bias: " type:#float fieldWidth:50 scale:0.025 range:[1e-9, 1-1e-9, 20]
			button btnCreateHelpers "Create Helpers" width:140 offset:[0,3]
		)

		group "Dimensions"
		(
			spinner spnOuterRadius "Outer Radius: " type:#worldUnits fieldWidth:50 range:[1e-9, 1e9, 10]
			spinner spnInnerRadius "Inner Radius: " type:#worldUnits fieldWidth:50 range:[1e-9, 1e9, 20]
			spinner spnThickness "Thickness: " type:#worldUnits fieldWidth:50 range:[0, 1e9, 4]

			spinner spnNeckThickness "Neck Thickness: " type:#worldUnits fieldWidth:50 range:[0, 1e9, 4]
			spinner spnTopNeckHeight "Top Neck H.: " type:#worldUnits fieldWidth:50 range:[0, 1e9, 5]
			spinner spnBottomNeckHeight "Bottom Neck H.: " type:#worldUnits fieldWidth:50  range:[0, 1e9, 0]
			spinner spnOutline "Outline: " type:#worldUnits fieldWidth:50 range:[0, 1e9, 1]
		)

		checkBox chxSmooth align:#left width:15 offset:[-7,5]
		spinner spnThreshold "Smooth Thresh.: " type:#float fieldWidth:35 range:[0, 360, 46] offset:[0,-20] enabled:smooth

		on chxSmooth changed state do spnThreshold.enabled = state

		on btnCreateHelpers pressed do
		(
			local obj = createInstance Point
			local node = refs.dependentNodes this firstOnly:on
			local TM = node.objectTransform
			local radius = this.lerp bias (innerRadius + neckThickness + outline) (outerRadius - outline)
			local angle = 360d0 / holeCount

			in node for i = 0 to holeCount - 1 do
				Point baseObject:obj prefix:"Bolt" transform:(transMatrix (this.movePosAlongCircle (thickness * z_axis) radius (i * angle)) * TM)
		)
	)

	struct segment
	(
		radii, circleVerts, outlineVerts, borderVerts,
		fn getMidBorder = #(borderVerts[4], borderVerts[3], borderVerts[2])
	)

	fn sequence start end =
		for i = start to end collect i

	fn offset pts shift =
		for i in pts collect i + shift

	fn lerp amount minVal maxVal =
		minVal + (maxVal - minVal) * amount

	fn round nr =
		int(nr + (nr / abs nr) * 0.5)

	fn filterShapes obj =
		isKindOf obj Shape

	fn getReversedFace face =
		[face.z, face.y, face.x]

	fn getRotQuat vec1 vec2 =
		quat (acos (dot vec1 vec2)) (normalize (cross vec1 vec2))

	fn getAngleMultiplier dotProd =
		1 / sin (acos (amax dotProd -1) / 2)

	fn getPosAtCircle radius angle =
		[radius * sin angle, radius * cos angle, 0]

	fn movePosAlongCircle pos radius angle =
		(pos + radius * y_axis) * rotateZMatrix -angle

	fn getSegIndex nr base =
		2 + round ((mod nr base + .5) / 3) * (-2 * (nr / base) + 1)

	fn getSegBorder radii angles =
		for i = 0 to 4 collect getPosAtCircle radii[getSegIndex (i + 2) 4] angles[getSegIndex i 4 - 1]

	fn getSegCircle size radius angle =
		for i = 0 to 7 collect movePosAlongCircle (getPosAtCircle radius (i * 45)) size angle

	fn getBorderPoints vertIndices &innerList &outerList i:0 =
		while i < vertIndices.count do
		(
			join outerList #(vertIndices[i += if outline > 0 then 2*8 + 1 else 8 + 1], vertIndices[i += 1])
			join innerList #(vertIndices[i += 3], vertIndices[i -= 1])
			i += 1
		)

	fn initSegment angle radii &vertList =
	(
		local count = vertList.count
		local offset = if outline > 0 then 2 * 8 else 8

		join vertList (getSegCircle radii[2] holeRadius angle)
		if outline > 0 do join vertList (getSegCircle radii[2] (holeRadius - outline) angle)
		join vertList (getSegBorder radii (angle + [0, 180d0 / holeCount]))

		segment radii:radii circleVerts:(sequence (count + 1) (count + 8)) \
				outlineVerts:(sequence (count + 1 + offset - 8) (count + offset)) \
		        borderVerts:(sequence (count + 1 + offset) (count + offset + 5))
	)

	fn addQuad pt1 pt2 pt3 pt4 &faces =
	(
		append faces [pt1, pt4, pt3]
		append faces [pt3, pt2, pt1]
	)

	fn addRow pts1 pts2 amount count &vertList new:true =
		if amount == 0 then pts1 else if amount == 1 then pts2
		else if NOT new then sequence (vertList.count - count + 1) (vertList.count)
		else
		(
			local lastVert = vertList.count
			join vertList (for i = 1 to count collect lerp amount vertList[pts1[i]] vertList[pts2[i]])
			sequence (lastVert + 1) (lastVert + count)
		)

	fn addCirclePoints angle segments radius &vertList =
		for i = 0 to segments - 1 collect (append vertList (getPosAtCircle radius (i * angle))).count

	fn addSegmentsPoints angle smallRadius bigRadius holeRadius holeCount &vertList =
		for i = 0 to holeCount - 1 collect
			initSegment (i * angle) [smallRadius, lerp bias smallRadius bigRadius, bigRadius] &vertList

	fn makeQuadStrip pts1 pts2 count &faceList flip:off closed:on =
	(
		if closed do count -= 1
		if flip do swap pts1 pts2

		for offset = 1 to count do
			addQuad pts1[offset] pts1[offset + 1] pts2[offset + 1] pts2[offset] &faceList

		if closed do addQuad pts1[count + 1] pts1[1] pts2[1] pts2[count + 1] &faceList
	)

	fn makeMultiStrip pts1 pts2 amounts &vertList &faceList flip:off closed:on =
		for i = 1 to amounts.count - 1 do
			makeQuadStrip (addRow pts1 pts2 amounts[i] pts1.count &vertList new:false) \
			              (addRow pts1 pts2 amounts[i + 1] pts1.count &vertList) \
			              pts1.count &faceList closed:closed flip:flip

	fn makeSegmentFaces segments holeCount vertCount &faceList &innerList &outerList =
	(
		local prevSegment = segments[segments.count]
		for segment in segments do
		(
			makeQuadStrip segment.circleVerts ((segment.borderVerts + prevSegment.getMidBorder())) 8 &faceList
			if outline > 0 do makeQuadStrip segment.circleVerts segment.outlineVerts 8 &faceList flip:on
			prevSegment = segment
		)
		getBorderPoints (sequence 1 vertCount) &innerList &outerList
	)

	fn makeOutlineFaces radius angle count &oldList &vertList &faceList flip:off =
	(
		local newList = addCirclePoints (angle / 2) (count * 2) radius &vertList
		makeQuadStrip oldList (swap newList oldList) (count * 2) &faceList flip:flip closed:on
	)

	fn makeMirroredFaces height &vertList &faceList =
	(
		join vertList (for vert in vertList collect Point3 vert.x vert.y (height - vert.z))
		join faceList (for face in faceList collect vertList.count / 2 + getReversedFace face)
	)

	fn bridgeMirrored segments neckSegs innerList outerList &vertList &faceList =
	(
		local count = segments.count * 2
		local shift = vertList.count / 2
		local amount = outline / thickness
		local ratios = if amount > 1 then #(0, 1) else if amount > 0.5 then #(0, 0.5, 1) else #(0, amount, 1 - amount, 1)

		for s in segments do makeMultiStrip (offset s.outlineVerts shift) s.outlineVerts ratios &vertList &faceList
		makeMultiStrip outerList (offset outerList shift) ratios &vertList &faceList
		if ratios.count == 4 and (topNeckHeight > 0 or bottomNeckHeight > 0) do
		(
			if topNeckHeight > 0 and neckThickness > 0 do deleteItem ratios 3
			if bottomNeckHeight > 0 and neckThickness > 0 do deleteItem ratios 2
		)
		makeMultiStrip innerList (offset innerList shift) ratios &vertList &faceList flip:on
	)

	fn makeNeckFaces angle holeCount prevFaceCount &innerList &vertList &faceList =
	(
		if outline == 0 then
			makeOutlineFaces innerRadius angle holeCount &innerList &vertList &faceList flip:on
		else if neckThickness > (2 * outline) then
		(
			makeOutlineFaces (innerRadius + neckThickness - outline) angle holeCount &innerList &vertList &faceList flip:on
			makeOutlineFaces (innerRadius + outline) angle holeCount &innerList &vertList &faceList flip:on
			makeOutlineFaces innerRadius angle holeCount &innerList &vertList &faceList flip:on
		)
		else if neckThickness > outline then
		(
			makeOutlineFaces (innerRadius + neckThickness / 2) angle holeCount &innerList &vertList &faceList flip:on
			makeOutlineFaces innerRadius angle holeCount &innerList &vertList &faceList flip:on
		)
		else if neckThickness > 0 do
			makeOutlineFaces innerRadius angle holeCount &innerList &vertList &faceList flip:on

		sequence (prevFaceCount + 1) faceList.count
	)

	fn extrudeNeck faces height outline =
		if outline == 0 then if height > 0 do
			meshop.extrudeFaces mesh faces height 0
		else if height > (2 * outline) then
		(
			meshop.extrudeFaces mesh faces outline 0
			meshop.extrudeFaces mesh faces (height - 2 * outline) 0
			meshop.extrudeFaces mesh faces outline 0
		)
		else if height > outline then
		(
			meshop.extrudeFaces mesh faces (height / 2) 0
			meshop.extrudeFaces mesh faces (height / 2) 0
		)
		else if height > 0 do
			meshop.extrudeFaces mesh faces height 0

	fn clampRadii =
	(
		disableRefMsgs()
		params.spnInnerRadius.value = innerRadius = amin innerRadius (0.9 * outerRadius)
		params.spnHoleRadius.value = holeRadius = amin holeRadius (0.9 * (outerRadius - innerRadius - neckThickness) / 2)
		enableRefMsgs()
	)

	on buildMesh do
	(
		clampRadii()

		local count = 2 * holeCount
		local angle = 360d0 / holeCount
		local vertList = #(), faceList = #()
		local innerList = #(), outerList = #()
		local neckSegs = if neckThickness > (2 * outline) then 3 else if neckThickness > outline then 2 else if neckThickness > 0 then 1 else 0
		local segments = addSegmentsPoints angle (innerRadius + neckThickness + outline) (outerRadius - outline) \
		                                   (holeRadius + outline) holeCount &vertList

		makeSegmentFaces segments holeCount vertList.count &faceList &innerList &outerList

		if outline > 0 do
		(
			makeOutlineFaces outerRadius angle holeCount &outerList &vertList &faceList
			makeOutlineFaces (innerRadius + neckThickness) angle holeCount &innerList &vertList &faceList flip:on
		)

		local bottomNeckFaces = makeNeckFaces angle holeCount faceList.count &innerList &vertList &faceList
		local topNeckFaces = offset bottomNeckFaces faceList.count

		makeMirroredFaces thickness &vertList &faceList
		bridgeMirrored segments neckSegs innerList outerList &vertList &faceList

		setMesh mesh vertices:vertList faces:faceList
		for face in mesh.faces do setEdgeVis mesh face.index 3 false

		if neckThickness > 0 do
		(
			extrudeNeck bottomNeckFaces bottomNeckHeight outline
			extrudeNeck topNeckFaces topNeckHeight outline
		)

		if NOT smooth then for face = 1 to faceList.count do setFaceSmoothGroup mesh face 0
		else meshop.autoSmooth mesh #all threshold
	)

	tool create numPoints:4
	(
		on mousePoint click do if click == 1 do
		(
			thickness = 0
			nodeTM.translation = gridPoint
		)

		on mouseMove click do case click of
		(
			2: innerRadius = (outerRadius = (gridDist.x^2 + gridDist.y^2)^.5) / 3
			3: thickness = amax gridDist.z (2 * outline)
			4: holeRadius = (gridDist.x^2 + gridDist.y^2)^.5
		)
	)
)