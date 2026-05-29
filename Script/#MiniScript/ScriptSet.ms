-- 	
-- try (cui.unregisterDialogBar ScriptRepository) catch()
-- try (closeRolloutFloater ScriptRepository) catch()
try (DestroyDialog ScriptSet) catch()

rollout ScriptSet "ScriptSet" 
	
(
local ScriptRepository = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#ScriptRepository/"
local MaxScriptDir = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MaxScript/"
local MiniScriptDir = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MiniScript/"

group"##"(
button 'DetachElements' "DetachElements"height:15 align:#left	
button 'Copitor_v3' "Copitorv3 " height:15 align:#left
	
)
group"#"(

button 'DetachSplines' "DetachSplines"height:15 align:#left	
button 'FractureVoronoi' "FractureVoronoi" height:15 align:#left
button 'SplineFibers' "SplineFibers" height:15 align:#left
button 'VertexCleaner' "VertexCleaner" height:15 align:#left
button 'LoopRegularizer' "LoopRegularizer" height:15 align:#left

button 'pivot_by_two_select_vertexs' "pivot_by_two_select_vertexs" height:15 align:#left
button 'ThreePtAlign' "3Pt Align" height:15 align:#left

)

group"UV"(
button 'UVpipe_btn' "UVpipe.R" height:15 align:#left			
button 'UVtoMESH_btn' "UVtoMESH" height:15 align:#left		
button 'TexTool_btn' "TexTool.R" height:15 align:#left	
button 'TD_tool' "TexelDensity tool" height:15 align:#left
)
group"Script"(
	
button 'BE' "BatchExport.R" height:15 align:#left
button 'Quadrify' "QuadrifyAll+" height:15 align:#left



button 'SIC_2017' "SIC2017" height:15 align:#left
button 'id_chn' "id changer " height:15 align:#left
button 'stonePlacementTools_btn' "StonePlacementTools" height:15 align:#left
button 'AssemblyTool_btn' "AssemblyTool.R" height:15 align:#left
)
group"Hair"(
button 'HairCardsTool' "HairCardsTool.R"height:15 align:#left
	)

group"Paid Script"(
button 'sbSmoothBridge_btn' "SmoothBridge.R" height:15 align:#left
button 'VoxelRemesh_btn' "VoxelRemesh.R" height:15 align:#left	
button 'QuadRemesher_btn' "QuadRemesher.R" height:15 align:#left	
button 'VertexNormalToolkit_btn' "VertexNormalToolkit" height:15 align:#left	
)
group"Poly Deform"(
button 'deformededges_btn' "Deformed Edges" height:15 align:#left
)

group"Selection"(
button 'selectPolygonsByArea' "selectPolygonsByArea" height:15 align:#left
)

group"Spline"(
button 'Spline_FFD' "SplineFFD " height:15 align:#left

)
group"Vertex Index"(
button 'Show_Vertex_Index' "Show VertexIndex" height:15 align:#left
button 'Morphix.R' "Morphix" height:15 align:#left	
)

group"Render"(
button 'BatchCameraRender' "BatchCameraRender" height:15 align:#left
)


on UVpipe_btn pressed do( filein "$userscripts\\UVPipe\\UVPipe.ms")
on UVpipe_btn rightClick do (fileIn(ScriptRepository + "UVPipe.mzp"))
	
on ThreePtAlign pressed do (fileIn(ScriptRepository + "3pt_align.mcr") )
on pivot_by_two_select_vertexs pressed do (fileIn(ScriptRepository + "pivot_by_2_vertex_v0.2.mcr") )

on BatchCameraRender pressed do ( fileIn(ScriptRepository + "BatchCameraRender\batchcamerarender_1.18.ms") ) 

on LoopRegularizer pressed do ( fileIn(ScriptRepository + "LoopRegularizer.ms") ) 
on UVtoMESH_btn pressed do ( fileIn(ScriptRepository + "UVtoMESH_02.ms") ) 

on HairCardsTool pressed do ( try(macros.run "MLtools" "HairCardsTool" ) catch() )
on HairCardsTool rightClick do ( fileIn(ScriptRepository + "HairCardsTool-v0-9-98/" + "install.mse") )
		
on Show_Vertex_Index pressed do 		( fileIn(ScriptRepository + "SLscripts-Show_Vertex_Index_dw.ms") )			

on selectPolygonsByArea pressed do		( fileIn(ScriptRepository + "selectPolygonsByArea.mse") )			
on deformededges_btn pressed do		( fileIn(ScriptRepository + "bga_deformededges_v1.1.ms") )		

on DetachElements pressed do		( fileIn(ScriptRepository + "Detach_Elements.ms") )
on DetachSplines pressed do		( fileIn(MiniScriptDir + "DetachSplines.ms") )

on BE pressed do( try (macros.run "Batch Exporter Importer" "openBatchExporterImporter") catch() )
on BE rightClick do		( fileIn (ScriptRepository + "josbalcaen_batch_exporter_importer.mzp"))
	
on TexTool_btn pressed do		(try( macros.run "TexTools" "TexTools") catch () )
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
on VertexCleaner pressed do		( fileIn(ScriptRepository + "ShivaTools_VertexCleaner_dw.ms") )
	
	
on AssemblyTool_btn pressed do		( try(macros.run "Utopia" "AssemblyTool" ) catch() )
on AssemblyTool_btn rightClick do		( fileIn(ScriptRepository + "AssemblyTool 1-190.mzp") )

on sbSmoothBridge_btn pressed do		(try(modPanel.addModToSelection (sbSmoothBridge ()) ui:on) catch() ) 
on sbSmoothBridge_btn rightClick do		
	(
	SB_path = ScriptRepository + "SmoothBridge-v2.1-2015-2022.zip"
		shelllaunch SB_path ""
	)

on VoxelRemesh_btn pressed do		(try(VoxelRemesh ()) catch() )
on VoxelRemesh_btn rightClick do 	(
		VR_path = ScriptRepository + "uploads_files_2357193_Voxel+Remesh+v1.01.zip"
		shelllaunch VR_path ""	
	)
	
on QuadRemesher_btn pressed do ( try (fileIn ((getDir #userScripts)+"\\QuadRemesher_1_3\\QuadRemesher.ms") ) catch() )
on QuadRemesher_btn rightClick do ( fileIn(ScriptRepository + "QuadRemesher_1.3.0_3dsMax.mzp") )

on VertexNormalToolkit_btn pressed do ( fileIn(ScriptRepository + "vnt_1_29.mzp") )

on Morphix pressed do 		( MvHmorphix.OpenDialog() )		
on Morphix rightClick do 		( fileIn(ScriptRepository + "MvH Tools Morphix.mse") )			



)
	
createDialog ScriptSet  pos:[( mouse.screenpos.x - 190 ) ,( mouse.screenpos.y - 300 )]
-- cUI.RegisterDialogBar ScriptRepository 
-- cui.FloatDialogBar ScriptRepository 