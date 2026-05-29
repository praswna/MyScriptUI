macroScript MaxCui3_Macro
category:"#MyUI"
toolTip:"MaxCui3"

(
global MaxCui3    
	
try (cui.unregisterDialogBar MaxCui3) catch()
try (destroydialog MaxCui3) catch()  
	
rollout MaxCui3 "MaxCui3" width:3000 height: 20
	(
	
	local ScriptRepository = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#ScriptRepository/"
	local MaxScriptDir = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MaxScript/"
	local MiniScriptDir = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MiniScript/"
	
	local snapcolor = (color 100 170 100)
	local btnColor = (color 110 110 110)
	
	local iconSize = [22,22]
	local wSize = 32
	local hSize = 25
	
	checkbutton 'MyScript_Popup' "MyScript ::" width: wSize height: hSize  align:#left checked: true highlightColor:  (color 100 170 100) iconName:"StateSets/MaxScript"  iconSize: iconSize tooltip:"MaxScript"  across:84
-- 	checkbutton 'SmoothingGroup_Popup' "SmoothingGroup ::"  width: wSize height: hSize align:#left checked: true highlightColor: (color 150 100 100)    iconName:"EditUVW/SelectBySmoothingGroup"  iconSize: iconSize tooltip:"SmoothingGroup" 
-- 	checkbutton 'SmoothingGroupsDialog_btn' "SmoothingGroupsDialog_btn ::"  width: wSize height: hSize align:#left checked: true highlightColor: (color 150 100 100)   iconName:"EditUVW/FlattenTool"  iconSize: iconSize tooltip:"SmoothingGroupsDialog" 
	checkbutton 'TargetOpacity' "TargetOpacity ::"  width: wSize height: hSize align:#left checked: true highlightColor: (color 200 200 200)   iconName:"StateSets/XRay"  iconSize: iconSize tooltip:"TargetOpacity" 
	label 'empty1'
	checkbutton 'Material_Popup' "Material ::"  width: wSize  height: hSize align:#left checked: true highlightColor: (color 100 150 150)   iconName:"MaterialEditor/Options"  iconSize: iconSize tooltip:"Material" 
	checkbutton 'Display_Popup' "Display ::"  width: wSize height: hSize  align:#left checked: true highlightColor: (color 100  150 150)  iconName:"MassFX/DisplayOptions"  iconSize: iconSize tooltip:"Display" 
	label 'empty2'
	checkbutton 'OpenForder_Popup' "OpenForder ::"  width: wSize height: hSize  align:#left checked: true highlightColor: (color 150 150 100)   iconName:"GameExporter/LoadPreset"  iconSize: iconSize tooltip:"OpenForder" 
	checkbutton 'RenderUV_Popup' "RenderUV ::" width: wSize height: hSize  align:#left checked: true highlightColor: (color 100 170 100)  iconName:"EditUVW/DrawTextureVerticesInUV"  iconSize: iconSize tooltip:"RenderUV" 
	
	checkbutton 'SelectionHighlight' "Selection ::" width: wSize height: hSize  align:#left checked: true highlightColor: (color 120  120  120 )   iconName:"StatusBar\ViewControlPanel/ExtentsSelected"  iconSize: iconSize tooltip:"Selection Highlight" 
	checkbutton 'SelectionBoundingbox' "Selection ::" width: wSize height: hSize  align:#left checked: true highlightColor: (color 120  120  120 )   iconName:"StatusBar\ViewControlPanel/Extents"  iconSize: iconSize tooltip:"Selection Boundingbox" 
	
	label 'empty3'
	
	checkbutton 'Snap_Grid' "Grid"  width:wSize height:hSize checked: false highlightColor:snapcolor iconName:"SnapTools/MaxSDK/Grid/GridLines" tooltip:"Grid"  iconSize:iconSize
	checkbutton 'Snap_Ver' "Ver"  width:wSize height:hSize checked: false highlightColor:snapcolor 	iconName:"CommandPanel/Modify/ModifierStack/VertexStack" tooltip:"Vertex"  iconSize:iconSize
	checkbutton 'Snap_Edge' "Edge" width:wSize height:hSize checked: false highlightColor:snapcolor iconName:"CommandPanel/Modify/ModifierStack/EdgeStack" tooltip:"Edge"  iconSize:iconSize
	checkbutton 'Snap_Face' "Face" width:wSize height:hSize checked: false highlightColor:snapcolor iconName:"CommandPanel/Modify/ModifierStack/FaceStack" tooltip:"Face"  iconSize:iconSize
	checkbutton 'Snap_Mid' "Mid"  width:wSize height:hSize checked: false highlightColor:snapcolor iconName:"SnapTools/MaxSDK/Xmesh/Midpoint" tooltip:"Midpoint"  iconSize:iconSize
	
	label 'empty4'
	button 'Dot_Loof' "Dot_Loof" width:wSize height:hSize iconName:"EditUVW/LoopUV" tooltip:"Dot_Loof"  iconSize:iconSize
	button 'Dot_Ring' "Dot_Ring" width:wSize height:hSize iconName:"EditUVW/RingUV" tooltip:"Dot_Ring"  iconSize:iconSize
	label 'empty4_1'	
	on Dot_Loof pressed do ( macros.run "PolyTools" "DotLoop" )
	on Dot_Ring pressed do ( macros.run "PolyTools" "DotRing" )
		
	spinner 'PolyDrawOffset_spn' ""  range:[0,10,0] type: #float scale: 0.01 fieldWidth: 30 tooltip:"PolyDrawOffset"
	
	checkbutton 'Conform_btn' "Cf"  width: wSize height: hSize  align:#left  tooltip:"Conform" highlightColor: (color 100 100 150) checked:true 
	checkbutton 'ConformMove_btn' "Cf M"  width: wSize height: hSize  align:#left  tooltip:"Conform Move" highlightColor: (color 100 100 150) checked:true 
	checkbutton 'ConformRelax_btn' "CfR"  width: wSize height: hSize  align:#left  tooltip:"Conform Relax" highlightColor: (color 100 100 150) checked:true 
	checkbutton 'PushPull_btn' "Pp"  width: wSize height: hSize  align:#left  tooltip:"Push & Pull" highlightColor: (color 150 100 000)checked:true 
	
	checkbutton 'PickSurfaceTool' "Pick.R"  width: wSize height: hSize  align:#left   tooltip:"PickNode" highlightColor: (color 150 100 150) checked:true 
	label 'emptyPN1'	
	editText  'PickNode_lbl' ""

	label 'emptyPN2'
	checkbox 'importChkFlipYZ'  "impFlipYZ"
	label 'emptyPN4'
	checkbox 'ExpChkFlipYZ'  "expFlipYZ"
	label 'emptyPN3'
	
	checkbutton 'PrimitivePlane_btn' "PrimitivePlane_btn ::"  width: wSize height: hSize  align:#left iconName:"EditUVW/PlanarMap"  iconSize: iconSize tooltip:"PrimitivePlane" 
	
	label 'empty5'
	
	spinner 'Ribbon_timer' ""  range:[0,30,1] type: #integer scale: 1 fieldWidth: 30 tooltip:"Ribbon_timer"
	checkbutton 'Ribbon_btn' "ToggleRibbon"width:wSize height: hSize align:#left  iconName:"MainUI/ToggleRibbon"  iconSize: iconSize tooltip:"ToggleRibbon" 
	checkbutton 'TimeSlider_btn' "TimeSlider ::"  width: wSize height: hSize align:#left  iconName:"CommandPanel\Motion\BipedRollout\MotionMixer/SetRange"  iconSize: iconSize tooltip:"Interface" 
	
	checkbutton 'Isolated_btn' "Isolated ::"  width: wSize height: hSize align:#left  iconName:"StatusBar\StatusPanel/IsolateSelection"  iconSize: iconSize tooltip:"Isolated" 
	
	label 'empty6'	
	spinner 'CheckerPatternChecker_btn' "cpc"  range:[0,1000,1] type: #integer scale: 1 fieldWidth: 30 tooltip:"CheckerPatternChecker"
	checkbox 'MapSeam' checked:true 
	
	button 'DispEdges' "DispEdges" height: hSize align:#left 
	label 'empty7'	
	
-- 	button 'All_Close' "Close" width: wSize height: hSize align:#left iconName:"RenderFrameWindow/ClearGeometryCache" tooltip:"Close" iconSize: iconSize
	
-- 	button 'OpenRecent' "OpenRecent"  height: hSize align:#left  tooltip:"OpenRecent" 
-- 	label 'empty8'
-- 	

-- on Viewport_R pressed do (max vpt right )
-- on Viewport_L pressed do (max vpt left )
-- on Viewport_T pressed do (max vpt top )	
-- on Viewport_F pressed do (max vpt front )
-- on Viewport_B pressed do (max vpt back )
-- 	
	on DispEdges pressed do ( actionMan.executeAction 0 "40608" ) -- Views: Viewport Selection Display Selected With Edges Faces Toggle_)

	on OpenRecent pressed do 
	(
		maxData = GetDir #maxData
		-- https://www.klaasnienhuis.nl/2011/09/xpath-xml-in-maxscript-within-3dsmax/
		dotNet.loadAssembly "system.xml"
		xmlDoc=dotNetObject "system.xml.xmlDocument"
		filename = maxData + "RecentDocuments.xml"
		xmlDoc.load filename
		myNodes = xmlDoc.selectNodes("//MaxApp.RecentDocument/FilePath")
		FilePath = (for i = 0 to myNodes.count-1 collect myNodes.itemOf[i].innertext)
		theFS = filterString FilePath[1] "\\"
		print theFS[theFS.count]
		loadMaxFile FilePath[1] quiet:true
		OpenRecent.text = theFS[theFS.count]
	)
	
	-- ■■■■■■■■■■■■■■■■■■■■■■   

	on CheckerPatternChecker_btn changed val do 
	(	
		try
		(
			sel = selection as array 
			sel[1].material.base_color_map.coords.U_Tiling = val
			sel[1].material.base_color_map.coords.V_Tiling = val
		)
		catch()
	)	
	
	on MapSeam changed theState do
	(
		sel = selection as array 
		sel[1].modifiers[#unwrap_uvw].unwrap5.setShowMapSeams theState
	)
	
	on SmoothingGroupsDialog_btn pressed do
	(
		try 
		(
			if selection.count != 0  and  classOf $.baseobject == Editable_Poly then
			(
				max modify mode
				modPanel.setCurrentObject $.baseObject
				$.EditablePoly.SmGrpFloater()
				hwnd1 = UIAccessor.GetPopupDialogs() 
				windows.setWindowPos hwnd1[1] 300 300 180 180 true 
			)
		)
		catch()
	)
	
	
	on All_Close pressed do 
	( 
		try (cui.unregisterDialogBar MaxCui3) catch()
		try (destroydialog MaxCui3) catch()  	
	) 
		--( fileIn(MiniScriptDir +  "CloseRolloutFn.ms" ))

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
	

	
	-- ■■■■■■■■■■■■■■■■■■■■■■ MyScript 
	on MyScript_Popup changed val do 
	(	 
		MyScript_Popup.state = true
		rcMenu rcMapSize
		(
			menuItem SIC "SIC.ms"
			menuItem VCSG "VCSG.ms"
			menuItem Drop4Side "Drop4Side.ms"
			
			menuItem MarmosetAutoRenamer "MarmosetAutoRenamer.ms"
			menuItem HideMesh "HideMesh.ms"
			menuItem WindowPositionMemory "WindowPositionMemory.ms"
			
			on SIC picked do	(fileIn(MaxScriptDir +  "SIC.ms" )  )
			on VCSG picked do	 (fileIn(MaxScriptDir +  "VCSG.ms" )  )
			on Drop4Side picked do	(fileIn(MaxScriptDir +  "Drop4Side.ms" ) )
			
			on MarmosetAutoRenamer picked do	(fileIn(MiniScriptDir +  "MarmosetAutoRenamer.ms" ) )
			on HideMesh picked do	 (fileIn(MiniScriptDir +  "HideMesh.ms" ) ) 
			on WindowPositionMemory picked do	 (fileIn(MiniScriptDir +  "WindowPositionMemory/WindowPositionMemory.ms" ) ) 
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
-- 			menuItem StackOff "StackOff.ms"
			menuItem SmoothingGroups "SmoothingGroups.ms"
			
			on MarmosetAutoRenamer picked do	(fileIn(MiniScriptDir +  "MarmosetAutoRenamer.ms" ) )
			on HideMesh picked do	 (fileIn(MiniScriptDir +  "HideMesh.ms" ) ) 
			on StackOff picked do	(fileIn(MiniScriptDir +  "StackOff.ms" ) )
			on SmoothingGroups picked do	(fileIn(MiniScriptDir +  "SmoothingGroups.ms" ) )
		)
	popUpMenu rcMapSize
	)	 
		
	on SmoothingGroup_Popup changed val do (fileIn(MiniScriptDir +  "SmoothingGroups.ms" ) )
	on TargetOpacity changed val do (fileIn(MiniScriptDir +  "TargetOpacity.ms" ) )
	on Material_Popup changed val do (fileIn(MiniScriptDir +  "MaterialSet.ms" ) ) 
		

	on OpenForder_Popup changed val do 
	(	 
		OpenForder_Popup.state = true
		rcMenu rcMapSize
		(
			menuItem OpenForder_Root "Root"
			menuItem OpenForder_AutoBack "AutoBack"
			menuItem OpenForder_Appdata "Appdata"
			menuItem OpenForder_ApplicationPlugins "ApplicationPlugins"
			menuItem OpenForder_ScriptPath "Script Path"

			menuItem OpenForder_StartUp "Start Up"
			menuItem OpenForder_Plugins "Plugins"
			menuItem OpenForder_Dropbox "Dropbox"
			menuItem OpenForder_Dropbox_Help "Dropbox_Help"
		
			menuItem OpenForder_Temp "c:/Temp"
			
			on OpenForder_Root picked do	 (	shelllaunch "c:\\windows\\explorer" (maxfilepath) )
			on OpenForder_AutoBack picked do	  (	forder_path = "C:\Users\\" + sysInfo.username +  "\Documents\\" + "3ds Max " + (MaxVersion())[8] as string +"\autoback\\" ; shelllaunch "c:\\windows\\explorer" (forder_path)   )
			on OpenForder_Appdata picked do	 (	shelllaunch "c:\\windows\\explorer" (GetDir #maxData)   )
			on OpenForder_Plugins picked do (	forder_path ="C:\Program Files\Autodesk\\" + "3ds Max " + (MaxVersion())[8] as string + "\Plugins" ;	shelllaunch "c:\\windows\\explorer" (forder_path)   )

			on OpenForder_ApplicationPlugins picked do (	forder_path ="C:\Program Files\Autodesk\\" + "3ds Max " + (MaxVersion())[8] as string + "\ApplicationPlugins" ;	shelllaunch "c:\\windows\\explorer" (forder_path)   )
			
			on OpenForder_ScriptPath picked do (	forder_path = scriptsPath ; shelllaunch "c:\\windows\\explorer" (forder_path)   )
				
			on OpenForder_StartUp picked do (	forder_path = scriptsPath + "Startup\\"  ; shelllaunch "c:\\windows\\explorer" (forder_path)   )
			on OpenForder_Dropbox picked do (	forder_path = "C:\Users\\" + sysInfo.username +  "\Dropbox\MyScriptUI\Script" ; shelllaunch "c:\\windows\\explorer" (forder_path)   )
			on OpenForder_Dropbox_Help picked do (	forder_path = "C:\Users\\" + sysInfo.username +  "\Dropbox\MyScriptUI\Script\#MiniScript\Help" ; shelllaunch "c:\\windows\\explorer" (forder_path)   )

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
		
	
	on Display_Popup changed val do ( fileIn(MiniScriptDir +  "DisplaySet.ms" ) ) 

	-- ■■■■■■■■■■■■■■■■■■■■■■ Selection_Popup 	
	on SelectionHighlight changed val do	( actionMan.executeAction 0 "470" ; SelectionHighlight.checked = true )
	on SelectionBoundingbox changed val do (	actionMan.executeAction 0 "370" ; SelectionBoundingbox.checked = true )
			
	-- ■■■■■■■■■■■■■■■■■■■■■■Snap 	

	
	on Snap_Grid changed val do (on_State(Snap_Grid) )
	on Snap_Ver changed val do (on_State(Snap_Ver) )
	on Snap_Edge changed val do (on_State(Snap_Edge) )
	on Snap_Face changed val do (on_State(Snap_Face) )
	on Snap_Mid changed val do (on_State(Snap_Mid) )
	

	-- ■■■■■■■■■■■■■■■■■■■■■■ Ribbon 	
	
	on Conform_btn changed val  do ( macros.run "PolyTools" "PolyDrawConform" ; Conform_btn.checked = true )
-- 			PolyToolsUI.PDButtons[17]
-- 		PolyBoost.ToolToggle 3 8 PolyToolsUI.PDButtons[17]
	on ConformMove_btn changed val  do ( macros.run "PolyTools" "PolyDrawConformMove" ; ConformMove_btn.checked = true )
	on ConformRelax_btn changed val  do ( macros.run "PolyTools" "PolyDrawConformRelax" ; ConformRelax_btn.checked = true )
	on PushPull_btn changed val  do ( macros.run "PolyTools" "PaintDeformPushPull" ; PushPull_btn.checked = true )

	on PolyDrawOffset_spn changed val do 
	(
		PolyToolsPolyDraw.offset = val
		PolyToolsUI.PDoffset = val
		print( PolyToolsPolyDraw.offset )
		if PolyToolsUI.PDButtons[17] == false then 
			( macros.run "PolyTools" "PolyDrawConform" )
		else 
			( 
				macros.run "PolyTools" "PolyDrawConform" 
				macros.run "PolyTools" "PolyDrawConform" 
			)
	)	
	
	on PickSurfaceTool changed val do 
	(	
		max move
		macros.run "PolyTools" "PolyDrawTypeSurface" 
		PolyBoost.PolyDrawPickNode()	
		PickNode_lbl.text = (PolyBoost.PolyDrawPicktext as string )
		PickSurfaceTool.checked = true 
		
		try(
		PickNodeFrozenSelection = execute ("$" + PolyBoost.PolyDrawPicktext)
		freeze PickNodeFrozenSelection	
		PickNodeFrozenSelection.showFrozenInGray = off
		PickNodeFrozenSelection.wirecolor = color 115 115 115

-- 		PickNodeFrozenSelection.xray = on
-- 		PickNodeFrozenSelection.visibility = 0.5
		)
		catch()
	)
	
	on PickSurfaceTool RightClick do
	(
		try(
		( fileIn(MiniScriptDir +  "PickSurfaceTool.ms" )) )
		catch()
	)
		
	on PrimitivePlane_btn changed val do(  fn setSegs n = (n.lengthsegs=1 ; n.widthsegs=1 ) ;   StartObjectCreation Plane newNodeCallback:setSegs ;	maxOps.autoGrid = true ; PrimitivePlane_btn.state  = off )


	-- ■■■■■■■■■■■■■■■■■■■■■■ Interface 	
	
	fn PerformDelayedTasks sender evt=
	(
		-- important: don't repeat this timer event
		sender.enabled = false
		-- for sanity and cleanup
		dotnet.RemoveEventHandler sender "Elapsed" PerformDelayedTasks        
		-- put all your tasks below
		MaxRibbon.ShowRibbon false
	)
				
	on Ribbon_btn changed val do 
	(
		if MaxRibbon.IsRibbonOpen() == false then
			(
				MaxRibbon.ShowRibbon true 
				
				delayTimer= dotnetobject "Windows.Forms.Timer"
				delayTimer.Interval = (Ribbon_timer.value * 60000)
				dotnet.AddEventHandler delayTimer "Tick" PerformDelayedTasks
				delayTimer.enabled = true
			)
		else
			( MaxRibbon.ShowRibbon false ) 
	)
	
	on TimeSlider_btn changed val do 
	(
		try( 
		if trackbar.visible  == true then 
		(	TimeSlider_btn.state = false ;  trackbar.visible = false ; timeSlider.setVisible off )--; MaxRibbon.ShowRibbon false ; cui.commandPanelOpen = on ; statusPanel.visible = on ) --max hide main toolbar toggle
		else 
		(	TimeSlider_btn.state = true ;  trackbar.visible = true ; timeSlider.setVisible on ) )--; MaxRibbon.ShowRibbon true ; cui.commandPanelOpen = on ; statusPanel.visible = on ) ) --cui.showToolbar "Main Toolbar" 
		catch()
	)
	on Isolated_btn changed val do (  if IsolateSelection.IsolateSelectionModeActive() == True then IsolateSelection.ExitIsolateSelectionMode() else IsolateSelection.EnterIsolateSelectionMode() )
	
	-----------------------
	on importChkFlipYZ changed state do (	
		impotIniSetting  = objImp.getIniName ()
		getIniSetting impotIniSetting"Geometry" "FlipZyAxis"
			
		if (state == true) then (setIniSetting impotIniSetting"Geometry" "FlipZyAxis" "1" ; print "Import Flip ZY = on")
		else (setIniSetting impotIniSetting"Geometry" "FlipZyAxis" "0" ; print "Import Flip ZY = off")		
	)
	
	on ExpChkFlipYZ changed state do
	(	
		ExpIniSetting = objExp.getIniName ()
		getIniSetting ExpIniSetting"Geometry" "FlipZyAxis"
		if (state == true) then (setIniSetting ExpIniSetting"Geometry" "FlipZyAxis" "1" ; print "Exp Flip ZY = on")
		else (setIniSetting ExpIniSetting"Geometry" "FlipZyAxis" "0" ; print "Exp Flip ZY = off")		
	)
	
	
	----------------------------
	on MaxCui3 open do
	(
		try ( if trackbar.visible  == false then TimeSlider_btn.state = false else TimeSlider_btn.state = true) catch () 
		try ( if IsolateSelection.IsolateSelectionModeActive() == false then Isolated_btn.state = false else Isolated_btn.state = true ) catch() 
		try ( if MaxRibbon.IsRibbonOpen() == false then Ribbon_btn.state = false else Ribbon_btn.state = true ) catch()
		try ( chk_state() )  catch ()
		try ( impotIniSetting  = objImp.getIniName () ; if (getIniSetting impotIniSetting"Geometry" "FlipZyAxis") == "0" then (importChkFlipYZ.checked = true) else (importChkFlipYZ.checked = false ) )  catch()
		try ( ExpIniSetting  = objExp.getIniName () ; if (getIniSetting ExpIniSetting"Geometry" "FlipZyAxis") == "0" then (ExpChkFlipYZ.checked = true) else (ExpChkFlipYZ.checked = false ) )  catch()
		
		snapMode.type  = #3D
		snapMode.toFrozen = false
		snapMode.axisConstraint = true
		snapMode.display = true
		snapMode.displayRubberBand = true
		
	)
	
)


createDialog MaxCui3  style:#()
cUI.RegisterDialogBar MaxCui3 style:#(#cui_dock_top)
cui.dockDialogBar MaxCui3 #cui_dock_top

)
macros.run "#MyUI" "MaxCui3_Macro"
