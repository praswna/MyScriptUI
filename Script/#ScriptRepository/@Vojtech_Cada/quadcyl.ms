macroScript quadCylinder 
            category:"Objects Primitives"
            internalCategory:"Objects Primitives" 
            tooltip:"quadCylinder"
			ButtonText:"quadCylinder"
            icon:#("standard", 2)
(
	on execute do StartObjectCreation quadCylinder
    on isChecked return (mcrUtils.IsCreating quadCylinder)
)


plugin simpleObject quadCylinder
	name:"Quad Cylinder"
	category:"Examples"
	classID:#(0x4bb55d16, 0x3c7ca1d9)
--	author:"Vojtech Cada"
(
	parameters main rollout:params
	(
		radius default:10 type:#worldUnits ui:spnRadius
		height default:20 type:#worldUnits ui:spnHeight
		heightSegs default:1 type:#integer ui:spnHeightSegs
		sides default:8 type:#integer ui:spnSides
		capLoop default:true type:#boolean ui:chxCapLoop
		sphereCap default:false type:#boolean ui:chxSphereCap
		smooth default:true type:#boolean ui:chxSmooth
	)

	rollout params "Parameters"
	(
		spinner spnRadius "Radius: " type:#worldUnits range:[1e-9, 1e9, 10]
		spinner spnHeight "Height: " type:#worldUnits range:[-1e9, 1e9, 20]
		spinner spnHeightSegs "Height Segs: " type:#integer range:[1, 1e6, 1]
		spinner spnSides "Sides: " type:#integer scale:2 range:[8, 1e6, 8]
		spinner spnNone1 visible:false enabled:false across:2; checkBox chxSphereCap "Sphere Cap"
		spinner spnNone2 visible:false enabled:false across:2; checkBox chxCapLoop "Cap Loop"
		spinner spnNone3 visible:false enabled:false across:2; checkBox chxSmooth "Smooth"

		on spnSides entered inSpin inCancel do if NOT inSpin do sides = this.roundToEven spnSides.value
	)

	local flipMeshNormals = meshOp.flipNormals

	fn roundToEven nr =
		nr - bit.and nr 1

	fn reverseArr arr count =
		for i = count to 1 by -1 collect arr[i]

	fn wrapIndex nr lower upper =
		int(mod (nr - lower) (upper - lower + 1)) + lower

	fn getNthVal n nMax valMin valMax mult:1d0 =
		(valMin * (nMax - n * mult) + valMax * n * mult) / nMax

	fn bilinearInterpolation d1 d2 d3 d4 ratioX ratioY =
		(1 - ratioX) * ((1 - ratioY) * d1 +  ratioY * d4) + \
		ratioX * ((1 - ratioY) * d2 +  ratioY * d3)

	fn slerpPts pos1 pos2 angle param =
		pos1 * sin ((1 - param) * angle) / sin angle + pos2 * sin (param * angle) / sin angle

	fn getReversedFace face =
		[face.z, face.y, face.x]

	fn addQuad pt1 pt2 pt3 pt4 &faces =
	(
		append faces [pt1, pt4, pt3]
		append faces [pt3, pt2, pt1]
	)

	fn addRow pts1 pts2 row rows count &vertList new:true =
		if row == 0 then pts1 else if row == rows then pts2
		else if NOT new then for i = vertList.count - count + 1 to vertList.count collect i
		else
		(
			local lastVert = vertList.count
			join vertList (for i = 1 to count collect getNthVal row rows vertList[pts1[i]] vertList[pts2[i]])
			for i = lastVert + 1 to lastVert + count collect i
		)

	fn addNGonPoints n radius elevation rot &vertList segments:1 clockwise:false =
	(
		local angle = 360d0 / n * (if clockwise then 1 else -1)
		local prevPos = [radius * sin rot, radius * cos rot, elevation]
		local dist = 2 * radius * sin angle / segments
		local vertCount = vertList.count

		for i = 1 to n collect
		(
			local pos = [radius * sin (i * angle + rot), radius * cos (i * angle + rot), elevation]
			local step = (pos - prevPos) / segments

			for i = 0 to segments-1 do append vertList (prevPos + i * step)
			prevPos = pos
			vertCount + i
		)
	)

	fn addHemispherePolePts radius origin sides &vertList =
	(
		local ratio = floor((sides / 2 + 1) / 2) / floor(sides / 4)
		local xPos = radius / (1 + 2 * ratio)^.5
		local yPos = ratio * xPos
	
		join vertList #(origin + [xPos, yPos, xPos], origin + [xPos, -yPos, xPos], origin + [-xPos, -yPos, xPos], origin + [-xPos, yPos, xPos])
		
		for i = vertList.count - 3 to vertList.count collect i
	)

	fn addDividingGreatCirclePts p1 p2 radius origin segments &vertList =
	(
		local row = #(p1)
		local vertCount = vertList.count
		local pos1 = normalize (vertList[p1] - origin)
		local pos2 = normalize (vertList[p2] - origin)
		local angle = acos (dot pos1 pos2)

		for i = 1d0 to segments - 1 do
		(
			append vertList (origin + radius * slerpPts pos1 pos2 angle (i / segments))
			append row (vertCount + int i)
		)
		append row p2
	)

	fn makeQuadStrip pts1 pts2 count &faceList closed:false =
	(
		if closed do count -= 1
		for offset = 1 to count do
			addQuad pts1[offset] pts1[offset + 1] pts2[offset + 1] pts2[offset] &faceList

		if closed do addQuad pts1[count + 1] pts1[1] pts2[1] pts2[count + 1] &faceList
	)

	fn makeMultiStrip pts1 pts2 count loops &faceList &vertList closed:false =
		for row = 1 to loops do
			makeQuadStrip (addRow pts1 pts2 (row - 1) loops pts1.count &vertList new:false) \
			              (addRow pts1 pts2 row loops pts1.count &vertList) \
			              count &faceList closed:closed

	fn makeQuadFill rowFirst columnFirst rowLast columnLast &vertList &faceList =
	(
		local corner1 = vertList[rowFirst[1]]
		local corner2 = vertList[columnFirst[1]]
		local corner3 = vertList[rowLast[1]]
		local corner4 = vertList[columnLast[1]]
		local center = (corner1 + corner2 + corner3 + corner4) / 4

		local columns = rowFirst.count
		local rows = columnFirst.count
		local startIndex = vertList.count
		local prevColumn = #(rowFirst[1]) + (for i = rows to 1 by -1 collect columnLast[i])

		for column = 2 to columns do
		(
			for row = 2 to rows do
			(
				local p1 = vertList[rowFirst[column]]
				local p2 = vertList[columnFirst[row]]
				local p3 = vertList[rowLast[columns + 2 - column]]
				local p4 = vertList[columnLast[rows + 2 - row]]

				local pos = (p1 + p2 + p3 + p4) / 2 - center

				append vertList (pos - ((pos - p1) * (rows + 1 - row) + (pos - p3) * (row - 1)) / rows - \
				                 ((pos - p2) * (column - 1) + (pos - p4) * (columns + 1 - column)) / columns + \
				                 bilinearInterpolation (pos - corner1) (pos - corner2) (pos - corner3) (pos - corner4) \
				                                       (getNthVal (column - 1) columns 0 1) (getNthVal (row - 1) rows 0 1))
			)

			local nextColumn = #(rowFirst[column]) + (for i = startIndex + 1 to startIndex + rows - 1 collect i) + #(rowLast[columns + 2 - column])

			makeQuadStrip prevColumn nextColumn rows &faceList
			prevColumn = nextColumn
			startIndex += rows - 1
		)

		makeQuadStrip prevColumn (columnFirst + #(rowLast[1])) rows &faceList
	)

	fn makeBorderFill pts &vertList &faceList =
	(
		local count = pts.count
		local rowCount = (count / 2 + 1) / 2
		local columnCount = count / 4
		local offset = count / 8

		local side1 = for i = 1 to rowCount collect pts[i + offset]
		local side2 = for i = rowCount + 1 to rowCount + columnCount collect pts[i + offset]
		local side3 = for i = rowCount + columnCount + 1 to 2 * rowCount + columnCount collect pts[i + offset]
		local side4 = for i = 2 * rowCount + columnCount + 1 to count collect pts[wrapIndex (i + offset) 1 count]

		makeQuadFill side1 side2 side3 side4 &vertList &faceList
	)

	fn makeSpherePatch radius origin rowFirst rowLast rowCount columnCount &vertList &faceList &columnFirst &columnLast closed:false =
	(
		columnFirst = addDividingGreatCirclePts rowFirst[1] rowLast[1] radius origin columnCount &vertList
		local columnPrev = deepCopy columnFirst
		
		for i = 2 to rowCount do
		(
			local column = addDividingGreatCirclePts rowFirst[i] rowLast[i] radius origin columnCount &vertList
			makeQuadStrip columnPrev column columnCount &faceList
			
			columnPrev = column
		)
		columnLast = columnPrev
	
		if closed do makeQuadStrip columnLast columnFirst columnCount &faceList
	)

	fn makeHemisphereCap pts polePts sides radius origin &vertList &faceList =
	(
		local rowCount = (sides / 2 + 1) / 2
		local columnCount = sides / 4

		local rowFirst = addDividingGreatCirclePts polePts[1] polePts[2] radius origin rowCount &vertList
		local rowLast = addDividingGreatCirclePts polePts[4] polePts[3] radius origin rowCount &vertList
		local columnFirst = #(), columnLast = #()

		makeSpherePatch radius origin rowLast rowFirst (rowCount + 1) columnCount &vertList &faceList &columnFirst &columnLast
	
		local indexOffset = sides / 8
		local borderLoop = for i = 1 to sides collect pts[wrapIndex (i + indexOffset) 1 sides]
		local capLoop = makeUniqueArray (rowFirst + reverseArr columnLast (columnCount + 1) + reverseArr rowLast (rowCount + 1) + columnFirst)
	
		makeSpherePatch radius origin capLoop borderLoop sides ((columnCount + 1) / 2) &vertList &faceList &columnFirst &columnLast closed:true
	)

	fn copyAndFlip elevation &vertList &faceList &flatFaceCount =
	(
		local basePointCount = vertList.count
		join vertList (for vert in vertList collect Point3 vert.x vert.y elevation)
		join faceList (for face in faceList collect basePointCount + getReversedFace face)
		flatFaceCount *= 2
		#{basePointCount + 1 .. basePointCount + sides} as array
	)

	fn smoothFaces obj flatFaceCount faceCount =
	(
		for face = 1 to flatFaceCount do setFaceSmoothGroup obj face 1
		for face = flatFaceCount + 1 to faceCount do setFaceSmoothGroup obj face 2
	)

	fn getInnerSize radius =
		radius - 2 * pi * radius * cos (360d0 / (sides - 1)) / sides

	on buildMesh do
	(
		local vertList = #()
		local faceList = #()

		local rot = if mod sides 8 > 2 then 180d0 / sides else 0
		local bottomLoop = addNGonPoints sides radius 0 rot &vertList clockwise:true
		local innerLoop = if capLoop then addNGonPoints sides (getInnerSize radius) 0 rot &vertList clockwise:true else bottomLoop

		if capLoop do makeQuadStrip innerLoop bottomLoop sides &faceList closed:true
		makeBorderFill innerLoop &vertList &faceList
		local flatFaceCount = faceList.count
		local bottomVertCount = vertList.count
		
		local topLoop = if NOT sphereCap then copyAndFlip height &vertList &faceList &flatFaceCount
		                else addNGonPoints sides radius height rot &vertList clockwise:true

		if sphereCap do makeHemisphereCap topLoop (addHemispherePolePts radius (height * z_axis) sides &vertList) \
		                                  sides radius (height * z_axis) &vertList &faceList

		makeMultiStrip bottomLoop topLoop sides heightSegs &faceList &vertList closed:true

		setMesh mesh vertices:vertList faces:faceList

		for face in mesh.faces do setEdgeVis mesh face.index 3 false
		if height < 0 do flipMeshNormals mesh #all

		if NOT smooth then for face = 1 to faceList.count do setFaceSmoothGroup mesh face 0
		else smoothFaces mesh flatFaceCount faceList.count
	)

	tool create numPoints:3
	(
		on mousePoint click do if click == 1 do
		(
			nodeTM.translation = gridPoint
			height = 0
		)

		on mouseMove click do case click of
		(
			2: radius = (gridDist.x^2 + gridDist.y^2)^.5
			3: height = gridDist.z
		)
	)
)