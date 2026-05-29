try (DestroyDialog MarmosetAutoRenamer) catch()
rollout MarmosetAutoRenamer "Marmoset Auto Renamer" width:200--width:150 height:368
(
	group""(

	button Renamer_btn "Rename"  width:150 hight:150
	checkbox hideObj "hide" align:#right
		)
	
	group""(
	label 'high_name' "high_name" 	across:2
	label 'low_name' "low_name" 
	editText 'high_txt' "" 	across:2
	editText 'low_text' "" 
	button 'high_btn' "highRename" across:2
	button 'low_btn' "lowRename" 
		
	)

	on Renamer_btn pressed do 
	(
		LcT = getLocalTime() 
		h = ((LcT[5] * 60) * 60)
		m = (LcT[6] * 60)
		s = (LcT[7]) 
		t = (h + m +  s) as string
		sel = selection 
		if sel.count == 2 then 
		(
			if sel[1].mesh.numfaces > sel[2].mesh.numfaces then 
			(
				sel[1].name = t + "_high"
				sel[2].name = t + "_low"
				high_txt.text = t + "_high"
				low_text.text = t + "_low"
			)
			else 
			(
				sel[1].name = t + "_low"
				sel[2].name = t + "_high"
				high_txt.text = t + "_high"
				low_text.text = t + "_low"
			)
		if hideObj.state == true then 
		(	select sel
			max hide selection	)
	)
		select sel
-- 		max hide selection
	)
	
	on high_btn pressed do (	for obj in selection do obj.name = high_txt.text 	)
	on low_btn pressed do (	for obj in selection do obj.name = low_text.text 	)
)
	
createDialog MarmosetAutoRenamer pos:[( mouse.screenpos.x - 0 ),( mouse.screenpos.y - 0 )]
-- cUI.RegisterDialogBar MarmosetAutoRenamer 
-- cui.FloatDialogBar MarmosetAutoRenamer

-- cui.DockDialogBar MarmosetAutoRenamer
