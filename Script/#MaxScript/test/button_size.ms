try destroyDialog test catch()
 rollout test ""
 (
 	button btn "  Wide  "
 	slider sld range:[0,20,2]
 	
 	on sld changed val do
 	(
		local spaces = ""
 		for i = 1 to val do append spaces " "
 		btn.text = (spaces + "Wide" + spaces)
 	)
 )
 createDialog test