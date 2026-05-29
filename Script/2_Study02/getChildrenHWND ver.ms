
-- if snapMode.active == true then (	snapMode.active = false	)
-- else
-- (
-- 	snapMode.active = true
-- 	for i in (windows.getChildrenHWND #max) where ( i[5] == "TB_Top" )  do                
-- 	(
-- 		windows.sendMessage i[1]  0x0102 0x000D 0
-- 		if snapmode.getOSnapItemActive 4 1 == true then UIAccessor.PressButtonByName  i[1] "Grid"
-- 		if snapmode.getOSnapItemActive 7 1 == true then UIAccessor.PressButtonByName  i[1] "Ver"
-- 		if snapmode.getOSnapItemActive 7 3 == true then UIAccessor.PressButtonByName  i[1] "Edge"
-- 		if snapmode.getOSnapItemActive 7 5 == true then UIAccessor.PressButtonByName  i[1] "Face"
-- 		if snapmode.getOSnapItemActive 7 4 == true then UIAccessor.PressButtonByName  i[1] "Mid"
-- 	)
-- )
 
-- checkHandle =(windows.getChildHWND RollOutHandle  "Check")
-- windows.getChildrenHWND #max
(
local VK_RETURN = 0x000D
local WM_SETFOCUS = 0x007
local WM_CHAR 	= 0x0102
UIAccessor.sendMessage  26092522P WM_SETFOCUS 0 0
windows.sendMessage 26092522P WM_CHAR VK_RETURN 0 
)