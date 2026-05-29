global PolyToolsUI_CallBack
global PDText
global PSText





fn PolyToolsUI_CallBack a b= 
	(
		CurMod =  modPanel.getCurrentObject() 
		if CurMod as string == "Editable Poly" then 
		(	
			if PolyToolsUI.PSUseSelected  == true then (PSText = "On") else (PSText = "Off") 
				
			wPos = mouse.pos .x + 30 -- horizontal position max = gw.getWinSizeX() 0 is left
			hPos = gw.getWinSizeY() - (mouse.pos .y -  30) -- vertical position max = gw.getWinSizeY() . 0 is lower left			
			gw.htext [wPos,hPos,0] (PDText as string)  color: yellow
			gw.htext [wPos+ 50,hPos,0] (PSText as string)   color: (color 155 155 155)
			gw.updateScreen() 
		)
		else () 	 
		
	)
	
	nodeVertsChange3 = nodeEventCallback selectionChanged:PolyToolsUI_CallBack
	
	
-- 	
-- 	(
-- 		SG_callBack = undefined
-- 		gc light:true	
-- 	)