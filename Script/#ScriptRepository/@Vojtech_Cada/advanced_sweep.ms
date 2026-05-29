(
	struct advancedSweepDef
	(
		private
		iGlobal = (dotNetClass "Autodesk.Max.GlobalInterface").Instance,
		validity = iGlobal.Interval.Create(),
		WM_LBUTTONDOWN = 0x0201,
		WM_LBUTTONUP = 0x0202,

		public
		getNumSplines,
		getPolyLineLength,
		getPolyLinePoints,
		swapReference,

		fn sendClick hwnd =
		(
			windows.sendMessage hwnd WM_LBUTTONDOWN 0 0
			windows.sendMessage hwnd WM_LBUTTONUP 0 0
		),

		fn sendClickToCurveCtl dialog =
			sendClick (for ctrl in dialog.controls where isKindOf ctrl MAXCurveCtl do exit with ctrl.hwnd[1]),

		fn getGetter curve =
			(iGlobal.Animatable.GetAnimByHandle (getHandleByAnim curve)).getValue,

		fn getCurveValue getter param =
			getter currentTime.ticks param validity true,

		fn setControlCurve cc curve =
			swapReference (getHandleByAnim cc.curves[1][1].parent) (getHandleByAnim curve),

		fn createCurve =
		(
			local REF_MAKER_CLASS_ID = (dotNetClass "Autodesk.Max.SClass_ID").RefMaker
			local CURVE_CONTROL_CLASS_ID = iGlobal.Class_ID.Create 0x14585773 0x483a7dcf

			local curveCtrl = iGlobal.COREInterface.CreateInstance REF_MAKER_CLASS_ID CURVE_CONTROL_CLASS_ID
			curveCtrl.SetNumCurves 1 false

			getAnimByHandle ((iGlobal.Animatable.GetHandleByAnim (curveCtrl.GetControlCurve 0) asDotNetObject:on).ToUint64())
		),

		fn updateKeys keyCtrl curve =
		(
			local ctrls = refs.dependsOn (this.getCurveItem #scale)
			local done = #()

			deleteKeys keyCtrl #allKeys
			
			for ctrl in ctrls do
				for key in ctrl.keys where findItem done (int key.time) == 0 do
				(
					appendKey keyCtrl key
					append done (int key.time)
				)
		),

		on create do
		(
			local max2016 = (maxVersion())[1]/1000 < 19
			local compilerParams = dotNetObject "System.CodeDom.Compiler.CompilerParameters" #(
				getDir #maxRoot + "Autodesk.Max.dll",
				getDir #maxRoot + "MaxPlusDotNet.dll",
				getDir #maxRoot + "\bin\assemblies\Autodesk.Max.Wrappers.dll")
			compilerParams.GenerateInMemory = true

			local compilerResults = (dotNetObject "Microsoft.CSharp.CSharpCodeProvider").CompileAssemblyFromSource compilerParams #(
				"using System;
				using Autodesk.Max;
				using Autodesk.Max.Wrappers;
				using System.Collections.Generic;
				using Constants = Autodesk.Max.MaxPlus.Constants;
				using PartIds = Autodesk.Max.MaxPlus.ReferenceMessagePartIds;

				public static class Const {
					public static readonly IGlobal Global = Autodesk.Max.GlobalInterface.Instance;
					public static IInterval FOREVER = Global.Interval.Create();

					static Const() {
						FOREVER.SetInfinite();
					}
				}

				public class ExtensionFunctions {
					public static void swapReference(System.UIntPtr sourceHandle, System.UIntPtr targetHandle) {
						IReferenceTarget sourceRef = (IReferenceTarget)Const.Global.Animatable.GetAnimByHandle(sourceHandle);
						IReferenceTarget targetRef = (IReferenceTarget)Const.Global.Animatable.GetAnimByHandle(targetHandle);
						swapReference(sourceRef, targetRef);
					}

					public static void swapReference(IReferenceTarget sourceRef, IReferenceTarget targetRef) {
						sourceRef.NotifyDependents" + (if max2016 then "_" else "") + "(Const.FOREVER, UIntPtr.Zero, RefMessage.PrenotifyPaste, (SClass_ID)Constants.NotifyAll, true, null" + (if max2016 then "" else ", NotifyDependentsOption.DisallowOptimizations") + ");

						IReferenceMaker maker;
						IDependentIterator di = Const.Global.DependentIterator.Create(sourceRef);

						while ((maker = di.Next) != null) {
							if (maker.SuperClassID != SClass_ID.MaxscriptWrapper) {
								int i = maker.FindRef(sourceRef);
								if (i >= 0 && maker.CanTransferReference(i))
									maker.ReplaceReference(i, targetRef, true);
							}
						}

						targetRef.NotifyDependents" + (if max2016 then "_" else "") + "(Const.FOREVER, (UIntPtr)PartIds.PartAll, RefMessage.Change, (SClass_ID)Constants.NotifyAll, true, null" + (if max2016 then "" else ", NotifyDependentsOption.DisallowOptimizations") + ");
						targetRef.NotifyDependents" + (if max2016 then "_" else "") + "(Const.FOREVER, UIntPtr.Zero, RefMessage.SubanimStructureChanged, (SClass_ID)Constants.NotifyAll, true, null" + (if max2016 then "" else ", NotifyDependentsOption.DisallowOptimizations") + ");
					}
				}

				public class ShapeActions {
					public static readonly IClass_ID spline3DClassID = Const.Global.Class_ID.Create((uint)BuiltInClassIDA.SPLINE3D_CLASS_ID, 0);
					public static readonly IClass_ID splineShapeClassID = Const.Global.Class_ID.Create((uint)BuiltInClassIDA.SPLINESHAPE_CLASS_ID, 0);
					public static readonly IClass_ID linearShapeClassID = Const.Global.Class_ID.Create((uint)BuiltInClassIDA.LINEARSHAPE_CLASS_ID, 0);

					public static ILinearShape GetLinearShape() {
						return (ILinearShape)Const.Global.COREInterface14.CreateInstance(SClass_ID.Shape, linearShapeClassID);
					}

					public static ISplineShape GetSplineShape() {
						return (ISplineShape)Const.Global.COREInterface14.CreateInstance(SClass_ID.Shape, splineShapeClassID);
					}
					
					public static IBezierShape GetBezierShapeFromObject(System.UIntPtr animHandle, int time) {
						IShapeObject obj = (IShapeObject)Const.Global.Animatable.GetAnimByHandle(animHandle);
						return GetBezierShapeFromShape(obj, time);
					}

					public static IBezierShape GetBezierShapeFromNode(System.UIntPtr animHandle, int time) {
						IINode node = (IINode)Const.Global.Animatable.GetAnimByHandle(animHandle);
						var obj = node.EvalWorldState(time, true).Obj;
						return GetBezierShapeFromShape(obj, time);
					}

					public static IBezierShape GetBezierShapeFromShape(Autodesk.Max.IObject shape, int time) {
						if (shape.CanConvertToType(spline3DClassID) > 0) {
							IShapeObject spObject = (IShapeObject)shape;
							IBezierShape bezShape = (GetSplineShape()).Shape;
							spObject.MakeBezier(time, bezShape);
							return bezShape;
						}
						else if (shape.CanConvertToType(splineShapeClassID) > 0) {
							ISplineShape spShape = (ISplineShape)shape.ConvertToType(time, splineShapeClassID);
							return (IBezierShape)spShape.Shape;
						}
						else return null;
					}

					public static IPolyShape GetPolyShape(System.UIntPtr animHandle, int time, bool isNode) {
						IBezierShape bezShape = isNode
							? GetBezierShapeFromNode(animHandle, time)
							: GetBezierShapeFromObject(animHandle, time);
						IPolyShape polyShape = (GetLinearShape()).Shape;
						bezShape.MakePolyShape(polyShape, Constants.PshapeBuiltinSteps, bezShape.Optimize);
						return polyShape;
					}

					public static int GetNumSplines(System.UIntPtr animHandle, int time, bool isNode) {
						IBezierShape bezShape = isNode
							? GetBezierShapeFromNode(animHandle, time)
							: GetBezierShapeFromObject(animHandle, time);
						return bezShape.SplineCount;
					}

					public static Single GetPolyLineLength(System.UIntPtr animHandle, int time, int index, bool isNode) {
						IPolyLine pLine = (GetPolyShape(animHandle, time, isNode)).Lines[index];
						return pLine.CurveLength;
					}

					public static Single[] GetPolyLinePoints(System.UIntPtr animHandle, int time, int index, bool isNode) {
						IPolyLine pLine = (GetPolyShape(animHandle, time, isNode)).Lines[index];
						IList<Single> pointList = new List<Single>();
						Single[] points = new Single[3 * pLine.Pts.Count];

						foreach (IPolyPt pt in pLine.Pts) {
							pointList.Add(pt.P.X);
							pointList.Add(pt.P.Y);
							pointList.Add(pt.P.Z);
						}
						pointList.CopyTo(points, 0);

						return points;
					}
				}"
			)

			for err = 0 to compilerResults.errors.count - 1 do print (compilerResults.errors.item[err].ToString())

			local shapeActions = compilerResults.CompiledAssembly.CreateInstance "ShapeActions"
			getNumSplines = shapeActions.GetNumSplines
			getPolyLineLength = shapeActions.GetPolyLineLength
			getPolyLinePoints = shapeActions.GetPolyLinePoints
			local extensionFns = compilerResults.CompiledAssembly.CreateInstance "ExtensionFunctions"
			swapReference = extensionFns.swapReference
		)
	)
	::advancedSweepFns = advancedSweepDef()
	OK
)

plugin simpleMeshMod advancedSweep
	name:"Advanced Sweep"
	classID:#(0xd8cd64, 0x24888459)
(
	local owningHandle
	local rotationGetter, scaleGetter, shapeAnimGetter
	local getRotationValue, getScaleValue, getShapeAnimFrame
	local flipMeshNormals = meshOp.flipNormals

	parameters main rollout:params
	(
		curves type:#maxObject
		profile type:#node ui:pbtPickProfile
		radius type:#float default:10 ui:spnRadius
		sectionType type:#integer default:1 animatable:false
		flipNormals type:#boolean default:false ui:chxFlipNormals animatable:false
		controllerKeys type:#point3 invisibleInTV:true
		_just_beta_stuff_to_force_change_on_time_change type:#float
	)

	parameters shapeSpecs rollout:interpolation 
	(
		steps type:#integer default:8 ui:spnSteps animatable:false
		optimize type:#boolean default:true ui:chxOptimize animatable:false
	)
	
	parameters shapeAnim rollout:shapeAnimParams
	(
		useShapeAnim type:#boolean default:false ui:chxUseShapeAnim animatable:false
	)

	local curveEdit = rollout curveEdit "Edit Curve" width:500 height:300
	(
		local ccHwnd, cpHwnd
		local forceUpdate = forceUpdate
		local curve = curve
		local type = type

		fn show type = if NOT curveEdit.inDialog do 
		(
			curveEdit.curve = this.getCurveItem type
			curveEdit.forceUpdate = this.forceUpdate
			curveEdit.type = type
			removeRollout (this.getRollout type)
			createDialog curveEdit style:#(#style_titlebar, #style_border, #style_sysmenu, #style_resizing)
		)

		curveControl cc numCurves:1 width:482 height:280 align:#left offset:[-4, 2] \
			x_range:[0, 1] y_range:[-1e3, 1e3] commandMode:#move_xy rcmFlags:#(#delete, #corner, #bezier)

		on curveEdit open do
		(
			deleteAllChangeHandlers id:#sweepGeneric

			advancedSweepFns.setControlCurve cc curve
			ccHwnd = cc.hwnd[1]
			cpHwnd = for ctrl in windows.getChildrenHWND ccHwnd where ctrl[4] == "DefPopUp" do exit with ctrl[1]

			advancedSweepFns.sendClick ccHwnd
			zoom cc #all

			when topology (refs.dependents cc.curves[1])[1] changes id:#sweepGeneric do this.forceUpdate()
		)

		on curveEdit resized size do
		(
			windows.setWindowPos ccHwnd 9 7 (size.x - 18) (size.y - 13) true
			windows.setWindowPos cpHwnd 0 0 (size.x - 18) (size.y - 13) true
		)
		
		on cc ptChanged curveIndex val do if not loading do this.forceUpdate()
		on cc tangentChanged curveIndex val type do if not loading do this.forceUpdate()
		on cc deleted curveIndex val do this.forceUpdate()
		on cc reset curveIndex do this.forceUpdate()
		
		on curveEdit close do
		(
			deleteAllChangeHandlers id:#sweepGeneric
			cc.numCurves = 0
			if (modPanel.getCurrentObject()) == this do addRollout (this.getRollout type)
		)
	)

	rollout params "Parameters"
	(
		fn filterShapes obj = isKindOf obj Shape

		radioButtons rbBuiltIn labels:#("Use Built-In Section")
		spinner spnRadius "Radius: " type:#worldUnits range:[1e-9, 1e9, 10] align:#left
		radioButtons rbCustom labels:#("Use Custom Section:")
		pickButton pbtPickProfile "Pick" width:95 filter:filterShapes autoDisplay:true align:#left offset:[0, -3] across:2
		checkBox chxFlipNormals "Flip" align:#right

		on params open do
			if sectionType == 2 then rbCustom.changed 1 else rbBuiltIn.changed 1 

		on rbBuiltIn changed state do
			if state == 1 do (rbCustom.state = 0; sectionType = 1)

		on rbCustom changed state do
			if state == 1 do (rbBuiltIn.state = 0; sectionType = 2)
	)

	rollout interpolation "Interpolation"
	(
		spinner spnSteps "Steps: " type:#integer fieldWidth:30 range:[0,1e9,12] across:2
		checkBox chxOptimize "Optimize" align:#right
	)

	rollout rotationParams "Rotation Curve"
	(
		curveControl ccRotation numCurves:1 width:150 height:100 pos:[5, 7] \
			x_range:[0, 1] y_range:[-1e3, 1e3] scrollValues:[2, 5] zoomValues:[142, 40] \
			rcmFlags:#(#move_xy, #move_x, #move_y, #corner, #bezier, #delete) \
			uiFlags:#(#constrainY, #noFilterButtons)

		button btnZoomRotationCurve "Zoom Ext." width:70 across:2 offset:[-5, 0]
		button btnEditRotationCurve "Edit Curve..." width:70 offset:[5, 0]

		on rotationParams open do
		(
			deleteAllChangeHandlers id:#sweepRotation
			advancedSweepFns.setControlCurve ccRotation (this.getCurveItem #rotation)
			this.zoomCurveVertical ccRotation

			when topology (refs.dependents ccRotation.curves[1])[1] changes id:#sweepRotation do this.forceUpdate()
		)

		on ccRotation ptChanged curveIndex val do if not loading do this.forceUpdate()
		on ccRotation tangentChanged curveIndex val type do if not loading do this.forceUpdate()
		on ccRotation deleted curveIndex val do this.forceUpdate()

		on btnZoomRotationCurve pressed do
			this.zoomCurveVertical ccRotation

		on btnEditRotationCurve pressed do
			curveEdit.show #rotation
		
		on rotationParams close do
		(
			deleteAllChangeHandlers id:#sweepRotation
			ccRotation.numCurves = 0
		)
	)

	rollout scaleParams "Scale Curve"
	(
		curveControl ccScale numCurves:1 width:150 height:100 pos:[5, 7] \
			x_range:[0, 1] y_range:[-1e3, 1e3] scrollValues:[2, 5] zoomValues:[142, 40] \
			rcmFlags:#(#move_xy, #move_x, #move_y, #corner, #bezier, #delete) \
			uiFlags:#(#constrainY, #noFilterButtons)

		button btnZoomScaleCurve "Zoom Ext." width:70 across:2 offset:[-5, 0]
		button btnEditScaleCurve "Edit Curve..." width:70 offset:[5, 0]

		on scaleParams open do
		(
			deleteAllChangeHandlers id:#sweepScale
			advancedSweepFns.setControlCurve ccScale (this.getCurveItem #scale)
			this.zoomCurveVertical ccScale
			
			when topology (refs.dependents ccScale.curves[1])[1] changes id:#sweepScale do this.forceUpdate()
		)
		
		on ccScale ptChanged curveIndex val do if not loading do this.forceUpdate()
		on ccScale tangentChanged curveIndex val type do if not loading do this.forceUpdate()
		on ccScale deleted curveIndex val do this.forceUpdate()
		on ccScale reset curveIndex do this.forceUpdate()

		on btnZoomScaleCurve pressed do
			this.zoomCurveVertical ccScale

		on btnEditScaleCurve pressed do
			curveEdit.show #scale

		on scaleParams close do
		(
			deleteAllChangeHandlers id:#sweepScale
			ccScale.numCurves = 0
		)
	)

	rollout shapeAnimParams "Profile Animation"
	(
		checkBox chxUseShapeAnim "Use Animated Section" tooltip:"Control the shape profile along path. Vertical axis shows the frame number of the shape animation."

		curveControl ccShapeAnim numCurves:1 width:150 height:100 pos:[5, 25] \
			x_range:[0, 1] y_range:[-1e3, 1e3] scrollValues:[2, 5] zoomValues:[142, 40] \
			rcmFlags:#(#move_xy, #move_x, #move_y, #corner, #bezier, #delete) \
			uiFlags:#(#constrainY, #noFilterButtons)

		button btnZoomShapeAnimCurve "Zoom Ext." width:70 across:2 offset:[-5, 0]
		button btnEditShapeAnimCurve "Edit Curve..." width:70 offset:[5, 0]

		on shapeAnimParams open do
		(
			deleteAllChangeHandlers id:#sweepAnimation
			advancedSweepFns.setControlCurve ccShapeAnim (this.getCurveItem #shapeAnim)
			this.zoomCurveVertical ccShapeAnim
			
			when topology (refs.dependents ccShapeAnim.curves[1])[1] changes id:#sweepAnimation do this.forceUpdate()
		)
		
		on ccShapeAnim ptChanged curveIndex val do if not loading do this.forceUpdate()
		on ccShapeAnim tangentChanged curveIndex val type do if not loading do this.forceUpdate()
		on ccShapeAnim deleted curveIndex val do this.forceUpdate()
		on ccShapeAnim reset curveIndex do this.forceUpdate()

		on btnZoomShapeAnimCurve pressed do
			this.zoomCurveVertical ccShapeAnim

		on btnEditShapeAnimCurve pressed do
			curveEdit.show #shapeAnim

		on shapeAnimParams close do
		(
			deleteAllChangeHandlers id:#sweepAnimation
			ccShapeAnim.numCurves = 0
		)
	)

	fn getCurveItem type = case type of
	(
		#rotation: curves.GetItem 1
		#scale: curves.GetItem 2
		#shapeAnim: curves.GetItem 3
	)

	fn getKeyCtrl type = case type of
	(
		#rotation: controllerKeys.controller[1].controller
		#scale: controllerKeys.controller[2].controller
		#shapeAnim: controllerKeys.controller[3].controller
	)

	fn getRollout type = case type of
	(
		#rotation: this.rotationParams
		#scale: this.scaleParams
		#shapeAnim: this.shapeAnimParams
	)

	fn zoomCurveVertical ctrl =
	(
		zoom ctrl #all
		ctrl.zoomValues.x = 142
		ctrl.scrollValues.x = 2
	)
	
	fn initCurve dialog =
	(
		createDialog dialog width:0 height:0 style:#()
		advancedSweepFns.sendClickToCurveCtl dialog
		destroyDialog dialog
	)

	fn forceUpdate =
	(
		steps = steps
		notifyDependents this partIDmsg:#display propogate:off
		forceCompleteRedraw()
	)

	fn updateTM tm rot =
	(
		tm.row1 *= rot
		tm.row2 *= rot
		tm.row3 *= rot
	)

	fn areSameVectors v1 v2 eps:1e-3 =
		dot v1 v2 > 1 - eps

	fn getBisector v1 v2 =
		normalize (v1 + v2)

	fn getRotQuat vec1 vec2 =
		quat (acos (dot vec1 vec2)) (normalize (cross vec1 vec2))

	fn getAngleMultiplier dotProd =
		1 / sin (acos (amax dotProd -1) / 2)

	fn getTMAlongPath pos param prevTM startDir: endDir: =
	(
		if startDir != unsupplied AND endDir != unsupplied then
		(
			updateTM prevTM (getRotQuat (getBisector startDir endDir) prevTM.row3)

			if NOT areSameVectors startDir endDir then
			(
				local x = getBisector -startDir endDir
				local y = normalize (cross startDir endDir)
				local angleMult = getAngleMultiplier (dot startDir -endDir)

				scaleMatrix (getScaleValue param) * rotateZMatrix (getRotationValue param) * prevTM * \
				inverse (matrix3 x y prevTM.row3 [0, 0, 0]) * \
				(matrix3 (angleMult * x) y prevTM.row3 [0, 0, 0]) * \
				transMatrix pos
			)
			else scaleMatrix (getScaleValue param) * rotateZMatrix (getRotationValue param) * prevTM * \
				transMatrix pos
		)
		else
		(
			local dir = if endDir == unsupplied then startDir else endDir
			updateTM prevTM (getRotQuat dir prevTM.row3)

			scaleMatrix (getScaleValue param) * rotateZMatrix (getRotationValue param) * prevTM * transMatrix pos
		)
	)

	fn addQuad pt1 pt2 pt3 pt4 &faces =
	(
		append faces [pt1, pt4, pt3]
		append faces [pt3, pt2, pt1]
	)

	fn getNGonPoints n radius =
	(
		local angle = 360d0 / n
		for i = 1 to n collect [radius * sin (i * angle), radius * cos (i * angle), 0]
	)

	fn getPLinePoints handle shapeIndex t isNode:false =
	(
		local pointData = advancedSweepFns.getPolyLinePoints handle t (shapeIndex - 1) isNode
		for p = 1 to pointData.count by 3 collect [pointData[p], pointData[p + 1], pointData[p + 2]]
	)

	fn getPLineLength handle shapeIndex t isNode:false =
		advancedSweepFns.getPolyLineLength handle t (shapeIndex - 1) isNode

	fn addTransformedPts pts ngonTM &vertList =
	(
		local vertCount = vertList.count

		for i = 1 to pts.count collect
		(
			append vertList (pts[i] * ngonTM)
			vertCount + i
		)
	)
	
	fn makeQuadStrip pts1 pts2 count &faceList closed:false =
	(
		if closed do count -= 1
		for offset = 1 to count do
			addQuad pts1[offset] pts1[offset + 1] pts2[offset + 1] pts2[offset] &faceList

		if closed do addQuad pts1[count + 1] pts1[1] pts2[1] pts2[count + 1] &faceList
	)

	fn initValueGetters =
	(
		initCurve rotationParams
		initCurve scaleParams
		rotationGetter = advancedSweepFns.getGetter (this.getCurveItem #rotation)
		scaleGetter = advancedSweepFns.getGetter (this.getCurveItem #scale)
		shapeAnimGetter = advancedSweepFns.getGetter (this.getCurveItem #shapeAnim)
		getRotationValue = fn getRotationValue param = advancedSweepFns.getCurveValue rotationGetter param
		getScaleValue = fn getScaleValue param = [1, 1, 1] * advancedSweepFns.getCurveValue scaleGetter param
		getShapeAnimFrame = fn getShapeAnimFrame param = advancedSweepFns.getCurveValue shapeAnimGetter param
	)

	fn isCustomProfile =
		sectionType > 1 AND isValidNode profile AND isKindOf profile Shape

	fn tracePoints pts profilePts sumLength &vertList &faceList =
	(
		local prevDir = pts[2] - pts[1]
		local prevTM = arbAxis prevDir
		local segLength = length prevDir
		prevDir /= segLength
		local prevRow = addTransformedPts profilePts (getTMAlongPath pts[1] 0 prevTM startDir:prevDir) &vertList

		for i = 2 to pts.count-1 do
		(
			local nextDir = pts[i+1] - pts[i]
			local nextLength = length nextDir
			nextDir /= nextLength
			local nextRow = addTransformedPts profilePts (getTMAlongPath pts[i] (segLength / sumLength) prevTM startDir:prevDir endDir:nextDir) &vertList

			makeQuadStrip prevRow nextRow profilePts.count &faceList closed:true

			prevDir = nextDir
			prevRow = nextRow
			segLength += nextLength
		)

		local lastRow = addTransformedPts profilePts (getTMAlongPath pts[pts.count] 1 prevTM endDir:prevDir) &vertList
		makeQuadStrip prevRow lastRow profilePts.count &faceList closed:true
	)

	on postCreate do
	(
		curves = RefTargContainer()
		for i = 1 to 3 do curves.AppendItem (advancedSweepFns.createCurve())
		controllerKeys.controller = Point3_List()
		for i = 1 to 3 do controllerKeys.controller.available.controller = Bezier_Point3()
		initValueGetters()

		--TODO:
		_just_beta_stuff_to_force_change_on_time_change.controller = Float_Script script:"0"
	)

	on attachedToNode obj do if isValidNode obj do
	(
		if NOT isKindOf obj.baseObject Shape then deleteModifier obj this
		owningHandle = getHandleByAnim obj.baseObject
	)

	on clone original do initValueGetters()
	on postLoad do initValueGetters()
	
	on modifyMesh do if NOT loading do
	(
		if owningHandle == undefined do owningHandle = getHandleByAnim owningNode.baseObject
		local vertList = #()
		local faceList = #()

		local t = currentTime.ticks
		local splineCount = advancedSweepFns.getNumSplines owningHandle t false

		if isCustomProfile() then
		(
			local profileHandle = getHandleByAnim profile
			local profileSubCount = advancedSweepFns.getNumSplines profileHandle 0 true

			for shapeIndex = 1 to profileSubCount do
			(
				local profilePts = getPLinePoints profileHandle shapeIndex 0 isNode:true

				for i = 1 to splineCount do
				(
					tracePoints (getPLinePoints owningHandle i t) profilePts \
								(getPLineLength owningHandle i t) &vertList &faceList
				)
			)
		)
		else
		(
			local profilePts = getNGonPoints steps radius

			for i = 1 to splineCount do
				tracePoints (getPLinePoints owningHandle i t) profilePts \
							(getPLineLength owningHandle i t) &vertList &faceList
		)

		setMesh mesh vertices:vertList faces:faceList
		for face in mesh.faces do setEdgeVis mesh face.index 3 false
		for face = 1 to faceList.count do setFaceSmoothGroup mesh face 1

		if isCustomProfile() AND flipNormals do flipMeshNormals mesh #all
	)
)