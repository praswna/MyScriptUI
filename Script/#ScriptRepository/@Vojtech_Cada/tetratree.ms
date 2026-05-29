plugin simpleObject TetraTree
	name:"TetraTree" 
	category:"Examples"
--	author:"Vojtech Cada"
	classID:#(0x30032ddc, 0xfa10cd4)
(
	parameters main rollout:params
	(
		radius type:#worldUnits ui:spnBaseRadius default:5
		variation type:#angle ui:spnVariation default:0.1
		growthFactor type:#float ui:spnGrowthFactor default:0.75
		stretchFactor type:#float ui:spnStretchFactor default:3.0
		spreadAngle type:#angle ui:spnSpreadAngle default:60
		forkFrequency type:#float ui:spnForkFrequency default:0.2
		maxIter type:#integer ui:spnMaxIter default:2500
		depth type:#integer ui:spnDepth default:15
		traceSeed type:#integer ui:spnTraceSeed default:0
		treeSeed type:#integer ui:spnTreeSeed default:0
		
		useWeight type:#boolean ui:chxUseWeight default:off
	)

	local iterCount, mult, growMult
	local verts, weights, faces
	local meshWrapper, meshSet

	struct tetra
	(
		baseTri, normal, apexPos, apexIdx = verts.count + 1, 
		scale, param, dist, available = #{1..3},

		fn getNormal tri =
			normalize (cross (tri[2] - tri[1]) (tri[3] - tri[1])),

		fn getSideTetra dir =
		(
			local dirs = for i = 1 to 3 collect
				getNormal #(apexPos, verts[baseTri[i]], verts[baseTri[mod i 3 + 1]])

			local index = 1
			if dot dir dirs[1] < dot dir dirs[1] do index = 2
			if dot dir dirs[2] < dot dir dirs[3] do index = 3
			available[index] = off

			local scale = length dir
			local sideTetra = tetra normal:dirs[index] scale:scale baseTri:[apexIdx, baseTri[index], baseTri[mod index 3 + 1]]
			append verts sideTetra.apexPos
			append weights scale
			sideTetra
		),

		on create do
		(
			local center = (verts[baseTri[1]] + verts[baseTri[2]] + verts[baseTri[3]]) / 3
			if normal == undefined do normal = getNormal #(verts[baseTri[1]], verts[baseTri[2]], verts[baseTri[3]])
			apexPos = center + normal * mult * scale
		)
	)

	fn lengthSquared vec =
		dot vec vec

	fn randomRange size =
		random -size size

	fn randomAngle range =
		eulerAngles (randomRange range.x) (randomRange range.y) (randomRange range.z)

	fn getPointLineDist line pos =
		length (cross line.dir (pos - line.pos))

	fn compare p1 p2 =
		if p1.param < 0 and p2.param >= 0 then 1
		else if p1.param >= 0 and p2.param < 0 then -1
		else if p1.dist < p2.dist then -1
		else if p1.dist > p2.dist then 1
		else 0

	fn initMeshWrapper = if (maxVersion())[1] / 1000 >= 20 do 
		meshWrapper = (dotNetClass "Autodesk.Max.MaxPlus.Mesh")._CreateWrapper undefined

	fn buildSegment lastTetra stepSize dir TM param:0 =
	(
		while param < 1d0 and (iterCount += 1) <= maxIter do
		(
			local sideTetras = for i in lastTetra.available collect
			(
				local tetra = this.tetra scale:TM.scale.x baseTri:[lastTetra.apexIdx, lastTetra.baseTri[i], lastTetra.baseTri[mod i 3 + 1]]
				tetra.dist = getPointLineDist (ray TM.pos tetra.normal) tetra.apexPos
				tetra.param = dot dir (tetra.normal) / stretchFactor
				tetra
			)
			qSort sideTetras compare
			
			lastTetra = sideTetras[1]
			param += amax lastTetra.param 0.

			append verts lastTetra.apexPos
			append weights TM.scale.x
			for i = 2 to sideTetras.count do append faces sideTetras[i].baseTri
			iterCount += 1
		)
		return lastTetra
	)

	fn makeTree minDepth maxDepth lastTetra stepSize startTM:(matrix3 1) rotTM:(matrix3 1) =
	(
		local TM = copy startTM

		for currDepth = minDepth to maxDepth while (iterCount += 1) <= maxIter do
		(
			local segmentTM = TM * transMatrix -startTM.pos * rotTM * transMatrix startTM.pos
			lastTetra = buildSegment lastTetra (stepSize * segmentTM.scale.x) (segmentTM.row3 / segmentTM.scale) segmentTM

			TM = scaleMatrix (TM.scale * growMult) * \
			     transMatrix (mult * stretchFactor * z_axis * TM - TM.pos) * \
			     randomAngle (90 * variation * [1, 1, 1]) as matrix3 * \
			     transMatrix TM.pos

			if random .0 1. <= forkFrequency do
			(
				local rot = randomAngle [spreadAngle, spreadAngle, 180] as matrix3
				makeTree currDepth maxDepth (lastTetra.getSideTetra (segmentTM * rot).row3) (stepSize * growMult) startTM:segmentTM rotTM:rot
			)
		)
		for i in lastTetra.available do
			append faces [lastTetra.apexIdx, lastTetra.baseTri[i], lastTetra.baseTri[mod i 3 + 1]]
	)

	fn setWeightSel mesh =
	(
		local minWeight = amin weights
		local remap = execute ("fn remap val = (val - " + minWeight as string + ") / (1d0 - " + minWeight as string + ")\n")

		meshop.supportVSelectWeights mesh

		for vert = 1 to verts.count do
			meshop.setVSelectWeight mesh vert (remap weights[vert])
		
		if meshWrapper != undefined do
		(
			meshWrapper._SetValue mesh
			meshWrapper.SetSelLevel 2
			meshWrapper._SetValue undefined
		)
	)

	rollout params "Parameters" width:150
	(
		label lblBaseRadius "Base Radius: " align:#left
		spinner spnBaseRadius fieldWidth:50 type:#worldUnits range:[1e-4, 1e6, 5] align:#left offset:[95, -19]
		checkBox chxUseWeight " Use Selection Weight"

		group ""
		(
			
			label lblGrowthFactor "Growth Factor: " align:#left offset:[3, 0]
			spinner spnGrowthFactor fieldWidth:50 type:#float scale:1e-2 range:[0, 1, 0.95] align:#left offset:[95, -19]
			label lblStretchFactor "Stretch Factor: " align:#left offset:[3, 0]
			spinner spnStretchFactor fieldWidth:50 type:#float range:[1, 1e3, 3] align:#left offset:[95, -19]
			label lblSpreadAngle "Spread Limit: " align:#left offset:[3, 0]
			spinner spnSpreadAngle fieldWidth:50 range:[0, 180, 60] align:#left offset:[95, -19]
			label lblForkFrequency "Fork Frequency: " align:#left offset:[3, 0]
			spinner spnForkFrequency fieldWidth:50 type:#float scale:1e-3 range:[0, 1, 0.275] align:#left offset:[95, -19]
			label lblVariation "Variation: " align:#left offset:[3, 0]
			spinner spnVariation fieldWidth:50 type:#float scale:1e-2 range:[0, 1, 0.1] align:#left offset:[95, -19]
			label lblDepth "Depth: " align:#left offset:[3, 0]
			spinner spnDepth fieldWidth:50 type:#integer range:[0, 1e9, 2500] align:#left offset:[95, -19]
		)

		group ""
		(
			label lblMaxIter "Iteration Limit: " align:#left offset:[3, 0]
			spinner spnMaxIter fieldWidth:50 type:#integer range:[0, 1e9, 2500] align:#left offset:[95, -19]
			label lblTraceSeed "Trace Seed: " align:#left offset:[3, 0]
			spinner spnTraceSeed fieldWidth:50 type:#integer range:[0, 1e9, 0] align:#left offset:[95, -19]			
			label lblTreeSeed "Tree Seed: " align:#left offset:[3, 0]
			spinner spnTreeSeed fieldWidth:50 type:#integer range:[0, 1e9, 0] align:#left offset:[95, -19]
		)
	)

	on create do initMeshWrapper()
	on load do initMeshWrapper()
	
	on buildMesh do
	(
		iterCount = 0
		mult = radius * 2.^.5
		growMult = log10 (growthFactor * 100) / 2

		seed traceSeed
		local baseVerts = #([0, radius, 0], [-radius * cos 30, -radius / 2, 0], [radius * cos 30, -radius / 2, 0])
		local startTM = arbAxis [random .0 1, random .0 1, random .0 1]

		faces = #()
		weights = #(1, 1, 1, 1)
		verts = for v in baseVerts collect v * startTM

		local firstTetra = tetra baseTri:[1, 2, 3] scale:1
		append verts firstTetra.apexPos

		seed treeSeed
		makeTree 0 depth firstTetra mult
		setMesh mesh vertices:verts faces:faces

		for face = 1 to faces.count do
			setFaceSmoothGroup mesh face 0

		if useWeight do setWeightSel mesh
	)

	tool create numPoints:2
	(
		on mousePoint click do if click == 1 do
			nodeTM.translation = worldPoint

		on mouseMove click do if click == 2 do
			radius = (gridDist.x^2 + gridDist.y^2)^.5 / 5
	)
)