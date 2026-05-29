
/*
■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■ 
■■■■■■■■■■■■■■■■■					Top				■■■■■■■■■■■■■■■■■■■■ 
■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■ 
*/

(
global MaxTUI_Top    
try (cui.unregisterDialogBar MaxTUI_Top) catch()
try (destroydialog MaxTUI_Top) catch()  
rollout MaxTUI_Top "MaxTUI_Top" width:1600 height: 30(
	
	local btnColor = (color 110 110 110)
	local iconSize = [25,25]
	local snapcolor = (color 100 170 100)
	local wSize = 30
	local hSize = 30	
	checkbutton 'MyScript_Popup' "MyScript ::" pos:[10,0] width: wSize height: hSize  align:#left checked: true highlightColor: btnColor  iconName:"StateSets/MaxScript"  iconSize: iconSize tooltip:"MaxScript" 
	checkbutton 'MiniScript_Popup' "MiniScript ::" pos:[40,0] width: wSize height: hSize align:#left checked: true highlightColor: btnColor   iconName:"StateSets/Script"  iconSize: iconSize tooltip:"MiniScript" 
	checkbutton 'Material_Popup' "Material ::" pos:[70,0] width: wSize  height: hSize align:#left checked: true highlightColor: btnColor  iconName:"MainUI/Material"  iconSize: iconSize tooltip:"Material" 
	checkbutton 'OpenForder_Popup' "OpenForder ::" pos:[100,0] width: wSize height: hSize  align:#left checked: true highlightColor: btnColor  iconName:"CivilView/Open"  iconSize: iconSize tooltip:"OpenForder" 
	checkbutton 'RenderUV_Popup' "RenderUV ::" pos:[130,0] width: wSize height: hSize  align:#left checked: true highlightColor: btnColor  iconName:"EditUVW/DrawTextureVerticesInUV"  iconSize: iconSize tooltip:"RenderUV" 
	checkbutton 'Display_Popup' "Display ::" pos:[160,0] width: wSize height: hSize  align:#left checked: true highlightColor: btnColor  iconName:"MassFX/DisplayOptions"  iconSize: iconSize tooltip:"Display" 
	checkbutton 'Selection_Popup' "Selection ::" pos:[190,0] width: wSize height: hSize  align:#left checked: true highlightColor: btnColor  iconName:"StateSets/DisplayAsBox"  iconSize: iconSize tooltip:"Selection" 
	
	checkbutton 'Snap_Grid' "Grid" pos:[650,0] width:wSize height:hSize checked: false highlightColor:snapcolor iconName:"SnapTools/MaxSDK/Grid/GridLines" tooltip:"Grid"  iconSize:iconSize
	checkbutton 'Snap_Ver' "Ver" pos:[680,0] width:wSize height:hSize checked: false highlightColor:snapcolor 	iconName:"CommandPanel/Modify/ModifierStack/VertexStack" tooltip:"Vertex"  iconSize:iconSize
	checkbutton 'Snap_Edge' "Edge" pos:[710,0] width:wSize height:hSize checked: false highlightColor:snapcolor iconName:"CommandPanel/Modify/ModifierStack/EdgeStack" tooltip:"Edge"  iconSize:iconSize
	checkbutton 'Snap_Face' "Face" pos:[740,0] width:wSize height:hSize checked: false highlightColor:snapcolor iconName:"CommandPanel/Modify/ModifierStack/FaceStack" tooltip:"Face"  iconSize:iconSize
	checkbutton 'Snap_Mid' "Mid" pos:[770,0] width:wSize height:hSize checked: false highlightColor:snapcolor iconName:"SnapTools/MaxSDK/Xmesh/Midpoint" tooltip:"Midpoint"  iconSize:iconSize
	
-- 	checkbutton 'Ribbon_Popup' "Ribbon ::" pos:[880,0] width: wSize height: hSize  align:#left iconName:"MainUI/ToggleRibbon"  iconSize: iconSize tooltip:"ToggleRibbon" 
	
	checkbutton 'PickNode_btn' "PickNode_btn ::" pos:[880,0] width: wSize height: hSize  align:#left iconName:"EditUVW/SelectByElement"  iconSize: iconSize tooltip:"PickNode_btn" 
	checkbutton 'PrimitivePlane_btn' "PrimitivePlane_btn ::" pos:[910,0] width: wSize height: hSize  align:#left iconName:"EditUVW/PlanarMap"  iconSize: iconSize tooltip:"PrimitivePlane_btn" 
	
	
	checkbutton 'Ribbon_btn' "ToggleRibbon"pos:[970,0] width:wSize height: hSize align:#left  iconName:"MainUI/ToggleRibbon"  iconSize: iconSize tooltip:"ToggleRibbon" 
	checkbutton 'Interface_Popup' "Interface ::" pos:[1000,0] width: wSize height: hSize align:#left  iconName:"CommandPanel/Display"  iconSize: iconSize tooltip:"Interface" 
	checkbutton 'Isolated_btn' "Isolated ::" pos:[1080,0] width: wSize height: hSize align:#left  iconName:"StatusBar\StatusPanel/IsolateSelection"  iconSize: iconSize tooltip:"Isolated" 
	
	
	

	-- ■■■■■■■■■■■■■■■■■■■■■■ FN 

	fn FN_getMaterial =	(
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
	
	fn FN_WireColorToMaterial =	(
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
	
	fn FN_RenderUV TexSize = (
		try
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
			forder_path = "C:\Temp\\" ; shelllaunch "c:\\windows\\explorer" (forder_path)	
		)
		catch( print"Select some object")	
	)
	
	fn off_State = 
	(
		Snap_Grid.state = false
		Snap_Ver.state = false	 
		Snap_Edge.state = false
		Snap_Face.state = false
		Snap_Mid.state = false
		
		snapmode.setOSnapItemActive 4 1 false
		snapmode.setOSnapItemActive 7 1 false
		snapmode.setOSnapItemActive 7 2 false
		snapmode.setOSnapItemActive 7 3 false
		snapmode.setOSnapItemActive 7 4 false
		snapmode.setOSnapItemActive 7 5 false
		snapmode.setOSnapItemActive 7 6 false
	)

	fn on_State snapValue = 
	(
		off_State()
		snapMode.active = true
		snapValue.state = true
		snapModSet = case snapValue of
		(
			Snap_Grid: snapmode.setOSnapItemActive 4 1 true 
			Snap_Ver:snapmode.setOSnapItemActive 7 1 true
			Snap_Edge: snapmode.setOSnapItemActive 7 3 true
			Snap_Face: snapmode.setOSnapItemActive 7 5 true
			Snap_Mid: snapmode.setOSnapItemActive 7 4 true
		)
	)

	fn chk_state = 
	(
		if snapmode.getOSnapItemActive 4 1 == true then 	(Snap_Grid.state = true 	 )
		if snapmode.getOSnapItemActive 7 1 == true then	(Snap_Ver.state = true 	 ) 
		if snapmode.getOSnapItemActive 7 5 == true then 	(Snap_Edge.state = true 	 )
		if snapmode.getOSnapItemActive 7 3  == true then 	(Snap_Face.state = true 	 )
		if snapmode.getOSnapItemActive 7 4 == true then 	(Snap_Mid.state = true 	 )
	)
	
	fn ExpertFN = (
		try( 
		if trackbar.visible  == true then 
		(	Interface_Popup.state = true ; max hide main toolbar toggle ; trackbar.visible = false ; timeSlider.setVisible off ; MaxRibbon.ShowRibbon false ; cui.commandPanelOpen = on ; statusPanel.visible = off )
		else 
		(	Interface_Popup.state = false ; cui.showToolbar "Main Toolbar" ; trackbar.visible = true ; timeSlider.setVisible on ; MaxRibbon.ShowRibbon true ; cui.commandPanelOpen = on ; statusPanel.visible = on ) )
		catch()
	)
	
	-- ■■■■■■■■■■■■■■■■■■■■■■ MyScript 
	on MyScript_Popup changed val do 
	(	 
		MyScript_Popup.state = true
		rcMenu rcMapSize
		(
			menuItem SIC "SIC.ms"
			menuItem VCSG "VCSG.ms"
			menuItem Drop4Side "Drop4Side.ms"
			on SIC picked do	(fileIn(MaxScriptDir +  "SIC.ms" )  )
			on VCSG picked do	 (fileIn(MaxScriptDir +  "VCSG.ms" )  )
			on Drop4Side picked do	(fileIn(MaxScriptDir +  "Drop4Side.ms" ) )
		)
	popUpMenu rcMapSize
	)	 
	-- ■■■■■■■■■■■■■■■■■■■■■■ MiniScript_Popup 
	
	on MiniScript_Popup changed val do 
	(	 
		MiniScript_Popup.state = true
		rcMenu rcMapSize
		(
			menuItem MarmosetAutoRenamer "MarmosetAutoRenamer.ms"
			menuItem HideMesh "HideMesh.ms"
			menuItem StackOff "StackOff.ms"
			menuItem SmoothingGroups "SmoothingGroups.ms"
			
			on MarmosetAutoRenamer picked do	(fileIn(MiniScriptDir +  "MarmosetAutoRenamer.ms" ) )
			on HideMesh picked do	 (fileIn(MiniScriptDir +  "HideMesh.ms" ) ) 
			on StackOff picked do	(fileIn(MiniScriptDir +  "StackOff.ms" ) )
			on SmoothingGroups picked do	(fileIn(MiniScriptDir +  "SmoothingGroups.ms" ) )
		)
	popUpMenu rcMapSize
	)	 
		
	-- ■■■■■■■■■■■■■■■■■■■■■■MaterialDrop 


	on Material_Popup changed val do 
	(	 
		Material_Popup.state = true
		rcMenu rcMapSize
		(
			menuItem Material_Null "Material_Null"
			menuItem Material_One "Material_One"
			menuItem Material_Random "Material_Random"
			menuItem Material_Gray_Standard "Material_Gray_Standard"
			menuItem Material_Gray_Physical "Material_Gray_Physical"
			menuItem Material_Specular_0 "Material_Specular_0"
			menuItem Get_Material "Get_Material"
			menuItem WireColorToMaterial "WireColorToMaterial"
			fn tryCat code = (	try(code) catch() )
			on Material_Null picked do	 tryCat( for obj in selection do  ($.mat = null) )
			on Material_One picked do	  tryCat( $.mat = null	; $.wirecolor = color (random 0 255) (random 0 255) (random 0 255) )
			on Material_Random picked do	 tryCat(	for obj in selection do (obj.wirecolor = color (random 0 255) (random 0 255) (random 0 255)) )
			on Material_Gray_Standard picked do tryCat( $.material = StandardMaterial specularLevel:57 glossiness:22 )
			on Material_Gray_Physical picked do tryCat( $.material = Physical_Material roughness:0.6  )
			on Material_Specular_0 picked do tryCat(for obj in Selection do ( if obj.material as string == "Standardmaterial:Standard__Legacy" then obj.material.specularLevel = 0 ; else obj.material.roughness = 1 )) 
			on Get_Material picked do  tryCat(FN_getMaterial() )
			on WireColorToMaterial picked do tryCat( FN_WireColorToMaterial() )
		)
	popUpMenu rcMapSize
	)	 
		
	-- ■■■■■■■■■■■■■■■■■■■■■■ OpenForderDrop 	
		

	on OpenForder_Popup changed val do 
	(	 
		OpenForder_Popup.state = true
		rcMenu rcMapSize
		(
			menuItem OpenForder_Root "Root"
			menuItem OpenForder_AutoBack "AutoBack"
			menuItem OpenForder_Appdata "Appdata"
			menuItem OpenForder_ApplicationPlugins "ApplicationPlugins"
			menuItem OpenForder_StartUp "StartUp"
			menuItem OpenForder_Dropbox "Dropbox"
			menuItem OpenForder_Temp "c:/Temp"
			on OpenForder_Root picked do	 (	shelllaunch "c:\\windows\\explorer" (maxfilepath) )
			on OpenForder_AutoBack picked do	  (	forder_path = "C:\Users\\" + sysInfo.username +  "\Documents\\" + "3ds Max " + (MaxVersion())[8] as string +"\autoback\\" ; shelllaunch "c:\\windows\\explorer" (forder_path)   )
			on OpenForder_Appdata picked do	 (	forder_path = "C:\Users\\" + sysInfo.username +"\AppData\Local\Autodesk\3dsMax" ; shelllaunch "c:\\windows\\explorer" (forder_path)   )
			on OpenForder_ApplicationPlugins picked do (	forder_path ="C:\Program Files\Autodesk\3ds Max 2022\ApplicationPlugins" ;	shelllaunch "c:\\windows\\explorer" (forder_path)   )
			on OpenForder_StartUp picked do (	forder_path = scriptsPath + "Startup\\"  ; shelllaunch "c:\\windows\\explorer" (forder_path)   )
			on OpenForder_Dropbox picked do (	forder_path = "C:\Users\\" + sysInfo.username +  "\Dropbox\MyScriptUI\Script" ; shelllaunch "c:\\windows\\explorer" (forder_path)   )
			on OpenForder_Temp picked do  (	forder_path = "C:\Temp\\" ; shelllaunch "c:\\windows\\explorer" (forder_path)   )
		)
	popUpMenu rcMapSize
	)

	-- ■■■■■■■■■■■■■■■■■■■■■■ RenderUV_Popup 	

		
	
	on RenderUV_Popup changed val do 
	(	 
		RenderUV_Popup.state = true
		rcMenu rcMapSize
		(
			menuItem RenderUV256 "256"
			menuItem RenderUV512 "512"
			menuItem RenderUV1024 "1024"
			menuItem RenderUV2048 "2048"
			menuItem RenderUV4096 "4096"

			on RenderUV256 picked do	 ( FN_RenderUV(256)  )
			on RenderUV512 picked do	  ( FN_RenderUV(512)  )
			on RenderUV1024 picked do	( FN_RenderUV(1024)  )
			on RenderUV2048 picked do  ( FN_RenderUV(2048)  )
			on RenderUV4096 picked do  ( FN_RenderUV(4096)  )

		)
	popUpMenu rcMapSize
	)
		
	-- ■■■■■■■■■■■■■■■■■■■■■■ Display_Popup 	
		
	
	on Display_Popup changed val do 
	(	 
		Display_Popup.state = true
		rcMenu rcMapSize
		(
			menuItem Display_PopupDefault "Default"
			menuItem Display_PopupFlat "Flat"
			menuItem Display_PopupHighQuality "HighQuality"
			menuItem Display_PopupPerfomance "Perfomance"
			menuItem Display_PopupViewportLight1 "ViewportLight1"
			menuItem Display_PopupViewportLight2 "ViewportLight2"
-- 			menuItem Display_PopupShawShade "ShawShade"

			on Display_PopupDefault picked do	 ( actionMan.executeAction -844228238 "13"  ; actionMan.executeAction 0 "63566" )  -- Views: Default Shading  Viewport Lighting and Shadows: Standard
			on Display_PopupFlat picked do	  ( actionMan.executeAction -844228238 "13"  ; actionMan.executeAction 0 "554")  -- Views: Viewport Visual Style Consistent Colors
			on Display_PopupHighQuality picked do ( actionMan.executeAction 0 "63566" ; actionMan.executeAction -844228238 "12" ) -- Viewport Lighting and Shadows: High Quality
			on Display_PopupPerfomance picked do  ( actionMan.executeAction 0 "63566" ; actionMan.executeAction -844228238 "14"  ) -- Viewport Lighting and Shadows: Performance
			on Display_PopupViewportLight1 picked do ( (NitrousGraphicsManager.GetActiveViewportSetting()).DefaultLightMode = #OneLight )
			on Display_PopupViewportLight2 picked do   ( (NitrousGraphicsManager.GetActiveViewportSetting()).DefaultLightMode = #TwoLights)
-- 			on Display_PopupShawShade picked do   (try($.EditablePoly.ToggleShadedFaces ()) catch ())
		)
	popUpMenu rcMapSize
	)
	-- ■■■■■■■■■■■■■■■■■■■■■■ Selection_Popup 	
	
	on Selection_Popup changed val do 
	(	 
		Selection_Popup.state = true
		rcMenu rcMapSize
		(
			menuItem Selection_PopupHighlight "Highlight"
			menuItem Selection_PopupBracket "Bracket"

			on Selection_PopupHighlight picked do	 (actionMan.executeAction 0 "470") -- Tools: Viewport Selection Show Selection Highlight Toggle
			on Selection_PopupBracket picked do	 (actionMan.executeAction 0 "370")  -- Tools: Viewport Selection Show Selection Bracket Toggle

		)
	popUpMenu rcMapSize
	)
			
	-- ■■■■■■■■■■■■■■■■■■■■■■Snap 	

	
	on Snap_Grid changed val do (on_State(Snap_Grid) )
	on Snap_Ver changed val do (on_State(Snap_Ver) )
	on Snap_Edge changed val do (on_State(Snap_Edge) )
	on Snap_Face changed val do (on_State(Snap_Face) )
	on Snap_Mid changed val do (on_State(Snap_Mid) )
	

	-- ■■■■■■■■■■■■■■■■■■■■■■ Ribbon 	

	on PickNode_btn changed val do (	macros.run "PolyTools" "PolyDrawTypeSurface" ;	macros.run "Ribbon - Modeling" "PolyDrawPickButton" ;	PolyBoost.PolyDrawPickNode()	;PickNode_btn.state = off )
	on PrimitivePlane_btn changed val do(  fn setSegs n = (n.lengthsegs=1 ; n.widthsegs=1 ) ;   StartObjectCreation Plane newNodeCallback:setSegs ;	maxOps.autoGrid = true ; PrimitivePlane_btn.state  = off )
-- 	on Ribbon_Popup changed val do 
-- 	(	 
-- 		Ribbon_Popup.state = true
-- 		rcMenu rcMapSize
-- 		(
-- 			menuItem Ribbon_PopupShowRibbon  "Show Ribbon "
-- 			menuItem Ribbon_PopupPolyDrawPickNode "PolyDrawPickNode"
-- 			menuItem Ribbon_PopupPlane "Plane"
-- 			on Ribbon_PopupShowRibbon picked do	 (actionMan.executeAction 60545 "26914"  ) -- Ribbon: Show Ribbon 
-- 			on Ribbon_PopupPolyDrawPickNode picked do	 (	macros.run "PolyTools" "PolyDrawTypeSurface" ;	macros.run "Ribbon - Modeling" "PolyDrawPickButton" ;	PolyBoost.PolyDrawPickNode()	)
-- 			on Ribbon_PopupPlane picked do	 (  fn setSegs n = (n.lengthsegs=1 ; n.widthsegs=1 ) ;   StartObjectCreation Plane newNodeCallback:setSegs ;	maxOps.autoGrid = true )
-- 		)
-- 	popUpMenu rcMapSize
-- 	)
	
	-- ■■■■■■■■■■■■■■■■■■■■■■ Interface 	

	
	on Ribbon_btn changed val do ( if MaxRibbon.IsRibbonOpen() == false then (MaxRibbon.ShowRibbon true )else (MaxRibbon.ShowRibbon false) )
	on Interface_Popup changed val do (	 ExpertFN() )	
	on Isolated_btn changed val do (  if IsolateSelection.IsolateSelectionModeActive() == True then IsolateSelection.ExitIsolateSelectionMode() else IsolateSelection.EnterIsolateSelectionMode() )
	
	on MaxTUI_Top open do
	(
		try ( if trackbar.visible  == true then Interface_Popup.state = false else Interface_Popup.state = true) catch () 
		try ( if IsolateSelection.IsolateSelectionModeActive() == false then Isolated_btn.state = false else Isolated_btn.state = true ) catch() 
		try ( if MaxRibbon.IsRibbonOpen() == false then Ribbon_btn.state = false else Ribbon_btn.state = true ) catch()
		try ( chk_state() )  catch ()
		snapMode.type  = #3D
		snapMode.toFrozen = true
		snapMode.axisConstraint = true
		snapMode.display = true
		snapMode.displayRubberBand = true

	)
	
-- 	button Close_btn  "X"width:20 height:20  pos:[1300,0] iconName:"RenderFrameWindow/ClearGeometryCache" tooltip:"Close" iconSize:[16,16] 
-- 	on Close_btn pressed do (	try (cui.unregisterDialogBar MaxTUI_Top) catch() ; 	try (destroydialog MaxTUI_Top) catch() )
)


createDialog MaxTUI_Top style:#(#style_border,#style_sysmenu, #style_minimizebox,#style_maximizebox)
cUI.RegisterDialogBar MaxTUI_Top style:#(#cui_dock_top)
cui.dockDialogBar MaxTUI_Top #cui_dock_top

)
