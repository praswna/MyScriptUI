try (DestroyDialog ModifyerSet) catch()


rollout ModifyerSet "Mesh" 
(
	
	group"Favorites"(
	button 'Edit_Poly_btn' "Edit Poly" height:15 align:#left across:2  

	button 'Symmetry_btn' "Symmetry" height:15 align:#left across:2  
	button 'Mirror_btn' "Mirror" height:15  align:#left

	button 'Shell_btn' "Shell" height:15  align:#left across:3
	button 'Push_btn' "Push" height:15 align:#left
	button 'Relax_btn' "Relax" height:15 align:#left 

	button 'Smooth_btn' "Smooth" height:15 align:#left across:2 
	button 'XForm_btn' "Xform" height:15 align:#left

	button 'Noise_btn' "Noise" height:15 align:#left	across:3
	button 'Slice_btn' "Slice" height:15 align:#left 
	button 'Bend_btn' "Bend" height:15 align:#left

	button 'Extrude_btn' "Extrude" height:15 align:#left across:2
	button 'Chamfer_btn' "Chamfer" height:15 align:#left	
	button 'Welder_btn' "Welder" height:15 align:#left
		
	button 'UnwarpUVW_btn' "UV" height:15 align:#left across:2
	button 'UVPackMaster_btn' "UVPackMaster" height:15 align:#right
	
	

)

	group"Spline"(
	button 'Edit_Spline_btn' "Edit Spline" height:15 align:#left across:2  
	button 'Sweep_btn' "Sweep"  align:#left height:15

	button 'OptimizeSpline_btn' "OptimizeSpline" align:#left height:15 across:2  
	button 'NormalizeSpline2_btn' "NormalizeSpline2" align:#left height:15
	button 'TurnToPoly_btn' "TurnToPoly" align:#left height:15
		
	button 'Lathe_btn' "Lathe" align:#left height:15 across:2    
	button 'CrossSection_btn' "CrossSection" align:#left height:15
	button 'SplineIK_btn' "Spline IK" align:#left height:15
	button 'PathDeform1_btn' "PathDeform1" align:#left height:15 across:2  
	button 'PathDeform2_btn' "PathDeform2" align:#left height:15

	)

	group"Divide"(
	button 'TurboSmooth_btn' "TB Smooth" align:#left height:15 across:2
	button 'TurboSmooth_Pro_btn' "TB Pro" align:#left height:15 

	button 'OpenSubdiv_btn' "OpenSubdiv" height:15 align:#left across:2 
	button 'Crease_btn' "Crease" height:15 align:#left
		
	button 'DataChannelModifier_btn' "DataChannel" height:15 align:#left
	)

	group"FFD"(
	button 'F222_btn' "FFD 2x2x2" height:15 align:#left  
	button 'F333_btn' "FFD 3x3x3" height:15 align:#left
	button 'F444_btn' "FFD 4x4x4" height:15 align:#left )
	
	group"Skin"(
	button 'Skin_btn' "Skin" height:15 align:#left across:3
	button 'SkinWrap_btn' "SkinWrap" height:15 align:#left 
	button 'Morpher_btn' "Morph" height:15 align:#left 
		)

	group"Compound"(
	button 'Boolean_btn' "Boolean" height:15 align:#left across:2 
	button 'ProCutter_btn' "ProCutter" height:15 align:#left 	)

	
	group"Normal"(
	button 'Normal_btn' "Normal" height:15 align:#left across:2 
	button 'Edit_Normals_btn' "Edit Normal"height:15 align:#left
	)

	group"Deformation"(
	button 'Skew_btn' "Skew " height:15 align:#left across:3 
	button 'Wave_btn' "Wave" height:15 align:#left
	button 'Ripple_btn' "Ripple " height:15 align:#left
	button 'Squeeze_btn' "Squeeze" height:15 align:#left across:3 	
	button 'Spherify_btn' "Spherify" height:15 align:#left
	button 'Taper_btn' "Taper" height:15 align:#left
	)


	group"Primitive Object"(
	button 'Plane_btn' "Plane"  height:15 align:#left across:3
	button 'Line_btn' "Line"   height:15 align:#left	
	button 'Box_btn' "Box"   height:15 align:#left
	button 'QuadSphere_btn' "QuadSphere" height:15 align:#left across:2
	button 'QuadCylinder_btn' "QuadCylinder"  height:15 align:#left
	)

	

			
	group""(
		button 'ProOptimizer_btn' "ProOptimizer" align:#left height:15 
		button 'Retopology_btn' "Retopology" align:#left height:15 
		button 'MeshCleaner_btn' "MeshCleaner" align:#left height:15 
		button 'STLCheck_btn' "STL Check" align:#left height:15 
		button 'DeleteIsolatedVertex_btn' "Delete Isolated Vertex" align:#left height:15 ) 


	group""(
		
		button 'Sk' "Skin" align:#left height:16
		button 'Skw' "SkinWrap" align:#left height:16
		button 'Xf' "Xform" align:#left height:16
		button 'AR' "AffectRegion" align:#left height:16
		button 'MSC' "MeshCleaner"align:#left height:16
		button 'PRJ' "Projection" align:#left height:16
		button 'Morp' "Morpher"align:#left height:16
		button 'Mat_ID' "Material" align:#left height:16
		button 'btn74' "Volume Select" align:#left height:16
		button 'btn75' "Linked XForm"align:#left height:16
		button 'btn98' "Vertex Paint" align:#left height:16
		button 'C_Info' "channel Info" align:#left height:16
		button 'A_tracking' "asset tracking" align:#left height:16
		button 'Cform' "Conform" align:#left height:16
		button 'btn16' "Transform Mesh "align:#left height:16
		button 'btn33' "Quad    Scatter " align:#left height:16
		button 'btn34' "Honeycomb" align:#left height:16
		button 'Poly_sel' "Poly Select" align:#left height:16
		button 'Mesh_sel' "Mesh Select" align:#left height:16	)
		
		
		
		
	on uvw pressed do		(modPanel.addModToSelection (Unwrap_UVW ()) ui:on)
	on UvPm pressed do		(modPanel.addModToSelection (UVPackmaster ()) ui:on)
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

		on ProOptimizer_btn pressed do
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
		on Retopology_btn pressed do
			(modPanel.addModToSelection (RetopologyComponent ()) ui:on)
		on MeshCleaner_btn pressed do
			(modPanel.addModToSelection (MeshCleaner ()) ui:on)
		on STLCheck_btn pressed do
			(modPanel.addModToSelection (STL_Check ()) ui:on)
		on DeleteIsolatedVertex_btn pressed do
			($.EditablePoly.deleteIsoVerts ())
				
			
	on Sweep_btn pressed do		(modPanel.addModToSelection (Sweep ()) ui:on)
	on OptimizeSpline_btn pressed do		(modPanel.addModToSelection (Optimize_Spline ()) ui:on )
	on TurnToPoly_btn pressed do		(modPanel.addModToSelection (Turn_to_Poly ()) ui:on)
	on NormalizeSpline2_btn pressed do		(modPanel.addModToSelection (Normalize_Spline2 ()) ui:on)
	on Lathe_btn pressed do		(modPanel.addModToSelection (Lathe ()) ui:on)
	on CrossSection_btn pressed do		(modPanel.addModToSelection (CrossSection ()) ui:on)
	on SplineIK_btn pressed do		(modPanel.addModToSelection (Spline_IK_Control ()) ui:on)
	on PathDeform1_btn pressed do		(modPanel.addModToSelection (PathDeform ()) ui:on)
	on PathDeform2_btn pressed do		(modPanel.addModToSelection (Path_Deform2 ()) ui:on)


	on Plane_btn pressed do		(StartObjectCreation Plane ) 
	on Box_btn pressed do		(StartObjectCreation Box  )
	on QuadSphere_btn pressed do	(	StartObjectCreation QuadSphere ) 
	on QuadCylinder_btn pressed do		(	StartObjectCreation quadCylinder )
	on Line_btn pressed do		(StartObjectCreation Line )


	on Welder_btn pressed do
	(
	modPanel.addModToSelection (Welder ()) ui:on
	$.modifiers[#Welder].dontWeldSelectedEdges = off

	)


	on Edit_Poly_btn pressed do	(modPanel.addModToSelection (Edit_Poly ()) ui:on)
	on Edit_Spline_btn pressed do	(modPanel.addModToSelection (Edit_Spline ()) ui:on)

	on TurboSmooth_btn pressed do	(modPanel.addModToSelection (TurboSmooth ()) ui:on)
	on TurboSmooth_Pro_btn pressed do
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

	on OpenSubdiv_btn pressed do		(modPanel.addModToSelection (OpenSubdiv ()) ui:on)	
	on DataChannelModifier_btn pressed do		(modPanel.addModToSelection (DataChannelModifier ()) ui:on	)	
	on Crease_btn pressed do		
	(
		modPanel.addModToSelection (Crease ()) ui:on
		$.modifiers[#Crease].selectionoption = 3
		$.modifiers[#Crease].Crease = 1

	)	

	on Relax_btn pressed do		(modPanel.addModToSelection (Relax ()) ui:on)
	on XForm_btn pressed do		(modPanel.addModToSelection (XForm()) ui:on)

	on Shell_btn pressed do		(modPanel.addModToSelection (Shell ()) ui:on)
	on Push_btn pressed do		(modPanel.addModToSelection (Push ()) ui:on	)
	on Smooth_btn pressed do		
	(
		subobjectLevel = 0
		modPanel.addModToSelection (smooth ()) ui:on
		$.modifiers[#Smooth].autosmooth = on
		$.modifiers[#Smooth].threshold = 25
	)

	on Skin_btn pressed do	(modPanel.addModToSelection (Skin ()) ui:on)
	on SkinWrap_btn pressed do (modPanel.addModToSelection (Skin_Wrap ()) ui:on)
	on Morpher_btn pressed do (modPanel.addModToSelection (Morpher ()) ui:on)

	on Symmetry_btn pressed do		(modPanel.addModToSelection (Symmetry ()) ui:on)
	on Mirror_btn pressed do		(modPanel.addModToSelection (Mirror ()) ui:on)

	on F222_btn pressed do		(modPanel.addModToSelection (FFD_2x2x2 ()) ui:on)
	on F333_btn pressed do		(modPanel.addModToSelection (FFD_3x3x3 ()) ui:on)
	on F444_btn pressed do		(	modPanel.addModToSelection (FFD_4x4x4 ()) ui:on)


	on Boolean_btn pressed do		(boolObj.createBooleanObject $)
	on ProCutter_btn pressed do		(ProCutter.CreateCutter $ 1 False False False False False)

	on Spherify_btn pressed do		(modPanel.addModToSelection (Spherify ()) ui:on	)

	on Skew_btn pressed do		(modPanel.addModToSelection (Skew ()) ui:on)
	on Bend_btn pressed do		(modPanel.addModToSelection (Bend ()) ui:on)

	on Wave_btn pressed do		(modPanel.addModToSelection (Wave ()) ui:on)
	on Ripple_btn pressed do		(modPanel.addModToSelection (Ripple ()) ui:on)

	on Squeeze_btn pressed do		(modPanel.addModToSelection (Squeeze ()) ui:on)
	on Slice_btn pressed do		(modPanel.addModToSelection (SliceModifier()) ui:on)

	on Normal_btn pressed do	(modPanel.addModToSelection (Noisemodifier ()) ui:on)	
	on Edit_Normals_btn pressed do
	(
		modPanel.addModToSelection (Edit_Normals ()) ui:on
		$.modifiers[#Edit_Normals].displayLength = 1		
	)

	on Extrude_btn pressed do
		(modPanel.addModToSelection (Extrude()) ui:on)
	on Taper_btn pressed do
		(modPanel.addModToSelection (Taper ()) ui:on)
	on Chamfer_btn pressed do
		(modPanel.addModToSelection (Chamfer ()) ui:on)

	on UnwarpUVW_btn pressed do
		(modPanel.addModToSelection (Unwrap_UVW ()) ui:on)
	on UVPackMaster_btn pressed do
		(modPanel.addModToSelection (UVPackmaster ()) ui:on)
)

createDialog ModifyerSet pos:[ ( mouse.screenpos.x - 180 ), ( mouse.screenpos.y + 0 ) ]