
global TB
(
try (destroydialog TB) catch()
    (
        try (cui.unregisterDialogBar TB) catch()
        try (closeRolloutFloater TB) catch()
       TB = undefined
    )
    
if (TB == undefined) then
(

--■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■ Viewport

	
rollout Viewport_rollout "Viewport" width:150 height:145 
(

	button 'ViewL' "L" pos:[0,23] width:24 height:19 align:#left	
	button 'ViewR' "R" pos:[46,23] width:24 height:19 align:#left
	button 'ViewP' "Perspective" pos:[0,4] width:69 height:19 align:#left
	button 'ViewF' "F" pos:[23,23] width:24 height:19 align:#left
	button 'ViewB' "Back" pos:[0,42] width:35 height:19 align:#left
	button 'btn8' "Bot" pos:[34,42] width:36 height:19 align:#left
	button 'btn20' "1" pos:[5,112] width:19 height:15 align:#left
	button 'btn21' "2" pos:[26,112] width:19 height:15 align:#left
	button 'btn22' "3" pos:[47,112] width:19 height:15 align:#left
	label 'lbl1' "Floating View" pos:[5,98] width:65 height:14 align:#left

	on ViewL pressed do
	(
		max vpt left
		max zoomext sel
	)
	on ViewR pressed do
	(
		max vpt right
		max zoomext sel
	)
	on ViewP pressed do	(actionMan.executeAction 0 "40182"	)
	on ViewF pressed do
	(
		max vpt front
		max zoomext sel
	)
	on ViewB pressed do
	(
		max vpt back
		max zoomext sel
	)

	on btn8 pressed do
	(
		max vpt Bottom
		max zoomext sel
	)

	on btn20 pressed do	( actionMan.executeAction -891545229 "0" )
	on btn21 pressed do ( actionMan.executeAction -891545229 "1" )
	on btn22 pressed do ( actionMan.executeAction -891545229 "2" )

)



--■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■ Mesh



rollout Mesh_rollout "Mesh" width:150 height:626
(

	button 'Ep' "Edit Poly" pos:[0,2] width:70 height:15 align:#left
	button 'Sh' "Shell" pos:[0,17] width:70 height:15 align:#left
	button 'Ph' "Push" pos:[0,32] width:70 height:15 align:#left
	button 'Sm' "Smooth" pos:[0,244] width:70 height:15 align:#left
	button 'Ts' "TurboSmooth" pos:[0,513] width:70 height:15 align:#left
	button 'sy' "Symmetry" pos:[0,174] width:70 height:15 align:#left
	button 'Mi' "Mirror" pos:[0,189] width:70 height:15 align:#left
	button 'uvw' "UnwarpUVW" pos:[0,340] width:70 height:15 align:#left
	button 'rt' "Retopology" pos:[0,546] width:70 height:15 align:#left
	button 'Sph' "Spherify" pos:[0,112] width:70 height:15 align:#left
	button 'OS' "OpenSubdiv" pos:[0,528] width:70 height:15 align:#left
	button 'UvPm' "UV Pack Master" pos:[0,355] width:70 height:30 align:#left
	button 'no' "Noise" pos:[-1,415] width:70 height:15 align:#left
	button 'ProO' "ProOptimizer" pos:[0,561] width:70 height:15 align:#left
	button 'Ske' "Skew " pos:[0,67] width:70 height:15 align:#left
	button 'BND' "Bend" pos:[0,82] width:70 height:15 align:#left
	label 'lbl1' "UV" pos:[3,326] width:62 height:11 align:#left
	button 'Nm' "Normal" pos:[0,214] width:70 height:15 align:#left
	button 'btn144' "Wave" pos:[-1,430] width:70 height:15 align:#left
	button 'btn145' "Ripple " pos:[-1,445] width:70 height:15 align:#left
	button 'F222' "FFD 2x2x2" pos:[0,277] width:70 height:15 align:#left
	button 'F333' "FFD 3x3x3" pos:[0,293] width:70 height:15 align:#left
	button 'F444' "FFD 4x4x4" pos:[0,309] width:70 height:15 align:#left
	button 'Sqz' "Squeeze" pos:[-1,400] width:70 height:15 align:#left
	button 'Reax' "Relax" pos:[0,47] width:70 height:15 align:#left	
	button 'Xf' "Xform" pos:[0,259] width:70 height:15 align:#left
	button 'Slc' "Slice" pos:[1,136] width:70 height:15 align:#left
	button 'Edit_Nor' "Edit Normal" pos:[0,229] width:70 height:15 align:#left
	button 'btn418' "ProCutter" pos:[0,581] width:70 height:15 align:#left
	button 'btn518' "Boolean" pos:[0,596] width:70 height:15 align:#left
	button 'btn41' "Extrude" pos:[1,151] width:70 height:15 align:#left
	button 'Tap' "Taper" pos:[0,97] width:70 height:15 align:#left
	button 'btn37' "Quad    Scatter" pos:[0,481] width:70 height:30 align:#left


	on Ep pressed do (modPanel.addModToSelection (Edit_Poly ()) ui:on)
	on Sh pressed do (modPanel.addModToSelection (Shell ()) ui:on)
	on Ph pressed do (modPanel.addModToSelection (Push ()) ui:on	)
	on Sm pressed do (modPanel.addModToSelection (smooth ()) ui:on)
	on Ts pressed do (modPanel.addModToSelection (TurboSmooth ()) ui:on)
	on sy pressed do (modPanel.addModToSelection (Symmetry ()) ui:on)
	on Mi pressed do (modPanel.addModToSelection (Mirror ()) ui:on)
	on uvw pressed do (modPanel.addModToSelection (Unwrap_UVW ()) ui:on)
	on rt pressed do (modPanel.addModToSelection (RetopologyComponent ()) ui:on)
	on Sph pressed do (modPanel.addModToSelection (Spherify ()) ui:on	)
	on OS pressed do (modPanel.addModToSelection (OpenSubdiv ()) ui:on)
	on UvPm pressed do (modPanel.addModToSelection (UVPackmaster ()) ui:on)
	on no pressed do (modPanel.addModToSelection (Noisemodifier ()) ui:on)
	on ProO pressed do
	(
		po = ProOptimizer ()
		sel = selection as Array
		for obj in sel do
			(
				addModifier obj po
				obj.modifiers[#ProOptimizer].KeepUV = on
				obj.modifiers[#ProOptimizer].Calculate = on
			)
		max modify mode
		
	)
	on Ske pressed do (modPanel.addModToSelection (Skew ()) ui:on)
	on BND pressed do (modPanel.addModToSelection (Bend ()) ui:on)
	on Nm pressed do (modPanel.addModToSelection (Normalmodifier ()) ui:on)
	on btn144 pressed do (modPanel.addModToSelection (Wave ()) ui:on)
	on btn145 pressed do(modPanel.addModToSelection (Ripple ()) ui:on)
	on F222 pressed do(modPanel.addModToSelection (FFD_2x2x2 ()) ui:on)
	on F333 pressed do(modPanel.addModToSelection (FFD_3x3x3 ()) ui:on)
	on F444 pressed do(	modPanel.addModToSelection (FFD_4x4x4 ()) ui:on)
	on Sqz pressed do(modPanel.addModToSelection (Squeeze ()) ui:on)
	on Reax pressed do(modPanel.addModToSelection (Relax ()) ui:on)
	on Xf pressed do(modPanel.addModToSelection (XForm()) ui:on)
	on Slc pressed do(modPanel.addModToSelection (SliceModifier()) ui:on)
	on Edit_Nor pressed do
	(
		modPanel.addModToSelection (Edit_Normals ()) ui:on
		$.modifiers[#Edit_Normals].displayLength = 1		
	)

	on btn418 pressed do (ProCutter.CreateCutter $ 1 False False False False False)	
	on btn518 pressed do (boolObj.createBooleanObject $)

	on btn41 pressed do	(modPanel.addModToSelection (Extrude()) ui:on)
	on Tap pressed do (modPanel.addModToSelection (Taper ()) ui:on)
	on btn37 pressed do (modPanel.addModToSelection (QuadScatter ()) ui:on)

)


--■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■ Primitive


rollout Primitive_rollout "Primitive" width:70 height:217
(
	button 'pl_btn' "Plane" pos:[5,2] width:60 height:14 align:#left
	button 'Bx_btn' "Box" pos:[5,16] width:60 height:14 align:#left
	button 'Qs_btn' "Q.sph" pos:[5,30] width:60 height:14 align:#left
	button 'Qc_btn' "Q.cyl" pos:[5,44] width:60 height:14 align:#left

fn PrimitiveMeshCreator a = 
	(	
	i = a
	select i
	modPanel.addModToSelection (FFD_3x3x3 ()) ui:on
	modPanel.setCurrentObject $.modifiers[#FFD_3x3x3]
-- 	max zoomext sel
-- 	max tool zoom

	)
	
	
	on pl_btn pressed do
		(PrimitiveMeshCreator(Plane width:100 length:100   ) )
	on Bx_btn pressed do
		(PrimitiveMeshCreator(Box()   ) )
	on Qs_btn pressed do
		(PrimitiveMeshCreator(QuadSphere radius:100 segments:3    ) )
	on Qc_btn pressed do
		(PrimitiveMeshCreator(quadCylinder radius:100 height:200))
)


rollout UV_rollout "UV" width:70 height:96
(
	button 'uvw' "UnwarpUVW" pos:[0,4] width:70 height:15 align:#left
	button 'UvPm' "UV Pack Master" pos:[0,19] width:70 height:30 align:#left
	on uvw pressed do
		(modPanel.addModToSelection (Unwrap_UVW ()) ui:on)
	on UvPm pressed do
		(modPanel.addModToSelection (UVPackmaster ()) ui:on)
)

rollout Optimizer_rollout "Optimizer" width:70 height:161
(
	button 'ProO' "Pro   Optimizer" pos:[-1,30] width:70 height:30 align:#left
	button 'rt' "Retopology" pos:[0,0] width:70 height:30 align:#left
	button 'MSC' "MeshCleaner" pos:[0,71] width:70 height:18 align:#left
	button 'btn2' "STL_Check" pos:[0,89] width:70 height:18 align:#left
	button 'btn3' "Delete Isolated Vertex" pos:[-1,107] width:70 height:44 align:#left



			
	on ProO pressed do
	(
		po = ProOptimizer ()
		sel = selection as Array
		for obj in sel do
			(
				addModifier obj po
				obj.modifiers[#ProOptimizer].KeepUV = on
				obj.modifiers[#ProOptimizer].Calculate = on
			)
		max modify mode
	)
	on rt pressed do
		(modPanel.addModToSelection (RetopologyComponent ()) ui:on)
	on MSC pressed do
		(modPanel.addModToSelection (MeshCleaner ()) ui:on)
	on btn2 pressed do
		(modPanel.addModToSelection (STL_Check ()) ui:on)
	on btn3 pressed do
		($.EditablePoly.deleteIsoVerts ())
)



--■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■ MariusSilaghi


rollout MariusSilaghi_rollout "MariusSilaghi" width:70 height:394
(

	label 'lbl3' "MariusSilaghi" pos:[3,3] width:62 height:11 align:#left
	button 'TBPro' "Turbo Smooth Pro" pos:[0,200] width:70 height:32 align:#left
	button 'PhPro' "Push Pro" pos:[0,60] width:70 height:18 align:#left
	button 'UvPro' "UV Pro" pos:[0,148] width:70 height:18 align:#left
	button 'btn30' "Cloth Pro" pos:[0,86] width:70 height:15 align:#left
	button 'ShPro' "Shell Pro" pos:[0,22] width:70 height:18 align:#left
	button 'btn38' "Turbo Tri Smooth" pos:[0,167] width:70 height:32 align:#left
	button 'btn39' "Contrast Pro" pos:[0,102] width:70 height:18 align:#left
	button 'btn40' "Relax Pro" pos:[0,41] width:70 height:18 align:#left
	button 'btn41' "Quad Cap Pro" pos:[0,121] width:70 height:18 align:#left
	label 'lbl2' "KM-3D" pos:[2,241] width:62 height:11 align:#left
	button 'btn10' "Smooth Bridge" pos:[0,254] width:70 height:32 align:#left

	label 'lbl4' "PolyDesign" pos:[2,292] width:62 height:11 align:#left
	button 'btn11' "Voxel  Remesh" pos:[0,305] width:70 height:32 align:#left
	on TBPro pressed do
	(
		sel = selection as array 
		for obj in sel do 
		(
			tp = TurboSmooth_Pro()
			addModifier obj tp  
			obj.modifiers[#TurboSmooth_Pro].creaseSmmoothingGroups = 1
			obj.modifiers[#TurboSmooth_Pro].creaseValue = 2
			obj.modifiers[#TurboSmooth_Pro].iterations = 3	
		)
	)
	on PhPro pressed do
	(modPanel.addModToSelection (Push_Pro ()) ui:on
	$.modifiers[#Push_Pro].push_mask = 2
	)
	on UvPro pressed do
		(modPanel.addModToSelection (Unwrap_Pro ()) ui:on)
	on btn30 pressed do
		(modPanel.addModToSelection (Clothify_Pro()) ui:on)
	on ShPro pressed do
		(modPanel.addModToSelection (Shell_Pro ()) ui:on)
	on btn38 pressed do
		(modPanel.addModToSelection (TurboTriSmooth ()) ui:on)
	on btn39 pressed do
		(modPanel.addModToSelection (Contrast_Pro ()) ui:on)
	on btn40 pressed do
		(modPanel.addModToSelection (Relax_Pro ()) ui:on)
	on btn41 pressed do
		(modPanel.addModToSelection (Quad_Cap_Pro ()) ui:on)
	on btn10 pressed do
		(modPanel.addModToSelection (sbSmoothBridge ()) ui:on)
	on btn11 pressed do
		(VoxelRemesh ())
)


--■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■ VojtechCada


rollout VojtechCada_rollout "VojtechCada" width:70 height:304
(
	local VojtechCada_ScriptPath = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/1_MacroScriptRepository/Vojtech_Cada/"
	
	button 'Advanced_Sweep_btn' "Advanced    Sweep" pos:[0,2] width:70 height:30 align:#left
	button 'Quad_sphere_btn' "Quad    Sphere" pos:[0,103] width:70 height:30 align:#left 
	button 'Quad_cylinder_btn' "Quad    Cylinder" pos:[0,133] width:70 height:30 align:#left
	button 'Gear_btn' "Gear" pos:[0,198] width:70 height:15 align:#left
	button 'Flange_btn' "Flange" pos:[0,213] width:70 height:15 align:#left
	button 'Helicalcyl_btn' "Helical   Cylinder" pos:[0,229] width:70 height:30 align:#left
	button 'SplinePolyBind_btn' "Spline    PolyBind" pos:[0,32] width:70 height:30 align:#left
	button 'InsetFix_btn' "InsetFix" pos:[0,62] width:70 height:30 align:#left
	button 'BorderFill_btn' "BorderFill" pos:[0,278] width:70 height:15 align:#left
	
	on BorderFill_btn pressed do
	(
		( fileIn(VojtechCada_ScriptPath + "borderfill_dw.ms") )
	)
	
	on Advanced_Sweep_btn pressed do
	(
		modPanel.addModToSelection (advancedSweep ()) ui:on	)
			
	on Quad_sphere_btn pressed do
	(	
		i = QuadSphere ()
		select i
		max zoomext sel	)
		
	on Quad_cylinder_btn pressed do
	(	
		i = quadCylinder ()
		select i
		max zoomext sel	)
		
	on Gear_btn pressed do
	(
		i = spurGear () 
		select i
		max zoomext sel	)
		
	on Flange_btn pressed do
	(	
		i = flange () 
		select i
		max zoomext sel)
		
	on Helicalcyl_btn pressed do
	(	
		i = spurGear () 
		select i
		max zoomext sel)
		
	on patchMesh_btn pressed do
	(	
		i = Plane ()
		select i
		modPanel.addModToSelection (FFD_3x3x3 ()) ui:on
		modPanel.setCurrentObject $.modifiers[#FFD_3x3x3]
		max zoomext sel)
		
	
		
	on InsetFix_btn pressed do
		(modPanel.addModToSelection (advancedSweep ()) ui:on)

			on SplinePolyBind_btn pressed do
	(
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
	
	)
			
			
)

--■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■-----Spline



rollout Spline_rollout "Spline" width:70 height:357
(

	button 'Swp' "Sweep" pos:[0,31] width:70 height:15 align:#left
	button 'Es' "Edit Spline" pos:[0,15] width:70 height:15 align:#left
	button 'ots' "Optimize Spline" pos:[0,141] width:70 height:30 align:#left
	button 'TtoP' "Turn to Poly" pos:[0,222] width:70 height:15 align:#left
	button 'btn6' "Normalize Spline2" pos:[0,172] width:70 height:30 align:#left
	button 'Lath' "Lathe" pos:[0,238] width:70 height:15 align:#left
	button 'CrS' "CrossSection" pos:[0,253] width:70 height:15 align:#left
	button 'SPLINE_IK' "Spline IK" pos:[0,268] width:70 height:15 align:#left
	label 'lbl1' "Edit" pos:[2,1] width:61 height:16 align:#left
	
	label 'lbl2' "Optimize" pos:[2,125] width:61 height:16 align:#left
	label 'lbl3' "Utill" pos:[1,207] width:61 height:16 align:#left
	
	button 'Path_Deform_1' "Path     Deform 1" pos:[0,54] width:70 height:30 align:#left
	button 'Path_Deform_2' "Path     Deform 2" pos:[0,85] width:70 height:30 align:#left

	on Swp pressed do
		(modPanel.addModToSelection (Sweep ()) ui:on)
	on Es pressed do
		(modPanel.addModToSelection (Edit_Spline ()) ui:on)
	on ots pressed do
		(modPanel.addModToSelection (Optimize_Spline ()) ui:on)

	on TtoP pressed do
		(modPanel.addModToSelection (Turn_to_Poly ()) ui:on)
	on btn6 pressed do
		(modPanel.addModToSelection (Normalize_Spline2 ()) ui:on)
	on Lath pressed do
		(modPanel.addModToSelection (Lathe ()) ui:on)
	on CrS pressed do
		(modPanel.addModToSelection (CrossSection ()) ui:on)
	on SPLINE_IK pressed do
		(modPanel.addModToSelection (Spline_IK_Control ()) ui:on)
	on Path_Deform_1 pressed do
		(modPanel.addModToSelection (PathDeform ()) ui:on)
	on Path_Deform_2 pressed do
		(modPanel.addModToSelection (Path_Deform2 ()) ui:on)
)


--■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■--------Utill

rollout Utill_rollout "Utill" width:70 height:529
(

	button 'Sk' "Skin" pos:[0,304] width:70 height:15 align:#left
	button 'Skw' "SkinWrap" pos:[0,319] width:70 height:15 align:#left
	button 'Xf' "Xform" pos:[0,150] width:70 height:15 align:#left
	button 'AR' "AffectRegion" pos:[0,198] width:70 height:15 align:#left
	button 'MSC' "MeshCleaner" pos:[0,182] width:70 height:15 align:#left
	button 'PRJ' "Projection" pos:[0,166] width:70 height:15 align:#left
	button 'Morp' "Morpher" pos:[0,334] width:70 height:15 align:#left
	button 'Mat_ID' "Material" pos:[0,214] width:70 height:15 align:#left
	button 'btn74' "Volume Select" pos:[0,364] width:70 height:15 align:#left
	button 'btn75' "Linked XForm" pos:[0,230] width:70 height:15 align:#left
	button 'btn98' "Vertex Paint" pos:[0,246] width:70 height:15 align:#left
	button 'C_Info' "channel Info" pos:[0,379] width:70 height:15 align:#left
	button 'A_tracking' "asset tracking" pos:[0,394] width:70 height:15 align:#left
	button 'Cform' "Conform" pos:[0,409] width:70 height:15 align:#left
	button 'btn16' "Transform Mesh " pos:[0,424] width:70 height:29 align:#left
	button 'btn33' "Quad    Scatter " pos:[0,469] width:70 height:29 align:#left
	button 'btn34' "Honeycomb" pos:[0,498] width:70 height:15 align:#left

	button 'Poly_sel' "Poly Select" pos:[1,0] width:70 height:15 align:#left
	button 'Mesh_sel' "Mesh Select" pos:[0,17] width:70 height:15 align:#left

	on Sk pressed do
		(modPanel.addModToSelection (Skin ()) ui:on)
	on Skw pressed do
		(modPanel.addModToSelection (Skin_Wrap ()) ui:on)
	on Xf pressed do
		(modPanel.addModToSelection (Xform ()) ui:on	)
	on AR pressed do
		(modPanel.addModToSelection (Affect_Region ()) ui:on)
	on MSC pressed do
		(modPanel.addModToSelection (MeshCleaner ()) ui:on)
	on PRJ pressed do
		(modPanel.addModToSelection (Projection ()) ui:on)

	on Morp pressed do
		(modPanel.addModToSelection (Morpher ()) ui:on)
	on Mat_ID pressed do
		(modPanel.addModToSelection (Materialmodifier ()) ui:on)
	on btn74 pressed do
		(modPanel.addModToSelection (Vol__Select ()) ui:on)
	on btn75 pressed do
		(modPanel.addModToSelection (Linked_XForm ()) ui:on)
	on btn98 pressed do
		(modPanel.addModToSelection (VertexPaint ()) ui:on)
	on C_Info pressed do
		( channelInfo.Dialog () )
	on A_tracking pressed do
		( macros.run "Asset Tracking System" "AssetTrackingSystemToggle")
	on Cform pressed do
		( ConformSpaceWarp Projection_Distance:0 Selected_Verts:0 Standoff_Distance:1 Icon_Size:150 pos:[0,0,0] isSelected:on )
	on btn16 pressed do
		( modPanel.addModToSelection (transformMesh ()) ui:on )
	on btn33 pressed do
		( modPanel.addModToSelection (QuadScatter ()) ui:on )
	on btn34 pressed do
		( Honeycomb pos:[-22.248,9.73202,0] isSelected:on radius:40 )
	
	on Mesh_sel pressed do
		(modPanel.addModToSelection (Mesh_Select ()) ui:on)
	on Poly_sel pressed do
		(modPanel.addModToSelection (Poly_Select ()) ui:on)
)

--■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■-----Script


rollout Script_rollout "Script Repository" width:70 height:472
(
	global ScriptPath = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/1_MacroScriptRepository/"
	
	button 'DE' "Detach               Elements" pos:[0,0] width:70 height:30 align:#left
	button 'BE' "Batch     Export" pos:[0,32] width:70 height:30 align:#left
	button 'TexTool_btn' "TexTool" pos:[0,64] width:70 height:30 align:#left
	button 'Quadrify' "Quadrify     All+" pos:[0,97] width:70 height:30 align:#left
	button 'SplineFibers' "Spline       Fibers" pos:[0,129] width:70 height:30 align:#left
	button 'FractureVoronoi' "Fracture       Voronoi" pos:[0,161] width:70 height:30 align:#left
	button 'TD_tool' "Texel       Density tool" pos:[0,193] width:70 height:30 align:#left
	button 'SIC_2017' "SIC            2017" pos:[0,225] width:70 height:30 align:#left
	button 'id_chn' "id              changer " pos:[0,257] width:70 height:30 align:#left
	button 'Copitor_v3' "Copitor         v3 " pos:[0,289] width:70 height:30 align:#left
	button 'Spline_FFD' "Spline         FFD " pos:[0,321] width:70 height:30 align:#left
	button 'stonePlacementTools_btn' "Stone          Placement          Tools" pos:[0,353] width:70 height:40 align:#left
	button 'AssemblyTool_btn' "AssemblyTool " pos:[0,395] width:70 height:30 align:#left
	
	--■■■■ + 32 height ■■■■--
	
	on DE pressed do
		( fileIn(ScriptPath + "Detach_Elements.ms") )
	on BE pressed do
		( macros.run "Batch Exporter Importer" "openBatchExporterImporter")
	on BE rightClick do
		( fileIn (ScriptPath + "josbalcaen_batch_exporter_importer.mzp"))
	on TexTool_btn pressed do
		(macros.run "TexTools" "TexTools")
	on TexTool_btn rightClick do
		( fileIn(ScriptPath + "TexTools_4.10.mzp") )
	on Quadrify pressed do
		( fileIn(ScriptPath + "bga_quadrifyall_v1.2.ms") )
	on SplineFibers pressed do
		( fileIn(ScriptPath + "SplineFibers.mse") )
	on FractureVoronoi pressed do
		( fileIn(ScriptPath + "FractureVoronoi_v1.1_dw.ms") )
	on TD_tool pressed do
		( fileIn(ScriptPath + "Texel_Densitytool_dw.ms") )
	on SIC_2017 pressed do
		( fileIn(ScriptPath + "SIC_2017.ms") )
	on id_chn pressed do
		( fileIn(ScriptPath + "developer_tools-h_idchanger-1.5_dw.ms") )
	on Copitor_v3 pressed do
		( fileIn(ScriptPath + "zOffTy Tools-Copitor_v3_dw.ms") )
	on Spline_FFD pressed do
		( fileIn(ScriptPath + "SplineFFD_dw.ms") )
	on stonePlacementTools_btn pressed do
		( fileIn(ScriptPath + "\aa_stoneplacementtools\aa_stonePlacementTools_1x0.mse"))
	
	on AssemblyTool_btn pressed do
	( macros.run "Utopia" "AssemblyTool" )
		
	on AssemblyTool_btn rightClick do
		( fileIn(ScriptPath + "AssemblyTool 1-190.mzp") )
)

rollout Etc_rollout "Interface" width:150 height:308
(
	group"interface"(
	button 'TimeSlider_btn' "TimeSlider" pos:[21,26] width:70 height:15 )
	on TimeSlider_btn pressed do 
	(
		if trackbar.visible == false then 
		( 
			trackbar.visible = true 
			timeSlider.setVisible on	
		) 
		else 
		(
			trackbar.visible = false 
			timeSlider.setVisible off
		)
	)
	
)
TB = newRolloutFloater "TB_CUI" 90 400 

addRollout Viewport_rollout tb rolledUp:true border:true

addRollout Mesh_rollout tb rolledUp:true  border:true
addRollout Spline_rollout tb rolledUp:true border:true

addRollout Primitive_rollout tb rolledUp:true  border:true
addRollout UV_rollout tb rolledUp:true  border:true

addRollout Optimizer_rollout tb rolledUp:true border:true

addRollout MariusSilaghi_rollout tb rolledUp:false border:true
addRollout VojtechCada_rollout tb rolledUp:true border:true


addRollout Utill_rollout tb rolledUp:true border:true
addRollout Script_rollout tb rolledUp:true border:true
addRollout Etc_rollout tb rolledUp:true border:true

cui.RegisterDialogBar TB minSize:[90, 400] maxSize:[90, 400] style:# (#style_titlebar, #cui_floatable, #cui_dock_left, #cui_dock_right, #cui_handles)  escapeEnable:false
cui.dockDialogBar TB #cui_dock_right 


)

)

