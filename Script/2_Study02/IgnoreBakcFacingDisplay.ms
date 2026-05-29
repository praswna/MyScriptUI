global IgnoreBakcFacingDisplay
	global IgnoreBakcFacingDisplay_Text
	IgnoreBakcFacingDisplay_Text =""


	
	if $.ignoreBackfacing  == false then 
	(
		$.ignoreBackfacing = true
		IgnoreBakcFacingDisplay_Text = "Ignore Backfacing"
		print IgnoreBakcFacingDisplay_Text	)
	else if $.ignoreBackfacing  == true then 
	(	$.ignoreBackfacing = false
		print "ignoreBackfacing : Off"	)
		
	unregisterRedrawViewsCallback IgnoreBakcFacingDisplay
	fn IgnoreBakcFacingDisplay =
	(	
		wPos2 = gw.getWinSizeX() / 50 -- horizontal position max = gw.getWinSizeX() 0 is left
		hPos2 =  gw.getWinSizeY() / 1.12  -- vertical position max = gw.getWinSizeY() . 0 is lower left

		gw.htext [wPos2,hPos2,0] (IgnoreBakcFacingDisplay_Text as string) color: yellow
		gw.updateScreen() 
	)
	
	RegisterRedrawViewsCallback IgnoreBakcFacingDisplay