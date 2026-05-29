	
-- try (cui.unregisterDialogBar Modifyer) catch()
-- try (closeRolloutFloater Modifyer) catch()
try (DestroyDialog Modifyer) catch()

rollout Modifyer "Modifyer" --width:150 height:368
(
	
	local ScriptRepository = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#ScriptRepository/"
	local MaxScriptDir = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MaxScript/"
	local MiniScriptDir = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MiniScript/"
	
	group"#"(
	button 'Edit_Poly_btn' "Edit Poly" height:15 align:#left  
	button 'Poly_Select_btn' "Poly Select" height:15 align:#left  
	button 'Smooth_btn' "Smooth" height:15 align:#left 
	button 'Dimension_btn' "Dimension" height:15 align:#left 
		
	label empty1 	
	button 'Shell_btn' "Shell" height:15  align:#left 
	button 'Shell_bvs_btn' "Shell : bvs" height:15  align:#left across:2
	spinner 'Shell_bvs_spn'  range:[0,100,10] type: #integer scale: 1 fieldWidth: 30 tooltip:"Shell_bvs_spn" align:#left 
		
	label empty11
	button 'Push_btn' "Push" height:15 align:#left
	button 'Relax_btn' "Relax" height:15 align:#left 
	button 'Bend_btn' "Bend" height:15 align:#left 
	label empty2 	
	button 'Symmetry_btn' "Symmetry" height:15 align:#left 
	button 'Mirror_btn' "Mirror" height:15  align:#left
	label empty3	
	button 'TurboSmooth_btn' "TurboSmooth" height:15  align:#left
	button 'TurboSmoothPro_btn' "TurboSmoothPro" height:15  align:#left
	label empty4
	button 'UVPro_btn' "UVPro" height:15 align:#left
	button 'UnwarpUVW_btn' "Unwrap UVW" height:15 align:#left 
	button 'UVPackMaster_btn' "UVPackMaster.R" height:15 align:#left
	label empty5
	button 'TexTool_btn' "TexTool.R" height:15 align:#left	
	

	on Poly_Select_btn pressed do  ( modPanel.addModToSelection (Poly_Select ()) ui:on )
	on Dimension_btn pressed do  ( modPanel.addModToSelection (Dimension ()) ui:on ; $.modifiers[#Dimension].uniform = on) 
	on TurboSmooth_btn pressed do  ( modPanel.addModToSelection (TurboSmooth ()) ui:on )
	on TurboSmoothPro_btn pressed do  ( modPanel.addModToSelection (TurboSmooth_Pro ()) ui:on )
	on UVPro_btn pressed do  ( modPanel.addModToSelection (Unwrap_Pro ()) ui:on )
	on Bend_btn pressed do  ( modPanel.addModToSelection (Bend ()) ui:on )	
	on Edit_Poly_btn pressed do	(modPanel.addModToSelection (Edit_Poly ()) ui:on)
	on Smooth_btn pressed do   	( modPanel.addModToSelection (smooth ()) ui:on )
		
	on Shell_btn pressed do	(modPanel.addModToSelection (Shell ()) ui:on ) 
	
	on Shell_bvs_btn pressed do	
	(
		sel = selection as array 
		
		for obj in sel do 
		(
			ShellMod = Shell()
			

			if $bvs != undefined then 
			(
				addModifier obj ShellMod 
				obj.modifiers[#Shell].Bevel = true
				obj.modifiers[#Shell].bevelShape = $bvs 
			)
			else
			(
				bvs = splineshape adaptive: on wirecolor: yellow 
				bvs.name = "bvs"
				
				newLayerbvs = LayerManager.newLayerFromName "BavelShapeSpline"
				getLayerbvs = LayerManager.getLayerFromName  "BavelShapeSpline"
				getLayerbvs.addnode bvs
				
				addNewSpline bvs
				addKnot bvs 1 #corner #line [0,10,0]
				addKnot bvs 1 #corner #line [Shell_bvs_spn.value,0,0]
				addKnot bvs 1 #corner #line [0,-10,0]
				UpdateShape bvs
				
				addModifier obj ShellMod  
				obj.modifiers[#Shell].Bevel = true
				obj.modifiers[#Shell].bevelShape = $bvs 
			)
		)
	)
	on Shell_bvs_spn changed val do 
	(
		 setKnotPoint  $bvs 1 2 [Shell_bvs_spn.value,0,0]
		 UpdateShape $bvs
	)
		
	on Push_btn pressed do	(modPanel.addModToSelection (Push ()) ui:on	)
	on Relax_btn pressed do		(modPanel.addModToSelection (Relax ()) ui:on)
		
	on UnwarpUVW_btn pressed do (modPanel.addModToSelection (Unwrap_UVW ()) ui:on)
	on UVPackMaster_btn pressed do (modPanel.addModToSelection (UVPackmaster ()) ui:on)
	on UVPackMaster_btn RightClick do ( UPM_path = ScriptRepository + "uvp-3dsmax.zip" ;  shelllaunch UPM_path "" )
		

	on Symmetry_btn pressed do		
	(
		try(
		modPanel.addModToSelection (Symmetry ()) ui:on
		$.modifiers[#Symmetry].PlanarX = on
		$.modifiers[#Symmetry].PlanarY = off
		$.modifiers[#Symmetry].PlanarZ = off
		$.modifiers[#Symmetry].PlanarFlipX = on	)
		catch (
		modPanel.addModToSelection (Symmetry ()) ui:on
		)
	)
	on Mirror_btn pressed do		(modPanel.addModToSelection (Mirror ()) ui:on)
		
	)
-- 	group"TB Pro"(
-- 	button 'TB_Render' "TB Pro Render iter4 ::" height:16  align:#left 	
		
-- 	on TB_Render pressed do
-- 	(
-- 			for obj in selection do 
-- 			(
-- 				if modPanel.setCurrentObject obj.modifiers[#TurboSmooth_Pro] == ok then 
-- 				(	
-- 					modPanel.setcurrentObject  obj.modifiers[#TurboSmooth_Pro]
-- 					obj.modifiers[#TurboSmooth_Pro].enabled = false					
-- 					obj.modifiers[#TurboSmooth_Pro].iterations = 0
-- 					obj.modifiers[#TurboSmooth_Pro].useRenderIterations = 1
-- 					obj.modifiers[#TurboSmooth_Pro].renderIterations = 4
-- 					print "TB Pro Render Iter4 OK 1 "
-- 				)
-- 				else
-- 				(
-- 					TurboPro = TurboSmooth_Pro()
-- 					addModifier obj TurboPro 
-- 					obj.modifiers[#TurboSmooth_Pro].enabled = false					
-- 					obj.modifiers[#TurboSmooth_Pro].iterations = 0
-- 					obj.modifiers[#TurboSmooth_Pro].useRenderIterations = 1
-- 					obj.modifiers[#TurboSmooth_Pro].renderIterations = 4
-- 					
-- 					obj.modifiers[#TurboSmooth_Pro].creaseSmmoothingGroups = 1
-- 					obj.modifiers[#TurboSmooth_Pro].creaseVertexWeights = 0
-- 					obj.modifiers[#TurboSmooth_Pro].creaseEdgeWeights = 0
-- 					obj.modifiers[#TurboSmooth_Pro].linearUVs = 1
-- 					obj.modifiers[#TurboSmooth_Pro].creaseValue = 3
-- 					print "TB Pro Render Iter4 OK 2 "
-- 				)
-- 			)

-- 	)	
-- 		
-- 	)
	
	
	group"Spline"(
		button 'Spline_Popup' "Spline ::" height:16  align:#left 
		button 'OptimizeSpline' "Optimize Spline" height:16  align:#left 

		)
	group""(
		button 'Primitive_Popup' "Primitive ::" height:16  align:#left 
		button 'Compound_Popup' "Compound ::" height:16  align:#left )
		
		
	group""(
			button 'Modifyer_Popup' "Modifyer ::" height:16  align:#left 
			button 'Divide_Popup' "Divide :: " height:16  align:#left 
			button 'Normal_Popup' "Normal :: " height:16  align:#left 
			button 'Skin_Popup' "Skin :: " height:16  align:#left )
			
	group""(
		button 'Optimizer_Popup' "Optimizer :: " height:16  align:#left )
	
	on OptimizeSpline pressed do ( modPanel.addModToSelection (Optimize_Spline ()) ui:on )	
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
		
	on TexTool_btn pressed do		(macros.run "TexTools" "TexTools")
	on TexTool_btn rightClick do		( fileIn(ScriptRepository + "TexTools_4.10.mzp") )
	
	on Divide_Popup pressed do 
	(	 
		rcMenu rcMapSize
		(
			menuItem TurboSmooth_btn "TurboSmooth" 
			menuItem OpenSubdiv_btn "OpenSubdiv" 
			menuItem Crease_btn "Crease" 
			menuItem DataChannelModifier_btn "Data Channel Modifier" 
			on TurboSmooth_btn picked do	( modPanel.addModToSelection (TurboSmooth ()) ui:on )
			on OpenSubdiv_btn picked do	( modPanel.addModToSelection (OpenSubdiv ()) ui:on )
			on Crease_btn picked do	 ( modPanel.addModToSelection (Crease ()) ui:on ; $.modifiers[#Crease].selectionoption = 3 ;	$.modifiers[#Crease].Crease = 1	)
			on DataChannelModifier_btn picked do	( modPanel.addModToSelection ( DataChannelModifier ()) ui:on	)
		)
	popUpMenu rcMapSize
	)
		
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
createDialog Modifyer pos:[( mouse.screenpos.x - 190 ),( mouse.screenpos.y + 100 )] --style:#(#style_border)
-- cUI.RegisterDialogBar Modifyer 
-- cui.FloatDialogBar Modifyer 