try (DestroyDialog CompoundSet) catch()
rollout CompoundSet "CompoundSet" 
(
	group"Compound"(
	button 'Boolean_btn' "Boolean" height:15 align:#left 
	button 'ProCutter_btn' "ProCutter" height:15 align:#left 	)

	on Boolean_btn pressed do		(boolObj.createBooleanObject $)
	on ProCutter_btn pressed do		(ProCutter.CreateCutter $ 1 False False False False False)

)
createDialog CompoundSet 150 200 ( mouse.screenpos.x - 180 ) ( mouse.screenpos.y + 0 ) --style:#(#style_border)