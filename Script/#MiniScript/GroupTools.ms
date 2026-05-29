try (DestroyDialog GroupToolsRollout) catch()
rollout GroupToolsRollout "Group Tools"  width:120
(
	group""(
	button 'btn_Group' "Group" 
	button 'btn_Ungroup' "Ungroup"  )
	group""(
    button 'btn_OpenGroup' "Open Group" 
    button 'btn_CloseGroup' "Close Group" )
	group""(
    button 'btn_attach' "Attach Group" 
    button 'btn_detach' "Detach Group" )
    
	
	on btn_Group pressed do
    (
        try
        (
          max group group 
        )
        catch()
    )
	
    on btn_Ungroup pressed do
    (
        try
        (
            max group ungroup
        )
        catch()
    )
	
    on btn_OpenGroup pressed do
    (
        try
        (
            max group open
        )
        catch()
    )
    
    on btn_CloseGroup pressed do
    (
        try
        (
            max group close
        )
        catch()
    )
    
	    on btn_attach pressed do
    (
        try
        (
            max group attach	
        )
        catch()
    )
	    on btn_detach pressed do
    (
        try
        (
            max group detach	
        )
        catch()
    )
	


)

createDialog GroupToolsRollout pos:[( mouse.screenpos.x - 190 ) ,( mouse.screenpos.y + 0 )]