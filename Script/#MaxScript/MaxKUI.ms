ScriptRepository = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#ScriptRepository/"
MaxScriptDir = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MaxScript/"
MiniScriptDir = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MiniScript/"



macroScript PolyDrawOptimize2 -- 
category:"#MyKUI" 
toolTip:"PolyDrawOptimize2"
(
		try(
			max move
			if getCommandPanelTaskMode() != #modify do max modify mode
			if classof $ != Editable_poly then modPanel.setCurrentObject $.baseobject
			if subobjectLevel != 1 then subobjectLevel = 1
			macros.run "PolyTools" "PolyDrawOptimize")
		catch(print ">> pick object")	
)

macroScript HideDefaultLayer --  
category:"#MyKUI" 
toolTip:"HideDefaultLayer"
(
		try(
			defaultLayer = layermanager.getlayer 0
			if defaultLayer.on == false then defaultLayer.on = true else defaultLayer.on = false )
		catch(print ">> error")
)

macroScript UVAutoAlign -- 9
category:"#MyKUI" 
toolTip:"UVAutoAlign"
(
try(
	if subobjectLevel == 2 then ( $.modifiers[#unwrap_uvw].unwrap2.edgeToVertSelect () ; subobjectLevel = 1 )
	
	getVerts = ($.modifiers[Unwrap_UVW].getSelectedVertices() ) as array 

	p1 = $.modifiers[Unwrap_UVW].getVertexPosition 1 getVerts[1]
	p2 = $.modifiers[Unwrap_UVW].getVertexPosition 1 getVerts[2]

	w =  abs(p2[1] - p1[1] ) 
	h = abs(p2[2] - p1[2])

	if w > h then ( actionMan.executeAction 2077580866 "45330" ; 	print "UVAutoAlign x"	)-- Unwrap UVW: Align Horizontally to Pivot
	else 	(actionMan.executeAction 2077580866 "45329"  ;	print "UVAutoAlign y"	) -- Unwrap UVW: Align Vertically to Pivot 

-- 	subobjectLevel = 2
	)
catch()

)


macroScript AligntoEdge2 -- 6
category:"#MyKUI" 
toolTip:"AligntoEdge2" 
(
$.modifiers[#unwrap_uvw].unwrap.move ()
subobjectLevel = 2
-- getSelectedEdge = $.modifiers[#unwrap_uvw].unwrap6.getSelectedEdgesByNode $
actionMan.executeAction 2077580866 "45309"  -- Unwrap UVW: Align to Edge
-- $.modifiers[#unwrap_uvw].unwrap6.selectEdgesByNode getSelectedEdge $
)

macroScript UvStraighten3 -- 7
category:"#MyKUI" 
toolTip:"UvStraighten3" 
(
$.modifiers[#unwrap_uvw].unwrap.move ()
if subobjectLevel == 3 then ($.modifiers[#unwrap_uvw].unwrap2.faceToEdgeSelect() ;subobjectLevel = 2)
getSelectedEdge = $.modifiers[#unwrap_uvw].unwrap6.getSelectedEdgesByNode $
actionMan.executeAction 2077580866 "45309"  -- Unwrap UVW: Align to Edge
$.modifiers[#unwrap_uvw].unwrap2.edgeToFaceSelect() 
subobjectLevel = 3
actionMan.executeAction 2077580866 "40263"  -- Unwrap UVW: Straighten Edges
subobjectLevel = 2
$.modifiers[#unwrap_uvw].unwrap6.selectEdgesByNode getSelectedEdge $
)

macroScript constrain2 -- sft x
category:"#MyKUI" 
toolTip:"constrain2" 
(

	global constrainCallback 
	global constrainCallback_Text
	constrainCallback_Text =""

	if $.constrainType == 0 then 
	(
	$.constrainType = 1
	constrainCallback_Text = " ======= EDGE CONSTRAIN =======  ======= EDGE CONSTRAIN =======  ======= EDGE CONSTRAIN =======  ======= EDGE CONSTRAIN =======  ======= EDGE CONSTRAIN =======  ======= EDGE CONSTRAIN =======  ======= EDGE CONSTRAIN =======  ======= EDGE CONSTRAIN =======  ======= EDGE CONSTRAIN =======  ======= EDGE CONSTRAIN =======  ======= EDGE CONSTRAIN ======= "
	print "edge constrain"
	)
	else 
	(
	$.constrainType = 0
	print "edge constrain : Off"
	)
		
	try(unregisterRedrawViewsCallback constrainCallback)catch()
	fn constrainCallback =
	(	
		wPos2 = gw.getWinSizeX() / 100 -- horizontal position max = gw.getWinSizeX() 0 is left
		hPos2 =  gw.getWinSizeY() / 1.03  -- vertical position max = gw.getWinSizeY() . 0 is lower left

		gw.htext [wPos2,hPos2,0] (constrainCallback_Text as string) color: red
		gw.updateScreen() 
	)
	
	(RegisterRedrawViewsCallback constrainCallback)
	
	i = showregisteredRedrawViewsCallbacks ()
	print i

)

macroScript ignoreBackfaceing2 --ctl alt sht q
category:"#MyKUI" 
toolTip:"ignoreBackfaceing2" 
(
	global IgnoreBakcFacingDisplay
	global IgnoreBakcFacingDisplay_Text
	IgnoreBakcFacingDisplay_Text =""


	
	if $.ignoreBackfacing  == false then 
	(
		$.ignoreBackfacing = true
		IgnoreBakcFacingDisplay_Text = "Ignore Backfacing"
		print IgnoreBakcFacingDisplay_Text	)
	else if $.ignoreBackfacing  == true then 
	(	$.ignoreBackfacing = false
		print "ignoreBackfacing : Off"	)
		
	try(unregisterRedrawViewsCallback IgnoreBakcFacingDisplay)catch()
	fn IgnoreBakcFacingDisplay =
	(	
		wPos2 = gw.getWinSizeX() / 50 -- horizontal position max = gw.getWinSizeX() 0 is left
		hPos2 =  gw.getWinSizeY() / 1.12  -- vertical position max = gw.getWinSizeY() . 0 is lower left

		gw.htext [wPos2,hPos2,0] (IgnoreBakcFacingDisplay_Text as string) color: yellow
		gw.updateScreen() 
	)
	
	(RegisterRedrawViewsCallback IgnoreBakcFacingDisplay)
	
-- 	i = showregisteredRedrawViewsCallbacks ()
-- 	print i
)


macroScript SelectByAngle2 --ctl sht 1 
category:"#MyKUI" 
toolTip:"SelectByAngle2" 
(
if $.SelectByAngle == off then ( $.SelectByAngle = on ; $.selectAngle = 5 ; print "SelectByAngle2" )
else  ( $.SelectByAngle = off )
)

macroScript isolation2 -- alt q
category:"#MyKUI" 
toolTip:"isolation2"
(

-- if selection.count != 0 then (macros.run "#MyKUI" "real_isoLevels2" )
-- else if selection.count == 0 then (macros.run "#MyKUI" "real_isoLevels_isoBackward2" )

-- macros.run "# Scripts" "real_isoLevels_exitIso"
-- macros.run "# Scripts" "real_isoLevels_isoForward"
-- macros.run "# Scripts" "real_isoLevels_isoBackward"
if selection.count != 0 then (IsolateSelection.EnterIsolateSelectionMode() ; print "Isolate Selection")
else if selection.count == 0 then (IsolateSelection.ExitIsolateSelectionMode() ; print "Isolate Selection End")
-- 	actionMan.executeAction 0 "268"  -- Tools: Isolate Selection Toggle
)


macroScript NumericVertex32F -- sft 0
category:"#MyKUI" 
toolTip:"NumericFace32V"
( 
	try(
-- 	max move
	if getCommandPanelTaskMode() != #modify do max modify mode
	if classof $ != Editable_poly then modPanel.setCurrentObject $.baseobject
	if subobjectLevel != 1 then subobjectLevel = 1	
		
	PolyToolsSelect.NumericVertex 3 2 false 
	max zoomext sel
	print ("NumericFace 3 < Vert : " + (((($.GetSelection #vertex) as array).count ) as string ) )
	)
	catch(print ">>covertToEditPoly")
)

macroScript NumericFace43F -- 0
category:"#MyKUI" 
toolTip:"NumericFace43F"
( 
	try(
-- 	max move
	if getCommandPanelTaskMode() != #modify do max modify mode
	if classof $ != Editable_poly then modPanel.setCurrentObject $.baseobject
	if subobjectLevel != 1 then subobjectLevel = 1	
	PolyToolsSelect.NumericVertex 3 2 false 	
	vertCount = $.GetSelection #vertex	
	
-- 	max move
	if getCommandPanelTaskMode() != #modify do max modify mode
	if classof $ != Editable_poly then modPanel.setCurrentObject $.baseobject
	if subobjectLevel != 4 then subobjectLevel = 4	
	PolyToolsSelect.NumericFace 4 3 false 
	faceCount = $.GetSelection #Face
	max zoomext sel
	print ("4edge= " + (((faceCount as array).count ) as string )  + "    _____     3Vert= " + (((vertCount as array).count ) as string ) )
	)
	catch(print ">>covertToEditPoly")
)

macroScript remove2 -- x
category:"#MyKUI" 
toolTip:"remove2"
(
	if subobjectLevel == 1 then ($.EditablePoly.Remove () ; print "remove")
	if subobjectLevel == 2 then ($.EditablePoly.Remove () ; print "remove")
	if subobjectLevel == 4 then ($.EditablePoly.delete #Face ; print "remove")
	else max delete
	
-- 	if subobjectLevel == 1 then ($.EditablePoly.Remove () ; print "remove vertex")
-- 	if subobjectLevel == 2 then 
-- 	(	
-- 		$.EditablePoly.ConvertSelection #Edge #Vertex
-- 		vert = polyOp.getVertSelection $
-- 		subobjectLevel = 2
-- 		$.EditablePoly.Remove ()
-- 		subobjectLevel = 1
-- 		polyop.setVertSelection $ vert
-- 		print "remove edge"
-- 	)
-- 	if subobjectLevel == 4 then  ($.EditablePoly.delete #Face)
)


macroScript xView2 -- \
category:"#MyKUI" 
toolTip:"xView2"
	(
	if xViewChecker.on == off then 
		(
		xViewChecker.on = on
		xViewChecker.autoUpdate = on
		xViewChecker.activeIndex = 3
		print "Open Edge "
		)
-- 	else if xViewChecker.activeIndex == 3 then (xViewChecker.activeIndex = 6 ; print "OverlappingVertices")
-- 	else if xViewChecker.activeIndex == 6 then	 (xViewChecker.activeIndex = 5 ; print "Isolated Verted")
	
	else if xViewChecker.activeIndex == 3 then	 (xViewChecker.on = off ; print "xViewChecker End")
	)

	
macroScript FaceConvertConnectVertex --
category:"#MyKUI" 
toolTip:"FaceConvertConnectVertex"
(
	$.ConvertSelection #CurrentLevel #vertex
	subObjectLevel = 1
	actionMan.executeAction 369982487 "40061"  -- Editable Poly: Connect
	subObjectLevel = 4
	
	print "FaceConvertConnectVertex"
	
)
	
macroScript Cap2 -- sft c
category:"#MyKUI" 
toolTip:"Cap2"

(
	try(
		$.EditablePoly.ConvertSelection #CurrentLevel #Border
		subobjectLevel = 3
		actionMan.executeAction 369982487 "40060"  -- Editable Poly: Cap
		$.ConvertSelection #CurrentLevel #Edge
		subobjectLevel = 2
		$.EditablePoly.ConvertSelection #Edge #Face requireAll:on
		subobjectLevel = 4
		print "Cap2"
		)
	catch()
)


macroScript TrargetWeldI2
category:"#MyKUI" 
toolTip:"TrargetWeldI2"
(
	max move
	if getCommandPanelTaskMode() != #modify do max modify mode
	if classof $ != Editable_poly then modPanel.setCurrentObject $.baseobject
	if subobjectLevel != 1 then subobjectLevel = 1
	
	subobjectLevel = 1
	macros.run "Editable Polygon Object" "EPoly_TargetWeld"
	
	print "Trarget Weld Immediately"
)


macroScript QuickSlice2 -- ctlr + shift + Q
category:"#MyKUI" 
toolTip:"QuickSlice2"

(
	max move

	if getCommandPanelTaskMode() != #modify do max modify mode
	if classof $ != Editable_poly then modPanel.setCurrentObject $.baseobject
	if subobjectLevel != 2 then subobjectLevel = 2
-- 	curmod = Modpanel.getcurrentObject()
	$.EditablePoly.ToggleCommandMode #QuickSlice

	print "QuickSlice"
)


macroScript UVStraighten-- shift+T
category:"#MyKUI" 
toolTip:"UVStraighten"

($.modifiers[#unwrap_uvw].Straighten())

macroScript PolyDrawModeSub1-- Alt + D
category:"#MyKUI" 
toolTip:"PolyDrawModeSub1"
(
	try(
		if getCommandPanelTaskMode() != #modify then ( max modify mode )
		if (modPanel.getCurrentObject() ) as string != "Editable Poly" then ( modPanel.setCurrentObject $.baseObject )
		if subObjectLevel != 1 then (subObjectLevel = 1 )
				
		macros.run "PolyTools" "PolyDrawExtend"
		print "PolyDrawExtend"
	)
	catch ( print "error")
)

macroScript HidePickObject -- capslook
category:"#MyKUI" 
toolTip:"HidePickObject"
(
	pickNameTxt = getNodeByName PolyBoost.PolyDrawPicktext
	if pickNameTxt != undefined then
	(
		pickNameTxt.isHidden = not pickNameTxt.isHidden
	)
-- 	try(
-- 		pickNameTxt = $ getNodeByName PolyBoost.PolyDrawPicktext
-- 		if pickNameTxt.isHidden == false then (pickNameTxt.isHidden = true )
-- 		else (pickNameTxt.isHidden = false ) )
-- 	catch(print ">> error")
)

macroScript PickSurface -- F6
category:"#MyKUI" 
toolTip:"PickSurface"
(
	global PickTextCallback 
	try(unregisterRedrawViewsCallback PickTextCallback)catch()
	fn PickTextCallback =(	
		hPos = gw.getWinSizeY() / 1.1
		gw.htext [mouse.screenpos.x , hPos , 0] "----  PickSurface  ----" color: yellow bold:true
		gw.updateScreen() )
	(RegisterRedrawViewsCallback PickTextCallback)

	try(
		max move
		macros.run "PolyTools" "PolyDrawTypeSurface" 
		macros.run "Ribbon - Modeling" "PolyDrawPickButton" 
-- 		PolyBoost.PolyDrawPickNode()	
		
		
		
		MaxCui3.PickNode_lbl.text = (PolyBoost.PolyDrawPicktext as string )
		print ("PickSurface  ----  " + (PolyBoost.PolyDrawPicktext as string ))
			
		PickNodeSelectionText = getNodeByName PolyBoost.PolyDrawPicktext
-- 		freeze PickNodeSelectionText	
-- 		PickNodeSelectionText.showFrozenInGray = off
-- 		PickNodeSelectionText.wirecolor = color 115 115 115

		
		try(unregisterRedrawViewsCallback PickTextCallback)catch()
	)
	catch
		(
			print "error"
			try(unregisterRedrawViewsCallback PickTextCallback)catch()
		) 
)
			
			/*
(
		print ("Pick select"	)
		try(
		
-- 		max move
-- 		macros.run "PolyTools" "PolyDrawTypeSurface" 
-- 		macros.run "Ribbon - Modeling" "PolyDrawPickButton" 
			
		PolyBoost.PolyDrawPickNode()	
		MaxCui3.PickNode_lbl.text = (PolyBoost.PolyDrawPicktext as string )
		print ("Pick      " + (PolyBoost.PolyDrawPicktext as string ))
		)
		catch(print "error")
)
*/

macroScript ConvertToEdge -- ctrl + 2
category:"#MyKUI" 
toolTip:"ConvertToEdge"
(
	$.ConvertSelection #CurrentLevel #Edge
	subobjectLevel = 2
)

macroScript SoftSelectionFallOff1 -- shift + j 
category:"#MyKUI" 
toolTip:"SoftSelectionFallOff1"
(
	try(
	actionMan.executeAction 369982487 "40029"
	$.falloff = 1)
	catch()
)

macroScript vertexX0 -- 
category:"#MyKUI" 
toolTip:"vertexX0"
(
	try
	(
		showEndResultState = showEndResult
		If subObjectLevel == 2 then 
			($.EditablePoly.ConvertSelection #Edge #Vertex)
		else 
			()
		showEndResult = false
		macros.run "Ribbon - Modeling" "AlignX"

		obj = selection[1]
		vertexIndex = polyOp.getVertSelection $
		for vertexIndex in vertexIndex do
		(
			vertPos = polyOp.getVert obj vertexIndex
			vertPos.x = 0
			polyOp.setVert obj vertexIndex vertPos
		)
		update obj
		showEndResult = showEndResultState
		print "vertexX0 ok"
	)
	catch(print "error")
)

macroScript TargetOpacity095 -- alt + x 
category:"#MyKUI" 
toolTip:"TargetOpacity095"
(
try
	(
		sel = selection as array 
		for obj in sel do
		(
			if selection.count != 0 do  with redraw off 
			(
				obj.visibility = Bezier_Float()
				if obj.visibility.controller.value == 1 then
				(
					obj.visibility = Bezier_Float() 
					obj.visibility.controller.value = 0.9999
					CompleteRedraw
					print "visibility 0.9999"
				)
				else 
				(
					obj.visibility = Bezier_Float() 
					obj.visibility.controller.value = 1
					CompleteRedraw
					print "visibility 1.0"
				)
			)
		)
	)
catch(print "error")
	
)

macroScript SweeoProfile
category:"#MyKUI" 
toolTip:"SweeoProfile"
(
	try(
	modPanel.addModToSelection (Sweep ()) ui:on
	$.modifiers[#Sweep].CurrentBuiltInShape = 2
	$.modifiers[#Sweep][#Bar_Section].length = 0.5
	$.modifiers[#Sweep][#Bar_Section].width = 0.5
	)
	
	catch()
)



macroScript AutoSmoothEdgeToFace
category:"#MyKUI" 
toolTip:"AutoSmoothEdgeToFace"
(
	if selection.count != 0  and  classOf $.baseobject == Editable_Poly then
	(

		selEdge = $.EditablePoly.getSelection #Edge 
		$.EditablePoly.SelectEdgeRing ()
		$.EditablePoly.ConvertSelection #Edge #Face
		subobjectLevel = 4

		$.autoSmoothThreshold = 180
	-- 	macros.run "Editable Polygon Object" "EPoly_Autosmooth"
		polyop.autoSmooth $
		subobjectLevel = 2
		$.EditablePoly.setSelection #Edge selEdge
	)
)
macroScript PSUseSelectedSwitcher -- Spcae
category:"#MyKUI"
toolTip:"PolyShift UseSelectedSwitcher"
(
	if PolyToolsUI.PSButtons[1] == true then (
		if PolyToolsUI.PSUseSelected  == undefined then 
		(
			PolyToolsUI.PSUseSelected  = true
			PolyToolsUI.PolyShiftSettings()
			PSUS_Text = "PS UseSelected = On"
			print "PolyShift UseSelected = on"
		)
			

		if PolyToolsUI.PSUseSelected  == false then 
		(
			PolyToolsUI.PSUseSelected  = true
			PolyToolsUI.PolyShiftSettings()
			PSUS_Text = "PS UseSelected = On"
			print ("PolyShift UseSelected = on ")	
		)
		else 
		(
			PolyToolsUI.PSUseSelected  = false
			PolyToolsUI.PolyShiftSettings()
			PSUS_Text = "PS UseSelected = Off"
			print ("PolyShift UseSelected = off")	
		) )
	else (
		if PolyToolsUI.PDButtons[4] == undefined then 
		(
			PolyToolsUI.PDButtons[4] = true
			PolyBoost.ToolToggle 1 4 PolyToolsUI.PDButtons[4]	
			print "Extend"
		)  
		else if PolyToolsUI.PDButtons[4] == true then 
		(
			PolyToolsUI.PDButtons[6] = true
			PolyBoost.ToolToggle 1 6 PolyToolsUI.PDButtons[6]
			print "Optimize"
		)	
		else 
		(
			PolyToolsUI.PDButtons[4] = true
			PolyBoost.ToolToggle 1 4 PolyToolsUI.PDButtons[4]
			print "Extend"
		) )
)

macroScript ExtendOptimizeSwitcher  -- Ctrl + Space
category:"#MyKUI"
toolTip:"ExtendOptimizeSwitcher"
(
	CurMod =  modPanel.getCurrentObject() 
	if CurMod as string == "Editable Poly" then 
	(
		
		if PolyToolsUI.PDButtons[4] == undefined then 
		(
			PolyToolsUI.PDButtons[4] = true
			PolyBoost.ToolToggle 1 4 PolyToolsUI.PDButtons[4]	
			print "Extend"
		)  
		else if PolyToolsUI.PDButtons[4] == true then 
		(
			PolyToolsUI.PDButtons[6] = true
			PolyBoost.ToolToggle 1 6 PolyToolsUI.PDButtons[6]
			print "Optimize"
		)	
		else 
		(
			PolyToolsUI.PDButtons[4] = true
			PolyBoost.ToolToggle 1 4 PolyToolsUI.PDButtons[4]
			print "Extend"
		)
	)
-- 	else ( unregisterRedrawViewsCallback PD_SwitcherCallback ) 

	
	

)

macroScript Snap_Mode -- s
category:"#MyKUI"
toolTip:"Snap_Mode"
(

if snapMode.active == true  then	
(
	snapMode.active = false  
	try
	(
	if snapmode.getOSnapItemActive 4 1 == true  then 	(MaxCui3.Snap_Grid.state = false 	 )
	if snapmode.getOSnapItemActive 7 1 == true  then	(MaxCui3.Snap_Ver.state = false 	 ) 
	if snapmode.getOSnapItemActive 7 3 == true  then 	(MaxCui3.Snap_Edge.state = false 	 )
	if snapmode.getOSnapItemActive 7 5  == true  then (MaxCui3.Snap_Face.state = false 	 )
	if snapmode.getOSnapItemActive 7 4 == true  then 	(MaxCui3.Snap_Mid.state = false 	 )
	) 
	catch()
)	
else 
(
	snapMode.active = true  
	try 
	(
	if snapmode.getOSnapItemActive 4 1 == true  then 	(MaxCui3.Snap_Grid.state = true 	 )
	if snapmode.getOSnapItemActive 7 1 == true  then	(MaxCui3.Snap_Ver.state = true 	 ) 
	if snapmode.getOSnapItemActive 7 3 == true  then 	(MaxCui3.Snap_Edge.state = true 	 )
	if snapmode.getOSnapItemActive 7 5  == true  then (MaxCui3.Snap_Face.state = true 	 )
	if snapmode.getOSnapItemActive 7 4 == true  then 	(MaxCui3.Snap_Mid.state = true 	 )
	)
	catch()
)

)

macroScript TurboSmoothMod_on -- ctlr + 7
category:"#MyKUI"
toolTip:"TurboSmoothMod_on"
(
	try
	(
		TurboModGetClass = getClassInstances TurboSmooth_Pro
		(getClassInstances TurboSmooth_Pro).enabled = true
		
-- 		TurboModGetClass.useRenderIterations = 1
-- 		TurboModGetClass.renderIterations = 4

		print "TurboSmoothMod_on"

	)
	catch(print "TurboSmoothMod_on error")
	
	
)

macroScript TurboSmoothMmod_toggle -- 7
category:"#MyKUI"
toolTip:"TurboSmoothMmod_toggle"
(
	try
	(
		for obj in selection do 
		(
			for i = 1 to obj.modifiers.count do 
			(
				local mod = obj.modifiers[i]
				if classof mod == TurboSmooth_Pro then
				(
					if mod.enabled == false then ( mod.enabled = true )
					else ( mod.enabled = false )
					print ("TurboSmoothMmod   " + (mod.enabled as string))
				)
			)
		)
	)
	catch(print "TurboSmoothMmod_toggle error")
)

macroScript TurboSmoothMod_off -- shift + 7
category:"#MyKUI"
toolTip:"TurboSmoothMod_off"
(
	try
	(
		TurboModGetClass = getClassInstances TurboSmooth_Pro
		(getClassInstances TurboSmooth_Pro).enabled = false
		print "TurboSmoothMod_off"
	)

	catch(print "TurboSmoothMod_off error")
)



macroScript TB_Pro -- none
category:"#MyKUI"
toolTip:"TB_Pro"
(
	try 
	(
		if modPanel.setCurrentObject $.modifiers[#TurboSmooth_Pro] == ok then
			(messagebox "TurboSmoothPro already exists" title:"Warning" beep:off )
	) 
	catch 
	(
		sel = selection as array 
		for obj in sel do 
		(
			tp = TurboSmooth_Pro()
			addModifier obj tp  
			obj.modifiers[#TurboSmooth_Pro].creaseSmmoothingGroups = 1
			obj.modifiers[#TurboSmooth_Pro].creaseValue = 2
			obj.modifiers[#TurboSmooth_Pro].iterations = 3	
		)
	)
)

macroScript collapseTo -- Shift + Q 
category:"#MyKUI"
toolTip:"collapseTo"
(
CurMod =  modPanel.getCurrentObject() 	
ModIndex = modPanel.getModifierIndex $ CurMod

if CurMod as string == "Shell:Shell" then 
( 
	modPanel.addModToSelection (Edit_Poly ()) ui:on
	maxOps.CollapseNodeTo $ ModIndex off
 )
 else ( maxOps.CollapseNodeTo $ ModIndex off )
	
	
)

macroScript createShape -- Shift + L
category:"#MyKUI"
toolTip:"createShape"
(
	
	
	Local_Time = getLocalTime() 
	HourTime = ((Local_Time[5] * 60) * 60)
	MinTime = (Local_Time[6] * 60)
	SecTime = (Local_Time[7]) 
	TimeTime = (HourTime + MinTime + SecTime) as string

	max modify mode
	showEndResult = false
	modPanel.setCurrentObject $.baseobject

	ele = polyop.getFaceSelection $
	new_name = $.name + "_Shape_" +TimeTime

	$.EditablePoly.createShape new_name off $
	select (getNodeByName new_name)	
	
	$.render_displayRenderMesh = true
-- 	$.render_thickness = 1.0
	$.render_sides = 5

	/*
	https://help.autodesk.com/view/MAXDEV/2021/ENU/?guid=GUID-6C6A35EB-DD5F-40C1-9869-0938849F6842
	*/
)

macroScript Legacy_Chamfer -- Ctrl + Shift + L
category:"#MyKUI"
toolTip:"Legacy_Chamfer"
(
	try(
		if subObjectLevel == 2 then 
		(
			-- 	$.PopupDialog #Chamfer
			$.toggleCommandMode #ChamferEdge
			$.edgeChamfer = 2
			$.edgeChamferMiteringType = 2
			$.edgeChamferSmooth = off
		)
		else if subObjectLevel == 1 then 
		(
			$.toggleCommandMode #ChamferVertex
			$.vertexChamfer = 2
			$.vertexChamferOpen = on	
			$.chamferVertexDepth = 0
			$.chamferVertexSegments = 0
		)
		else if subObjectLevel == 3 then 
		(
			$.ConvertSelection #CurrentLevel #Edge
			subobjectLevel = 2
			$.toggleCommandMode #ChamferEdge
			$.edgeChamfer = 2
			$.edgeChamferMiteringType = 1
			$.edgeChamferSmooth = off
		)
	)
	catch()
			
)

macroScript Sel_Baseobject -- `
category:"#MyKUI"
toolTip:"Sel_Baseobject"
(
	try
	(
		if modPanel.getCurrentObject() as string == "Editable Poly" or modPanel.getCurrentObject() as string == "Editable Spline" then 
		(
			max modify mode
			if showEndResult == true then 
				( 
					showEndResult = false 
					$.modifiers[#TurboSmooth_Pro].enabled = false	
				)
			else 
				(
					showEndResult = true
					$.modifiers[#TurboSmooth_Pro].enabled = true	
				)
		)
		else
		(
			max modify mode
			modPanel.setCurrentObject $.baseobject
			subObjectLevel = 1
		)
	)
	catch()
	
-- 	if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
-- 	(
-- 		if modPanel.getCurrentObject() as string == "Editable Poly" or modPanel.getCurrentObject() as string == "Editable Spline" then 
-- 		(
-- 			max modify mode
-- 			if showEndResult == true then showEndResult = false else showEndResult = true
-- 		)
-- 		else
-- 		(
-- 			max modify mode
-- 			modPanel.setCurrentObject $.baseobject
-- 			subObjectLevel = 1
-- 		)
-- 	)
	
)
	
macroScript Material_Window -- M
category:"#MyKUI"
toolTip:"Material_Window"
( fileIn(MiniScriptDir +  "Window_MaterialEditor.ms" ) )

macroScript Layer_Window -- F8
category:"#MyKUI"
toolTip:"Layer_Window"
( fileIn(MiniScriptDir +  "Window_LayerExplorer.ms" ) ) 

macroScript Sciprt_Window -- F9
category:"#MyKUI"
toolTip:"Sciprt_Window" 
( fileIn(MiniScriptDir +  "Winsdow_MaxScript.ms" ) ) 

macroScript Normal_mod -- Shift + N
category:"#MyKUI"
toolTip:"Normal_mod"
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


macroScript Rotate_right_90 -- right
category:"#MyKUI"
toolTip:"Rotate_right_90"
	(rotate $ (angleaxis 90 [0,0,1]))

macroScript Rotate_left_90 -- left
category:"#MyKUI"
toolTip:"Rotate_left_90"
	(rotate 6 (angleaxis -90 [0,0,1]))


macroScript Rotate_up_90 -- up
category:"#MyKUI"
toolTip:"Rotate_up_90"
	( rotate $ (angleaxis -90 [1,0,0]) )

macroScript Rotate_down_90 -- down
category:"#MyKUI"
toolTip:"Rotate_down_90"
	( rotate $ (angleaxis 90 [1,0,0]) )

	
macroScript Attach_hotket -- Shift + A
category:"#MyKUI"
toolTip:"Attach_hotket"
	(
		
	max modify mode
	modPanel.setCurrentObject $.baseobject
	if modPanel.getCurrentObject() as string == "Editable Poly" then $.EditablePoly.enterPickMode #Attach	
	else if modPanel.getCurrentObject() as string == "Editable Spline" then ApplyOperation Edit_Spline Splineops.startAttach
	
	)
	
macroScript Attach_Mode_hotket -- Ctrl + Shift + A
category:"#MyKUI"
toolTip:"Attach_Mode_hotket"
	(
	max modify mode
	modPanel.setCurrentObject $.baseobject
	macros.run "Ribbon - Modeling" "AttachList"
	)
	
macroScript Detach_hotket -- Ctrl + Shift + D
category:"#MyKUI"
toolTip:"Detach_hotket"
	(
	modPanel.setCurrentObject $.baseobject
	showEndResult = false 
	
	LcT = getLocalTime() 
	h = ((LcT[5] * 60) * 60)
	m = (LcT[6] * 60)
	s = (LcT[7]) 
	t = (h + m +  s) as string
	
	if modPanel.getCurrentObject() as string == "Editable Poly" then
	(
		ele = polyop.getFaceSelection $
		new_name = $.name + "_Detach_" + t
		polyop.detachFaces $ ele asNode:true name:new_name delete:true
		new_obj = getNodeByName new_name 
		select new_obj
		$.wirecolor = color (random 0 255) (random 0 255) (random 0 255)
	)
	else if modPanel.getCurrentObject() as string == "Editable Spline" then
	(
		splineOps.detach $
	)
	
	)

macroScript Detach_clone_hotket -- Ctrl + Shift +Alt + D
category:"#MyKUI"
toolTip:"Detach_clone_hotket"
	(
	modPanel.setCurrentObject $.baseobject
	showEndResult = false 
		
	LcT = getLocalTime() 
	h = ((LcT[5] * 60) * 60)
	m = (LcT[6] * 60)
	s = (LcT[7]) 
	t = (h + m +  s) as string
	
	ele = polyop.getFaceSelection $
	new_name = $.name + "_Detach_" + t
	
	
	polyop.detachFaces $ ele asNode:true name:new_name delete:false
	new_obj = getNodeByName new_name 
	select new_obj
	$.wirecolor = color (random 0 255) (random 0 255) (random 0 255)						
	)
	


macroScript split_Edges -- Ctrl + B
category:"#MyKUI"
toolTip:"split_Edges"
	(
		i = subObjectLevel
		if i == 5 then 
			($.EditablePoly.ConvertSelectionToBorder #Element #Edge)
		else if i == 4 then 
			($.EditablePoly.ConvertSelectionToBorder #Face #Edge)
		$.EditablePoly.splitEdges ()
		
	)
	
------------------------------------- symeetry -------------------------------------
	
macroScript symmetry_zero -- Ctrl + Shift + S
category:"#MyKUI"
toolTip:"symmetry_zero"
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
			
macroScript symmetry_flip_changer -- Ctrl + Shift + F
category:"#MyKUI"
toolTip:"symmetry_flip_changer"
	(
	MaxVer = maxVersion()
	if MaxVer[8] > 2022 then
		(
			if $.modifiers[#Symmetry].PlanarX == on then
				case of
				(
					($.modifiers[#Symmetry].PlanarFlipX == on) : $.modifiers[#Symmetry].PlanarFlipX = off
					($.modifiers[#Symmetry].PlanarFlipX == off) : $.modifiers[#Symmetry].PlanarFlipX = on

				)
					
			if $.modifiers[#Symmetry].PlanarY == on then
				case of
				(
					($.modifiers[#Symmetry].PlanarFlipY == on) : $.modifiers[#Symmetry].PlanarFlipY = off
					($.modifiers[#Symmetry].PlanarFlipY == off) : $.modifiers[#Symmetry].PlanarFlipY = on

				)
				
			if $.modifiers[#Symmetry].PlanarZ == on then
				case of
					(
						($.modifiers[#Symmetry].PlanarFlipZ == on) : $.modifiers[#Symmetry].PlanarFlipZ = off
						($.modifiers[#Symmetry].PlanarFlipZ == off) : $.modifiers[#Symmetry].PlanarFlipZ = on
					)
		)
	else 
	( 
		if $.modifiers[#Symmetry].flip == on then $.modifiers[#Symmetry].flip = off
		else $.modifiers[#Symmetry].flip = on
	)
	
	)
	
macroScript symmetry_changer -- Ctrl + Shift + S
category:"#MyKUI"
toolTip:"symmetry_changer"
	(
	fn sym_x =
	(
		$.modifiers[#Symmetry].PlanarX = off
		$.modifiers[#Symmetry].PlanarY = on
		$.modifiers[#Symmetry].PlanarZ = off
	)
	fn sym_y =
	(
		$.modifiers[#Symmetry].PlanarX = off
		$.modifiers[#Symmetry].PlanarY = off
		$.modifiers[#Symmetry].PlanarZ = on
	)
	fn sym_z =
	(
		$.modifiers[#Symmetry].PlanarX = on
		$.modifiers[#Symmetry].PlanarY = off
		$.modifiers[#Symmetry].PlanarZ = off
	)

	MaxVer = maxVersion()
	if MaxVer[8] > 2022 then 
	(
	case of
		(
			($.modifiers[#Symmetry].PlanarX == on) : sym_x()
			($.modifiers[#Symmetry].PlanarY == on) : sym_y()
			($.modifiers[#Symmetry].PlanarZ == on) : sym_z()
		)
	)
	else
	(
		sym_axis = $.modifiers[#Symmetry].axis 
		if sym_axis == 0 then $.modifiers[#Symmetry].axis = 1
		else if sym_axis == 1 then $.modifiers[#Symmetry].axis = 2
		else if sym_axis == 2 then $.modifiers[#Symmetry].axis = 0
	)
	)

macroScript Auto_symmetry -- Shift + S
category:"#MyKUI"
toolTip:"Auto_symmetry"
(
	
	
	fn sym_flip_fn FlipX = 
	(
		MaxVer = maxVersion()
		if MaxVer[8] > 2022 then 
		(
			$.modifiers.enabled = false
			modPanel.addModToSelection (symmetry ()) ui:on        
			$.modifiers[#Symmetry].PlanarX = on
			$.modifiers[#Symmetry].PlanarZ = off
			$.modifiers[#Symmetry].PlanarY = off
			$.modifiers[#Symmetry].PlanarFlipX = FlipX
			$.modifiers[#Symmetry].slice = 1
			$.modifiers[#Symmetry].weld = 1
			$.modifiers[#Symmetry].threshold = 0.01
			$.modifiers.enabled = true
		)
		else 
		(
			$.modifiers.enabled = false
			modPanel.addModToSelection (symmetry ()) ui:on        
			$.modifiers[#Symmetry].flip = on
			$.modifiers[#Symmetry].threshold = 0.01
			$.modifiers.enabled = true
		)
	)

	try 
	(
		if modPanel.setCurrentObject $.modifiers[#Symmetry] == ok then 
		(	
			modPanel.setcurrentObject $.modifiers[#Symmetry]
			$.modifiers[#Symmetry].enabled = true
		)
	)
	catch
	(

		if subobjectLevel != 2 then  -- create mode stmmetry
			(
			print ("create mode symmetry")
			
			modPanel.setCurrentObject $.baseObject
			subobjectLevel = 0
			$.modifiers.enabled = false
			max create mode
			
			selection.pivot.x = 0        
			selection.pivot.y = 0
			
			sel = selection as array
			
			for obj in sel do
			(
				modPanel.setCurrentObject obj.baseObject
				base_obj = obj.baseObject as string
				
				if base_obj == "Editable Spline" then 
				(
					sym_flip_fn on	
				)
				else if base_obj == "Editable Poly" then 
				(
					num_vert = polyop.getNumVerts $
					sum_vert = 0
		-- 			print (num_vert)
					for i=1 to	num_vert do
					(
						get_vert = polyop.getVert $ i
						sum_vert += get_vert.x
					)
		-- 			print(sum_vert)
					if sum_vert > 0 then 
					(
						print "-0"
						sym_flip_fn off
						subobjectLevel = 1
						selection.pivot.x = 0        
						selection.pivot.y = 0
					)
					else 
					( 
						print "+0"
						sym_flip_fn on
						subobjectLevel = 1
						selection.pivot.x = 0        
						selection.pivot.y = 0	
					)
				)
			)
			)
		else -- edge selection stmmetry
		(
			print ("edge selection symmetry")
			$.modifiers.enabled = false
			num_vert = polyop.getNumVerts $
			sum_vert = 0
			
			for i=1 to	num_vert do
			(
				get_vert = polyop.getVert $ i
				sum_vert += get_vert.x
			)
			
			sel_edge = polyOp.getEdgeSelection $ as array
			get_vert = polyop.getEdgeVerts $ sel_edge[1]
			get_pos = polyop.getVert $ get_vert[1]
			avg_pos = (sum_vert/num_vert) 
		-- 	print (avg_pos)
		-- 	print(abs(get_pos.x))
			if avg_pos > 0 then
			(
				print "+0"
		-- 		print avg_pos
		-- 		print get_pos.x
				if avg_pos < get_pos.x then 
				(sym_flip_fn on)
				else 
				(sym_flip_fn off)
			)
			else
			(
				print "-0"
		-- 		print avg_pos
		-- 		print get_pos.x
				if avg_pos < get_pos.x then 
				(sym_flip_fn on)
				else 
				(sym_flip_fn off)
				
			)
		)
	)
)

	

macroScript Z_Exp_Hotkey -- [
category:"#MyKUI"
toolTip:"Z_Exp_Hotkey"
(
	folderfilestring = "c:\Temp\exported.obj" --this is the filename to save as...
	
	if $ != undefined do 
		exportFile folderfilestring  #noPrompt selectedOnly:true using:Wavefront_Object #noPrompt --this saves ("copies") the objects as a file
)

macroScript Z_Imp_Hotkey -- ]
category:"#MyKUI"
toolTip:"Z_Imp_Hotkey"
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

macroScript Z_Imp_PLY_Hotkey -- Ctrl + ]
category:"#MyKUI"
toolTip:"Z_Imp_PLY"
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
macroScript Z_Exp_PLY_Hotkey -- Ctrl + [
category:"#MyKUI"
toolTip:"Z_Exp_PLY"
(
-- 	on Z_exp_ply pressed do
-- 	(
		folderfilestring = "c:\Temp\exported.ply" --this is the filename to save as...
		
		if $ != undefined do 
			exportFile folderfilestring  #noPrompt selectedOnly:true using:Wavefront_Object #noPrompt --this saves ("copies") the objects as a file
-- 	)
)
macroScript bridge2 -- Shift + B
	Category:"#MyKUI"
	Tooltip:"bridge2"
	(
		$.bridgeSelected = 1
		$.EditablePoly.Bridge ()
	)

macroScript SS_EdgeDistOnOff -- J
	Category:"#MyKUI"
	Tooltip:"Soft Selection Distance on/off"
	(
		i = $.ssUseEdgeDist
		if i == true do
			$.ssUseEdgeDist = off
			$.ssEdgeDist = 1000
		if i == false do
			$.ssUseEdgeDist = on
			$.ssEdgeDist = 1000
		if $.falloff == 20 do
			$.falloff = 1
	)
   
macroScript SS_Initialized-- K
	Category:"#MyKUI"
	Tooltip:"Soft Selection Initialized"
	(
        $.ssUseEdgeDist = off
        $.falloff = 20
        $.pinch = 0
        $.bubble = 0
	) 


macroScript Local_View -- Y
	category:"#MyKUI"
	toolTip:"View Locla coordsys Toggle"
	(
		maniptype = toolMode.commandmode as string
		varAxis = getRefCoordSys() as string
		case of
		(
			(varAxis == "hybrid"): toolMode.coordsys #local
			(varAxis == "screen"): toolMode.coordsys #view
			(varAxis == "parent"): toolMode.coordsys #view
			(varAxis == "local"): toolMode.coordsys #view
			(varAxis == "gimbal"): toolMode.coordsys #view
			(varAxis == "grid"): toolMode.coordsys #view
			(varAxis == "working"): toolMode.coordsys #view
			(varAxis == "world"): toolMode.coordsys #local
			(varAxis == "working_pivot"): toolMode.coordsys #view
		)
	)
macroScript Screen_View -- Shift + Y
	category:"#MyKUI"
	toolTip:"View Local coordsys Toggle"
	(
		maniptype = toolMode.commandmode as string
		varAxis = getRefCoordSys() as string
		case of
		(
			(varAxis == "hybrid"): toolMode.coordsys #screen
			(varAxis == "screen"): toolMode.coordsys #view
			(varAxis == "parent"): toolMode.coordsys #view
			(varAxis == "local"): toolMode.coordsys #view
			(varAxis == "gimbal"): toolMode.coordsys #view
			(varAxis == "grid"): toolMode.coordsys #view
			(varAxis == "working"): toolMode.coordsys #view
			(varAxis == "world"): toolMode.coordsys #screen
			(varAxis == "working_pivot"): toolMode.coordsys #screen
		)
	)
macroscript AlignPivotBasachi -- U
	category:"#MyKUI"
	tooltip:"Align Pivot Basachi"
(	
	global prevSnapIsEdge
	global fixPivotPosition
	
	showEndResult = false
	
	fn ResetPivotToWorld = 
	(
		userTool = toolmode.commandMode
		
		toolmode.commandMode = #move
		toolMode.coordsys #world
		setCoordCenter #Selection
		
		toolmode.commandMode = #uscale
		toolMode.coordsys #world
		setCoordCenter #Selection
		
		toolmode.commandMode = #rotate
		toolMode.coordsys #world
		setCoordCenter #Selection
		
		toolmode.commandMode = userTool
		prevSnapIsEdge = false
	)	
	fn PivotToggle =
	(
		userTool = toolmode.commandMode
		
		if getRefCoordSys() != #working_pivot then
		(
			toolmode.commandMode = #move
			toolMode.coordsys #working_pivot
			if fixPivotPosition == true then setCoordCenter #system
			else setCoordCenter #Selection
			
			toolmode.commandMode = #uscale
			toolMode.coordsys #working_pivot
			if fixPivotPosition == true then setCoordCenter #system
			else setCoordCenter #Selection
			
			toolmode.commandMode = #rotate
			toolMode.coordsys #working_pivot
			if fixPivotPosition == true then setCoordCenter #system
			else setCoordCenter #Selection
		)
		else
		(
			toolmode.commandMode = #move
			toolMode.coordsys #world
			setCoordCenter #Selection
			
			toolmode.commandMode = #uscale
			toolMode.coordsys #world
			setCoordCenter #Selection
			
			toolmode.commandMode = #rotate
			toolMode.coordsys #world
			setCoordCenter #Selection
		)
		toolmode.commandMode = userTool
	)
	fn SetWorkingPivot TM = 
	(
		userTool = toolmode.commandMode
		
		toolmode.commandMode = #move
		toolMode.coordsys #working_pivot
		if fixPivotPosition == true then setCoordCenter #system
		else setCoordCenter #Selection
		WorkingPivot.setTM TM
		
		toolmode.commandMode = #uscale
		toolMode.coordsys #working_pivot
		if fixPivotPosition == true then setCoordCenter #system
		else setCoordCenter #Selection
		WorkingPivot.setTM TM
		
		toolmode.commandMode = #rotate
		toolMode.coordsys #working_pivot
		if fixPivotPosition == true then setCoordCenter #system
		else setCoordCenter #Selection
		WorkingPivot.setTM TM
		
		toolmode.commandMode = userTool
	)
	fn VertSnap vert =
	(
		fixPivotPosition = false
		faces = (polyop.getFacesUsingVert $ vert as array)
		faceNormal = [0,0,0] 
		for f in faces do
			faceNormal += polyop.getFaceNormal $ f
		p = Point()
		p.pos =  polyOp.getVert $ vert
		p.dir = faceNormal
		SetWorkingPivot (p.transform)
		delete p
		prevSnapIsEdge = false
	)
	fn TwoVertsSnap verts =
	(
		fixPivotPosition = false
		vPos1 =  polyOp.getVert $ verts[1]
		vPos2 =  polyOp.getVert $ verts[2]
		p = Point()
		p.dir = vPos1 - vPos2
		p.pos = (vPos1 + vPos2)/2.0
		userTool = toolmode.commandMode
		SetWorkingPivot (p.transform)
		delete p
		prevSnapIsEdge = false
	)
	fn TwoVertsSnapSpline vPos1 vPos2 =
	(
		fixPivotPosition = false
		p = Point()
		p.dir = vPos1 - vPos2
		p.pos = (vPos1 + vPos2)/2.0
		userTool = toolmode.commandMode
		SetWorkingPivot (p.transform)
		delete p
		prevSnapIsEdge = false
	)
	fn EdgeSnap edg  =
	(
		fixPivotPosition = false
		global prevEdge
		global prevObj
		global change
		
		connectedFaces = polyop.getFacesUsingEdge $ edg as array
		faceMiddle_Z = [0,0,0]
		for f in connectedFaces do faceMiddle_Z += polyop.getFaceNormal $ f
		
		containedVerts = polyop.getVertsUsingEdge $ edg as array
		vPos1 =  polyOp.getVert $ containedVerts[1]
		vPos2 =  polyOp.getVert $ containedVerts[2]
		
		TMpos = (vPos1 + vPos2)/2.0
		edgVec_X = normalize(vPos1 - vPos2)
		vec_Y = normalize(cross edgVec_X faceMiddle_Z)
		faceMiddle_Z = normalize(cross vec_Y edgVec_X)
		
		if prevEdge == edg and prevObj == $ and prevSnapIsEdge == true and connectedFaces.count == 2 then
		(
			if change == 0 then
			(				
				change = 1
				face1_Z = polyop.getFaceNormal $ connectedFaces[1]
				vec1_Y = normalize(cross edgVec_X face1_Z)
				SetWorkingPivot (matrix3 edgVec_X vec1_Y face1_Z TMpos)
			)
			else if change == 1 then
			(
				change = 2
				face2_Z = polyop.getFaceNormal $ connectedFaces[2]
				vec2_Y = normalize(cross edgVec_X face2_Z)
				SetWorkingPivot (matrix3 edgVec_X vec2_Y face2_Z TMpos)
			)
			else if change == 2 then
			(
				change = 0
				SetWorkingPivot (matrix3 edgVec_X vec_Y faceMiddle_Z TMpos)
			)			
		)
		else
		(
			SetWorkingPivot (matrix3 edgVec_X vec_Y faceMiddle_Z TMpos)
			prevEdge = edg
			prevObj = $
			prevSnapIsEdge = true
			change = 0
		)
 	)
	fn FaceSnap face = 
	(
		fixPivotPosition = false
		TMpos = polyop.getFaceCenter $ face
		faceEdges = polyop.getEdgesUsingFace $ face as array
		edgeVerts = polyop.getVertsUsingEdge $ faceEdges[1] as array
		vPos1 = polyOp.getVert $ edgeVerts[1]
		vPos2 = polyOp.getVert $ edgeVerts[2]
		edgVec_X = normalize(vPos1 - vPos2)
		faceNormal_Z = polyop.getFaceNormal $ face
		vec_Y = normalize(cross edgVec_X faceNormal_Z)
		SetWorkingPivot (matrix3 edgVec_X vec_Y faceNormal_Z TMpos)
		prevSnapIsEdge = false
	)
	fn ManyFacesSnap faces =
	(
		fixPivotPosition = false
		faceNormal_Z = [0,0,0] 
		TMpos = [0,0,0]
		for f in faces do
		(
			faceNormal_Z += polyop.getFaceNormal $ f
			TMpos += polyop.getFaceCenter $ f
		)
		TMpos /= faces.count
		p = Point()
		p.dir = faceNormal_Z
		SetWorkingPivot (matrix3 p.transform[1] p.transform[2] p.transform[3] TMpos)
		delete p
		prevSnapIsEdge = false
	)
	if (mouse.pos)[1] < 0 or (mouse.pos)[2] < 0 or(mouse.pos)[1] > gw.getWinSizeX() or	(mouse.pos)[2] > gw.getWinSizeY() then
	(
		fixPivotPosition = false
		ResetPivotToWorld()
	)
	else if mouse.buttonStates[1] then
	(
		try  -- protects against errors if user press and hold LMB + hotkey
		(
			m = (matrix3 [1,0,0] [0,1,0] [0,0,1] [0,0,0])
			userTool2 = toolmode.commandMode -- protects against errors if the gizmo was grabbed in time the script was running
			toolmode.commandMode = #select -- protects against errors if the gizmo was grabbed in time the script was running
			oldSnapMode = snapMode.active
			snapMode.active = true
			
			if getRefCoordSys() == #working_pivot then m = WorkingPivot.getTM()
			tool mouseCtrl
			(
				on freeMove do
				(
					m.pos = worldPoint
					if lButton != true do #stop
				)
			) 
			starttool mouseCtrl
			fixPivotPosition = true
			SetWorkingPivot m
			
			snapMode.active = oldSnapMode
			toolmode.commandMode = userTool2 -- protects against errors if the gizmo was grabbed in time the script was running
			prevSnapIsEdge = false
		)
		catch
		(
			return 0
		)
	)
	else
	(
		-----------------------------------------------------------------------------------
		--------------------------------- Editable_Poly -----------------------------------
		-----------------------------------------------------------------------------------
		if classof (modPanel.getCurrentObject()) == Editable_Poly then
		(
			case subobjectLevel of
			(
				1:
				(
					sel = polyop.getVertSelection $ as array
					if sel.count == 0 then PivotToggle()
					else if sel.count == 1 then VertSnap sel[1]
					else if sel.count == 2 then TwoVertsSnap sel
				)
				2:
				(we
					sel = polyop.getEdgeSelection $ as array
					if sel.count == 0 then PivotToggle()
					else if sel.count == 1 then EdgeSnap sel[1]
				)
				3:
				(
					sel = polyop.getEdgeSelection $ as array
					if sel.count == 0 then PivotToggle()
					else if sel.count == 1 then EdgeSnap sel[1]
				)
				4:
				(
					sel = polyop.getFaceSelection $ as array
					if sel.count == 0 then PivotToggle()
					else if sel.count == 1 then FaceSnap sel[1]
					else ManyFacesSnap sel
				)
				5:
				(
					sel = polyop.getFaceSelection $ as array
					if sel.count == 0 then PivotToggle()
					else if sel.count == 1 then FaceSnap sel[1]
					else ManyFacesSnap sel
				)
				default: PivotToggle()
			)
		)
		-----------------------------------------------------------------------------------
		----------------------------------- Edit_Poly -------------------------------------
		-----------------------------------------------------------------------------------
		else if classof (modPanel.getCurrentObject()) == Edit_Poly then
		(
			if ($ as string) != "$selection" do
			(
				case subobjectLevel of
				(
					1:
					(
						sel = $.modifiers[#Edit_Poly].GetSelection #Vertex as array
						if sel.count == 0 then PivotToggle()
						else if sel.count == 1 then VertSnap sel[1]
						else if sel.count == 2 then TwoVertsSnap sel
					)
					2:
					(
						sel = $.modifiers[#Edit_Poly].GetSelection #Edge as array
						if sel.count == 0 then PivotToggle()
						else if sel.count == 1 then EdgeSnap sel[1]
					)
					3:
					(
						sel = $.modifiers[#Edit_Poly].GetSelection #Edge as array
						if sel.count == 0 then PivotToggle()
						else if sel.count == 1 then EdgeSnap sel[1]
					)
					4:
					(
						sel = $.modifiers[#Edit_Poly].GetSelection #Face as array
						if sel.count == 0 then PivotToggle()
						else if sel.count == 1 then FaceSnap sel[1]
						else ManyFacesSnap sel
					)
					5:
					(
						sel = $.modifiers[#Edit_Poly].GetSelection #Face as array
						if sel.count == 0 then PivotToggle()
						else if sel.count == 1 then FaceSnap sel[1]
						else ManyFacesSnap sel
					)
					default: PivotToggle()
				)
			)
		)
		-----------------------------------------------------------------------------------
		--------------------------- Editable Spline and Line ------------------------------
		-----------------------------------------------------------------------------------
		else if classof(modPanel.getCurrentObject()) == SplineShape or classof(modPanel.getCurrentObject()) == line then
		(
			selectedArr = #()
			if subObjectLevel == 1 then
			(
				for splineNum in 1 to numSplines $ do
				(
					selected = getKnotSelection $ splineNum
					if selected.count > 2 then exit
					if selected.count != 0 then for sel in selected do append selectedArr #(sel, splineNum)
					else if selectedArr.count > 2 then exit
				)
				if selectedArr.count == 2 then
				(
					vPos1 = getKnotPoint $ selectedArr[1][2] selectedArr[1][1]
					vPos2 = getKnotPoint $ selectedArr[2][2] selectedArr[2][1]
					TwoVertsSnapSpline vPos1 vPos2
				)
			)
			else if subObjectLevel == 2 then
			(
				for splineNum in 1 to numSplines $ do
				(
					selected = getSegSelection $ splineNum
					if selected.count > 1 then exit
					else if selected.count != 0 then for sel in selected do append selectedArr #(sel, splineNum)
					if selectedArr.count > 1 then exit
				)
				if selectedArr.count == 1 then
				(
					vPos1 = getKnotPoint $ selectedArr[1][2] selectedArr[1][1]
					if numKnots $ selectedArr[1][2] == numSegments $ selectedArr[1][2] then vPos2 = getKnotPoint $ selectedArr[1][2] 1 -- closed splie
					else vPos2 = getKnotPoint $ selectedArr[1][2] (selectedArr[1][1] + 1) -- open spline
					TwoVertsSnapSpline vPos1 vPos2
				)
			)
			else if subObjectLevel > 2 then return 0
			else PivotToggle()
		)
		-----------------------------------------------------------------------------------
		-----------------------------------------------------------------------------------
		----------------------------------- Default ---------------------------------------
		-----------------------------------------------------------------------------------
		else PivotToggle()
	)
)

macroscript AlignPivotBasachiLocalToWorking -- sft U
	category:"#MyKUI"
	tooltip:"Align Pivot Basachi Local To Working"

(
	global prevObj
	global newObj
	global prevWorkongPivotTM
	global newWorkongPivotTM
	global newObjectoffsetrot
	global newObjectoffsetpos
	global toggle
	if selection.count == 1 then
	(
		prevObj = newObj
		newObj = $
		prevWorkongPivotTM = newWorkongPivotTM
		newWorkongPivotTM = WorkingPivot.getTM()
		if prevObj != newObj or prevWorkongPivotTM != newWorkongPivotTM then
		(
			fn RotatePivotOnly newObj rot = 
			(
				animate off in coordsys local newObj.rotation *= rot
				newObj.objectoffsetpos *= rot
				newObj.objectoffsetrot *= rot
			)
			RotatePivotOnly newObj (inverse newObj.rotation)
			newObj.pivot = newWorkongPivotTM.position
			RotatePivotOnly newObj (inverse newWorkongPivotTM.rotation * ((eulerAngles 180 0 0) as quat))
			
			newObjectoffsetrot = newObj.objectoffsetrot
			newObjectoffsetpos = newObj.objectoffsetpos
			toggle = 0
		)
		else
		(
			if toggle == 0 then
			(
				newObj.objectoffsetrot = (quat 0 0 0 1)
				newObj.objectoffsetpos = [0,0,0]
				toggle = 1
			)
			else
			(
				newObj.objectoffsetrot = newObjectoffsetrot
				newObj.objectoffsetpos = newObjectoffsetpos
				toggle = 0				
			)
		)
	)
	else
	messageBox "select single object"
)

macroscript CreMod_switcher -- Tab tabtab
category:"#MyKUI" 
tooltip: "Create-Modify switcher"
(
	if getCommandPanelTaskMode() != #create then 
		(max create mode) 
	else 
		(
			max modify mode
			showEndResult = false
			try(modPanel.setCurrentObject $.modifiers[#Ox_Edit_Guides] ; subObjectLevel = 1) catch()
	-- 		modPanel.setCurrentObject $.baseobject
			)
	max select
)

macroscript Subobj1 -- 1 sub obj subobj
category:"#MyKUI" 
tooltip: "Subobj 1"
(
-- 	disableSceneRedraw()
	getMod = modPanel.getCurrentObject() as string
	if getMod != "Ox_Edit_Guides:Ox Edit Guides" then 
	(	
		try(modPanel.setCurrentObject $.modifiers[#Ox_Edit_Guides] ; subObjectLevel = 1) 
		catch(subObjectLevel = 1)
	)
	else (subObjectLevel = 1)
-- 	enableSceneRedraw()
)

---------------------------------------------------------------------------------------------------------
---------------------------------------UnwrapUVW_Editor_AutOOpen ---------------------------------------
---------------------------------------------------------------------------------------------------------

macroscript UnwrapUVW_Editor_AutOOpen --F5
category:"#MyKUI"
tooltip:"UnwrapUVW Editor AutOOpen"

--------------------------------------------- != 1 --------------------------------------------------------
(
	if selection.count != 1 then
	(
		(
		subObjectLevel = 0
		if not keyboard.escPressed then
			(
				
			global gco
				
			fn gco_fn = (gco=modPanel.getCurrentObject())
				
			fn FN_Unwrap_Editor=
			(
				gco_fn()
				gco.setIgnoreBackFaceCull off
				gco.edit()
				gco.unwrap.move()
				gco.unwrap2.setFreeFormMode on
				gco.setTileMapBrightness 0.6
				gco.setCurrentMap 2
-- 				$.material.base_color_map.coords.U_Tiling = 100
-- 				$.material.base_color_map.coords.V_Tiling = 100
			)
			


			if selection.count > 0 do
			(
			geom = (for i in selection where superclassof i==GeometryClass collect i)
			clearselection()
			select geom

				gco_fn()
				if classof gco != Unwrap_UVW
				then
						if ( (getfaceselection selection[1].mesh).numberset==0 and subobjectlevel==4 or subobjectlevel==5)
						then (
							--subobjectlevel=0;
							try (modPanel.addModToSelection (Unwrap_UVW ()) ui:on) catch (modPanel.addModToSelection (Unwrap_UVW ()) ui:on); 
							gco_fn(); 
							FN_Unwrap_Editor(); 
							--subobjectlevel=1
							if gco.getCurrentMap()!=3 do gco.setCurrentMap 3
							)
						else
						(
							geomSet=For obj in selection where superclassof obj == GeometryClass collect obj
							clearSelection(); select geomSet; 
							try (modPanel.addModToSelection (Unwrap_UVW ()) ui:on) catch (modPanel.addModToSelection (Unwrap_UVW ()) ui:on)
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
	
--------------------------------------------- == 1 --------------------------------------------------------
	else
	(
		subObjectLevel = 0
		if not keyboard.escPressed then
			(
				
			global gco
				
			fn gco_fn = (gco=modPanel.getCurrentObject())
				
			fn FN_Unwrap_Editor=
			(
				gco_fn()
				gco.setIgnoreBackFaceCull off
				gco.edit()
				gco.unwrap.move()
				gco.unwrap2.setFreeFormMode on
				gco.setTileMapBrightness 0.6
				gco.setCurrentMap 2
				$.material.base_color_map.coords.U_Tiling = 100
				$.material.base_color_map.coords.V_Tiling = 100
			)
			


			if selection.count > 0 do
			(
			geom = (for i in selection where superclassof i==GeometryClass collect i)
			clearselection()
			select geom

				gco_fn()
				if classof gco != Unwrap_UVW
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
		-- for child in (windows.getChildrenHWND 0 ) where (child[5] == "Edit UVWs")  do                
		-- (
		-- 	windPosAndSize = windows.getWindowPos child[1]
		-- 	windows.setWindowPos child[1] 2417 51 1424 981 true
		-- )
	)

)