try (DestroyDialog SplineSet) catch()
rollout SplineSet "SplineSet" 
(
group"SplineSet"(
	button 'Edit_Spline_btn' "Edit Spline" height:15 align:#left    
	button 'Sweep_btn' "Sweep"  align:#left height:15

	button 'OptimizeSpline_btn' "OptimizeSpline" align:#left height:15    
	button 'NormalizeSpline2_btn' "NormalizeSpline2" align:#left height:15
	button 'TurnToPoly_btn' "TurnToPoly" align:#left height:15
		
	button 'Lathe_btn' "Lathe" align:#left height:15      
	button 'CrossSection_btn' "CrossSection" align:#left height:15
	button 'SplineIK_btn' "Spline IK" align:#left height:15
	button 'PathDeform1_btn' "PathDeform1" align:#left height:15    
	button 'PathDeform2_btn' "PathDeform2" align:#left height:15 )

	fn chkSpline = 
	(
		if classOf $.baseobject == Line then
		(
			max modify mode
			modPanel.setCurrentObject $.baseobject
		)	
		else()
	)
	
	on Edit_Spline_btn pressed do	( try(modPanel.addModToSelection (Edit_Spline ()) ui:on) catch()	)
	on Sweep_btn pressed do		
	(
		modPanel.addModToSelection (Sweep ()) ui:on
		$.modifiers[#Sweep].CurrentBuiltInShape = 2

	)
		
		
	on OptimizeSpline_btn pressed do		( try(modPanel.addModToSelection (Optimize_Spline ()) ui:on ) catch()	)
	on TurnToPoly_btn pressed do		( try(modPanel.addModToSelection (Turn_to_Poly ()) ui:on)catch()	)
	on NormalizeSpline2_btn pressed do		( try(modPanel.addModToSelection (Normalize_Spline2 ()) ui:on)catch()	)
	on Lathe_btn pressed do		( try(modPanel.addModToSelection (Lathe ()) ui:on)catch()	)
	on CrossSection_btn pressed do		( try(modPanel.addModToSelection (CrossSection ()) ui:on)catch()	)
	on SplineIK_btn pressed do		( try(modPanel.addModToSelection (Spline_IK_Control ()) ui:on) catch()	)
	on PathDeform1_btn pressed do		( try(modPanel.addModToSelection (PathDeform ()) ui:on)catch()	)
	on PathDeform2_btn pressed do		( try(modPanel.addModToSelection (Path_Deform2 ()) ui:on)catch()	)

	
)
createDialog SplineSet pos:[( mouse.screenpos.x - 180 ), ( mouse.screenpos.y + 0 )]