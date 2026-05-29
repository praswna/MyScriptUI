macroScript TB
category:"0_TB"
toolTip:"TB"
(
	
global TB
(
try (destroydialog TB) catch()
    (
        try (cui.unregisterDialogBar TB) catch()
        try (closeRolloutFloater TB) catch()
       TB = undefined
    )
    
if (TB == undefined) then
(
rollout gui_rollout1 "Viewport" width:72 height:145
(
	button 'ViewL' "L" pos:[0,23] width:24 height:19 align:#left	
	
	
	
	
	
	
	button 'ViewR' "R" pos:[46,23] width:24 height:19 align:#left
	button 'ViewP' "Perspective" pos:[0,4] width:69 height:19 align:#left
	button 'ViewF' "F" pos:[23,23] width:24 height:19 align:#left
	button 'ViewB' "Back" pos:[0,42] width:35 height:19 align:#left

	

	button 'btn8' "Bot" pos:[34,42] width:36 height:19 align:#left
	button 'btn20' "1" pos:[5,112] width:19 height:15 align:#left
	button 'btn21' "2" pos:[26,112] width:19 height:15 align:#left
	button 'btn22' "3" pos:[47,112] width:19 height:15 align:#left
	label 'lbl1' "Floating View" pos:[5,98] width:65 height:14 align:#left
	on ViewL pressed do
	(
		max vpt left
		max zoomext sel
	)
	on ViewR pressed do
	(
		max vpt right
		max zoomext sel
	)
	on ViewP pressed do
	(
		actionMan.executeAction 0 "40182"
	
		)
	on ViewF pressed do
	(
		max vpt front
		max zoomext sel
	)
	on ViewB pressed do
	(
		max vpt back
		max zoomext sel
	)

	on btn8 pressed do
	(
		max vpt Bottom
		max zoomext sel
	)
	on btn20 pressed do
	(
	actionMan.executeAction -891545229 "0"  -- Floating Viewport: Floating Viewport - 1
		)
	on btn21 pressed do
	(
	actionMan.executeAction -891545229 "1"  -- Floating Viewport: Floating Viewport - 2
		)
	on btn22 pressed do
	(
	actionMan.executeAction -891545229 "2"  -- Floating Viewport: Floating Viewport - 3
		)
)
rollout gui_rollout2 "Mesh" width:70 height:626
(
	button 'Ep' "Edit Poly" pos:[0,2] width:70 height:15 align:#left
	button 'Sh' "Shell" pos:[0,17] width:70 height:15 align:#left
	button 'Ph' "Push" pos:[0,32] width:70 height:15 align:#left
	button 'Sm' "Smooth" pos:[0,244] width:70 height:15 align:#left
	button 'Ts' "TurboSmooth" pos:[0,513] width:70 height:15 align:#left
	button 'sy' "Symmetry" pos:[0,174] width:70 height:15 align:#left
	button 'Mi' "Mirror" pos:[0,189] width:70 height:15 align:#left
	button 'uvw' "UnwarpUVW" pos:[0,340] width:70 height:15 align:#left
	button 'rt' "Retopology" pos:[0,546] width:70 height:15 align:#left
	button 'Sph' "Spherify" pos:[0,112] width:70 height:15 align:#left
	button 'OS' "OpenSubdiv" pos:[0,528] width:70 height:15 align:#left
	button 'UvPm' "UV Pack Master" pos:[0,355] width:70 height:30 align:#left
	button 'no' "Noise" pos:[-1,415] width:70 height:15 align:#left
	button 'ProO' "ProOptimizer" pos:[0,561] width:70 height:15 align:#left
	button 'Ske' "Skew " pos:[0,67] width:70 height:15 align:#left
	button 'BND' "Bend" pos:[0,82] width:70 height:15 align:#left
	label 'lbl1' "UV" pos:[3,326] width:62 height:11 align:#left
	button 'Nm' "Normal" pos:[0,214] width:70 height:15 align:#left
	button 'btn144' "Wave" pos:[-1,430] width:70 height:15 align:#left
	button 'btn145' "Ripple " pos:[-1,445] width:70 height:15 align:#left
	button 'F222' "FFD 2x2x2" pos:[0,277] width:70 height:15 align:#left
	button 'F333' "FFD 3x3x3" pos:[0,293] width:70 height:15 align:#left
	button 'F444' "FFD 4x4x4" pos:[0,309] width:70 height:15 align:#left
	button 'Sqz' "Squeeze" pos:[-1,400] width:70 height:15 align:#left
	button 'Reax' "Relax" pos:[0,47] width:70 height:15 align:#left
		
	button 'Xf' "Xform" pos:[0,259] width:70 height:15 align:#left
	button 'Slc' "Slice" pos:[1,136] width:70 height:15 align:#left
	button 'Edit_Nor' "Edit Normal" pos:[0,229] width:70 height:15 align:#left
	button 'btn418' "ProCutter" pos:[0,581] width:70 height:15 align:#left
	button 'btn518' "Boolean" pos:[0,596] width:70 height:15 align:#left
	button 'btn41' "Extrude" pos:[1,151] width:70 height:15 align:#left
	button 'Tap' "Taper" pos:[0,97] width:70 height:15 align:#left
	button 'btn37' "Quad    Scatter" pos:[0,481] width:70 height:30 align:#left
	on Ep pressed do
		(modPanel.addModToSelection (Edit_Poly ()) ui:on)
	on Sh pressed do
		(modPanel.addModToSelection (Shell ()) ui:on)
	on Ph pressed do
		(modPanel.addModToSelection (Push ()) ui:on	)
	on Sm pressed do
		(modPanel.addModToSelection (smooth ()) ui:on)
	on Ts pressed do
		(modPanel.addModToSelection (TurboSmooth ()) ui:on)
	on sy pressed do
		(modPanel.addModToSelection (Symmetry ()) ui:on)
	on Mi pressed do
		(modPanel.addModToSelection (Mirror ()) ui:on)
	on uvw pressed do
		(modPanel.addModToSelection (Unwrap_UVW ()) ui:on)
	on rt pressed do
		(modPanel.addModToSelection (RetopologyComponent ()) ui:on)
	on Sph pressed do
		(modPanel.addModToSelection (Spherify ()) ui:on	)
	on OS pressed do
		(modPanel.addModToSelection (OpenSubdiv ()) ui:on)
	on UvPm pressed do
		(modPanel.addModToSelection (UVPackmaster ()) ui:on)
	on no pressed do
		(modPanel.addModToSelection (Noisemodifier ()) ui:on)
	on ProO pressed do
	(
		modPanel.addModToSelection (ProOptimizer ()) ui:on
		sel = selection as Array
		for obj in sel do
			select obj
			$.modifiers[#ProOptimizer].KeepUV = on
			$.modifiers[#ProOptimizer].Calculate = on
	)
	on Ske pressed do
		(modPanel.addModToSelection (Skew ()) ui:on)
	on BND pressed do
		(modPanel.addModToSelection (Bend ()) ui:on)
	on Nm pressed do
	(
		modPanel.addModToSelection (Normalmodifier ()) ui:on	
	)
	on btn144 pressed do
	(
	
	modPanel.addModToSelection (Wave ()) ui:on
	
	)
	on btn145 pressed do
	(
	
	modPanel.addModToSelection (Ripple ()) ui:on
	
	)
	on F222 pressed do
	(
	
	modPanel.addModToSelection (FFD_2x2x2 ()) ui:on
	
	)
	on F333 pressed do
	(
	
	modPanel.addModToSelection (FFD_3x3x3 ()) ui:on
	)
	on F444 pressed do
	(
	
	modPanel.addModToSelection (FFD_4x4x4 ()) ui:on
	
	)
	on Sqz pressed do
	(
	
	modPanel.addModToSelection (Squeeze ()) ui:on
	
		)
	on Reax pressed do
		(modPanel.addModToSelection (Relax ()) ui:on)
	on Xf pressed do
		(modPanel.addModToSelection (XForm()) ui:on)
	on Slc pressed do
		(modPanel.addModToSelection (SliceModifier()) ui:on)
	on Edit_Nor pressed do
	(
	modPanel.addModToSelection (Edit_Normals ()) ui:on
	$.modifiers[#Edit_Normals].displayLength = 1
	
	
	)
	on btn418 pressed do
	(
	i = $
	ProCutter.CreateCutter #(i) 1 False False False False False
	--$.modifiers[#ProCutter].subobjectLevel = 1
	
	)
	on btn518 pressed do
	(
	boolObj.createBooleanObject $
	)w
	on btn41 pressed do
		(modPanel.addModToSelection (Extrude()) ui:on)
	on Tap pressed do
		(modPanel.addModToSelection (Taper ()) ui:on)
	on btn37 pressed do
		(modPanel.addModToSelection (QuadScatter ()) ui:on)
)
rollout gui_rollout3 "Cleaner" width:70 height:130
(
	button 'MSC' "MeshCleaner" pos:[0,3] width:70 height:18 align:#left
	

	button 'btn2' "STL_Check" pos:[0,22] width:70 height:18 align:#left
	button 'btn3' "Delete Isolated Vertex" pos:[-1,42] width:70 height:44 align:#left
	on MSC pressed do
		(modPanel.addModToSelection (MeshCleaner ()) ui:on)
	on btn2 pressed do
		(modPanel.addModToSelection (STL_Check ()) ui:on)
	on btn3 pressed do
		$.EditablePoly.deleteIsoVerts ()
)
rollout gui_rollout4 "Plug-in" width:70 height:394
(
	label 'lbl3' "MariusSilaghi" pos:[3,3] width:62 height:11 align:#left
	
	button 'TBPro' "Turbo Smooth Pro" pos:[0,201] width:70 height:32 align:#left
	button 'PhPro' "Push Pro" pos:[0,60] width:70 height:18 align:#left
	button 'UvPro' "UV Pro" pos:[0,147] width:70 height:18 align:#left
	button 'btn30' "Cloth Pro" pos:[0,86] width:70 height:15 align:#left
	button 'ShPro' "Shell Pro" pos:[0,22] width:70 height:18 align:#left
	button 'btn38' "Turbo Tri Smooth" pos:[0,167] width:70 height:32 align:#left
	button 'btn39' "Contrast Pro" pos:[0,102] width:70 height:18 align:#left
	button 'btn40' "Relax Pro" pos:[0,41] width:70 height:18 align:#left
	button 'btn41' "Quad Cap Pro" pos:[0,121] width:70 height:18 align:#left
	label 'lbl2' "KM-3D" pos:[2,241] width:62 height:11 align:#left
	button 'btn10' "Smooth Bridge" pos:[0,253] width:70 height:32 align:#left
	on TBPro pressed do
		(modPanel.addModToSelection (TurboSmooth_Pro ()) ui:on)
	on PhPro pressed do
		(modPanel.addModToSelection (Push_Pro ()) ui:on)
	on UvPro pressed do
		(modPanel.addModToSelection (Unwrap_Pro ()) ui:on)
	on btn30 pressed do
		(modPanel.addModToSelection (Clothify_Pro()) ui:on)
	on ShPro pressed do
		(modPanel.addModToSelection (Shell_Pro ()) ui:on)
	on btn38 pressed do
		(modPanel.addModToSelection (TurboTriSmooth ()) ui:on)
	on btn39 pressed do
		(modPanel.addModToSelection (Contrast_Pro ()) ui:on)
	on btn40 pressed do
		(modPanel.addModToSelection (Relax_Pro ()) ui:on)
	on btn41 pressed do
		(modPanel.addModToSelection (Quad_Cap_Pro ()) ui:on)
	on btn10 pressed do
		(modPanel.addModToSelection (sbSmoothBridge ()) ui:on)
)


rollout gui_rollout5 "Spline" width:70 height:179
(
	button 'Swp' "Sweep" pos:[0,16] width:70 height:15 align:#left
	button 'Es' "Edit Spline" pos:[0,0] width:70 height:15 align:#left
	button 'ots' "Optimize Spline" pos:[0,47] width:70 height:30 align:#left
	button 'PD' "PathDeform" pos:[0,32] width:70 height:15 align:#left


	button 'TtoP' "Turn to Poly" pos:[0,109] width:70 height:15 align:#left
	button 'btn6' "Normalize Spline2" pos:[0,78] width:70 height:30 align:#left
	button 'Lath' "Lathe" pos:[0,125] width:70 height:15 align:#left
	button 'CrS' "CrossSection" pos:[0,140] width:70 height:15 align:#left
	on Swp pressed do
		(modPanel.addModToSelection (Sweep ()) ui:on)
	on Es pressed do
		(modPanel.addModToSelection (Edit_Spline ()) ui:on)
	on ots pressed do
		(modPanel.addModToSelection (Optimize_Spline ()) ui:on)
	on PD pressed do
		(modPanel.addModToSelection (PathDeform ()) ui:on)
	on TtoP pressed do
		(modPanel.addModToSelection (Turn_to_Poly ()) ui:on)
	on btn6 pressed do
		(modPanel.addModToSelection (Normalize_Spline2 ()) ui:on)
	on Lath pressed do
		(modPanel.addModToSelection (Lathe ()) ui:on)
	on CrS pressed do
		(modPanel.addModToSelection (CrossSection ()) ui:on)
)
rollout gui_rollout6 "Utill" width:70 height:383
(
	button 'Sk' "Skin" pos:[0,158] width:70 height:15 align:#left
	button 'Skw' "SkinWrap" pos:[0,173] width:70 height:15 align:#left
	button 'Xf' "Xform" pos:[0,4] width:70 height:15 align:#left
	button 'AR' "AffectRegion" pos:[0,52] width:70 height:15 align:#left
	button 'MSC' "MeshCleaner" pos:[0,36] width:70 height:15 align:#left
	button 'PRJ' "Projection" pos:[0,20] width:70 height:15 align:#left
	button 'VolSelt' "Mesh Select" pos:[0,203] width:70 height:15 align:#left
	button 'Morp' "Morpher" pos:[0,188] width:70 height:15 align:#left
	button 'material' "Material" pos:[0,68] width:70 height:15 align:#left
	button 'btn74' "Volume Select" pos:[0,218] width:70 height:15 align:#left
	button 'btn75' "Linked XForm" pos:[0,84] width:70 height:15 align:#left
	button 'btn98' "Vertex Paint" pos:[0,100] width:70 height:15 align:#left
	button 'C_Info' "channel Info" pos:[0,233] width:70 height:15 align:#left
	button 'A_tracking' "asset tracking" pos:[0,248] width:70 height:15 align:#left
	button 'Cform' "Conform" pos:[0,263] width:70 height:15 align:#left
	button 'btn16' "Transform Mesh " pos:[0,278] width:70 height:29 align:#left
	button 'btn33' "Quad    Scatter " pos:[0,323] width:70 height:29 align:#left
	button 'btn34' "Honeycomb" pos:[0,352] width:70 height:15 align:#left
	on Sk pressed do
		(modPanel.addModToSelection (Skin ()) ui:on)
	on Skw pressed do
		(modPanel.addModToSelection (Skin_Wrap ()) ui:on)
	on Xf pressed do
		(modPanel.addModToSelection (Xform ()) ui:on	)
	on AR pressed do
		(modPanel.addModToSelection (Affect_Region ()) ui:on)
	on MSC pressed do
		(modPanel.addModToSelection (MeshCleaner ()) ui:on)
	on PRJ pressed do
		(modPanel.addModToSelection (Projection ()) ui:on)
	on VolSelt pressed do
		(modPanel.addModToSelection (Mesh_Select ()) ui:on)
	on Morp pressed do
		(modPanel.addModToSelection (Morpher ()) ui:on)
	on material pressed do
		(modPanel.addModToSelection (Materialmodifier ()) ui:on)
	on btn74 pressed do
		(modPanel.addModToSelection (Vol__Select ()) ui:on)
	on btn75 pressed do
		(modPanel.addModToSelection (Linked_XForm ()) ui:on)
	on btn98 pressed do
		(modPanel.addModToSelection (VertexPaint ()) ui:on)
	on C_Info pressed do
	(
	channelInfo.Dialog ()
	
	)
	on A_tracking pressed do
	(
	macros.run "Asset Tracking System" "AssetTrackingSystemToggle"
	
	)
	on Cform pressed do
	(
		ConformSpaceWarp Projection_Distance:0 Selected_Verts:0 Standoff_Distance:1 Icon_Size:150 pos:[0,0,0] isSelected:on
		)
	on btn16 pressed do
	(
		modPanel.addModToSelection (transformMesh ()) ui:on
		)
	on btn33 pressed do
	(
	modPanel.addModToSelection (QuadScatter ()) ui:on
		)
	on btn34 pressed do
	(
	Honeycomb pos:[-22.248,9.73202,0] isSelected:on radius:40
		)
)

rollout gui_rollout7 "Statistic" width:94 height:173
(
		local curMaxVersion = ((maxversion())[1] / 1000)
	checkbox 'chkbtn_polygon' "Poly" pos:[5,5] width:94 height:15 checked:false align:#left
	checkbox 'chkbtn_triangle' "Tri" pos:[5,25] width:94 height:15 checked:true align:#left
	checkbox 'chkbtn_edge' "Edge" pos:[5,45] width:80 height:15 checked:false align:#left
	checkbox 'chkbtn_vertex' "Vertex" pos:[5,65] width:88 height:15 checked:false align:#left
	checkbox 'chkbox_fps' "FPS" pos:[5,85] width:42 height:15 checked:false align:#left
	radiobuttons 'rb_objects' "" pos:[3,104] width:84 height:48 labels:#("Total", "Selection", "Both") default:1 columns:1 align:#left
	button 'SH' "Show" pos:[4,155] width:63 height:14 align:#left

		function ChangeStatistic =
		(
			dialogMonitorOPS.UnRegisterNotification id:#miauuChangeStatisticsSettingsID
			dialogMonitorOps.enabled = true
			function miauuChangeStatisticsSettings = 
			(
				
				local type = case rb_objects.state of
					(
						1: "Total"
						2: "Selection"
						3: "Total + Selection"
					)
				local BM_SETCHECK = 241	
				local BN_CLICKED = 0
				local WM_COMMAND = 273
				local TCM_SETCURFOCUS = 0x1330
				--	""
				--	"max 2017"
				local statisticsTabIndex = if curMaxVersion < 19 and curMaxVersion > 14 then 6 else 5
				local hwnd = DialogMonitorOPS.GetWindowHandle()
				local hwnd_title = UIAccessor.GetWindowText hwnd
				if (hwnd_title == "Viewport Configuration") then
				( 
					for kidHWND in (UIAccessor.GetChildWindows hWND) where ((UIAccessor.GetWindowClassName kidHWND) == "SysTabControl32") do
					(
						UIAccessor.SendMessage kidHWND TCM_SETCURFOCUS statisticsTabIndex 0
					)
					controls = windows.getChildrenHWND hwnd
					show = undefined
					for child in controls do
					(
						if (child[5] == type) do
						(
							show = child
						)
						if (child[5] == "Total") do (UIAccessor.SendMessage child[1] BM_SETCHECK 0 0)
						if (child[5] == "Selection") do (UIAccessor.SendMessage child[1] BM_SETCHECK 0 0; print "Selection is ON")
						if (child[5] == "Total + Selection") do (UIAccessor.SendMessage child[1] BM_SETCHECK 0 0)
						if (child[5] == "Polygon Count") do (UIAccessor.SendMessage child[1] BM_SETCHECK (if chkbtn_polygon.checked then 1 else 0) 0)
						if (child[5] == "Triangle Count") do (UIAccessor.SendMessage child[1] BM_SETCHECK (if chkbtn_triangle.checked then 1 else 0)  0)
						if (child[5] == "Edge Count") do (UIAccessor.SendMessage child[1] BM_SETCHECK (if chkbtn_edge.checked then 1 else 0)  0)
						if (child[5] == "Vertex Count") do (UIAccessor.SendMessage child[1] BM_SETCHECK (if chkbtn_vertex.checked then 1 else 0)  0)
						if (child[5] == "Frames Per Second") do (UIAccessor.SendMessage child[1] BM_SETCHECK (if chkbox_fps.checked then 1 else 0)  0)
					)
-- 					--
					if show != undefined do
					(
						UIAccessor.SendMessage show[1] BM_SETCHECK 1 0
						windows.sendMessage (UIAccessor.getParentWindow show[1]) WM_COMMAND ((bit.shift BN_CLICKED 16) + (UIAccessor.getWindowResourceID hwnd)) show[1] 
						uiAccessor.sendMessageID hwnd #IDOK
					)
					UIAccessor.PressButtonByName hwnd "OK"
				) 
				true
			)
			dialogMonitorOPS.RegisterNotification miauuChangeStatisticsSettings id:#miauuChangeStatisticsSettingsID
			max vptconfig
			dialogMonitorOPS.UnRegisterNotification id:#miauuChangeStatisticsSettingsID
			dialogMonitorOps.enabled = false
		)
		
		
		
	on chkbtn_polygon changed state do
		ChangeStatistic()
	on chkbtn_triangle changed state do
		ChangeStatistic()
	on chkbtn_edge changed state do
		ChangeStatistic()
	on chkbtn_vertex changed state do
		ChangeStatistic()
	on chkbox_fps changed state do
		ChangeStatistic()
	on rb_objects changed state do
		ChangeStatistic()
	on SH pressed  do
		(actionMan.executeAction 0 "40829"  -- Tools: Show Statistics Toggle
		)
			
)

rollout gui_rollout8 "Filter" width:86 height:379
(
	button 'btn1' "All" pos:[10,21] width:57 height:15 align:#left
	button 'btn2' "Geo" pos:[10,37] width:57 height:15 align:#left
	button 'btn3' "Shape" pos:[10,133] width:57 height:15 align:#left
	button 'btn4' "Light" pos:[10,69] width:57 height:15 align:#left
	button 'btn5' "Cam" pos:[10,53] width:57 height:15 align:#left
	button 'btn6' "Helper" pos:[10,101] width:57 height:15 align:#left
	button 'btn7' "Bone" pos:[10,117] width:57 height:15 align:#left
	button 'btn8' "Point" pos:[10,85] width:57 height:15 align:#left
	button 'btn58' "Geo" pos:[11,172] width:57 height:15 align:#left
	button 'btn59' "Shape" pos:[11,189] width:57 height:15 align:#left
	button 'btn60' "Light" pos:[11,206] width:57 height:15 align:#left
	button 'btn61' "Cam" pos:[10,223] width:57 height:15 align:#left
	button 'btn62' "Helper" pos:[11,239] width:57 height:15 align:#left
	button 'btn63' "Bone" pos:[11,256] width:57 height:15 align:#left
	label 'lbl1' "Hide Toggle" pos:[7,155] width:67 height:14 align:#left
	label 'lbl2' "SelectFilter" pos:[4,4] width:67 height:14 align:#left
	on btn1 pressed do
		(SetSelectFilter 1)
	on btn2 pressed do
		(SetSelectFilter 2)
	on btn3 pressed do
		(SetSelectFilter 3)
	on btn4 pressed do
		(SetSelectFilter 4)
	on btn5 pressed do
		(SetSelectFilter 5)
	on btn6 pressed do
		(SetSelectFilter 6)
	on btn7 pressed do
		(SetSelectFilter 8)
	on btn8 pressed do
		(SetSelectFilter 10)
	on btn58 pressed do
		(actionMan.executeAction 0 "40190"  )
	on btn59 pressed do
		(actionMan.executeAction 0 "40191" )
	on btn60 pressed do
		(actionMan.executeAction 0 "40186"  )
	on btn61 pressed do
		(actionMan.executeAction 0 "40185"  )
	on btn62 pressed do
		(actionMan.executeAction 0 "40187"  )
	on btn63 pressed do
		(SetSelectFilter 8)
)



TB = newRolloutFloater "My_Script" 85 400 
addRollout gui_rollout1 tb rolledUp:true border:true
addRollout gui_rollout2 tb rolledUp:true  border:true
addRollout gui_rollout3 tb rolledUp:true border:true
addRollout gui_rollout4 tb rolledUp:true border:true
addRollout gui_rollout5 tb rolledUp:true border:true
addRollout gui_rollout6 tb rolledUp:true border:true
addRollout gui_rollout7 tb rolledUp:true border:true
addRollout gui_rollout8 tb rolledUp:true border:true

cui.RegisterDialogBar TB minSize:[83, 0] maxSize:[70, 0] style:# (#style_titlebar, #cui_floatable, #cui_dock_left, #cui_dock_right, #cui_handles)  escapeEnable:false
cui.dockDialogBar TB #cui_dock_right 


)

)

)
