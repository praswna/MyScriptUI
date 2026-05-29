global TopLineCUI    
try (cui.unregisterDialogBar TopLineCUI) catch()
try (destroydialog TopLineCUI) catch()  
rollout TopLineCUI "TopLineCUI v0.20" width:1600 height:20(
	label 'Snap_lbl' "Snap"  pos:[620,2]
	checkbutton 'Snap_Grid' "Grid" pos:[650,0] width:30 height:20 checked: true highlightColor:(color 100 100 100)
	checkbutton 'Snap_Ver' "Ver" pos:[680,0] width:30 height:20 checked: true highlightColor:(color 100 100 100)
	checkbutton 'Snap_Edge' "Edge" pos:[710,0] width:30 height:20 checked: true highlightColor:(color 100 100 100)
	checkbutton 'Snap_Face' "Face" pos:[740,0] width:30 height:20 checked: true highlightColor:(color 100 100 100)
	checkbutton 'Snap_Mid' "Mid" pos:[770,0] width:30 height:20 checked: true highlightColor:(color 100 100 100)
	


fn off_State = 
(
	Snap_Grid.state = false
	Snap_Ver.state = false	
	Snap_Edge.state = false
	Snap_Face.state = false
	Snap_Mid.state = false
	
	snapmode.setOSnapItemActive 4 1 false
	snapmode.setOSnapItemActive 7 1 false
	snapmode.setOSnapItemActive 7 2 false
	snapmode.setOSnapItemActive 7 3 false
	snapmode.setOSnapItemActive 7 4 false
	snapmode.setOSnapItemActive 7 5 false
	snapmode.setOSnapItemActive 7 6 false
)

fn on_State snapValue = 
(


	off_State()
		
	snapValue.state = true
	snapValue.highlightColor = (color 100 150 100)
		
	snapModSet = case snapValue of (
	Snap_Grid: snapmode.setOSnapItemActive 4 1 true
	Snap_Ver:snapmode.setOSnapItemActive 7 1 true
	Snap_Edge: snapmode.setOSnapItemActive 7 3 true
	Snap_Face: snapmode.setOSnapItemActive 7 5 true
	Snap_Mid: snapmode.setOSnapItemActive 7 4 true
	)

)

-- 7: name: "Standard"
--     1: name: "Vertex"; tooltip: ""; state: false
--     2: name: "Endpoint"; tooltip: ""; state: false
--     3: name: "Edge/Segment"; tooltip: ""; state: false
--     4: name: "Midpoint"; tooltip: ""; state: false
--     5: name: "Face"; tooltip: ""; state: false
--     6: name: "Center Face"; tooltip: ""; state: false
on TopLineCUI open do
	(
	snapMode.type  = #3D
	snapMode.active = true
	snapMode.toFrozen = true
	snapMode.axisConstraint = true
	snapMode.display = true
	snapMode.displayRubberBand = true
	)
	
on Snap_Grid changed val do (on_State(Snap_Grid) )
on Snap_Ver changed val do (on_State(Snap_Ver) )
on Snap_Edge changed val do (on_State(Snap_Edge) )
on Snap_Face changed val do (on_State(Snap_Face) )
on Snap_Mid changed val do (on_State(Snap_Mid) )




)


createDialog TopLineCUI style:#(#style_border,#style_sysmenu, #style_minimizebox,#style_maximizebox)
cUI.RegisterDialogBar TopLineCUI style:#(#cui_dock_top)
cui.dockDialogBar TopLineCUI #cui_dock_top
