	
-- try (cui.unregisterDialogBar MariusSilaghi) catch()
-- try (closeRolloutFloater MariusSilaghi) catch()
try (DestroyDialog MariusSilaghi) catch()

rollout MariusSilaghi "MariusSilaghi" --width:150 height:368
(
	
	local ScriptRepository = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#ScriptRepository/"
	local MaxScriptDir = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MaxScript/"
	local MiniScriptDir = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MiniScript/"
	
	
	group"Floating Licence"(		
		button 'ClothPro' "Cloth Pro" height:15 align:#left
		button 'TurboTri' "Turbo Tri Smooth" height:15 align:#left	)
	group""(
		button 'TBPro' "Turbo Smooth Pro" height:15 align:#left
		button 'UvPro' "UV Pro" height:15 align:#left
		button 'TurboRev' "Turbo Reverse" height:15 align:#left 	
		button 'QuadCapPro' "Quad Cap Pro" height:15 align:#left
		)
-- 	button 'Ts' "Turbo Smooth" height:15 align:#left

	group""(
	button 'PhPro' "Push Pro" height:15 align:#left
	button 'ShPro' "Shell Pro" height:15 align:#left
	button 'ContrastPro' "Contrast Pro" height:15 align:#left
	button 'RelaxPro' "Relax Pro" height:15 align:#left )

	
	on TBPro pressed do
		(
			try(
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
			
			catch ( forder_path = "C:\Users\\" + sysInfo.username +  "\Dropbox\MyScriptUI\Script\#ScriptRepository\MariusSilaghi"  ; shelllaunch "c:\\windows\\explorer" (forder_path) ) 
		)
		
	on Ts pressed do	(try(modPanel.addModToSelection (TurboSmooth ()) ui:on)  catch ())
		
	on PhPro pressed do
		(
		modPanel.addModToSelection (Push_Pro ()) ui:on
		$.modifiers[#Push_Pro].push_mask = 2
		)
	on UvPro pressed do			(modPanel.addModToSelection (Unwrap_Pro ()) ui:on)
	on ClothPro pressed do			
		(
			modPanel.addModToSelection (Clothify_Pro()) ui:on 
			try
			(
				$.showcage = off
				modPanel.setCurrentObject $.baseObject
				subobjectLevel = 4
			) 
			catch()
		)
	on ShPro pressed do			(modPanel.addModToSelection (Shell_Pro ()) ui:on)
	on TurboTri pressed do			(modPanel.addModToSelection (TurboTriSmooth ()) ui:on)
	on TurboRev pressed do			(modPanel.addModToSelection (TurboReverse ()) ui:on)
		
	on ContrastPro pressed do			(modPanel.addModToSelection (Contrast_Pro ()) ui:on)
	on RelaxPro pressed do			(modPanel.addModToSelection (Relax_Pro ()) ui:on)
	on QuadCapPro pressed do			(modPanel.addModToSelection (Quad_Cap_Pro ()) ui:on)
)
createDialog MariusSilaghi pos:[ ( mouse.screenpos.x - 190 ), ( mouse.screenpos.y + 0 ) ]
