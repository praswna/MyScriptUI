-- print (windows.getChildrenHWND 0 parent:#max)

-- print (windows.getChildrenHWND 0 )
-- windows.clientToScreen
-- #(50662444P, 16131612P, 16131612P, "CustButton", "S.Listener", 0P, 3684584P, 3684584P)
-- #(16065754P, 16131612P, 16131612P, "CustButton", "S.Editor", 0P, 3684584P, 3684584P)
-- windows.getChildrenHWND 0 parent:#max


-- Slate Material Editor
-- windows.setWindowPos 11020088P 1910 65 1927 960 true
-- windows.getWindowPos 11020088P 
-- 
-- 
-- if MatEditor.isOpen() == false then MatEditor.Open()   
-- else MatEditor.Close() 
-- windows.setWindowPos 11020088P 1910 65 1927 960 true
-- windows.getWindowPos 11020088P 


-- windows.setWindowPos 24186322P 1910 65 1927 960 true

-- #(24710610P, 65552P, 0P, "#32770", "Edit UVWs", 3684584P, 24710610P, 24710610P)
-- #(24186322P, 65552P, 0P, "#32770", "Edit UVWs", 3684584P, 24186322P, 24186322P)

-- windows.getHWNDData 24710610P
-- windows.getWindowPos 24710610P 

-- windows.getChildrenHWND 65552P


-- 1: HWND

-- 2: ?? HWND. ???? ???(GetAncestor(hWnd,GA_PARENT))? ???? ????.

-- 3: ?? ?? ??? HWND. ?? ?? ?? ?? ?? ?? ?? ?? ?? ?????. ?? ??? ??? ?? ?? ??? ?? ?? ?????. (GetParent(hWnd))

-- 4: ???? ? ??? ??(GetClassName(hWnd, className, bufSize)) - 255? ??

-- 5: ???? ? ? ???(GetWindowText(hWnd, windowText, bufSize)) - 255? ??

-- 6: ???? HWND (GetWindow(hWnd,GW_OWNER))

-- 7: ?? ? HWND. ?? ?? ??? ?? ???? ?? ?(GetAncestor(hWnd,GA_ROOT))

-- 8: ?? ?? ? HWND. ??? ?? ?? GetParent(GetAncestor(hWnd,GA_ROOTOWNER))?? ??? ?? ? ??? ? ??? ?? ?????.


for child in (windows.getChildrenHWND 0 ) where (child[5] == "Edit UVWs")  do                
	(
	windPosAndSize = windows.getWindowPos child[1]
	windows.setWindowPos child[1] 2417 51 1424 981 true
	)
