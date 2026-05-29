
(
	(
		global MS
		try (destroydialog MS) catch()

		rollout MS "MS_2.3" width:200 height:893
		(
			
			slider 'sld1' "visibility" pos:[11,434] width:118 height:44 range:[0,1,1] type:#float scale:0.01 align:#left

			label 'visVal' "1" pos:[74,433] width:50 height:13 align:#left
		
			spinner 'spn2' "" pos:[108,8] width:74 height:16 range:[1,180,20] scale:0.1 align:#left

			label 'lbl5' "smoothing value" pos:[17,5] width:84 height:24 enabled:true align:#left

			slider 'sld2' "" pos:[9,26] width:154 height:25 range:[0,180,0] scale:2 align:#left

			button 'btn10' "trubo smt pro" pos:[104,58] width:80 height:16 align:#left

			button 'skinaddbone' "Skin+bone" pos:[14,77] width:80 height:16 align:#left

			button 'skinexport' "SkinExport" pos:[104,77] width:80 height:16 align:#left

			button 'btn5' "x0 sym" pos:[14,277] width:80 height:32 align:#left

			button 'btn6' "edge sym" pos:[104,277] width:80 height:31 align:#left

			button 'btnoff' "stack off" pos:[14,58] width:80 height:16 align:#left

			button 'uv1' "uv x+1" pos:[14,129] width:80 height:16 align:#left

			button 'uv2' "uv x+2" pos:[104,129] width:80 height:16 align:#left
			button 'uvpro' "uv pro" pos:[16,148] width:166 height:38 align:#left

			button 'btn_s' "sphere" pos:[14,224] width:80 height:16 align:#left
			button 'btn_t' "quad sphere " pos:[104,224] width:80 height:16 align:#left
			button 'btn8' "mat gray" pos:[14,323] width:80 height:16 align:#left

			button 'btn11' "freeze on tex" pos:[104,401] width:80 height:16 align:#left


			label 'uiLabExportPathText' "export" pos:[10,540] width:46 height:13 across:2 align:#left

			checkbox 'uiChkExportSelected' "Selected" pos:[133,542] width:65 height:15 checked:true align:#left

			edittext 'uiEdtExportPath' "" pos:[-5,558] width:204 height:32 align:#left

			button 'uiBtnExportAnimQuick' "Quick Export" pos:[5,593] width:80 height:21 across:3 align:#left

			button 'uiBtnExportAnim' "Export" pos:[85,593] width:48 height:21 align:#left

			button 'uiBtnExportAnimAs' "Export As" pos:[132,593] width:63 height:21 align:#left

			button 'exportdesktop' "export desktop" pos:[5,619] width:190 height:21 across:3 align:#left

			button 'btn83' "rotate 0" pos:[14,344] width:80 height:16 align:#left

		----FILE

			GroupBox 'grp7' "file" pos:[3,650] width:194 height:129 align:#left

			button 'btn42' "open" pos:[106,755] width:80 height:16 align:#left

			button 'btn70' "+" pos:[9,662] width:91 height:108 align:#left

			button 'btn71' "merge" pos:[106,680] width:80 height:16 align:#left

			button 'btn72' "save as" pos:[106,720] width:80 height:16 align:#left

			button 'btn73' "export sel" pos:[106,738] width:80 height:16 align:#left

			button 'btn74' "import" pos:[106,662] width:80 height:16 align:#left

			button 'btn40' "save sel" pos:[105,700] width:80 height:16 align:#left

		
			button 'btn_P' "plane" pos:[14,205] width:80 height:16 align:#left

			GroupBox 'grp13' "script" pos:[5,782] width:192 height:101 align:#left


			button 'btn50' "detach elmt" pos:[16,796] width:38 height:37 align:#left

			button 'btn76' "grident" pos:[59,796] width:38 height:37 align:#left

			button 'btn77' "qudify all" pos:[102,796] width:38 height:37 align:#left
		

			button 'btn105' "copy Goz " pos:[147,796] width:38 height:37 align:#left

			button 'btn106' " none " pos:[15,837] width:38 height:37 align:#left

			button 'btn107' "border fill" pos:[59,837] width:38 height:37 align:#left

			button 'btn108' "textool" pos:[103,837] width:38 height:37 align:#left

			button 'btn109' "normal thief" pos:[147,837] width:38 height:37 align:#left
		

			button 'MeshHide' "MeshHideUnSel" pos:[14,96] width:80 height:16 align:#left

			button 'MeshUnhide' "MeshUnhide" pos:[104,96] width:80 height:16 align:#left	
		

			button 'btn157' "displaybox" pos:[14,401] width:80 height:16 align:#left
			button 'btn_b' "box" pos:[104,205] width:80 height:16 align:#left
			button 'btn377' "mat = null" pos:[104,323] width:80 height:16 align:#left
			button 'btn156' "spec 0" pos:[104,365] width:80 height:16 align:#left

			checkbox 'chk4' "const edge" pos:[107,496] width:70 height:20 align:#left

			checkbox 'chk7' "shift select" pos:[107,479] width:70 height:20 align:#left

			button 'p000' "pivot 0" pos:[14,364] width:80 height:16 align:#left


			checkbox 'chk6' "View" pos:[17,479] width:70 height:20 align:#left

			checkbox 'chk8' "Local" pos:[17,496] width:70 height:20 align:#left

			checkbox 'chk9' "Screen" pos:[17,513] width:70 height:20 align:#left
		

			button 'btn174' "1" pos:[160,30] width:17 height:19 align:#left
			
		
			button 'btn388' "normal flip" pos:[104,344] width:80 height:16 align:#left

			checkbox 'chk5' "edge dist" pos:[125,437] width:60 height:20 align:#left

			spinner 'SSFalloff' "" pos:[125,457] width:60 height:16 align:#left

			button 'btn_cy' "cylinder" pos:[13,242] width:80 height:16 align:#left
			button 'btn_line' "line" pos:[103,242] width:80 height:16 align:#left


	----FN
	fn SelectionChanged =
	(
		if selection.count  == 1 and getVisController $ != undefined then 		(  sld1.value =   $.visibility.controller.value	;	visVal.text = (($.visibility.controller.value)as string) )	
			else (  sld1.value = 1 ;visVal.text = "1")

	)	




		
		function fnTrimStringSpace str =    
		(
			if classof str != String do return false
				if str.count == 0 do return str
				
				tStr = copy str
				
				trimCount = 0
				for o = 1 to tStr.count do        
				(
					if tStr[o] != "\n" and tStr[o] != "\r" and tStr[o] != "\t" and tStr[o] != " " do exit
					trimCount += 1        
				)
				if trimCount != 0 do (tStr = replace tStr 1 trimCount "")
				
				if tStr.count == 0 do return tStr        
				
				for o = tStr.count to 1 by -1 do   
				(
					
					if tStr[o] != "\n" and tStr[o] != "\r" and tStr[o] != "\t" and tStr[o] != " " do exit
					tStr = replace tStr o 1 ""        
				)
				
				return tStr
		)


	  function fnResetSIC =        
		(
				uiEdtExportPath.text = ""
				uiChkExportSelected.checked = true
		)

		function fnGetFileComments =    
		(
			returnStr = ""
			pNum = fileProperties.getNumProperties #summary
			if pNum == 0 do return returnStr
				
			for o = 1 to pNum do
			(
				if (fileProperties.getPropertyName #summary o) == "Comments" do
				(
					returnStr = fileProperties.getPropertyValue #summary o
				)
			)
			
			return returnStr
		)
		function fnSetFileComments str =   
		(
			fileProperties.addProperty #summary "Comments" str
		)

		function fnSaveSceneComment =        
		(
				tStream = stringStream ""
					format "<OPTION_EXPORT_SELECTED>\r\n%\r\n" (uiChkExportSelected.state as string) to:tStream
				
				tStr = fnTrimStringSpace uiEdtExportPath.text        
				format "<FBX_PATH>\r\n%\r\n" tStr to:tStream
				
				fnSetFileComments (tStream as string)       
		)

		function fnLoadSceneComment =        
		(
				fnResetSIC()
				
				
				tStream = fnGetFileComments () as stringStream
				
				while (eof tStream) == false do       
				(
					tStr = readLine tStream
					tStr = fnTrimStringSpace tStr        
					tStr = toUpper tStr       
					
					case tStr of
					(
						"<OPTION_CHECK_SELECTED>":(
							tValue = readLine tStream
							tValue = readLine tStream        
							tValue = fnTrimStringSpace tValue
							uiRadioOptSel.state = tValue as integer
						)
						
						"<DO_DIFFUSE_WHITE_CHECK>":(
							tValue = readLine tStream
							tValue = readLine tStream
							tValue = fnTrimStringSpace tValue
							uiChkDoDiffuseWhite.state = execute tValue
						)
						
						"<DO_SCALE_CHECK>":(
							tValue = readLine tStream
							tValue = readLine tStream        
							tValue = fnTrimStringSpace tValue        
							uiChkDoScale.state = execute tValue
						)
						
						"<OPTION_EXPORT_SELECTED>":(
							tValue = readLine tStream
							tValue = readLine tStream       
							tValue = fnTrimStringSpace tValue        
							uiChkExportSelected.state = execute tValue
						)
						
						"<FBX_PATH>":(
							tValue = readLine tStream
							tValue = readLine tStream        
							tValue = fnTrimStringSpace tValue       
							uiEdtExportPath.text = tValue
						)
						
					)
				)
		)



	global gco
	fn gco_fn = (gco=modPanel.getCurrentObject())
	fn FN_Unwrap_Editor=(
	gco_fn()
	gco.setIgnoreBackFaceCull off
	gco.edit()
	gco.unwrap.move()
	gco.unwrap2.setFreeFormMode on
	gco.setTileMapBrightness 0.5
	)

			
			
			
			/*
			on skinaddbone pressed do
			(
			
			
			----funtion
			-- create Bome001
			
			i =  $Bone001                 
			
			if ( i == undefined) then
			
			BoneSys.createBone [0,0,0] [5,0,0] [0,0,1]
			
			select $Bone001
			
			max freeze selection  
			
			
			
			-- re name                                    
			
			
			
			select $*
			
			deselect $Bone001  
			
			$.name = "temp"       
			
			
			
			-- skin naming                                    
			
			max create mode
			
			max select all
			
			$.name = "skin"
			
						
			
			-- add skin modify                                
			
			
			
			modPanel.addModToSelection (Skin ()) ui:on
			
			skinOps.addBone $skin.modifiers[#Skin] $Bone001 1    
			
			
			
			
			
			
			
			)
			
			
			
			/*
			on skinexport pressed do
			(      
			
			
			
			-- create Bome001
			
			i =  $Bone001                 
			
			if ( i == undefined) then
			
			BoneSys.createBone [0,0,0] [5,0,0] [0,0,1]
			
			select $Bone001
			
			max freeze selection  
			
			
			
			-- re name                                    
			
			
			
			select $*
			
			deselect $Bone001  
			
			$.name = "temp"       
			
			
			
			-- skin naming                                    
			
			max create mode
			
			max select all
			
			$.name = "skin"
			
			
			
			-- add skin modify                                
			
			
			
			modPanel.addModToSelection (Skin ()) ui:on
			
			skinOps.addBone $skin.modifiers[#Skin] $Bone001 1    
			
			
			
			
			
			-- export
			
			if uiEdtExportPath.text == "" do
			
			(
			
			messagebox "Export As... "
			
			return ()
			
			)
			
			exportFile uiEdtExportPath.text #noPrompt selectedOnly:uiChkExportSelected.state
			
			
			
			--delete skin modify
			
			max create mode
			
			max select all
			
			
			
			for i in $ do
			
			(
			
			if i.modifiers[skin] != undefined then deleteModifier i i.modifiers[skin]
			
			)
			
			--delete $Bone001
			
			delete $Bone001
			
			)
			*/

			
			label 'lbl7' "disp" pos:[8,386] width:46 height:13 across:2 align:#left
			label 'lbl8' "sym" pos:[10,262] width:46 height:13 across:2 align:#left
			label 'lbl9' "fix" pos:[7,310] width:46 height:13 across:2 align:#left
			label 'lbl10' "create" pos:[9,189] width:46 height:13 across:2 align:#left
			label 'lbl11' "uv" pos:[7,113] width:46 height:13 across:2 align:#left
			on MS open do
			(              
			
				 fnLoadSceneComment ()       
			
			)
			on sld1 changed val do
			(
				if selection.count != 0 do  with redraw off ($.visibility = Bezier_Float() ;$.visibility.controller.value = val ;visVal.text = (($.visibility.controller.value)as string))
				
			)
			on sld1 rightClick do
				( if selection.count != 0 do   with redraw off  ($.visibility = Bezier_Float() ;$.visibility.controller.value = 1 ) ; sld1.value = 1	;visVal.text = "1"	)
			on spn2 changed val do
			(		
			
			$.autoSmoothThreshold = (spn2.value)			
			
			
			
			macros.run "Editable Polygon Object" "EPoly_Autosmooth"
			
			
			
			)
			on sld2 changed val do
			(			
			
			$.autoSmoothThreshold = (sld2.value)
			
			
			
			macros.run "Editable Polygon Object" "EPoly_Autosmooth"
			
			
			
			
			
			)
			on btn10 pressed do
			(
			
			
			
			
			modPanel.addModToSelection (TurboSmooth_Pro ()) ui:on
			
			
			
			
			
			$.modifiers[#TurboSmooth_Pro].iterations = 1
			
			
			
			
			
			$.modifiers[#TurboSmooth_Pro].creaseEdgeWeights = 0
			
			
			
			
			
			$.modifiers[#TurboSmooth_Pro].creaseVertexWeights = 0
			
			
			
			
			
			$.modifiers[#TurboSmooth_Pro].creaseSmmoothingGroups = 1
			
			
			
			
			
			$.modifiers[#TurboSmooth_Pro].creaseValue = 2
			
			
			
			
			
			$.modifiers[#TurboSmooth_Pro].isolineDisplay = 0
			
			
			
			
			
			
			
			
			
			
			
			)
			on btn5 pressed do
			(
			
			if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
			
			subobjectLevel = 0
			
			selection.pivot.x = 0		
			
			selection.pivot.y = 0	
			
			modPanel.addModToSelection (symmetry ()) ui:on		
			
			$.modifiers[#Symmetry].threshold = 0.01
			
			
			
			
			
			)
			on btn6 pressed do
			(
			
			
			
			
			
			$.modifiers.enabled = false
			
			
			
			
			
			modPanel.addModToSelection (symmetry ()) ui:on
			
			
			
			
			
			$.modifiers[#Symmetry].threshold = 0.01
			
			
			
			
			
			$.modifiers.enabled = true
			
			
			
			
			
			)
			on btnoff pressed do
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
			on uv1 pressed do
			(macros.run "Modifiers" "Unwrap_UVW"
			
			
			
			
			
			actionMan.executeAction 2077580866 "40005"
			
			
			
			
			
			$.modifiers[#unwrap_uvw].unwrap2.MoveSelected [1,0,0]
			
			
			
			
			
			fn collapseTo =
			
			
			
			
			
			(
			
			
			
			
			
			
			
			
			
			
			
			iMod = modPanel.getCurrentObject()
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			for obj in selection do
			
			
			
			
			
			(
			
			
			
			
			
			for i in obj.modifiers.count to 1 by -1 where
			
			
			
			
			
			obj.modifiers[i] == iMod do
			
			
			
			
			
			(
			
			
			
			
			
			   maxops.CollapseNodeTo obj i off
			
			
			
			
			
			   exit
			
			
			
			
			
			)
			
			
			
			
			
			)
			
			
			
			
			
			)
			
			
			
			
			
			collapseTo()
			
			
			
			
			
			modPanel.setCurrentObject $.baseObject
			
			
			
			
			
			)
			on uv2 pressed do
			(macros.run "Modifiers" "Unwrap_UVW"
			
			
			
			
			
			actionMan.executeAction 2077580866 "40005"
			
			
			
			
			
			$.modifiers[#unwrap_uvw].unwrap2.MoveSelected [2,0,0]
			
			
			
			
			
			fn collapseTo =
			
			
			
			
			
			(
			
			
			
			
			
			
			
			
			
			
			
			iMod = modPanel.getCurrentObject()
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			for obj in selection do
			
			
			
			
			
			(
			
			
			
			
			
			for i in obj.modifiers.count to 1 by -1 where
			
			
			
			
			
			obj.modifiers[i] == iMod do
			
			
			
			
			
			(
			
			
			
			
			
			   maxops.CollapseNodeTo obj i off
			
			
			
			
			
			   exit
			
			
			
			
			
			)
			
			
			
			
			
			)
			
			
			
			
			
			)
			
			
			
			
			
			collapseTo()
			
			
			
			
			
			modPanel.setCurrentObject $.baseObject
			
			
			
			
			
			)
			on uvpro pressed do
			(
						/*
			created		2015-05-21
			modified	2016-05-11
			Author: Nikolay Litvinov
			There is no need to take care in the modifer UnwrapUVW to disable IgnoreBackFaceCull.
			And automatically enable UV Editor
			1)Assigns unwrap UVW
			2)Disables IgnoreBackFaceCull off
			3)Entry in the UV Editor
			4)Set subobjectLevel = polygons
			5)Enables Freeform Mode transformations
			
			
			/*
			macroScript UnwrapUVW_Editor_AutOOpen
				Category:"Niklit Scripts"
				Tooltip:"UnwrapUVW Editor AutOOpen"
			*/
			(
			if not keyboard.escPressed then
				(
				
				
			
			
				if selection.count>0 do
					(
				geom=(for i in selection where superclassof i==GeometryClass collect i)
				clearselection()
				select geom
			
					gco_fn()
					if classof gco!=Unwrap_UVW
					then
							if ( (getfaceselection selection[1].mesh).numberset==0 and subobjectlevel==4 or subobjectlevel==5)
							then (
								--subobjectlevel=0;
								try (modPanel.addModToSelection (Unwrap_Pro ()) ui:on) catch (modPanel.addModToSelection (Unwrap_UVW ()) ui:on); 
								gco_fn(); 
								FN_Unwrap_Editor(); 
								--subobjectlevel=1
								if gco.getCurrentMap()!=3 do gco.setCurrentMap 3
								)
							else
							(
								geomSet=For obj in selection where superclassof obj == GeometryClass collect obj
								clearSelection(); select geomSet; 
								try (modPanel.addModToSelection (Unwrap_Pro ()) ui:on) catch (modPanel.addModToSelection (Unwrap_UVW ()) ui:on)
								gco_fn() -- update gco for Unwrap modifier
								FN_Unwrap_Editor()
								--subobjectlevel=1
								if gco.getCurrentMap()!=3 do gco.setCurrentMap 3
							)
					else (
							FN_Unwrap_Editor()
							--subobjectlevel=1
							if gco.getCurrentMap()!=3 do gco.setCurrentMap 3
						 )
					)
				)
				else
				(
				gco=modPanel.getCurrentObject()
				if classof gco!=Uvwmap
				then
					(
					if subobjectlevel==4 or subobjectlevel==5 then
					(
					modPanel.addModToSelection (Uvwmap ()) ui:on
					gco=modPanel.getCurrentObject()
							fn UVWgizmoAllign_fn=(
							subobjectlevel=1
							mtx=gco.Gizmo.transform
							mtx.row1=-(inverse(getViewTM())).row1
							mtx.row2=-(inverse(getViewTM())).row2
							mtx.row3=	(inverse(getViewTM())).row3
							gco.Gizmo.transform=mtx
							UIAccessor.PressButton (for i in (windows.getChildrenHWND (windows.getDesktopHWND())) where i[5]=="Fit" do exit with i[1])
							mtx=undefined
							)
					UVWgizmoAllign_fn()
					)
					else
						(
						modPanel.addModToSelection (Uvwmap ()) ui:on
						fco= modPanel.getCurrentObject()
						max modify mode
						subobjectlevel=1
						(
							with redraw off
							(
								BBo=nodeGetBoundingBox selection[1] (matrix3 1)
								xBB=BBo[2].x-BBo[1].x
								yBB=BBo[2].y-BBo[1].y
								zBB=BBo[2].z-BBo[1].z
			
								xOrder=(xBB<yBB and xBB<zBB)
								yOrder=(yBB<xBB and yBB<zBB)
								zOrder=(zBB<xBB and zBB<yBB)
			
								case of
								(
								xOrder:fco.axis = 0
								yOrder:fco.axis = 1
								zOrder:fco.axis = 2
								)
							)
						)
						UIAccessor.PressButton (for i in (windows.getChildrenHWND (windows.getDesktopHWND())) where i[5]=="Fit" do exit with i[1])
						max rotate
						)
					)
				else (
						fn UVWgizmoAllign_fn=(
							subobjectlevel=1
							mtx=gco.Gizmo.transform
							mtx.row1=-(inverse(getViewTM())).row1
							mtx.row2=-(inverse(getViewTM())).row2
							mtx.row3=	(inverse(getViewTM())).row3
							gco.Gizmo.transform=mtx
							UIAccessor.PressButton (for i in (windows.getChildrenHWND (windows.getDesktopHWND())) where i[5]=="Fit" do exit with i[1])
							mtx=undefined
							)
					UVWgizmoAllign_fn()
					)
				)
			)	
			)
			on btn_s pressed do
			(
				Sphere typeInRadius:50 radius:50 pos:[0,0,0] isSelected:on
			
			)
			on btn_t pressed do
			(
				Box length:20 width:20 height:20 pos:[0,0,0] isSelected:on lengthsegs:8 widthsegs:8 heightsegs:8
				macros.run "Modifiers" "Spherify"
				modPanel.addModToSelection (smooth ()) ui:on
					$.modifiers[#Smooth].autosmooth = on
			
			
			
			)
			on btn8 pressed do
			(
			
			
			
			
			
			--max select all
			
			
			
			
			
			$.material = StandardMaterial specularLevel:57 glossiness:22
			
			
			
			
			
			--$.wirecolor = color 115 115 115
			
			
			
			
			
			--max select none
			
			
			
			
			
			
			
			
			
			
			
			)
			on btn11 pressed do
			($.showFrozenInGray = off
			
			
			
			
			
			max freeze selection)
			on uiChkExportSelected changed var do
			(		
			
			fnSaveSceneComment ()        
			
			)
			on uiEdtExportPath changed var do
			(
			
			fnSaveSceneComment ()        
			
			)
			on uiBtnExportAnimQuick pressed do
			(
			
			
			
			
			
			if uiEdtExportPath.text == "" do (
			
			
			
			
			
			messagebox "Export As... "
			
			
			
			
			
			return ()
			
			
			
			
			
			)
			
			
			
			
			
			
			
			
			
			
			
			--         exportFile uiEdtExportPath.text #noPrompt using:exporterPlugin.classes[8] selectedOnly:uiChkExportSelected.state
			
			
			
			
			
			exportFile uiEdtExportPath.text #noPrompt selectedOnly:uiChkExportSelected.state
			
			
			
			
			
			)
			on uiBtnExportAnim pressed do
			(
			
			
			
			
			
			if uiEdtExportPath.text == "" do (
			
			
			
			
			
			messagebox "Export As..."
			
			
			
			
			
			return ()
			
			
			
			
			
			)
			
			
			
			
			
			
			
			
			
			
			
			--         exportFile uiEdtExportPath.text using:exporterPlugin.classes[8] selectedOnly:uiChkExportSelected.state
			
			
			
			
			
			exportFile uiEdtExportPath.text selectedOnly:uiChkExportSelected.state
			
			
			
			
			
			)
			on uiBtnExportAnimAs pressed do
			(
			
			
			
			
			
			tPath = getSaveFileName caption:"Export FBX" types:"FBX (*.fbx)|*.fbx|All (*.*)|*.*|" filename:uiEdtExportPath.text
			
			
			
			
			
			if tPath == undefined do return ()
			
			
			
			
			
			
			
			
			
			
			
			--         exportFile tPath using:exporterPlugin.classes[8] selectedOnly:uiChkExportSelected.state
			
			
			
			
			
			exportFile tPath selectedOnly:uiChkExportSelected.state
			
			
			
			
			
			
			
			
			
			
			
			uiEdtExportPath.text = tPath
			
			
			
			
			
			fnSaveSceneComment ()
			
			
			
			
			
			)
			on exportdesktop pressed do
			(
			exportFile ("C:\Users\MD - KDW\Desktop\ " + maxfilename + ".obj") #noPrompt selectedOnly:true using:ObjExp

			exportFile ("C:\Users\User\Desktop\ " + maxfilename + ".obj") #noPrompt selectedOnly:true using:ObjExp
			
			exportFile ("C:\Users\DW KIM\Desktop\ " + maxfilename + ".obj") #noPrompt selectedOnly:true using:ObjExp
			
			
			
			--objExp.getIniName ()
			
			--print exporterPlugin.classes
			
			)
			on btn83 pressed do
			(
			
			$.rotation = quat 0.0 0.0 0.0 -0.0
			
			)
			on btn42 pressed do
			(
			
			max file open
			
			
			
			)
			on btn70 pressed do
			(
			
			max saveplus
			
			)
			on btn71 pressed do
			(
			
			max file merge
			
			)
			on btn72 pressed do
			(
			
			max file saveas
			
			)
			on btn73 pressed do
			(
			
			max file export selected
			
			)
			on btn74 pressed do
			(
			
			max file import
			
			)
			on btn40 pressed do
			(
			
			max file save selected
			
			)
			on btn_P pressed do
			(
				Plane length:50 width:50 transform:(matrix3 [1,0,0] [0,0,1] [0,-1,0] [0,0,0]) isSelected:on
			
			)
			on btn50 pressed do -- Detach Elements
			(
			
			
			
			if Detach2Elements != undefined do
			
			if classOf Detach2Elements == RolloutClass do
			
			destroyDialog Detach2Elements
			
			rollout Detach2Elements "Detach Elements"
			
			(
			
			--// Top level Locals
			
			local srcObjs = #() -- source objs
			
			local tmpObjs = #() -- temporary
			
			local endObjs = #() -- for conv2Mesh
			
			local eleGroups = #() -- for UnGrouping
			
			--// Functions
			
			fn DetachToElements obj cPivot &endObjs num:1 = (
			
			while obj.getNumFaces() != 0 do (
			
			polyop.setFaceSelection obj #{1}
			
			obj.selectElement()
			
			ele = polyop.getFaceSelection obj
			
			newName = (num as string)
			
			num += 1 -- pump up counter
			
			polyop.detachFaces obj ele asNode:true name:newName
			
			newObj = getNodeByName newName
			
			append endObjs newObj
			
			attachObjects obj newObj
			
			)
			
			if cPivot do centerPivot obj.children
			
			)
			
			mapped fn renameChildren ch = (
			
			ch.name = ch.parent.name + ch.name
			
			)
			
			--// UI
			
			group "Base Options"
			
			(
			
			checkBox keepSource "Keep Source Objects" checked:true
			
			checkBox UndoOn "Enable Undo" checked:false --enabled:false
			
			)
			
			group "New Objects"
			
			(
			
			checkBox outMesh "Convert to Mesh" checked:false
			
			checkBox isGroup "Group by Source" checked:false
			
			checkBox cPivot "Center Pivot" checked:false
			
			)
			
			group ">>>"
			
			(
			
			button detach "Detach" width:140
			
			label feed "..."
			
			progressbar progBar color:green
			
			)
			
			--// this function must be here! (ie after UI def.)
			
			fn runEntirely = (
			
			feed.text = "Detaching..."
			
			local total = (tmpObjs.count as string) -- total objects
			
			for i = 1 to tmpObjs.count do (
			
			feed.text = "Detaching... " + (i as string) + "/" + total -- progress
			
			DetachToElements tmpObjs[i] cPivot.state endObjs
			
			grp = group tmpObjs[i].children name:(srcObjs[i].name + "_Elements")
			
			append eleGroups grp -- for UnGrouping ...
			
			attachObjects srcObjs[i] grp move:false -- link G to source obj.
			
			renameChildren grp.children -- rename
			
			progBar.value = 100. * i / tmpObjs.count -- % progress
			
			)
			
			progBar.value = 0 -- reset progressbar
			
			feed.text = "Finalize..."
			
			eleGroups = for g in eleGroups where isValidNode g collect g -- important!
			
			if not isGroup.state do ( -- if you rid of groups...
			
			if not keepSource.state do ( -- and original objs deleted...
			
			local n = 1 -- get for progressBar
			
			for g in eleGroups do ( -- to preserve hierarchy...
			
			holder = point pos:g.pos name:g.name
			
			g.parent = holder -- replace GroupHead with Point.
			
			progBar.value = 100. * n / eleGroups.count -- % progress
			
			n += 1 -- pump up counter
			
			)
			
			)
			
			progBar.value = 0 -- reset progressbar
			
			ungroup eleGroups -- now ungroup all at once
			
			)
			
			if not keepSource.state do (delete srcObjs)
			
			)
			
			--// Events
			
			on detach pressed do
			
			(
			
			feed.text = "Initialize..."
			
			--// filter selection
			
			srcObjs = for i in selection where canConvertTo i Editable_Poly collect i
			
			-- save your time
			
			if srcObjs.count == 0 then (
			
			feed.text = "* Nothing to proceed *"
			
			)
			
			else ( --// Runtime...
			
			disableSceneRedraw()
			
			feed.text = "Preparation..."
			
			max create mode
			
			setWaitCursor() -------------------
			
			TimeStart = timestamp()
			
			numObjs = objects.count
			
			snapshot srcObjs -- make copies...
			
			tmpObjs = ( -- and collect 'em
			
			for i = (numObjs + 1) to objects.count collect objects[i]
			
			)
			
			convertTo tmpObjs Editable_Poly
			
			--// the "core" in Undo context
			
			with undo "Detach" UndoOn.state ( runEntirely() )
			
			delete tmpObjs -- KEEP this Out Off Undo context !!!
			
			---------------------
			
			endObjs = for i in endObjs where isValidNode i collect i -- important!
			
			if outMesh.state do convertToMesh endObjs
			
			select endObjs
			
			feed.text = "Done!"
			
			TimeEnd = (timestamp() - TimeStart) / 1000.
			
			setArrowCursor() --------------------
			
			enableSceneRedraw()
			
			redrawViews()
			
			format "Time:\t%sec.\n" TimeEnd
			
			) -- end (Runtime)
			
			) -- end (on detach pressed)
			
			) -- end of rollout
			
			createDialog Detach2Elements
			
			
			
			
			
			)
			on btn76 pressed do -- Gradient
			(
			
			--SCRIPT THAT CREATES A GRADIENT BITMAP ON A MODEL FROM TOP TO BOTTOM
			
			rollout monsterGradientRollout "Gradient Map Tool"
			
			(
			
			
			
			--SAVES ALL CONTROLS TO AN INI
			
			fn SaveControlSettings thisRol thisINI =
			
			(
			
			for c in thisRol.controls do
			
			(
			
			case classof c of
			
			(
			
				SpinnerControl : setINISetting thisINI thisRol.name c.name (c.value as string)
			
				EditTextControl : setINISetting thisINI thisRol.name c.name c.text
			
				CheckboxControl : setINISetting thisINI thisRol.name c.name (c.checked as string)
			
				ComboBoxControl : setINISetting thisINI thisRol.name c.name (c.selection as string)
			
				ColorPickerControl : setINISetting thisINI thisRol.name c.name (c.color as string)
			
			)
			
			)
			
			)
			
			
			
			--LOADS ALL CONTROLS FROM AN INI
			
			fn LoadControlSettings thisRol thisINI =
			
			(
			
			if doesFileExist thisINI do
			
			(
			
			for c in thisRol.controls do
			
			(
			
				if classof c != GroupStartControl and classof c != GroupEndControl do
			
				(
			
					local controlValue = getINISetting thisINI thisRol.name c.name
			
			
			
					if controlValue != "" and controlValue != undefined do
			
					(
			
						case classof c of
			
						(
			
							SpinnerControl : c.value = controlValue as number
			
							EditTextControl : c.text = controlValue
			
							CheckboxControl : c.checked = controlValue as BooleanClass
			
							ComboBoxControl : c.selection = controlValue as number
			
							ColorPickerControl : c.color = execute (controlValue)
			
						)
			
					)
			
				)
			
			)
			
			)
			
			)
			
			
			
			group "Render Options"
			
			(
			
			spinner spnX "Width" range:[32,8192,1024] type:#integer align:#right
			
			spinner spnY "Height" range:[32,8192,1024] type:#integer align:#right
			
			spinner spnPadding "Padding" range:[0,32,4] type:#integer align:#right
			
			spinner spnChannel "UV Channel" range:[1,99,1] type:#integer align:#right
			
			colorPicker colBackground "Background" color:(color 0 0 0) align:#right
			
			checkbox chkHack "Use Wide Texture Hack?" checked:true align:#right
			
			)
			
			
			
			group "Gradient Colors"
			
			(
			
			colorPicker colGradient3 "Top" color:(color 255 255 255) align:#right
			
			colorPicker colGradient2 "Middle" color:(color 128 128 128) align:#right
			
			colorPicker colGradient1 "Bottom" color:(color 0 0 0) align:#right
			
			)
			
			
			
			group "Output"
			
			(
			
			checkbox chkDisplay "Open After Render?" checked:true align:#left
			
			label lblOutput "Output to..." align:#left
			
			editText edtOutputPath "" text:"$temp\\" readOnly:true width:148 align:#center
			
			button btnOutputPath "Browse..." width:65 align:#center across:2
			
			button btnOutputTemp "Reset" width:65 align:#center
			
			)
			
			
			
			button btnRender "Render Gradient Map" width:148 height:32
			
			
			
			on monsterGradientRollout open do
			
			(
			
			clearlistener()
			
			LoadControlSettings monsterGradientRollout "$temp/monsterGradientRollout.ini"
			
			)
			
			
			
			
			
			on monsterGradientRollout close do
			
			(
			
			SaveControlSettings monsterGradientRollout "$temp/monsterGradientRollout.ini"
			
			)
			
			
			
			on btnOutputTemp pressed do
			
			(
			
			edtOutputPath.text = "$temp\\"
			
			chkHack.checked = true
			
			spnChannel.value = 1
			
			spnPadding.value = 4
			
			spnX.value = 1024
			
			colBackground.color = (color 0 0 0)
			
			colGradient3.color = (color 255 255 255)
			
			colGradient2.color = (color 128 128 128)
			
			colGradient1.color = (color 0 0 0)
			
			)
			
			
			
			on btnOutputPath pressed do
			
			(
			
			outPath = getSavePath caption:"Render Files To..." initialDir:maxfilepath
			
			if outPath != undefined do
			
			(
			
			edtOutputPath.text = outPath + "\\"
			
			)
			
			)
			
			
			
			on btnRender pressed do
			
			(
			
			proceed = true
			
			
			
			--COLLECT OBJECTS WITH NO UV CHANNELS ON THE TARGET CHANNEL
			
			noMapObjs = for obj in selection where (meshop.getNumMaps obj.mesh) - 1 < spnChannel.value collect obj.name
			
			
			
			--STOP THE PROCESS IF ANY INVALID CHANNELS ARE PRESENT
			
			if noMapObjs.count != 0 do
			
			(
			
			proceed = false
			
			str = "The specified mapping channel doesn't exist on objects:\n"
			
			
			
			for o in noMapObjs do
			
			(
			
				str += (o + "\n")
			
			)
			
			
			
			messageBox str title:"No Mapping Channel"
			
			)
			
			
			
			--STOP THE PROCESS IF NOTHING IS SELECTED
			
			if selection.count == 0 do
			
			(
			
			proceed = false
			
			)
			
			
			
			--CONTINUE WITH REDRAW OFF
			
			if proceed do with redraw off
			
			(
			
			max create mode
			
			max hold
			
			
			
			clearlistener()
			
			
			
			outPath = edtOutputPath.text
			
			
			
			--SAVE THIS SETTING AND ENABLE IT TO ALLOW CANCELING
			
			saveEscape = escapeEnable
			
			escapeEnable = true
			
			
			
			--SETUP THE SCENE
			
			unhide objects dolayer:true
			
			hide objects
			
			unhide selection
			
			
			
			--FIX POSSIBLE ERRORS
			
			resetxform selection
			
			collapsestack selection
			
			
			
			selection.backfacecull = on
			
			
			
			--CREATE A MATERIAL AND A GRADIENT ON IT'S DIFFUSE
			
			newMaterial = StandardMaterial()
			
			newMaterial.selfIllumAmount = 100
			
			
			
			gradientMap = gradient()
			
			
			
			newMaterial.diffuseMap = gradientMap
			
			
			
			gradientMap.coords.U_angle = 90
			
			gradientMap.coords.mappingType = 0
			
			gradientMap.coords.mapping = 2
			
			gradientMap.color1 = colGradient3.color
			
			gradientMap.color2 = colGradient2.color
			
			gradientMap.color3 = colGradient1.color
			
			
			
			--HACK TO FIX TEXTURES WIDE NOT RENDERING PROPERLY
			
			if spnX.value > spnY.value and chkHack.checked do
			
			(
			
				tileAmount = spnX.value as float / spnY.value as float
			
				vTile = (spnY.value as float / spnX.value as float)
			
				vOffset =  vTile / 2.0
			
			
			
				xFormMod = uvw_xform()
			
				xFormMod.V_Tile = vTile
			
				xFormMod.V_Offset = 1.0 - vTile
			
				addModifier selection xFormMod
			
			)
			
			
			
			--APPLY MATERIAL TO SELECTION
			
			selection.material = newMaterial
			
			
			
			--SET UP THE RENDER
			
			renderers.current = Default_Scanline_Renderer()
			
			backgroundColor = colBackground.color
			
			ambientColor = color 255 255 255
			
			
			
			
			
			for obj in selection do
			
			(
			
				obj.removeAllBakeElements()
			
			
			
				--DELETE THE FILE IF IT EXISTS
			
				gMapName = (outPath + obj.name + "_gr.tga")
			
				deleteFile gMapName
			
			
			
				--CREATE THE DIFFUSE BAKE ELEMENT
			
				difElement = DiffuseMap()
			
				difElement.enabled = true
			
				difElement.filenameUnique = false
			
				difElement.fileType = gMapName
			
				difElement.lightingOn = false
			
				difElement.shadowsOn = false
			
				difElement.filterOn = true
			
				difElement.outputSzX = spnX.value
			
				difElement.outputSzY = spnY.value
			
			
			
			
			
				--SETUP THE OBJ FOR BAKING
			
				bobj = obj.INodeBakeProperties
			
				bobj.addBakeElement difElement
			
				bobj.bakeEnabled = true
			
				bobj.bakeChannel = spnChannel.value
			
				bobj.nDilations = spnPadding.value
			
			)
			
			
			
			render renderType:#bakeSelected frame:#current vfb:off progressBar:true outputwidth:spnX.value outputheight:spnY.value outputSize:[spnX.value,spnY.value]
			
			
			
			--COLLECT MAPS FOR DISPLAY
			
			bmpList = for obj in selection collect obj.name
			
			
			
			
			
			--RESTORE THE ESCAPE SETTING AND RELOAD THE FILE
			
			escapeEnable = saveEscape
			
			fetchmaxfile quiet:true
			
			
			
			--DISPLAY ALL RENDERED MAPS
			
			if chkDisplay.checked do
			
			(
			
				--TRY TO RELOAD THE TEXTURES FROM DISK
			
				freescenebitmaps()
			
				gc()
			
			
			
				for obj in bmpList do
			
				(
			
					local bmpGradient = openbitmap (outPath + obj + "_gr.tga")
			
					if bmpGradient != undefined do
			
					(
			
						--ROUND ABOUT WAY OF FORCING A RELOAD ON THE BMP
			
						bmpTex = bitmaptexture bitmap:bmpGradient
			
						bmpTex.reload()
			
						display bmpGradient
			
					)
			
				)
			
			)
			
			)
			
			
			
			forcecompleteredraw()
			
			
			
			)
			
			)
			
			
			
			createDialog monsterGradientRollout
			
			)
			on btn77 pressed do --QuadrifyAll
			(
			
			rollout quadAllRoll " QuadrifyAll+ v1.2"
			
			(
			
			fn filtPolyMesh o = (isKindof o GeometryClass and (isKindOf o Editable_Poly or isKindOf o Editable_Mesh or isKindOf o PolyMeshObject))
			
			
			
			local expFile = getDir #export + "/exportTest.3ds", idList = #(), gfm = getFaceMatID, sfm = setFaceMatID 
			
			local objMat, objID
			
			
			
			pickbutton pb_PickObj "Pick Object" pos:[5,5] width:140 height:22 filter:filtPolyMesh
			
			groupBox gb1 "Preserve:" pos:[5,28] width:140 height:52
			
			checkBox cb_uv "UV's"  pos:[10,45] width:40 checked:on
			
			checkBox cb_mtl "Material" pos:[75,45] width:60 checked:on
			
			checkBox cb_fid "FaceID's"  pos:[10,62] width:60 checked:on
			
			checkBox cb_oid "ObjectID"  pos:[75,62] width:60 checked:on
			
			groupBox gb2 "Convert To:" pos:[5,82] width:140 height:35
			
			radioButtons rb_pm "" labels:#("E_Poly", "E_Mesh") columns:2 pos:[10,98]
			
			button pb_doit "Quadrify!" pos:[5,120] width:140 height:22 enabled:off
			
			
			
			fn QuadifyAll obj uv:cb_uv.checked mtl:cb_mtl.checked fID:cb_fid.checked oID:cb_oid.checked =
					(
						local idList = #(), facesList = #()
						local tnt = Bomb strength:0 gravity:0 chaos:0 seed:0 spin:0 detonation:0f minFragmentSize:2 \
						maxFragmentSize:2 fallOffEnable:off isHidden:on isSelected:off
						bindSpaceWarp obj tnt ; sliderTime = 5f
						local objTemp = snapShot obj
						delete #(tnt, obj)
						if fID do
						(
							for i in 1 to objTemp.Faces.count do appendIfUnique idList (gfm objTemp i) ; sort idList
							if idList.count > 1 do (for i = 1 to idList.count do append facesList #())
							if facesList.count != 0 do
							(
								for i = 1 to objTemp.Faces.count do
								(
									idx = finditem idList (gfm objTemp i)
									append facesList[idx] i 
								)
							)
						)
			
			meshop.autoEdge objTemp #{1..(objTemp.Edges.count)} 24 type:#SetClear
			
			meshop.weldVertsByThreshold objTemp #{1..(objTemp.Verts.count)} 0.001
			
			if idList.count != 0 do 
			
			(
			
				for i = 1 to facesList.count do
			
				(
			
					for j = 1 to facesList[i].count do sfm objTemp facesList[i][j] idList[i]
			
				)
			
				free facesList ; free idList
			
			)
			
			if mtl then objTemp.material = objMat else objTemp.material = undefined
			
			if oID do objTemp.gbufferchannel = objID
			
			select objTemp ; objTemp
			
			)
			
			on pb_PickObj picked p_obj do
			
			(
			
			if p_obj != undefined do
			
			(
			
				CenterPivot p_obj ; ResetXForm p_obj
			
				convertToMesh p_obj ; select p_obj
			
				pb_PickObj.text = p_obj.name
			
				objMat = p_obj.material
			
				objID = p_obj.gbufferchannel
			
				pb_doit.enabled = on
			
			)
			
			)
			
			on pb_doit pressed do
			
			(
			
			if isValidNode (pickedObj = getNodeByName pb_PickObj.text) do
			
			(
			
				if getCommandPanelTaskMode() != #create do max create mode
			
				undo off with redraw off 
			
				(
			
					if cb_uv.checked then
			
					(
			
						addmodifier pickedObj (Unwrap_UVW ())
			
						objTemp = QuadifyAll (snapShot pickedObj)
			
						swap pickedObj.baseobject objTemp.baseobject ; delete objTemp
			
						select pickedObj
			
					)
			
					else
			
					(
			
						objTemp = QuadifyAll pickedObj
			
						objTemp.name = pb_PickObj.text
			
					)
			
					if rb_pm.state == 1 then convertToPoly selection[1] else convertToMesh selection[1]
			
				)
			
				CenterObject pickedObj
			
				pb_PickObj.text = "Pick Object"
			
				pb_doit.enabled = off
			
			)
			
			)
			
			on quadAllRoll close do (gc())
			
			)
			
			createDialog quadAllRoll 150 146 style:#(#style_titlebar, #style_sysmenu, #style_toolwindow)
			
			
			
			)
			on btn105 pressed do -- copy Goz
			(	copy $
			
			macros.run "GoZ" "GoZBrush"
			
			delete $)
			on btn106 pressed do
				(
			
			)
			on btn107 pressed do  -- border Fill
			(/*
			macroScript polyOp_BorderFill
			buttonText:"Border Fill"
			category:"PolyOp"
			internalCategory:"PolyOp"
			--	author:"Vojtech Cada"
			(
			local polySwitch
			
			fn isValid =
			selection.count == 1 AND subObjectLevel == 1 AND \
			(Filters.Is_EditPoly() OR (isKindOf polyModOp structDef AND Filters.Is_EditPolyMod()))
			
			fn isEven nr = bit.and 1L nr == 0
			
			fn getNthVal n nMax valMin valMax mult:1d0 =
			(valMin * (nMax - n * mult) + valMax * n * mult) / nMax
			
			fn getFirstItem bitArr item:0 =
			(
			for i in bitArr while NOT item > 0 do item = i
			item
			)
			
			fn getRowCount verts vertSel =
			if vertSel.count == 1 then (verts.count / 2 + 1) / 2
			else if (local index = findItem verts vertSel[2]) == verts.count / 2 + 1 then index - 2
			else if index < verts.count / 2 then index - 1
			else index - verts.count / 2 - 1
			
			fn getSortedBorder obj vertSel edges edgePair =
			(
			local border = #()
			local prevVert = vertSel[1]
			local prevEdge = if (polySwitch.getEdgeVerts obj edgePair[1])[1] == prevVert then edgePair[2] else edgePair[1]
			edges[prevEdge] = false
			
			while edges.numberSet > 0 do
			(
			append border prevVert
			prevVert = getFirstItem (polySwitch.getVertsUsingEdge obj prevEdge - #{prevVert})
			prevEdge = getFirstItem (edges * polySwitch.getEdgesUsingVert obj prevVert)
			edges[prevEdge] = false
			)
			
			append border prevVert
			)
			
			fn makeQuadStrip obj pts1 pts2 count closed:false =
			(
			if closed do count -= 1
			for offset = 1 to count do
			polySwitch.createPolygon obj #(pts1[offset], pts1[offset + 1], pts2[offset + 1], pts2[offset])
			
			if closed do polySwitch.createPolygon obj #(pts1[count + 1], pts1[1], pts2[1], pts2[count + 1])
			)
			
			fn makeQuadFill obj rowFirst columnFirst rowLast columnLast =
			(
			local corner1 = polySwitch.getVert obj rowFirst[1]
			local corner2 = polySwitch.getVert obj columnFirst[1]
			local corner3 = polySwitch.getVert obj rowLast[1]
			local corner4 = polySwitch.getVert obj columnLast[1]
			
			local columns = rowFirst.count
			local rows = columnFirst.count
			local startIndex = polySwitch.getNumVerts obj
			local prevColumn = #(rowFirst[1]) + (for i = rows to 1 by -1 collect columnLast[i])
			
			for column = 2 to columns do
			(
			for row = 2 to rows do
			(
				local p1 = polySwitch.getVert obj rowFirst[column]
				local p2 = polySwitch.getVert obj columnFirst[row]
				local p3 = polySwitch.getVert obj rowLast[columns + 2 - column]
				local p4 = polySwitch.getVert obj columnLast[rows + 2 - row]
			
				polySwitch.createVert obj (getNthVal (row - 1) rows p1 p3 + \
										   getNthVal (column - 1) columns p4 p2 - \
										   getNthVal (row - 1) rows \
													 (getNthVal (column - 1) columns corner1 corner2) \
													 (getNthVal (column - 1) columns corner4 corner3))
			)
			
			local nextColumn = #(rowFirst[column]) + (for i = startIndex + 1 to startIndex + rows - 1 collect i) + #(rowLast[columns + 2 - column])
			
			makeQuadStrip obj prevColumn nextColumn rows
			prevColumn = nextColumn
			startIndex += rows - 1
			)
			
			makeQuadStrip obj prevColumn (columnFirst + #(rowLast[1])) rows
			)
			
			fn makeBorderFill obj pts rowCount columnCount =
			(
			local vertCount = polySwitch.getNumVerts obj
			local count = pts.count
			
			local side1 = for i = 1 to rowCount collect pts[i]
			local side2 = for i = rowCount + 1 to rowCount + columnCount collect pts[i]
			local side3 = for i = rowCount + columnCount + 1 to 2 * rowCount + columnCount collect pts[i]
			local side4 = for i = 2 * rowCount + columnCount + 1 to count collect pts[i]
			
			makeQuadFill obj side1 side2 side3 side4
			polySwitch.setVertSelection obj (for vert = vertCount + 1 to polySwitch.getNumVerts obj collect vert)
			)
			
			on isEnabled return isValid()
			on isVisible return isValid()
			
			on execute do with undo "Border Fill" on
			(
			local obj = modPanel.getCurrentObject()
			polySwitch = if isKindOf polyModOp structDef AND isKindOf obj Edit_Poly then polyModOp else polyOp
			
			local vertSel = polySwitch.getVertSelection obj as array
			
			if vertSel.count < 1 do
			return messageBox "At least one vertex has to be selected."
			
			if vertSel.count > 2 do
			return messageBox "At most two vertices have to be selected."
			
			local vertEdges = (polySwitch.getOpenEdges obj * polySwitch.getEdgesUsingVert obj vertSel[1]) as array
			
			if vertEdges.count != 2 do
			return messageBox "Invalid vertex/edge combination."
			
			local edgeBorder = polySwitch.getBorderFromEdge obj vertEdges[1]
			
			if edgeBorder.numberSet < 4 do
			return messageBox "At least two edges have to be selected."
			
			if NOT isEven edgeBorder.numberSet do
			return messageBox "The number of selected edges must be even."
			
			if vertSel.count == 2 AND NOT (polySwitch.getVertsUsingEdge obj edgeBorder)[vertSel[2]] do
			return messageBox "Both vertices must share the same border."
			
			local borderLoop = getSortedBorder obj vertSel edgeBorder vertEdges
			local rowCount = getRowCount borderLoop vertSel 
			local columnCount = (borderLoop.count - 2 * rowCount) / 2
			
			if rowCount < 0 do
			(
			insertItem borderLoop[borderLoop.count] (deleteItem borderLoop borderLoop.count) 1
			rowCount = getRowCount borderLoop #(borderLoop[1], borderLoop[2])
			columnCount = (borderLoop.count - 2 * rowCount) / 2
			)
			
			makeBorderFill obj borderLoop rowCount columnCount
			notifyDependents obj partIDmsg:#obj 
			)
			)
			
			*/ )
			on btn108 pressed do  -- textool
			(/*
				macroScript OpenTexelDensityTool
			category:"Custom"
			internalCategory:"Custom" 
			tooltip:"Texel Density Tool"
			ButtonText:"TD" 
			autoUndoEnabled:false
			Icon:#("UVWUnwrapTools2",1)
			(
			--A function which is used to save defaults to a file
			fn SaveToFile theTexLine =
			(
			local ScriptsFolder = pathconfig.getdir #userscripts		
			local DefaultsFolder = pathconfig.appendPath ScriptsFolder "\\TexelDensityTool"
			local DefaultsFilePath = pathconfig.appendPath DefaultsFolder "\\defaults.ini"
				
			local WarningString = "--This is a default.ini file for Texel Density Tool\n--DO NOT EDIT THIS FILE MANUALLY\n\n"
			
			-- If file doesn't exist
			if not doesFileExist DefaultsFilePath then
			(
			--Create a directory
			makeDir DefaultsFolder			
			--Create a file
			local File = createFile DefaultsFilePath
			--OutPut to log
			format "% has been created\n" DefaultsFilePath
			
			--OutPut theTexLine to a file
			format "%%" WarningString theTexLine to: File 
			close File
			
			--OutPut to log
			format "Defaults for Texel Density Tool has been saved sucessfully in %\n" DefaultsFilePath
			)
			else
			(
			--Open an existing file for rewrite (deletes file contents if it exists)
			local File = openFile DefaultsFilePath mode:"w" 
			
			--OutPut theTexLine to a file
			format "%%" WarningString theTexLine to: File 
			close File
			
			--OutPut to log
			format "Defaults for Texel Density Tool has been saved sucessfully in %\n" DefaultsFilePath
			)
			
			) --end of fuction
			
			--Function that scales selected UVs by a Multiplier around specific Pivot in a selected Direction e.g.: UVScaleByPivot 2 "UV" "TopLeft"
			fn UVScaleByPivot ScaleMultiplier ScaleDirection PivotMode =
			(
			local uvw_mod = modpanel.getcurrentobject()
			
			local  pm = case PivotMode of
			(
				"Center":1
				"Top":7
				"Bottom":3
				"Left":9
				"Right":5
				
				"TopLeft":8
				"Top-Left":8
				"LeftTop":8
				"Left-Top":8
			
				"TopRight":6
				"Top-Right":6
				"RightTop":6
				"Right-Top":6	
			
				"BottomLeft":2
				"Bottom-Left":2
				"LeftBottom":2
				"Left-Bottom":2
			
				"BottomRight":4
				"Bottom-Right":4
				"RightBottom":4
				"Right-Bottom":4
				
			)		
			
			local sd = case ScaleDirection of
			(
			"U":point2 ScaleMultiplier 1 
			"V":point2 1 ScaleMultiplier
			"UV":point2 ScaleMultiplier ScaleMultiplier
			)
			
			--Offset pivot for the shape
			uvw_mod.snapPivot pm 
			--Calculate world UV position for pivot
			local PivotPosition = (uvw_mod.getPivotOffset() + uvw_mod.getSelCenter())
			
			--Scale UV Shells		
			uvw_mod.scaleSelectedXY sd.x sd.y PivotPosition
			
			
			) --end of function
			
			--Function that return value from a Position in sequence of values. e.g. in a line "<5> <7>" and Pos = 2 it will return 7
			fn LoadValueFromFile ValuePosition =
			(
			local ScriptsFolder = pathconfig.getdir #userscripts		
			local DefaultsFolder = pathconfig.appendPath ScriptsFolder "\\TexelDensityTool"
			local DefaultsFilePath = pathconfig.appendPath DefaultsFolder "\\defaults.ini"			
			
			local FilePosition
			local ReturnValue = ""
			
			-- If file exist
			if doesFileExist DefaultsFilePath then
			(
			--Local counter for iterations
			local I = 1
			--Open File for read-only
			local File = openFile DefaultsFilePath mode:"r" 
			
			--Search for "<" symbol
			if (skipToString File "<") == undefined do
			(	
				seek File 0 --Go to the beginning of the file			
				close File
				return undefined
			)		
			
			--while not end of file
			while (not eof File) do
			(									
				--Read character to memory
				local c = readChar File			
				
				--If Postion is found
				if ValuePosition == I then 
				(
					--While c is not ">" collect to ReturnValue and take a next character and then - exit
					While (not c == ">") and (not eof File) do	
					(
						ReturnValue += c 	
						c = readChar File
					)					
					exit			
				)			
				else --skip to next
				(
						--Next I
						I += 1
						--Skip to "<" symbol
						While (not c == "<") and (not eof File) do c = readChar File 
				)
			)					
			)
			else
			return undefined
			
			seek File 0 --Go to the beginning of the file			
			close File
			return ReturnValue
			) --end of fuction
			
			--Function to calculate how many "meters" in system units
			fn GetMetersFromGU = 
			(
			local meters = case units.systemType of
			(
			#Inches: 0.0254
			#Feet: 0.3048
			#Miles: 1609.0
			#Millimeters: 0.001
			#Centimeters: 0.01
			#Meters: 1.0
			#Kilometers: 1000.0
			)
			return meters*units.SystemScale --return value
			) --end of fuction
			
			--Let's create a function to acknowledge Texel Density
			fn GetTexelDensity theMapSize =
			(
			--Check the Modifier Class whether it is unwrap_uvw or not
			if classof (unwrapmod = modpanel.getcurrentobject()) == unwrap_uvw do
			(
			--Make an array of selected Faces
			if (faces = unwrapmod.getselectedfaces()).count > 0 do
			(
				-- Get some information about the selection
				unwrapmod.getarea faces &mX &mY &mWidth &mHeight &mAreaUVW &mAreaGeom
			
				-- Calculate the total texture area
				textureArea = theMapSize^2
			
				-- Calculate the used area
				usedAreaPixels = mAreaUVW * textureArea
			
				-- Calculate the texel density
				texelDensity = sqrt (usedAreaPixels/mAreaGeom)
				-- break()
			)
			)
			texelDensity --return value
			) --end of fuction
			
			--Try to destroy previous rollout
			try(destroyDialog rol_UVTexelDensity)catch()
			
			--Creating new Rollout
			rollout rol_UVTexelDensity "Texel Density Tool" 
			(
			--defining local variables
			local theTexDen
			local theTexDenCluster
			local theMapSize = 0.0	
			local theTextureMapArea,theGeomArea,theUsedAreaPixels,theDefinedRatio
			local obj_ResolutionsArray = #(" 8192x8192", " 4096x4096", " 2048x2048", " 1024x1024", " 512x512", " 256x256", " 128x128")
			local thePivotPosition = "Top"
			local chkbtnBasePos = [14,100]
			local UnwrapError = "Please select an object with Unwrap UVW modifier applied to it."
			local ScalePannelState = false
			
			fn GetResolution ResolutionString = 
			(
			local theResolution = case ResolutionString of
			(
				" 8192x8192": 8192
				" 4096x4096": 4096
				" 2048x2048": 2048
				" 1024x1024": 1024
				" 512x512": 512
				" 256x256": 256
				" 128x128": 128
			)
			return theResolution
			)
			
			--------------------------------------------------------------------------------------------------------------------------------------------------------
			--Interface	
			--Map Dimension and Texel Density
			spinner spnTexDens range:[0,8192,512] Pos:[120,19] width:55 height:16 type:#integer scale: 128 tooltip: "Texel density"
			
			dropdownlist drpdnMapSize items:obj_ResolutionsArray Pos:[120,43] width:106 selection: 4 Tooltip: "Target map resolution"
			--spinner spnMapSize "Map Size:" range:[0,8192,1024] Pos:[75,70] width:150 height:16 type:#integer scale:128	tooltip: "Map Size"
			
			--Labels
			label lblTDText "Texel\nDensity\n(Px/m)" Pos:[15,17] width:50 height:50
			label lblMSText "Map Size:" Pos:[72,46] width:50 height:15 Tooltip: "Target map resolution"
			--Buttons 
			button btn_getTexelDensity "Get" Pos:[70,14] width:45 height:25 tooltip: "Gets texel density from a selected UV-Shells \n(Unwrap UVW modifier should be applied)"
			button btn_setTexelDensity "Set" Pos:[180,14] width:45 height:25 tooltip: "Sets texel density to a selected UV-Shells \n(Unwrap UVW modifier should be applied)"
			
			button btn_Separator_Down "v" tooltip:"Open Scale By Value Section" Pos: [0, 68] width:240 height:10 border:true
			button btn_Separator_UP "^" tooltip:"Close Scale By Value Section" Pos: [0, 148] width:240 height:10 border:true
			
			--Scale By Value
			label lbl_Scale "Scale by Value:" Pos: [72, 80] tooltip: "Scales Selected UV-Shells by a value \n(Unwrap UVW modifier should be applied)"
			spinner spn_Scale Pos:[72,100] range:[0,100,2] width:60 height:25 type:#float scale: 0.01 tooltip: "Scale Factor"
			
			checkbutton chkbtn_U "U" checked:true tooltip:"Scale Horizontally" Pos: [135,100] width:18 height:16
			checkbutton chkbtn_V "V" checked:true tooltip:"Scale Vertically" Pos: [155,100] width:18 height:16
			
			button btn_Scale "Scale by Value" Pos:[72,120] width:101 height:25 tooltip: "Scales Selected UV-Shells by a value \n(Unwrap UVW modifier should be applied)"
			
			
			button btn_Half "x0.5" Pos:[180,95] width:45 height:25 tooltip: "Scales selected UV-Shells by half \n(Unwrap UVW modifier should be applied)"
			button btn_Double "x2" Pos:[180,120] width:45 height:25 tooltip: "Doubles the scale of selected UV-Shells \n(Unwrap UVW modifier should be applied)"
			
			
			
			
			--Pivot Section
			label lblPivot "Pivot:" Pos: [chkbtnBasePos.x+3, chkbtnBasePos.y-20] tooltip: "Sets pivot for scaling of selected UV-Shells"
				
			checkbutton chkbtnTopLeft "" checked:false tooltip:"Sets pivot for scaling of selected UV-Shells to Top Left Corner" Pos: [chkbtnBasePos.x,chkbtnBasePos.y] width:12 height:12
			checkbutton chkbtnTop "" checked:true tooltip:"Sets pivot for scaling of selected UV-Shells to Selection Top" Pos: [chkbtnBasePos.x+17,chkbtnBasePos.y] width:12  height:12 
			checkbutton chkbtnTopRight "" checked:false tooltip:"Sets pivot for scaling of selected UV-Shells to Top Right Corner" Pos: [chkbtnBasePos.x+34,chkbtnBasePos.y] width:12 height:12
			
			checkbutton chkbtnLeft "" checked:false tooltip:"Sets pivot for scaling of selected UV-Shells to Selection Left" Pos:[chkbtnBasePos.x,chkbtnBasePos.y+17] width:12 height:12
			checkbutton chkbtnCenter "" checked:false tooltip:"Sets pivot for scaling of selected UV-Shells to Selection Center" Pos:[chkbtnBasePos.x+17,chkbtnBasePos.y+17] width:12 height:12
			checkbutton chkbtnRight "" checked:false tooltip:"Sets pivot for scaling of selected UV-Shells to Selection Right" Pos:[chkbtnBasePos.x+34,chkbtnBasePos.y+17]width:12 height:12
			
			checkbutton chkbtnBottomLeft "" checked:false tooltip:"Sets pivot for scaling of selected UV-Shells to Bottom Left Corner" Pos:[chkbtnBasePos.x,chkbtnBasePos.y+32] width:12 height:12
			checkbutton chkbtnBottom "" checked:false tooltip:"Sets pivot for scaling of selected UV-Shells to Selection Bottom" Pos:[chkbtnBasePos.x+17,chkbtnBasePos.y+32] width:12 height:12
			checkbutton chkbtnBottomRight "" checked:false tooltip:"Sets pivot for scaling of selected UV-Shells to Bottom Right Corner" Pos:[chkbtnBasePos.x+34,chkbtnBasePos.y+32] width:12 height:12
			
			----------------------------------------------------------------------------------------------------------------------------------------------------------
			
			--Update variables when values changes
			on spnTexDens changed val do theTexDen = val * (GetMetersFromGU())
			--on spnMapSize changed val do theMapSize = val	
			
			--function that unpress all the checkbuttons
			fn UnpressButtons = 
			(
				chkbtnTop.checked = false
				chkbtnTopRight.checked = false
				chkbtnTopLeft.checked = false
				
				chkbtnLeft.checked = false
				chkbtnCenter.checked = false
				chkbtnRight.checked = false
				
				chkbtnBottomLeft.checked = false
				chkbtnBottom.checked = false
				chkbtnBottomRight.checked = false
			)	--end of function
			
			--Function that presseses a corresponding check button
			fn PressCorrespondingBtn thePivotPosition =
			(
			UnpressButtons()
			case thePivotPosition of
			(
				
				"Center": chkbtnCenter.checked = true
				"Top": chkbtnTop.checked = true
				"Bottom": chkbtnBottom.checked = true
				"Left": chkbtnLeft.checked = true
				"Right": chkbtnRight.checked = true
				
				"TopLeft": chkbtnTopLeft.checked = true
				"Top-Left": chkbtnTopLeft.checked = true
				"LeftTop": chkbtnTopLeft.checked = true
				"Left-Top": chkbtnTopLeft.checked = true
			
				"TopRight": chkbtnTopRight.checked = true
				"Top-Right": chkbtnTopRight.checked = true
				"RightTop": chkbtnTopRight.checked = true
				"Right-Top": chkbtnTopRight.checked = true	
			
				"BottomLeft": chkbtnBottomLeft.checked = true
				"Bottom-Left": chkbtnBottomLeft.checked = true
				"LeftBottom": chkbtnBottomLeft.checked = true
				"Left-Bottom": chkbtnBottomLeft.checked = true
			
				"BottomRight": chkbtnBottomRight.checked = true
				"Bottom-Right": chkbtnBottomRight.checked = true
				"RightBottom": chkbtnBottomRight.checked = true
				"Right-Bottom": chkbtnBottomRight.checked = true
			)
			) --end of function
			
			--On Pivot selected
			on chkbtnTopLeft changed theState do
			(			
			thePivotPosition = "Top-Left"
			PressCorrespondingBtn (thePivotPosition)
			)
			
			on chkbtnTop changed theState do
			(			
			thePivotPosition = "Top"
			PressCorrespondingBtn (thePivotPosition)
			)
			
			on chkbtnTopRight changed theState do
			(
			thePivotPosition = "Top-Right"
			PressCorrespondingBtn (thePivotPosition)
			)
			
			on chkbtnLeft changed theState do
			(
			thePivotPosition = "Left"
			PressCorrespondingBtn (thePivotPosition)
			)
			
			on chkbtnCenter changed theState do
			(
			thePivotPosition = "Center"
			PressCorrespondingBtn (thePivotPosition)
			)
			
			on chkbtnRight changed theState do
			(
			thePivotPosition = "Right"
			PressCorrespondingBtn (thePivotPosition)
			)
			
			on chkbtnBottomLeft changed theState do
			(
			thePivotPosition = "Bottom-Left"
			PressCorrespondingBtn (thePivotPosition)
			)
			
			on chkbtnBottom changed theState do
			(
			thePivotPosition = "Bottom"
			PressCorrespondingBtn (thePivotPosition)
			)
			
			on chkbtnBottomRight changed theState do
			(
			thePivotPosition = "Bottom-Right"
			PressCorrespondingBtn (thePivotPosition)
			)
			--End of On Pivot selected
			
			----------------------------------------------------------------------------------------------------------------------------------
			
			------------------------------------------- ON ROL_UVTEXELDENSITY OPEN --------------------------------------------
			
			----------------------------------------------------------------------------------------------------------------------------------
			
			--Initialize variables on start
			on rol_UVTexelDensity open do
			(
			if (LoadValueFromFile 0) != undefined do			
			(
				try
				(
					spnTexDens.value = (LoadValueFromFile 1) as integer
					drpdnMapSize.selection = (LoadValueFromFile 2) as integer
					spn_Scale.value = (LoadValueFromFile 5) as float
					chkbtn_U.checked = (LoadValueFromFile 6) as booleanClass
					chkbtn_V.checked = (LoadValueFromFile 7) as booleanClass
					thePivotPosition = (LoadValueFromFile 8)
					PressCorrespondingBtn (thePivotPosition)
				)
				catch ()
				)				
			) --End initialize
			
			--button Scale By Value
			on btn_Scale pressed do
			(
			if modpanel.getcurrentobject() != undefined and classof (modpanel.getcurrentobject()) == Unwrap_UVW then
			(		
				if chkbtn_U.checked and not chkbtn_V.checked then
				(
					UVScaleByPivot spn_Scale.value "U" thePivotPosition
				)
				else if not chkbtn_U.checked and chkbtn_V.checked then
				(
					UVScaleByPivot spn_Scale.value "V" thePivotPosition
				)
				else if chkbtn_U.checked and chkbtn_V.checked do
				(
					UVScaleByPivot spn_Scale.value "UV" thePivotPosition	
				)		
			)
			else messagebox UnwrapError		
			)
			--end of button Scale By Value
			
			--button Half
			on btn_Half pressed do
			(
			if modpanel.getcurrentobject() != undefined and classof (modpanel.getcurrentobject()) == Unwrap_UVW then
			(
				if chkbtn_U.checked and not chkbtn_V.checked then
				(
					UVScaleByPivot 0.5 "U" thePivotPosition
				)
				else if not chkbtn_U.checked and chkbtn_V.checked then
				(
					UVScaleByPivot 0.5 "V" thePivotPosition
				)
				else if chkbtn_U.checked and chkbtn_V.checked do
				(
					UVScaleByPivot 0.5 "UV" thePivotPosition	
				)		
			)
			else messagebox UnwrapError		
			)
			--end of button Scale By Value
			
			--button Double
			on btn_Double pressed do
			(
			if modpanel.getcurrentobject() != undefined and classof (modpanel.getcurrentobject()) == Unwrap_UVW then
			(
				if chkbtn_U.checked and not chkbtn_V.checked then
				(
					UVScaleByPivot 2 "U" thePivotPosition
				)
				else if not chkbtn_U.checked and chkbtn_V.checked then
				(
					UVScaleByPivot 2 "V" thePivotPosition
				)
				else if chkbtn_U.checked and chkbtn_V.checked do
				(
					UVScaleByPivot 2 "UV" thePivotPosition	
				)		
			)
			else messagebox UnwrapError		
			)
			--end of button Scale By Value
			
			--button get texel density
			on btn_getTexelDensity pressed do
			(
			theMapSize = (GetResolution (drpdnMapSize.selected))	
				
			if modpanel.getcurrentobject() != undefined and classof (modpanel.getcurrentobject()) == Unwrap_UVW then
			(
				spnTexDens.value =  (GetTexelDensity theMapSize)/(GetMetersFromGU())				
				theTexDen = spnTexDens.value * (GetMetersFromGU())
			)
			else messagebox UnwrapError		
			)
			--end of get texel density script
			
			
			--button Set
			on btn_setTexelDensity pressed do
			(
			theTexDen = spnTexDens.value * (GetMetersFromGU())	
			theMapSize = (GetResolution (drpdnMapSize.selected))	
			undo "Set Texel Density" on
			(				
				if theTexDen >0 then
				(
					if modpanel.getcurrentobject() != undefined and classof (modpanel.getcurrentobject()) == Unwrap_UVW then
					(
						----it will rescale the cluster to equalize the texel density
						actionMan.executeAction 2077580866 "40207"
			
						-- In this short script 'c' is defining the cluster
						texelDensityCluster = GetTexelDensity theMapSize
						format "Texel Density Cluster: %\n" texelDensityCluster
			
						--it will acknowledge the texel density of cluster so we can define the ratio
						--getting the ratio between single face and cluster
						theDefinedRatio=(theTexDen/texelDensityCluster)
						theUnwrapmod = modpanel.getcurrentobject()
						theUnwrapmod.scaleSelectedCenter theDefinedRatio 0
					) else messagebox UnwrapError
				)
					else messagebox "Please set Texel Density correctly."
				--end of Normalization
			)
			)
			----end of button Set
			
			on btn_Separator_Down pressed do
			(		
			
			if ScalePannelState == false then rol_UVTexelDensity.height = 160
			else rol_UVTexelDensity.height = 80
			
			ScalePannelState = not ScalePannelState			
			btn_Separator_Down.visible = not btn_Separator_Down.visible			
			)
			
			on btn_Separator_UP pressed do
			(		
			
			if ScalePannelState == false then rol_UVTexelDensity.height = 160
			else rol_UVTexelDensity.height = 80
			
			ScalePannelState = not ScalePannelState			
			btn_Separator_Down.visible = not btn_Separator_Down.visible			
			)
			
			on rol_UVTexelDensity close do 
			(
			local theDialogPos = GetDialogPos rol_UVTexelDensity
			
			theTextToSave = "<" + spnTexDens.value as string + "><" + drpdnMapSize.selection as string + "><" +  theDialogPos.x as string + "><" + theDialogPos.y as string + "><" + spn_Scale.value as string + ">"
			theTextToSave += "<" + chkbtn_U.checked as string + "><" + chkbtn_V.checked as string + ">"
			theTextToSave += "<" + thePivotPosition + ">"
			SaveToFile theTextToSave
			)
			
			)
			--end of full script
			
			
			if (LoadValueFromFile 0) != undefined then	
			(
			createDialog rol_UVTexelDensity width:240 height:80 Pos: [(LoadValueFromFile 3) as integer, (LoadValueFromFile 4) as integer]  style:#(#style_toolwindow, #style_sysmenu) 			
			)
			else	createDialog rol_UVTexelDensity width:240 height:80 Pos:[1300,230]  style:#(#style_toolwindow, #style_sysmenu) 	
			
			--end of rollout
			)
			
			
			*/ )
			on btn109 pressed do  -- normal thief
			(/*
			--NoorsNormalThief 1.1
			--by JB "Noors" Sarrazin
			--Transfer normals from a source object to a target object vertex normals
			--Works with any type of geometry
			--Adds an Edit Normals modifier
			
			--v1.1.1 2019-01-18
			--fixed : reset Xform source copy, so projection acts correctly when source object has transforms.
			
			--v1.1 2019-01-02 :
			--+ transfer normals only on selected faces. If no face selected, transfer on all faces
			--+ get normal from closest point instead of closest vert
			--+ removed windows messages preventing viewport to refresh in case of script crash
			--+ tweaked UI
			--+ clean code
			
			--v1 2014-08-21 : initial release
			
			-- Based on : 
			--SlideNormalThief By Slide Ltd 2010-06-26 (contact@slidelondon.com)
			--Normal Thief 1.0 By Mauricio B. G. (mbg@southlogic.com)
			
			macroScript NoorsNormalThief
			category:"Noors"
			buttontext:"NNT"
			toolTip:"NoorsNormalThief"
			
			(
			
			fn TransferNormals sObj tObj = 
			(
			start = timestamp()
			--get selected faces using copy instead of snapshot to keep poly :[
			selFaces = #{}
			disableRefMsgs()
			tObjCopy = copy tObj
			if (classof tObjCopy != editable_poly) and (classof tObjCopy != editable_mesh) do converttopoly tObjCopy
			selFaces = getFaceSelection tObjCopy
			--if no faces selected, select all
			if selFaces.numberset == 0 do selFaces = #{1..tObjCopy.numfaces}	
			delete tObjCopy
			enableRefMsgs()
			
			--snapshot/xform the source object so we don't mess with it
			sMesh = snapshotasmesh sObj
			sObjSnap = editable_mesh()
			sObjSnap.mesh = sMesh
			
			mod_tObj = Edit_Normals ()
			mod_tObj.displayLength = 1
			
			mod_sObjSnap = Edit_Normals ()
			mod_sObjSnap.displayLength = 0
			
			addmodifier tObj mod_tObj
			addmodifier sObjSnap mod_sObjSnap
			
			--cache
			_getNormalID = mod_sObjSnap.GetNormalID
			_getNormal = mod_sObjSnap.GetNormal
			
			_getFaceDegree = mod_tObj.GetFaceDegree
			_getVertexID = mod_tObj.GetVertexID
			_getVertex = mod_tObj.GetVertex
			_getNormalIDt = mod_tObj.getNormalID
			_ConvertVertexSelection = mod_tObj.ConvertVertexSelection
			_setSelection = mod_tObj.SetSelection
			_makeExplicit = mod_tObj.MakeExplicit
			_setNormal = mod_tObj.Setnormal
			
			nID_Arr = #()
			nVal_Arr = #()
			hitFaceBary_Arr = #()
			faceID_Arr = #()
			done = #()
			
			mpi = MeshProjIntersect()
			mpi.setNode sObjSnap
			mpi.build()
			
			--! editNormals has to be the current selection, with modify panel on !
			select tObj --should be already selected but just in case
			tObjTransform = tObj.transform
			
			max modify mode
			
			--for each selected face...
			for f in selFaces do
			(
			corners = _getFaceDegree f 
			--for each face corner...
			for c=1 to corners do
			(
			--get vertex ID
			v = _getVertexID f c
			if finditem done v == 0 do
			(
				try
				(
					--get vert closest face barycenter in source mesh
					--get vert normal ID
					pos = (_getVertex v)*tObjTransform --world pos
					mpi.closestFace pos doubleSided:true
					hitFace = mpi.GetHitFace()+1 --zero based
					bary = mpi.GetHitBary()
					nID = _getNormalIDt f c
					--? should we break the id if only 1 smoothing group ?
					append hitFaceBary_Arr #(hitFace,bary)
					append nID_Arr  nID
				)
				catch (format "Error on vert:%\n" v)
				sharedNorm = #{}
				_ConvertVertexSelection #{v} sharedNorm
				--if the vertex has only 1 normal, we're done with it
				--? could be more optimized ?
				if sharedNorm.numberset == 1 do append done v
			)
			)
			)
			
			--get normal from source faces barycenters
			select sObjSnap
			--for each hitFace...
			for faceBary in hitFaceBary_Arr do
			(
			f = faceBary[1]
			bary = faceBary[2]
			--get its vertex normals
			n1 = _getNormal (_getNormalID f 1)
			n2 = _getNormal (_getNormalID f 2)
			n3 = _getNormal (_getNormalID f 3)
			--get barycenter normal
			n= (bary.x*n1)+(bary.y*n2)+(bary.z*n3)
			append nVal_Arr n
			)
			
			--set normals on target object
			select tObj
			subobjectLevel = 1
			disableRefMsgs()
			for i=1 to nID_Arr.count do
			(
			nID = nID_Arr[i]
			n = nVal_Arr[i]
			_setSelection #{nID}
			_MakeExplicit()
			_setNormal nID n
			)
			enableRefMsgs()
			
			--clean
			mpi.Free()
			delete sObjSnap
			gc light:true
			
			select tObj
			format "Normals transfer took % seconds\n" ((timestamp()-start)/1000.0)
			)
			
			--UI
			if NoorsNormalThief !=undefined do destroyDialog NoorsNormalThief
			rollout NoorsNormalThief " NoorsNormalThief 1.1" width:146
			(
			group "1.Steal normals from"
			(
			pickbutton pick_source "Source Object" width:120 align:#left
			)
			
			group "2.Select Target Obj/Faces"
			(
			)
			
			group "3.Steal"
			(
			button bt_steal "Steal !" width:120 align:#left
			)
			
			on pick_source picked obj do
			(
			if obj != undefined do pick_source.text = obj.name
			)
			
			on bt_steal pressed  do
			(	
			source = pick_source.object 
			target = (selection as array)[1]
			
			if (source != undefined) and (target != undefined) then 
			(
			if (superclassof source == geometryclass) and (superclassof target == geometryclass) then
			(
				format "Source: %\n" source
				format "Target: %\n" target
				TransferNormals source target
			)
			else(messageBox "Souce or Target are not valid geometry objects." title:"Oops !" )
			)
			else(messageBox "Please set a Source Object and select a Target Object ." title:"Oops !" )
			)
			)
			createDialog NoorsNormalThief style:#(#style_toolwindow, #style_sysmenu)
			)
			
			
			*/ )
			on MeshHide pressed do
			(
			
			max select invert
			
			$.EditablePoly.Hide #Face
			
			
			
			)
			on MeshUnhide pressed do
			(
			
			$.EditablePoly.unhideAll #Face
			
			)
			on btn157 pressed do
			(
				i = $.boxmode 
				if i == false then
				$.boxmode = on	
				if i == true then
				$.boxmode = off		
			)
			on btn_b pressed do
			(
				Box length:50 width:50 height:50 pos:[0,0,0] isSelected:on
			
			)
			on btn377 pressed do
			(
			$.mat = null			
			)
			on btn156 pressed do
			($.material.specularLevel = 0
				)
			on chk4 changed var do --const_edge
			(
			
			i = $.constrainType
			
			if i == 0 then
			
			$.constrainType = 1
			
			else
			
			$.constrainType = 0
			
			)
			on chk7 changed var do --shift_select
			(
			
			macros.run "Ribbon - Modeling" "PolyShiftUseSelectedToggle"
			
			)
			on p000 pressed do
			(
				$.pivot = [0,0,0]
			)
			on chk6 changed var do --varAxis = local
			(
			
			chk8.checked = false
			
			chk9.checked = false
			
			toolMode.coordsys #view
			
			)
			on chk8 changed var do --varAxis = local
			(
			
			chk6.checked = false
			
			chk9.checked = false
			
			toolMode.coordsys #local 
			
			
			
			)
			on chk9 changed var do  --varAxis = screen
			(
			
			chk6.checked = false
			
			chk8.checked = false
			
			toolMode.coordsys #screen
			
			)
			on btn174 pressed do
			(
			
			$.EditablePoly.setSmoothingGroups 1 1 1
			
			)
			on btn388 pressed do
			(
			macros.run "Modifiers" "Normalmodifier"
			$.modifiers[#Normal].flip = on
			macros.run "Modifier Stack" "Convert_to_Poly"
			)
			on chk5 changed var do --edge_dist
			(
			
			i = $.ssUseEdgeDist
			
			if i == true do
			
			$.ssUseEdgeDist = off
			
			$.ssEdgeDist = 30
			
			if i == false do
			
			$.ssUseEdgeDist = on
			
			$.ssEdgeDist = 30
			
			)
			on SSFalloff changed val do
			(		
			
			$.falloff = (SSFalloff.value)				
			
			
			)
			on btn_cy pressed do
			(
				Cylinder radius:50 height:30 pos:[0,0,0] isSelected:on
			
			)
			on btn_line pressed do
			(
				StartObjectCreation Line
			
			)
		)
			
		createDialog MS pos:(point2 300 220)
	)
)
