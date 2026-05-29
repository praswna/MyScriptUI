
    
    
global gui_handle
(
-- ( gui_destroy() )
try (destroydialog gui_handle) catch()
-- fn gui_destroy =
    (
        try (cui.unregisterDialogBar gui_handle) catch()
        try (closeRolloutFloater gui_handle) catch()
        gui_handle = undefined
    )
    
if (gui_handle == undefined) then
(
rollout gui_rollout1 "MS" width:200 height:810
(
    -- (
    slider 'sld1' "visibility" pos:[11,309] width:113 height:44 range:[0,1,1] type:#float scale:0.01 align:#left
    label 'visVal' "1" pos:[74,309] width:50 height:13 align:#left
    spinner 'spn2' "" pos:[110,14] width:55 height:16 range:[1,180,20] scale:0.1 align:#left
    slider 'sld2' "" pos:[13,8] width:95 height:25 range:[0,180,0] scale:2 align:#left
    button 'TubSmt_Pro' "trubo smt pro" pos:[104,49] width:80 height:16 align:#left
    button 'skinaddbone' "Skin+bone" pos:[14,68] width:80 height:16 align:#left
    button 'skinexport' "SkinExport" pos:[104,68] width:80 height:16 align:#left
    button 'x0sym' "x0 sym" pos:[14,175] width:80 height:20 align:#left
    button 'edsym' "edge sym" pos:[104,175] width:80 height:20 align:#left
    button 'stk_off' "stack off" pos:[14,49] width:80 height:16 align:#left
    button 'texnm' "tex nm" pos:[104,266] width:80 height:16 align:#left






    button 'btn_s' "sphere" pos:[14,132] width:80 height:16 align:#left
    button 'btn_t' "quad sphere " pos:[104,132] width:80 height:16 align:#left
    button 'btn8' "mat gray" pos:[14,205] width:80 height:16 align:#left
    button 'btn11' "freeze on tex" pos:[104,285] width:80 height:16 align:#left
    label 'uiLabExportPathText' "export" pos:[10,422] width:46 height:13 across:2 align:#left
    checkbox 'uiChkExportSelected' "Selected" pos:[132,423] width:65 height:15 checked:true align:#left
    edittext 'uiEdtExportPath' "" pos:[7,440] width:185 height:32 align:#left
    button 'uiBtnExportAnimQuick' "Quick Export" pos:[5,474] width:80 height:21 across:3 align:#left
    button 'uiBtnExportAnim' "Export" pos:[85,474] width:48 height:21 align:#left
    button 'uiBtnExportAnimAs' "Export As" pos:[133,474] width:63 height:21 align:#left
    button 'exportdesktop' "export desktop" pos:[5,496] width:190 height:21 across:3 align:#left
    button 'btn83' "rotate 0" pos:[14,246] width:80 height:16 align:#left
    ----FILE
    GroupBox 'grp7' "" pos:[3,520] width:194 height:129 align:#left
    button 'btn42' "open" pos:[106,625] width:80 height:16 align:#left
    button 'btn70' "+" pos:[9,532] width:91 height:108 align:#left
    button 'btn71' "merge" pos:[106,550] width:80 height:16 align:#left
    button 'btn72' "save as" pos:[106,590] width:80 height:16 align:#left
    button 'btn73' "export sel" pos:[106,608] width:80 height:16 align:#left
    button 'btn74' "import" pos:[106,532] width:80 height:16 align:#left
    button 'btn40' "save sel" pos:[105,570] width:80 height:16 align:#left
    button 'btn_P' "plane" pos:[14,114] width:80 height:16 align:#left
    GroupBox 'grp13' "" pos:[5,652] width:192 height:101 align:#left
    button 'btn50' "detach elmt" pos:[16,666] width:38 height:37 align:#left
    button 'btn76' "grident" pos:[59,666] width:38 height:37 align:#left
    button 'btn77' "qudify all" pos:[102,666] width:38 height:37 align:#left
    button 'btn105' "copy Goz " pos:[147,666] width:38 height:37 align:#left
    button 'btn106' " none " pos:[15,707] width:38 height:37 align:#left
    button 'btn107' "border fill" pos:[59,707] width:38 height:37 align:#left
    button 'btn108' "textool" pos:[103,707] width:38 height:37 align:#left
    button 'btn109' "normal thief" pos:[147,707] width:38 height:37 align:#left
    button 'MeshHide' "MeshHideUnSel" pos:[14,87] width:80 height:16 align:#left
    button 'MeshUnhide' "MeshUnhide" pos:[104,87] width:80 height:16 align:#left    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    button 'btn157' "displaybox" pos:[14,285] width:80 height:16 align:#left
    button 'btn_b' "box" pos:[104,114] width:80 height:16 align:#left
    button 'btn377' "mat null" pos:[104,205] width:80 height:16 align:#left
    button 'btn156' "spec 0" pos:[104,223] width:80 height:16 align:#left
    checkbox 'chk4' "ShtX : const edge" pos:[17,399] width:103 height:20 align:#left
    checkbox 'chk7' "F6 : ShtSel" pos:[17,380] width:103 height:20 align:#left


    button 'p000' "pivot 0" pos:[14,264] width:80 height:16 align:#left
    




    button 'btn174' "1" pos:[168,13] width:17 height:19 align:#left
    button 'btn388' "normal flip" pos:[104,246] width:80 height:16 align:#left
    spinner 'SSFalloff' "" pos:[124,331] width:60 height:16 align:#left
    button 'btn_cy' "cylinder" pos:[13,151] width:80 height:16 align:#left
    button 'btn_line' "line" pos:[103,151] width:80 height:16 align:#left


    button 'edist' "edge dist" pos:[124,309] width:59 height:16 align:#left


    button 'lca' "Local" pos:[49,359] width:31 height:17 align:#left
    button 'scr' "Screen" pos:[81,359] width:40 height:17 align:#left
    button 'viw' "View" pos:[17,359] width:31 height:17 align:#left
    
    GroupBox 'grp12' "" pos:[9,103] width:180 height:68 align:#left
    GroupBox 'grp14' "" pos:[9,196] width:180 height:46 align:#left
    
    button 'matran' "mat random" pos:[14,223] width:80 height:16 align:#left
    GroupBox 'grp133' "" pos:[6,-4] width:185 height:49 align:#left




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




-----------------------------------FN










    
    
        
        
        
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
    on edsym pressed do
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
--     $.material.base_color_map = myBmp
--     $.material.roughness = 1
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
    exportFile ("C:\Users\MD_01W\Desktop\ " + maxfilename + ".obj") #noPrompt selectedOnly:true using:ObjExp
    
    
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
    (    copy $
    
    macros.run "GoZ" "GoZBrush"
    
    delete $)
    on btn106 pressed do
        (
    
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
    on btn157 pressed do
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
)




rollout gui_rollout2 "Title : Rollout2"
(
    label gui_label "My Label #2..." pos:[5,5] width:100 height:20
)




gui_handle = newRolloutFloater "My_Script" 215 400
addRollout gui_rollout1 gui_handle rolledUp:false border:true
addRollout gui_rollout2 gui_handle rolledUp:false border:true
cui.RegisterDialogBar gui_handle minSize:[0, 0] maxSize:[800, 800] style:#(#style_titlebar, #cui_floatable, #cui_dock_left, #cui_dock_right, #cui_handles) escapeEnable:false
cui.dockDialogBar gui_handle #cui_dock_left
)




-- else
-- ( gui_destroy() )
)




