fn MaterialWindowFn =(
	if MatEditor.isOpen() == false then MatEditor.Open() else MatEditor.Close() 
	fn Reset_Winsdow_FN winsdow_name child_num w_pos h_pos w_size h_size =	(
		for child in (windows.getChildrenHWND 0 ) where (child[child_num] == winsdow_name)  do                
		(
		windPosAndSize = windows.getWindowPos child[1]
		windows.setWindowPos child[1] w_pos h_pos w_size h_size true )	)
-- 	Reset_Winsdow_FN  "Slate Material Editor" 5 2330 200 1500 800 
		)

MaterialWindowFn()