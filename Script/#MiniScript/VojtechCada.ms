	
-- try (cui.unregisterDialogBar VojtechCada) catch()
-- try (closeRolloutFloater VojtechCada) catch()
try (DestroyDialog VojtechCada) catch()

rollout VojtechCada "VojtechCada" 
	(
		local VojtechCada_ScriptPath = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#ScriptRepository/@Vojtech_Cada/"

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
		on InsetFix_Chamfer_btn pressed do (modPanel.addModToSelection (InsetFixChamferStack() ) ui:on)
		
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
createDialog VojtechCada  pos:[ ( mouse.screenpos.x - 190 ) , ( mouse.screenpos.y + 0 ) ]
-- cUI.RegisterDialogBar VojtechCada 
-- cui.FloatDialogBar VojtechCada 