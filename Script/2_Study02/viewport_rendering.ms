-- hwnd = DialogMonitorOPS.GetWindowHandle()
-- hwnd_title = UIAccessor.GetWindowText hwnd

for i = 1 to viewport.numViews do 
    format "HWND of Viewport % is %\n" i (viewport.getHWnd index:i)

--Snapshot the valid viewports:
for i = 1 to viewport.numViews do
    display (windows.snapshot (viewport.getHWnd index:i)) caption:("Viewport "+i as string)