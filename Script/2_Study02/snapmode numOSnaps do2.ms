	if snapmode.getOSnapItemActive 4 1 == true then Snap_Grid.state = true -- grid
	if snapmode.getOSnapItemActive 7 1 == true then Snap_Ver.state = true -- vertex
	if snapmode.getOSnapItemActive 7 5 == true then Snap_Grid.state = true  -- face
	if snapmode.getOSnapItemActive 7 3  == true then Snap_Grid.state = true -- edge
	if snapmode.getOSnapItemActive 7 4 == true then Snap_Grid.state = true --  mid
	

	Snap_Ver.state = false	
	Snap_Edge.state = false
	Snap_Face.state = false
	Snap_Mid.state = false