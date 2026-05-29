

global ScriptPath = "C:/Users/" + sysInfo.username +"/Dropbox/MyScript/"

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
	button 'detach_ele' "Detach" pos:[92,323] width:41 height:32 toolTip:"0.001" align:#left
	button 'edge_split' "edge.split" pos:[134,273] width:60 height:15 align:#left
	button 'invert_weld' "invert.weld" pos:[134,303] width:60 height:15 align:#left
	button 'uv_split' "uv.split" pos:[134,288] width:60 height:15 align:#left
---------------------------------------------------------------------------------------------------
	button 'Welder_001' "Weld  0.001" pos:[91,273] width:41 height:45 toolTip:"0.001" align:#left
	button 'EC_001' "Chamfer 0.001" pos:[10,274] width:50 height:31 toolTip:"0.001" align:#left
------------------------------------------------------------------------------------------------------------ SG
	spinner 'spn2' "" pos:[113,22] width:50 height:16 range:[0,180,20] type:#integer scale:1 align:#left
	--label 'smtVal' "45.0" pos:[57,4] width:35 height:17 align:#left 
	--slider 'smt_sld' "" pos:[8,21] width:90 height:25 range:[0,180,0] type:#integer ticks:0 scale:2 align:#left
	--label 'AngleBySG' "Angle :" pos:[18,4] width:35 height:17 align:#left

	button 'smt_gr1' "1" pos:[144,4] width:15 height:16 align:#left
	button 'Reset_CUI' "R" pos:[169,5] width:22 height:16 align:#left
	
	button 'setBySG_bt' "set SG" pos:[88,3] width:25 height:35 toolTip:"0.001" align:#left

	button 'Vcol' "V" pos:[114,4] width:15 height:16 toolTip:"0.001" align:#left
	button 'clear_Vcol' "C" pos:[129,4] width:15 height:16 align:#left
	
	checkbutton 'selBySG1' "1" pos:[25,40] width:19 height:12 highlightColor:(color 230 50 50) align:#left
	checkbutton 'selBySG2' "2" pos:[45,40] width:19 height:12 highlightColor:(color 200 200 0) align:#left
	checkbutton 'selBySG3' "3" pos:[65,40] width:19 height:12 highlightColor:(color 120 200 60) align:#left
	checkbutton 'selBySG4' "4" pos:[85,40] width:19 height:12 highlightColor:(color 90 150 230) align:#left
	checkbutton 'selBySG5' "5" pos:[105,40] width:19 height:12 highlightColor:(color 240 150 190) align:#left
	checkbutton 'selBySG6' "6" pos:[125,40] width:19 height:12 highlightColor:(color 145 0 224) align:#left
	checkbutton 'selBySG7' "7" pos:[144,40] width:19 height:12 highlightColor:(color 224 0 224) align:#left
	checkbutton 'selBySG8' "8" pos:[163,40] width:19 height:12 highlightColor:(color 224 224 224) align:#left
	checkbutton 'selBySG9' "9" pos:[25,52] width:19 height:12 highlightColor:(color 124 0 0) align:#left
	checkbutton 'selBySG10' "10" pos:[45,52] width:19 height:12 highlightColor:(color 124 45 0) align:#left
	checkbutton 'selBySG11' "11" pos:[65,52] width:19 height:12 highlightColor:(color 124 124 0) align:#left
	checkbutton 'selBySG12' "12" pos:[85,52] width:19 height:12 highlightColor:(color 145 124 0) align:#left
	checkbutton 'selBySG13' "13" pos:[105,52] width:19 height:12 highlightColor:(color 0 145 124) align:#left
	checkbutton 'selBySG14' "14" pos:[125,52] width:19 height:12 highlightColor:(color 145 0 124) align:#left
	checkbutton 'selBySG15' "15" pos:[144,52] width:19 height:12 highlightColor:(color 124 0 124) align:#left
	checkbutton 'selBySG16' "16" pos:[163,52] width:19 height:12 highlightColor:(color 124 124 124) align:#left
------------------------------------------------------------------------------------------------------------shade
	button 'uv_seam' "uv seam" pos:[140,65] width:55 height:16 align:#left
	button 'flat_shade' "flat" pos:[139,81] width:40 height:16 align:#left
	button 'default_shade' "default" pos:[139,97] width:40 height:16 align:#left
	button 'wire_shade' "wire" pos:[139,113] width:40 height:16 align:#left
------------------------------------------------------------------------------------------------------------display
	button 'NDisp' "na.Dp" pos:[94,66] width:40 height:16 align:#left
	button 'SDisp' "sn.Dp" pos:[94,82] width:40 height:16 align:#left
	button 'oeDisp' "oe.Dp" pos:[94,98] width:40 height:16 align:#left
	button 'oeSel' "oe.Sel" pos:[94,114] width:40 height:16 align:#left
------------------------------------------------------------------------------------------------------------visiblility
	button 'stk_off' "stack off" pos:[83,130] width:50 height:16 align:#left
	slider 'visibility_sld' "visibility" pos:[9,375] width:83 height:44 range:[0,1,1] type:#float scale:0.01 align:#left
	label 'visVal' "1" pos:[50,375] width:37 height:13 align:#left
------------------------------------------------------------------------------------------------------------symmetry
	button 'center_sym' "Sy.world x " pos:[11,152] width:70 height:20 align:#left
	button 'edsym' "Sy.edge " pos:[11,131] width:70 height:20 align:#left
------------------------------------------------------------------------------------------------------------create geometry
	button 'sphere_create' "sphere" pos:[136,666] width:58 height:16 align:#left
	button 'quadsphere_create' "q.sphere " pos:[136,681] width:58 height:16 align:#left
	button 'box_create' "box" pos:[73,666] width:58 height:16 align:#left
	button 'cylinder_create' "cylinder" pos:[10,682] width:58 height:16 align:#left
	button 'line_create' "line" pos:[73,682] width:58 height:16 align:#left
	button 'plane_create' "plane" pos:[10,666] width:58 height:16 align:#left
------------------------------------------------------------------------------------------------------------file
	button 'open_btn' "open" pos:[99,579] width:48 height:16 align:#left
	button 'save_plus' "+" pos:[5,498] width:94 height:97 align:#left
	button 'merge_btn' "merge" pos:[99,515] width:48 height:16 align:#left
	button 'save_as' "save as" pos:[99,547] width:48 height:16 align:#left
	button 'exp_sel' "exp sel" pos:[99,563] width:48 height:16 align:#left
	button 'import_btn' "import" pos:[99,499] width:48 height:16 align:#left
	button 'save_sel' "save sel" pos:[99,531] width:48 height:16 align:#left
------------------------------------------------------------------------------------------------------------utill
	button 'Mesh_Hide_Unsel' "Hide Unsel" pos:[10,82] width:80 height:16 align:#left
	button 'Mesh_Hide_Sel' "Hide Sel" pos:[10,66] width:80 height:16 align:#left        
        
	button 'Mesh_Unhide' "Unhide All" pos:[11,98] width:80 height:16 align:#left
	button 'Freeze_tex' "freeze on tex" pos:[9,323] width:80 height:16 align:#left
	button 'disp_box' "displaybox" pos:[9,339] width:80 height:16 align:#left
	button 'spec_0' "spec.0" pos:[73,176] width:58 height:16 toolTip:"Specular 0" align:#left
	button 'p000' "pivot 0" pos:[92,376] width:41 height:46 align:#left
	button 'texnm' "Tex.name" pos:[73,208] width:58 height:16 toolTip:"diffuse texture == obj name.png" align:#left
	button 'nmf' "normal flip" pos:[9,307] width:80 height:16 align:#left
	button 'BFace' "B.F.culling" pos:[73,192] width:58 height:16 toolTip:"Back Face Culling / R.click off" align:#left
	button 'Highlight_btn' "Highlight" pos:[135,323] width:58 height:16 toolTip:"Morpher modifier delete" align:#left
	button 'Bracket_btn' "Bracket" pos:[135,339] width:58 height:16 toolTip:"Morpher modifier delete" align:#left
	button 'Rotate_y90' "Rotate.y90" pos:[138,130] width:58 height:16 toolTip:"Morpher modifier delete" align:#left
	button 'Light_2_btn' "2 Light" pos:[136,650] width:58 height:16 align:#left
	button 'Light_1_btn' "1 Light" pos:[73,650] width:58 height:16 align:#left
------------------------------------------------------------------------------------------------------------material
	button 'mat_one' "M.one" pos:[10,224] width:58 height:16 toolTip:"Material wire color random" align:#left
	button 'mat_null' "M.null" pos:[10,192] width:58 height:16 toolTip:"Material wire color only (No Material)" align:#left
	button 'mat_ran' "M.random" pos:[10,208] width:58 height:16 toolTip:"Material wire color random" align:#left
	button 'mat_side' "M.twoside" pos:[10,256] width:58 height:16 toolTip:"Material two side / R.click off" align:#left
	button 'mat_wire' "M.wire" pos:[10,240] width:58 height:16 toolTip:"Material Wire / R.click off" align:#left
	button 'mat_gray' "M.gray" pos:[10,176] width:58 height:16 toolTip:"Material Gray (standard)" align:#left
------------------------------------------------------------------------------------------------------------coord
	button 'lca' "L" pos:[180,97] width:15 height:16 align:#left
	button 'scr' "S" pos:[180,113] width:15 height:16 align:#left
	button 'viw' "V" pos:[180,81] width:15 height:16 align:#left
------------------------------------------------------------------------------------------------------------soft selection
	spinner 'SSFalloff' "Fall" pos:[138,393] width:45 height:16 align:#left
	spinner 'SSPin' "Pin" pos:[140,410] width:45 height:16 range:[0,1,0] scale:0.1 align:#left
	button 'sSEDist' "edge dist" pos:[135,375] width:59 height:16 align:#left
------------------------------------------------------------------------------------------------------------uv
	button 'uv256' "256" pos:[10,357] width:35 height:16 align:#left
	button 'uv512' "512" pos:[47,357] width:35 height:16 align:#left
	button 'uv1k' "1K" pos:[84,357] width:35 height:16 align:#left
	button 'uv2k' "2K" pos:[121,357] width:35 height:16 align:#left
	button 'uv4k' "4K" pos:[159,357] width:34 height:16 align:#left
------------------------------------------------------------------------------------------------------------Editor
	button 'LYE' "F8    Layer Explorer" pos:[148,552] width:50 height:43 align:#left
	button 'ScL' "S.Listener" pos:[148,525] width:50 height:27 align:#left
	button 'ScE' "S.Editor" pos:[148,498] width:50 height:27 align:#left
------------------------------------------------------------------------------------------------------------vertex control
	button 'V_Tick' "V.ticks" pos:[136,192] width:58 height:16 toolTip:"Vertex ticks / R.click off" align:#left
	button 'V_Size' "V.size" pos:[136,208] width:58 height:16 toolTip:"Vertex Size / RClick. small" align:#left
	button 'V_Color' "V.color" pos:[136,176] width:58 height:16 toolTip:"Vertex Color / R.click off" align:#left
------------------------------------------------------------------------------------------------------------Morper
	button 'Morp_name' "Morp.name" pos:[73,224] width:58 height:16 toolTip:"obj.name = _Morf" align:#left
	button 'Morp_modif' "Morp.modif" pos:[73,240] width:58 height:16 toolTip:"add Modfier Morpher" align:#left
	button 'Morp_del' "Morp.del" pos:[73,256] width:58 height:16 toolTip:"Morpher modifier delete" align:#left
------------------------------------------------------------------------------------------------------------Zbrush Export
	button 'Z_imp' "Z.imp" pos:[136,224] width:36 height:23 toolTip:"C:\Temp\exported.OBJ import " align:#left
	button 'Z_exp' "Z.exp" pos:[136,248] width:36 height:23 toolTip:"C:\Temp\exported.OBJ export " align:#left
	button 'Z_imp_ply' "i.ply" pos:[172,224] width:26 height:23 toolTip:"C:\Temp\exported.OBJ import " align:#left
	button 'Z_exp_ply' "e.ply" pos:[172,247] width:26 height:23 toolTip:"C:\Temp\exported.OBJ import " align:#left
------------------------------------------------------------------------------------------------------------Exp
	button 'obj_n_exp' "obj name export" pos:[101,425] width:95 height:21 across:3 align:#left
	button 'max_n_exp' "max name export" pos:[6,425] width:95 height:21 across:3 align:#left
------------------------------------------------------------------------------------------------------------Mesh QA
	button 'create_folder' "create folder" pos:[5,599] width:35 height:49 toolTip:"All($*) mesh triangle count export TXT file" align:#left
	button 'TCE' "Tri " pos:[41,599] width:35 height:25 toolTip:"All($*) mesh triangle count export TXT file" align:#left
	button 'XCE' "xView" pos:[41,624] width:35 height:25 toolTip:"xView test Export / isolate vertex / open edge / " align:#left
	button 'VCE' "VnVt " pos:[77,599] width:35 height:25 toolTip:"vertex normal(vn) and vertex texture(vt) count" align:#left
	button 'vt_Test' "vt test " pos:[77,624] width:35 height:25 toolTip:"vt Broken Test" align:#left
	button 'RL_Test' "R/L" pos:[113,599] width:35 height:25 toolTip:"left right test" align:#left
------------------------------------------------------------------------------------------------------------Exp opt
	button 'Eprpt' "Prompt" pos:[6,446] width:44 height:21 across:3 align:#left
	button 'chkchk' "chk" pos:[49,446] width:44 height:21 align:#left
	checkbox 'vt_chk' "vt" pos:[94,449] width:32 height:16 align:#left
	checkbox 'nm_chk' "vn" pos:[126,449] width:32 height:16 align:#left
	checkbox 'chk_FlipYZ' "FlipYZ" pos:[6,467] width:48 height:16 align:#left
	checkbox 'chk_crMat' "ExMat" pos:[6,482] width:48 height:16 align:#left
	checkbox 'chk_smt' "smt" pos:[158,449] width:38 height:16 align:#left
	checkbox 'chk_exMat' "CrMat" pos:[61,483] width:48 height:16 align:#left
	checkbox 'chk_Line' "Line" pos:[61,468] width:48 height:16 align:#left
	checkbox 'opt_v' "v" pos:[113,482] width:28 height:16 align:#left
	checkbox 'opt_n' "n" pos:[139,482] width:28 height:16 align:#left
	checkbox 'opt_t' "t" pos:[167,483] width:28 height:16 align:#left
	label 'optimize_lbl' "optimize" pos:[132,469] width:43 height:13 align:#left

------------------------------------------------------------------------------------------------------------ End of Layout

fn off_state = (
	selBySG1.state = false
	selBySG2.state = false
	selBySG3.state = false
	selBySG4.state = false
	selBySG5.state = false
	selBySG6.state = false
	selBySG7.state = false
	selBySG8.state = false
	selBySG9.state = false
	selBySG10.state = false
	selBySG11.state = false
	selBySG12.state = false
	selBySG13.state = false
	selBySG14.state = false
	selBySG15.state = false
	selBySG16.state = false
	)
fn on_state = (
	selBySG1.state = true
	selBySG2.state = true
	selBySG3.state = true
	selBySG4.state = true
	selBySG5.state = true
	selBySG6.state = true
	selBySG7.state = true
	selBySG8.state = true
	selBySG9.state = true
	selBySG10.state = true
	selBySG11.state = true
	selBySG12.state = true
	selBySG13.state = true
	selBySG14.state = true
	selBySG15.state = true
	selBySG16.state = true
	)

fn SG_callBack a b= (
	if classOf $ == Editable_Poly then
		(
			j = getFaceSelection selection[1] as array
			
			if j[1] != undefined and j.count != 0 then
			(
				off_state()
				i = polyop.getFaceSmoothGroup $ j[1]
				case i of
				(
					1 : selBySG1.state = true 
					2 : selBySG2.state = true
					4 : selBySG3.state = true
					8 : selBySG4.state = true
					16 : selBySG5.state = true
					32 : selBySG6.state = true
					64 : selBySG7.state = true
					128 : selBySG8.state = true
					256 : selBySG9.state = true
					512 : selBySG10.state = true
					1024 : selBySG11.state = true
					2048 : selBySG12.state = true
					4096 : selBySG13.state = true
					8192 : selBySG14.state = true
					16384 : selBySG15.state = true
					32768 : selBySG16.state = true
				)
				
			)
				
		)
)
-- 	(
-- 		SG_callBack = undefined
-- 		gc light:true	
-- 	)

fn rol_EditPoly =
(
	
	rollout Edit_Rol "Testing Buttons" width:162 height:86
	(
		button 'Editable_Poly_Button' "Editable Poly first!" pos:[22,15] width:115 height:55 align:#left 
	 	on Editable_Poly_Button pressed do
		(
			convertTo $ Editable_Poly
			DestroyDialog Edit_Rol
		)
	)
createDialog Edit_Rol 
)

fn selSmG SelVal =
(
	if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
	(
		if classOf $ != Editable_Poly then rol_EditPoly() else
		(
		max modify mode
		subobjectLevel = 4
		$.EditablePoly.selectBySmoothGroup SelVal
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
		-- selBynum.highlightColor = selBycol
		selBynum.state = true
		CompleteRedraw()
		)
	)

)

fn setSmG SetVal =
(
	if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
	(
		if classOf $ != Editable_Poly then rol_EditPoly() else
		(
		max modify mode
		subobjectLevel = 4
		$.EditablePoly.setSmoothingGroups SetVal -1 1

		$.showVertexColors = true
		$.vertexColorsShaded = true
		
		setBycol = case SetVal of 
		(
		1 : color 230 50 50
		2 : color 200 200 0
		4 : color 120 200 60
		8 : color 90 150 230
		16 : color 240 150 190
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
		setBynum.state = true
		-- setBynum.highlightColor = setBycol

		CompleteRedraw()
		)
	)
)

fn setBySG_FN =(
	if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
	(
		if classOf $ != Editable_Poly then rol_EditPoly() else
		(
	
		off_state()
		$.showVertexColors = true
		$.vertexColorsShaded = true

		max modify mode
		subobjectLevel = 4

		$.EditablePoly.selectBySmoothGroup 1
		$.EditablePoly.SetFaceColor (color 230 50 50) #VertexColor
		s1 = getFaceSelection selection[1] as Array
		
		$.EditablePoly.selectBySmoothGroup 2
		$.EditablePoly.SetFaceColor (color 200 200 0) #VertexColor
		s2 = getFaceSelection selection[1] as Array
		
		$.EditablePoly.selectBySmoothGroup 4
		$.EditablePoly.SetFaceColor (color 120 200 60) #VertexColor
		s3 = getFaceSelection selection[1] as Array
		
		$.EditablePoly.selectBySmoothGroup 8
		$.EditablePoly.SetFaceColor (color 90 150 230) #VertexColor
		s4 = getFaceSelection selection[1] as Array
		
		$.EditablePoly.selectBySmoothGroup 16
		$.EditablePoly.SetFaceColor (color 240 150 190) #VertexColor
		s5 = getFaceSelection selection[1] as Array
		
		$.EditablePoly.selectBySmoothGroup 32
		$.EditablePoly.SetFaceColor (color 145 0 224) #VertexColor
		s6 = getFaceSelection selection[1] as Array
		
		$.EditablePoly.selectBySmoothGroup 64
		$.EditablePoly.SetFaceColor (color 224 0 224) #VertexColor
		s7 = getFaceSelection selection[1] as Array
		
		$.EditablePoly.selectBySmoothGroup 128
		$.EditablePoly.SetFaceColor (color 224 224 224) #VertexColor
		s8 = getFaceSelection selection[1] as Array
		
		$.EditablePoly.selectBySmoothGroup 256
		$.EditablePoly.SetFaceColor (color 124 0 0) #VertexColor
		s9 = getFaceSelection selection[1] as Array
		
		$.EditablePoly.selectBySmoothGroup 512
		$.EditablePoly.SetFaceColor (color 124 045 0) #VertexColor
		s10 = getFaceSelection selection[1] as Array
		
		$.EditablePoly.selectBySmoothGroup 1024
		$.EditablePoly.SetFaceColor (color 124 124 0) #VertexColor
		s11 = getFaceSelection selection[1] as Array
		
		$.EditablePoly.selectBySmoothGroup 2048
		$.EditablePoly.SetFaceColor (color 124 124 0) #VertexColor
		s12 = getFaceSelection selection[1] as Array
		
		$.EditablePoly.selectBySmoothGroup 4096
		$.EditablePoly.SetFaceColor (color 0 145 124) #VertexColor
		s13 = getFaceSelection selection[1] as Array
		
		$.EditablePoly.selectBySmoothGroup 8192
		$.EditablePoly.SetFaceColor (color 145 0 124) #VertexColor
		s14 = getFaceSelection selection[1] as Array
		
		$.EditablePoly.selectBySmoothGroup 16384
		$.EditablePoly.SetFaceColor (color 124 0 124) #VertexColor
		s15 = getFaceSelection selection[1] as Array
		
		$.EditablePoly.selectBySmoothGroup 32768
		$.EditablePoly.SetFaceColor (color 124 124 124) #VertexColor
		s16 = getFaceSelection selection[1] as Array
		
		max select none
		
		if s1.count != 0 then selBySG1.state = true
		if s2.count != 0 then selBySG2.state = true
		if s3.count != 0 then selBySG3.state = true
		if s4.count != 0 then selBySG4.state = true
		if s5.count != 0 then selBySG5.state = true
		if s6.count != 0 then selBySG6.state = true
		if s7.count != 0 then selBySG7.state = true
		if s8.count != 0 then selBySG8.state = true
		if s9.count != 0 then selBySG9.state = true
		if s10.count != 0 then selBySG10.state = true
		if s11.count != 0 then selBySG11.state = true
		if s12.count != 0 then selBySG12.state = true
		if s13.count != 0 then selBySG13.state = true
		if s14.count != 0 then selBySG14.state = true
		if s15.count != 0 then selBySG15.state = true
		if s16.count != 0 then selBySG16.state = true
		
		)


	)

)





	









	



------------------------------------------------------------------------------------------------------------FN
fn bakedObject TexSize = 
(
	if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else 
	(
		bakedObject = selection[1]
		max modify mode
		----------------------------------------------------    define Unwrap_UVW modifier
		defUnwrapMod = Unwrap_UVW()
		----------------------------------------------------    set map chanel to 1
		defUnwrapMod.setMapChannel 1
		----------------------------------------------------    add Unwrap_UVW modifier to baked object
		addModifier bakedObject defUnwrapMod
		----------------------------------------------------    define the size of UV template map
		defUnwrapMod.renderuv_width = TexSize
		defUnwrapMod.renderuv_height = TexSize
		
		defUnwrapMod.renderuv_fillmode = 0
		defUnwrapMod.renderuv_seamColor = green
		defUnwrapMod.renderuv_showframebuffer = on
		defUnwrapMod.renderuv_force2sided = false
		defUnwrapMod.renderuv_fillColor = black
		defUnwrapMod.renderuv_showoverlap = false
		defUnwrapMod.renderuv_overlapColor = red
		defUnwrapMod.renderuv_edgeColor = white
		defUnwrapMod.renderuv_visibleedges = true
		defUnwrapMod.renderuv_invisibleedges = false
		defUnwrapMod.renderuv_seamedges = false                
		
		----------------------------------------------------    define the path where to store UV template map
		i = sysInfo.username
		uvSavePath = "C:/Users/" + i +  "/Desktop/" + bakedObject.name + ".png"
		uvRenderPath = uvSavePath
		----------------------------------------------------    render UV template
		defUnwrapMod.renderUV uvRenderPath    
		----------------------------------------------------    delete Unwrap_UVW modifier
		deleteModifier bakedObject 1 
	)
)

fn ChkObjExpOpt =
(
	theINI = objExp.getIniName ()
	if  (getIniSetting theINI"Geometry" "TextureCoords") == "0" then vt_chk.checked = false else vt_chk.checked = true
	if  (getIniSetting theINI"Geometry" "Normals") == "0" then nm_chk.checked = false else nm_chk.checked = true

	if  (getIniSetting theINI"Optimize" "optVertex") == "0" then	opt_v.checked = false else	opt_v.checked = true
	if  (getIniSetting theINI"Optimize" "optNormals") == "0" then	opt_n.checked = false else	opt_n.checked = true
	if  (getIniSetting theINI"Optimize" "optTextureCoords") == "0" then	opt_t.checked = false else	opt_t.checked = true

	if  (getIniSetting theINI"Geometry" "FlipZyAxis") == "0" then	chk_FlipYZ.checked = false else	chk_FlipYZ.checked = true
	if  (getIniSetting theINI"Geometry" "Shapes") == "0" then	chk_Line.checked = false else	chk_Line.checked = true
	if  (getIniSetting theINI"Geometry" "SmoothingGroups") == "0" then	chk_smt.checked = false else	chk_smt.checked = true

	if  (getIniSetting theINI"Material" "CreateMatLibrary") == "0" then	chk_crMat.checked = false else	chk_crMat.checked = true
	if  (getIniSetting theINI"Material" "UseMaterial") == "0" then	chk_exMat.checked = false else	chk_exMat.checked = true
)

------------------------------------------------------------------------------------------------------------Exp opt













------------------------------------------------------------------------------------------------------------Exp opt

------------------------------------------------------------------------------------------------------------Uv Seams







--on spn2 changed val do ( smtVal.text = ( (spn2.value)as string ) )











	



	








	





















	













	

	


	


	on gui_rollout1 open do
	( 
	ChkObjExpOpt() 
	nodeVertsChange = nodeEventCallback subobjectSelectionChanged:SG_callBack
	)
	on detach_ele pressed do
	(
	LcT = getLocalTime() 
	
	h = ((LcT[5] * 60) * 60)
	m = (LcT[6] * 60)
	s = (LcT[7]) 
	
	t = (h + m +  s) as string
	
	ele = polyop.getFaceSelection $
	new_name = $.name + "_" + t
	
	polyop.detachFaces $ ele asNode:true name:new_name
	)
	on edge_split pressed do
	(
		$.EditablePoly.ConvertSelectionToBorder #Face #Edge
		$.EditablePoly.splitEdges ()
		max select none
		subobjectlevel = 5
	)
	on invert_weld pressed do
	(
		max select invert
		$.EditablePoly.ConvertSelection #Face #Vertex
		$.weldThreshold = 0.001
		polyop.weldVertsByThreshold $ #selection
		max select none
		
		xViewChecker.on = on
		xViewChecker.autoUpdate = on
		xViewChecker.activeIndex = 3
	)
	on uv_split pressed do
	(
		modPanel.addModToSelection (EditPolyMod ()) ui:on
		subObjectLevel = 4
		$.modifiers[#Edit_Poly].ConvertSelectionToBorder #Face #Edge
		subobjectLevel = 2
		$.modifiers[#Edit_Poly].ButtonOp #SplitEdges
		max select none
	)
	on Welder_001 pressed do
	(
		i = subObjectLevel
		if i == 5 then 
			($.EditablePoly.ConvertSelectionToBorder #Element #Vertex)
		else if i == 4 then 
			($.EditablePoly.ConvertSelectionToBorder #Face #vertex)
		$.weldThreshold = 0.001
		polyop.weldVertsByThreshold $ #selection
	-- 	$.popupDialog #WeldSelected
	-- 	$.weldThreshold = 0.001
	)
	on EC_001 pressed do
	(
		modPanel.addModToSelection (Chamfer ()) ui:on
		$.modifiers[#Chamfer].amount = 0.001
		$.modifiers[#Chamfer].smooth = off
	)
	on spn2 buttonup do
	(   
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
		(
			if classOf $ != Editable_Poly then rol_EditPoly() else
			(  
			max modify mode
			subobjectlevel = 4
			max select all
			sel = selection as array 
			for obj in sel do 
				(
				obj.autoSmoothThreshold = (spn2.value)
				polyop.autoSmooth $
				)
			max select none
			setBySG_FN()
			)
			
		)
	)
	on smt_gr1 pressed do
	( 
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
		(
		if classOf $ != Editable_Poly then rol_EditPoly() else
			(
			max modify mode
			subobjectlevel = 4
			max select all
			
			$.EditablePoly.setSmoothingGroups 0 -1 1
			$.EditablePoly.setSmoothingGroups 1 -1 1
			max select none
			--max create mode
			setBySG_FN()
			)
		)
	)
	on Reset_CUI pressed do
	(
	macros.run "0_MS" "MS_CUI"
		
	-- macroScript MS_CUI
	-- category:"0_MS"
	-- toolTip:"MS_CUI"
	
	)
	on setBySG_bt pressed do
		(setBySG_FN() )
	on Vcol pressed do
	(
		sel = selection as array
		for obj in sel do
			(
			i = obj.showVertexColors
			if  i == false then
			(
				obj.showVertexColors = true
				obj.vertexColorsShaded = true
			)
			else 
			(
				obj.showVertexColors = false
				obj.vertexColorsShaded = false
			)
				
			)
		select sel
		CompleteRedraw()
	)
	on clear_Vcol pressed do
	(
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
		(
			if classOf $ != Editable_Poly then rol_EditPoly() else
			(
				channelInfo.ClearChannel $ 0
				convertToPoly $
				max modify mode
				$.showVertexColors = false
				
				subobjectlevel = 4
				max select all
				
				$.EditablePoly.setSmoothingGroups 0 -1 1
				$.EditablePoly.setSmoothingGroups 1 -1 1
				max select none
	
			)
		)
	)
	on selBySG1 changed state do
		(selSmG(1) )
	on selBySG1 rightClick do
		(setSmG(1) )
	on selBySG2 changed state do
		(selSmG(2) )
	on selBySG2 rightClick do
		(setSmG(2) )
	on selBySG3 changed state do
		(selSmG(4) )
	on selBySG3 rightClick do
		(setSmG(4) )
	on selBySG4 changed state do
		(selSmG(8) )
	on selBySG4 rightClick do
		(setSmG(8) )
	on selBySG5 changed state do
		(selSmG(16) )
	on selBySG5 rightClick do
		(setSmG(16) )
	on selBySG6 changed state do
		(selSmG(32) )
	on selBySG6 rightClick do
		(setSmG(32) )
	on selBySG7 changed state do
		(selSmG(64) )
	on selBySG7 rightClick do
		(setSmG(64) )
	on selBySG8 changed state do
		(selSmG(128) )
	on selBySG8 rightClick do
		(setSmG(128) )
	on selBySG9 changed state do
		(selSmG(256) )
	on selBySG9 rightClick do
		(setSmG(256) )
	on selBySG10 changed state do
		(selSmG(512) )
	on selBySG10 rightClick do
		(setSmG(512) )
	on selBySG11 changed state do
		(selSmG(1024) )
	on selBySG11 rightClick do
		(setSmG(1024) )
	on selBySG12 changed state do
		(selSmG(2048) )
	on selBySG12 rightClick do
		(setSmG(2048) )
	on selBySG13 changed state do
		(selSmG(4096) )
	on selBySG13 rightClick do
		(setSmG(4096) )
	on selBySG14 changed state do
		(selSmG(8192) )
	on selBySG14 rightClick do
		(setSmG(8192) )
	on selBySG15 changed state do
		(selSmG(16384) )
	on selBySG15 rightClick do
		(setSmG(16384) )
	on selBySG16 changed state do
		(selSmG(32768) )
	on selBySG16 rightClick do
		(setSmG(32768) )
	on uv_seam pressed do
	(
	    global UvSeamChecker
	
	    struct UvSeamCheckerStruct (
	
	        channel = 1,
	        dialog = undefined,
	        facen = 1,
	        edges = #(),
	
	        fn geomCheck theTime node result = (
	            local t = timestamp()
	            local fan = node.faces.count
	            if (UvSeamChecker.facen == fan) then ()--do nothing
	            else (
	                UvSeamChecker.facen = node.faces.count
	                local mesh = snapshotasmesh node
	                local edges = #()
	                local verts = #()
	                
	                if meshop.getmapsupport mesh channel do  (
	                    print(channel)
	                    numtverts = meshop.getnummapverts mesh channel
	                    getmapface = meshop.getmapface
	                    
	                    tfaces = for f=1 to mesh.numfaces collect (getmapface mesh channel f)
	                    
	                    local emesh = TriMesh()
	                    setmesh emesh numverts:numtverts numfaces:mesh.numfaces
	                    setmesh emesh faces:tfaces
	
	                    seamed = meshop.getopenedges emesh 
	                    opened = meshop.getopenedges mesh * seamed
	                    faces = meshop.getfacesusingedge mesh seamed
	                    for f in faces do (
	                        local vv = getface mesh f
	                        e = f*3 - 3
	                        
	                        if seamed[e += 1] and (vv[1] < vv[2] or opened[e]) do append verts #(int vv.x, int vv.y)     -- get the indices of the vertices only
	                        if seamed[e += 1] and (vv[2] < vv[3] or opened[e]) do append verts #(int vv.y, int vv.z)
	                        if seamed[e += 1] and (vv[3] < vv[1] or opened[e]) do append verts #(int vv.x, int vv.z)
	                        
	                    )
	                    
	                    
	                )
	                fn difx a b = (
	                    arr = #()
	                    for e in a do (
	                        idx = finditem b e
	                        if idx == 0 then
	                        append arr e
	                    )
	                    return arr
	                )
	                local getVertEdges = polyop.getEdgesUsingVert
	                /**local seamverts = join (for v in verts collect v[1]) (for v in verts collect v[2])
	                print("1:" + (timestamp() - t) as string)
	                local allfaces = node.faces
	                print("2:" + (timestamp() - t) as string)
	                local allvertex = for v in node.verts collect v.index--polyop.getVertsUsingFace node allfaces
	                print("3:" + (timestamp() - t) as string)
	                local alledges  = for e in node.edges collect e.index --polyop.getEdgesUsingFace node allfaces
	                print("4:" + (timestamp() - t) as string)
	                local iv = (allvertex as bitarray - seamverts as bitarray)as array --difx allvertex seamverts 
	                print("5:" + (timestamp() - t) as string)
	                local ie = polyop.getEdgesUsingVert node iv
	                print("6:" + (timestamp() - t) as string)
	                edges = difx alledges ie
	                print("7:" + (timestamp() - t) as string)
	                --
	                **/
	                --for v in verts do join edges ((getVertEdges node v[1]) * (getVertEdges node v[2])) --get edge between two verts
	                for i = 1 to verts.count do append edges (((getVertEdges node verts[i][1]) * (getVertEdges node verts[i][2]))as array)[1]
	                free mesh
	                free emesh
	                UvSeamChecker.edges = edges
	            )
	            join result UvSeamChecker.edges
	            2
	        ),
	     
	        fn supportedCheck node = (classof node == Editable_Poly or classof node == PolyMeshObject),
	        
	        fn configDialog = (
	            try(destroyDialog UvSeamChecker.dialog)catch()
	            rollout config "Config" (
	                spinner channelspinner "UV Channel:" range:[1,1000000,UvSeamChecker.channel] type:#integer
	                on channelspinner changed value do (
	                    UvSeamChecker.channel = value
	                    XViewChecker.runCheck CurrentTime
	                    max views redraw
	                )   
	            )
	            createDialog config
	            setDialogPos config mouse.screenpos
	            UvSeamChecker.dialog = config
	        ),
	        
	        fn textOverride = (xViewChecker.getCurrentOutputCount() as string ),
	        fn dispOverride theTime theNode theHwnd theResults = (
	          local theColor = red
	          XViewChecker.displayResults theColor theTime theNode theHwnd #Edges theResults
	        )
	    )
	     
	    try(destroyDialog UvSeamChecker.UvSeamCheckerDialog)catch()
	    UvSeamChecker = UvSeamCheckerStruct()
	     
	    XViewChecker.unRegisterChecker "Uv Seams"
	    XViewChecker.registerChecker UvSeamChecker.geomCheck UvSeamChecker.supportedCheck #Edges "Uv Seams" UvSeamChecker.configDialog UvSeamChecker.textOverride undefined --UvSeamChecker.dispOverride
		
		xViewChecker.on = on
		xViewChecker.autoUpdate = on	
		xViewChecker.seeThrough = on
		xViewChecker.activeIndex = 11	
		
	)
	on uv_seam rightClick do
	(
		xViewChecker.on = off
	)
	on flat_shade pressed do
		(actionMan.executeAction 0 "554")  -- Views: Viewport Visual Style Consistent Colors
	on default_shade pressed do
		(actionMan.executeAction 0 "63566")  -- Views: Default Shading
	on wire_shade pressed do
		(actionMan.executeAction 0 "369")  -- Views: View Edged Faces Toggle)
	on NDisp pressed do
	(
		global ViewportTextDisplay
		UnregisterRedrawViewsCallback
		fn  ViewportTextDisplay =
		(
			gw.setTransform (Matrix3 1)
			for obj in objects where obj.isselected == true do
			(
				text = (obj.name as string) -- + "\n" + (obj.mesh.numfaces as string)
				gw.text obj.center (text) color:Yellow
				--gw.text obj.min (obj.mesh.numfaces as string) color:Yellow
			)
		)
		RegisterRedrawViewsCallback ViewportTextDisplay
		gw.UpdateScreen()
	)
	on NDisp rightClick do
	(
		UnregisterRedrawViewsCallback ViewportTextDisplay
		gw.UpdateScreen()
	)
	on SDisp pressed do
	(
		global ViewportTextDisplay_Snap
		UnregisterRedrawViewsCallback
		fn  ViewportTextDisplay_Snap =
		(
			gw.setTransform (Matrix3 1)
			for obj in objects where obj.isselected == true do
			(
				text = "Snap : " +(snapMode.hit as string) 
				gw.text obj.max (text) color:Yellow
				--gw.text obj.min (obj.mesh.numfaces as string) color:Yellow
			)
		)
		RegisterRedrawViewsCallback ViewportTextDisplay_Snap
		gw.UpdateScreen()
	)
	on SDisp rightClick do
	(
		UnregisterRedrawViewsCallback ViewportTextDisplay_Snap
		gw.UpdateScreen()
	)
	on oeDisp pressed do
	(	
		global ViewportTextDisplay_OE
		UnregisterRedrawViewsCallback
		fn ViewportTextDisplay_OE =
		(
			gw.setTransform (Matrix3 1)
			sel = selection as array
			for obj in sel do
			(
				if classOf obj != Editable_Poly 
				then
				(
					messagebox "Editable_Poly first!" title:"Warning" beep:off
					UnregisterRedrawViewsCallback ViewportTextDisplay_OE
				)
				else
				(
					i = polyop.getOpenEdges obj as Array
					text = "\n" + (i.count as string)
					if i.count > 0 then text_col = Red else text_col = yellow
					gw.text obj.center (text) color:text_col
				)
			)
		)
		RegisterRedrawViewsCallback ViewportTextDisplay_OE
		gw.UpdateScreen()
		CompleteRedraw()
	)
	on oeDisp rightClick do
	(
		UnregisterRedrawViewsCallback ViewportTextDisplay_OE
		gw.UpdateScreen()
	)
	on oeSel pressed do
	(
	sel = selection as array
	OpenEdge_sel = #()
	for obj in sel do
		(
			if classOf obj != Editable_Poly 
			then
			(
				messagebox "Editable_Poly first!" title:"Warning" beep:off
			)
			else
			(
				i = polyop.getOpenEdges obj as Array
				if i.count > 0 then append OpenEdge_sel obj 
			)
		select OpenEdge_sel
		)
	)
	on stk_off pressed do
	(
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
		(
			local modpanel = GetCommandPanelTaskMode()
			with undo off with redraw off
			(
				for o in selection where o.modifiers.count > 0 do o.modifiers.enabled = keyboard.shiftPressed
				if modpanel == #create then (setCommandPanelTaskMode #modify ; setCommandPanelTaskMode #create)
				else (setCommandPanelTaskMode #create ; setCommandPanelTaskMode #modify)
			)
		
		)    
	
	)
	on visibility_sld changed val do
	(
		actionMan.executeAction -844228238 "13"  -- Viewport Lighting and Shadows: Standard
		sel = selection as array 
		for obj in sel do 
			if selection.count != 0 do  with redraw off (obj.visibility = Bezier_Float() ;obj.visibility.controller.value = val ;visVal.text = ((obj.visibility.controller.value)as string))
	)
	on visibility_sld rightClick do
	(
		sel = selection as array 
		for obj in sel do
			if selection.count != 0 do   with redraw off  (obj.visibility = Bezier_Float() ;obj.visibility.controller.value = 1 ) ; visibility_sld.value = 1    ;visVal.text = "1"    
	)
	on center_sym pressed do
	(
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
		(
			subobjectLevel = 0
			selection.pivot.x = 0        
			selection.pivot.y = 0    
			modPanel.addModToSelection (symmetry ()) ui:on        
	
			$.modifiers[#Symmetry].PlanarX = on
			$.modifiers[#Symmetry].PlanarZ = off
			$.modifiers[#Symmetry].PlanarY = off
			$.modifiers[#Symmetry].PlanarFlipX = on
			$.modifiers[#Symmetry].slice = 1
			$.modifiers[#Symmetry].weld = 1
			$.modifiers[#Symmetry].threshold = 0.01
		)
	)
	on edsym pressed do
	(
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
		(
			$.modifiers.enabled = false
			modPanel.addModToSelection (symmetry ()) ui:on        
	
			$.modifiers[#Symmetry].PlanarX = on
			$.modifiers[#Symmetry].PlanarZ = off
			$.modifiers[#Symmetry].PlanarY = off
			$.modifiers[#Symmetry].PlanarFlipX = on
			$.modifiers[#Symmetry].slice = 1
			$.modifiers[#Symmetry].weld = 1
			$.modifiers[#Symmetry].threshold = 0.01
			$.modifiers.enabled = true
		)
	)
	on sphere_create pressed do
		(Sphere typeInRadius:50 radius:50 pos:[0,0,0] isSelected:on)
	on quadsphere_create pressed do
	(
		Box length:20 width:20 height:20 pos:[0,0,0] isSelected:on lengthsegs:8 widthsegs:8 heightsegs:8
		smt = Smooth()
		spy = Spherify()
		addModifier $ smt 
		addModifier $ spy
		$.modifiers[#Smooth].smoothingBits = 1
	)
	on box_create pressed do
		(Box length:50 width:50 height:50 pos:[0,0,0] isSelected:on )
	on cylinder_create pressed do
		(Cylinder radius:50 height:30 pos:[0,0,0] isSelected:on)
	on line_create pressed do
		(StartObjectCreation Line)
	on plane_create pressed do
		(Plane length:50 width:50 transform:(matrix3 [1,0,0] [0,0,1] [0,-1,0] [0,0,0]) isSelected:on)
	on open_btn pressed do
		(max file open)
	on save_plus pressed do
		(max saveplus)
	on merge_btn pressed do
		(max file merge)
	on save_as pressed do
		(max file saveas)
	on exp_sel pressed do
		(max file export selected)
	on import_btn pressed do
		(max file import)
	on save_sel pressed do
		(max file save selected)
	on Mesh_Hide_Unsel pressed do
	(
		max modify mode
		subobjectLevel = 4
		macros.run "Ribbon - Modeling" "HideUnSelected"
		)
	on Mesh_Hide_Sel pressed do
	(
		max modify mode
		subobjectLevel = 4
		macros.run "Ribbon - Modeling" "HideSelected"
		
		)
	on Mesh_Unhide pressed do
	(
		max modify mode
		subobjectLevel = 4
		macros.run "Ribbon - Modeling" "UnhideAll"
		)
	on Freeze_tex pressed do
	(
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
		(
			$.showFrozenInGray = off
			max freeze selection
		)
	)
	on Freeze_tex rightClick do
	(
		actionMan.executeAction 0 "283"  -- Tools: Unfreeze All
	)
	on disp_box pressed do
	(	
		sel = selection as array
		for obj in sel do
		(
			select obj
			i = $.boxmode
			if i == false then
				$.boxmode = on    
			if i == true then
				$.boxmode = off       
		)
		select sel
	)
	on disp_box rightClick do
	(	
		sel = selection as array
		for obj in sel do
		(
			select obj
			i = $.boxmode
			if i == true then
			$.boxmode = off       
		)
		select sel
	)
	on spec_0 pressed do
	(
		sel = selection as array 
		for obj in sel do 
		(
			select obj
			mat_nm_1 = $.material.name
			mat_nm_2 = $.material
			
			mat_nm_str = mat_nm_2 as string
			
			mat_nm_Physical = mat_nm_1 + ":Physical_Material"
			mat_nm_Standard = mat_nm_1 + ":Standard__Legacy"
		
			if mat_nm_str == mat_nm_Physical then
				$.material.roughness = 1
			if mat_nm_str == mat_nm_Standard then
				$.material.specularLevel = 0
		)
		select sel
		completeredraw()
	)
	on p000 pressed do
	(
	if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else 
		(	
		$.pivot = [0,0,0]
		)
	)
	on texnm pressed do
	(
		sel = selection as array
		for obj in sel do
		(	
			myBmp = bitmaptexture filename:(obj.name + ".png")
			newmat = Standardmaterial()
			obj.material = newmat
			obj.material.diffusemap = myBmp
			obj.material.name = obj.name		
			-- 	$.material.base_color_map = myBmp
			-- 	$.material.roughness = 1		
		)
	)
	on nmf pressed do
	(
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else 
		(		
			max create mode
			sel = selection as array 
			for obj in sel do 
				(
					nm = Normalmodifier ()
					addModifier obj nm 
					obj.modifiers[#Normal].flip = on
					ConvertTo obj Editable_Poly			
				)
			max create mode
			completeredraw()
		)
	)
	on BFace pressed do
	(
		sel = selection as array
		for obj in sel do
			(
			if  obj.backfacecull == true then
					obj.backfacecull = false
			else if  obj.backfacecull == false then
				obj.backfacecull = true
			)
		select sel
	)
	on BFace rightClick do
	(
		sel = selection as array
		for obj in sel do
			(
			if  obj.backfacecull == true then
				obj.backfacecull = false
			)
		select sel
	)
	on Highlight_btn pressed do
		(actionMan.executeAction 0 "470") -- Views: Selection/Preview Highlights Toggle
	on Bracket_btn pressed do
		(actionMan.executeAction 0 "370")  -- Tools: Viewport Selection Show Selection Bracket Toggle
	on Rotate_y90 pressed do
	(
		viewport.rotate (quat 0 0 90 0) --center:[10,10,0]
		max zoomext sel
		completeredraw()
	)
	on Light_2_btn pressed do
		( (NitrousGraphicsManager.GetActiveViewportSetting()).DefaultLightMode = #TwoLights)
	on Light_1_btn pressed do
		( (NitrousGraphicsManager.GetActiveViewportSetting()).DefaultLightMode = #OneLight )
	on mat_one pressed do
	(
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
		(
			$.mat = null		
			$.wirecolor = color (random 0 255) (random 0 255) (random 0 255)
			completeredraw()
		)
	)
	on mat_null pressed do
	(
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
		(
			$.mat = null			
		)
		completeredraw()
	)
	on mat_null rightClick do
	(
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
		(
			$.mat = null
			for obj in selection do (obj.wirecolor = color (random 0 255) (random 0 255) (random 0 255))
			completeredraw()
		)
	)
	on mat_ran pressed do
	(
		for obj in selection do 
		(
			obj.showVertexColors = false
			obj.vertexColorsShaded = false
			
			$.mat = null 
			obj.wirecolor = color (random 0 255) (random 0 255) (random 0 255)
		)	
		completeredraw()
	)
	on mat_side pressed do
	(
		sel = selection as array
		for obj in sel do
		(
			select obj
			if  $.material.twoSided == true then
				$.material.twoSided = false
			else if  $.material.twoSided == false then
				$.material.twoSided = true				
		)
		select sel
	)
	on mat_side rightClick do
	(
		sel = selection as array
		for obj in sel do
		(
			select obj
			if  $.material.twoSided == true then
				$.material.twoSided = false
			
		)
		select sel
	)
	on mat_wire pressed do
	(
		if $.material == undefined then messagebox "Material Undefined " title:"Warning" beep:off else
		(
			sel = selection as array
			for obj in sel do
			(
				obj.material.wire = true
			)
			select sel
		)
		completeredraw()
	)
	on mat_wire rightClick do
	(
		if $.material == undefined then messagebox "Material Undefined " title:"Warning" beep:off else
		(
			sel = selection as array
			for obj in sel do
			(
				obj.material.wire = false
			)
			select sel
		)
		completeredraw()
	)
	on mat_gray pressed do
	(	
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
			(
				$.material = StandardMaterial specularLevel:57 glossiness:22
			)
		completeredraw()
	)
	on mat_gray rightClick do
	(	
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
		(
			$.material = Physical_Material roughness:0.6
			completeredraw()
		)
	)
	on lca pressed do
		(toolMode.coordsys #local)
	on scr pressed do
		(toolMode.coordsys #screen)
	on viw pressed do
		(toolMode.coordsys #view)
	on SSFalloff changed val do
		($.falloff = (SSFalloff.value) )
	on SSPin changed val do
		($.pinch = (SSPin.value))
	on sSEDist pressed do
	(
		i = $.ssUseEdgeDist
		if i == true do
			$.ssUseEdgeDist = off
			$.ssEdgeDist = 1000
		if i == false do
			$.ssUseEdgeDist = on
			$.ssEdgeDist = 1000
	)
	on uv256 pressed do
		(bakedObject(256) )
	on uv512 pressed do
		(bakedObject(512) )
	on uv1k pressed do
		(bakedObject(1024) )
	on uv2k pressed do
		(bakedObject(2048) )
	on uv4k pressed do
		(bakedObject(4096) )
	on LYE pressed do
	(
		macros.run "Scene Explorer" "SELayerExplorer"
		SceneExplorerManager.CloseExplorer "Layer Explorer"
		SceneExplorerManager.OpenExplorer "Layer Explorer"
		SceneExplorerManager.SetExplorerPosition "Layer Explorer" [1913 ,0]
		SceneExplorerManager.SetExplorerSize "Layer Explorer" [509,1018]
	)
	on ScL pressed do
		(actionMan.executeAction 0 "40472" )-- MAX Script: MAXScript Listener
	on ScE pressed do
		(actionMan.executeAction 0 "40839" )  -- MAX Script: MAXScript Editor
	on V_Tick pressed do
	(
	sel = selection as array
	for obj in sel do
	(
		obj.vertexTicks = on
	)
	select sel
	)
	on V_Tick rightClick do
	(
		sel = selection as array
		for obj in sel do
		(
			obj.vertexTicks = off
		)
		select sel
	)
	on V_Size pressed do
		(preferences.useLargeVertexDots = true)
	on V_Size rightClick do
		(preferences.useLargeVertexDots = false)
	on V_Color pressed do
	(
		sel = selection as array
		for obj in sel do
			(
			i = obj.showVertexColors
			if  i == false then
			(
				obj.showVertexColors = true
				obj.vertexColorsShaded = true
			)
			else 
			(
				obj.showVertexColors = false
				obj.vertexColorsShaded = false
			)
				
			)
		select sel
		CompleteRedraw()
	)
	on Morp_name pressed do
	(
		sel = selection as array
		for obj in sel do
		(
			i = $.name
			ii = i + "_Morp"
			$ .name = ii
		)
		select sel
	)
	on Morp_modif pressed do
	(
		for o in selection do if  superClassOf  o == geometryClass do 
		(
			for theModifier in o.modifiers where classOf theModifier == Morpher do
			(
				deleteModifier o theModifier
			)
		)
			
		sel = selection as array
		
		for obj in sel do
		(
			select obj
			i = $.name
			ii = i + "_Morp"
			
			modPanel.addModToSelection (Morpher ()) ui:on
				
			WM3_MC_BuildFromNode $.morpher 1(getNodeByName ii)
			
			set animate on
			addNewKey $.modifiers[#morpher][1] 0
			$.modifiers[#morpher][1].value = 0
			
			addNewKey $.modifiers[#morpher][1] 10
			sliderTime = 10f
			$.modifiers[#morpher][1].value = 100
			
			
			sliderTime = 0f
			set animate off
			
			select sel
		)
	)
	on Morp_del pressed do
	(
		for o in selection do if  superClassOf  o == geometryClass do
		(
			for theModifier in o.modifiers where classOf theModifier == Morpher do
			(
				deleteModifier o theModifier
			)
		)
	)
	on Z_imp pressed do
	(
	fn checkDialog = 
	(
		local hwnd = dialogMonitorOps.getWindowHandle()
		if (uiAccessor.getWindowText hwnd == "Import Name Conflict") then 
		(
			uiAccessor.PressButtonByName hwnd "OK"
		)
	
		true
	)
	
	dialogMonitorOps.enabled = true
	dialogMonitorOps.unRegisterNotification id:#test
	dialogMonitorOps.registerNotification checkDialog id:#test
		folderfilestring = "c:\Temp\exported.obj" --this is the filename to save as...
		
			importFile folderfilestring #noPrompt using:Wavefront_Object --this saves ("copies") the objects as a file
	dialogMonitorOps.enabled = false
	)
	on Z_exp pressed do
	(
		folderfilestring = "c:\Temp\exported.obj" --this is the filename to save as...
		
		if $ != undefined do 
			exportFile folderfilestring  #noPrompt selectedOnly:true using:Wavefront_Object #noPrompt --this saves ("copies") the objects as a file
	)
	on Z_imp_ply pressed do
	(
		fn checkDialog = 
		(
			local hwnd = dialogMonitorOps.getWindowHandle()
			if (uiAccessor.getWindowText hwnd == "Import Name Conflict") then 
			(
				uiAccessor.PressButtonByName hwnd "OK"
			)
			true
		)
	
		dialogMonitorOps.enabled = true
		dialogMonitorOps.unRegisterNotification id:#test
		dialogMonitorOps.registerNotification checkDialog id:#test
		folderfilestring = "c:\Temp\exported.ply" --this is the filename to save as...
			
				importFile folderfilestring #noPrompt using:Wavefront_Object --this saves ("copies") the objects as a file
		dialogMonitorOps.enabled = false
	
		$.showVertexColors = true
		$.vertexColorsShaded = true
		convertTo $ Editable_Poly
	
		
	)
	on Z_exp_ply pressed do
	(
		folderfilestring = "c:\Temp\exported.ply" --this is the filename to save as...
		
		if $ != undefined do 
			exportFile folderfilestring  #noPrompt selectedOnly:true using:Wavefront_Object #noPrompt --this saves ("copies") the objects as a file
	)
	on obj_n_exp pressed do
	(		
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
		(
			sel = selection as array
			fPath = "C:/Users/" + sysInfo.username +  "/Desktop/" 
			for obj in sel do
			(
				select obj
				oPath = (fPath + obj.name + ".obj")
				exportFile (oPath) #noPrompt selectedOnly:true using:ObjExp
			)
			select sel
			ShellLaunch fPath ""
		)
	)
	on max_n_exp pressed do
	(
		sel = selection as array
		fPath = "C:/Users/" + sysInfo.username +  "/Desktop/" 
		sPath = fPath + maxfilename
		exportFile( sPath + ".obj") #noPrompt selectedOnly:true using:ObjExp
		ShellLaunch fPath ""
	)
	on max_n_exp rightClick do
	(
		sel = selection as array
		fPath = "C:/Users/" + sysInfo.username +  "/Desktop/" 
		sPath = fPath + maxfilename
		exportFile( sPath + ".obj")  selectedOnly:true using:ObjExp
		ShellLaunch fPath ""
	)
	on create_folder pressed do
	(
	python.execute@"
	import os
	from pymxs import runtime as rt
	
	def createFolder(directory):
	    try:
	        if not os.path.exists(directory):
	            os.makedirs(directory)
	    except OSError:
	        print ('Error: Creating directory. ' +  directory)
	 
	createFolder(r'C:\Users\MD_01\Desktop\Test_txt')
	rt.shellLaunch('explorer.exe' ,r'C:\Users\MD_01\Desktop\Test_txt'	)
	"	
	)
	on TCE pressed do
	(
		LcT = getLocalTime() 
		LCTStr = (LcT[1] as string) + "_" + (LcT[2] as string) + "_" + (LcT[4] as string) +  "__" +(LcT[5] as string) + "_" + (LcT[6] as string) + "_" + (LcT[7] as string) 
	
		out_name = ("C:/Users/" + sysInfo.username +  "/Desktop/Test_txt/"  + "TriCount__" + LCTStr +".txt")
		out_file = createfile out_name
	
		TriText = #()
		outText = "ObjName,TriCount," + "\n"
	
		for i in  $* do 
		(
			TriTotal = ( i.name  + "," + i.mesh.numfaces as string + "," +"\n" )
			append TriText TriTotal
		)
		sort TriText
	
		print TriText[1]
	
		for i in TriText do
		(
			arrText = i as string
			append outText arrText
		)
	
	
		format "%" outText to:out_file
		close out_file
	
		shellLaunch "scalc.exe" out_name
	)
	on XCE pressed do
	(
		LcT = getLocalTime() 
		LCTStr = (LcT[1] as string) + "_" + (LcT[2] as string) + "_" + (LcT[4] as string) +  "__" +(LcT[5] as string) + "_" + (LcT[6] as string) + "_" + (LcT[7] as string) 
		
		out_name = ("C:/Users/" + sysInfo.username +  "/Desktop/Test_txt/" + "xVCount__" + LCTStr +".txt")
		out_file = createfile out_name
		
		xText = #()
		out_Text = ("ObjName,OpenEdge,IsolatedVertice,"+ "\n")
		xViewChecker.on = on
		xViewChecker.autoUpdate = on	
		
		for obj in $* do
		(
			select obj
			xViewChecker.activeIndex = 3
			oEdge = (obj.name + "," +xViewChecker.getCurrentOutputCount() as string + ",")
			
			xViewChecker.activeIndex = 5
			iVertex = (xViewChecker.getCurrentOutputCount() as string + "," + "\n" )
			
			EV = oEdge + iVertex
			
			append xText EV
		)
		xViewChecker.on = off
		
		sort xText
		
		for i in xText do
		(
			arr_Text = i as string
			append out_Text arr_Text
		)
		
		format "%" out_Text to:out_file
		close out_file
		
		shellLaunch "scalc.exe" out_name	
		
		
	)
	on VCE pressed do
	(
	python.execute @"
	import glob
	import os
	import getpass
	import time
	from pymxs import runtime as rt
	
	LocalTime = time.strftime('%Y-%m-%d__%H_%M_%S_', time.localtime())
	username = getpass.getuser()
	Deskpath = os.path.join('C:/Users', username,'Desktop')
	
	projectDir = r'D:\MD_Work\Body_Segmentation\RA30\RA30_Export\RA30_Export_Decimation'
	out_name = ( Deskpath + r'\Test_txt\VnVt_Test__'+ LocalTime + '.txt' )
	out_file = open(out_name, 'w')
	out_file.write('ObjName,vt,vn' +'\n')
	
	filepaths  = glob.glob( projectDir + r'\*.obj' )
	objCount = len(filepaths)
	for i in range(objCount):  
		objName = (os.path.basename((str(filepaths[i]) ) ) )
		objList = objName.replace('.obj','')
		openObj = open( filepaths[i] ,'r',encoding='utf-8' ) 
		data = openObj.read()
		vt = data.count('vt')
		vn = data.count('vn')
		out_file.write(objList +','+ str(vt) +','+ str(vn) + '\n')
	
	out_file = open(out_name, 'w')
	
	
	rt.shellLaunch(r'C:\Program Files (x86)\OpenOffice 4\program\scalc.exe' ,out_name	)
	"
	)
	on vt_Test pressed do
	(
	python.execute @"
	import glob
	import os
	import getpass
	import time
	from pymxs import runtime as rt
	
	projectDir = r'D:\MD_Work\Body_Segmentation\Heart and Lung\Vicky_Heart\Vicky_Heart_obj'
	
	LocalTime = time.strftime('%Y-%m-%d__%H_%M_%S_', time.localtime())
	username = getpass.getuser()
	Deskpath = os.path.join('C:/Users', username,'Desktop')
	
	out_name = ( Deskpath + r'\Test_txt\Vt_Test__'+ LocalTime + '.txt' )
	out_file = open(out_name, 'w')
	out_file.write('ObjName,vt count,ok/broken,' + '\n')
	
	filepaths  = glob.glob( projectDir + r'\*.obj' )
	objCount = len(filepaths)
	for i in range(objCount):  
		objName = (os.path.basename((str(filepaths[i]) ) ) )
		objList = objName.replace('.obj','')
		
		openObj = open( filepaths[i] ,'r',encoding='utf-8' ) 
		data = openObj.read()
		v = data.count('v ')
		vt = data.count('vt')
		vn = data.count('vn')
		
		if (vt / v) < 1.5:
			vt_Test = 'ok'
		else:
			vt_Test = 'broken'
			
		out_file.write( objList + ',' + str(vt) + ',' + str(vt_Test) + ',' + '\n' )
	
	out_file = open(out_name, 'w')
	rt.shellLaunch(r'C:\Program Files (x86)\OpenOffice 4\program\scalc.exe' ,out_name	)
	
	"
	)
	on RL_Test pressed do
	(
		LcT = getLocalTime() 
		LCTStr = (LcT[1] as string) + "_" + (LcT[2] as string) + "_" + (LcT[4] as string) +  "__" +(LcT[5] as string) + "_" + (LcT[6] as string) + "_" + (LcT[7] as string) 
		out_name = ("C:/Users/" + sysInfo.username +  "/Desktop/Test_txt/"  + "RLTest__" + LCTStr +".txt")
		out_file = createfile out_name
		RLTest = #()
		out_Text =( "ObjName,RL" + "\n")
		sel_all = select $*
		pos = (($.max + $.min)/2)
		pt = point()
		pt.pos = pos
		
		CenterPivot $
		sel = selection as array
		
		for obj in sel do 
		(
			objname = obj.name
			objRL = (objname[12]+ objname[13] + objname[14] as string) 
			i = "OK(none)"
			if objRL == "_R_" then 
				if obj.pos.x < pt.pos.x then
					i = "OK"
				else if obj.pos.x > pt.pos.x then
					i = "XXXXX"
			if objRL == "_L_" then 
				if obj.pos.x > pt.pos.x then
					i = "OK"
				else if obj.pos.x < pt.pos.x then
					i = "XXXXX"
			OK_none_X = (objname +"," + i +"," + "\n")
			append RLTest OK_none_X
		)
		
		delete pt	
		deselect $
		sort RLTest
		
		for i in RLTest do 
		(	
			arr_Text = i as string
			append out_Text arr_Text
		)	
		
		
		format "%" out_Text to:out_file
		close out_file
		notepad = ("C:/Program Files (x86)/Notepad++\notepad")
		shellLaunch "scalc.exe" out_name
		
	)
	on Eprpt pressed do
	(
		fPath = "C:/Users/" + sysInfo.username +  "/Desktop/" 
		
		t = Textplus()
		t.ResetString()
		t.AppendString "Export_Option"
		CompleteRedraw()
		convertToPoly t
	
		oPath = (fPath + t.name)
		select t
		exportFile (oPath) selectedOnly:true using:ObjExp
		delete t
		
		deleteFile (oPath+".obj")
		ChkObjExpOpt()
	)
	on chkchk pressed do
		( ChkObjExpOpt() )
	on vt_chk changed state do
	(
		theINI = objExp.getIniName ()
		if (state == true) do setIniSetting theINI"Geometry" "TextureCoords" "1"
		if (state == false) do setIniSetting theINI"Geometry" "TextureCoords" "0"
	)
	on nm_chk changed state do
	(
		theINI = objExp.getIniName ()
		if (state == true) do setIniSetting theINI"Geometry" "Normals" "1"
		if (state == false) do setIniSetting theINI"Geometry" "Normals" "0"
	)
	on chk_FlipYZ changed state do
	(	
	theINI = objExp.getIniName ()
	if (state == true) do setIniSetting theINI"Geometry" "FlipZyAxis" "1"
	if (state == false) do setIniSetting theINI"Geometry" "FlipZyAxis" "0" 
	)
	on chk_crMat changed state do
	(	
	theINI = objExp.getIniName ()
	if (state == true) do setIniSetting theINI"Material" "CreateMatLibrary" "1"
	if (state == false) do setIniSetting theINI"Material" "CreateMatLibrary" "0" 
	)
	on chk_smt changed state do
	(	
	theINI = objExp.getIniName ()
	if (state == true) do setIniSetting theINI"Geometry" "SmoothingGroups" "1"
	if (state == false) do setIniSetting theINI"Geometry" "SmoothingGroups" "0" 
	)
	on chk_exMat changed state do
	(	
	theINI = objExp.getIniName ()
	if (state == true) do setIniSetting theINI"Material" "UseMaterial" "1"
	if (state == false) do setIniSetting theINI"Material" "UseMaterial" "0" 
	)
	on chk_Line changed state do
	(	
	theINI = objExp.getIniName ()
	if (state == true) do setIniSetting theINI"Geometry" "Shapes" "1"
	if (state == false) do setIniSetting theINI"Geometry" "Shapes" "0" 
	)
	on opt_v changed state do
	(	
		theINI = objExp.getIniName ()
		if (state == true) do setIniSetting theINI"Optimize" "optVertex" "1"
		if (state == false) do setIniSetting theINI"Optimize" "optVertex" "0" 
	)
	on opt_n changed state do
	(	
	theINI = objExp.getIniName ()
	if (state == true) do setIniSetting theINI"Optimize" "optNormals" "1"
	if (state == false) do setIniSetting theINI"Optimize" "optNormals" "0" 
	)
	on opt_t changed state do
	(	
	theINI = objExp.getIniName ()
	if (state == true) do setIniSetting theINI"Optimize" "optTextureCoords" "1"
	if (state == false) do setIniSetting theINI"Optimize" "optTextureCoords" "0" 
	)
)

rollout gui_rollout2 "Hotkeys" width:160 height:349
(
-- 	label 'lbl1' "F6 : Shift Selection" pos:[24,37] width:90 height:13 align:#left
--  	label 'lbl2' "Sht + X : const edge" pos:[24,52] width:99 height:13 align:#left
-- 	label 'lbl3' "Sht + R : Relax" pos:[24,67] width:74 height:13 align:#left
-- 	label 'lbl4' "Y : View <> Local" pos:[24,82] width:84 height:13 align:#left
-- 	label 'lbl5' "U : Align Pivot" pos:[24,97] width:67 height:13 align:#left
-- 	label 'lbl6' "Alt + T : Paint Deform" pos:[24,112] width:105 height:13 align:#left
-- 	label 'lbl7' "Sht + B : Bridge2" pos:[24,127] width:82 height:13 align:#left
-- 	label 'lbl8' "Ctl + B : Split" pos:[24,142] width:63 height:13 align:#left
-- 	label 'lbl9' "V : Paint Connect" pos:[24,157] width:83 height:13 align:#left
-- 	label 'lbl10' "Alt + S : Poly Shift" pos:[24,172] width:88 height:13 align:#left
-- 	label 'lbl11' "Alt + 3 : Conform" pos:[24,172] width:84 height:13 align:#left
-- 	label 'lbl12' "Alt + 4 : Conform Relax" pos:[24,187] width:114 height:13 align:#left
-- 	label 'lbl13' "Alt + 5 : Conform Move" pos:[24,202] width:113 height:13 align:#left
-- 	label 'lbl14' "Shift + J : Braket Toggle" pos:[24,217] width:117 height:13 align:#left
-- 	label 'lbl15' "Alt + J : Highlights Toggle" pos:[24,232] width:123 height:13 align:#left
-- 	button 'HL' "Hotkeys_List" pos:[24,4] width:88 height:28 align:#left
-- 	
-- 	on HL pressed do (shellLaunch "notepad.exe" "C:\Users\MD_01\Dropbox\Hotkey_List.txt")
--  

)

gui_handle = newRolloutFloater "My_Script" 210 400
addRollout gui_rollout1 gui_handle rolledUp:false border:true
addRollout gui_rollout2 gui_handle rolledUp:false border:true

cui.RegisterDialogBar gui_handle minSize:[210, 0] maxSize:[800, 800] style:#(#style_titlebar, #cui_floatable, #cui_dock_left, #cui_dock_right, #cui_handles) escapeEnable:false
cui.dockDialogBar gui_handle #cui_dock_left

)

)

