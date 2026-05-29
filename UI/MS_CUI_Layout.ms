rollout gui_rollout1 "MS" width:200 height:767
(
------------------------------------------------------------------------------------------------------------
	button 'Welder_001' "Welder 0.001" pos:[10,227] width:116 height:16 toolTip:"0.001" align:#left
	button 'EC_001' "edge.chamfer 0.001" pos:[10,243] width:116 height:16 toolTip:"0.001" align:#left
------------------------------------------------------------------------------------------------------------Sel by SG
	label 'selBySG' "Sel" pos:[12,656] width:21 height:16 align:#left
	label 'setBySG' "Set" pos:[11,687] width:22 height:16 align:#left
	label 'AngleBySG' "Angle :" pos:[49,4] width:35 height:17 align:#left

	button 'selBySG1' "1" pos:[34,655] width:19 height:12 align:#left
	button 'selBySG2' "2" pos:[54,655] width:19 height:12 align:#left
	button 'selBySG3' "3" pos:[74,655] width:19 height:12 align:#left
	button 'selBySG4' "4" pos:[94,655] width:19 height:12 align:#left
	button 'selBySG5' "5" pos:[114,655] width:19 height:12 align:#left
	button 'selBySG6' "6" pos:[134,655] width:19 height:12 align:#left
	button 'selBySG7' "7" pos:[153,655] width:19 height:12 align:#left
	button 'selBySG8' "8" pos:[172,655] width:19 height:12 align:#left
	button 'selBySG9' "9" pos:[34,667] width:19 height:12 align:#left
	button 'selBySG10' "10" pos:[54,667] width:19 height:12 align:#left
	button 'selBySG11' "11" pos:[74,667] width:19 height:12 align:#left
	button 'selBySG12' "12" pos:[94,667] width:19 height:12 align:#left
	button 'selBySG13' "13" pos:[114,667] width:19 height:12 align:#left
	button 'selBySG14' "14" pos:[134,667] width:19 height:12 align:#left
	button 'selBySG15' "15" pos:[153,667] width:19 height:12 align:#left
	button 'selBySG16' "16" pos:[172,667] width:19 height:12 align:#left
	
	button 'setBySG1' "1" pos:[34,686] width:19 height:12 align:#left
	button 'setBySG2' "2" pos:[54,686] width:19 height:12 align:#left
	button 'setBySG3' "3" pos:[74,686] width:19 height:12 align:#left
	button 'setBySG4' "4" pos:[94,686] width:19 height:12 align:#left
	button 'setBySG5' "5" pos:[114,686] width:19 height:12 align:#left
	button 'setBySG6' "6" pos:[134,686] width:19 height:12 align:#left
	button 'setBySG7' "7" pos:[153,686] width:19 height:12 align:#left
	button 'setBySG8' "8" pos:[172,686] width:19 height:12 align:#left
	button 'setBySG9' "9" pos:[34,698] width:19 height:12 align:#left
	button 'setBySG10' "10" pos:[54,698] width:19 height:12 align:#left
	button 'setBySG11' "11" pos:[74,698] width:19 height:12 align:#left
	button 'setBySG12' "12" pos:[94,698] width:19 height:12 align:#left
	button 'setBySG13' "13" pos:[114,698] width:19 height:12 align:#left
	button 'setBySG14' "14" pos:[134,698] width:19 height:12 align:#left
	button 'setBySG15' "15" pos:[153,698] width:19 height:12 align:#left
	button 'setBySG16' "16" pos:[172,698] width:19 height:12 align:#left

	
------------------------------------------------------------------------------------------------------------shade
	button 'uv_seam' "uv seam" pos:[103,47] width:55 height:16 align:#left
	button 'uv_seam_on' "on" pos:[158,47] width:20 height:16 align:#left
	button 'uv_seam_off' "off" pos:[177,47] width:20 height:16 align:#left
	button 'flat_shade' "flat" pos:[139,63] width:40 height:16 align:#left
	button 'default_shade' "default" pos:[139,79] width:40 height:16 align:#left
	button 'wire_shade' "wire" pos:[139,95] width:40 height:16 align:#left
------------------------------------------------------------------------------------------------------------display
	button 'NDisp' "nDisp" pos:[103,63] width:35 height:16 align:#left
	button 'SDisp' "sDisp" pos:[103,79] width:35 height:16 align:#left
------------------------------------------------------------------------------------------------------------visiblility
	button 'stk_off' "stack off" pos:[10,62] width:80 height:16 align:#left
	slider 'visibility_sld' "visibility" pos:[9,329] width:83 height:44 range:[0,1,1] type:#float scale:0.01 align:#left
	label 'visVal' "1" pos:[50,329] width:37 height:13 align:#left
------------------------------------------------------------------------------------------------------------smt
	spinner 'spn2' "" pos:[99,25] width:55 height:16 range:[0,180,20] type:#integer scale:1 align:#left
	label 'smtVal' "45.0" pos:[88,4] width:35 height:17 align:#left 
 
	slider 'smt_sld' "" pos:[8,21] width:90 height:25 range:[0,180,0] type:#integer ticks:0 scale:2 align:#left
	button 'smt_gr1' "1" pos:[160,25] width:27 height:16 align:#left
------------------------------------------------------------------------------------------------------------symmetry
	button 'center_sym' "world x sym" pos:[30,110] width:70 height:20 align:#left
	button 'edsym' "edge sym" pos:[100,111] width:53 height:20 align:#left
------------------------------------------------------------------------------------------------------------create geometry
	button 'sphere_create' "sphere" pos:[136,620] width:58 height:16 align:#left
	button 'quadsphere_create' "q.sphere " pos:[136,636] width:58 height:16 align:#left
	button 'box_create' "box" pos:[73,620] width:58 height:16 align:#left
	button 'cylinder_create' "cylinder" pos:[10,636] width:58 height:16 align:#left
	button 'line_create' "line" pos:[73,636] width:58 height:16 align:#left
	button 'plane_create' "plane" pos:[10,620] width:58 height:16 align:#left
------------------------------------------------------------------------------------------------------------file
	button 'open_btn' "open" pos:[104,534] width:48 height:16 align:#left
	button 'save_plus' "+" pos:[6,452] width:99 height:99 align:#left
	button 'merge_btn' "merge" pos:[104,468] width:48 height:16 align:#left
	button 'save_as' "save as" pos:[104,501] width:48 height:16 align:#left
	button 'exp_sel' "exp sel" pos:[104,518] width:48 height:16 align:#left
	button 'import_btn' "import" pos:[104,452] width:48 height:16 align:#left
	button 'save_sel' "save sel" pos:[104,485] width:48 height:16 align:#left
------------------------------------------------------------------------------------------------------------utill
	button 'MeshHide' "MeshHideUnSel" pos:[10,78] width:80 height:16 align:#left
	button 'MeshUnhide' "MeshUnhide" pos:[11,94] width:80 height:16 align:#left    
    
	button 'Freeze_tex' "freeze on tex" pos:[9,277] width:80 height:16 align:#left
	button 'disp_box' "displaybox" pos:[9,293] width:80 height:16 align:#left
	button 'spec_0' "spec.0" pos:[73,130] width:58 height:16 toolTip:"Specular 0" align:#left
	button 'p000' "pivot 0" pos:[92,261] width:41 height:48 align:#left
	button 'texnm' "Tex.name" pos:[73,162] width:58 height:16 toolTip:"diffuse texture == obj name.png" align:#left
	button 'nmf' "normal flip" pos:[9,261] width:80 height:16 align:#left
	button 'BFace' "B.F.culling" pos:[73,146] width:58 height:16 toolTip:"Back Face Culling / R.click off" align:#left
	button 'Highlight_btn' "Highlight" pos:[135,277] width:58 height:16 toolTip:"Morpher modifier delete" align:#left
	button 'Bracket_btn' "Bracket" pos:[135,293] width:58 height:16 toolTip:"Morpher modifier delete" align:#left
	button 'Rotate_y90' "Rotate.y90" pos:[135,261] width:58 height:16 toolTip:"Morpher modifier delete" align:#left
	button 'Light_2_btn' "2 Light" pos:[136,604] width:58 height:16 align:#left
	button 'Light_1_btn' "1 Light" pos:[73,604] width:58 height:16 align:#left
------------------------------------------------------------------------------------------------------------material
	button 'mat_one' "M.one" pos:[10,178] width:58 height:16 toolTip:"Material wire color random" align:#left
	button 'mat_null' "M.null" pos:[10,146] width:58 height:16 toolTip:"Material wire color only (No Material)" align:#left
	button 'mat_ran' "M.random" pos:[10,162] width:58 height:16 toolTip:"Material wire color random" align:#left
	button 'mat_side' "M.twoside" pos:[10,210] width:58 height:16 toolTip:"Material two side / R.click off" align:#left
	button 'mat_wire' "M.wire" pos:[10,194] width:58 height:16 toolTip:"Material Wire / R.click off" align:#left
	button 'mat_gray' "M.gray" pos:[10,130] width:58 height:16 toolTip:"Material Gray (standard)" align:#left
------------------------------------------------------------------------------------------------------------coord
	button 'lca' "L" pos:[180,79] width:15 height:16 align:#left
	button 'scr' "S" pos:[180,95] width:15 height:16 align:#left
	button 'viw' "V" pos:[180,63] width:15 height:16 align:#left
------------------------------------------------------------------------------------------------------------soft selection
	spinner 'SSFalloff' "Fall" pos:[138,347] width:45 height:16 align:#left
	spinner 'SSPin' "Pin" pos:[140,364] width:45 height:16 range:[0,1,0] scale:0.1 align:#left
	button 'sSEDist' "edge dist" pos:[135,329] width:59 height:16 align:#left
------------------------------------------------------------------------------------------------------------uv
	button 'uv256' "256" pos:[10,311] width:35 height:16 align:#left
	button 'uv512' "512" pos:[47,311] width:35 height:16 align:#left
	button 'uv1k' "1K" pos:[84,311] width:35 height:16 align:#left
	button 'uv2k' "2K" pos:[121,311] width:35 height:16 align:#left
	button 'uv4k' "4K" pos:[159,311] width:34 height:16 align:#left
------------------------------------------------------------------------------------------------------------Editor
	button 'LYE' "F8   Layer Explorer" pos:[151,552] width:48 height:50 align:#left
	button 'ScL' "Script Listener" pos:[151,501] width:48 height:49 align:#left
	button 'ScE' "Script Editor" pos:[151,452] width:48 height:49 align:#left
------------------------------------------------------------------------------------------------------------vertex control
	button 'V_Tick' "V.ticks" pos:[136,146] width:58 height:16 toolTip:"Vertex ticks / R.click off" align:#left
	button 'V_Size' "V.size" pos:[136,162] width:58 height:16 toolTip:"Vertex Size / RClick. small" align:#left
	button 'V_Color' "V.color" pos:[136,130] width:58 height:16 toolTip:"Vertex Color / R.click off" align:#left
------------------------------------------------------------------------------------------------------------Morper
	button 'Morp_name' "Morp.name" pos:[73,178] width:58 height:16 toolTip:"obj.name = _Morf" align:#left
	button 'Morp_modif' "Morp.modif" pos:[73,194] width:58 height:16 toolTip:"add Modfier Morpher" align:#left
	button 'Morp_del' "Morp.del" pos:[73,210] width:58 height:16 toolTip:"Morpher modifier delete" align:#left
------------------------------------------------------------------------------------------------------------Zbrush Export
	button 'Z_imp' "Z.imp" pos:[136,178] width:36 height:23 toolTip:"C:\Temp\exported.OBJ import " align:#left
	button 'Z_exp' "Z.exp" pos:[136,202] width:36 height:23 toolTip:"C:\Temp\exported.OBJ export " align:#left
	button 'Z_imp_ply' "ply" pos:[172,178] width:22 height:23 toolTip:"C:\Temp\exported.OBJ import " align:#left
	button 'Z_exp_ply' "ply" pos:[172,201] width:22 height:23 toolTip:"C:\Temp\exported.OBJ import " align:#left
------------------------------------------------------------------------------------------------------------Exp
	button 'obj_n_exp' "obj name export" pos:[101,379] width:95 height:21 across:3 align:#left
	button 'max_n_exp' "max name export" pos:[6,379] width:95 height:21 across:3 align:#left
------------------------------------------------------------------------------------------------------------Mesh QA
	button 'create_folder' "forder" pos:[5,554] width:35 height:25 toolTip:"All($*) mesh triangle count export TXT file" align:#left
	button 'TCE' "Tri " pos:[39,553] width:35 height:25 toolTip:"All($*) mesh triangle count export TXT file" align:#left
	button 'XCE' "xView" pos:[39,578] width:35 height:25 toolTip:"xView test Export / isolate vertex / open edge / " align:#left
	button 'VCE' "VnVt " pos:[74,553] width:35 height:25 toolTip:"vertex normal(vn) and vertex texture(vt) count" align:#left
	button 'vt_Test' "vt test " pos:[74,578] width:35 height:25 toolTip:"vt Broken Test" align:#left
	button 'RL_Test' "R/L" pos:[108,553] width:35 height:25 toolTip:"left right test" align:#left
------------------------------------------------------------------------------------------------------------Exp opt
	button 'Eprpt' "Prompt" pos:[6,400] width:44 height:21 across:3 align:#left
	button 'chkchk' "chk" pos:[49,400] width:44 height:21 align:#left
	checkbox 'vt_chk' "vt" pos:[94,403] width:32 height:16 align:#left
	checkbox 'nm_chk' "vn" pos:[126,403] width:32 height:16 align:#left
	checkbox 'chk_FlipYZ' "FlipYZ" pos:[6,421] width:48 height:16 align:#left
	checkbox 'chk_crMat' "ExMat" pos:[6,436] width:48 height:16 align:#left
	checkbox 'chk_smt' "smt" pos:[158,403] width:38 height:16 align:#left
	checkbox 'chk_exMat' "CrMat" pos:[61,437] width:48 height:16 align:#left
	checkbox 'chk_Line' "Line" pos:[61,422] width:48 height:16 align:#left
	checkbox 'opt_v' "v" pos:[113,436] width:28 height:16 align:#left
	checkbox 'opt_n' "n" pos:[139,436] width:28 height:16 align:#left
	checkbox 'opt_t' "t" pos:[167,437] width:28 height:16 align:#left
	label 'optimize_lbl' "optimize" pos:[132,423] width:43 height:13 align:#left

------------------------------------------------------------------------------------------------------------ End of Layout

)
