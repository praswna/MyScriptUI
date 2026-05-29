(
    for child in (windows.getChildrenHWND 0 parent:#max) where (child[5] == "Slate Material Editor")  do                
    (
        windPosAndSize = windows.getWindowPos child[1]
        windows.setWindowPos child[1] 3200 0 600 1000 true
    )
)

-- (
--     for child in (windows.getChildrenHWND 0) where (child[4] == "MXS_SciTEWindow")  do                
--     (
--         windPosAndSize = windows.getWindowPos child[1]
--         windows.setWindowPos child[1] 2400 0 800 1000 true
--     )
-- )