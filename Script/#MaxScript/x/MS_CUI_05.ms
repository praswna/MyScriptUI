macroScript MS_CUI
category:"0_MS"
toolTip:"MS_CUI"


(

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

rollout VCSG "VCSG" width:170 height:210
(


	spinner 'SG_spn' "SG" pos:[95,42] width:60 height:16 range:[0,180,20] type:#integer scale:1 align:#left
	button 'smt_gr1' "SG 1" pos:[8,42] width:85 height:16 align:#left
	button 'setBySG_bt' "set SG" pos:[8,5] width:85 height:35 toolTip:"" align:#left
	checkbutton 'Vcol_on_off' "Vcol on/off" pos:[95,24] width:65 height:16 toolTip:"" align:#left
	button 'clear_Vcol' "Vcol clear" pos:[95,6] width:65 height:16 align:#left
	checkbutton 'selBySG1' "1" pos:[6,63] width:19 height:12 highlightColor:(color 230 50 50) align:#left
	checkbutton 'selBySG2' "2" pos:[26,63] width:19 height:12 highlightColor:(color 200 200 0) align:#left
	checkbutton 'selBySG3' "3" pos:[46,63] width:19 height:12 highlightColor:(color 120 200 60) align:#left
	checkbutton 'selBySG4' "4" pos:[66,63] width:19 height:12 highlightColor:(color 90 150 230) align:#left
	checkbutton 'selBySG5' "5" pos:[86,63] width:19 height:12 highlightColor:(color 240 150 190) align:#left
	checkbutton 'selBySG6' "6" pos:[106,63] width:19 height:12 highlightColor:(color 145 0 224) align:#left
	checkbutton 'selBySG7' "7" pos:[125,63] width:19 height:12 highlightColor:(color 224 0 224) align:#left
	checkbutton 'selBySG8' "8" pos:[144,63] width:19 height:12 highlightColor:(color 224 224 224) align:#left
	checkbutton 'selBySG9' "9" pos:[6,76] width:19 height:12 highlightColor:(color 124 0 0) align:#left
	checkbutton 'selBySG10' "10" pos:[26,76] width:19 height:12 highlightColor:(color 124 45 0) align:#left
	checkbutton 'selBySG11' "11" pos:[46,76] width:19 height:12 highlightColor:(color 124 124 0) align:#left
	checkbutton 'selBySG12' "12" pos:[66,76] width:19 height:12 highlightColor:(color 145 124 0) align:#left
	checkbutton 'selBySG13' "13" pos:[86,75] width:19 height:12 highlightColor:(color 0 145 124) align:#left
	checkbutton 'selBySG14' "14" pos:[106,76] width:19 height:12 highlightColor:(color 145 0 124) align:#left
	checkbutton 'selBySG15' "15" pos:[125,76] width:19 height:12 highlightColor:(color 124 0 124) align:#left
	checkbutton 'selBySG16' "16" pos:[144,76] width:19 height:12 highlightColor:(color 124 124 124) align:#left
	
	dotNetControl 'VCSG_logo' "System.Windows.Forms.PictureBox" pos:[6,95] width:155 height:82 align:#left
	HyperLink 'my_name' "VCSG Guidebook" pos:[90,180] width:155 height:16 address:"https://www.evernote.com/l/Am08vnKCEhJLLp17kGaTlFz5rDch7ggKD6g/" color:(color 155 155 155) align:#left
	HyperLink 'at_page' "artstation.com/praswna" pos:[55,193] width:155 height:16 address:"https://www.artstation.com/praswna" color:(color 155 155 155) align:#left

	fn off_state = 
	(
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
	
	fn on_state = 
	(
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

	fn SG_callBack a b= 
	(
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
			Vcol_on_off.state = on
			CompleteRedraw()
			)
		)
	)

	fn setBySG_FN =
	(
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
				Vcol_on_off.state = on
			)
		)
	)



	
	local bmLogoBase64String = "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"

	fn base64str_to_dotnet_image str = -- https://codebeautify.org/image-to-base64-converter
	(
		ConvertClass = dotNetClass "System.Convert"
		ImageClass = dotNetClass "System.Drawing.Image"
		
		byteArr = ConvertClass.FromBase64String str
		memstream = dotnetobject "System.IO.MemoryStream" byteArr
		DecodedImg = ImageClass.fromstream memstream
		memstream.close() ; 
		
		DecodedImg --return
	)--end fn



	on VCSG open do
	(
		nodeVertsChange = nodeEventCallback subobjectSelectionChanged:SG_callBack
		VCSG_logo.AllowDrop = on
		VCSG_logo.image = base64str_to_dotnet_image bmLogoBase64String
	
	)
	on SG_spn buttonup do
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
					obj.autoSmoothThreshold = (SG_spn.value)
					polyop.autoSmooth $
					)
				max select none
				setBySG_FN()
			)
			
		)
	)
	on setBySG_bt pressed do
		(setBySG_FN() )
	
	on Vcol_on_off changed state do
	(
		sel = selection as array
		for obj in sel do
		(
		   if state == on then
				obj.showVertexColors = true
				obj.vertexColorsShaded = true	
		   if state == off then
				obj.showVertexColors = false
				obj.vertexColorsShaded = true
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
	-- 				max select all
	-- 				
	-- 				$.EditablePoly.setSmoothingGroups 0 -1 1
	-- 				$.EditablePoly.setSmoothingGroups 1 -1 1
				max select none
				Vcol_on_off.state = off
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
		Vcol_on_off.state = on
	)
	on selBySG1 changed state do
		(selSmG(1) )
	on selBySG1 rightClick do
		(off_state() setSmG(1) )
	on selBySG2 changed state do
		(selSmG(2) )
	on selBySG2 rightClick do
		(off_state() setSmG(2) )
	on selBySG3 changed state do
		(selSmG(4) )
	on selBySG3 rightClick do
		(off_state() setSmG(4) )
	on selBySG4 changed state do
		(selSmG(8) )
	on selBySG4 rightClick do
		(off_state() setSmG(8) )
	on selBySG5 changed state do
		(selSmG(16) )
	on selBySG5 rightClick do
		(off_state() setSmG(16) )
	on selBySG6 changed state do
		(selSmG(32) )
	on selBySG6 rightClick do
		(off_state() setSmG(32) )
	on selBySG7 changed state do
		(selSmG(64) )
	on selBySG7 rightClick do
		(off_state() setSmG(64) )
	on selBySG8 changed state do
		(selSmG(128) )
	on selBySG8 rightClick do
		(off_state() setSmG(128) )
	on selBySG9 changed state do
		(selSmG(256) )
	on selBySG9 rightClick do
		(off_state() setSmG(256) )
	on selBySG10 changed state do
		(selSmG(512) )
	on selBySG10 rightClick do
		(off_state() setSmG(512) )
	on selBySG11 changed state do
		(selSmG(1024) )
	on selBySG11 rightClick do
		(off_state() setSmG(1024) )
	on selBySG12 changed state do
		(selSmG(2048) )
	on selBySG12 rightClick do
		(off_state() setSmG(2048) )
	on selBySG13 changed state do
		(selSmG(4096) )
	on selBySG13 rightClick do
		(off_state() setSmG(4096) )
	on selBySG14 changed state do
		(selSmG(8192) )
	on selBySG14 rightClick do
		(off_state() setSmG(8192) )
	on selBySG15 changed state do
		(selSmG(16384) )
	on selBySG15 rightClick do
		(off_state() setSmG(16384) )
	on selBySG16 changed state do
		(selSmG(32768) )
	on selBySG16 rightClick do
		(off_state() setSmG(32768) )
)

rollout gui_rollout1 "Display" width:200 height:700
(
	
)

rollout gui_rollout1 "MS" width:200 height:700
(

	spinner 'spn2' "" pos:[113,22] width:50 height:16 range:[0,180,20] type:#integer scale:1 align:#left
	
     -----------------------------------------------------------------------------------------------------------
	button 'detach_ele' "Detach" pos:[92,323] width:41 height:32 toolTip:"0.001" align:#left
	button 'edge_split' "edge.split" pos:[134,273] width:60 height:15 align:#left
	button 'invert_weld' "invert.weld" pos:[134,303] width:60 height:15 align:#left
	button 'uv_split' "uv.split" pos:[134,288] width:60 height:15 align:#left
    ---------------------------------------------------------------------------------------------------
	button 'Welder_001' "Weld  0.001" pos:[91,273] width:41 height:45 toolTip:"0.001" align:#left
	button 'EC_001' "Chamfer 0.001" pos:[10,274] width:50 height:31 toolTip:"0.001" align:#left
     ----------------------------------------------------------------------------------------------------------- SG
     -----------------------------------------------------------------------------------------------------------shade
	button 'uv_seam' "uv seam" pos:[140,65] width:55 height:16 align:#left
	button 'flat_shade' "flat" pos:[139,81] width:40 height:16 align:#left
	button 'default_shade' "default" pos:[139,97] width:40 height:16 align:#left
	button 'wire_shade' "wire" pos:[139,113] width:40 height:16 align:#left
     -----------------------------------------------------------------------------------------------------------display
	button 'NDisp' "na.Dp" pos:[94,66] width:40 height:16 align:#left
	button 'SDisp' "sn.Dp" pos:[94,82] width:40 height:16 align:#left
	button 'oeDisp' "oe.Dp" pos:[94,98] width:40 height:16 align:#left
	button 'oeSel' "oe.Sel" pos:[94,114] width:40 height:16 align:#left
     -----------------------------------------------------------------------------------------------------------visiblility
	button 'stk_off' "stack off" pos:[83,130] width:50 height:16 align:#left
	slider 'visibility_sld' "visibility" pos:[9,375] width:83 height:44 range:[0,1,1] type:#float scale:0.01 align:#left
	label 'visVal' "1" pos:[50,375] width:37 height:13 align:#left
     -----------------------------------------------------------------------------------------------------------symmetry
	button 'center_sym' "Sy.world x " pos:[11,152] width:70 height:20 align:#left
	button 'edsym' "Sy.edge " pos:[11,131] width:70 height:20 align:#left
     -----------------------------------------------------------------------------------------------------------create geometry
	button 'sphere_create' "sphere" pos:[136,666] width:58 height:16 align:#left
	button 'quadsphere_create' "q.sphere " pos:[136,681] width:58 height:16 align:#left
	button 'box_create' "box" pos:[73,666] width:58 height:16 align:#left
	button 'cylinder_create' "cylinder" pos:[10,682] width:58 height:16 align:#left
	button 'line_create' "line" pos:[73,682] width:58 height:16 align:#left
	button 'plane_create' "plane" pos:[10,666] width:58 height:16 align:#left
     -----------------------------------------------------------------------------------------------------------file
	button 'open_btn' "open" pos:[99,579] width:48 height:16 align:#left
	button 'save_plus' "+" pos:[5,498] width:94 height:97 align:#left
	button 'merge_btn' "merge" pos:[99,515] width:48 height:16 align:#left
	button 'save_as' "save as" pos:[99,547] width:48 height:16 align:#left
	button 'exp_sel' "exp sel" pos:[99,563] width:48 height:16 align:#left
	button 'import_btn' "import" pos:[99,499] width:48 height:16 align:#left
	button 'save_sel' "save sel" pos:[99,531] width:48 height:16 align:#left
     -----------------------------------------------------------------------------------------------------------utill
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
     -----------------------------------------------------------------------------------------------------------material
	button 'mat_one' "M.one" pos:[10,224] width:58 height:16 toolTip:"Material wire color random" align:#left
	button 'mat_null' "M.null" pos:[10,192] width:58 height:16 toolTip:"Material wire color only (No Material)" align:#left
	button 'mat_ran' "M.random" pos:[10,208] width:58 height:16 toolTip:"Material wire color random" align:#left
	button 'mat_side' "M.twoside" pos:[10,256] width:58 height:16 toolTip:"Material two side / R.click off" align:#left
	button 'mat_wire' "M.wire" pos:[10,240] width:58 height:16 toolTip:"Material Wire / R.click off" align:#left
	button 'mat_gray' "M.gray" pos:[10,176] width:58 height:16 toolTip:"Material Gray (standard)" align:#left
     -----------------------------------------------------------------------------------------------------------coord
	button 'lca' "L" pos:[180,97] width:15 height:16 align:#left
	button 'scr' "S" pos:[180,113] width:15 height:16 align:#left
	button 'viw' "V" pos:[180,81] width:15 height:16 align:#left
     -----------------------------------------------------------------------------------------------------------soft selection
	spinner 'SSFalloff' "Fall" pos:[138,393] width:45 height:16 align:#left
	spinner 'SSPin' "Pin" pos:[140,410] width:45 height:16 range:[0,1,0] scale:0.1 align:#left
	button 'sSEDist' "edge dist" pos:[135,375] width:59 height:16 align:#left
     -----------------------------------------------------------------------------------------------------------uv
	button 'uv256' "256" pos:[10,357] width:35 height:16 align:#left
	button 'uv512' "512" pos:[47,357] width:35 height:16 align:#left
	button 'uv1k' "1K" pos:[84,357] width:35 height:16 align:#left
	button 'uv2k' "2K" pos:[121,357] width:35 height:16 align:#left
	button 'uv4k' "4K" pos:[159,357] width:34 height:16 align:#left
     -----------------------------------------------------------------------------------------------------------Editor
	button 'LYE' "F8    Layer Explorer" pos:[148,552] width:50 height:43 align:#left
	button 'ScL' "S.Listener" pos:[148,525] width:50 height:27 align:#left
	button 'ScE' "S.Editor" pos:[148,498] width:50 height:27 align:#left
     -----------------------------------------------------------------------------------------------------------vertex control
	button 'V_Tick' "V.ticks" pos:[136,192] width:58 height:16 toolTip:"Vertex ticks / R.click off" align:#left
	button 'V_Size' "V.size" pos:[136,208] width:58 height:16 toolTip:"Vertex Size / RClick. small" align:#left
	button 'V_Color' "V.color" pos:[136,176] width:58 height:16 toolTip:"Vertex Color / R.click off" align:#left
     -----------------------------------------------------------------------------------------------------------Morper
	button 'Morp_name' "Morp.name" pos:[73,224] width:58 height:16 toolTip:"obj.name = _Morf" align:#left
	button 'Morp_modif' "Morp.modif" pos:[73,240] width:58 height:16 toolTip:"add Modfier Morpher" align:#left
	button 'Morp_del' "Morp.del" pos:[73,256] width:58 height:16 toolTip:"Morpher modifier delete" align:#left
     -----------------------------------------------------------------------------------------------------------Zbrush Export
	button 'Z_imp' "Z.imp" pos:[136,224] width:36 height:23 toolTip:"C:\Temp\exported.OBJ import " align:#left
	button 'Z_exp' "Z.exp" pos:[136,248] width:36 height:23 toolTip:"C:\Temp\exported.OBJ export " align:#left
	button 'Z_imp_ply' "i.ply" pos:[172,224] width:26 height:23 toolTip:"C:\Temp\exported.OBJ import " align:#left
	button 'Z_exp_ply' "e.ply" pos:[172,247] width:26 height:23 toolTip:"C:\Temp\exported.OBJ import " align:#left
     -----------------------------------------------------------------------------------------------------------Exp
	button 'obj_n_exp' "obj name export" pos:[101,425] width:95 height:21 across:3 align:#left
	button 'max_n_exp' "max name export" pos:[6,425] width:95 height:21 across:3 align:#left
     -----------------------------------------------------------------------------------------------------------Mesh QA
	button 'create_folder' "create folder" pos:[5,599] width:35 height:49 toolTip:"All($*) mesh triangle count export TXT file" align:#left
	button 'TCE' "Tri " pos:[41,599] width:35 height:25 toolTip:"All($*) mesh triangle count export TXT file" align:#left
	button 'XCE' "xView" pos:[41,624] width:35 height:25 toolTip:"xView test Export / isolate vertex / open edge / " align:#left
	button 'VCE' "VnVt " pos:[77,599] width:35 height:25 toolTip:"vertex normal(vn) and vertex texture(vt) count" align:#left
	button 'vt_Test' "vt test " pos:[77,624] width:35 height:25 toolTip:"vt Broken Test" align:#left
	button 'RL_Test' "R/L" pos:[113,599] width:35 height:25 toolTip:"left right test" align:#left
     -----------------------------------------------------------------------------------------------------------Exp opt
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

     ----------------------------------------------------------------------------------------------------------- End of Layout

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

     -----------------------------------------------------------------------------------------------------------FN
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

     -----------------------------------------------------------------------------------------------------------Exp opt

     -----------------------------------------------------------------------------------------------------------Exp opt

     -----------------------------------------------------------------------------------------------------------Uv Seams

	on spn2 buttonup do
	(   
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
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
			
		)
	)




	on spn2 changed val do ( smtVal.text = ( (spn2.value)as string ) )

	on gui_rollout1 open do
	( 
	ChkObjExpOpt() 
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


	on Reset_CUI pressed do
	(
	macros.run "0_MS" "MS_CUI"
		
	-- macroScript MS_CUI
	-- category:"0_MS"
	-- toolTip:"MS_CUI"
	
	)
	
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
			maxOps.hideFrozenObjects = false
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



gui_handle = newRolloutFloater "My_Script" 210 400
addRollout VCSG gui_handle rolledUp:true border:true
addRollout gui_rollout1 gui_handle rolledUp:false border:true

cui.RegisterDialogBar gui_handle minSize:[210, 0] maxSize:[800, 800] style:#(#style_titlebar, #cui_floatable, #cui_dock_left, #cui_dock_right, #cui_handles) escapeEnable:false
cui.dockDialogBar gui_handle #cui_dock_left

)

)

)