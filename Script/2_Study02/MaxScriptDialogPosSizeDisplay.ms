LayerExplorer = SceneExplorerManager.GetExplorerPosition "Layer Explorer"
LayerExplorer = LayerExplorer as string
LayerExplorer = substituteString LayerExplorer "[" ""
LayerExplorer = substituteString LayerExplorer "]" ""
LayerExplorerArr = filterString LayerExplorer ",."

try (DestroyDialog MaxScriptDialogPosSizeDisplay) catch()
rollout MaxScriptDialogPosSizeDisplay "MaxScriptDialogPosSizeDisplay" width: 400
(
    local MXSPosAndSizeArr 
    local ListenerdPosAndSizeArr
	local saveArr = #()
	
	label 'aaa' "" across:5 
	label 'x' "x" 
	label 'y' "y"
	label 'w' "w" 
	label 'h' "h"
	
    label 'MXS_SciTEWindow' "MXS" across:5
    label 'MXS_SciTEWindow_x' 
    label 'MXS_SciTEWindow_y' 
	label 'MXS_SciTEWindow_w' 
	label 'MXS_SciTEWindow_h' 

    label 'MAXScriptListener' "MXS Listener" across:5
    label 'MAXScriptListener_x'
    label 'MAXScriptListener_y' 
	label 'MAXScriptListener_w' 
	label 'MAXScriptListener_h' 
	
	label 'Layer Explorer' "LayerExplorer" across:5
    label 'LayerExplorerArr_x'
    label 'LayerExplorerArr_y' 
	label 'LayerExplorerArr_w' 
	label 'LayerExplorerArr_h' 
	
    
	button 'SaveDialog' "Save"  across:3
	button 'UpdateValue' "Update" 
	button 'LoadDialog' "Load"
	
	fn getWindowPosition = 
	(
	-- MXS_SciTEWindow ????? ?? ?? ????
        for child in (windows.getChildrenHWND 0) where (child[4] == "MXS_SciTEWindow") do 
        (
            MXSPosAndSize = windows.getWindowPos child[1]
			MXSPosAndSize = MXSPosAndSize as string
			MXSPosAndSize = substituteString MXSPosAndSize "Box2" ""
			MXSPosAndSize = substituteString MXSPosAndSize ")" ""
			MXSPosAndSize = substituteString MXSPosAndSize "(" ""
            MXSPosAndSizeArr = filterString MXSPosAndSize " "
            
            -- X, Y ?? ????
            MXS_SciTEWindow_x.text = MXSPosAndSizeArr[1]
            MXS_SciTEWindow_y.text = MXSPosAndSizeArr[2]
			MXS_SciTEWindow_w.text = MXSPosAndSizeArr[3]
			MXS_SciTEWindow_h.text = MXSPosAndSizeArr[4]
        )

        -- MAXScript Listener ????? ?? ?? ????
        for child in (windows.getChildrenHWND 0 parent:#max) where (child[5] == "MAXScript Listener") do
        (
            ListenerdPosAndSize = windows.getWindowPos child[1]
			ListenerdPosAndSize = ListenerdPosAndSize as string
			ListenerdPosAndSize = substituteString ListenerdPosAndSize "Box2" ""
			ListenerdPosAndSize = substituteString ListenerdPosAndSize ")" ""
			ListenerdPosAndSize = substituteString ListenerdPosAndSize "(" ""
            ListenerdPosAndSizeArr = filterString ListenerdPosAndSize " "
            
            -- X, Y ?? ????
            MAXScriptListener_x.text = ListenerdPosAndSizeArr[1]
            MAXScriptListener_y.text = ListenerdPosAndSizeArr[2]
			MAXScriptListener_w.text = ListenerdPosAndSizeArr[3]
			MAXScriptListener_h.text = ListenerdPosAndSizeArr[4]
        )	
		
	
		LayerExplorerArr_x.text = LayerExplorerArr[1] 
		LayerExplorerArr_y.text = LayerExplorerArr[2] 
		LayerExplorerArr_w.text = LayerExplorerArr[3] 
		LayerExplorerArr_h.text = LayerExplorerArr[4] 
		
		join saveArr MXSPosAndSizeArr
		join saveArr ListenerdPosAndSizeArr
		join saveArr LayerExplorerArr
		
	)
	
	
	fn SaveFileComments =    -- ?? ???? ???? ???
    (
		fileProperties.addProperty #summary "Comments" ""
        fileProperties.addProperty #summary "Comments" (saveArr as string)
    )
	
	fn LoadFileComments =
	(
		FileComments = fileProperties.getPropertyValue #summary 3
		FileComments = substituteString FileComments "#" ""
		FileComments = substituteString FileComments ")" ""
		FileComments = substituteString FileComments "(" ""
		FileComments = substituteString FileComments "\"" ""
		FileComments = substituteString FileComments " " ""
		
		

		FileCommentsArr = filterString FileComments ","

		for child in (windows.getChildrenHWND 0) where (child[4] == "MXS_SciTEWindow")  do 
		(
-- 			UIAccessor.CloseDialog child[1]
-- 			actionMan.executeAction 0 "40839"  -- MAX Script: MAXScript Editor
			windows.setWindowPos child[1] (FileCommentsArr[1] as integer) (FileCommentsArr[2] as integer) (FileCommentsArr[3] as integer) (FileCommentsArr[4] as integer) true 
		)
		
		for child in (windows.getChildrenHWND 0 parent:#max) where (child[5] == "MAXScript Listener")  do 
		(
-- 			UIAccessor.CloseDialog child[1]
-- 			actionMan.executeAction 0 "40472"  -- MAX Script: MAXScript Listener
			windows.setWindowPos child[1] (FileCommentsArr[5] as integer) (FileCommentsArr[6] as integer) (FileCommentsArr[7] as integer) (FileCommentsArr[8] as integer) true 
		) 
	) 
	
    on MaxScriptDialogPosSizeDisplay open do ( getWindowPosition())
	on UpdateValue pressed do ( getWindowPosition() )
		
	on SaveDialog pressed do ( SaveFileComments() )
	on LoadDialog pressed do ( LoadFileComments() )
	
	
)

CreateDialog MaxScriptDialogPosSizeDisplay
