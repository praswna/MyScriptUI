global VCSG 

try (cui.unregisterDialogBar VCSG) catch()
try (destroydialog VCSG) catch()  
	
rollout VCSG "VCSG" width:200 height:200
(
	local color1 = (color 230 50 50)
	local color2 = (color 200 200 0) 
	local color3 = (color 120 200 60)
	local color4 = (color 90 150 230)
	local color5 = (color 240 150 190) 
	local color6 = (color 145 0 224) 
	local color7 = (color 224 0 224) 
	local color8 = (color 182 175 163) 

	local color9 = (color 0 255 0)
	local color10 = (color 49 104 153) 
	local color11 = (color 154 89 46)
	local color12 = (color 128 19 20)
	local color13 = (color 0 145 124)
	local color14 = (color 49 104 153)
	local color15 = (color 124 0 124)
	local color16 = (color 0 0 0) 
	


	------------------------------------------------------------------------
	Group"SmoothingGroupsDialog"(
	button 'SmoothingGroupsDialog_btn' "SmoothingGroupsDialog" width:150
	)
	Group "SG" (
	button 'setBySG_bt' "Set Smooth" width:150 --across:2
	button 'smt_gr1' "Smooth 1" width:150  )
	-----------------------------------------	-------------------------------
	Group "Vertex Color" 	(
	checkbutton 'Vcol_on_off' "Vertexcolor on/off"  width:150  --across:2 
	button 'clear_Vcol' "Vertexcolor clear"width:150  	)
	------------------------------------------------------------------------
	Group "HardEdge Control" 	(
	button 'sel_SG' "Select HardEdge" width:150  --across:2
	button 'cut_SG' "Cut HardEdge" width:150  
	button 'HardEdge_Disp' "HardEdge Display " width:150  --across:2
	button 'Weld_001' "Weld0.001" width:150  		
		)
	------------------------------------------------------------------------
	Group "Edge <> UV" 	(
	button 'HardEdgeUvCutAutomation' "HardEdge Uv Cut Automation" width:150  --across:2
	button 'Edge_To_UV' "Edge To UV" width:150  --across:2
	button 'UV_To_Edge' "UV To Edge" width:150  	)
	Group "Elements Scale for SG" 	(
	button 'Ele_scale' "Elements Scale for SG" width:150
	)
	------------------------------------------------------------------------
	Group "Auto SG" 	(
	button 'AutoSG22' "22" width:30  	across:4
	button 'AutoSG25' "25" width:30  	
	button 'AutoSG28' "28" width:30  	
	button 'AutoSG30' "30" width:30  	
	slider 'SG_sld' "SG :" width:170 range:[0,100,20] type:#float ticks:10 across:3 
	label 'SG_lbl' "20" width:40
	spinner 'SG_spn' ""  width:40 range:[0,180,20] type:#float scale: 0.01 fieldWidth: 40	)
	------------------------------------------------------------------------
	Group "Color" 	(
	checkbutton 'selBySG1_color' "    " checked: true    width:20 height:10 highlightColor:color1 ToolTip:"Assign VertexColor Only" across:8  
	checkbutton 'selBySG2_color' "    " checked: true    width:20 height:10 highlightColor:color2 ToolTip:"Assign VertexColor Only"
	checkbutton 'selBySG3_color' "    " checked: true    width:20 height:10 highlightColor:color3 ToolTip:"Assign VertexColor Only"
	checkbutton 'selBySG4_color' "    " checked: true    width:20 height:10 highlightColor:color4 ToolTip:"Assign VertexColor Only"
	checkbutton 'selBySG5_color' "    " checked: true    width:20 height:10 highlightColor:color5 ToolTip:"Assign VertexColor Only"
	checkbutton 'selBySG6_color' "    " checked: true    width:20 height:10 highlightColor:color6 ToolTip:"Assign VertexColor Only"
	checkbutton 'selBySG7_color' "    " checked: true    width:20 height:10 highlightColor:color7 ToolTip:"Assign VertexColor Only"
	checkbutton 'selBySG8_color' "    " checked: true    width:20 height:10 highlightColor:color8	 ToolTip:"Assign VertexColor Only"

	checkbutton 'selBySG1' " 1 "  width:20 height:15 highlightColor:color1  ToolTip:"Assign VertexColor AND SG" across:8 
	checkbutton 'selBySG2' " 2 "  width:20 height:15 highlightColor:color2 ToolTip:"Assign VertexColor AND SG" 
	checkbutton 'selBySG3' " 3 "  width:20 height:15 highlightColor:color3 ToolTip:"Assign VertexColor AND SG" 
	checkbutton 'selBySG4' " 4 "  width:20 height:15 highlightColor:color4 ToolTip:"Assign VertexColor AND SG" 
	checkbutton 'selBySG5' " 5 "  width:20 height:15 highlightColor:color5 ToolTip:"Assign VertexColor AND SG" 
	checkbutton 'selBySG6' " 6 "  width:20 height:15 highlightColor:color6 ToolTip:"Assign VertexColor AND SG" 
	checkbutton 'selBySG7' " 7 "  width:20 height:15 highlightColor:color7 ToolTip:"Assign VertexColor AND SG" 
	checkbutton 'selBySG8' " 8 "  width:20 height:15 highlightColor:color8  ToolTip:"Assign VertexColor AND SG" 
		
	checkbutton 'selBySG9_color'   "    " checked: true  width:20 height:10 highlightColor:color9   ToolTip:"Assign VertexColor Only" across:8
	checkbutton 'selBySG10_color' "    "  checked: true  width:20 height:10 highlightColor:color10  ToolTip:"Assign VertexColor Only"
	checkbutton 'selBySG11_color' "    "  checked: true  width:20 height:10 highlightColor:color11   ToolTip:"Assign VertexColor Only"
	checkbutton 'selBySG12_color' "    "  checked: true  width:20 height:10 highlightColor:color12   ToolTip:"Assign VertexColor Only"
	checkbutton 'selBySG13_color' "    "  checked: true  width:20 height:10 highlightColor:color13   ToolTip:"Assign VertexColor Only"
	checkbutton 'selBySG14_color' "    "  checked: true  width:20 height:10 highlightColor:color14   ToolTip:"Assign VertexColor Only"
	checkbutton 'selBySG15_color' "    "  checked: true  width:20 height:10 highlightColor:color15   ToolTip:"Assign VertexColor Only"
	checkbutton 'selBySG16_color' "    "  checked: true  width:20 height:10 highlightColor:color16 	 ToolTip:"Assign VertexColor Only"
	
	checkbutton 'selBySG9' " 9 "  width:20 height:15 highlightColor:color9  ToolTip:"Assign VertexColor AND SG"  across:8 
	checkbutton 'selBySG10' "10"  width:20 height:15 highlightColor:color10 ToolTip:"Assign VertexColor AND SG"
	checkbutton 'selBySG11' "11"  width:20 height:15 highlightColor:color11  ToolTip:"Assign VertexColor AND SG"
	checkbutton 'selBySG12' "12"  width:20 height:15 highlightColor:color12  ToolTip:"Assign VertexColor AND SG"
	checkbutton 'selBySG13' "13"  width:20 height:15 highlightColor:color13  ToolTip:"Assign VertexColor AND SG"
	checkbutton 'selBySG14' "14"  width:20 height:15 highlightColor:color14  ToolTip:"Assign VertexColor AND SG"
	checkbutton 'selBySG15' "15"  width:20 height:15 highlightColor:color15  ToolTip:"Assign VertexColor AND SG"
	checkbutton 'selBySG16' "16"  width:20 height:15 highlightColor:color16 ToolTip:"Assign VertexColor AND SG"
	)
	------------------------------------------------------------------------
	Group "Infomation" 	(
	dotNetControl 'VCSG_logo' "System.Windows.Forms.PictureBox" width:155 height:82 align:#center
-- 	HyperLink 'guide_page' "VCSG Guide" address:"https://www.evernote.com/l/Am08vnKCEhJLLp17kGaTlFz5rDch7ggKD6g/" color:(color 155 155 155)  align:#right
-- 	HyperLink 'at_page' "artstation.com/praswna" address:"https://www.artstation.com/praswna" color:(color 155 155 155) align:#right 	
	button 'VCSG_close' "Close" width:150 height:21 align:#center
		)
	------------------------------------------------------------------------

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
	
	fn on_state_color = 
	(
		selBySG1_color.state = true
		selBySG2_color.state = true
		selBySG3_color.state = true
		selBySG4_color.state = true
		selBySG5_color.state = true
		selBySG6_color.state = true
		selBySG7_color.state = true
		selBySG8_color.state = true
		selBySG9_color.state = true
		selBySG10_color.state = true
		selBySG11_color.state = true
		selBySG12_color.state = true
		selBySG13_color.state = true
		selBySG14_color.state = true
		selBySG15_color.state = true
		selBySG16_color.state = true
	)

	fn SG_callBack a b= 
	(
		try
		(
			if selection.count != 0  and  classOf $.baseobject == Editable_Poly then
			(
				j = polyop.getFaceSelection $.baseobject as Array
				
				if j[1] != undefined and j.count != 0 then
				(
					off_state()
					i = polyop.getFaceSmoothGroup $.baseobject j[1]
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
		catch(format "Error")
	)
	-- 	(
	-- 		SG_callBack = undefined
	-- 		gc light:true	
	-- 	)

	fn selSmG SelVal =
	(
		if selection.count != 0  and  classOf $.baseobject == Editable_Poly then

		(
			max modify mode
			modPanel.setCurrentObject $.baseobject
			subobjectLevel = 4
			$.baseobject.EditablePoly.selectBySmoothGroup SelVal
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

	fn setSmG SetVal =
	(
		if selection.count != 0  and  classOf $.baseobject == Editable_Poly then

		(
			max modify mode
			subobjectLevel = 4
			$.baseobject.EditablePoly.setSmoothingGroups SetVal -1 1

			$.showVertexColors = true
			$.vertexColorsShaded = true
			
			setBycol = case SetVal of 
			(
			1     : color1 
			2     : color2  
			4     : color3  
			8     : color4  
			16    : color5 
			32    : color6 
			64    : color7 
			128   : color8 
			256   : color9 
			512   : color10
			1024  : color11
			2048  : color12
			4096  : color13
			8192  : color14
			16384 : color15
			32768 : color16
			)

			$.baseobject.EditablePoly.SetFaceColor (setBycol) #VertexColor
			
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

	fn setBySG_FN =
	(
		if selection.count != 0  and  classOf $.baseobject == Editable_Poly then

		(
			off_state()
			$.showVertexColors = true
			$.vertexColorsShaded = true

-- 			max modify mode
-- 			modPanel.setCurrentObject $.baseobject
-- 			subobjectLevel = 4

			$.EditablePoly.selectBySmoothGroup 1
			$.EditablePoly.SetFaceColor color1 #VertexColor
			s1 = polyop.getFaceSelection $.baseobject as Array
			
			$.EditablePoly.selectBySmoothGroup 2
			$.EditablePoly.SetFaceColor color2 #VertexColor
			s2 = polyop.getFaceSelection $.baseobject as Array
			
			$.EditablePoly.selectBySmoothGroup 4
			$.EditablePoly.SetFaceColor color3 #VertexColor
			s3 = polyop.getFaceSelection $.baseobject as Array
			
			$.EditablePoly.selectBySmoothGroup 8
			$.EditablePoly.SetFaceColor color4 #VertexColor
			s4 = polyop.getFaceSelection $.baseobject as Array
			
			$.EditablePoly.selectBySmoothGroup 16
			$.EditablePoly.SetFaceColor color5 #VertexColor
			s5 = polyop.getFaceSelection $.baseobject as Array
			
			$.EditablePoly.selectBySmoothGroup 32
			$.EditablePoly.SetFaceColor color6 #VertexColor
			s6 = polyop.getFaceSelection $.baseobject as Array
			
			$.EditablePoly.selectBySmoothGroup 64
			$.EditablePoly.SetFaceColor color7 #VertexColor
			s7 = polyop.getFaceSelection $.baseobject as Array
			
			$.EditablePoly.selectBySmoothGroup 128
			$.EditablePoly.SetFaceColor color8 #VertexColor
			s8 = polyop.getFaceSelection $.baseobject as Array
			
			$.EditablePoly.selectBySmoothGroup 256
			$.EditablePoly.SetFaceColor color9 #VertexColor
			s9 = polyop.getFaceSelection $.baseobject as Array
			
			$.EditablePoly.selectBySmoothGroup 512
			$.EditablePoly.SetFaceColor color10 #VertexColor
			s10 = polyop.getFaceSelection $.baseobject as Array
			
			$.EditablePoly.selectBySmoothGroup 1024
			$.EditablePoly.SetFaceColor color11 #VertexColor
			s11 = polyop.getFaceSelection $.baseobject as Array
			
			$.EditablePoly.selectBySmoothGroup 2048
			$.EditablePoly.SetFaceColor color12 #VertexColor
			s12 = polyop.getFaceSelection $.baseobject as Array
			
			$.EditablePoly.selectBySmoothGroup 4096
			$.EditablePoly.SetFaceColor color13 #VertexColor
			s13 = polyop.getFaceSelection $.baseobject as Array
			
			$.EditablePoly.selectBySmoothGroup 8192
			$.EditablePoly.SetFaceColor color14 #VertexColor
			s14 = polyop.getFaceSelection $.baseobject as Array
			
			$.EditablePoly.selectBySmoothGroup 16384
			$.EditablePoly.SetFaceColor color15 #VertexColor
			s15 = polyop.getFaceSelection $.baseobject as Array
			
			$.EditablePoly.selectBySmoothGroup 32768
			$.EditablePoly.SetFaceColor color16 #VertexColor
			s16 = polyop.getFaceSelection $.baseobject as Array
			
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

	fn setCol SetVal =
	(
		if selection.count != 0  and  classOf $.baseobject == Editable_Poly then

		(
			max modify mode
			subobjectLevel = 4
			$.showVertexColors = true
			$.vertexColorsShaded = true
			
			setBycol = case SetVal of 
			(
				1     : color1 
				2     : color2  
				4     : color3  
				8     : color4  
				16    : color5 
				32    : color6 
				64    : color7 
				128   : color8 
				256   : color9 
				512   : color10
				1024  : color11
				2048  : color12
				4096  : color13
				8192  : color14
				16384 : color15
				32768 : color16
			)

			$.EditablePoly.SetFaceColor (setBycol) #VertexColor
			CompleteRedraw()
		)
		on_state_color()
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
	

	on VCSG_close pressed do 
	(
		try (cui.unregisterDialogBar VCSG) catch()
		try (destroydialog VCSG) catch()  
	)
	
	on SmoothingGroupsDialog_btn pressed do 
	(
		sel = selection as array
		select sel[1]	
		max modify mode
		modPanel.setCurrentObject $.baseObject
		$.EditablePoly.SmGrpFloater()
-- 		macros.run "Ribbon - Modeling" "SmoothingGroupsDialog"
		
	)
	
	on Ele_scale pressed do 
	(
		fn ScaleSelect = 
		(
		$.modifiers[#unwrap_uvw].unwrap2.selectElement()
		$.modifiers[#unwrap_uvw].unwrap2.ScaleSelectedCenter 0.98 0
		)
			
		get_mod = modPanel.getCurrentObject() as string
		if get_mod == "Unwrap_UVW:Unwrap UVW"  then
		(
			setWaitCursor()   
			uv_mod = $.modifiers[Unwrap_UVW]
			uv_mod.unwrap2.setTVSubObjectMode 3
			max select all
			all_face = uv_mod.getSelectedFaces() --getSelectedFaces()
			all_face_Arr = all_face as array
			exclud_face = #{}
			excluded_all_face_Arr =#(1)
			max select none


			for i=1 to all_face_Arr.count do
			(
				findItem_i = findItem excluded_all_face_Arr i
				if findItem_i != 0 then
				(
					$.modifiers[Unwrap_UVW].selectFaces #{excluded_all_face_Arr[1]}
					ScaleSelect()
					exclud_face = join exclud_face (uv_mod.getSelectedFaces() )
					excluded_all_face = all_face - exclud_face
					excluded_all_face_Arr = excluded_all_face as array
				)
				else ( continue )
				max select none
			)
			uv_mod.selectOverlappedFaces()
			setArrowCursor()
		)
	) -- End of  Ele_scale
	
	on setBySG_bt pressed do
	( setBySG_FN() )
	
	on smt_gr1 pressed do
	( 
		if selection.count != 0  and  classOf $.baseobject == Editable_Poly then

		(
			
			max modify mode
			modPanel.setCurrentObject $.baseobject
			subobjectlevel = 4
			max select all
			
			$.EditablePoly.setSmoothingGroups 0 -1 1
			$.EditablePoly.setSmoothingGroups 1 -1 1
			max select none
			--max create mode
-- 			setBySG_FN()
		)
		Vcol_on_off.state = on
	)
	
	on SG_spn changed val do -- buttonup
	(   
		SG_lbl.text = SG_spn.value as string
		SG_sld.value = SG_spn.value
		
		get_mod = modPanel.getCurrentObject() as string
		get_panel = getCommandPanelTaskMode()

		if selection.count != 0  and  classOf $.baseobject == Editable_Poly then
		(
			if subobjectlevel == 4 then 
			(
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
			else 
			(
				max modify mode
				modPanel.setCurrentObject $.baseobject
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

	on SG_sld changed val do -- buttonup
    (
		SG_lbl.text = SG_sld.value as string
		SG_spn.value = SG_sld.value
		
		get_mod = modPanel.getCurrentObject() as string
		get_panel = getCommandPanelTaskMode()

		if selection.count != 0  and  classOf $.baseobject == Editable_Poly then
		(
			if subobjectlevel == 4 then 
			(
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
			else 
			(
				max modify mode
				modPanel.setCurrentObject $.baseobject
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
	
fn AutoSGCustom a = (
		try(
		if getCommandPanelTaskMode() != #modify do max modify mode
		if classof $ != Editable_poly then modPanel.setCurrentObject $.baseobject	
		if subobjectLevel != 4 then subobjectLevel = 4	
		max select all
		sel = selection as array 
		for obj in sel do 
		(
			obj.autoSmoothThreshold = a
			polyop.autoSmooth $
		)
		max select none
		setBySG_FN() 
		SG_lbl.text = a as string 
		SG_sld.value = a
		SG_spn.value = a	
		print a )
		catch(print "error")	)
		
	on AutoSG22	 pressed do ( AutoSGCustom 22 )
	on AutoSG25	 pressed do ( AutoSGCustom 25 )
	on AutoSG28	 pressed do (	AutoSGCustom 28 )
	on AutoSG30	 pressed do ( AutoSGCustom 30 )
	
	on HardEdge_Disp pressed do
	(
		try(
		if $.hardedgedisplay == 0 then
			($.hardedgedisplay = 1)
		else if $.hardedgedisplay == 1 then
			($.hardedgedisplay = 0)
		)
		catch()
	)
	
	on Weld_001 pressed do
	(
		try(
		i = subObjectLevel
		if i == 5 then 
			($.EditablePoly.ConvertSelectionToBorder #Element #Vertex)
		else if i == 4 then 
			($.EditablePoly.ConvertSelectionToBorder #Face #vertex)
		$.weldThreshold = 0.001
		polyop.weldVertsByThreshold $ #selection
		)
		catch()
	)



	
	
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
		sel = selection as array
		i = 1
		for obj in sel do
		(
		-- 	select obj
			print ( (i as string) + "/" + (sel.count as string))

			modPanel.setCurrentObject obj.baseobject
		
			channelInfo.ClearChannel obj 0
			print "Clear Channel"

			obj.showVertexColors = false
			print "Vertex Colors Off"

			i += 1
		)
		convertToPoly sel
	)
	on selBySG1 rightClick do 	(off_state() setSmG(1) )
	on selBySG2 rightClick do 	(off_state() setSmG(2) )
	on selBySG3 rightClick do 	(off_state() setSmG(4) )
	on selBySG4 rightClick do 	(off_state() setSmG(8) )
	on selBySG5 rightClick do 	(off_state() setSmG(16) )
	on selBySG6 rightClick do 	(off_state() setSmG(32) )
	on selBySG7 rightClick do 	(off_state() setSmG(64) )
	on selBySG8 rightClick do 	(off_state() setSmG(128) )
	on selBySG9 rightClick do 	(off_state() setSmG(256) )
	on selBySG10 rightClick do 	(off_state() setSmG(512) )
	on selBySG11 rightClick do 	(off_state() setSmG(1024) )
	on selBySG12 rightClick do 	(off_state() setSmG(2048) )
	on selBySG13 rightClick do 	(off_state() setSmG(4096) )
	on selBySG14 rightClick do 	(off_state() setSmG(8192) )
	on selBySG15 rightClick do 	(off_state() setSmG(16384) )
	on selBySG16 rightClick do 	(off_state() setSmG(32768) )

	on selBySG1 changed state do 	(selSmG(1) ) 
	on selBySG2 changed state do 	(selSmG(2) )
	on selBySG3 changed state do 	(selSmG(4) )
	on selBySG4 changed state do 	(selSmG(8) )
	on selBySG5 changed state do 	(selSmG(16) )
	on selBySG6 changed state do 	(selSmG(32) )
	on selBySG7 changed state do 	(selSmG(64) )
	on selBySG8 changed state do 	(selSmG(128) )
	on selBySG9 changed state do 	(selSmG(256) )
	on selBySG10 changed state do 	(selSmG(512) )
	on selBySG11 changed state do 	(selSmG(1024) )
	on selBySG12 changed state do 	(selSmG(2048) )
	on selBySG13 changed state do 	(selSmG(4096) )
	on selBySG14 changed state do 	(selSmG(8192) )
	on selBySG15 changed state do 	(selSmG(16384) )
	on selBySG16 changed state do 	(selSmG(32768) )

	on selBySG1_color   rightClick do (setCol(1) ) 
	on selBySG2_color   rightClick do (setCol(2) ) 
	on selBySG3_color   rightClick do (setCol(4) ) 
	on selBySG4_color   rightClick do (setCol(8) ) 
	on selBySG5_color   rightClick do (setCol(16) ) 
	on selBySG6_color   rightClick do (setCol(32) ) 
	on selBySG7_color   rightClick do (setCol(64) ) 
	on selBySG8_color   rightClick do (setCol(128) ) 
	on selBySG9_color   rightClick do (setCol(256) ) 
	on selBySG10_color  rightClick do (setCol(512) ) 
	on selBySG11_color  rightClick do (setCol(1024) ) 
	on selBySG12_color  rightClick do (setCol(2048) ) 
	on selBySG13_color  rightClick do (setCol(4096) ) 
	on selBySG14_color  rightClick do (setCol(8192) ) 
	on selBySG15_color  rightClick do (setCol(16384) ) 
	on selBySG16_color  rightClick do (setCol(32768) )
	
	on selBySG1_color   changed state do (setCol(1) ) 
	on selBySG2_color   changed state do (setCol(2) ) 
	on selBySG3_color   changed state do (setCol(4) ) 
	on selBySG4_color   changed state do (setCol(8) ) 
	on selBySG5_color   changed state do (setCol(16) ) 
	on selBySG6_color   changed state do (setCol(32) ) 
	on selBySG7_color   changed state do (setCol(64) ) 
	on selBySG8_color   changed state do (setCol(128) ) 
	on selBySG9_color   changed state do (setCol(256) ) 
	on selBySG10_color  changed state do (setCol(512) ) 
	on selBySG11_color  changed state do (setCol(1024) ) 
	on selBySG12_color  changed state do (setCol(2048) ) 
	on selBySG13_color  changed state do (setCol(4096) ) 
	on selBySG14_color  changed state do (setCol(8192) ) 
	on selBySG15_color  changed state do (setCol(16384) ) 
	on selBySG16_color  changed state do (setCol(32768) )
	
	on cut_SG pressed do
	(
		try(
			alledges = #{1..(polyop.getNumEdges $.baseobject)} -- all edges bitarray
			alledges -= polyop.getOpenEdges $.baseobject --exclude open edges
			splitedges = #{}
			for i in alledges do
			(
			edgefaces = polyop.getFacesUsingEdge $.baseobject i as array --the faces of the edge
			smoothgroup1 = polyop.getFaceSmoothgroup $.baseobject edgefaces[1]
			smoothgroup2 = polyop.getFaceSmoothgroup $.baseobject edgefaces[2]
			if smoothgroup1 != smoothgroup2 or smoothgroup1 == 0 or smoothgroup2 == 0 do splitedges[i] = true
			-- if the smoothing groups are different or nonexsisting add edge to splitedges bitarray
			)
			polyop.setEdgeSelection $.baseobject splitedges
			$.EditablePoly.splitEdges ()
		)
		catch()
		)
	on sel_SG pressed do
	(
		macros.run "PolyTools" "SharpEdges"
		/*
		try(
			alledges = #{1..(polyop.getNumEdges $.baseobject)} -- all edges bitarray
			alledges -= polyop.getOpenEdges $.baseobject --exclude open edges
			splitedges = #{}
			for i in alledges do
			(
			edgefaces = polyop.getFacesUsingEdge $.baseobject i as array --the faces of the edge
			smoothgroup1 = polyop.getFaceSmoothgroup $.baseobject edgefaces[1]
			smoothgroup2 = polyop.getFaceSmoothgroup $.baseobject edgefaces[2]
			if smoothgroup1 != smoothgroup2 or smoothgroup1 == 0 or smoothgroup2 == 0 do splitedges[i] = true
			-- if the smoothing groups are different or nonexsisting add edge to splitedges bitarray
			)
			polyop.setEdgeSelection $.baseobject splitedges
			subobjectLevel = 2
			--$.EditablePoly.splitEdges ()
		)
		catch()
		*/
	)
	on Edge_To_UV pressed do
	(
		try
		(
			ts1=timestamp()
			setWaitCursor()
			clearlistener()
			
			obj = selection[1]
			
			edgesSel = obj.GetSelection #Edge
			edgesToParseArr = edgesSel as array
			
			for i=1 to edgesToParseArr.count do 
				(
				ed = edgesToParseArr[i]
				obj.SetSelection #Edge #{ed}
				obj.EditablePoly.ConvertSelection #Edge #Vertex
				edgesToParseArr[i] = obj.GetSelection #Vertex
				)
			
			obj.SetSelection #Edge edgesSel    
			
			subobjectlevel = 0
			
			uvEdges = #{}
			modPanel.addModToSelection (Unwrap_UVW ()) ui:on
			
			for i in edgesToParseArr do 
				(
				subobjectlevel = 1
				obj.modifiers[Unwrap_UVW].setSelectedGeomVerts i
				obj.modifiers[#unwrap_uvw].unwrap6.setSelectedGeomVertsByNode i $
				obj.modifiers[Unwrap_UVW].vertToEdgeSelect()
			-- 	subobjectlevel = 2
				uvEdges += obj.modifiers[Unwrap_UVW].getSelectedEdges() 
				)
			
			subobjectlevel = 2
			obj.modifiers[Unwrap_UVW].selectEdges uvEdges 
			
			setArrowCursor()
			clearlistener()
			format "time: % ms" (timestamp()-ts1)
		)
		catch()
	)
	
	on HardEdgeUvCutAutomation pressed do
	(
		try(
			modPanel.addModToSelection (Unwrap_UVW ()) ui:on
			subobjectLevel = 3
			max select all
			actionMan.executeAction 2077580866 "40002"  -- Unwrap UVW: Planar map faces/patches
			macros.run "Modifier Stack" "Convert_to_Poly"
			macros.run "PolyTools" "SharpEdges"
			subobjectLevel = 2
			------------------------------------------------------------------
			obj = selection[1]

			edgesSel = obj.GetSelection #Edge
			edgesToParseArr = edgesSel as array

			for i=1 to edgesToParseArr.count do 
				(
				ed = edgesToParseArr[i]
				obj.SetSelection #Edge #{ed}
				obj.EditablePoly.ConvertSelection #Edge #Vertex
				edgesToParseArr[i] = obj.GetSelection #Vertex
				)
			obj.SetSelection #Edge edgesSel    
			subobjectlevel = 0
			uvEdges = #{}
			modPanel.addModToSelection (Unwrap_UVW ()) ui:on
				
			for i in edgesToParseArr do 
				(
				subobjectlevel = 1
				obj.modifiers[Unwrap_UVW].setSelectedGeomVerts i
				obj.modifiers[#unwrap_uvw].unwrap6.setSelectedGeomVertsByNode i $
				obj.modifiers[Unwrap_UVW].vertToEdgeSelect()
			-- 	subobjectlevel = 2
				uvEdges += obj.modifiers[Unwrap_UVW].getSelectedEdges() 
				)
			subobjectlevel = 2
			obj.modifiers[Unwrap_UVW].selectEdges uvEdges 
			------------------------------------------------------------------		
			actionMan.executeAction 2077580866 "40013"	--split edge
			macros.run "Modifier Stack" "Convert_to_Poly"
			modPanel.addModToSelection (Unwrap_Pro ()) ui:on
			actionMan.executeAction 2077580866 "40005"  -- Unwrap UVW: Edit UVW's
			subobjectlevel = 2
		)
		catch(print"error")
	)
	on UV_To_Edge pressed do
	(
		try(
			fn NS_TransferUvEdgesToPoly = 
				(
			local obj = selection[1]
			local unwMod = obj.modifiers[Unwrap_UVW]


			modPanel.setCurrentObject unwMod
			
			local edgesSel = unwMod.getSelectedEdges()

			if not edgesSel.isEmpty then (
				ts1 = timestamp()
				setWaitCursor()   

				subobjectlevel = 1
					unwMod.edgeToVertSelect()
					
					local vertsAll = unwMod.getSelectedGeomVerts()

					unwMod.vertToEdgeSelect()
					
					local edgesAll = unwMod.getSelectedEdges()
					local edgesExclude = edgesAll - edgesSel
					local betterToExclude = edgesExclude.numberset < edgesSel.numberset
					local edgesToParse = if betterToExclude then edgesExclude else edgesSel
					local edgesToParseArr = edgesToParse as array
					local cSelectEdges = unwMod.selectEdges
					
					for i=1 to edgesToParseArr.count do (
						ed = edgesToParseArr[i]
						cSelectEdges #{ed}
						unwMod.edgeToVertSelect()
						edgesToParseArr[i] = unwMod.getSelectedGeomVerts()
					)
					unwMod.selectEdges edgesSel                      
					subobjectlevel = 0
					-- END get unwrap edges selection
					
					op = Edit_Poly()
					local polyEdges = #{}
					local epSetSelection = op.SetSelection
					local epConvertSelection = op.ConvertSelection
					local epGetSelection = op.GetSelection
					
					modPanel.addModToSelection op ui:on
					op.SetOperation #UnhideAllVertex
					if betterToExclude then (
						epSetSelection #Vertex vertsAll node:obj
						epConvertSelection #Vertex #Edge requireAll:true
						polyEdges = epGetSelection #Edge node:obj
					)
					for vPair in edgesToParseArr do (
						epSetSelection #Vertex vPair node:obj
						epConvertSelection #Vertex #Edge requireAll:true
						if betterToExclude then polyEdges -= op.GetSelection #Edge node:obj
						else polyEdges += epGetSelection #Edge node:obj
					)
					epSetSelection #Edge polyEdges node:obj      
					subobjectlevel = 2
					setArrowCursor()
					clearlistener()
					format "time: % ms" (timestamp()-ts1)
				)
				)
				NS_TransferUvEdgesToPoly()
		)
		catch()
	)
)	

createDialog VCSG style:#(#style_border,#style_sysmenu, #style_minimizebox,#style_maximizebox,#style_titlebar)
cUI.RegisterDialogBar VCSG style:#(#cui_dock_left)
cui.dockDialogBar VCSG #cui_dock_left
