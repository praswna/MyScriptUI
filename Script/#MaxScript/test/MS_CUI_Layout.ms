rollout gui_rollout1 "MS" width:200 height:767
(

------------------------------------------------------------------------------------------------------------
	button 'Welder_001' "Welder 0.001" pos:[10,300] width:116 height:16 toolTip:"0.001" align:#left
	button 'EC_001' "edge.chamfer 0.001" pos:[10,316] width:116 height:16 toolTip:"0.001" align:#left
------------------------------------------------------------------------------------------------------------ SG
	label 'selBySG' "Sel" pos:[11,44] width:21 height:16 align:#left
	label 'setBySG' "Set" pos:[11,69] width:22 height:16 align:#left
	button 'setBySG_bt' "set SG col" pos:[96,25] width:61 height:16 toolTip:"0.001" align:#left
	label 'AngleBySG' "Angle :" pos:[18,4] width:35 height:17 align:#left

	local ran_smt_col = color (random 0 255) (random 0 255) (random 0 255)
	button 'whoSG' "?" pos:[158,25] width:15 height:16 toolTip:"0.001" align:#left
	

	button 'clear_Vcol' "C" pos:[174,25] width:15 height:16 align:#left
	checkbutton 'selBySG1' "1" pos:[34,43] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'selBySG2' "2" pos:[54,43] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'selBySG3' "3" pos:[74,43] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'selBySG4' "4" pos:[94,43] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'selBySG5' "5" pos:[114,43] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'selBySG6' "6" pos:[134,43] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'selBySG7' "7" pos:[153,43] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'selBySG8' "8" pos:[172,43] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'selBySG9' "9" pos:[34,55] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'selBySG10' "10" pos:[54,55] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'selBySG11' "11" pos:[74,55] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'selBySG12' "12" pos:[94,55] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'selBySG13' "13" pos:[114,55] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'selBySG14' "14" pos:[134,55] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'selBySG15' "15" pos:[153,55] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'selBySG16' "16" pos:[172,55] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	
	checkbutton 'setBySG1' "1" pos:[34,68] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'setBySG2' "2" pos:[54,68] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'setBySG3' "3" pos:[74,68] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'setBySG4' "4" pos:[94,68] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'setBySG5' "5" pos:[114,68] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'setBySG6' "6" pos:[134,68] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'setBySG7' "7" pos:[153,68] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'setBySG8' "8" pos:[172,68] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'setBySG9' "9" pos:[34,80] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'setBySG10' "10" pos:[54,80] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'setBySG11' "11" pos:[74,80] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'setBySG12' "12" pos:[94,80] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'setBySG13' "13" pos:[114,80] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'setBySG14' "14" pos:[134,80] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'setBySG15' "15" pos:[153,80] width:19 height:12 highlightColor:(color 140 198 236) align:#left
	checkbutton 'setBySG16' "16" pos:[172,80] width:19 height:12 highlightColor:(color 140 198 236) align:#left

------------------------------------------------------------------------------------------------------------shade
	button 'uv_seam' "uv seam" pos:[103,94] width:55 height:16 align:#left
	button 'uv_seam_on' "on" pos:[158,94] width:20 height:16 align:#left
	button 'uv_seam_off' "off" pos:[177,94] width:20 height:16 align:#left
	button 'flat_shade' "flat" pos:[139,110] width:40 height:16 align:#left
	button 'default_shade' "default" pos:[139,126] width:40 height:16 align:#left
	button 'wire_shade' "wire" pos:[139,142] width:40 height:16 align:#left
------------------------------------------------------------------------------------------------------------display
	button 'NDisp' "nDisp" pos:[103,110] width:35 height:16 align:#left
	button 'SDisp' "sDisp" pos:[103,126] width:35 height:16 align:#left
------------------------------------------------------------------------------------------------------------visiblility
	button 'stk_off' "stack off" pos:[10,96] width:80 height:16 align:#left
	slider 'visibility_sld' "visibility" pos:[9,402] width:83 height:44 range:[0,1,1] type:#float scale:0.01 align:#left
	label 'visVal' "1" pos:[50,402] width:37 height:13 align:#left
------------------------------------------------------------------------------------------------------------smt
	spinner 'spn2' "" pos:[96,7] width:61 height:16 range:[0,180,20] type:#integer scale:1 align:#left
	label 'smtVal' "45.0" pos:[57,4] width:35 height:17 align:#left 
	slider 'smt_sld' "" pos:[8,21] width:90 height:25 range:[0,180,0] type:#integer ticks:0 scale:2 align:#left
	button 'smt_gr1' "1" pos:[157,7] width:34 height:16 align:#left
------------------------------------------------------------------------------------------------------------symmetry
	button 'center_sym' "Sy.world x " pos:[11,184] width:70 height:16 align:#left
	button 'edsym' "Sy.edge " pos:[11,168] width:70 height:16 align:#left
------------------------------------------------------------------------------------------------------------create geometry
	button 'sphere_create' "sphere" pos:[136,693] width:58 height:16 align:#left
	button 'quadsphere_create' "q.sphere " pos:[136,709] width:58 height:16 align:#left
	button 'box_create' "box" pos:[73,693] width:58 height:16 align:#left
	button 'cylinder_create' "cylinder" pos:[10,709] width:58 height:16 align:#left
	button 'line_create' "line" pos:[73,709] width:58 height:16 align:#left
	button 'plane_create' "plane" pos:[10,693] width:58 height:16 align:#left
------------------------------------------------------------------------------------------------------------file
	button 'open_btn' "open" pos:[104,607] width:48 height:16 align:#left
	button 'save_plus' "+" pos:[6,525] width:99 height:99 align:#left
	button 'merge_btn' "merge" pos:[104,541] width:48 height:16 align:#left
	button 'save_as' "save as" pos:[104,574] width:48 height:16 align:#left
	button 'exp_sel' "exp sel" pos:[104,591] width:48 height:16 align:#left
	button 'import_btn' "import" pos:[104,525] width:48 height:16 align:#left
	button 'save_sel' "save sel" pos:[104,558] width:48 height:16 align:#left
------------------------------------------------------------------------------------------------------------utill
	button 'MeshHide' "H.Unsel" pos:[10,132] width:80 height:16 align:#left
	button 'Mesh_hide_Sel' "H.Select" pos:[10,116] width:80 height:16 align:#left    
	button 'MeshUnhide' "H.Unhide" pos:[11,148] width:80 height:16 align:#left
    
    
    
    
    
    
    
    
    
	button 'Freeze_tex' "freeze on tex" pos:[9,350] width:80 height:16 align:#left
	button 'disp_box' "displaybox" pos:[9,366] width:80 height:16 align:#left
	button 'spec_0' "spec.0" pos:[73,203] width:58 height:16 toolTip:"Specular 0" align:#left
	button 'p000' "pivot 0" pos:[92,334] width:41 height:48 align:#left
	button 'texnm' "Tex.name" pos:[73,235] width:58 height:16 toolTip:"diffuse texture == obj name.png" align:#left
	button 'nmf' "normal flip" pos:[9,334] width:80 height:16 align:#left
	button 'BFace' "B.F.culling" pos:[73,219] width:58 height:16 toolTip:"Back Face Culling / R.click off" align:#left
	button 'Highlight_btn' "Highlight" pos:[135,350] width:58 height:16 toolTip:"Morpher modifier delete" align:#left
	button 'Bracket_btn' "Bracket" pos:[135,366] width:58 height:16 toolTip:"Morpher modifier delete" align:#left
	button 'Rotate_y90' "Rotate.y90" pos:[135,334] width:58 height:16 toolTip:"Morpher modifier delete" align:#left
	button 'Light_2_btn' "2 Light" pos:[136,677] width:58 height:16 align:#left
	button 'Light_1_btn' "1 Light" pos:[73,677] width:58 height:16 align:#left
------------------------------------------------------------------------------------------------------------material
	button 'mat_one' "M.one" pos:[10,251] width:58 height:16 toolTip:"Material wire color random" align:#left
	button 'mat_null' "M.null" pos:[10,219] width:58 height:16 toolTip:"Material wire color only (No Material)" align:#left
	button 'mat_ran' "M.random" pos:[10,235] width:58 height:16 toolTip:"Material wire color random" align:#left
	button 'mat_side' "M.twoside" pos:[10,283] width:58 height:16 toolTip:"Material two side / R.click off" align:#left
	button 'mat_wire' "M.wire" pos:[10,267] width:58 height:16 toolTip:"Material Wire / R.click off" align:#left
	button 'mat_gray' "M.gray" pos:[10,203] width:58 height:16 toolTip:"Material Gray (standard)" align:#left
------------------------------------------------------------------------------------------------------------coord
	button 'lca' "L" pos:[180,126] width:15 height:16 align:#left
	button 'scr' "S" pos:[180,142] width:15 height:16 align:#left
	button 'viw' "V" pos:[180,110] width:15 height:16 align:#left
------------------------------------------------------------------------------------------------------------soft selection
	spinner 'SSFalloff' "Fall" pos:[138,420] width:45 height:16 align:#left
	spinner 'SSPin' "Pin" pos:[140,437] width:45 height:16 range:[0,1,0] scale:0.1 align:#left
	button 'sSEDist' "edge dist" pos:[135,402] width:59 height:16 align:#left
------------------------------------------------------------------------------------------------------------uv
	button 'uv256' "256" pos:[10,384] width:35 height:16 align:#left
	button 'uv512' "512" pos:[47,384] width:35 height:16 align:#left
	button 'uv1k' "1K" pos:[84,384] width:35 height:16 align:#left
	button 'uv2k' "2K" pos:[121,384] width:35 height:16 align:#left
	button 'uv4k' "4K" pos:[159,384] width:34 height:16 align:#left
------------------------------------------------------------------------------------------------------------Editor
	button 'LYE' "F8   Layer Explorer" pos:[151,625] width:48 height:50 align:#left
	button 'ScL' "Script Listener" pos:[151,574] width:48 height:49 align:#left
	button 'ScE' "Script Editor" pos:[151,525] width:48 height:49 align:#left
------------------------------------------------------------------------------------------------------------vertex control
	button 'V_Tick' "V.ticks" pos:[136,219] width:58 height:16 toolTip:"Vertex ticks / R.click off" align:#left
	button 'V_Size' "V.size" pos:[136,235] width:58 height:16 toolTip:"Vertex Size / RClick. small" align:#left
	button 'V_Color' "V.color" pos:[136,203] width:58 height:16 toolTip:"Vertex Color / R.click off" align:#left
------------------------------------------------------------------------------------------------------------Morper
	button 'Morp_name' "Morp.name" pos:[73,251] width:58 height:16 toolTip:"obj.name = _Morf" align:#left
	button 'Morp_modif' "Morp.modif" pos:[73,267] width:58 height:16 toolTip:"add Modfier Morpher" align:#left
	button 'Morp_del' "Morp.del" pos:[73,283] width:58 height:16 toolTip:"Morpher modifier delete" align:#left
------------------------------------------------------------------------------------------------------------Zbrush Export
	button 'Z_imp' "Z.imp" pos:[136,251] width:36 height:23 toolTip:"C:\Temp\exported.OBJ import " align:#left
	button 'Z_exp' "Z.exp" pos:[136,275] width:36 height:23 toolTip:"C:\Temp\exported.OBJ export " align:#left
	button 'Z_imp_ply' "ply" pos:[172,251] width:22 height:23 toolTip:"C:\Temp\exported.OBJ import " align:#left
	button 'Z_exp_ply' "ply" pos:[172,274] width:22 height:23 toolTip:"C:\Temp\exported.OBJ import " align:#left
------------------------------------------------------------------------------------------------------------Exp
	button 'obj_n_exp' "obj name export" pos:[101,452] width:95 height:21 across:3 align:#left
	button 'max_n_exp' "max name export" pos:[6,452] width:95 height:21 across:3 align:#left
------------------------------------------------------------------------------------------------------------Mesh QA
	button 'create_folder' "forder" pos:[5,627] width:35 height:25 toolTip:"All($*) mesh triangle count export TXT file" align:#left
	button 'TCE' "Tri " pos:[39,626] width:35 height:25 toolTip:"All($*) mesh triangle count export TXT file" align:#left
	button 'XCE' "xView" pos:[39,651] width:35 height:25 toolTip:"xView test Export / isolate vertex / open edge / " align:#left
	button 'VCE' "VnVt " pos:[74,626] width:35 height:25 toolTip:"vertex normal(vn) and vertex texture(vt) count" align:#left
	button 'vt_Test' "vt test " pos:[74,651] width:35 height:25 toolTip:"vt Broken Test" align:#left
	button 'RL_Test' "R/L" pos:[108,626] width:35 height:25 toolTip:"left right test" align:#left
------------------------------------------------------------------------------------------------------------Exp opt
	button 'Eprpt' "Prompt" pos:[6,473] width:44 height:21 across:3 align:#left
	button 'chkchk' "chk" pos:[49,473] width:44 height:21 align:#left
	checkbox 'vt_chk' "vt" pos:[94,476] width:32 height:16 align:#left
	checkbox 'nm_chk' "vn" pos:[126,476] width:32 height:16 align:#left
	checkbox 'chk_FlipYZ' "FlipYZ" pos:[6,494] width:48 height:16 align:#left
	checkbox 'chk_crMat' "ExMat" pos:[6,509] width:48 height:16 align:#left
	checkbox 'chk_smt' "smt" pos:[158,476] width:38 height:16 align:#left
	checkbox 'chk_exMat' "CrMat" pos:[61,510] width:48 height:16 align:#left
	checkbox 'chk_Line' "Line" pos:[61,495] width:48 height:16 align:#left
	checkbox 'opt_v' "v" pos:[113,509] width:28 height:16 align:#left
	checkbox 'opt_n' "n" pos:[139,509] width:28 height:16 align:#left
	checkbox 'opt_t' "t" pos:[167,510] width:28 height:16 align:#left
	label 'optimize_lbl' "optimize" pos:[132,496] width:43 height:13 align:#left

------------------------------------------------------------------------------------------------------------ End of Layout


	on clear_Vcol pressed do
	(
		channelInfo.ClearChannel $ 0
		)
)
