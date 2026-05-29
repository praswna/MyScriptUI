try (DestroyDialog TurboSmoothPro_OPT) catch()

rollout TurboSmoothPro_OPT "TurboSmoothPro_OPT" 
(
	
	group""(
	
	checkbox 'TurboSmoothProEnabled' "Enabled" type: #integer checked:true 
		
	spinner 'spn_Iterations' "Iterations" type: #integer 
-- 	spinner 'spn_RenderIterations' "RenderIterations" type: #integer
	spinner 'spn_Crease' "Crease" type: #float
	button 'GetBtn' "Get "
		
	radiobuttons rad_buttons "Range :" labels:#("Selected", "Global") columns:2
	
	button 'SetBtn' "Set"
	

		
	)
	on GetBtn pressed do 
	(
		try(
			
		spn_Crease.value = selection[1].modifiers[#TurboSmooth_Pro].creaseValue 
		spn_Iterations.value = selection[1].modifiers[#TurboSmooth_Pro].iterations )
		catch()
	)	


	on SetBtn pressed do
    (
        try
        (
            if rad_buttons.state == 1 then -- Selected
            (
                for obj in selection where (obj.modifiers[#TurboSmooth_Pro] != undefined) do
                (
                    obj.modifiers[#TurboSmooth_Pro].enabled = TurboSmoothProEnabled.checked
                    obj.modifiers[#TurboSmooth_Pro].iterations = spn_Iterations.value
                    obj.modifiers[#TurboSmooth_Pro].creaseValue = spn_Crease.value
                )
            )
            else -- Global
            (
				TurboModGetClass = getClassInstances TurboSmooth_Pro
				print spn_Iterations.value
					
				TurboModGetClass.enabled = TurboSmoothProEnabled.checked
				TurboModGetClass.iterations = spn_Iterations.value
				TurboModGetClass.creaseValue = spn_Crease.value
                )
		)
        catch (messageBox "Error setting TurboSmooth Pro settings!" title:"Error")
	)
	
	on TurboSmoothPro_OPT open do 
	(
		try(
			
		spn_Crease.value = selection[1].modifiers[#TurboSmooth_Pro].creaseValue 
		spn_Iterations.value = selection[1].modifiers[#TurboSmooth_Pro].iterations )
		catch()
		
		)
	

)
	
createDialog TurboSmoothPro_OPT  pos:[( mouse.screenpos.x - 190 ) ,( mouse.screenpos.y + 0 )]
