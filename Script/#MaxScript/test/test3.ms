macroScript MS_CUI
category:"0_MS"
toolTip:"MS_CUI"

(	

global gui_handle
(
try (destroydialog gui_handle) catch()
   	(
        try (cui.unregisterDialogBar gui_handle) catch()
        try (closeRolloutFloater gui_handle) catch()
		gui_handle = undefined
    )
if (gui_handle == undefined) then 
(

rollout gui_rollout1 "MS" width:200 height:700 
(
	
------------------------------------------------------------------------------------------------------------
	button 'Welder_001' "Welder 0.001" pos:[10,274] width:116 height:16 toolTip:"0.001" align:#left
	button 'EC_001' "edge.chamfer 0.001" pos:[10,290] width:116 height:16 toolTip:"0.001" align:#left
------------------------------------------------------------------------------------------------------------Sel by SG
	label 'selBySG' "Sel" pos:[11,44] width:21 height:16 align:#left
	label 'setBySG' "Set" pos:[11,69] width:22 height:16 align:#left
	button 'setBySG_bt' "set" pos:[8,85] width:25 height:16 toolTip:"0.001" align:#left
	label 'AngleBySG' "Angle :" pos:[49,4] width:35 height:17 align:#left
------------------------------------------------------------------------------------------------------------

	local ran_smt_col = color (random 0 255) (random 0 255) (random 0 255)
		
	checkbutton 'selBySG1' "1" pos:[34,43] width:19 height:12 align:#left highlightColor:(ran_smt_col) 
	checkbutton 'selBySG2' "2" pos:[54,43] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'selBySG3' "3" pos:[74,43] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'selBySG4' "4" pos:[94,43] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'selBySG5' "5" pos:[114,43] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'selBySG6' "6" pos:[134,43] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'selBySG7' "7" pos:[153,43] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'selBySG8' "8" pos:[172,43] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'selBySG9' "9" pos:[34,55] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'selBySG10' "10" pos:[54,55] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'selBySG11' "11" pos:[74,55] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'selBySG12' "12" pos:[94,55] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'selBySG13' "13" pos:[114,55] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'selBySG14' "14" pos:[134,55] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'selBySG15' "15" pos:[153,55] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'selBySG16' "16" pos:[172,55] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	
	checkbutton 'setBySG1' "1" pos:[34,68] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'setBySG2' "2" pos:[54,68] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'setBySG3' "3" pos:[74,68] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'setBySG4' "4" pos:[94,68] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'setBySG5' "5" pos:[114,68] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'setBySG6' "6" pos:[134,68] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'setBySG7' "7" pos:[153,68] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'setBySG8' "8" pos:[172,68] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'setBySG9' "9" pos:[34,80] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'setBySG10' "10" pos:[54,80] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'setBySG11' "11" pos:[74,80] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'setBySG12' "12" pos:[94,80] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'setBySG13' "13" pos:[114,80] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'setBySG14' "14" pos:[134,80] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'setBySG15' "15" pos:[153,80] width:19 height:12 align:#left highlightColor:(ran_smt_col)
	checkbutton 'setBySG16' "16" pos:[172,80] width:19 height:12 align:#left highlightColor:(ran_smt_col)

	

fn selSmG SelVal =
	(
		subobjectLevel = 4
		$.EditablePoly.selectBySmoothGroup SelVal
		
		selBycol = case SelVal of 
		(
		1 : color 224 0 0
		2 : color 224 145 0
		4 : color 224 224 0
		8 : color 145 224 0
		16 : color 0 145 224
		32 : color 145 0 224
		64 : color 224 0 224
		128 : color 224 224 224
		256 : color 124 0 0
		512 : color 124 045 0
		1024 : color 124 124 0
		2048 : color 145 124 0
		4096 : color 0 145 124
		8192 : color 145 0 124
		16384 : color 124 0 124
		32768 : color 124 124 124
		)
			
		selBynum = case SelVal of 
		(
		1 : selBySG1
		2 : selBySG2
		4 : selBySG3
		8 : selBySG4
		16 : selBySG5
		32 : selBySG6
		64 : selBySG7
		128 : selBySG8
		256 : selBySG9
		512 : selBySG10
		1024 : selBySG11
		2048 : selBySG12
		4096 : selBySG13
		8192 : selBySG14
		16384 : selBySG15
		32768 : selBySG16
		)
		selBynum.highlightColor = selBycol

		update $


	)

	fn setSmG SetVal =
	(
		subobjectLevel = 4
		$.EditablePoly.setSmoothingGroups SetVal -1 1
	
		$.showVertexColors = true
		$.vertexColorsShaded = true
		
		setBycol = case SetVal of 
		(
		1 : color 224 0 0
		2 : color 224 145 0
		4 : color 224 224 0
		8 : color 145 224 0
		16 : color 0 145 224
		32 : color 145 0 224
		64 : color 224 0 224
		128 : color 224 224 224
		256 : color 124 0 0
			
		512 : color 124 045 0
		1024 : color 124 124 0
		2048 : color 145 124 0
		4096 : color 0 145 124
		8192 : color 145 0 124
		16384 : color 124 0 124
		32768 : color 124 124 124
		)

		$.EditablePoly.SetFaceColor (setBycol) #VertexColor
		
		setBynum = case SetVal of 
		(
		1 : setBySG1
		2 : setBySG2
		4 : setBySG3
		8 : setBySG4
		16 : setBySG5
		32 : setBySG6
		64 : setBySG7
		128 : setBySG8
		256 : setBySG9
		512 : setBySG10
		1024 : setBySG11
		2048 : setBySG12
		4096 : setBySG13
		8192 : setBySG14
		16384 : setBySG15
		32768 : setBySG16
		)
		setBynum.highlightColor = setBycol
	
		update $
	)
on setBySG_bt pressed do
(
selBySG1.state = false
selBySG2.state = false
selBySG3.state = false
selBySG4.state = false
selBySG6.state = false
selBySG7.state = false
selBySG9.state = false
selBySG11.state = false
selBySG13.state = false
selBySG15.state = false
selBySG16.state = false

$.showVertexColors = true
$.vertexColorsShaded = true

max modify mode
subobjectLevel = 4

$.EditablePoly.selectBySmoothGroup 1
$.EditablePoly.SetFaceColor (color 224 0 0) #VertexColor
j = getFaceSelection selection[1] as Array
if j.count != 0 then selBySG1.state = true

$.EditablePoly.selectBySmoothGroup 2
$.EditablePoly.SetFaceColor (color 224 145 0) #VertexColor
j = getFaceSelection selection[1] as Array
if j.count != 0 then selBySG2.state = true
 
$.EditablePoly.selectBySmoothGroup 4
$.EditablePoly.SetFaceColor (color 224 224 0) #VertexColor
j = getFaceSelection selection[1] as Array
if j.count != 0 then selBySG3.state = true
 
$.EditablePoly.selectBySmoothGroup 8
$.EditablePoly.SetFaceColor (color 145 224 0) #VertexColor
j = getFaceSelection selection[1] as Array
if j.count != 0 then selBySG4.state = true
 
$.EditablePoly.selectBySmoothGroup 16
$.EditablePoly.SetFaceColor (color 0 145 224) #VertexColor
j = getFaceSelection selection[1] as Array
if j.count != 0 then selBySG5.state = true
 
$.EditablePoly.selectBySmoothGroup 32
$.EditablePoly.SetFaceColor (color 145 0 224) #VertexColor
j = getFaceSelection selection[1] as Array
if j.count != 0 then selBySG6.state = true
 
$.EditablePoly.selectBySmoothGroup 64
$.EditablePoly.SetFaceColor (color 224 0 224) #VertexColor
j = getFaceSelection selection[1] as Array
if j.count != 0 then selBySG7.state = true
 
$.EditablePoly.selectBySmoothGroup 128
$.EditablePoly.SetFaceColor (color 224 224 224) #VertexColor
j = getFaceSelection selection[1] as Array
if j.count != 0 then selBySG8.state = true
 
$.EditablePoly.selectBySmoothGroup 256
$.EditablePoly.SetFaceColor (color 124 0 0) #VertexColor
j = getFaceSelection selection[1] as Array
if j.count != 0 then selBySG9.state = true
 
$.EditablePoly.selectBySmoothGroup 512
$.EditablePoly.SetFaceColor (color 124 045 0) #VertexColor
j = getFaceSelection selection[1] as Array
if j.count != 0 then selBySG10.state = true
 
$.EditablePoly.selectBySmoothGroup 1024
$.EditablePoly.SetFaceColor (color 124 124 0) #VertexColor
j = getFaceSelection selection[1] as Array
if j.count != 0 then selBySG11.state = true
 
$.EditablePoly.selectBySmoothGroup 2048
$.EditablePoly.SetFaceColor (color 124 124 0) #VertexColor
j = getFaceSelection selection[1] as Array
if j.count != 0 then selBySG12.state = true
 
$.EditablePoly.selectBySmoothGroup 4096
$.EditablePoly.SetFaceColor (color 0 145 124) #VertexColor
j = getFaceSelection selection[1] as Array
if j.count != 0 then selBySG13.state = true
 
$.EditablePoly.selectBySmoothGroup 8192
$.EditablePoly.SetFaceColor (color 145 0 124) #VertexColor
j = getFaceSelection selection[1] as Array
if j.count != 0 then selBySG14.state = true
 
$.EditablePoly.selectBySmoothGroup 16384
$.EditablePoly.SetFaceColor (color 124 0 124) #VertexColor
j = getFaceSelection selection[1] as Array
if j.count != 0 then selBySG15.state = true
 
$.EditablePoly.selectBySmoothGroup 32768
$.EditablePoly.SetFaceColor (color 124 124 124) #VertexColor
j = getFaceSelection selection[1] as Array
if j.count != 0 then selBySG16.state = true
 
selBySG1.highlightColor = (color 224 0 0)
selBySG2.highlightColor = (color 224 145 0)
selBySG3.highlightColor = (color 224 224 0)
selBySG4.highlightColor = (color 145 224 0)
selBySG5.highlightColor = (color 0 145 224)
selBySG6.highlightColor = (color 145 0 224)
selBySG7.highlightColor = (color 224 0 224)
selBySG8.highlightColor = (color 224 224 224)
selBySG9.highlightColor = (color 124 0 0)
selBySG10.highlightColor = (color 124 045 0)
selBySG11.highlightColor = (color 124 124 0)
selBySG12.highlightColor = (color 145 124 0)
selBySG13.highlightColor = (color 0 145 124)
selBySG14.highlightColor = (color 145 0 124)
selBySG15.highlightColor = (color 124 0 124)
selBySG16.highlightColor = (color 124 124 124)

)
	
on selBySG1 changed state do (selSmG(1) )
on selBySG2 changed state do (selSmG(2) )
on selBySG3 changed state do (selSmG(4) )
on selBySG4 changed state do (selSmG(8) )
on selBySG5 changed state do (selSmG(16) )
on selBySG6 changed state do (selSmG(32) )
on selBySG7 changed state do (selSmG(64) )
on selBySG8 changed state do (selSmG(128) )
on selBySG9 changed state do (selSmG(256) )
on selBySG10 changed state do (selSmG(512) )
on selBySG11 changed state do (selSmG(1024) )
on selBySG12 changed state do (selSmG(2048) )
on selBySG13 changed state do (selSmG(4096) )
on selBySG14 changed state do (selSmG(8192) )
on selBySG15 changed state do (selSmG(16384) )
on selBySG16 changed state do (selSmG(32768) )

on setBySG1 changed state do (setSmG(1) )
on setBySG2 changed state do (setSmG(2) )
on setBySG3 changed state do (setSmG(4) )
on setBySG4 changed state do (setSmG(8) )
on setBySG5 changed state do (setSmG(16) )
on setBySG6 changed state do (setSmG(32) )
on setBySG7 changed state do (setSmG(64) )
on setBySG8 changed state do (setSmG(128) )
on setBySG9 changed state do (setSmG(256) )
on setBySG10 changed state do (setSmG(512) )
on setBySG11 changed state do (setSmG(1024) )
on setBySG12 changed state do (setSmG(2048) )
on setBySG13 changed state do (setSmG(4096) )
on setBySG14 changed state do (setSmG(8192) )
on setBySG15 changed state do (setSmG(16384) )
on setBySG16 changed state do (setSmG(32768) )

)
rollout gui_rollout2 "Hotkeys" width:162 height:151
(
	checkbox 'chk4' "Sht + X : const edge" pos:[4,15] width:121 height:20 align:#left
	checkbox 'chk7' "F6 : Shift Selection" pos:[4,-1] width:121 height:20 align:#left
	label 'lbl3' "Sht + R : Relax" pos:[23,34] width:89 height:12 align:#left
	label 'lbl4' "Y : View <> Local" pos:[24,50] width:89 height:12 align:#left


on chk4 changed var do 
(
	i = $.constrainType
	if i == 0 then
	$.constrainType = 1
	else
	$.constrainType = 0
)
on chk7 changed var do (macros.run "Ribbon - Modeling" "PolyShiftUseSelectedToggle")

)

gui_handle = newRolloutFloater "My_Script" 210 400
addRollout gui_rollout1 gui_handle rolledUp:false border:true
addRollout gui_rollout2 gui_handle rolledUp:true border:true
cui.RegisterDialogBar gui_handle minSize:[210, 0] maxSize:[800, 800] style:#(#style_titlebar, #cui_floatable, #cui_dock_left, #cui_dock_right, #cui_handles) escapeEnable:false
cui.dockDialogBar gui_handle #cui_dock_left

)

)

)