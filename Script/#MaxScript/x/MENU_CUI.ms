global ScriptRepository = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/1_MacroScriptRepository/"
global ScriptCUI = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/0_MS_CUI/"
	
global MENU_CUI
try (cui.unregisterDialogBar MENU_CUI) catch()
try (destroydialog MENU_CUI) catch()  

rollout MENU_CUI "MENU_CUI" width:1630 height:12
(
	button 'MS_CUI_btn' "MS" pos:[7,-1] width:30 height:13 align:#left
	button 'TB_btn' "TB" pos:[44,-1] width:28 height:13 align:#left
	button 'VCSG_btn' "VCSG" pos:[79,-1] width:42 height:13 align:#left
	button 'Drop4Side_btn' "D4S" pos:[128,-1] width:35 height:13 align:#left
	button 'SIC_CUI_btn' "SIC" pos:[170,-1] width:33 height:13 align:#left


	
	button 'Ribbon_btn' "Ribbon" pos:[311,-1]  height:13 align:#left
	button 'pickSurface_btn' "pickSurface" pos:[411,-1] width:71 height:13 align:#left
	button 'showcage_btn' "showcage" pos:[994,-1] width:64 height:13 align:#left
	
	button 'PolyDrawExtend_btn' "Extend" pos:[615,-1] width:50 height:13 align:#left
	button 'PolyDrawOptimize_btn' "Optimize" pos:[557,-1] width:57 height:13 align:#left
	button 'PolyDrawStepBuild_btn' "StepBuild" pos:[499,-1] width:57 height:13 align:#left
		
	
	
	button 'PolyShiftMove_btn' "Shift" pos:[685,-1] height:13 align:#left
	button 'PolyShiftMirrorToggle_btn' "<>" pos:[735,-1]  height:13 align:#left
	button 'PaintDeformPushPull_btn' "PaintDeform" pos:[784,-1]  height:13 align:#left
	
	
	
	
	

	on MS_CUI_btn pressed do
		( fileIn(ScriptCUI + "MS_CUI_08.ms") )
	on TB_btn pressed do
		( fileIn(ScriptCUI + "TB_CUI_04.ms") )
	on VCSG_btn pressed do
		( fileIn(ScriptCUI + "VCSG_CUI.ms") )
	on Drop4Side_btn pressed do
		( fileIn(ScriptCUI + "Drop4Side_CUI.ms") )
	on SIC_CUI_btn pressed do
		( fileIn(ScriptCUI + "SIC_CUI.ms") )
	on Ribbon_btn pressed do
		(actionMan.executeAction 60545 "26914")  -- Ribbon: Show Ribbon
	on pickSurface_btn pressed do
	(
	-- 	PolyToolsUI.PDDrawtype = 2
	-- 	updateToolbarButtons()
	-- 	PolyBoost.PolyDrawPickNode()	
	macros.run "PolyTools" "PolyDrawTypeSurface"
	macros.run "Ribbon - Modeling" "PolyDrawPickButton"
	)
	on showcage_btn pressed do
		(	if $.showcage == on then $.showcage = off else $.showcage = on)
	on PolyDrawExtend_btn pressed do
		( macros.run "PolyTools" "PolyDrawExtend" )
	on PolyDrawOptimize_btn pressed do
		( macros.run "PolyTools" "PolyDrawOptimize" )
	on PolyDrawStepBuild_btn pressed do
	( 
		current_sel = $
		dummy_sel = box()	
	
		select dummy_sel
		convertTo $ Editable_Poly
		max modify mode
		subObjectLevel = 1		
		max select all
		max delete
		-- select current_sel
		macros.run "PolyTools" "PolyDrawStepBuild" 
	)
	on PolyShiftMove_btn pressed do
		( macros.run "PolyTools" "PolyShiftMove" )
	on PolyShiftMirrorToggle_btn pressed do
		(macros.run "Ribbon - Modeling" "PolyShiftMirrorToggle")
	on PaintDeformPushPull_btn pressed do
		( macros.run "PolyTools" "PaintDeformPushPull" )
)



    
createDialog MENU_CUI style:#(#style_border,#style_sysmenu, #style_minimizebox,#style_maximizebox,#style_titlebar)
cUI.RegisterDialogBar MENU_CUI style:#(#cui_dock_top)
cui.dockDialogBar MENU_CUI #cui_dock_top