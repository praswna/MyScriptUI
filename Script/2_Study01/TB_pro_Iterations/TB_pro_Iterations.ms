sel = selection as Array

for obj in sel do (
	modPanel.setCurrentObject obj.modifiers[#TurboSmooth_Pro]
	obj.modifiers[#TurboSmooth_Pro].iterations = 5
	)	