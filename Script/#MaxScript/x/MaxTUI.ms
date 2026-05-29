macroScript MaxTUI_Macro
category:"#MyUI"
toolTip:"MaxTUI"

(
global ScriptRepository = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#ScriptRepository/"
global MaxScriptDir = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MaxScript/"
global MiniScriptDir = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MiniScript/"
	

/*
■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■ 
■■■■■■■■■■■■■■■■■					MaxTUI			■■■■■■■■■■■■■■■■■■
■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■ 
*/


global MaxTUI
(
	
try (destroydialog MaxTUI) catch()
(
	try (cui.unregisterDialogBar MaxTUI) catch()
	try (closeRolloutFloater MaxTUI) catch()
	MaxTUI = undefined
)

if (MaxTUI == undefined) then 
(

	rollout Modifyer_rollout "Modifyer" 
	(
		-- ■■■■■■■■■■ Favoriot ■■■■■■■■■■■■■■■■■■■■
		group""(
		button 'Edit_Poly_btn' "Edit Poly" height:15 align:#left 
		button 'Smooth_btn' "Smooth" height:15 align:#left 
			
		button 'Shell_btn' "Shell" height:15  align:#left 
		button 'Push_btn' "Push" height:15 align:#left
		button 'Relax_btn' "Relax" height:15 align:#left 
			
		button 'Symmetry_btn' "Symmetry" height:15 align:#left 
		button 'Mirror_btn' "Mirror" height:15  align:#left
			
		label empty1 
			
		button 'UnwarpUVW_btn' "UV" height:15 align:#left 
		button 'UVPackMaster_btn' "UVPackMaster" height:15 align:#left
		on Edit_Poly_btn pressed do	(modPanel.addModToSelection (Edit_Poly ()) ui:on)
		on Smooth_btn pressed do   	( subobjectLevel = 0 ; 	modPanel.addModToSelection (smooth ()) ui:on )
			
		on Shell_btn pressed do	(modPanel.addModToSelection (Shell ()) ui:on)
		on Push_btn pressed do	(modPanel.addModToSelection (Push ()) ui:on	)
		on Relax_btn pressed do		(modPanel.addModToSelection (Relax ()) ui:on)
			
		on UnwarpUVW_btn pressed do (modPanel.addModToSelection (Unwrap_UVW ()) ui:on)
		on UVPackMaster_btn pressed do (modPanel.addModToSelection (UVPackmaster ()) ui:on)
			
		on Symmetry_btn pressed do		(modPanel.addModToSelection (Symmetry ()) ui:on)
		on Mirror_btn pressed do		(modPanel.addModToSelection (Mirror ()) ui:on)
			
		)
		
		group""(
		-- ■■■■■■■■■■ Modifyer_Popup ■■■■■■■■■■■■■■■■■■■■
		button 'Modifyer_Popup' "Modifyer ::" height:16  align:#left 
		on Modifyer_Popup pressed do 
		(	 
			rcMenu rcMapSize
			(
				menuItem Noisemodifier_btn "Noisemodifier"
				menuItem SliceModifier_btn "SliceModifier"
				menuItem Bend_btn "Bend"
				menuItem Wave_btn "Wave"
				menuItem Ripple_btn "Ripple"
				menuItem Squeeze_btn "Squeeze"	
				menuItem Spherify_btn "Spherify"
				menuItem Skew_btn "Skew"
				menuItem Taper_btn "Taper"
				menuItem Extrude_btn "Extrude"
				menuItem Chamfer_btn "Chamfer"
				menuItem Welder_btn "Welder"
					
				on Noisemodifier_btn picked do	( modPanel.addModToSelection (Noisemodifier ()) ui:on )
				on SliceModifier_btn picked do	( modPanel.addModToSelection (SliceModifier()) ui:on )
				on Bend_btn picked do	 ( modPanel.addModToSelection (Bend ()) ui:on )	
				on Wave_btn picked do (modPanel.addModToSelection (Wave ()) ui:on)
				on Ripple_btn picked do (modPanel.addModToSelection (Ripple ()) ui:on)
				on Squeeze_btn picked do ( modPanel.addModToSelection (Squeeze ()) ui:on )
				on Spherify_btn picked do (modPanel.addModToSelection (Spherify ()) ui:on )
				on Skew_btn picked do (modPanel.addModToSelection (Skew ()) ui:on )
				on Taper_btn picked do ( modPanel.addModToSelection (Taper ()) ui:on )	
				on Extrude_btn picked do ( modPanel.addModToSelection (Extrude()) ui:on )
				on Chamfer_btn picked do ( modPanel.addModToSelection (Chamfer ()) ui:on )
				on Welder_btn picked do ( modPanel.addModToSelection (	modPanel.addModToSelection (Welder ()) ui:on ; $.modifiers[#Welder].dontWeldSelectedEdges = off	))
			)
		popUpMenu rcMapSize
		)	 
			
		-- ■■■■■■■■■■ Spline_Popup ■■■■■■■■■■■■■■■■■■■■
		
		button 'Spline_Popup' "Spline ::" height:16  align:#left 
		on Spline_Popup pressed do 
		(				
			rcMenu rcMapSize
			(
				menuItem Edit_Spline_btn "Edit_Spline_btn"
				menuItem Optimize_Spline_btn "Optimize_Spline_btn"
				menuItem Normalize_Spline2_btn "Normalize_Spline2_btn"
				menuItem Lathe_btn  "Lathe_btn"
				menuItem CrossSection_btn "CrossSection_btn"
				menuItem Spline_IK_Control_btn "Spline_IK_Control_btn"
				menuItem PathDeform_btn "PathDeform_btn"
				menuItem Path_Deform2_btn "Path_Deform2_btn"
					
				on Edit_Spline_btn picked do ( modPanel.addModToSelection (Edit_Spline ()) ui:on )
				on Optimize_Spline_btn picked do ( modPanel.addModToSelection (Optimize_Spline ()) ui:on )
				on Normalize_Spline2_btn picked do ( modPanel.addModToSelection (Normalize_Spline2 ()) ui:on )
				on Lathe_btn picked do (modPanel.addModToSelection (Lathe ()) ui:on)
				on CrossSection_btn picked do (modPanel.addModToSelection (CrossSection ()) ui:on)
				on Spline_IK_Control_btn picked do (modPanel.addModToSelection (Spline_IK_Control ()) ui:on)
				on PathDeform_btn picked do (modPanel.addModToSelection (PathDeform ()) ui:on)
				on Path_Deform2_btn picked do (modPanel.addModToSelection (Path_Deform2 ()) ui:on)
			)
			popUpMenu rcMapSize
		)
			
	
		-- ■■■■■■■■■■ Primitive_Popup ■■■■■■■■■■■■■■■■■■■■
		button 'Primitive_Popup' "Primitive ::" height:16  align:#left 
		on Primitive_Popup pressed do 
		(	 
			rcMenu rcMapSize
			(
				menuItem Plane_btn "Plane" 
				menuItem Box_btn "Box" 
				menuItem QuadSphere_btn "QuadSphere" 
				menuItem QuadCylinder_btn "QuadCylinder" 
				menuItem Line_btn "Line" 
	
				on Plane_btn picked do		( StartObjectCreation Plane ) 
				on Box_btn picked do		( StartObjectCreation Box  )
				on QuadSphere_btn picked do	( macros.run "Objects Primitives" "QuadSphere" ) 
				on QuadCylinder_btn picked do		( macros.run "Objects Primitives" "quadCylinder"  )
				on Line_btn picked do		( StartObjectCreation Line )
			)
		popUpMenu rcMapSize
		)
		-- ■■■■■■■■■■ Compound_Popup ■■■■■■■■■■■■■■■■■■■■
		button 'Compound_Popup' "Compound ::" height:16  align:#left 
		on Compound_Popup pressed do 
		(	 
			rcMenu rcMapSize
			(
				menuItem Compound_PopupBoolean "Boolean" checked:true
				menuItem Compound_PopupProCutter "ProCutter" checked:false
	
				on Compound_PopupBoolean picked do ( boolObj.createBooleanObject $)
				on Compound_PopupProCutter picked do  ( ProCutter.CreateCutter $ 1 False False False False False)
			)
		popUpMenu rcMapSize
		)
		-- ■■■■■■■■■■ FFD_Popup ■■■■■■■■■■■■■■■■■■■■
		button 'FFD_Popup' "FFD :: " height:16  align:#left 
		on FFD_Popup pressed do 
		(	 
			rcMenu rcMapSize
			(
				menuItem F222_btn "FFD 2x2x2" 
				menuItem F333_btn "FFD 3x3x3" 
				menuItem F444_btn "FFD 4x4x4" 
				on F222_btn picked do ( modPanel.addModToSelection (FFD_2x2x2 ()) ui:on )
				on F333_btn picked do	( modPanel.addModToSelection (FFD_3x3x3 ()) ui:on )
				on F444_btn picked do	( modPanel.addModToSelection (FFD_4x4x4 ()) ui:on )
			)
		popUpMenu rcMapSize
		)	
				-- ■■■■■■■■■■ Normal_Popup ■■■■■■■■■■■■■■■■■■■■
		button 'Normal_Popup' "Normal :: " height:16  align:#left 
		on Normal_Popup pressed do (
		(	 
			rcMenu rcMapSize
			(
				menuItem Normal_btn "Normal" 
				menuItem Edit_Normals_btn "Edit Normal" 
				on Normal_btn picked do	 ( modPanel.addModToSelection (Normalmodifier()) ui:on)	
				on Edit_Normals_btn picked do	( modPanel.addModToSelection (Edit_Normals ()) ui:on ; $.modifiers[#Edit_Normals].displayLength = 1 ) 		
			)
		)
		popUpMenu rcMapSize
		)
	
		
		-- ■■■■■■■■■■ Skin_Popup ■■■■■■■■■■■■■■■■■■■■
		button 'Skin_Popup' "Skin :: " height:16  align:#left
		on Skin_Popup pressed do 
		(	 
			rcMenu rcMapSize
			(
				menuItem Skin_btn "Skin" 
				menuItem SkinWrap_btn "SkinWrap" 
				menuItem Morpher_btn "Morph" 
				on Skin_btn picked do	(modPanel.addModToSelection (Skin ()) ui:on)
				on SkinWrap_btn picked do	 (modPanel.addModToSelection (Skin_Wrap ()) ui:on)
				on Morpher_btn picked do	(modPanel.addModToSelection (Morpher ()) ui:on)
			)
		popUpMenu rcMapSize
		)
		
		button 'Optimizer_Popup' "Optimizer :: " height:16  align:#left
		on Optimizer_Popup pressed do 
		(	 
			rcMenu rcMapSize
			(
				menuItem ProOptimizer_btn "ProOptimizer" 
				menuItem Retopology_btn "Retopology" 
				menuItem MeshCleaner_btn "MeshCleaner" 
				menuItem STLCheck_btn "STL Check" 
				menuItem DeleteIsolatedVertex_btn "Delete Isolated Vertex" 
				menuItem ShivaTools_VertexCleaner "ShivaTools_VertexCleaner" 
				
				on ProOptimizer_btn picked do	( po = ProOptimizer () ; for obj in selection do ( addModifier obj po ; obj.modifiers[#ProOptimizer].KeepUV = on ; obj.modifiers[#ProOptimizer].Calculate = on	; max modify mode) )
				on Retopology_btn picked do	( modPanel.addModToSelection (RetopologyComponent ()) ui:on)
				on MeshCleaner_btn picked do	( modPanel.addModToSelection (MeshCleaner ()) ui:on)
				on STLCheck_btn picked do	( modPanel.addModToSelection (STL_Check ()) ui:on)
				on DeleteIsolatedVertex_btn picked do	( $.EditablePoly.deleteIsoVerts () )
				on ShivaTools_VertexCleaner picked do	( fileIn(ScriptRepository + "ShivaTools_VertexCleaner_dw.ms") )
			)
		popUpMenu rcMapSize
		)
		
		)
		-- ■■■■■■■■■■ Divide ■■■■■■■■■■■■■■■■■■■■
		group"Divide"(
		checkbutton 'TurboSmooth_Pro_btn' "TB Pro #1" align:#left height:15 highlightColor:(color 0 150 50) checked: true 
		checkbutton 'TurboSmooth_Pro_btn2' "TB Pro #2" align:#left height:15 highlightColor:(color 0 150 200) checked: true
		button 'Divide_Popup' "Divide :: " height:16  align:#left
		on Divide_Popup pressed do 
		(	 
			rcMenu rcMapSize
			(
				menuItem TurboSmooth_btn "TurboSmooth" 
				menuItem OpenSubdiv_btn "OpenSubdiv" 
				menuItem Crease_btn "Crease" 
				menuItem DataChannelModifier_btn "Data Channel Modifier" 
				on TurboSmooth_btn picked do	(modPanel.addModToSelection (TurboSmooth ()) ui:on)
				on OpenSubdiv_btn picked do	( modPanel.addModToSelection (OpenSubdiv ()) ui:on )
				on Crease_btn picked do	 ( modPanel.addModToSelection (Crease ()) ui:on ; $.modifiers[#Crease].selectionoption = 3 ;	$.modifiers[#Crease].Crease = 1	)
				on DataChannelModifier_btn picked do	( modPanel.addModToSelection (DataChannelModifier ()) ui:on	)
			)
		popUpMenu rcMapSize
		)
		)

		fn TBSet iterations creaseValue  =
		(
			sel = selection as array 
			for obj in sel do 
			(
				TurboPro = TurboSmooth_Pro()
				addModifier obj TurboPro 
				obj.modifiers[#TurboSmooth_Pro].creaseSmmoothingGroups = 1
				obj.modifiers[#TurboSmooth_Pro].linearUVs = 1
				obj.modifiers[#TurboSmooth_Pro].creaseValue = creaseValue
				obj.modifiers[#TurboSmooth_Pro].iterations = iterations	
				
				TurboSmooth_Pro_btn.checked = true
				TurboSmooth_Pro_btn2.checked = true
			)
		)
		
		on TurboSmooth_Pro_btn changed val do	(TBSet 2 3  )
		on TurboSmooth_Pro_btn2 changed val do	(TBSet 4 3  )	
	)

	rollout MariusSilaghi_rollout "MariusSilaghi"
	(
		group""(
		button 'UvPro' "UV Pro" height:15 align:#left
			
		button 'Ts' "Turbo Smooth" height:15 align:#left
		button 'TBPro' "Turbo Smooth Pro" height:15 align:#left
		button 'TurboTri' "Turbo Tri Smooth" height:15 align:#left
			
		button 'PhPro' "Push Pro" height:15 align:#left
		button 'ShPro' "Shell Pro" height:15 align:#left
			
		button 'ContrastPro' "Contrast Pro" height:15 align:#left
		button 'RelaxPro' "Relax Pro" height:15 align:#left
			
		button 'ClothPro' "Cloth Pro" height:15 align:#left
		button 'QuadCapPro' "Quad Cap Pro" height:15 align:#left
		)
	-- 	label 'lbl2' "KM-3D" pos:[2,241] width:62 height:11 align:#left
	-- 	button 'btn10' "Smooth Bridge" pos:[0,254] width:70 height:32 align:#left

	-- 	label 'lbl4' "PolyDesign" pos:[2,292] width:62 height:11 align:#left
	-- 	button 'btn11' "Voxel  Remesh" pos:[0,305] width:70 height:32 align:#left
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
		on Ts pressed do
			(modPanel.addModToSelection (TurboSmooth ()) ui:on)
		on PhPro pressed do
			(
			modPanel.addModToSelection (Push_Pro ()) ui:on
			$.modifiers[#Push_Pro].push_mask = 2
			)
		on UvPro pressed do			(modPanel.addModToSelection (Unwrap_Pro ()) ui:on)
		on ClothPro pressed do			(modPanel.addModToSelection (Clothify_Pro()) ui:on)
		on ShPro pressed do			(modPanel.addModToSelection (Shell_Pro ()) ui:on)
		on TurboTri pressed do			(modPanel.addModToSelection (TurboTriSmooth ()) ui:on)
		on ContrastPro pressed do			(modPanel.addModToSelection (Contrast_Pro ()) ui:on)
		on RelaxPro pressed do			(modPanel.addModToSelection (Relax_Pro ()) ui:on)
		on QuadCapPro pressed do			(modPanel.addModToSelection (Quad_Cap_Pro ()) ui:on)
	)

	rollout VojtechCada_rollout "VojtechCada" 
	(
		local VojtechCada_ScriptPath = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/1_MacroScriptRepository/Vojtech_Cada/"

		group"Spline FN"(
		button 'Advanced_Sweep_btn' "Advanced Sweep" height:15 align:#left
		button 'SplinePolyBind_btn' "Spline PolyBind" height:15 align:#left
		)
		group"Mesh"(
		button 'InsetFix_btn' "InsetFix" height:15 align:#left
		button 'InsetFix_Chamfer_btn' "InsetFix + Chamfer" height:15 align:#left	
		button 'BorderFill_btn' "BorderFill" height:15 align:#left
		button 'CrossCutNormal_btn' "CrossCut Normal" height:15 align:#left
		button 'CrossCutScreen_btn' "CrossCut Screen" height:15 align:#left
		)
		group"Primitive"(
		button 'Quad_sphere_btn' "Quad Sphere" height:15 align:#left
		button 'Quad_cylinder_btn' "Quad Cylinder" height:15 align:#left
		button 'Gear_btn' "Gear" height:15 align:#left
		button 'Flange_btn' "Flange"  height:15 align:#left
		button 'Helicalcyl_btn' "Helical Cylinder"height:15 align:#left
		)
		
		on CrossCutNormal_btn pressed do	(( fileIn(VojtechCada_ScriptPath + "crosscutbynormal.mcr") ))
		on CrossCutScreen_btn pressed do	(( fileIn(VojtechCada_ScriptPath + "crosscutscreenspace.mcr") ))
		
		on InsetFix_btn pressed do (modPanel.addModToSelection (insetSGFix ()) ui:on)
		on InsetFix_Chamfer_btn pressed do (modPanel.addModToSelection (InsetFixChamferStack ()) ui:on)
		
		on BorderFill_btn pressed do	(try( fileIn(VojtechCada_ScriptPath + "borderfill_dw.ms")  ) catch() )
		
		on Advanced_Sweep_btn pressed do (modPanel.addModToSelection (advancedSweep ()) ui:on	)
		on SplinePolyBind_btn pressed do	( ( fileIn(VojtechCada_ScriptPath + "splinepolybind.ms") ))
		
		fn zoom_fn j = (
		i = j
		select i
		max zoomext sel	
		)
		
		on Quad_sphere_btn pressed do	(	macros.run "Objects Primitives" "QuadSphere" )
		on Quad_cylinder_btn pressed do (	macros.run "Objects Primitives" "quadCylinder"  )
		on Gear_btn pressed do ( zoom_fn (spurGear() ))
		on Flange_btn pressed do ( zoom_fn (flange () ))
		on Helicalcyl_btn pressed do( zoom_fn (HelicalCylinder ()) )

	)

	rollout Script_rollout "Script Repository" 
	(
		group"Script"(
		button 'HairCardsTool' "HairCardsTool"height:15 align:#left
		button 'DE' "DetachElements"height:15 align:#left
		button 'BE' "BatchExport" height:15 align:#left

		button 'Quadrify' "QuadrifyAll+" height:15 align:#left
		button 'SplineFibers' "Spline Fibers" height:15 align:#left


		button 'SIC_2017' "SIC2017" height:15 align:#left
		button 'id_chn' "id changer " height:15 align:#left
		button 'Copitor_v3' "Copitorv3 " height:15 align:#left
		button 'stonePlacementTools_btn' "StonePlacementTools" height:15 align:#left
		button 'AssemblyTool_btn' "AssemblyTool " height:15 align:#left
		)
		group"UV"(
		button 'TexTool_btn' "TexTool" height:15 align:#left	
		button 'TD_tool' "TexelDensity tool" height:15 align:#left
		)
		group"Script"(
		button 'sbSmoothBridge_btn' "SmoothBridge " height:15 align:#left
		button 'VoxelRemesh_btn' "VoxelRemesh " height:15 align:#left	
		)
		group"Poly"(
		button 'deformededges_btn' "Deformed Edges" height:15 align:#left
		button 'FractureVoronoi' "FractureVoronoi" height:15 align:#left
		
		button 'selectPolygonsByArea' "selectPolygonsByArea" height:15 align:#left
		)
		group"Spline"(
		button 'Spline_FFD' "SplineFFD " height:15 align:#left

		)
		group"Vertex Index"(
		button 'Show_Vertex_Index' "Show VertexIndex" height:15 align:#left
		button 'Morphix' "Morphix" height:15 align:#left	
		)
		
		on HairCardsTool pressed do ( macros.run "MLtools" "HairCardsTool" )
		on HairCardsTool rightClick do ( fileIn(ScriptRepository + "HairCardsTool-v0-9-98/" + "install.mse") )
		
		on Morphix pressed do 		( fileIn(ScriptRepository + "MvH Tools - Morphix.mse") )					
		on Show_Vertex_Index pressed do 		( fileIn(ScriptRepository + "SLscripts-Show_Vertex_Index_dw.ms") )			
		
		on selectPolygonsByArea pressed do		( fileIn(ScriptRepository + "selectPolygonsByArea.mse") )			
		on deformededges_btn pressed do		( fileIn(ScriptRepository + "bga_deformededges_v1.1.ms") )		
		
		on DE pressed do		( fileIn(ScriptRepository + "Detach_Elements.ms") )
		
		on BE pressed do	
		(
			try (macros.run "Batch Exporter Importer" "openBatchExporterImporter") catch()
		)
		on BE rightClick do		( fileIn (ScriptRepository + "josbalcaen_batch_exporter_importer.mzp"))
			
		on TexTool_btn pressed do		(macros.run "TexTools" "TexTools")
		on TexTool_btn rightClick do		( fileIn(ScriptRepository + "TexTools_4.10.mzp") )
		on Quadrify pressed do		( fileIn(ScriptRepository + "bga_quadrifyall_v1.2.ms") )
		on SplineFibers pressed do		( fileIn(ScriptRepository + "SplineFibers.mse") )
		on FractureVoronoi pressed do		( fileIn(ScriptRepository + "FractureVoronoi_v1.1_dw.ms") )
		on TD_tool pressed do		( fileIn(ScriptRepository + "Texel_Densitytool_dw.ms") )
		on SIC_2017 pressed do		( fileIn(ScriptRepository + "SIC_2017.ms") )
		on id_chn pressed do		( fileIn(ScriptRepository + "developer_tools-h_idchanger-1.5_dw.ms") )
		on Copitor_v3 pressed do		( fileIn(ScriptRepository + "zOffTy Tools-Copitor_v3_dw.ms") )
		on Spline_FFD pressed do		( fileIn(ScriptRepository + "SplineFFD_dw.ms") )
		on stonePlacementTools_btn pressed do		( fileIn(ScriptRepository + "\aa_stoneplacementtools\aa_stonePlacementTools_1x0.mse"))
		
		on AssemblyTool_btn pressed do		( macros.run "Utopia" "AssemblyTool" )
		on AssemblyTool_btn rightClick do		( fileIn(ScriptRepository + "AssemblyTool 1-190.mzp") )
		
		on sbSmoothBridge_btn pressed do		(modPanel.addModToSelection (sbSmoothBridge ()) ui:on)
		on sbSmoothBridge_btn rightClick do		
			(
			SB_path = ScriptRepository + "SmoothBridge-v2.1-2015-2022.zip"
				shelllaunch SB_path ""
			)

		on VoxelRemesh_btn pressed do		(VoxelRemesh ())
		on VoxelRemesh_btn rightClick do 	(
				VR_path = ScriptRepository + "uploads_files_2357193_Voxel+Remesh+v1.01.zip"
				shelllaunch VR_path ""	
			)
	)

	MaxTUI = newRolloutFloater "MaxTUI" 150 400 

	addRollout Modifyer_rollout MaxTUI rolledUp:false  border:true
	addRollout MariusSilaghi_rollout MaxTUI rolledUp:true border:true
	addRollout VojtechCada_rollout MaxTUI rolledUp:true border:true
	addRollout Script_rollout MaxTUI rolledUp:true border:true
	
	cui.RegisterDialogBar MaxTUI escapeEnable:false
	cui.dockDialogBar MaxTUI #cui_dock_right 
)

)

/*
■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■ 
■■■■■■■■■■■■■■■■■					Top				■■■■■■■■■■■■■■■■■■■■ 
■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■ 
*/

(
global MaxTUI_Top    
try (cui.unregisterDialogBar MaxTUI_Top) catch()
try (destroydialog MaxTUI_Top) catch()  
rollout MaxTUI_Top "MaxTUI_Top" width:1600 height: 25(
	
	local btnColor = (color 110 110 110)
	local iconSize = [20,20]
	-- ■■■■■■■■■■■■■■■■■■■■■■ MyScript ■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■
		
	checkbutton 'MyScript_Popup' "MyScript ::" pos:[10,0] width: 70 height: 18  align:#left checked: true highlightColor: btnColor
	on MyScript_Popup changed val do 
	(	 
		MyScript_Popup.state = true
		rcMenu rcMapSize
		(
			menuItem SIC "SIC.ms"
			menuItem VCSG "VCSG.ms"
			menuItem Drop4Side "Drop4Side.ms"
			on SIC picked do	(fileIn(MaxScriptDir +  "SIC.ms" )  )
			on VCSG picked do	 (fileIn(MaxScriptDir +  "VCSG.ms" )  )
			on Drop4Side picked do	(fileIn(MaxScriptDir +  "Drop4Side.ms" ) )
		)
	popUpMenu rcMapSize
	)	 
	
	-- ■■■■■■■■■■■■■■■■■■■■■■ MiniScript_Popup ■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■
	checkbutton 'MiniScript_Popup' "MiniScript ::" pos:[90,0] width: 70 height: 18  align:#left checked: true highlightColor: btnColor
	on MiniScript_Popup changed val do 
	(	 
		MiniScript_Popup.state = true
		rcMenu rcMapSize
		(
			menuItem MarmosetAutoRenamer "MarmosetAutoRenamer.ms"
			menuItem HideMesh "HideMesh.ms"
			menuItem StackOff "StackOff.ms"
			menuItem SmoothingGroups "SmoothingGroups.ms"
			
			on MarmosetAutoRenamer picked do	(fileIn(MiniScriptDir +  "MarmosetAutoRenamer.ms" ) )
			on HideMesh picked do	 (fileIn(MiniScriptDir +  "HideMesh.ms" ) ) 
			on StackOff picked do	(fileIn(MiniScriptDir +  "StackOff.ms" ) )
			on SmoothingGroups picked do	(fileIn(MiniScriptDir +  "SmoothingGroups.ms" ) )
		)
	popUpMenu rcMapSize
	)	 
		
	-- ■■■■■■■■■■■■■■■■■■■■■■MaterialDrop ■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■
	fn FN_getMaterial =	(
		-- *** Opens the Material Editor and shows just the materials for the selected objects ***
		if (selection.count > 0) then
		(
			sme.Open()
			--DELETE AND CREATE A NEW VIEW
			sme.DeleteView 1 false
			NewView = sme.GetView(sme.CreateView "View1")
			--POPULATE THE VIEW
			for obj in selection do
			(
				NewView.CreateNode obj.material[0,0]
			)
			--ARRANGE THE VIEW
			actionMan.executeAction 369891408 "40060"
		)
		else
		(
			messagebox "You must have at least one object selected!"
		)
	)
	
	fn FN_WireColorToMaterial =	(
		global w2m_floater
		global w2m_pos = [500,300]
	
		rollout w2m_cont "Wirecolor to Material"
		(
			fn isValidMaterialClass idx =
			(
				matClassArr = #(PhysicalMaterial, ai_standard_surface, VRayMtl, CoronaMtl, FStorm, Standardmaterial)
				isValid = (if (findItem material.classes matClassArr[idx])==0 then false else true)
			)
			
			fn createMaterial idx col =
			(
				mat = case idx of (
					1: PhysicalMaterial base_color:col
					2: ai_standard_surface base_color:col
					3: VRayMtl diffuse:col
					4: CoronaMtl colorDiffuse:col
					5: FStorm diffuse:col
					default: Standardmaterial diffuse:col
				)
			)
			
			dropdownlist dplistMaterial "Material type" items:#("Physical Material", "Arnold Standard Surface", "VRay material", "Corona material", "FStorm material", "Standard material") selection:1 align:#center offset:[0,4]
			group "Work on" 
			(
				radiobuttons rbWorkOn columns:2 labels:#("Selection", "All Objects") offsets:#([0,2], [0,2]) align:#left default:1
			)
			group "Affect" 
			(
				radiobuttons rbAffect columns:2 labels:#("Geom.", "Geom. + Shapes") offsets:#([0,2], [-22,2]) align:#left default:1
			)
			button btnBuildMats "BUILD MATERIALS" width:160 height:30 align:#center offset:[0,6]
			
			label txtAbout1 "Wirecolor to Material V1.0" align:#center offset:[0,12]
			hyperLink hlinkAbout "www.SplineDynamics.com" color:(color 135 170 38) hoverColor:yellow visitedColor:(color 135 170 38) address:"http://www.splinedynamics.com" align:#center offset:[0,-2]
			
			-- *** Align multiple objects ***
			on btnBuildMats pressed do
			(			
				if (rbWorkOn.state==1 and selection.count>0) or rbWorkOn.state==2 then
				(
					undo "Wirecolor to Material" on (
						
						objArr = (if rbWorkOn.state==1 then selection else objects)
						
						if (isValidMaterialClass dplistMaterial.selection) then (
							
							-- Filter only geometry / shapes
							if rbAffect.state==1 then (
								objArr = (for obj in objArr where (superClassOf obj)==GeometryClass and obj.material==undefined collect obj) as array
							) else (
								objArr = (for obj in objArr where ((superClassOf obj)==GeometryClass or (superClassOf obj)==shape) and obj.material==undefined collect obj) as array
							)
							
							-- Get all wirecolors in objArr
							wirecolArr = #()
							for obj in objArr do (
								appendIfUnique wirecolArr obj.wirecolor
							)
							
							-- Build a material with each wirecolor
							matArr = #()
							matIdx = dplistMaterial.selection
							for n=1 to wirecolArr.count do (
								matArr[n] = createMaterial matIdx wirecolArr[n]
								matArr[n].name = ("Color "+n as string)
							)
							
							-- Assign materials
							for obj in objArr do (
								idx = findItem wirecolArr obj.wirecolor
								obj.material = matArr[idx]
							)
							messageBox (matArr.count as string + " materials created.")
							
						) else (
							messageBox "Invalid material type. Missing renderer.\nPlease choose another type."
						)
						
					)
				) else (
					messagebox "Please select objects."
				)	
			)--end on attach_byproximity
		) -- end rollout
	
		try (
			closerolloutfloater w2m_floater
			w2m_pos = w2m_floater.pos
		)catch()
		w2m_floater = newrolloutfloater "Wirecolor to Material" 200 266
		w2m_floater.pos = w2m_pos
		addrollout w2m_cont w2m_floater rolledup:false	
	)
	checkbutton 'Material_Popup' "Material ::" pos:[170,0] width: 70  height: 18  align:#left checked: true highlightColor: btnColor
	on Material_Popup changed val do 
	(	 
		Material_Popup.state = true
		rcMenu rcMapSize
		(
			menuItem Material_Null "Material_Null"
			menuItem Material_One "Material_One"
			menuItem Material_Random "Material_Random"
			menuItem Material_Gray_Standard "Material_Gray_Standard"
			menuItem Material_Gray_Physical "Material_Gray_Physical"
			menuItem Material_Specular_0 "Material_Specular_0"
			menuItem Get_Material "Get_Material"
			menuItem WireColorToMaterial "WireColorToMaterial"
			fn tryCat code = (	try(code) catch() )
			on Material_Null picked do	 tryCat( for obj in selection do  ($.mat = null) )
			on Material_One picked do	  tryCat( $.mat = null	; $.wirecolor = color (random 0 255) (random 0 255) (random 0 255) )
			on Material_Random picked do	 tryCat(	for obj in selection do (obj.wirecolor = color (random 0 255) (random 0 255) (random 0 255)) )
			on Material_Gray_Standard picked do tryCat( $.material = StandardMaterial specularLevel:57 glossiness:22 )
			on Material_Gray_Physical picked do tryCat( $.material = Physical_Material roughness:0.6  )
			on Material_Specular_0 picked do tryCat(for obj in Selection do ( if obj.material as string == "Standardmaterial:Standard__Legacy" then obj.material.specularLevel = 0 ; else obj.material.roughness = 1 )) 
			on Get_Material picked do  tryCat(FN_getMaterial() )
			on WireColorToMaterial picked do tryCat( FN_WireColorToMaterial() )
		)
	popUpMenu rcMapSize
	)	 
		
	-- ■■■■■■■■■■■■■■■■■■■■■■ OpenForderDrop ■■■■■■■■■■■■■■■■■■■■■■	
		
	checkbutton 'OpenForder_Popup' "OpenForder ::" pos:[250,0] width: 80 height: 18  align:#left checked: true highlightColor: btnColor
	on OpenForder_Popup changed val do 
	(	 
		OpenForder_Popup.state = true
		rcMenu rcMapSize
		(
			menuItem OpenForder_Root "Root"
			menuItem OpenForder_AutoBack "AutoBack"
			menuItem OpenForder_Appdata "Appdata"
			menuItem OpenForder_ApplicationPlugins "ApplicationPlugins"
			menuItem OpenForder_StartUp "StartUp"
			menuItem OpenForder_Dropbox "Dropbox"
			menuItem OpenForder_Temp "c:/Temp"
			on OpenForder_Root picked do	 (	shelllaunch "c:\\windows\\explorer" (maxfilepath) )
			on OpenForder_AutoBack picked do	  (	forder_path = "C:\Users\\" + sysInfo.username +  "\Documents\\" + "3ds Max " + (MaxVersion())[8] as string +"\autoback\\" ; shelllaunch "c:\\windows\\explorer" (forder_path)   )
			on OpenForder_Appdata picked do	 (	forder_path = "C:\Users\\" + sysInfo.username +"\AppData\Local\Autodesk\3dsMax" ; shelllaunch "c:\\windows\\explorer" (forder_path)   )
			on OpenForder_ApplicationPlugins picked do (	forder_path ="C:\Program Files\Autodesk\3ds Max 2022\ApplicationPlugins" ;	shelllaunch "c:\\windows\\explorer" (forder_path)   )
			on OpenForder_StartUp picked do (	forder_path = scriptsPath + "Startup\\"  ; shelllaunch "c:\\windows\\explorer" (forder_path)   )
			on OpenForder_Dropbox picked do (	forder_path = "C:\Users\\" + sysInfo.username +  "\Dropbox\MyScriptUI\Script" ; shelllaunch "c:\\windows\\explorer" (forder_path)   )
			on OpenForder_Temp picked do  (	forder_path = "C:\Temp\\" ; shelllaunch "c:\\windows\\explorer" (forder_path)   )
		)
	popUpMenu rcMapSize
	)

	-- ■■■■■■■■■■■■■■■■■■■■■■ RenderUV_Popup ■■■■■■■■■■■■■■■■■■■■■■	
	fn FN_RenderUV TexSize = (
		try
		(
			max create mode
			modPanel.addModToSelection (Unwrap_UVW ()) ui:on
			$.modifiers[Unwrap_UVW].renderuv_width = TexSize
			$.modifiers[Unwrap_UVW].renderuv_height = TexSize
			$.modifiers[Unwrap_UVW].renderuv_fillmode = 0
			$.modifiers[Unwrap_UVW].renderuv_seamColor = green
			$.modifiers[Unwrap_UVW].renderuv_showframebuffer = on
			$.modifiers[Unwrap_UVW].renderuv_force2sided = false
			$.modifiers[Unwrap_UVW].renderuv_fillColor = black
			$.modifiers[Unwrap_UVW].renderuv_showoverlap = false
			$.modifiers[Unwrap_UVW].renderuv_overlapColor = red
			$.modifiers[Unwrap_UVW].renderuv_edgeColor = white
			$.modifiers[Unwrap_UVW].renderuv_visibleedges = true
			$.modifiers[Unwrap_UVW].renderuv_invisibleedges = false
			$.modifiers[Unwrap_UVW].renderuv_seamedges = false
		
			uvSavePath = "C:/Temp/" + $.name + ".png"
			uvRenderPath = uvSavePath
			$.modifiers[Unwrap_UVW].renderUV uvSavePath
			deleteModifier $ 1 
			forder_path = "C:\Temp\\" ; shelllaunch "c:\\windows\\explorer" (forder_path)	
		)
		catch( print"Select some object")	)
		
	checkbutton 'RenderUV_Popup' "RenderUV ::" pos:[340,0] width: 80 height: 18  align:#left checked: true highlightColor: btnColor
	on RenderUV_Popup changed val do 
	(	 
		RenderUV_Popup.state = true
		rcMenu rcMapSize
		(
			menuItem RenderUV256 "256"
			menuItem RenderUV512 "512"
			menuItem RenderUV1024 "1024"
			menuItem RenderUV2048 "2048"
			menuItem RenderUV4096 "4096"

			on RenderUV256 picked do	 ( FN_RenderUV(256)  )
			on RenderUV512 picked do	  ( FN_RenderUV(512)  )
			on RenderUV1024 picked do	( FN_RenderUV(1024)  )
			on RenderUV2048 picked do  ( FN_RenderUV(2048)  )
			on RenderUV4096 picked do  ( FN_RenderUV(4096)  )

		)
	popUpMenu rcMapSize
	)
		
	-- ■■■■■■■■■■■■■■■■■■■■■■ Display_Popup ■■■■■■■■■■■■■■■■■■■■■■	
		
	checkbutton 'Display_Popup' "Display ::" pos:[430,0] width: 80 height: 18  align:#left checked: true highlightColor: btnColor
	on Display_Popup changed val do 
	(	 
		Display_Popup.state = true
		rcMenu rcMapSize
		(
			menuItem Display_PopupDefault "Default"
			menuItem Display_PopupFlat "Flat"
			menuItem Display_PopupHighQuality "HighQuality"
			menuItem Display_PopupPerfomance "Perfomance"
			menuItem Display_PopupViewportLight1 "ViewportLight1"
			menuItem Display_PopupViewportLight2 "ViewportLight2"
			menuItem Display_PopupShawShade "ShawShade"

			on Display_PopupDefault picked do	 ( actionMan.executeAction -844228238 "13"  ; actionMan.executeAction 0 "63566" )  -- Views: Default Shading  Viewport Lighting and Shadows: Standard
			on Display_PopupFlat picked do	  ( actionMan.executeAction -844228238 "13"  ; actionMan.executeAction 0 "554")  -- Views: Viewport Visual Style Consistent Colors
			on Display_PopupHighQuality picked do ( actionMan.executeAction 0 "63566" ; actionMan.executeAction -844228238 "12" ) -- Viewport Lighting and Shadows: High Quality
			on Display_PopupPerfomance picked do  ( actionMan.executeAction 0 "63566" ; actionMan.executeAction -844228238 "14"  ) -- Viewport Lighting and Shadows: Performance
			on Display_PopupViewportLight1 picked do ( (NitrousGraphicsManager.GetActiveViewportSetting()).DefaultLightMode = #OneLight )
			on Display_PopupViewportLight2 picked do   ( (NitrousGraphicsManager.GetActiveViewportSetting()).DefaultLightMode = #TwoLights)
			on Display_PopupShawShade picked do   (try($.EditablePoly.ToggleShadedFaces ()) catch ())
		)
	popUpMenu rcMapSize
	)
	-- ■■■■■■■■■■■■■■■■■■■■■■ Selection_Popup ■■■■■■■■■■■■■■■■■■■■■■	
	checkbutton 'Selection_Popup' "Selection ::" pos:[520,0] width: 80 height: 18  align:#left checked: true highlightColor: btnColor
	on Selection_Popup changed val do 
	(	 
		Selection_Popup.state = true
		rcMenu rcMapSize
		(
			menuItem Selection_PopupHighlight "Highlight"
			menuItem Selection_PopupBracket "Bracket"

			on Selection_PopupHighlight picked do	 (actionMan.executeAction 0 "470") -- Tools: Viewport Selection Show Selection Highlight Toggle
			on Selection_PopupBracket picked do	 (actionMan.executeAction 0 "370")  -- Tools: Viewport Selection Show Selection Bracket Toggle

		)
	popUpMenu rcMapSize
	)
			
	-- ■■■■■■■■■■■■■■■■■■■■■■Snap ■■■■■■■■■■■■■■■■■■■■■■	

	local snapcolor = (color 100 170 100)
-- 	label 'Snap_lbl' "Snap:"  pos:[620,5] width:30 height:20 
	checkbutton 'Snap_Grid' "Grid" pos:[650,0] width:25 height:25 checked: false highlightColor:snapcolor iconName:"SnapTools/MaxSDK/Grid/GridLines" tooltip:"Grid"  iconSize:[20,20]
	checkbutton 'Snap_Ver' "Ver" pos:[675,0] width:25 height:25 checked: false highlightColor:snapcolor 	iconName:"CommandPanel/Modify/ModifierStack/VertexStack" tooltip:"Vertex"  iconSize:[20,20]
	checkbutton 'Snap_Edge' "Edge" pos:[700,0] width:25 height:25 checked: false highlightColor:snapcolor iconName:"CommandPanel/Modify/ModifierStack/EdgeStack" tooltip:"Edge"  iconSize:[20,20]
	checkbutton 'Snap_Face' "Face" pos:[725,0] width:25 height:25 checked: false highlightColor:snapcolor iconName:"CommandPanel/Modify/ModifierStack/FaceStack" tooltip:"Face"  iconSize:[20,20]
	checkbutton 'Snap_Mid' "Mid" pos:[750,0] width:25 height:25 checked: false highlightColor:snapcolor iconName:"SnapTools/MaxSDK/Xmesh/Midpoint" tooltip:"Midpoint"  iconSize:[20,20]

	fn off_State = 
	(
		Snap_Grid.state = false
		Snap_Ver.state = false	 
		Snap_Edge.state = false
		Snap_Face.state = false
		Snap_Mid.state = false
		
		snapmode.setOSnapItemActive 4 1 false
		snapmode.setOSnapItemActive 7 1 false
		snapmode.setOSnapItemActive 7 2 false
		snapmode.setOSnapItemActive 7 3 false
		snapmode.setOSnapItemActive 7 4 false
		snapmode.setOSnapItemActive 7 5 false
		snapmode.setOSnapItemActive 7 6 false
	)

	fn on_State snapValue = 
	(
		off_State()
		snapMode.active = true
		snapValue.state = true
		snapModSet = case snapValue of
		(
			Snap_Grid: snapmode.setOSnapItemActive 4 1 true 
			Snap_Ver:snapmode.setOSnapItemActive 7 1 true
			Snap_Edge: snapmode.setOSnapItemActive 7 3 true
			Snap_Face: snapmode.setOSnapItemActive 7 5 true
			Snap_Mid: snapmode.setOSnapItemActive 7 4 true
		)
	)

	fn chk_state = 
	(
		if snapmode.getOSnapItemActive 4 1 == true then 	(Snap_Grid.state = true 	 )
		if snapmode.getOSnapItemActive 7 1 == true then	(Snap_Ver.state = true 	 ) 
		if snapmode.getOSnapItemActive 7 5 == true then 	(Snap_Edge.state = true 	 )
		if snapmode.getOSnapItemActive 7 3  == true then 	(Snap_Face.state = true 	 )
		if snapmode.getOSnapItemActive 7 4 == true then 	(Snap_Mid.state = true 	 )
	)

	on Snap_Grid changed val do (on_State(Snap_Grid) )
	on Snap_Ver changed val do (on_State(Snap_Ver) )
	on Snap_Edge changed val do (on_State(Snap_Edge) )
	on Snap_Face changed val do (on_State(Snap_Face) )
	on Snap_Mid changed val do (on_State(Snap_Mid) )
	

	-- ■■■■■■■■■■■■■■■■■■■■■■ Ribbon ■■■■■■■■■■■■■■■■■■■■■■	

	
-- 	button Expert_Toggle ""pos:[850,0] width:30 height: 18  align:#left checked: true  iconName:"MainUI/ToggleRibbon"  iconSize:[15,15]
-- 	on Expert_Toggle pressed do (actionMan.executeAction 60545 "26914"  ) -- Ribbon: Show Ribbon 
	
	checkbutton 'Ribbon_Popup' "Ribbon ::" pos:[880,0] width: 80 height: 18  align:#left checked: true highlightColor: btnColor
	on Ribbon_Popup changed val do 
	(	 
		Ribbon_Popup.state = true
		rcMenu rcMapSize
		(
			menuItem Ribbon_PopupShowRibbon  "Show Ribbon "
			menuItem Ribbon_PopupPolyDrawPickNode "PolyDrawPickNode"
			menuItem Ribbon_PopupPlane "Plane"
			on Ribbon_PopupShowRibbon picked do	 (actionMan.executeAction 60545 "26914"  ) -- Ribbon: Show Ribbon 
			on Ribbon_PopupPolyDrawPickNode picked do	 (	macros.run "PolyTools" "PolyDrawTypeSurface" ;	macros.run "Ribbon - Modeling" "PolyDrawPickButton" ;	PolyBoost.PolyDrawPickNode()	)
			on Ribbon_PopupPlane picked do	 (  fn setSegs n = (n.lengthsegs=1 ; n.widthsegs=1 ) ;   StartObjectCreation Plane newNodeCallback:setSegs ;	maxOps.autoGrid = true )
		)
	popUpMenu rcMapSize
	)
	
	-- ■■■■■■■■■■■■■■■■■■■■■■ Interface ■■■■■■■■■■■■■■■■■■■■■■	
	checkbutton 'Ribbon_btn' ""pos:[970,0] width:25 height: 25 align:#left checked: true  iconName:"MainUI/ToggleRibbon"  iconSize: iconSize
	checkbutton 'Interface_Popup' "Interface ::" pos:[1000,0] width: 25 height: 25 align:#left checked: true  iconName:"CommandPanel/Display"  iconSize: iconSize
	checkbutton 'Isolated_btn' "Isolated ::" pos:[1030,0] width: 25 height: 25 align:#left checked: true  iconName:"StatusBar\StatusPanel/IsolateSelection"  iconSize: iconSize
	
	fn ExpertFN = (
		try( 
		if trackbar.visible  == true then 
		(	Interface_Popup.state = true ; max hide main toolbar toggle ; trackbar.visible = false ; timeSlider.setVisible off ; MaxRibbon.ShowRibbon false ; cui.commandPanelOpen = on ; statusPanel.visible = off )
		else 
		(	Interface_Popup.state = false ; cui.showToolbar "Main Toolbar" ; trackbar.visible = true ; timeSlider.setVisible on ; MaxRibbon.ShowRibbon true ; cui.commandPanelOpen = on ; statusPanel.visible = on ) )
		catch()
	)
	on Ribbon_btn changed val do ( if MaxRibbon.IsRibbonOpen() == false then (MaxRibbon.ShowRibbon true )else (MaxRibbon.ShowRibbon false) )
	on Interface_Popup changed val do (	 ExpertFN() )	
	on Isolated_btn changed val do (  if IsolateSelection.IsolateSelectionModeActive() == True then IsolateSelection.ExitIsolateSelectionMode() else IsolateSelection.EnterIsolateSelectionMode() )
	
	on MaxTUI_Top open do
	(
		try ( if trackbar.visible  == true then Interface_Popup.state = false else Interface_Popup.state = true) catch () 
		try ( if IsolateSelection.IsolateSelectionModeActive() == false then Isolated_btn.state = false else Isolated_btn.state = true ) catch() 
		try ( if MaxRibbon.IsRibbonOpen() == false then Ribbon_btn.state = false else Ribbon_btn.state = true ) catch()
		try ( chk_state() )  catch ()
		snapMode.type  = #3D
		snapMode.toFrozen = true
		snapMode.axisConstraint = true
		snapMode.display = true
		snapMode.displayRubberBand = true

	)
	
-- 	button Close_btn  "X"width:20 height:20  pos:[1300,0] iconName:"RenderFrameWindow/ClearGeometryCache" tooltip:"Close" iconSize:[16,16] 
-- 	on Close_btn pressed do (	try (cui.unregisterDialogBar MaxTUI_Top) catch() ; 	try (destroydialog MaxTUI_Top) catch() )
)


createDialog MaxTUI_Top style:#(#style_border,#style_sysmenu, #style_minimizebox,#style_maximizebox)
cUI.RegisterDialogBar MaxTUI_Top style:#(#cui_dock_top)
cui.dockDialogBar MaxTUI_Top #cui_dock_top

)

)
macros.run "#MyUI" "MaxTUI_Macro"
