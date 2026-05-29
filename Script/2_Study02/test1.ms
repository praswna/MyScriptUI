macroScript test1
category:"test1"
toolTip:"Move Selected Vertices with Mouse"
(
        selectedVerts = polyOp.getVertSelection $     
        
		if initialMousePos == undefined do  -- ? ?? ?????? ??
        (
            initialMousePos = mouse.pos  -- ?? ?? ??? ??? ??
        )

            currentMousePos = mouse.pos
            

            deltaX = currentMousePos.x - initialMousePos.x
            deltaY = currentMousePos.y - initialMousePos.y
            

            format "deltaX: % deltaY: %\n" (deltaX * 0.1) (-deltaY * 0.1)
            

            move $.selectedVerts [deltaX * 0.1, -deltaY * 0.1, 0]
            

 
            

            sleep 0.05
        
	)