global Test111 
(
try (destroydialog Test111) catch()
   	(
        try (cui.unregisterDialogBar Test111) catch()
        try (closeRolloutFloater Test111) catch()
		Test111 = undefined
    )

rollout RolloutTest1 "MS" width:200 height:700
	(
		)
rollout RolloutTest2 "MS" width:200 height:700 
	(
		)

	
Test111 = newRolloutFloater "TestTest" 210 400
addRollout RolloutTest1 Test111 rolledUp:false border:true
addRollout RolloutTest2 Test111 rolledUp:true border:true

cui.RegisterDialogBar Test111 minSize:[210, 0] maxSize:[800, 800] style:#(#style_titlebar, #cui_floatable, #cui_dock_left, #cui_dock_right, #cui_handles) escapeEnable:false
cui.dockDialogBar Test111 #cui_dock_left
	

)