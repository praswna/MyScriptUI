macroScript MS_CUI
category:"0_MS"
toolTip:"MS_CUI"


(
global ScriptRepository = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/1_MacroScriptRepository/"
global ScriptCUI = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/0_MS_CUI/"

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

rollout MS "MS_CUI" width:210 height:791
(
	button 'node_lock' "Node Lock" pos:[8,129] width:87 height:16 align:#left
	button 'SIC_btn' "SIC" pos:[110,704] width:42 height:30 align:#left
	button 'VCSG_btn' "VCSG" pos:[4,704] width:42 height:30 align:#left
	button 'Drop4Side_btn' "Drop4Side" pos:[48,704] width:60 height:30 align:#left
	button 'TB_btn' "TB" pos:[154,704] width:42 height:30 align:#left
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
	GroupBox 'open_forder_grp' "open forder" pos:[3,640] width:193 height:53 align:#left
	button 'open_root_folder_0' "Root" pos:[52,656] width:35 height:17 align:#left
	button 'open_root_folder_1' "-1" pos:[30,656] width:15 height:17 align:#left
	button 'open_root_folder_2' "-2" pos:[9,656] width:15 height:17 align:#left
	button 'open_scrpt_folder' "Scrpt" pos:[105,656] width:35 height:17 align:#left
	button 'open_scrpt_startup_folder' "Start Up" pos:[145,656] width:45 height:17 align:#left
	button 'open_dropbox_scipt' "DropBox/Script" pos:[105,673] width:85 height:17 align:#left
	button 'autoback_btn' "autoback" pos:[9,673] width:78 height:17 align:#left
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
		( fileIn(ScriptCUI + "SIC_CUI.ms") )
	on VCSG_btn pressed do
		( fileIn(ScriptCUI + "VCSG_CUI.ms") )
	on Drop4Side_btn pressed do
		( fileIn(ScriptCUI + "Drop4Side_CUI.ms") )
	on TB_btn pressed do
		( fileIn(ScriptCUI + "TB_CUI_04.ms") )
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
	on open_dropbox_scipt pressed do
	(
		rootdepth = 0 as integer
		rootpath = ""
		script_path = scriptsPath
		theFS = filterString script_path "\\"
		theNewPath = ""
		for i = 1 to theFS.count-rootdepth do theNewPath += theFS[i] + "\\"
		
		shelllaunch "C:\\Users\\user\\Dropbox\\MyScriptUI\\Script" ("/e," + theNewPath)
		
	)
	on autoback_btn pressed do
	(
		rootdepth = 0 as integer
		rootpath = ""
		script_path = scriptsPath
		theFS = filterString script_path "\\"
		theNewPath = ""
		for i = 1 to theFS.count-rootdepth do theNewPath += theFS[i] + "\\"
		fPath = "C:/Users/" + sysInfo.username +  "/Documents/" +"/3ds Max " + (MaxVersion())[8] as string +"/autoback/"
		shelllaunch fPath ("/e," + theNewPath)
		
	)
)

gui_handle = newRolloutFloater "MS_CUI" 210 400

addRollout MS gui_handle rolledUp:false border:true

cui.RegisterDialogBar gui_handle minSize:[210, 0] maxSize:[800, 800] style:#(#style_titlebar, #cui_floatable, #cui_dock_left, #cui_dock_right, #cui_handles) escapeEnable:false
cui.dockDialogBar gui_handle #cui_dock_left

)

)

)