rollout grin "Creation"
(
	Group "Face"
	( 
		button btn_left "Previous" align:#left  width:120
		button btn_right "Next" align:#right offset:[0,-26.5] width:120
	)
	slider happy "Happy" orient:#vertical across:5
	slider sad "Sad" orient:#vertical
	slider oo "OO" orient:#vertical
	slider ee "EE" orient:#vertical
	slider oh "OH" orient:#vertical
)
theNewFloater = newRolloutFloater "Grinning" 300 220
addRollout grin theNewFloater