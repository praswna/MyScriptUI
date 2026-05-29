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
rollout gui_rollout1 "MS" width:200 height:578
(
	slider 'sld1' "visibility" pos:[10,284] width:83 height:44 range:[0,1,1] type:#float scale:0.01 align:#left
	label 'visVal' "1" pos:[50,284] width:37 height:13 align:#left
	spinner 'spn2' "" pos:[110,10] width:55 height:16 range:[1,180,20] scale:0.1 align:#left
	slider 'sld2' "" pos:[13,4] width:95 height:25 range:[0,180,0] scale:2 align:#left
	button 'x0sym' "x0 sym" pos:[41,81] width:53 height:20 align:#left
	button 'edsym' "edge sym" pos:[98,81] width:53 height:20 align:#left
	button 'stk_off' "stack off" pos:[10,33] width:80 height:16 align:#left
	button 'texnm' "Tex.name" pos:[73,133] width:58 height:16 toolTip:"diffuse texture == obj name.png" align:#left
	button 'btn_s' "sphere" pos:[136,542] width:58 height:16 align:#left
	button 'btn_t' "q.sphere " pos:[136,558] width:58 height:16 align:#left
	button 'btn8' "M.gray" pos:[10,101] width:58 height:16 toolTip:"Material Gray (standard)" align:#left
	button 'Freeze_tex' "freeze on tex" pos:[9,232] width:80 height:16 align:#left
	button 'mne' "max name export" pos:[6,334] width:95 height:21 across:3 align:#left
----------------------------------------------------------------------
	
	button 'btn42' "open" pos:[104,460] width:48 height:16 align:#left
	button 'btn70' "+" pos:[6,378] width:99 height:99 align:#left
	button 'btn71' "merge" pos:[104,394] width:48 height:16 align:#left
	button 'btn72' "save as" pos:[104,427] width:48 height:16 align:#left
	button 'btn73' "exp sel" pos:[104,444] width:48 height:16 align:#left
	button 'btn74' "import" pos:[104,378] width:48 height:16 align:#left
	button 'btn40' "save sel" pos:[104,411] width:48 height:16 align:#left
	button 'btn_P' "plane" pos:[10,542] width:58 height:16 align:#left
	
----------------------------------------------------------------------

	button 'MeshHide' "MeshHideUnSel" pos:[10,49] width:80 height:16 align:#left
	button 'MeshUnhide' "MeshUnhide" pos:[11,65] width:80 height:16 align:#left    
    
    
    

----------------------------------------------------------------------
    
	button 'matone' "M.one" pos:[10,149] width:58 height:16 toolTip:"Material wire color random" align:#left
	button 'disp_box' "displaybox" pos:[9,248] width:80 height:16 align:#left
	button 'btn_b' "box" pos:[73,542] width:58 height:16 align:#left
	button 'btn377' "M.null" pos:[10,117] width:58 height:16 toolTip:"Material wire color only (No Material)" align:#left
	button 'btn156' "spec.0" pos:[73,101] width:58 height:16 toolTip:"Specular 0" align:#left
	button 'p000' "pivot 0" pos:[90,216] width:41 height:48 align:#left
	button 'btn174' "1" pos:[166,10] width:27 height:16 align:#left
	button 'btn388' "normal flip" pos:[9,216] width:80 height:16 align:#left
	spinner 'SSFalloff' "Fall" pos:[138,302] width:45 height:16 align:#left
	button 'btn_cy' "cylinder" pos:[10,558] width:58 height:16 align:#left
	button 'btn_line' "line" pos:[73,558] width:58 height:16 align:#left
	button 'edist' "edge dist" pos:[135,284] width:59 height:16 align:#left
	button 'lca' "Local" pos:[88,300] width:40 height:16 align:#left
	button 'scr' "Screen" pos:[88,316] width:40 height:16 align:#left
	button 'viw' "View" pos:[88,284] width:40 height:16 align:#left
	button 'matran' "M.random" pos:[10,133] width:58 height:16 toolTip:"Material wire color random" align:#left
	spinner 'SSPin' "Pin" pos:[139,319] width:45 height:16 range:[0,1,0] scale:0.1 align:#left
	button 'LYE' "F8   Layer Explorer" pos:[151,476] width:48 height:50 align:#left
	button 'uv256' "256" pos:[10,267] width:35 height:16 align:#left
	button 'uv512' "512" pos:[47,267] width:35 height:16 align:#left
	button 'uv1k' "1K" pos:[84,267] width:35 height:16 align:#left
	button 'uv2k' "2K" pos:[121,267] width:35 height:16 align:#left
	button 'uv4k' "4K" pos:[159,267] width:35 height:16 align:#left
	button 'ScL' "Script Listener" pos:[151,427] width:48 height:49 align:#left
	button 'ScE' "Script Editor" pos:[151,378] width:48 height:49 align:#left
	button 'mat_side' "M.twoside" pos:[10,181] width:58 height:16 toolTip:"Material two side / R.click off" align:#left
	button 'BFace' "B.F.culling" pos:[73,117] width:58 height:16 toolTip:"Back Face Culling / R.click off" align:#left
	button 'btn56' "V.color" pos:[136,101] width:58 height:16 toolTip:"Vertex Color / R.click off" align:#left
	button 'mat_wire' "M.wire" pos:[10,165] width:58 height:16 toolTip:"Material Wire / R.click off" align:#left
	button 'one' "obj name export" pos:[101,334] width:95 height:21 across:3 align:#left
	button 'btn58' "V.ticks" pos:[136,117] width:58 height:16 toolTip:"Vertex ticks / R.click off" align:#left
	button 'btn117' "V.size" pos:[136,133] width:58 height:16 toolTip:"Vertex Size / RClick. small" align:#left
	button 'btn426' "Morp.name" pos:[73,149] width:58 height:16 toolTip:"obj.name = _Morf" align:#left
	button 'btn427' "Morp.modif" pos:[73,165] width:58 height:16 toolTip:"add Modfier Morpher" align:#left
	button 'btn611' "Morp.del" pos:[73,181] width:58 height:16 toolTip:"Morpher modifier delete" align:#left
	button 'btn63' "Z.imp" pos:[136,149] width:36 height:23 toolTip:"C:\Temp\exported.OBJ import " align:#left
	button 'btn64' "Z.exp" pos:[136,173] width:36 height:23 toolTip:"C:\Temp\exported.OBJ export " align:#left
	button 'btn447' "Highlight" pos:[135,232] width:58 height:16 toolTip:"Morpher modifier delete" align:#left
	button 'btn448' "Bracket" pos:[135,248] width:58 height:16 toolTip:"Morpher modifier delete" align:#left
	button 'btn67' "Rotate.y90" pos:[135,216] width:58 height:16 toolTip:"Morpher modifier delete" align:#left
	button 'btn68' "2 Light" pos:[136,526] width:58 height:16 align:#left
	button 'btn69' "1 Light" pos:[73,526] width:58 height:16 align:#left
	button 'btn701' "ply" pos:[172,149] width:22 height:23 toolTip:"C:\Temp\exported.OBJ import " align:#left
	button 'btn711' "ply" pos:[172,172] width:22 height:23 toolTip:"C:\Temp\exported.OBJ import " align:#left
	button 'Eprpt' "Prompt" pos:[6,355] width:44 height:21 across:3 align:#left
----------------------------------------------------------------------

	checkbox 'vt_chk' "vt" pos:[100,358] width:38 height:16 align:#left
	checkbox 'nm_chk' "vn" pos:[150,358] width:38 height:16 align:#left
----------------------------------------------------------------------

	button 'VCE' "VnVt " pos:[74,477] width:35 height:25 toolTip:"All($*) mesh triangle count export TXT file" align:#left
	button 'XCE' "xView" pos:[40,477] width:35 height:25 toolTip:"All($*) mesh triangle count export TXT file" align:#left
	button 'TCE' "Tri " pos:[6,477] width:35 height:25 toolTip:"All($*) mesh triangle count export TXT file" align:#left
	button 'RL_Test' "R/L" pos:[108,477] width:35 height:25 align:#left
	button 'NDisp' "name Display" pos:[90,33] width:49 height:32 align:#left


----------------------------------------------------------------------

	
	

----------------------------------------------------------------------
-- 	on one rightClick do
-- 	(		
-- 		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
-- 		(
-- 			sel = selection as array
-- 			fPath = "C:/Users/" + sysInfo.username +  "/Desktop/" 
-- 			
-- 			for obj in sel do
-- 			(
-- 				select obj
-- 				oPath = (fPath + obj.name + ".obj")
-- 				exportFile (oPath) selectedOnly:true using:ObjExp
-- 			)
-- 			
-- 			select sel
-- 			ShellLaunch fPath ""
-- 			setclipboardText fPath
-- 		)
-- 	)
	






		



	on gui_rollout1 open do
	(
		theINI = objExp.getIniName ()
		tvState = getIniSetting theINI"Geometry" "TextureCoords"
		nmState = getIniSetting theINI"Geometry" "Normals"
		
		if  tvState == "0" then
			vt_chk.checked = false
		else
			vt_chk.checked = true
		
		
		if  nmState == "0" then
			vt_chk.checked = false
		else
			vt_chk.checked = true
	
		theINI = objExp.getIniName ()
		tvState = getIniSetting theINI"Geometry" "TextureCoords"
		print(tvState)
		if  tvState == "0" then
			vt_chk.checked = false
		else
			vt_chk.checked = true
	)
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
			--select obj
			objname = obj.name
			myBmp = bitmaptexture filename:(objname + ".png")
			newmat = Standardmaterial()
			selection.material = newmat
			obj.material.diffusemap = myBmp
			-- 	$.material.base_color_map = myBmp
			-- 	$.material.roughness = 1
			obj.material.name = objname		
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
	if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
			(
		$.material = StandardMaterial specularLevel:57 glossiness:22
			)
	
	--$.wirecolor = color 115 115 115
	--max select none
	completeredraw()
	)
	on btn8 rightClick do
	(	
	if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
			(
			$.material = Physical_Material roughness:0.6
			completeredraw()
			)
	
	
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
	on mne pressed do
	(
		sel = selection as array
		fPath = "C:/Users/" + sysInfo.username +  "/Desktop/" 
		sPath = fPath + maxfilename
		exportFile( sPath + ".obj") #noPrompt selectedOnly:true using:ObjExp
		ShellLaunch fPath ""
		messagebox ("Export complete." + "\n" + sPath + "\n" + localTime) title:"Export complete." beep:off
	)
	on mne rightClick do
	(
		sel = selection as array
		fPath = "C:/Users/" + sysInfo.username +  "/Desktop/" 
		sPath = fPath + maxfilename
		exportFile( sPath + ".obj")  selectedOnly:true using:ObjExp
		ShellLaunch fPath ""
		messagebox ("Export complete." + "\n" + sPath + "\n" + localTime) title:"Export complete." beep:off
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
		sel = selection as array
		fPath = "C:/Users/" + sysInfo.username +  "/Desktop/" 
		oArr = "" as string
		for obj in sel do
		(
			select obj
			oName = obj.name
			oPath = (fPath + oName + ".obj")
			oNameN = oName  + ".obj" + "\n"
			exportFile (oPath) #noPrompt selectedOnly:true using:ObjExp
			append oArr oNameN
		)
		select sel
		ShellLaunch fPath ""
		messagebox ("Export complete." +  "\n\n" + "Clipboard copy :" + "\n" + fPath + "\n\n" + oArr + "\n" + localTime) title:"Export complete." beep:off
		setclipboardText fPath
	)
	on btn73 rightClick do
	(		
			sel = selection as array
			fPath = "C:/Users/" + sysInfo.username +  "/Desktop/" 
			oArr = "" as string
			for obj in sel do
			(
				select obj
				oName = obj.name
				oPath = (fPath + oName + ".obj")
				oNameN = oName  + ".obj" + "\n"
				exportFile (oPath) selectedOnly:true using:ObjExp
				append oArr oNameN
			)
			select sel
			ShellLaunch fPath ""
			messagebox ("Export complete." +  "\n\n" + "Clipboard copy :" + "\n" + fPath + "\n\n" + oArr + "\n" + localTime) title:"Export complete." beep:off
			setclipboardText fPath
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
	on matone pressed do
	(
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
			(
				$.mat = null		
				$.wirecolor = color (random 0 255) (random 0 255) (random 0 255)
				completeredraw()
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
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
			(
			$.mat = null			
		--for obj in selection do (obj.wirecolor = color (random 0 255) (random 0 255) (random 0 255))
		completeredraw()
			)
		
	)
	on btn377 rightClick do
	(
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
			(
			$.mat = null
			for obj in selection do (obj.wirecolor = color (random 0 255) (random 0 255) (random 0 255))
			completeredraw()
			)
	
	
	)
	on btn156 pressed do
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
	    $.pivot = [0,0,0]
	)
	on btn174 pressed do
	(
	
	$.EditablePoly.setSmoothingGroups 1 1 1
	
	)
	on btn388 pressed do
	(
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
			max create mode
		(
			sel = selection as array --
			for obj in sel do
				macros.run "Modifiers" "Normalmodifier"
				$.modifiers[#Normal].flip = on
				macros.run "Modifier Stack" "Convert_to_Poly"
				max create mode
				completeredraw()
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
	
	$.ssEdgeDist = 1000
	
	if i == false do
	
	$.ssUseEdgeDist = on
	
	$.ssEdgeDist = 1000
	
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
	for obj in selection do 
		(
		$.mat = null 
		obj.wirecolor = color (random 0 255) (random 0 255) (random 0 255)
		)	
		completeredraw()
	)
	on SSPin changed val do
	(        
	
	$.pinch = (SSPin.value)                
	
	
	)
	on LYE pressed do
	(
	-- 		popDialogs = UIAccessor.GetPopupDialogs()
	-- 		for d in popDialogs do
	-- 		(	
	-- 		i=UIAccessor.GetWindowText d
	-- 			if i != "Scene Explorer - Layer Explorer" then continue
	-- 				UIAccessor.CloseDialog d
	-- 				print d
	-- 		)
	-- 		
		macros.run "Scene Explorer" "SELayerExplorer"
		SceneExplorerManager.CloseExplorer "Layer Explorer"
		SceneExplorerManager.OpenExplorer "Layer Explorer"
		SceneExplorerManager.SetExplorerPosition "Layer Explorer" [1913 ,0]
		SceneExplorerManager.SetExplorerSize "Layer Explorer" [509,1018]
	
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
		i = sysInfo.username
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
		i = sysInfo.username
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
		i = sysInfo.username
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
		i = sysInfo.username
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
		i = sysInfo.username
	    uvSavePath = "C:/Users/" + i +  "/Desktop/" + bakedObject.name + ".png"
	    uvRenderPath = uvSavePath
	    --    render UV template
	    defUnwrapMod.renderUV uvRenderPath    
	    --    delete Unwrap_UVW modifier
	    deleteModifier bakedObject 1                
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
		completeredraw()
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
		completeredraw()
		)
	on one pressed do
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
			setclipboardText fPath
		)
	)
	on btn58 pressed do
	(
		sel = selection as array
		for obj in sel do
		(
			select obj
			$.vertexTicks = on
				)
		select sel
		)
	on btn58 rightClick do
	(
		sel = selection as array
		for obj in sel do
		(
			select obj
			$.vertexTicks = off
				)
		select sel
		)
	on btn117 pressed do
		preferences.useLargeVertexDots = true
	on btn117 rightClick do
		preferences.useLargeVertexDots = false
	on btn426 pressed do
	(
	sel = selection as array
	
	for obj in sel do
		
	i = $.name
	ii = i + "_Morp"
	$ .name = ii
	
	select sel
	)
	on btn427 pressed do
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
	on btn611 pressed do
	(
	for o in selection do if  superClassOf  o == geometryClass do
	    (
	    for theModifier in o.modifiers where classOf theModifier == Morpher do
	        (
	            deleteModifier o theModifier
	        )
	    )
	)
	on btn63 pressed do
	(
		fn checkDialog = (
	local hwnd = dialogMonitorOps.getWindowHandle()
	if (uiAccessor.getWindowText hwnd == "Import Name Conflict") then (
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
	on btn64 pressed do
	(
		folderfilestring = "c:\Temp\exported.obj" --this is the filename to save as...
		
		if $ != undefined do 
			exportFile folderfilestring  #noPrompt selectedOnly:true using:Wavefront_Object #noPrompt --this saves ("copies") the objects as a file
	)
	on btn447 pressed do
	(
	--actionMan.executeAction 0 "370"  -- Tools: Viewport Selection Show Selection Bracket Toggle
	actionMan.executeAction 0 "470"  -- Views: Selection/Preview Highlights Toggle
	)
	on btn448 pressed do
	(
	actionMan.executeAction 0 "370"  -- Tools: Viewport Selection Show Selection Bracket Toggle
	--actionMan.executeAction 0 "470"  -- Views: Selection/Preview Highlights Toggle
	)
	on btn67 pressed do
	(
	viewport.rotate (quat 0 0 90 0) --center:[10,10,0]
	max zoomext sel
	completeredraw()
	
	)
	on btn68 pressed do
	(
	(NitrousGraphicsManager.GetActiveViewportSetting()).DefaultLightMode = #TwoLights
	)
	on btn69 pressed do
	(
	(NitrousGraphicsManager.GetActiveViewportSetting()).DefaultLightMode = #OneLight
	)
	on btn701 pressed do
	(
		fn checkDialog = (
	local hwnd = dialogMonitorOps.getWindowHandle()
	if (uiAccessor.getWindowText hwnd == "Import Name Conflict") then (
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
	)
	on btn711 pressed do
	(
		folderfilestring = "c:\Temp\exported.ply" --this is the filename to save as...
		
		if $ != undefined do 
			exportFile folderfilestring  #noPrompt selectedOnly:true using:Wavefront_Object #noPrompt --this saves ("copies") the objects as a file
	)
	on Eprpt pressed do
	(
			fPath = "C:/Users/" + sysInfo.username +  "/Desktop/" 
			
			t = Textplus()
			t.ResetString()
			t.AppendString "Export_Option"
			CompleteRedraw()
		
			oPath = (fPath + t.name)
			select t
			exportFile (oPath) selectedOnly:true using:ObjExp
			delete t
			
			deleteFile (oPath+".obj")
		)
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
out_name = ( Deskpath + r'\VnVt_Test__' + LocalTime +'.txt' )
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


rt.shellLaunch('notepad.exe' ,out_name	)
"
	
	)
	on XCE pressed do
	(
	LcT = getLocalTime() 
	LCTStr = (LcT[1] as string) + "_" + (LcT[2] as string) + "_" + (LcT[4] as string) +  "__" +(LcT[5] as string) + "_" + (LcT[6] as string) + "_" + (LcT[7] as string) 
	
	out_name = ("C:/Users/" + sysInfo.username +  "/Desktop/" + "xVCount__" + LCTStr +".txt")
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
	
	shellLaunch "notepad.exe" out_name	
	
	
	)
	on TCE pressed do
	(
	LcT = getLocalTime() 
	LCTStr = (LcT[1] as string) + "_" + (LcT[2] as string) + "_" + (LcT[4] as string) +  "__" +(LcT[5] as string) + "_" + (LcT[6] as string) + "_" + (LcT[7] as string) 
	
	out_name = ("C:/Users/" + sysInfo.username +  "/Desktop/"  + "TriCount__" + LCTStr +".txt")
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
	
	shellLaunch "notepad.exe" out_name
	
	
	)
	on RL_Test pressed do
	(
	LcT = getLocalTime() 
	LCTStr = (LcT[1] as string) + "_" + (LcT[2] as string) + "_" + (LcT[4] as string) +  "__" +(LcT[5] as string) + "_" + (LcT[6] as string) + "_" + (LcT[7] as string) 
	out_name = ("C:/Users/" + sysInfo.username +  "/Desktop/"  + "RLTest__" + LCTStr +".txt")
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
			i = "X"
	
	if objRL == "_L_" then 
		if obj.pos.x > pt.pos.x then
			i = "OK"
		else if obj.pos.x < pt.pos.x then
			i = "X"
	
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
	shellLaunch "notepad.exe" out_name
	
	)
	on NDisp pressed do
	(
	
	fn  ViewportTextDisplay =
	(
	gw.setTransform (Matrix3 1)
	for obj in objects where obj.isselected == true do
	(
	gw.text obj.max (obj.name as string) color:Yellow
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
)


rollout gui_rollout2 "Hotkeys" width:162 height:151
(
	checkbox 'chk4' "Sht + X : const edge" pos:[4,15] width:121 height:20 align:#left
	checkbox 'chk7' "F6 : Shift Selection" pos:[4,-1] width:121 height:20 align:#left
	label 'lbl3' "Sht + R : Relax" pos:[23,34] width:89 height:12 align:#left
	label 'lbl4' "Y : View <> Local" pos:[24,50] width:89 height:12 align:#left
	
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
)


gui_handle = newRolloutFloater "My_Script" 210 400
addRollout gui_rollout1 gui_handle rolledUp:false border:true
addRollout gui_rollout2 gui_handle rolledUp:true border:true
cui.RegisterDialogBar gui_handle minSize:[210, 0] maxSize:[800, 800] style:#(#style_titlebar, #cui_floatable, #cui_dock_left, #cui_dock_right, #cui_handles) escapeEnable:false
cui.dockDialogBar gui_handle #cui_dock_left
)

)

)