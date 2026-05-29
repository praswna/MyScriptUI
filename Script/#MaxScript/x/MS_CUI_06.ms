macroScript MS_CUI
category:"0_MS"
toolTip:"MS_CUI"


(
global ScriptPath = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/1_MacroScriptRepository/"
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

--■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■	MS_CUI

rollout MS "MS_CUI" width:210 height:716
(
	button 'node_lock' "Node Lock" pos:[8,129] width:87 height:16 align:#left
	button 'SIC_btn' "SIC" pos:[146,32] width:42 height:35 align:#left
	------------------------------------------------------------------------------------------------------------
	button 'HardEdge_btn' "Hard Edge" pos:[69,255] width:70 height:16 align:#left
	------------------------------------------------------------------------------------------------------------
	button 'Light_1_btn' "1 Light" pos:[7,462] width:40 height:16 across:2 align:#left 
	button 'Light_2_btn' "2 Light" pos:[7,477] width:40 height:16 align:#left 
	------------------------------------------------------------------------------------------------------------viewport state
	button 'flat_shade' "Flat" pos:[109,204] width:30 height:16 align:#left
	button 'Perfomance_shade' "Perfomance" pos:[69,221] width:70 height:16 align:#left
	button 'default_shade' "Defaut" pos:[69,204] width:40 height:16 align:#left
	button 'uv_seam' "UV seam" pos:[69,238] width:70 height:16 align:#left
	------------------------------------------------------------------------------------------------------------
	button 'Highlight_btn' "Highlight" pos:[48,462] width:60 height:16 across:2 align:#left  
	button 'Bracket_btn' "Bracket" pos:[48,478] width:60 height:16 align:#left
	------------------------------------------------------------------------------------------------------------
	GroupBox 'grp1' "Status" pos:[2,1] width:192 height:71 align:#left
	label 'unit_lbl' "Unit : " pos:[13,15] width:100 height:13 across:3 align:#left
	button 'unit_setup' "UnitSetup" pos:[127,13] width:63 height:16 align:#left 
	label 'h2' "hight :" pos:[7,28] width:137 height:13 across:2 align:#left
	label 'f2' "face :" pos:[10,41] width:132 height:13 across:2 align:#left
	label 'm2' "mat :" pos:[13,52] width:130 height:13 across:2 align:#left
	------------------------------------------------------------------------------------------------------------
	spinner 'SelByAngle' "SelByAngle" pos:[8,75] width:90 height:16 range:[0,180,20] type:#integer scale:1 align:#left
	spinner 'SG_spn' "SG" pos:[125,75] width:46 height:16 range:[0,180,20] type:#integer scale:1 align:#left
	------------------------------------------------------------------------------------------------------------
	button 'detach_ele' "Detach" pos:[53,96] width:41 height:30 toolTip:"0.001" align:#left
    ---------------------------------------------------------------------------------------------------
	button 'Welder_001' "Weld  0.001" pos:[10,96] width:41 height:30 toolTip:"0.001" align:#left
	button 'EC_001' "Chamfer 0.001" pos:[96,96] width:50 height:30 enabled:true toolTip:"0.001" align:#left
	------------------------------------------------------------------------------------------------------------visiblility
	label 'visVal' "1" pos:[76,423] width:28 height:13 align:#left
	slider 'visibility_sld' "" pos:[6,425] width:80 height:25 range:[0,1,1] type:#float scale:0.01 align:#left
	------------------------------------------------------------------------------------------------------------symmetry
	button 'center_sym' "Sy.world x " pos:[101,143] width:87 height:16 align:#left
	button 'edsym' "Sy.edge " pos:[101,127] width:87 height:16 align:#left
	------------------------------------------------------------------------------------------------------------file
	button 'open_btn' "open" pos:[97,577] width:48 height:16 align:#left
	button 'save_plus' "+" pos:[3,496] width:94 height:97 align:#left
	button 'merge_btn' "merge" pos:[97,513] width:48 height:16 align:#left
	button 'save_as' "save as" pos:[97,545] width:48 height:16 align:#left
	button 'exp_sel' "exp sel" pos:[97,561] width:48 height:16 align:#left
	button 'import_btn' "import" pos:[97,497] width:48 height:16 align:#left
	button 'save_sel' "save sel" pos:[97,529] width:48 height:16 align:#left
	------------------------------------------------------------------------------------------------------------mesh
	button 'Mesh_Hide_Unsel' "Hide Unsel" pos:[3,223] width:60 height:16 align:#left
	button 'Mesh_Hide_Sel' "Hide Sel" pos:[3,206] width:60 height:16 align:#left             
	button 'Mesh_Unhide' "Unhide All" pos:[3,240] width:60 height:16 align:#left
	------------------------------------------------------------------------------------------------------------utill
	button 'spec_0' "spec.0" pos:[133,295] width:58 height:16 toolTip:"Specular 0" align:#left
	button 'p000' "Pivot 0" pos:[148,96] width:41 height:30 enabled:true align:#left
	button 'texnm' "Tex.name" pos:[133,313] width:58 height:16 toolTip:"diffuse texture == obj name.png" align:#left
	button 'nmf' "Normal Flip" pos:[100,159] width:87 height:31 align:#left
     ------------------------------------------------------------------------------------------------------------material
	button 'mat_one' "M.one" pos:[70,295] width:58 height:16 toolTip:"Material wire color random" align:#left
	button 'mat_null' "M.null" pos:[6,312] width:58 height:16 toolTip:"Material wire color only (No Material)" align:#left
	button 'mat_ran' "M.random" pos:[6,329] width:58 height:16 toolTip:"Material wire color random" align:#left
	button 'mat_side' "M.twoside" pos:[70,329] width:58 height:16 toolTip:"Material two side / R.click off" align:#left
	button 'mat_wire' "M.wire" pos:[70,312] width:58 height:16 toolTip:"Material Wire / R.click off" align:#left
	button 'mat_gray' "M.gray" pos:[6,295] width:58 height:16 toolTip:"Material Gray (standard)" align:#left
     ------------------------------------------------------------------------------------------------------------coord
	button 'lca' "Local" pos:[146,221] width:50 height:16 align:#left
	button 'scr' "Screen" pos:[146,238] width:50 height:16 align:#left
	button 'viw' "View" pos:[146,204] width:50 height:16 align:#left
     ------------------------------------------------------------------------------------------------------------soft selection
	spinner 'SSFalloff' "Fall" pos:[126,385] width:45 height:16 align:#left
	spinner 'SSPin' "Pin" pos:[128,402] width:45 height:16 range:[0,1,0] scale:0.1 align:#left
	button 'sSEDist' "edge    dist" pos:[90,387] width:35 height:29 align:#left
	button 'SSshade' "shade    face" pos:[54,387] width:35 height:29 align:#left
	------------------------------------------------------------------------------------------------------------uv
	GroupBox 'grp7' "uv wire" pos:[3,597] width:193 height:40 align:#left
	button 'uv256' "256" pos:[8,611] width:35 height:16 align:#left
	button 'uv512' "512" pos:[45,611] width:35 height:16 align:#left
	button 'uv1k' "1K" pos:[82,611] width:35 height:16 align:#left
	button 'uv2k' "2K" pos:[119,611] width:35 height:16 align:#left
	button 'uv4k' "4K" pos:[156,611] width:34 height:16 align:#left
     ------------------------------------------------------------------------------------------------------------Editor
	button 'LYE' "F8    Layer Explorer" pos:[146,551] width:50 height:43 align:#left
	button 'ScL' "S.Listener" pos:[146,524] width:50 height:27 align:#left
	button 'ScE' "S.Editor" pos:[146,497] width:50 height:27 align:#left
     ------------------------------------------------------------------------------------------------------------Zbrush Export
	button 'Z_imp' "Z.imp" pos:[124,439] width:36 height:23 toolTip:"C:\Temp\exported.OBJ import " align:#left
	button 'Z_exp' "Z.exp" pos:[124,463] width:36 height:23 toolTip:"C:\Temp\exported.OBJ export " align:#left
	button 'Z_imp_ply' "i.ply" pos:[160,439] width:26 height:23 toolTip:"C:\Temp\exported.OBJ import " align:#left
	button 'Z_exp_ply' "e.ply" pos:[160,462] width:26 height:23 toolTip:"C:\Temp\exported.OBJ import " align:#left
     ------------------------------------------------------------------------------------------------------------Exp
	GroupBox 'grp15' "Material" pos:[1,276] width:194 height:92 align:#left
	GroupBox 'grp16' "Sytx" pos:[116,424] width:78 height:66 align:#left
	button 'Wire_to_Mat' "WireColorToMaterial" pos:[80,346] width:110 height:16 align:#left
	button 'Get_Mat' "GetMaterial" pos:[5,346] width:70 height:16 align:#left
	GroupBox 'grp21' "SoftSelection" pos:[4,370] width:190 height:51 align:#left
     ------------------------------------------------------------------------------------------------------------Exp opt
	button 'Path_con' "Path Constraint" pos:[9,146] width:87 height:16 align:#left
	button 'Position_con' "Position XYZ" pos:[9,163] width:87 height:16 align:#left
	------------------------------------------------------------------------------------------------------------
	GroupBox 'open_forder_grp' "open forder" pos:[3,640] width:193 height:40 align:#left
	button 'open_root_folder_0' "Root" pos:[52,656] width:35 height:17 align:#left
	button 'open_root_folder_1' "-1" pos:[30,656] width:15 height:17 align:#left
	button 'open_root_folder_2' "-2" pos:[9,656] width:15 height:17 align:#left
	button 'open_scrpt_folder' "Scrpt" pos:[105,656] width:35 height:17 align:#left
	button 'open_scrpt_startup_folder' "Start Up" pos:[145,656] width:45 height:17 align:#left
	label 'lbl6' "/" pos:[141,657] width:4 height:15 align:#left
	label 'lbl7' "/" pos:[25,657] width:4 height:15 align:#left
	label 'lbl8' "/" pos:[47,657] width:4 height:15 align:#left
	
	------------------------------------------------------------------------------------------------------------

	
	------------------------------------------------------------------------------------------------------------
	fn unit_callBack a b= 
	(
		if selection.count != 0 then
		(	
			sel = selection as array 
			obj_numface = 0
			unit_state = units.SystemType as string

			for obj in sel do 
			(
				if superClassOf obj == GeometryClass then
					obj_numface += obj.mesh.numfaces
			)
			if unit_state == "centimeters" then 
				unit_state = "cm"
			else
				unit_state = "???"

			unit_lbl.text ="unit : " +  unit_state
			h2.text = "hight : " +(sel[1].max.z - sel[1].min.z as integer) as string +"  "+ unit_state
			f2.text = "face : "+ obj_numface as string +"      ("+ (obj_numface/10000)as string+"M)"
			m2.text = "mat : " +sel[1].material as string
		)
	)
	------------------------------------------------------------------------------------------------------------FN
	fn bakedObject TexSize = 
	(
		max create mode

		modPanel.addModToSelection (Unwrap_UVW ()) ui:on

		$.modifiers[Unwrap_UVW].renderuv_width = TexSize
		$.modifiers[Unwrap_UVW].renderuv_height = TexSize
		
		$.modifiers[Unwrap_UVW].renderuv_fillmode = 0
		$.modifiers[Unwrap_UVW].renderuv_seamColor = green
		$.modifiers[Unwrap_UVW].renderuv_showframebuffer = on
		$.modifiers[Unwrap_UVW].renderuv_force2sided = false
		$.modifiers[Unwrap_UVW].renderuv_fillColor = black
		$.modifiers[Unwrap_UVW].renderuv_showoverlap = false
		$.modifiers[Unwrap_UVW].renderuv_overlapColor = red
		$.modifiers[Unwrap_UVW].renderuv_edgeColor = white
		$.modifiers[Unwrap_UVW].renderuv_visibleedges = true
		$.modifiers[Unwrap_UVW].renderuv_invisibleedges = false
		$.modifiers[Unwrap_UVW].renderuv_seamedges = false
	
		uvSavePath = "C:/Temp/" + $.name + ".png"
		uvRenderPath = uvSavePath
		$.modifiers[Unwrap_UVW].renderUV uvSavePath
		deleteModifier $ 1 
		
	)
     ------------------------------------------------------------------------------------------------------------End FN
	
	on MS open do
	(
		nodeVertsChange2 = nodeEventCallback selectionChanged:unit_callBack
	)
	on node_lock pressed do
	( 
		setTransformLockFlags selection #all	
		$.wirecolor = color 255 0 0
	)
	on node_lock rightClick do
	( 
		setTransformLockFlags selection #none 
		$.wirecolor = color (random 0 255) (random 0 255) (random 0 255)
	)
	on SIC_btn pressed do
		( fileIn(ScriptPath + "SIC_2017_dw.ms") )
	on Light_1_btn pressed do
		( (NitrousGraphicsManager.GetActiveViewportSetting()).DefaultLightMode = #OneLight )
	on Light_2_btn pressed do
		( (NitrousGraphicsManager.GetActiveViewportSetting()).DefaultLightMode = #TwoLights)
	on flat_shade pressed do
		(actionMan.executeAction 0 "554")  -- Views: Viewport Visual Style Consistent Colors(actionMan.executeAction 0 "554")  -- Views: Viewport Visual Style Consistent Colors
	on flat_shade rightClick do
		(actionMan.executeAction 0 "63566")  -- Views: Default Shading(actionMan.executeAction 0 "63566")  -- Views: Default Shading
	on Perfomance_shade pressed do
		(actionMan.executeAction -844228238 "14" ) -- Viewport Lighting and Shadows: Performance
	on Perfomance_shade rightClick do
		(actionMan.executeAction -844228238 "13")-- Viewport Lighting and Shadows: Standard
	on default_shade pressed do
		(actionMan.executeAction 0 "63566")  -- Views: Default Shading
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
		
	)(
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
	)(
		xViewChecker.on = off
	)
	on Highlight_btn pressed do
	(
		max create mode
		actionMan.executeAction 0 "470"
	)
	on Bracket_btn pressed do
		(actionMan.executeAction 0 "370")  -- Tools: Viewport Selection Show Selection Bracket Toggle
	on unit_setup pressed do
		(max unitsetup)
	on SelByAngle buttonup do
	(
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
		(
			max modify mode
			subobjectlevel = 4
			sel = selection as array 
			for obj in sel do 
				(
				obj.SelectByAngle = on
				obj.selectAngle = (SelByAngle.value)
				if SelByAngle.value == 0 then (obj.SelectByAngle = off)
				)
		)
	)
	on SG_spn buttonup do
	(   
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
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
			
		)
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
			macros.run "Tools" "PivotMode_Toggle"
			macros.run "Tools" "PivotMode_Toggle"
	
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
	on SSshade pressed do
	(
		$.EditablePoly.ToggleShadedFaces ()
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
	on Wire_to_Mat pressed do
	(
		global w2m_floater
		global w2m_pos = [500,300]
	
		rollout w2m_cont "Wirecolor to Material"
		(
			fn isValidMaterialClass idx =
			(
				matClassArr = #(PhysicalMaterial, ai_standard_surface, VRayMtl, CoronaMtl, FStorm, Standardmaterial)
				isValid = (if (findItem material.classes matClassArr[idx])==0 then false else true)
			)
			
			fn createMaterial idx col =
			(
				mat = case idx of (
					1: PhysicalMaterial base_color:col
					2: ai_standard_surface base_color:col
					3: VRayMtl diffuse:col
					4: CoronaMtl colorDiffuse:col
					5: FStorm diffuse:col
					default: Standardmaterial diffuse:col
				)
			)
			
			dropdownlist dplistMaterial "Material type" items:#("Physical Material", "Arnold Standard Surface", "VRay material", "Corona material", "FStorm material", "Standard material") selection:1 align:#center offset:[0,4]
			group "Work on" 
			(
				radiobuttons rbWorkOn columns:2 labels:#("Selection", "All Objects") offsets:#([0,2], [0,2]) align:#left default:1
			)
			group "Affect" 
			(
				radiobuttons rbAffect columns:2 labels:#("Geom.", "Geom. + Shapes") offsets:#([0,2], [-22,2]) align:#left default:1
			)
			button btnBuildMats "BUILD MATERIALS" width:160 height:30 align:#center offset:[0,6]
			
			label txtAbout1 "Wirecolor to Material V1.0" align:#center offset:[0,12]
			hyperLink hlinkAbout "www.SplineDynamics.com" color:(color 135 170 38) hoverColor:yellow visitedColor:(color 135 170 38) address:"http://www.splinedynamics.com" align:#center offset:[0,-2]
			
			-- *** Align multiple objects ***
			on btnBuildMats pressed do
			(			
				if (rbWorkOn.state==1 and selection.count>0) or rbWorkOn.state==2 then
				(
					undo "Wirecolor to Material" on (
						
						objArr = (if rbWorkOn.state==1 then selection else objects)
						
						if (isValidMaterialClass dplistMaterial.selection) then (
							
							-- Filter only geometry / shapes
							if rbAffect.state==1 then (
								objArr = (for obj in objArr where (superClassOf obj)==GeometryClass and obj.material==undefined collect obj) as array
							) else (
								objArr = (for obj in objArr where ((superClassOf obj)==GeometryClass or (superClassOf obj)==shape) and obj.material==undefined collect obj) as array
							)
							
							-- Get all wirecolors in objArr
							wirecolArr = #()
							for obj in objArr do (
								appendIfUnique wirecolArr obj.wirecolor
							)
							
							-- Build a material with each wirecolor
							matArr = #()
							matIdx = dplistMaterial.selection
							for n=1 to wirecolArr.count do (
								matArr[n] = createMaterial matIdx wirecolArr[n]
								matArr[n].name = ("Color "+n as string)
							)
							
							-- Assign materials
							for obj in objArr do (
								idx = findItem wirecolArr obj.wirecolor
								obj.material = matArr[idx]
							)
							messageBox (matArr.count as string + " materials created.")
							
						) else (
							messageBox "Invalid material type. Missing renderer.\nPlease choose another type."
						)
						
					)
				) else (
					messagebox "Please select objects."
				)	
			)--end on attach_byproximity
		) -- end rollout
	
		try (
			closerolloutfloater w2m_floater
			w2m_pos = w2m_floater.pos
		)catch()
		w2m_floater = newrolloutfloater "Wirecolor to Material" 200 266
		w2m_floater.pos = w2m_pos
		addrollout w2m_cont w2m_floater rolledup:false	
	)
	on Get_Mat pressed do
	(
		-- *** Opens the Material Editor and shows just the materials for the selected objects ***
		if (selection.count > 0) then
		(
			sme.Open()
			--DELETE AND CREATE A NEW VIEW
			sme.DeleteView 1 false
			NewView = sme.GetView(sme.CreateView "View1")
			--POPULATE THE VIEW
			for obj in selection do
			(
				NewView.CreateNode obj.material[0,0]
			)
			--ARRANGE THE VIEW
			actionMan.executeAction 369891408 "40060"
		)
		else
		(
			messagebox "You must have at least one object selected!"
		)
	)
	on Path_con pressed do
	(
	$.pos.controller = Path_Constraint ()
	max motion mode
	)
	on Position_con pressed do
	(
	$.pos.controller = Position_XYZ()
	max motion mode
	)
	on open_root_folder_0 pressed do
	(
		rootdepth = 0 as integer
		rootpath = ""
		theFS = filterString maxfilepath "\\"
		theNewPath = ""
		for i = 1 to theFS.count-rootdepth do theNewPath += theFS[i] + "\\"
		
		shelllaunch "c:\\windows\\explorer" ("/e," + theNewPath)
	)
	on open_root_folder_1 pressed do
	(
		rootdepth = 1 as integer
		rootpath = ""
		theFS = filterString maxfilepath "\\"
		theNewPath = ""
		for i = 1 to theFS.count-rootdepth do theNewPath += theFS[i] + "\\"
		
		shelllaunch "c:\\windows\\explorer" ("/e," + theNewPath)
	)
	on open_root_folder_2 pressed do
	(
		rootdepth = 2 as integer
		rootpath = ""
		theFS = filterString maxfilepath "\\"
		theNewPath = ""
		for i = 1 to theFS.count-rootdepth do theNewPath += theFS[i] + "\\"
		
		shelllaunch "c:\\windows\\explorer" ("/e," + theNewPath)
	)
	on open_scrpt_folder pressed do
	(
		rootdepth = 0 as integer
		rootpath = ""
		script_path = scriptsPath
		theFS = filterString script_path "\\"
		theNewPath = ""
		for i = 1 to theFS.count-rootdepth do theNewPath += theFS[i] + "\\"
		
		shelllaunch "c:\\windows\\explorer" ("/e," + theNewPath)
	)
	on open_scrpt_startup_folder pressed do
	(
		rootdepth = 0 as integer
		rootpath = ""
		script_path = scriptsPath + "\Startup"
		theFS = filterString script_path "\\"
		theNewPath = ""
		for i = 1 to theFS.count-rootdepth do theNewPath += theFS[i] + "\\"
		
		shelllaunch "c:\\windows\\explorer" ("/e," + theNewPath)
	)
)

--▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲	VCSG


rollout VCSG "VCSG" width:210 height:400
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
	
	label 'VCSG_lbl' "VertexColor To SmoothingGroup"  align:#center
	------------------------------------------------------------------------
	Group "SG" (
	button 'setBySG_bt' "Set SG" width:80 across:2
	button 'smt_gr1' "SG 1" width:80  )
	------------------------------------------------------------------------
	Group "Vertex Color" 	(
	checkbutton 'Vcol_on_off' "Vcol on/off"  width:80  across:2
	button 'clear_Vcol' "Vcol clear"width:80  	)
	------------------------------------------------------------------------
	Group "HardEdge Control" 	(
	button 'sel_SG' "Sel SG Edge " width:80  across:2
	button 'cut_SG' "Cut SG Edge" width:80  
	button 'HardEdge_Disp' "HardEdge Disp " width:80  across:2
	button 'Weld_001' "Weld0.001" width:80  		)
	------------------------------------------------------------------------
	Group "Edge <> UV" 	(
	button 'Edge_To_UV' "Edge To UV" width:80  across:2
	button 'UV_To_Edge' "UV To Edge" width:80  	)
	Group "Elements Scale for SG" 	(
	button 'Ele_scale' "Elements Scale for SG"
	)
	------------------------------------------------------------------------
	Group "Auto SG" 	(
	slider 'SG_sld' "SG :" width:170 range:[0,100,20] type:#integer ticks:10 across:3 
	label 'SG_lbl' "20" width:40
	spinner 'SG_spn' ""  width:40 range:[0,180,20] type:#integer scale: 1 fieldWidth: 40	)
	------------------------------------------------------------------------
	Group "Color by" 	(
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
	HyperLink 'my_name' "VCSG Guidebook" address:"https://www.evernote.com/l/Am08vnKCEhJLLp17kGaTlFz5rDch7ggKD6g/" color:(color 155 155 155)  align:#right
	HyperLink 'at_page' "artstation.com/praswna" address:"https://www.artstation.com/praswna" color:(color 155 155 155) align:#right 	)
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

			max modify mode
			subobjectLevel = 4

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
	on Ele_scale pressed do 
	(
		fn ScaleSelect = 
		(
		$.modifiers[Unwrap_UVW].selectFaces #{excluded_all_face_Arr[1]}
		$.modifiers[#unwrap_uvw].unwrap2.selectElement()
		$.modifiers[#unwrap_uvw].unwrap2.ScaleSelectedCenter 0.9 0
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
			subobjectlevel = 4
			max select all
			
			$.EditablePoly.setSmoothingGroups 0 -1 1
			$.EditablePoly.setSmoothingGroups 1 -1 1
			max select none
			--max create mode
			setBySG_FN()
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
		else if selection.count != 0 then
		(
			max modify mode
			modPanel.setCurrentObject $.baseObject
		)
	)
	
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

    on SG_sld changed val do -- buttonup
    (
		SG_lbl.text = SG_sld.value as string
		SG_spn.value = SG_sld.value
		
		get_mod = modPanel.getCurrentObject() as string
		get_panel = getCommandPanelTaskMode()

		if selection.count != 0  and  classOf $.baseobject == Editable_Poly then

		(
			max modify mode
			subobjectlevel = 4
			max select all
			sel = selection as array 
			for obj in sel do 
				(
				obj.autoSmoothThreshold = (SG_sld.value)
				polyop.autoSmooth $
				)
			max select none
			setBySG_FN()
		)
		else if selection.count != 0 then
		(
			max modify mode
			modPanel.setCurrentObject $.baseObject
		)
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
		if selection.count != 0  and  classOf $.baseobject == Editable_Poly then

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



--●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●● Drop4Side

rollout Drop4Side "Drop4Side" width:210 height:400
(

	-------------------------------------------------------------------------------------------------
	dotNetControl 'pb' "System.Windows.Forms.PictureBox" pos:[24,8] width:150 height:104 align:#left 
	-------------------------------------------------------------------------------------------------
	
	Group "Target FN"	(
		button 'Sel_Plane' "Select Plane"  width: 150 hight:15  
		checkbutton 'Freeze_tex' "Freeze"  width: 150 hight:15 highlightColor:(color 90 150 230)
		checkbutton 'back_face_cull' "BackfaceCulling" width: 150 hight:15 highlightColor:(color 0 145 124) 
		spinner 'h_spn' "Create HeightBox" scale:10 range:[0,1000,0] fieldWidth:40	align:#center 	
		checkbutton 'hide_hBox' "HeightBox Show/Hide " width: 150 hight:15  highlightColor:(color 230 50 50)
		)
	Group "Target Opacity"	(
		label 'visVal' "1" align:#right 
		slider 'visibility_sld' align:#left range:[0,1,1] type:#float scale:0.01	)


	-------------------------------------------------------------------------------------------------
	local bmLogoBase64String = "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Ym9vbAAAAAAAQ250Q2Jvb2wAAAAAAExibHNib29sAAAAAABOZ3R2Ym9vbAAAAAAARW1sRGJvb2wAAAAAAEludHJib29sAAAAAABCY2tnT2JqYwAAAAEAAAAAAABSR0JDAAAAAwAAAABSZCAgZG91YkBv4AAAAAAAAAAAAEdybiBkb3ViQG/gAAAAAAAAAAAAQmwgIGRvdWJAb+AAAAAAAAAAAABCcmRUVW50RiNSbHQAAAAAAAAAAAAAAABCbGQgVW50RiNSbHQAAAAAAAAAAAAAAABSc2x0VW50RiNQeGxAWAAAAAAAAAAAAAp2ZWN0b3JEYXRhYm9vbAEAAAAAUGdQc2VudW0AAAAAUGdQcwAAAABQZ1BDAAAAAExlZnRVbnRGI1JsdAAAAAAAAAAAAAAAAFRvcCBVbnRGI1JsdAAAAAAAAAAAAAAAAFNjbCBVbnRGI1ByY0BZAAAAAAAAAAAAEGNyb3BXaGVuUHJpbnRpbmdib29sAAAAAA5jcm9wUmVjdEJvdHRvbWxvbmcAAAAAAAAADGNyb3BSZWN0TGVmdGxvbmcAAAAAAAAADWNyb3BSZWN0UmlnaHRsb25nAAAAAAAAAAtjcm9wUmVjdFRvcGxvbmcAAAAAADhCSU0D7QAAAAAAEABgAAAAAQACAGAAAAABAAI4QklNBCYAAAAAAA4AAAAAAAAAAAAAP4AAADhCSU0EDQAAAAAABAAAAHw4QklNBBkAAAAAAAQAAAAeOEJJTQPzAAAAAAAJAAAAAAAAAAABADhCSU0nEAAAAAAACgABAAAAAAAAAAI4QklNA/UAAAAAAEgAL2ZmAAEAbGZmAAYAAAAAAAEAL2ZmAAEAoZmaAAYAAAAAAAEAMgAAAAEAWgAAAAYAAAAAAAEANQAAAAEALQAAAAYAAAAAAAE4QklNA/gAAAAAAHAAAP////////////////////////////8D6AAAAAD/////////////////////////////A+gAAAAA/////////////////////////////wPoAAAAAP////////////////////////////8D6AAAOEJJTQQAAAAAAAACAAM4QklNBAIAAAAAAAgAAAAAAAAAADhCSU0EMAAAAAAABAEBAQE4QklNBC0AAAAAAAYAAQAAAAY4QklNBAgAAAAAABAAAAABAAAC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SUQ9InhtcC5paWQ6ZDk5ZThhZTItZTYwNi1iYzQyLWEzOGUtZGUyNWMyMmM3MDkwIiB4bXBNTTpPcmlnaW5hbERvY3VtZW50SUQ9IjE0N0M3OUY3M0YxNTU3RDc0NUQzODBBQzIxNkJGQTI0IiBkYzpmb3JtYXQ9ImltYWdlL2pwZWciIHBob3Rvc2hvcDpDb2xvck1vZGU9IjMiIHBob3Rvc2hvcDpJQ0NQcm9maWxlPSIiIHhtcDpDcmVhdGVEYXRlPSIyMDIyLTEwLTAxVDAxOjI5OjI5KzA5OjAwIiB4bXA6TW9kaWZ5RGF0ZT0iMjAyMi0xMC0wMVQwMTo1MToyNCswOTowMCIgeG1wOk1ldGFkYXRhRGF0ZT0iMjAyMi0xMC0wMVQwMTo1MToyNCswOTowMCI+IDx4bXBNTTpIaXN0b3J5PiA8cmRmOlNlcT4gPHJkZjpsaSBzdEV2dDphY3Rpb249InNhdmVkIiBzdEV2dDppbnN0YW5jZUlEPSJ4bXAuaWlkOmQ5OWU4YWUyLWU2MDYtYmM0Mi1hMzhlLWRlMjVjMjJjNzA5MCIgc3RFdnQ6d2hlbj0iMjAyMi0xMC0wMVQwMTo1MToyNCswOTowMCIgc3RFdnQ6c29mdHdhcmVBZ2VudD0iQWRvYmUgUGhvdG9zaG9wIDIyLjQgKFdpbmRvd3MpIiBzdEV2dDpjaGFuZ2VkPSIvIi8+IDwvcmRmOlNlcT4gPC94bXBNTTpIaXN0b3J5PiA8L3JkZjpEZXNjcmlwdGlvbj4gPC9yZGY6UkRGPiA8L3g6eG1wbWV0YT4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICA8P3hwYWNrZXQgZW5kPSJ3Ij8+/+4ADkFkb2JlAGRAAAAAAf/bAIQAAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQICAgICAgICAgICAwMDAwMDAwMDAwEBAQEBAQEBAQEBAgIBAgIDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMD/8AAEQgAaACWAwERAAIRAQMRAf/dAAQAE//EAaIAAAAGAgMBAAAAAAAAAAAAAAcIBgUECQMKAgEACwEAAAYDAQEBAAAAAAAAAAAABgUEAwcCCAEJAAoLEAACAQMEAQMDAgMDAwIGCXUBAgMEEQUSBiEHEyIACDEUQTIjFQlRQhZhJDMXUnGBGGKRJUOhsfAmNHIKGcHRNSfhUzaC8ZKiRFRzRUY3R2MoVVZXGrLC0uLyZIN0k4Rlo7PD0+MpOGbzdSo5OkhJSlhZWmdoaWp2d3h5eoWGh4iJipSVlpeYmZqkpaanqKmqtLW2t7i5usTFxsfIycrU1dbX2Nna5OXm5+jp6vT19vf4+foRAAIBAwIEBAMFBAQEBgYFbQECAxEEIRIFMQYAIhNBUQcyYRRxCEKBI5EVUqFiFjMJsSTB0UNy8BfhgjQlklMYY0TxorImNRlUNkVkJwpzg5NGdMLS4vJVZXVWN4SFo7PD0+PzKRqUpLTE1OT0laW1xdXl9ShHV2Y4doaWprbG1ub2Z3eHl6e3x9fn90hYaHiImKi4yNjo+DlJWWl5iZmpucnZ6fkqOkpaanqKmqq6ytrq+v/aAAwDAQACEQMRAD8A2TPi1098cMP8at0bt3x1xBS7R6w3KMDgdvbGfJ7cxuA2+2P2xHTY3B7dwWZweJXXkcwXklkvPJe8krEc84vavlz285g9ueevdL3bs77edxtd00y3ZnuDcTIY7bQaJPEj0kmNCaaRgEAU6ObiSUTRw25Cgr6Djn5dKH+9H8vX/n2/Yf8A53bm/wDs991/fv3Psn+pW8ZNT33OSeJ/3P4nzPWtO4f79X+X+boq/dNf1Dkd3wT9KYXLYHZ4wlDFPRZmWvmq2zaT1prqhXyOWzNR4padoAAJgmpWso/MDe5l37d3nMUUvtltlxacu/SoGSYyF/HDPraskszUK6Px0qDRR5qoRME/WYF6+Xp/LoI/cedO9e9+691737r3XY+vu6f2ifb1pv7OX/SH/B1T9/NS/wCL/wBAf+G52F/7u8L7zJ+6X/uJ7hf81bP/AKtv1lP93D+w54/5rW//ABw9VS+8uusleve/de697917r3v3Xuve/de697917r3v3Xuve/de6sl+BO7v5au2MT2dH8++ruyexMtW5Daj9YT7ByG7aFcRj4KfPDdcWRG2+xdiwSvW1EtAY/OlUwEbaDHdg5lYPtqiX94RMxxppX514EfLqNOf7P3MuptrPt/uttbQqsnjiURnUSU8OmuGXgNdaFeOa4pYAe1v+E53FvjP8kGJIFhnuzb8kC/PyAHC3ufzb6XPsw8Xlz/lGk/a3/QfUffun7yH/TT7b/vEH/bJ0v8Atj+X78ONsfzivjJ8X8J1RV0nx37F+Pmf7A3fsZt99kVNVlM7Q7B+Qmbpsom5aneE276CeOt2Ji5/t6fIRUzSUxQxmOSVHvLt9mu8WtqsX+LtGSRU8aOeNa+Q8+i/aPcLnO69muaOaZ92B5jttxSKOXwoQFUy2ildAj8M4lcVKE0Na1AI/9DZl6o/7IT7+H/Z70f/AEN11/xT3zb5AP8A4Cp7tiuBuaf4dv6OJf8Ac63/ANL/AJ+iB+8SOl/Xvfuvde9+691737r3Xvfuvddj6+7p/aJ9vWm/s5f9If8AB1T9/NS/4v8A0B/4bnYX/u7wvvMn7pf+4nuF/wA1bP8A6tv1lP8Adw/sOeP+a1v/AMcPVUvvLrrJXr3v3Xuve/de697917r3v3Xuve/de697917r3v3Xuve/de65L+pf+DD/AHv37rx4Hrcg73I/4f3+Fp1LYfD7dVzqFh/xiX5ZG5N7AWN/9b2MZ/8Akv2X/NE/8dk6wy2H/wAR/wCdv+lzH/2kWHX/0bbBJIEMYdwjG7IGIRjxyVBsTx74TB3ClAx0nyrjoT9cPdevde9+691737r3Xvfuvde9+6912Pr7un9on29ab+zl/wBIf8HVP381L/i/9Af+G52F/wC7vC+8yful/wC4nuF/zVs/+rb9ZT/dw/sOeP8Amtb/APHD1VL7y66yV697917r3v3Xuve/de697917r3v3Xuve/de697917r3v3Xuve/de6lGtrGmWoarqTOieNJzPKZlQqyFFkLa1TSxFgbWJ9+qfXquhNJXQNPpTHX//0raffCXgSPMdCeoz173rr3Xvfuvde9+691PxNLDX5jC46pklhp8nmsPjJ5YAhmiiyWSpaGSWESBozLGlQSuoEXHPHs65c2yPeuYNj2eZ2WG6u4omYUqBJIqEiuKgGorivVXbSjMPIdLv5gbM258Z++epunMJms/uT/SZsfdm8nrM7Di43xy7ezuOxMNLTvjKOjWQSx5D1l1J1JcWB0jIn339iti9rtu2vctj3O6mglLh/HKEggjTp0IgpQ5qDkeVadJLW6eckMox6dBrcDk8f6/vGBQVki1Clcj5j5dLGykgHEqf8HVQH81IH+O9ANY6f7udhDVY2v8AxvCXF/pcX5/p7zG+6Uymz9wiCP7a0/aI3BH2g4PoesqPu4grbc8MwIXxbc/lpYV+yopX1x1VLY/77/b+8uyQME9ZKgFiAoqSK9de99UDKSQGFeu/eurdde99e697917r3v3Xuve/de697917r3v3Xuve/de69791sAkFgO0cev/TtU29n9v7vo/4jtLP4XdFCFDNUYDJU2TESkagaiGndqql4/EqIffD3mHlvmPlC4FlzVy7e7ZcjGm4idBxpiQjQ4r+IMQejzbNx27eoll2XcYbyCmDEwbHzANQfMggGnl06+yhVZ2VEUtIwqAMkgeYHp0soc6RqI4gZI+0Dh+fXvewjlSxQgfPH7AaE/l171JIA9TgH7D5/l173TrXTpgP+Pk2t/4dm1f/AHocb7FvIX/K8cof9LO2/wCrydNzf2Un+lP+DoW/5ow1fzEfhghpo61ZOpN7RyUc0RnhqoZOytoJNTzQjmWGWJmV1/Kk++iX3joYZ/6hw3Gn6Z9zjVwwBDI0kYZCD8QcHSRxIJp0VWZI8Ujjp6a/5j/zg+G38sf5TfH/AGLn/ivXdybl+S6YaTcGPx0m18L130n1Zhtxja+V39h9rVu3cjj917zy+UycjtQOKeSphxxC1tNcJNKMPs/7bW+7NukPI22eIyBSGhi8JAtSDHDoKF2JGptNcA6hShY+omoF8U/tz+3oE/5rPbvwF/lc/Jbpnsfsf4nZv5abw+SRnocV1bujcWHfpv40dR9eVWDp+yt69U9e7l2pn9p1W8t75jc9HUDEzJElVUY+Tx1+IiZhVibZuTeUuXBefuHluztDcymSUxRKpkf1enGn4RwWpoB0Z7bzFv8AtCzR7Tvd1aiUAP4UskeoDgGKEEgVJAOKk9Vt/wDCgz47dI/D7vf4x9o9E7Awm1uv/k5tHf8AU5vr/bifwHZ9LufrCq2LWrmcFgKI0Q2/S7swHYdNDV0lGaWnjeh8sSxTSys797sUFw3iW+mNvMUwf835dS9yV777zy5bvt3MVpLudgxw+sCdKilayVSXScgyAsOFStALDPhZmH+Tm/djYLH/APCfrrHYHwk33NjMTVd29gUe0v8ASZjcRW4hXxvZNM3Ym0sHnt57YNcyM0mKraqoajlNRBV1M0fhlVJaQq4hO2J4VOPaf8Oegzdc3bxc28u6Re5t+dyWpWI/URVzlQErEuOGdJ4UA6r07I/lqbLb+dW3wI2HW5XDdK7sbbnb1MkNXPX5jYvVGR2tkd4bs2nS5jM1ldWVU1FV7drsZiayqapqI46qkacVEiSNKSXO0RncoYI8Qvk/IDj/AJh1OXLfvDuae2W777uQ8berSkSMR2vI5Cxs2kACmrUw7dWlgKVwdjvfvz+VrhPnbt7+Udjf5dW1cpsKj3d1n1Nv75N7UrMLt7sDYXbvYMW2qzaFHt3LNg8j2FvjE4moz+LpdyZOv3LTzl5auFqOujpytWazR7XE8Vk1stWIAoM18s8f59RPs24+6m7WO687W3NFyVtkeRleU6GVQS+mKvhgAVICoADwpxARfzCfg/1z2X/Ot+M3wq6S2Fs7pDrbsH45bQ3xvVOsdqYjbsVPS0m+u9MlvncpoKKKnxj52TaOx4qOklkjKiYQKyuBpKTcNshlu7SGGMIrcaADAqT+fQt9vPc/e9o5R5s3nd9wmvZ7cjwvGkZyZHCoi1JJ0BjqIB4auHHo3sVJ0Xt35yUv8vrCfyTMhuD4b0eVw/Ue5PmTnumd65bP1++cvt6nmG98V2Hk9hzVtVsHAZ2vjxddnTuiKojZajIU8yxwR086/wCms4nS1G3gxnGrTX9rUr+degCOZuc91sr3mib3CePcYyXEH1Hh6hXKpCGC/MIEoeFOtdD59fHSg+Hvzb76+NeErKzIbQ2hk8DufrqsyVW1dk22Bv3b2N3Vgcdkqx4KeSsr9unJS4yWdl1TvRGUkl7kK7tZLZ3BWP8AszkdZX+0fO9zzny5HPuBB3KI6JCBQMR+KnlqFDQYzQdFQ9lXUsdd+6lgCAePXhltI40r+X28OuvoCTYAC5JIAAsSSSeAAB73WpoASfs4fM+g+3rxIGjILMcAZJp6KKn86U6W1B11vbI7FzfZkWAqafYGASkNVujIn7GhyD1mTo8THDt9ZV8+b8FTXq9RNEv20EKOzS3Gn2Vy7ztcO5Wu0m6Q30xNBqBA0qXyfhGFpQkZxx6C15znytY807RybJucf9Zr0yaIEYOdUcTymWZvhh7EKJHXU7lRTu6//9QtuPqqvEVqZHD1tfh8jG6yJX4mtqsZWLIp1KxqaOWCWQAi9mJH+HsX3tnZbpbfQbrYW1zt7V1pLEswaopwn1qDTFVAPz65y2011YzLcWd7LDKDUG3ZoGB9DRtLD5nJ4dGV2f8ALvuja5hhy+TxnYOOQgy0276JRlXUAARxblxQpK+IKBwXjm/xv7xq50+6H7K82Ga42rZ59g3FqkSWMjeHqP4ntpS0UleLCq0/COpf2D315+2V4kvriPc7MU7Z6LIB6CRAKkeWoHo1G0Pml1dm1hg3fitwbBr3uJahoDuXburgahkMYiZKlg+pJlpTb8n3inzj9yP3J2JJbzk/dtv5gsEbHb9JeIvlRZCY3YeoYDqadi+8RyhuEkce+20u2XxGHYfUQg/0iCP5L8qdGk23uXbW86RK/Z+4sJuqjdBJ5sDkafIOkZF9VRSRN99Si318sSW/PvFTmblbmfku7ls+b+Xb3bZ1/wCUiJkVs8Vlp4T/AO0c9TXtm67ZvduLvadyt7qE5rE6txzXSCWA86UwMeXUPcnaHXPUuW66r+y95YXZ6bp7A2Vg9p0GTqB/G92Zev3XiqKmott4SPVkcmgqJAJ6kItHSKC080YHsXezvK+/838/cuQ8tbZJdrbXUFxNKgPgQxJIrO0k9PCUhRhNRdjhVPSmZ0WN81BU0IBofsNKft6Bv/hQ52lujb3z8/lx4TY+93weJ3Nisxid6ybeyFHDW1+Lp+69gU9RhMjlYZGq8biKiVJo6uNWh8/jaN20o6++u25cucv7zebbf71tkN1cWbl7fxRqWOXykCYHiLTsc10HuoTToPiRkqqn4ui9f8KcaygyP8wX4Ry0VdRVkUPStfDNJS1lNOkEsXctVFKk7RysIDHLE6nXazIw+qtY5qeFMfb/AJPP/J1X59TP+FX2QxuW+QnwVfG5ChyKQ9Ud/iVqCspqsRFt0dcRL5TTySeMPJBIo1Wu0bAcq1vde6N1/PF3n0ViPlR/Im3B3fWYXMdM7a7E7HyfaEYrKPI43H7Z8nxgmXJ7kpaeeQy7WppYBU1yMrLU0EE6BXvpPuvdGo+avRPyT7A/mU/D/wCZea+e3X/WP8s3YOS6Uzu3top3ZkNobf3l2eu6aueh2xQ7Uwk1NtHuTLdxZatxlHj8hUZCoMWNqp4YoSsCx13vz60dWKEAeeOP+bquT5t/LnbHw0/4UpbD703pkjH1P/oC6u2Z2TkaCN8smL2hvjA782zUbk+2x8ktRJHtPL1VJkqhIo5amSkpJFiikd0VqlELK+gax59Ppc3UcMtrHcyLayULoGIRiuVLJwJB4Eio9fLoxvbn8v7oGu/mbbI/mM4T5xfGii+Nvc/ePR3ZMGBpt5U+e7H3N3hQ5XY2G2l151JS7aqcxhOxcb2turC0k7VMdXT1+M/iE6pRVUMAlJdcbYlxdwXXikFGBp606kvl33Rvtg5Q3zlA7PBPbXkEkaylmV4vEBBOkAq4AJpWhGPt6SX8x75XbM+HH/Ch/wCK3c/YGQSj2Jjfh5srbG/50p5a2oxW0t9dgfJHatbn1pqYmpkXbdTk4MlLHGsk8tPSSJFHI7Kh3dmSO7tZxGTEAQxHkDXP2DpjlT917jynzTsE+5w2+6yFJYRKwjWRoyp0B2ogZqFVBYZI8ujK/Jv45/zd+7u59294/wAvb+aPsHLfETs96LdeycTLunZMmO6z82KoVzeDxW5cN1R2FjNzbMWrheuoqta1auCCpNNLAzQCqqb3AvmYNaSpoPr/ALAPSTlyfke2glt+btsvPrVODEAaj5hnSh8vT59ap3yll7mrflf3XF8ie8ab5Fdy7IzFF1luXtbGSYWbB7iotmUEFBhzg5dv4fA46XHU9GwAb7WKcyFzOPNr9g/d5Lhp9FwwLLio4dZi+0G38u2+wpecvwyxRXHfokrrHkanIx/pvsx0D3+HsowMk0X18upc1VbQFJfyHmfsHE086cOn3bG19yb1ztLtjZ+DyG5dwVdnixmLh80kUBOn7uvncpS4ugQj1VFQ8cQH5J49pb6+stqgN9udwsNrQ0ZjQN/pfM+nlnor3ze9m5d2s75v+5R22zxtVmdgNQHFVB7nPlpUHPVkHT3wx23tr7TP9uy0O9dxp456faFG8j7HwsqsHT+JzgQ1G8K6L8hhFQq4uFlHPuGuYfcW+v45bPZC1vbH/RaUdx5ilT2fwtWpzgdYV+433mt7336zafb6L927MzFWu0XReTocaFdtRgQfhaMLIwJ1AY6O2fG0a07QUzUiU/2aURpaY0CUJjaE0K0Bi+yWiMDFPCI/FpJGm3uNwyiRpxEfHJqW1GtfUemc9YvaSX+pErreBq6wzeIxrq1tJXVrDZDcagH5df/VLN7G/XOLr3v3Xuu7+/AtqVtWRwwGH7Gx15C6B1SQoGOSoBP/ABoEDrLR1FTjaxcji6ytxWQQhlr8VWVONrgQeAauilgnZRb9LEr/AFHtu7it9xtbiy3K0guLWTikkaSJ86pIHUk+VVOn8PAdWs5Z9uufq9vuJILz/fsTtE/7EIUnz40J4jy6DXtbrHA905+q3hv7Lbrym962ljoJ92z5+ryFc1FBGsVPSGiyjVmOio4UjUeGnSmjZhqYFiW9ke3cq8u7NYttWxbRb7ftjSazHaoIVL/xMi9pb+Jss3nQY6lDZveTn7a2WO83cbjag1/xsa3+dXGkD7QMdFEynw4yG3Kisr9kz4PcK1AZpaapRcDm5QxN00y+XG1MpB+iypc/091l2maPUYiXXyJ4/t6ljZPfnYLzTDvW131lMePhqJoX+eNLKo41rjjno3/xp/kd/Oj5E9eUncnUXS22qfZ+46/OY6hyW5exdibar8hUYHLVmDyzfwmpzMmUgihydDLGrzRRiUJrTUhViWOjxuUdKMOpm2/ctu3eyt9y2m/jubCUEq6EkGhIIyB3AggjgCCK9Bb8m/5S/wAyvg/iavsXuv48ZTA7GaSmjyXZu0cnt/f2y8bLX1KUNKu5Mzs7JZaTaa1dfUR08L5WKijmnlSONnd1B12gVLfy6WkrQtqAQcdWP2U1V/aOiBUu2MDS1suSpqCnSrqReWdUXVIG55IHIPvXW+0gFTVT1Gq9mbfrngaso/uY6Rp3pKWaSSSkpHqnElU9NTOzQ07VDgGQoAXIub+/da6ErpfA9Qbf7N2BL2dQ5Wl6lO+dqTdpJtWiFZuGbYCZ2gfeEWDo0yGHabLTbfFQtOFqYG8rAhwbH37r3WwZ072J/wAJjPi531hvlpsXeXyy3/2B1/m498dc9KZvrLfWVwu0d5Y2q/ieAq8HU5LrjaEeUy22a+ONscc1u+rpI50SWaSZ1WVfde6px+d3zK3X/MQ+YnZvyv3LtBtgbezeMwewerdh1dRDX5XbPV2zkrI9vQbhrYNVLVbkzNZkazKZAQl6enq694IXkhiR29Vh8B/bw60yI2nWoYA/CwBXon0218ZKlVFEKmlpq8g19FS1MsVBXEDSv3lCGNLUAKSPWh4NvdWhjmBVo+4/wmnSuzvbvbpEmsbh42U1C1qn5qwYEfIBT/S6EXbO56XaNClEuJx6Y6NkUNSgUM+t2VFVUUNTzTSMQFWwLMQALn2QXPLiXRM0E7KwPFhVQPPNQB9pIA6nrlP7wu+bBax2O8cu213ZpnxLci2lFOFUJaJxx1HD8NPn1ZF0d8T96doUdBuvfdPnOrtk1YSopaTLY9Kff+46UgOsuKwdUSuDxtSpstZXqspveOnbg+4S5r55s+XLqXbdsaO83Fa1dGDQR+mpqd7VwUX4eOo9DvmL70vLlntqS8sbDLccwlTVboeHDb47XDr3SktUaY9PAF6qadWe7H2Fs3rTBjbuxdv0e38Y+hq14r1GVzM6gaqzcGZmDV2Yq5GGomRhErfoRPcG7jum47vcPc7lcmVm/A1TEvnRV8usOuauauYeedyk3jmzd5ru/atCSFSNSa+HHCP0kWudQHiV8+lb7Q4xTA9PIfIeg9B0HqkgVPAUH2eVT5n5nJ8+ve/de6//1izexv1zi697917r3v3Xuve/de69711ogMCGFQeu/e6vSgeg60yI9NRfHCjsAP8AajB/Pq6juHObm2//AMJuczX7T3XujZmZk7h2xjVz2ztwZbbGdgocp80cHjslSQZfCVdDkIabIY+okgnRZAs0MjI4KsQQ3cqH3JlbIqP8A6y35MuZbD2it7m2crKiTEEcQfGfpU/yPe+Ow95br7F+GPeu9d3d9dMdk9QbhzGGwvcWcyfZUuFejTE7f3bsn+J7urMrlZtg7x2jn5lmxU002Pp5aMCnhh+6qTK5uFnHAiSxCmc9IPann/dd/wBzvdk3i48R1iLxsR3drAMCRxFGHHPp59Vl/Ez+Shsz5Hdz/wAyrpPG9t7uxWb+IfYu6tldI4+nosRFS7okfcHa2L2RSdgZvLRZSSGmddoYuOpmpUEuiedybhPZc8JSOKWtVev5U6lzbd8TcN13ra3tGSa0ZKtUaXVw1CBxBGk1zTOPPoHu8/5WXW9L8k/h18KviF8ldofJP5J9pw9nYb5VS4PdW1M7198e92dZU+1K3PSZmLZ9NXZzZeJxlPVZxGosxNPlqyfECGKJKqQUvtoA8WBp0bLcQNI0Kyo0o4qHUMBwqVyTT0x0dGi/k2/y1t4d77v+BHXv8yHdGW+fuzNmVWcym0avr+hbrr+OY7F0+YyOEEdPilx0+bx2NnFXX4Gj3hW53HUIlqJYGWlqAmunc+fRBPgH/K1i+RHz97s+CHyZz25upN7dI7O3xmNwVWwqTDZd63ObT3LsTGY6bH1m4qERz7S3Tt7eaZXH1ZpVlqaSWncpH5CB7r3R7OlP5KXwc7J3tv34c5X+Yti6r+YjsLb+Wzm6erevMXQZzr3Zc0cryUeDmlzeBw1T2Fmdt0EtO+4KLGZmhyeOZ3M9HTIgZ/de6oyl+HXyHpu/+1fjVU7Mjg7C6V3rk9k9kZqpqaij6/29NQT6aXPPuero6dq3Cbix0kNfi0hgatraKphkECa+A5zNzXsHKlil7vV3oZ2okKkNNIR5qowqepbNK+fTM08cC6pDn06tU6C+GXVvSMlBuTKLF2b2dS2lTd+ex6JgtvVRFm/uRtSpM9Nj3hJ0rXVf3Fc9gy+E8e8XebvdPf8Amx7iCzl+k2OtPCQtWT08SvFT+JOBx6dE9xcvOHQAeEfUV+wgeo8ujfSSyTO8szvLLI5eSWR2eSRz9Xd2JZ3P5JN/cZoixjSgovp5D7PQfLy9ekoGFBzQU6x+7db/AMHXve+vde9+691//9cs3sb9c4uve/de697917r3v3Xuve/de697917q9bdHVnZfc/8Awngn6/6j2Du7szfOS7iwOQx+0Nj4LIbl3JXUO3/mPic7m6qiwuKgqchVxYvD46epm8UbmOGJnI0qSA5csF3JmY0FR/gHWWnJ9tPd+0MFtbRM87xygKBUk+O/AdCb/LP+NuV+Bm1u4Pnh82aeLojY/X/U9fiMNRb0qoabcdPjKyoxGT3DnKvb9PLLWUuWyc+JpcNhMU98vk66rkhjpA8lIahzcbqOdY4YTqzU/wCbou9qOSdz5buN15h3+H6ctGUjRiNWkkMzsBXTwCqCdR7qqBpJDb+QL2Lujt3ef8zv5E5+jn23uPvfP47uf+Fq4Wo25/fXdPe+5sZiopUJGrA0tfFTo4Jv4Qbn6+093EY4LVT8/wDJ0J+R92i3fmXna5gpoDQCv/OXqvH/AITpbl2J1r8leqavc0tFSZTtrrreuzcfuDMVKiet37uD+CbkoTUZGsk1TZjcRwNTRQl3M1VV1ixLqklClZdRf7r0KKMEE/Z0AOSt4Le6d+m4XJJkiljj1EUDalYAcMkKQPM1p59G/wDjV/LN702p/PC7O7o3V1RvfHYfF/KHuT5H0XfFRS5Km2VuPrrsabeeU21i6Tc0Yqdu5zNVFNuyDCy4mGUZCk8crSxRQwuwRH6U2df+JH2/5Ps6kmOfn2Ln02cUhbk90ZpNaAqopVRG/k2ugKippU4HQt/CveG1u6P+FJHzs7l64zWJzmwKXpCv6mTK40tJDmt2dY4f45bG3fX0VZHro8hR0G6dr1+PE0bFZVpFdCyMGKdoHWFZz8JNOhLb80WVzzHc8spETdRw+LrBBWgKqVI4ggsKHhg9A/8ABD+Uh8kuvf5zfenyo7RxO4to7V298p/kf3Ns/cOOx9TLt7feye3cl2LNtypk3zXEUuTmy2H3zBT1GGoWmq6RhL94Y1i8bBiXdN3O+221WezE7YFLzXUh0hcdscKjEhdqamJBQA44dH5eTxFRU7K5J9KHh6nV/LoPe8Oz8H3J/ME+cm/djVlPkOvl7O21sjE5PHsGxma3B1Z1psjrHeWWpJY1FNXRtu3aVdDHVRmRKiGFJEdkZT7xx95ZrabmFfBI8ZUCkjjgcK+leiq/oZVPmOsd/cQMdRBIyOkXXveuvde9+691737r3Xvfuvdf/9As3sb9c4uve/de697917r3v3Xuve/de697917oadq/Lj5udVbTxfX/AEZ8qd+dSbDxFRlKug2tgsNsXJ0FNU5rIVGVyksMu5NpZutj+7yNVJMVEukO7FQLn2hnsYZ3MjDuPUjcue5e/wDLe3R7XaSA2iE6QQDpqSTTFckk8fPoA+2Mv3X8j81ic58oPkH2138+AqVrcDhN+bqrarZ2Dr1R4zkMLseiNDs7EZGSKQo9RTUEU0ielmIAHv0VhBEdQXPW969zuZN5haCS4KRniBj/AAdCZsLuPvrpfGbixnQPcu8OmE3fSYzH7pk2a2NjfOUGHGTXG01V/EMdXhFo1zNUEaMI48zc/Szs9tFcBQ68OHRLy3zlvPK8t3Jt1wR49NYwdWmtCa14VNPt6Brbm0MdtvbWO2xQtLHSYuKFKSaKR4amnkpijQVEE8bLLBUQyRhkdSGVgCCCPbojUJ4ZFVp0ST7pdTbi25hytyW1VGKGtejBby+Vvz23vser6szHzh7+k63yOMODyWGi3FRUu48lhZE8NTjMl2PSYyDsnI09dTFoanz5eRqqF2jmLozKUR223LagvUix+7/NS2YtXuNTaaajTV+Z4k/MmvRz/wCSXuno74vfJyqynYO/uu+muv6PozfWFj3P2Ju3b2xNtfxSp3N17U0uPfO7lr8Xilr6qmoJ5I42lDyLE5UGx9tbjDS2RIkJ7xw+w9HHtFvYm5zv73dbyNGks3AZ2C1YyRnSGY+gJC18uGOkfF3B8n+x5fkzsLZHzP7goPjvuT5JfIiXaOI2bvGlrMTkes9x9ubxyOFo9j9hwU9VvDHbDyuCqIjRU+My0OPNBNoiQQyFWxP5y9yd72bfdz2qymBt1lZRwqvGorx4/PHWTE16wKeGwMbVoR5igIoenLrvrzbHWG18dtLaePhx2JxsKQwwwoqA6ABqbSBcm3uDb+/udyuZLq6kLSsfPpAzFzUnPS59ouq9e9+691737r3Xvfuvde9+691//9Es3sb9c4uve/de697917r3v3Xuve/de697917r3v3Xuve/de697917r3v3Xuve/de6b8pQUeSoaimrqaKqp3ik1RTKHQ+g/VTwfbkIBmhBFRrH+HrxlkhSSSJyrhTkfZ1ZPsXF4/E7N2tS42jgoqYbdwrCGnjEcYZsdASdK8XJPvmnzY7PzfzTqatN0uQPsEr9Zv7CzPsPL7uasbWMn/nEnSp9kXRv1737r3Xvfuvde9+691737r3Xvfuvdf/Ssl+MsUR/ku/OGQxRmQdxYi0hRS40P0Ro9RGr0eZ7f01G31PsQz/8lS1/0v8A0F1ifyyB/rNc7mgr9Yv/AGq9Ug+zbqEuve/de697917r3v3Xuve/de697917r3v3Xuve/de697917r3v3XusU/8AmJv+WUn/AEIfbsH9vD/px/h6bm/spf8ASn/B1ZXtb/j1dr/+G3hP/dbT++Z/NX/K381/9LW5/wCrsnWcPL//ACr/AC9/zyRf9Wk6evZL0c9e9+691737r3Xvfuvddj6j/XHv3Xur5+yIYV/mZdARrFEI36HzKvGI0CMo2L3ZEFZANLL4lC2ItpAH095N7uq/68PK40in7sf/AKs3fRu/+58P+l/yN1//07E/gl358NcV8Ie9vi/8pe19y9dDtbtT+OMm09q7sy+eO3abDdc1FFksdlcXsfeO36SQ5zaDwyRVMbS+MEiOzK4EV3Fcm7hnt4w2lfPhXPzHr1iPyNzFyVDyVvvK3NO8vbPdXeqiI7SaQsJBFI5FB1R0IYVp5Zr11/oc/kff95YfJD/0Fc9/9zx794u6/wDKOn7R/wBBdX/c/sj/ANNZuX/ON/8Atk6rs+Vu3PjBtfs2jxvxJ3/vHsjq59pYerrNwb4oa3H5mLd81XlVzGMSCu2bsaY0VLRR0jIwomQvI4E0gHpW27TtHW4QLJXy9P2nqPOarbli13NI+U7+a52vwlJeUEN4lW1ChjiNANP4eJOT0Wf2o6DXXvfuvde9+691737r3Xvfuvde9+691737r3XvfuvdYp/8xN/yyk/6EPt2D+3h/wBOP8PTc39lL/pT/g6sr2t/x6u1/wDw28J/7raf3zP5q/5W/mv/AKWtz/1dk6zh5f8A+Vf5e/55Iv8Aq0nT17Jejnr3v3Xuve/de6NN8dNs/FHcFFu1/kl2JvfY1dS1OGXaEO0KCtrUyVNNHkTmpK77XZO7VR6WSOmEep6e4kawfnSNOU7Pki6jvjzdu1zbSqU8IRKTqB1a60hl4dtMrxPHyfhW3YN47kHyp/xR6Mget/5XPFvkB3UOQbjA5X8EEjnp08EC3sWnafZcUH9atxr/AM02/wC2Tp/RYf7+b/V/tehB3t8nuhsx88en+4sfveafq3avV2T2vnNyHbe64pqPJ1G2O0cfDRrh5sDHnKqVqjclHH5IqV4Q0ty2hHZTXcec+WLj3N2Hf4txY7LBZtE8nhyghzHcgKEKayf1F4KRmvAEi7XEJu45Q/6YWhND6H5fPr//2Q=="
	local AXIS = "x" -- axis to align planes on
	local mode = "none" 
	local mat = "standard"
	local planes = #() -- filled with planes for sorting
	-------------------------------------------------------------------------------------------------
		
	fn base64str_to_dotnet_image str = -- https://codebeautify.org/image-to-base64-converter
	(
		ConvertClass = dotNetClass "System.Convert"
		ImageClass = dotNetClass "System.Drawing.Image"
		
		byteArr = ConvertClass.FromBase64String str
		memstream = dotnetobject "System.IO.MemoryStream" byteArr
		DecodedImg = ImageClass.fromstream memstream
		memstream.close() ; 
		
		DecodedImg
	)

	on Drop4Side open do
	(
		pb.AllowDrop = on
		pb.image = base64str_to_dotnet_image bmLogoBase64String
		
		if $Drop4Side_001 != undefined  then 
		(
			Frozen_switch = $Drop4Side_001.isFrozen
			if Frozen_switch == true then ( Freeze_tex.state = on )
			else ( Freeze_tex.state = off )
			
			if $Drop4Side_001.backfacecull == on  then ( back_face_cull.state = on )
			else ( back_face_cull.state = off )
		)
		if $Drop4Side_Box != undefined  then  
			(
				h_spn.value = $Drop4Side_Box.height 
				if $Drop4Side_Box.isHidden == true  then  (hide_hBox.state = on ) else (hide_hBox.state = on )
			)
		
	)
	
	
	on pb DragOver s e do
	(
		e.Effect = if e.data.ContainsFileDropList() then e.Effect.Move else e.Effect.None
	)
	
	on pb DragDrop s e do
	(
		if e.data.ContainsFileDropList() do
		(
			data = e.data.GetFileDropList()
			files = for k=0 to data.count-1 collect data.item[k]
			
			-- FILTER BY FILE TYPE
			for f in files where maxOps.canImportBitmap f do
			(
				if (doesFileExist f) do
				(
					-- CREATE DIFFUSE MAP				
					
					bmt = BitmapTexture filename:f
					bmt.coords.realWorldScale = false -- requested
	
					difMap = bmt
					cc = Color_Correction map:bmt gammaRGB:1
					cc.lightnessmode = 1 -- enables "Advanced" options, so gamma setting has an effect
					difMap = cc
	
					-- CREATE MATERIAL
	
					theMat = Standard  twosided:true name:(uniqueName "Ref_Plane_Mat") showInViewport:true --selfIllumAmount:100
					theMat.diffuseMap = difMap
					
					-- CREATE PLANE
					pln = Plane width:(bmt.bitmap.width*1) length:(bmt.bitmap.height*1) material:theMat lengthsegs:1 widthsegs:1 name:"Drop4Side_001"
					append planes pln -- 					pln.backfacecull = on
					rotate pln (angleaxis 90[1,0,0]) 
					
	
					x_min_value =  pln.min.x
					
					
					rotate pln (angleaxis 90[0,0,1]) 
					pln.pos.x = x_min_value
					pln.pivot = [0,0,pln.min.z]
					pln.pos.z = 0
					
					pln.pivot = [0,0,0]
					
					maxOps.cloneNodes pln
					rotate pln (angleaxis 90[0,0,1])
	
						
					maxOps.cloneNodes pln
					rotate pln (angleaxis 90[0,0,1])		
	
			
					maxOps.cloneNodes pln
					rotate pln (angleaxis 90[0,0,1])
					
					
	
	
				)
			)
			
	
			select planes
			max zoomext sel all
			completeRedraw()
			planes = #() -- CLEAN UP
			viewport.SetShowEdgeFaces True
			actionMan.executeAction 0 "340"  -- Tools: Show All Grids Toggle 
		)
	)
	
	on h_spn changed val do
	(
		if $Drop4Side_Box == undefined then 
		(
			Box length:10 width:10 height:50  pos:[0,0,0] name:"Drop4Side_Box"
		)
		$Drop4Side_Box.height = h_spn.value
	)
	
	on hide_hBox changed state do
	(
		if $Drop4Side_Box != undefined then 
		(	
			if $Drop4Side_Box.isHidden == true then
			(
				unhide $Drop4Side_Box	
				hide_hBox.state = off
			)
			else
			(
				hide $Drop4Side_Box	
				hide_hBox.state = on
			)
		)
	)
-- 	
-- 	on hide_hBox rightclick do
-- 	(
-- 		if $Drop4Side_Box != undefined then 
-- 		(	
-- 			unhide $Drop4Side_Box	
-- 			hide_hBox.state = off
-- 		)
-- 		
-- 	)
	
	on Sel_Plane pressed do
	(
		if $Drop4Side_001 != undefined  then 
		(
		sel =  #( $Drop4Side_001, $Drop4Side_002, $Drop4Side_003, $Drop4Side_004)
		select sel
		)
		
	)
	on Freeze_tex changed state do
	(
		if $Drop4Side_001 != undefined  then 
		(
			Frozen_switch = $Drop4Side_001.isFrozen
			sel =  #( $Drop4Side_001, $Drop4Side_002, $Drop4Side_003, $Drop4Side_004)
			if Frozen_switch == true then
			(	
				for obj in sel do 
					(
						obj.showFrozenInGray = off
						unfreeze obj 
					)
				maxOps.hideFrozenObjects = false
				Freeze_tex.state = off
			)
			else
			(
				for obj in sel do 
					(
						obj.showFrozenInGray = off
						Freeze obj 
					)
				maxOps.hideFrozenObjects = false
				Freeze_tex.state = on
			)	
		)
	)
	

	
	on back_face_cull changed state do
	(
		if $Drop4Side_001 != undefined  then
		(
			sel = #($Drop4Side_001, $Drop4Side_002, $Drop4Side_003, $Drop4Side_004)
			if $Drop4Side_001.backfacecull == off  then
			(
				for obj in sel do
				(
					(	obj.backfacecull = on )
				)
				back_face_cull.state = on 
			)
			else
			(
				for obj in sel do
				(
					(	obj.backfacecull = off )
				)
				back_face_cull.state = off
			)
		)
		
	)
	
	on visibility_sld changed val do 
	(
		if $Drop4Side_Box != undefined and $Drop4Side_001 != undefined  then 
		(
			sel = #($Drop4Side_001, $Drop4Side_002, $Drop4Side_003, $Drop4Side_004, $Drop4Side_Box)
			for obj in sel do
			(
				obj.visibility = Bezier_Float() ;obj.visibility.controller.value = val ;visVal.text = ((obj.visibility.controller.value)as string)
			)
		)
		
	)
		
)

rollout Marmoset_Renamer "Marmoset_Renamer" width:210 height:400
(
	Group ""(
	button 'Renamer_low' "Low" across:2
	button 'Renamer_high' "High"
	button 'Pos_Tester' "POS_Tester"

	)
	

	on Renamer_low pressed do
	(
		sel = selection as array
		total_value = #()

		for obj in sel do 
		(
			obj_value = #()
			append obj_value obj.max.z
			append obj_value obj.name
			append total_value obj_value
		)

		fn sortByNameOrCount arr1 arr2 type: maxtomin: =
		(
			local first, second
			first = arr1[1] ; second = arr2[1]
			
			case of 
			(
				(first < second): if not maxtomin then -1 else 1
				(first > second): if not maxtomin then 1 else -1
				default:0
			)
		)

		qsort total_value sortByNameOrCount maxtomin:true
		multiple = 255 / $.count 
		j = 1 

		for i in total_value do
		(
			--rename
			obj_name = getNodeByName i [2]
			select obj_name
			obj_name.name = j as string + "_low"
			--color
			count_color = j * multiple
			obj_name.wirecolor = color  0 count_color 0
			
			
			j += 1
		)
	)
	on Renamer_high pressed do
	(
		sel = selection as array
		total_value = #()

		for obj in sel do 
		(
			obj_value = #()
			append obj_value obj.max.z
			append obj_value obj.name
			append total_value obj_value
		)

		fn sortByNameOrCount arr1 arr2 type: maxtomin: =
		(
			local first, second
			first = arr1[1] ; second = arr2[1]
			
			case of 
			(
				(first < second): if not maxtomin then -1 else 1
				(first > second): if not maxtomin then 1 else -1
				default:0
			)
		)

		qsort total_value sortByNameOrCount maxtomin:true
		multiple = 255 / $.count 
		j = 1 

		for i in total_value do
		(
			--rename
			obj_name = getNodeByName i [2]
			select obj_name
			obj_name.name = j as string + "_high"
			--color
			count_color = j * multiple
			obj_name.wirecolor = color  0 0 count_color
			
			
			j += 1
		)
	)
	on Pos_Tester pressed do
	(
		sel = selection as array 
		clearListener()

		for j=1 to sel.count/2 do
		(
		low_name = j as string + "_low" as string
		high_name = j as string + "_high" as string 
			
		low_node = getNodeByName low_name
		high_node = getNodeByName high_name
			
		low_center = (low_node.max + low_node.min)/2
		high_center = (high_node.max + high_node.min)/2

		low_abs_value = low_node.max - low_node.min	
		high_abs_value = high_node.max - high_node.min	

		x_pos_value = abs (low_center.x - high_center.x)
		x_pos_result = x_pos_value / low_abs_value.x
		print x_pos_result

		if x_pos_result > 0.01 then low_node.wirecolor = color 255 0 0 
		else if x_pos_result > 0.001 then low_node.wirecolor = color 255 125 0 
		else if x_pos_result == 0 then low_node.wirecolor = color 0 255 0 

		)
	)

)

rollout Display_Tools "Display" width:210 height:400
(

	Group "Viewport Callback" 
	(
	button 'NDisp' "Object name Callback" width:180 
	button 'SDisp' "Snap Status Callback" width:180 
	button 'oeDisp' "OpenEdge Count Callback" width:180 
	)
	
	Group "Propeties" 
	(
		button 'Freeze_tex' "Freeze on Tex" width:180 
		button 'disp_box' "Display Box" width:180 
		button 'B_Face' "BackFaceCulling" width:180 
	)


	Group "Shade" 
	(
		button 'uv_seam' "UV_Seam" width:40  across:3  align:#left
		button 'flat_shade' "Flat" width:40  align:#left
		button 'btn14' "Hard Edge"width:60 align:#left
		
	-- 		button 'default_shade' "Default" width:60  		
	-- 		button 'wire_shade' "Wire"

	
	)
	Group "VertexFN"
	(
		button 'V_Tick' "V.ticks" width:50 across:3 
		button 'V_Size' "V.size" width:50 
		button 'V_Color' "V.color" width:50 
	)

	
	Group "Opacity"
	(
		label 'visVal' "1" align:#right
		slider 'visibility_sld' align:#left range:[0,1,1] type:#float scale:0.01
	)

	Group "Lighting" 
	(
		button 'Light_1_btn' "1 Light" width:80 across:2 
		button 'Light_2_btn' "2 Light" width:80 
	
	)
	Group "Selection" 
	(
		button 'Highlight_btn' "Highlight" width:80 across:2 
		button 'Bracket_btn' "Bracket" width:80
	)
	

	
	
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
				
				gw.text obj.center (text) color:obj.wirecolor
				
				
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
	on B_Face pressed do
	(
		if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
		(
			sel = selection as array
			for obj in sel do
			(
				if  obj.backfacecull == on then
					(obj.backfacecull = off)
				else  if obj.backfacecull == off then 
					(obj.backfacecull = on)
			)
		)	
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
	on flat_shade rightclick do
		(actionMan.executeAction 0 "63566")  -- Views: Default Shading
	
	on default_shade pressed do
		(actionMan.executeAction 0 "63566")  -- Views: Default Shading
	on wire_shade pressed do
		(actionMan.executeAction 0 "369")  -- Views: View Edged Faces Toggle)
	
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
	
	on btn14 pressed do
	(
	if $.hardedgedisplay == 0 then
		($.hardedgedisplay = 1)
	else if $.hardedgedisplay == 1 then
		($.hardedgedisplay = 0)
	)
	on Highlight_btn pressed do
		(
			max create mode
			actionMan.executeAction 0 "470"
		) 
	on Bracket_btn pressed do
		(actionMan.executeAction 0 "370")  -- Tools: Viewport Selection Show Selection Bracket Toggle
	on Light_2_btn pressed do
		( (NitrousGraphicsManager.GetActiveViewportSetting()).DefaultLightMode = #TwoLights)
	on Light_1_btn pressed do
		( (NitrousGraphicsManager.GetActiveViewportSetting()).DefaultLightMode = #OneLight )
)


rollout Export_Option "Export" width:210 height:400
(
	

	button 'obj_n_exp' "obj name export" pos:[101,3] width:95 height:21 across:3 align:#left
	button 'max_n_exp' "max name export" pos:[6,3] width:95 height:21 across:3 align:#left
     ------------------------------------------------------------------------------------------------------------Exp opt
	button 'Eprpt' "Prompt" pos:[6,34] width:44 height:21 across:3 align:#left
	button 'chkchk' "chk" pos:[49,34] width:44 height:21 align:#left
	checkbox 'vt_chk' "vt" pos:[94,37] width:32 height:16 align:#left
	checkbox 'nm_chk' "vn" pos:[126,37] width:32 height:16 align:#left
	checkbox 'chk_FlipYZ' "FlipYZ" pos:[6,55] width:48 height:16 align:#left
	checkbox 'chk_crMat' "ExMat" pos:[6,70] width:48 height:16 align:#left
	checkbox 'chk_smt' "smt" pos:[158,37] width:38 height:16 align:#left
	checkbox 'chk_exMat' "CrMat" pos:[61,71] width:48 height:16 align:#left
	checkbox 'chk_Line' "Line" pos:[61,56] width:48 height:16 align:#left
	checkbox 'opt_v' "v" pos:[113,70] width:28 height:16 align:#left
	checkbox 'opt_n' "n" pos:[139,70] width:28 height:16 align:#left
	checkbox 'opt_t' "t" pos:[167,71] width:28 height:16 align:#left
	label 'optimize_lbl' "optimize" pos:[132,57] width:43 height:13 align:#left

     ------------------------------------------------------------------------------------------------------------ End of Layout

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
	on Export_Option open do
	( 
	ChkObjExpOpt() 
	)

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

rollout ETC "ETC" width:210 height:400
(
	button 'edge_split' "edge.split" pos:[69,132] width:60 height:16 align:#left
	button 'invert_weld' "invert.weld" pos:[131,132] width:60 height:16 align:#left
	button 'uv_split' "uv.split" pos:[7,132] width:60 height:16 align:#left

	button 'stk_off' "Stack Off" pos:[5,115] width:80 height:16 align:#left

	button 'sphere_create' "sphere" pos:[134,59] width:58 height:16 align:#left
	button 'quadsphere_create' "q.sphere " pos:[134,74] width:58 height:16 align:#left
	button 'box_create' "box" pos:[71,59] width:58 height:16 align:#left
	button 'cylinder_create' "cylinder" pos:[8,75] width:58 height:16 align:#left
	button 'line_create' "line" pos:[71,75] width:58 height:16 align:#left
	button 'plane_create' "plane" pos:[8,59] width:58 height:16 align:#left

	button 'Morp_name' "Morp.name" pos:[67,98] width:58 height:16 toolTip:"obj.name = _Morf" align:#left
	button 'Morp_modif' "Morp.modif" pos:[127,98] width:58 height:16 toolTip:"add Modfier Morpher" align:#left
	button 'Morp_del' "Morp.del" pos:[7,99] width:58 height:16 toolTip:"Morpher modifier delete" align:#left

	button 'create_folder' "create folder" pos:[3,5] width:35 height:49 toolTip:"All($*) mesh triangle count export TXT file" align:#left
	button 'TCE' "Tri " pos:[39,5] width:35 height:25 toolTip:"All($*) mesh triangle count export TXT file" align:#left
	button 'XCE' "xView" pos:[39,30] width:35 height:25 toolTip:"xView test Export / isolate vertex / open edge / " align:#left
	button 'VCE' "VnVt " pos:[75,5] width:35 height:25 toolTip:"vertex normal(vn) and vertex texture(vt) count" align:#left
	button 'vt_Test' "vt test " pos:[75,30] width:35 height:25 toolTip:"vt Broken Test" align:#left
	button 'RL_Test' "R/L" pos:[111,5] width:35 height:25 toolTip:"left right test" align:#left
	------------------------------------------------------------------------------------------------------------ End of Layout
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
	------------------------------------------------------------------------------------------------------------End FN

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
	on box_create pressed do (Box length:50 width:50 height:50 pos:[0,0,0] isSelected:on )
	on cylinder_create pressed do(Cylinder radius:50 height:30 pos:[0,0,0] isSelected:on)
	on line_create pressed do (StartObjectCreation Line)
	on plane_create pressed do (Plane length:50 width:50 transform:(matrix3 [1,0,0] [0,0,1] [0,-1,0] [0,0,0]) isSelected:on)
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
)

gui_handle = newRolloutFloater "MS_CUI" 210 400

addRollout MS gui_handle rolledUp:false border:true
addRollout VCSG gui_handle rolledUp:true border:true
addRollout Drop4Side gui_handle rolledUp:true border:true
addRollout Marmoset_Renamer gui_handle rolledUp:true border:true

addRollout Display_Tools gui_handle rolledUp:true border:true
addRollout Export_Option gui_handle rolledUp:true border:true
addRollout ETC gui_handle rolledUp:true border:true

cui.RegisterDialogBar gui_handle minSize:[210, 0] maxSize:[800, 800] style:#(#style_titlebar, #cui_floatable, #cui_dock_left, #cui_dock_right, #cui_handles) escapeEnable:false
cui.dockDialogBar gui_handle #cui_dock_left

)

)

)