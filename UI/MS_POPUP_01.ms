macroScript MS_POPUP
	category:"0_MS"
	toolTip:"MS_POPUP"

(
	global MS_UI
	try (destroydialog MS) catch()

	rollout MS "MS_POPUP" width:200 height:623
	(
		slider 'sld1' "visibility" pos:[20,327] width:95 height:44 range:[0,1,1] type:#float scale:0.01 align:#left
		label 'visVal' "1" pos:[74,327] width:37 height:13 align:#left
		spinner 'spn2' "" pos:[110,17] width:55 height:16 range:[1,180,20] scale:0.1 align:#left
		slider 'sld2' "" pos:[13,8] width:95 height:25 range:[0,180,0] scale:2 align:#left
		button 'TubSmt_Pro' "trubo smt pro" pos:[104,49] width:80 height:16 align:#left
		button 'skinaddbone' "Skin+bone" pos:[14,68] width:80 height:16 align:#left
		button 'skinexport' "SkinExport" pos:[104,68] width:80 height:16 align:#left
		button 'x0sym' "x0 sym" pos:[41,157] width:53 height:20 align:#left
		button 'edsym' "edge sym" pos:[98,157] width:53 height:20 align:#left
		button 'stk_off' "stack off" pos:[14,49] width:80 height:16 align:#left
		button 'texnm' "tex nm" pos:[128,185] width:58 height:16 align:#left



		button 'btn_s' "sphere" pos:[128,114] width:58 height:16 align:#left
		button 'btn_t' "q.sphere " pos:[128,131] width:58 height:16 align:#left
		button 'btn8' "m.gray" pos:[11,185] width:58 height:16 align:#left
		button 'Freeze_tex' "freeze on tex" pos:[108,262] width:80 height:16 align:#left
		checkbox 'uiChkExportSelected' "Selected" pos:[133,446] width:65 height:15 checked:true align:#left
		edittext 'uiEdtExportPath' "" pos:[-1,410] width:197 height:32 align:#left
		button 'uiBtnExportAnimQuick' "Quick Export" pos:[5,460] width:80 height:21 across:3 align:#left
		button 'uiBtnExportAnim' "Export" pos:[85,460] width:48 height:21 align:#left
		button 'uiBtnExportAnimAs' "Export As" pos:[133,460] width:63 height:21 align:#left
		button 'exportdesktop' "export desktop" pos:[5,482] width:190 height:21 across:3 align:#left
		button 'btn83' "rotate 0" pos:[10,246] width:58 height:16 align:#left
    ----FILE
		GroupBox 'grp7' "" pos:[3,504] width:194 height:116 align:#left
		button 'btn42' "open" pos:[105,599] width:48 height:16 align:#left
		button 'btn70' "+" pos:[6,516] width:98 height:98 align:#left
		button 'btn71' "merge" pos:[105,532] width:48 height:16 align:#left
		button 'btn72' "save as" pos:[105,565] width:48 height:16 align:#left
		button 'btn73' "exp sel" pos:[105,583] width:48 height:16 align:#left
		button 'btn74' "import" pos:[105,516] width:48 height:16 align:#left
		button 'btn40' "save sel" pos:[105,549] width:48 height:16 align:#left
		button 'btn_P' "plane" pos:[12,114] width:58 height:16 align:#left
		button 'MeshHide' "MeshHideUnSel" pos:[14,87] width:80 height:16 align:#left
		button 'MeshUnhide' "MeshUnhide" pos:[104,87] width:80 height:16 align:#left    
    
    
    
    
    
    
    
    
	
		button 're_load' "reload" pos:[85,444] width:48 height:15 align:#left
   
		button 'disp_box' "displaybox" pos:[108,278] width:80 height:16 align:#left
		button 'btn_b' "box" pos:[70,114] width:58 height:16 align:#left
		button 'btn377' "m.null" pos:[69,203] width:58 height:16 align:#left
		button 'btn156' "spec.0" pos:[69,185] width:58 height:16 align:#left


		button 'p000' "pivot 0" pos:[10,262] width:58 height:16 align:#left
	


		button 'btn174' "1" pos:[168,16] width:17 height:19 align:#left
		button 'btn388' "normal flip" pos:[108,246] width:80 height:16 align:#left
		spinner 'SSFalloff' "Fall" pos:[130,342] width:45 height:16 align:#left
		button 'btn_cy' "cylinder" pos:[12,131] width:58 height:16 align:#left
		button 'btn_line' "line" pos:[70,131] width:58 height:16 align:#left

		button 'edist' "edge dist" pos:[129,322] width:59 height:16 align:#left

		button 'lca' "Local" pos:[68,262] width:40 height:16 align:#left
		button 'scr' "Screen" pos:[68,278] width:40 height:16 align:#left
		button 'viw' "View" pos:[68,246] width:40 height:16 align:#left
	
		GroupBox 'grp12' "" pos:[9,105] width:180 height:49 align:#left
		GroupBox 'grp14' "" pos:[9,176] width:180 height:66 align:#left
	
		button 'matran' "m.random" pos:[11,202] width:58 height:16 align:#left
		GroupBox 'grp133' "" pos:[6,-4] width:185 height:49 align:#left
		spinner 'SSPin' "Pin" pos:[131,360] width:45 height:16 range:[0,1,0] scale:0.1 align:#left
		button 'btn118' "F7:SceneExp" pos:[27,383] width:70 height:23 align:#left
		button 'btn119' "F8:LayerExp" pos:[98,383] width:70 height:23 align:#left
	
	
		button 'uv256' "256" pos:[9,294] width:35 height:16 align:#left
		button 'uv512' "512" pos:[45,294] width:35 height:16 align:#left
		button 'uv1k' "1K" pos:[81,294] width:35 height:16 align:#left
		button 'uv2k' "2K" pos:[117,294] width:35 height:16 align:#left
		button 'uv4k' "4K" pos:[153,294] width:35 height:16 align:#left
		button 'ARV' "Arnold" pos:[153,582] width:42 height:32 align:#left
		GroupBox 'grp19' "" pos:[125,312] width:68 height:67 align:#left
		GroupBox 'grp20' "" pos:[11,312] width:108 height:67 align:#left
		button 'ScL' "Script Listener" pos:[153,549] width:42 height:32 align:#left
		button 'ScE' "Script Editor" pos:[153,516] width:42 height:32 align:#left
		button 'mat_side' "twoSided" pos:[11,221] width:58 height:16 align:#left
	
	
		button 'BFace' "B.F.culling" pos:[69,221] width:58 height:16 align:#left
	
		button 'btn56' "V.color" pos:[128,221] width:58 height:16 align:#left
		button 'mat_wire' "m.wire" pos:[128,203] width:58 height:16 align:#left
		button 'FP' "FileProperties" pos:[5,444] width:80 height:15 align:#left
-----------------------------------FN


fn SelectionChanged =
(
    if selection.count  == 1 and getVisController $ != undefined then         (  sld1.value =   $.visibility.controller.value    ;    visVal.text = (($.visibility.controller.value)as string) )    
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


-----------------------------------FN

	
	
	
	
	
	
	
	
	
	




--------------------------------------

	
	

		on sld1 changed val do
		(
			sel = selection as array 
			for obj in sel do 
				if selection.count != 0 do  with redraw off (obj.visibility = Bezier_Float() ;obj.visibility.controller.value = val ;visVal.text = ((obj.visibility.controller.value)as string))
		
		
		)
		on sld1 rightClick do
		(
			sel = selection as array 
			for obj in sel do 
		    if selection.count != 0 do   with redraw off  (obj.visibility = Bezier_Float() ;obj.visibility.controller.value = 1 ) ; sld1.value = 1    ;visVal.text = "1"    
		)
		on spn2 changed val do
		(        
		    $.autoSmoothThreshold = (spn2.value)            
		    macros.run "Editable Polygon Object" "EPoly_Autosmooth"
		)
		on sld2 changed val do
		(   
			macros.run "Modifier Stack" "Convert_to_Poly"
			max modify mode
			macros.run "Modifier Stack" "SubObject_4"
			actionMan.executeAction 0 "40021"  -- Selection: Select All
			sel = selection as array 
			for obj in sel do 
				 obj.autoSmoothThreshold = (sld2.value)
		    macros.run "Editable Polygon Object" "EPoly_Autosmooth"
		)
		on TubSmt_Pro pressed do
		(
		modPanel.addModToSelection (TurboSmooth_Pro ()) ui:on
		-- $.modifiers[#TurboSmooth_Pro].iterations = 1
		-- $.modifiers[#TurboSmooth_Pro].creaseEdgeWeights = 0
		-- $.modifiers[#TurboSmooth_Pro].creaseVertexWeights = 0
		-- $.modifiers[#TurboSmooth_Pro].creaseSmmoothingGroups = 1
		-- $.modifiers[#TurboSmooth_Pro].creaseValue = 2
		-- $.modifiers[#TurboSmooth_Pro].isolineDisplay = 0
		)
		on x0sym pressed do
		(
			if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
				(
					subobjectLevel = 0
					selection.pivot.x = 0        
					selection.pivot.y = 0    
					modPanel.addModToSelection (symmetry ()) ui:on        
					$.modifiers[#Symmetry].threshold = 0.01
					$.modifiers[#Symmetry].PlanarX = on
					$.modifiers[#Symmetry].PlanarZ = off
					$.modifiers[#Symmetry].PlanarY = off
					$.modifiers[#Symmetry].PlanarFlipX = on
					$.modifiers[#Symmetry].weld = 0.1
				)
		
		)
		on edsym pressed do
		(
			if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
			(
				$.modifiers.enabled = false
				modPanel.addModToSelection (symmetry ()) ui:on        
				$.modifiers[#Symmetry].threshold = 0.01
				$.modifiers[#Symmetry].PlanarX = on
				$.modifiers[#Symmetry].PlanarZ = off
				$.modifiers[#Symmetry].PlanarY = off
				$.modifiers[#Symmetry].PlanarFlipX = on
				$.modifiers[#Symmetry].weld = 0.1
				$.modifiers.enabled = true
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
		on texnm pressed do
		(
		sel = selection as array
		for obj in sel do
			(	
				select obj
				objname = $.name
				myBmp = bitmaptexture filename:(objname + ".png")
				newmat = Standardmaterial()
				selection.material = newmat
				$.material.diffusemap = myBmp
				-- 	$.material.base_color_map = myBmp
				-- 	$.material.roughness = 1
				$.material.name = objname
			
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
		
		if uiEdtExportPath.text == "" do 
		(
		messagebox "Export As... "
		return ()
		
		)
		
		--         exportFile uiEdtExportPath.text #noPrompt using:exporterPlugin.classes[8] selectedOnly:uiChkExportSelected.state
		exportFile uiEdtExportPath.text #noPrompt selectedOnly:uiChkExportSelected.state
		
		)
		on uiBtnExportAnim pressed do
		(
		if uiEdtExportPath.text == "" do 
		(
		messagebox "Export As..."
		return ()
		)
		exportFile uiEdtExportPath.text using:exporterPlugin.classes[8] selectedOnly:uiChkExportSelected.state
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
			i = sysInfo.username
			sel = selection as array
			ii = $.name
		
			exportFile ("C:/Users/" + i +  "/Desktop/" + ii + ".obj") #noPrompt selectedOnly:true using:ObjExp
		--     exportFile ("C:\Users\prasw\Desktop\ " + maxfilename + ".obj") #noPrompt selectedOnly:true using:ObjExp
		-- 	exportFile ("C:\Users\MD - KDW\Desktop\ " + maxfilename + ".obj") #noPrompt selectedOnly:true using:ObjExp
		-- 	exportFile ("C:\Users\MD_01W\Desktop\ " + maxfilename + ".obj") #noPrompt selectedOnly:true using:ObjExp
		-- 	exportFile ("C:\Users\User\Desktop\ " + maxfilename + ".obj") #noPrompt selectedOnly:true using:ObjExp
		-- 	exportFile ("C:\Users\DW KIM\Desktop\ " + maxfilename + ".obj") #noPrompt selectedOnly:true using:ObjExp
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
		on MeshHide pressed do
		(
		
		max select invert
		$.EditablePoly.Hide #Face
			
		)
		on MeshUnhide pressed do
		(
		
		$.EditablePoly.unhideAll #Face
		
		)
		on re_load pressed do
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
		on btn_b pressed do
		(
		    Box length:50 width:50 height:50 pos:[0,0,0] isSelected:on
		
		)
		on btn377 pressed do
		(
		$.mat = null            
		)
		on btn156 pressed do
		(
			sel = selection as array --sel??? selection? array ? ??
			for obj in sel do --
				obj.material.specularLevel = 0
		)
		on p000 pressed do
		(
		    $.pivot = [0,0,0]
		)
		on btn174 pressed do
		(
		
		$.EditablePoly.setSmoothingGroups 1 1 1
		
		)
		on btn388 pressed do
		(
			if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
			(
				macros.run "Modifiers" "Normalmodifier"
				$.modifiers[#Normal].flip = on
				macros.run "Modifier Stack" "Convert_to_Poly"
			)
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
		on edist pressed do
		(
			 
		i = $.ssUseEdgeDist
		
		if i == true do
		
		$.ssUseEdgeDist = off
		
		$.ssEdgeDist = 60
		
		if i == false do
		
		$.ssUseEdgeDist = on
		
		$.ssEdgeDist = 60
		
			)
		on lca pressed do
		(
					
			toolMode.coordsys #local
			)
		on scr pressed do
		(
				
			toolMode.coordsys #screen
			)
		on viw pressed do
		(
				
			toolMode.coordsys #view
			)
		on matran pressed do
		(
		for obj in selection do (obj.wirecolor = color (random 0 255) (random 0 255) (random 0 255))	
		)
		on SSPin changed val do
		(        
		
		$.pinch = (SSPin.value)                
		
		
		)
		on btn118 pressed do
		(        
		    macros.run "Scene Explorer" "SESceneExplorer"
		    
		        )
		on btn119 pressed do
		(
		macros.run "Scene Explorer" "SELayerExplorer"
		    )
		on uv256 pressed do
		(
		    bakedObject = selection[1]
		    max modify mode
		    --    define Unwrap_UVW modifier
		    defUnwrapMod = Unwrap_UVW()
		    --    set map chanel to 1
		    defUnwrapMod.setMapChannel 1
		    --    add Unwrap_UVW modifier to baked object
		    addModifier bakedObject defUnwrapMod
		    --    define the size of UV template map
		    defUnwrapMod.renderuv_width = 256
		    defUnwrapMod.renderuv_height = 256
		    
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
		    
		    --    define the path where to store UV template map
		    uvSavePath = "C:/Users/" + i +  "/Desktop/" + bakedObject.name + ".png" 
		    --maxfilepath + "foo.png"
		    uvRenderPath = uvSavePath
		    --    render UV template
		    defUnwrapMod.renderUV uvRenderPath    
		    --    delete Unwrap_UVW modifier
		    deleteModifier bakedObject 1                
		)
		on uv512 pressed do
		(
		    bakedObject = selection[1]
		    max modify mode
		    --    define Unwrap_UVW modifier
		    defUnwrapMod = Unwrap_UVW()
		    --    set map chanel to 1
		    defUnwrapMod.setMapChannel 1
		    --    add Unwrap_UVW modifier to baked object
		    addModifier bakedObject defUnwrapMod
		    --    define the size of UV template map
		    defUnwrapMod.renderuv_width = 512
		    defUnwrapMod.renderuv_height = 512
		    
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
		    
		    --    define the path where to store UV template map
		    uvSavePath = "C:/Users/" + i +  "/Desktop/" + bakedObject.name + ".png"
		    uvRenderPath = uvSavePath
		    --    render UV template
		    defUnwrapMod.renderUV uvRenderPath    
		    --    delete Unwrap_UVW modifier
		    deleteModifier bakedObject 1                
		)
		on uv1k pressed do
		(
		    bakedObject = selection[1]
		    max modify mode
		    --    define Unwrap_UVW modifier
		    defUnwrapMod = Unwrap_UVW()
		    --    set map chanel to 1
		    defUnwrapMod.setMapChannel 1
		    --    add Unwrap_UVW modifier to baked object
		    addModifier bakedObject defUnwrapMod
		    --    define the size of UV template map
		    defUnwrapMod.renderuv_width = 1024
		    defUnwrapMod.renderuv_height = 1024
		    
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
		    
		    --    define the path where to store UV template map
		    uvSavePath = "C:/Users/" + i +  "/Desktop/" + bakedObject.name + ".png"
		    uvRenderPath = uvSavePath
		    --    render UV template
		    defUnwrapMod.renderUV uvRenderPath    
		    --    delete Unwrap_UVW modifier
		    deleteModifier bakedObject 1                
		)
		on uv2k pressed do
		(
		    bakedObject = selection[1]
		    max modify mode
		    --    define Unwrap_UVW modifier
		    defUnwrapMod = Unwrap_UVW()
		    --    set map chanel to 1
		    defUnwrapMod.setMapChannel 1
		    --    add Unwrap_UVW modifier to baked object
		    addModifier bakedObject defUnwrapMod
		    --    define the size of UV template map
		    defUnwrapMod.renderuv_width = 2048
		    defUnwrapMod.renderuv_height = 2048
		    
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
		    
		    --    define the path where to store UV template map
		    uvSavePath = "C:/Users/" + i +  "/Desktop/" + bakedObject.name + ".png"
		    uvRenderPath = uvSavePath
		    --    render UV template
		    defUnwrapMod.renderUV uvRenderPath    
		    --    delete Unwrap_UVW modifier
		    deleteModifier bakedObject 1                
		)
		on uv4k pressed do
		(
		    bakedObject = selection[1]
		    max modify mode
		    --    define Unwrap_UVW modifier
		    defUnwrapMod = Unwrap_UVW()
		    --    set map chanel to 1
		    defUnwrapMod.setMapChannel 1
		    --    add Unwrap_UVW modifier to baked object
		    addModifier bakedObject defUnwrapMod
		    --    define the size of UV template map
		    defUnwrapMod.renderuv_width = 4096
		    defUnwrapMod.renderuv_height = 4096
		    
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
		    
		    --    define the path where to store UV template map
		    uvSavePath = "C:/Users/" + i +  "/Desktop/" + bakedObject.name + ".png"
		    uvRenderPath = uvSavePath
		    --    render UV template
		    defUnwrapMod.renderUV uvRenderPath    
		    --    delete Unwrap_UVW modifier
		    deleteModifier bakedObject 1                
		)
		on ARV pressed do
		(        
		    actionMan.executeAction 695602995 "20"  -- Arnold: Arnold RenderView
		
		   
		        )
		on ScL pressed do
		(
		
		actionMan.executeAction 0 "40472"  -- MAX Script: MAXScript Listener
		
		)
		on ScE pressed do
		(
		
		actionMan.executeAction 0 "40839"  -- MAX Script: MAXScript Editor
		
		
			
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
		on BFace pressed do
		(
			sel = selection as array
			for obj in sel do
			(
				select obj
					if  $.backfacecull == true then
						 $.backfacecull = false
					else if  $.backfacecull == false then
						 $.backfacecull = true
				)
			select sel
			)
		on BFace rightClick do
		(
			sel = selection as array
			for obj in sel do
			(
				select obj
					if  $.backfacecull == true then
						 $.backfacecull = false
			)
			select sel
			)
		on btn56 pressed do
		(
			sel = selection as array
			for obj in sel do
			(
				select obj
				$.showVertexColors = true
				$.vertexColorsShaded = true
			)
			select sel
			)
		on btn56 rightClick do
		(
			sel = selection as array
			for obj in sel do
			(
				select obj
		        $.showVertexColors = false
				$.vertexColorsShaded = false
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
						select obj
					   $.material.wire == true
					)
				select sel
			)
		)
		on mat_wire rightClick do
		(
			if $.material == undefined then messagebox "Material Undefined " title:"Warning" beep:off else
		
			(
				sel = selection as array
					for obj in sel do
					(
						select obj
						 $.material.wire = false
					)
					select sel
			)
			)
		on FP pressed do
			(actionMan.executeAction 0 "40374")
	)
		
	createDialog MS pos:(point2 00 200)
)