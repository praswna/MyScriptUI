plugin simpleObject patchMesh
	name:"Patch Mesh"
	classID:#(0x73769322, 0x2ed7a07c)
	category:"Examples"
	usePBValidity:on
--	author:"Vojtech Cada"
(
	parameters main rollout:params
	(
		p1 type:#node useNodeTmValidity:on
		p2 type:#node useNodeTmValidity:on
		p3 type:#node useNodeTmValidity:on
		p4 type:#node useNodeTmValidity:on

		t1_2 type:#node useNodeTmValidity:on
		t2_1 type:#node useNodeTmValidity:on
		t2_3 type:#node useNodeTmValidity:on
		t3_2 type:#node useNodeTmValidity:on
		t3_4 type:#node useNodeTmValidity:on
		t4_3 type:#node useNodeTmValidity:on
		t4_1 type:#node useNodeTmValidity:on
		t1_4 type:#node useNodeTmValidity:on

		widthSegs ui:spnWidthSegs default:8 type:#integer
		lengthSegs ui:spnLengthSegs default:8 type:#integer

		smooth default:1 type:#integer ui:chxSmooth animatable:false
	)

	rollout params "Parameters"
	(
		spinner spnWidthSegs "Width Segs: " range:[2, 1e4, 8] type:#integer
		spinner spnLengthSegs "Length Segs: " range:[2, 1e4, 8] type:#integer

		checkBox chxSmooth "Smooth"
	)

	fn wrapFourString nr = (if nr <= 4 then nr else 1) as string

	fn getNthVal n nMax valMin valMax =
		(valMin * (nMax - n) + valMax * n) / nMax

	fn createHelpers node = with redraw off
	(
		local obj = createInstance Point size:1 box:on cross:off

		local tangents = for i = 1 to 4 collect
		(
			local iPlusOne = wrapFourString (i + 1)
			local corner = in node Point prefix:"Corner" wirecolor:green showLinks:on
			setTransformLockFlags corner #{4..9}

			setProperty this ("p" + i as string) corner
			setProperty this ("t" + i as string + "_" + iPlusOne) (in corner Point prefix:"Handle" wirecolor:green showLinks:on)
			setProperty this ("t" + iPlusOne + "_" +  i as string) (Point prefix:"Handle" wirecolor:green showLinks:on)
		)

		for i = 1 to 4 do tangents[i].parent = getProperty this ("p" + wrapFourString (i + 1))
	)

	fn moveHelpers size nodeTM corner:[-1,-1, 0] switch:[-1, 1, 0] = for i = 1 to 4 do
	(
		local iPlusOne = wrapFourString (i + 1)
		local cornerPos = (corner *= switch *= -1) * size * nodeTM
		local cornerVec = (corner * -switch) * size * nodeTM - cornerPos

		disableRefMsgs()
		(getProperty this ("p" + i as string)).pos = cornerPos
		(getProperty this ("t" + i as string + "_" + iPlusOne)).pos = cornerPos + 0.25 * cornerVec
		(getProperty this ("t" + iPlusOne + "_" +  i as string)).pos = cornerPos + 0.75 * cornerVec
		enableRefMsgs()
	)

	fn hermite p1 t1 p2 t2 s =
	(
		local s2 = s^2, s3 = s^3

		(2.0 * s3 - 3.0 * s2 + 1.0) * p1 +  (-2.0 * s3 + 3.0 * s2) * p2 + \
		(s3 - 2.0 * s2 + s) * t1 + (s3 - s2) * t2
	)

	fn getCurvePts startPos startTangent endPos endTangent samples ends:on =
		if ends then for sample = 0 to samples collect
			hermite startPos startTangent endPos endTangent (sample / samples)
		else for sample = 1 to samples - 1 collect
			hermite startPos startTangent endPos endTangent (sample / samples)

	fn addQuad pt1 pt2 pt3 pt4 &faces =
	(
		append faces [pt1, pt4, pt3]
		append faces [pt3, pt2, pt1]
	)

	fn makeQuadStrip offset count &faceList =
		for margin = 1 to count do
			addQuad (offset + margin) (offset + margin + 1) (offset + count + margin + 2) (offset + count + margin + 1) &faceList

	fn makePatch rows columns &vertList &faceList =
	(
		local corner1 = p1.posInParent
		local corner2 = p2.posInParent
		local corner3 = p3.posInParent
		local corner4 = p4.posInParent

		local rowFirst = getCurvePts corner1 (2 * t1_2.posInParent) corner2 (2 * -t2_1.posInParent) (columns as double)
		local rowLast = getCurvePts corner4 (2 * t4_3.posInParent) corner3 (2 * -t3_4.posInParent) (columns as double)
		local columnFirst = getCurvePts corner1 (2 * t1_4.posInParent) corner4 (2 * -t4_1.posInParent) (rows as double) ends:off
		local columnLast = getCurvePts corner2 (2 * t2_3.posInParent) corner3 (2 * -t3_2.posInParent) (rows as double) ends:off

		join vertList rowFirst

		for row = 1 to rows - 1 do
		(
			local first = columnFirst[row]
			local last = columnLast[row]

			append vertList first

			for column = 2 to columns do
				append vertList (getNthVal (row - 1) rows rowFirst[column] rowLast[column] + getNthVal (column - 1) columns first last - \
				                 getNthVal (row - 1) rows (getNthVal (column - 1) columns corner1 corner2) \
				                                          (getNthVal (column - 1) columns corner4 corner3))

			append vertList last

			makeQuadStrip ((columns + 1) * (row - 1)) columns &faceList
		)
		join vertList rowLast

		makeQuadStrip ((columns + 1) * (rows - 1)) columns &faceList
	)

	fn isValidHierarchy valid:true props:(getPropNames this) =
	(
		for prop in props where matchPattern prop pattern:"p?" OR \
		                        matchPattern prop pattern:"t*" \
		                  while valid do valid = isValidNode (getProperty this prop)
		return valid
	)

	on buildMesh do 
		if isValidHierarchy() then
		(
			local vertList = #()
			local faceList = #()

			makePatch widthSegs lengthSegs &vertList &faceList
			setMesh mesh vertices:vertList faces:faceList

			for face in mesh.faces do
			(
				setEdgeVis mesh face.index 3 false
				setFaceSmoothGroup mesh face.index smooth
			)
		)
		else setMesh mesh vertices:#([-3,-3,0],[3,-3,0],[0,2,0]) faces:#([1,2,3])

	tool create numPoints:2
	(
		on mousePoint click do if click == 1 do
		(
			nodeTM.translation = gridPoint
			createHelpers (refs.dependentNodes this firstOnly:on)
		)

		on mouseMove click do if click == 2 do
			moveHelpers [abs gridDist.x, abs gridDist.y, 0] nodeTM
	)
)
