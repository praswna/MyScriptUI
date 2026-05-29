try (destroydialog X ) catch ()
rollout X "" (

	button btn "button" pos:[5,5]
	
	on x resized size do 
	(
		btn.width = size.x - 10
		btn.height = size.y - 10
	)

)
createDialog X style:#(#style_resizing, #style_titlebar, #style_border, #style_sysmenu)