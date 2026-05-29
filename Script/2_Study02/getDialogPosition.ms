LayerExplorer = SceneExplorerManager.GetExplorerPosition "Layer Explorer"
LayerExplorer = LayerExplorer as string
LayerExplorer = substituteString LayerExplorer "[" ""
LayerExplorer = substituteString LayerExplorer "]" ""
LayerExplorerArr = filterString LayerExplorer ",."

try (DestroyDialog unnamedRollout) catch()
rollout unnamedRollout "Untitled" width: 400
(
    local MXSPosAndSizeArr 
    local ListenerdPosAndSizeArr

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
	
	label 'LayerExplorer' "LayerExplorer" across:5
    label 'LayerExplorerArr_x'
    label 'LayerExplorerArr_y' 
	label 'LayerExplorerArr_w' 
	label 'LayerExplorerArr_h' 
	
    button 'UpdateValue' "UpdateValue"

	
	fn getWindowPosition = 
	(
	-- MXS_SciTEWindow ????? ?? ?? ????
        for child in (windows.getChildrenHWND 0) where (child[4] == "MXS_SciTEWindow") do 
        (
            MXSPosAndSize = windows.getWindowPos child[1]
            MXSPosAndSizeArr = filterString (MXSPosAndSize as string) " "
            
            -- X, Y ?? ????
            MXS_SciTEWindow_x.text = MXSPosAndSizeArr[2]
            MXS_SciTEWindow_y.text = MXSPosAndSizeArr[3]
			MXS_SciTEWindow_w.text = MXSPosAndSizeArr[4]
			MXS_SciTEWindow_h.text = MXSPosAndSizeArr[5]
        )

        -- MAXScript Listener ????? ?? ?? ????
        for child in (windows.getChildrenHWND 0 parent:#max) where (child[5] == "MAXScript Listener") do
        (
            ListenerdPosAndSize = windows.getWindowPos child[1]
            ListenerdPosAndSizeArr = filterString (ListenerdPosAndSize as string) " "
            
            -- X, Y ?? ????
            MAXScriptListener_x.text = ListenerdPosAndSizeArr[2]
            MAXScriptListener_y.text = ListenerdPosAndSizeArr[3]
			MAXScriptListener_w.text = ListenerdPosAndSizeArr[4]
			MAXScriptListener_h.text = ListenerdPosAndSizeArr[5]
        )	
		

		

-- 		
		LayerExplorerArr_x.text = LayerExplorerArr[1]
		LayerExplorerArr_y.text = LayerExplorerArr[2]
		LayerExplorerArr_w.text = LayerExplorerArr[3]
		LayerExplorerArr_h.text = LayerExplorerArr[4]
				
		
	)
	
	
    on unnamedRollout open do ( getWindowPosition() )
	on UpdateValue pressed do ( getWindowPosition() )
	
	
	
)

CreateDialog unnamedRollout
