plugin simpleObject TetrahedralSpline
	name:"TetraLine" 
	category:"Examples"
--	author:"Vojtech Cada"
	classID:#(0x41ce8127, 0x1033cf14)
(
	parameters main rollout:params
	(
		absolute type:#boolean ui:chxAbsolute default:on
		radius type:#worldUnits ui:spnRadius default:5
		seed type:#integer ui:spnSeed default:1
		cap type:#boolean ui:chxCap default:on
		mode type:#integer ui:rbMode default:1
		steps type:#integer ui:spnSteps default:10
		margin type:#float ui:spnMargin default:0.75
		path type:#node ui:pbPath
	)

	struct triplet (pt, tri, param, dist)

	fn isShape obj =
		canConvertTo obj SplineShape

	fn lengthSquared vec =
		dot vec vec

	fn compare p1 p2 param: maxIncrement: =
		if (p1.param - param) > maxIncrement and (p2.param - param) > maxIncrement then
			(if p1.param < p2.param then -1 else if p1.param > p2.param then 1 else 0)
		else if (p1.param - param) > maxIncrement then 1
		else if (p2.param - param) > maxIncrement then -1
		else if p1.param < p2.param and p1.param < param then 1
		else if p1.dist < p2.dist then -1
		else if p1.dist > p2.dist then 1
		else 0

	fn randomPtOnSphere radius seed =
	(
		::seed seed
		local theta = radToDeg (random 1. 0.)
		local phi = acos (2 * random 1. .0 - 1)
		radius * [sin phi * cos theta, sin phi * sin theta, cos phi]
	)

	fn raySphereIntersection center radius line =
	(
		local dir = line.pos - center
		local a = dot line.dir line.dir
		local b = dot line.dir dir
		local c = dot dir dir - radius^2
		local delta = b * b - a * c

		if delta < 0 do return undefined

		local tMin = (-b - delta^.5) / a
		local tMax = (-b + delta^.5) / a

		dataPair min:(line.pos + tMin * line.dir) max:(line.pos + tMax * line.dir)
	)

	fn trace spline &verts &faces =
	(	
		local initTM = arbAxis (pathTangent path spline 1e-6) * transMatrix (pathInterp path spline .0)
		local initPt = randomPtOnSphere radius seed * initTM
		local dir = initPt - initTM.pos
		local mult = radius * 2.^.5

		local intersect = raySphereIntersection initTM.pos radius (ray (initPt + dir * -1.5) (cross initTM.row3 (normalize dir)))
		local normal = cross (intersect.min - initPt) (intersect.max - initPt)

		local lastPt = initTM.pos + normalize normal * (if dot normal initTM.row3 > 0 then mult else -mult)
		local lastTriplet = [verts.count + 1, verts.count + 2, verts.count + 3]
		local ratio = radius / curveLength path spline
		local maxIter = 10 / ratio
		local maxIncrement = ratio / (1 - margin)
		local secondLastParam = 0.0
		local lastParam = 0.0
		local iteration = 0

		if cap do append faces [verts.count + 3, verts.count + 2, verts.count + 1]
		append (join verts (if dot normal initTM.row3 > 0 then #(initPt, intersect.min, intersect.max) else #(initPt, intersect.max, intersect.min))) lastPt

		do
		(
			local center = (verts[lastTriplet[1]] + verts[lastTriplet[2]] + verts[lastTriplet[3]]) / 3
			local ptCandidates = for i = 1 to 3 collect
			(
				local j = if i < 3 then i + 1 else 1
				local normal = normalize (cross (verts[lastTriplet[i]] - lastPt) (verts[lastTriplet[j]] - lastPt))
				local pt = center + normal * mult
				triplet pt:pt tri:[verts.count, lastTriplet[i], lastTriplet[j]] param:(nearestPathParam path spline pt) \
						dist:(lengthSquared (pt - pathInterp path spline (nearestPathParam path spline pt)))
			)
			qSort ptCandidates compare param:lastParam maxIncrement:maxIncrement
			
			lastTriplet = ptCandidates[1].tri
			join faces #(ptCandidates[2].tri, ptCandidates[3].tri)
			lastPt = ptCandidates[1].pt
			append verts lastPt
			secondLastParam = lastParam
			lastParam = ptCandidates[1].param
			iteration += 1
		)
		while (if mode == 2 then iteration < steps and iteration < maxIter else \
			iteration < maxIter and (abs (lastParam - secondLastParam) / (maxIncrement)) < 1)

		if cap do append faces lastTriplet
	)

	rollout params "Parameters" width:150
	(
		local compilerParams, compilerResults
		local getNumSplines = \
			if isKindOf getNumSplines MAXScriptFunction then getNumSplines else try
			(
				compilerParams = dotNetObject "System.CodeDom.Compiler.CompilerParameters" \
					#(getDir #maxRoot + "Autodesk.Max.dll", "System.dll")
				compilerParams.GenerateInMemory = true

				compilerResults = (dotNetObject "Microsoft.CSharp.CSharpCodeProvider").CompileAssemblyFromSource compilerParams #("
					using System; using Autodesk.Max;
					public class ShapeInfo {
						private static readonly IGlobal global = Autodesk.Max.GlobalInterface.Instance;

						public static int GetNumSplines (UIntPtr handle) {
							var node = (IINode)global.Animatable.GetAnimByHandle(handle);
							var objRef = node.ObjectRef;
							if (objRef != null) {
								var shape = node.EvalWorldState(global.COREInterface.Time, true).Obj as IShapeObject;
		 
								return (shape == null) ? 0 : shape.NumberOfCurves" + (if (maxVersion())[1]/1000 < 20 then "" else "(0)") + ";
							}
							return 0;
						} 
					}")

				for err = 0 to compilerResults.Errors.Count - 1 do print (compilerResults.Errors.Item[err].ToString())
				(compilerResults.CompiledAssembly.CreateInstance "ShapeInfo").GetNumSplines
			)
			catch (fn getNumSplines obj = return 1)

		label lblPath "Path: " align:#left offset:[0, 4]
		pickButton pbPath "None" width:100 autoDisplay:on filter:isShape align:#left offset:[51, -22]
		label lblRadius "Radius: " align:#left
		spinner spnRadius fieldWidth:65 type:#worldUnits range:[1e-4, 1e6, 5] align:#left offset:[75, -19]
		label lblMargin "Error Margin: " align:#left
		spinner spnMargin fieldWidth:65 range:[1e-3, 1, 0.25] scale:0.01 align:#left offset:[75, -19]
		label lblSeed "Seed: " align:#left
		spinner spnSeed fieldWidth:65 type:#integer range:[0, 1e9, 0] align:#left offset:[75, -19]
		label lblSpacer visible:off height:2

		group "Trace Mode"
		(
			radioButtons rbMode labels:#("Whole Spline", "Iterations: ") columns:1 align:#left
			spinner spnSteps fieldWidth:50 type:#integer range:[1, 1e9, 10] enabled:(rbMode.state == 2) align:#left offset:[85, -19]
		)
		checkBox chxAbsolute " Absolute Placement" align:#left
		checkBox chxCap " Cap Ends" align:#left

		on rbMode changed state do spnSteps.enabled = state == 2
	)

	on buildMesh do
		if isValidNode path and isShape path then
		(
			local verts = #() 
			local faces = #()
			local numCurves = try numSplines path catch params.getNumSplines (getHandleByAnim path)

			for spline = 1 to numCurves do
				trace spline &verts &faces

			if absolute then 
			(
				local owner = refs.dependentNodes this firstOnly:on
				local invTM = inverse owner.objectTransform
				verts = for v in verts collect v * invTM
			)

			setMesh mesh vertices:verts faces:faces

			for face = 1 to faces.count do
				setFaceSmoothGroup mesh face 0
		)
		else setMesh mesh vertices:#([0, radius, 0], [-radius * cos 30, -radius / 2, 0], [radius * cos 30, -radius / 2, 0]) faces:#([1,2,3])

	tool create numPoints:2
	(
		on mousePoint click do if click == 1 do
			nodeTM.translation = worldPoint

		on mouseMove click do if click == 2 do
			radius = (gridDist.x^2 + gridDist.y^2)^.5
	)
)