global SnapCUI    
try (cui.unregisterDialogBar SnapCUI) catch()
try (destroydialog SnapCUI) catch()  
rollout SnapCUI "SnapCUI v0.20" width:1600 height:20(

	checkbutton 'Snap_Grid' "Grid" pos:[650,0] width:30 height:20 checked: true highlightColor:(color 100 100 100)
	checkbutton 'Snap_Ver' "Ver" pos:[680,0] width:30 height:20 checked: true highlightColor:(color 100 100 100)
	checkbutton 'Snap_Edge' "Edge" pos:[710,0] width:30 height:20 checked: true highlightColor:(color 100 100 100)
	checkbutton 'Snap_Face' "Face" pos:[740,0] width:30 height:20 checked: true highlightColor:(color 100 100 100)
	checkbutton 'Snap_Mid' "Mid" pos:[740,0] width:30 height:20 checked: true highlightColor:(color 100 100 100)
	


fn off_State = 
(
	Snap_Grid.state = false
	Snap_Ver.state = false
	Snap_Edge.state = false
	Snap_Face.state = false
)

fn on_State snapValue = 
(
	off_State()
	snapValue.state = true
	snapValue.highlightColor = (color 100 200 100)
)


on Snap_Grid changed val do (on_State(Snap_Grid) )
on Snap_Ver changed val do (on_State(Snap_Ver) )
on Snap_Edge changed val do (on_State(Snap_Edge) )
on Snap_Face changed val do (on_State(Snap_Face) )




)


createDialog SnapCUI style:#(#style_border,#style_sysmenu, #style_minimizebox,#style_maximizebox,#style_titlebar)
cUI.RegisterDialogBar SnapCUI style:#(#cui_dock_top)
cui.dockDialogBar SnapCUI #cui_dock_top
