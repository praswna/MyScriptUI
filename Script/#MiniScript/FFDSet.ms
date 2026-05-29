try (DestroyDialog FFDSet) catch()
rollout FFDSet "FFD" 
(
	group"FFD"(
	button 'F222_btn' "FFD 2x2x2" height:15 align:#left  
	button 'F333_btn' "FFD 3x3x3" height:15 align:#left
	button 'F444_btn' "FFD 4x4x4" height:15 align:#left 
	button 'FBox_btn' "FFD Box" height:15 align:#left 	
	button 'FCyl_btn' "FFD Cylinder" height:15 align:#left 
		)
	
	on F222_btn pressed do		(modPanel.addModToSelection (FFD_2x2x2 ()) ui:on)
	on F333_btn pressed do		(modPanel.addModToSelection (FFD_3x3x3 ()) ui:on)
	on F444_btn pressed do		(	modPanel.addModToSelection (FFD_4x4x4 ()) ui:on)
		
	on FBox_btn pressed do		(	modPanel.addModToSelection (FFDBox ()) ui:on)
	on FCyl_btn pressed do		(	modPanel.addModToSelection (FFDCyl ()) ui:on)
)
createDialog FFDSet 150 200 ( mouse.screenpos.x - 180 ) ( mouse.screenpos.y + 0 ) --style:#(#style_border)