try (destroydialog X ) catch ()
rollout X "" (
 
	dotNetControl btn "button" text:"SomeButton" height:20
 
	on X open do setFocus btn
 
	on btn KeyUp ev do (
 
		if ev.KeyCode == ev.KeyCode.s do format "Pressed Enter\n" 
 
	)
 
)
createDialog X