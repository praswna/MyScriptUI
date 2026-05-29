(
	global GW_displayText
	unregisterRedrawViewsCallback GW_displayText
	fn GW_displayText =
	(
		wPos = mouse.pos .x -- horizontal position max = gw.getWinSizeX() 0 is left
		hPos = gw.getWinSizeY() - mouse.pos .y -- vertical position max = gw.getWinSizeY() . 0 is lower left
		gw.htext [wPos,hPos,0] "Potatoes" color: red

		gw.updateScreen() 
	)
	registerRedrawViewsCallback GW_displayText
)
