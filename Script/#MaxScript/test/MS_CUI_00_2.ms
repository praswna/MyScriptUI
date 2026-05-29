

                    global DD88
                    try (destroydialog DD88) catch()
                                rollout DD88 "dd_script_1.4" width:200 height:682
                                (
                                    label 'lbl1' "dd_script" pos:[73,3] width:51 height:18 align:#left
                                    spinner 'spn2' "" pos:[108,20] width:74 height:16 range:[1,180,20] scale:0.1 align:#left
                                    label 'lbl5' "smoothing group" pos:[22,20] width:84 height:24 enabled:true align:#left
                                    slider 'sld2' "" pos:[23,41] width:154 height:25 range:[0,180,0] scale:2 align:#left
                                    button 'btn10' "trubo pro" pos:[106,72] width:80 height:16 align:#left
                                    button 'skinaddbone' "Skin+bone" pos:[19,92] width:80 height:16 align:#left
                                    button 'skinexport' "SkinExport" pos:[105,92] width:80 height:16 align:#left
                                    button 'btn5' "symmetry x=0" pos:[19,112] width:80 height:16 align:#left
                                    button 'btn6' "edge symmety" pos:[106,112] width:80 height:16 align:#left
                                    button 'btnoff' "stack off" pos:[19,72] width:80 height:16 align:#left
                                    button 'uv1' "uv x+1" pos:[19,132] width:80 height:16 align:#left
                                    button 'uv2' "uv x+2" pos:[106,132] width:80 height:16 align:#left
                                    button 'btn8' "mat gray" pos:[19,152] width:80 height:16 align:#left
                                    button 'btn11' "Freeze on Tex" pos:[106,152] width:80 height:16 align:#left
                                    GroupBox 'grp1' "export" pos:[2,311] width:194 height:118 align:#left
                                    label 'uiLabExportPathText' "export Path:" pos:[13,336] width:61 height:13 across:2 align:#left
                                    checkbox 'uiChkExportSelected' "Selected" pos:[102,333] width:65 height:15 checked:true align:#left
                                    edittext 'uiEdtExportPath' "" pos:[13,354] width:174 height:17 align:#left
                                    button 'uiBtnExportAnimQuick' "Quick Export" pos:[4,376] width:80 height:21 across:3 align:#left
                                    button 'uiBtnExportAnim' "Export" pos:[84,376] width:48 height:21 align:#left
                                    button 'uiBtnExportAnimAs' "Export As" pos:[131,376] width:63 height:21 align:#left
                                    button 'exportdesktop' "export desktop" pos:[4,402] width:190 height:21 across:3 align:#left
                                    
                                    button 'btn70' "+" pos:[8,449] width:91 height:76 align:#left
                                    button 'btn71' "merge" pos:[105,470] width:80 height:16 align:#left
                                    button 'btn72' "save as" pos:[105,489] width:80 height:16 align:#left
                                    button 'btn73' "export sel" pos:[105,508] width:80 height:16 align:#left
                                    button 'btn74' "import" pos:[105,451] width:80 height:16 align:#left
                                    
                                    GroupBox 'grp6' "toggle" pos:[4,193] width:189 height:104 align:#left
                                    button 'btn80' "edge const" pos:[146,251] width:38 height:37 align:#left
                                    button 'btn81' "shift select" pos:[146,210] width:38 height:37 align:#left
                                    button 'btn82' "edge dist" pos:[56,210] width:38 height:37 align:#left
                                    button 'btn12' "view local " pos:[11,210] width:38 height:37 align:#left
                                    GroupBox 'grp7' "file" pos:[1,433] width:194 height:107 align:#left
                                    button 'btn24' "view screen" pos:[11,251] width:38 height:37 align:#left
                                    button 'btn50' "detach elmt" pos:[15,558] width:38 height:37 align:#left
                                    button 'btn76' "grident" pos:[58,558] width:38 height:37 align:#left
                                    button 'btn77' "22" pos:[101,558] width:38 height:37 align:#left
                                    
                                    groupBox 'grp13' "script" pos:[4,544] width:192 height:101 align:#left
                                    button 'btn105' "22" pos:[146,558] width:38 height:37 align:#left
                                    button 'btn106' "22" pos:[14,599] width:38 height:37 align:#left
                                    button 'btn107' "22" pos:[58,599] width:38 height:37 align:#left
                                    button 'btn108' "22" pos:[102,599] width:38 height:37 align:#left
                                    button 'btn109' "22" pos:[146,599] width:38 height:37 align:#left
                                    button 'btn110' "22" pos:[56,251] width:38 height:37 align:#left
                                    button 'btn111' "22" pos:[101,251] width:38 height:37 align:#left
                                    button 'btn112' "22" pos:[101,210] width:38 height:37 align:#left
                                    
                                     button 'MeshHide' "MeshHideUnSel" pos:[19,171] width:80 height:16 align:#left
                                        on MeshHide pressed do
(
max select invert
$.EditablePoly.Hide #Face

)
                                     button 'MeshUnhide' "MeshUnhide" pos:[106,171] width:80 height:16 align:#left
                                        on MeshUnhide pressed do
(
$.EditablePoly.unhideAll #Face
)
                    
                        function fnTrimStringSpace str =    -- ??? ???? ? ? ??? ???. ?? ??. ???? ???
                        (
                            if classof str != String do return false
                            if str.count == 0 do return str
                            
                            tStr = copy str
                            
                            trimCount = 0
                            for o = 1 to tStr.count do        -- ??? ??
                            (
                                -- ??? ???? ???? ?? ?? ?? ??? ???? ??? ?? ??
                                if tStr[o] != "\n" and tStr[o] != "\r" and tStr[o] != "\t" and tStr[o] != " " do exit
                                trimCount += 1        -- ??? ??? ?? ??
                            )
                            if trimCount != 0 do (tStr = replace tStr 1 trimCount "")
                            
                            if tStr.count == 0 do return tStr        -- ??? ?? ? tStr? ??? ??? ?? ??
                            
                            for o = tStr.count to 1 by -1 do    -- ???? ????? ??? ??
                            (
                                -- ???? ???? ?? ?? ?? ??? ???? ?? ??
                                if tStr[o] != "\n" and tStr[o] != "\r" and tStr[o] != "\t" and tStr[o] != " " do exit
                                tStr = replace tStr o 1 ""        -- ?? ?? ??? ??
                            )
                            
                            return tStr
                        )
                        
                      
                        
                        function fnResetSIC =        -- ???? ?????. ?? ??? ?? ??? ?? ??? ??? ?????? ???? ?? ???. ? ??? ?? ????? ????.
                        (
                            uiEdtExportPath.text = ""
                            uiChkExportSelected.checked = true
                            
                        )
                        
                        function fnGetFileComments =    -- ?? ??? ??? ????? ???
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
                        function fnSetFileComments str =    -- ?? ???? ???? ???
                        (
                            fileProperties.addProperty #summary "Comments" str
                        )
                        
                        function fnSaveSceneComment =        -- ?? ???? ? ???? ?? ???? ??
                        (
                            tStream = stringStream ""

                            format "<OPTION_EXPORT_SELECTED>\r\n%\r\n" (uiChkExportSelected.state as string) to:tStream
                            
                            tStr = fnTrimStringSpace uiEdtExportPath.text        -- ?? ??? ???? ? ?? ? ? ??? ???
                            format "<FBX_PATH>\r\n%\r\n" tStr to:tStream
                            
                            fnSetFileComments (tStream as string)        -- ?? ???? ?? ????? ??
                        )
                        
                        function fnLoadSceneComment =        -- ? ??? ?? ??? ??
                        (
                            fnResetSIC()
                            --------------------------------------------- ?? SIC ??? ??? ??. ??? ??? ???? ?? ?? ?? ??? ??? ????? ?.???? ???? ??? ?? ??? ?? ? ? ??.
                            ----------------------------------------------?? ??, ????? ??? ????? ???? ???? ??? ???? ?? ??? ?? ??? ?? ??? ??? ?? ?????? ?? ??? ?? ?? ??? ??
                            
                            tStream = fnGetFileComments () as stringStream
                            
                            while (eof tStream) == false do        -- ???? ??? ??? ?? ?
                            (
                                tStr = readLine tStream
                                tStr = fnTrimStringSpace tStr        -- ?? ??? ???? ? ?? ? ? ??? ???
                                tStr = toUpper tStr        -- ?? ???? ??. ???? ????? ??? ??? ????? ??? ???? ????? ?
                                
                                case tStr of
                                (
                        
                                    
                                    "<OPTION_EXPORT_SELECTED>":(
                                        tValue = readLine tStream
                                        tValue = readLine tStream        -- ???? ???? ??? \r\n ? ?? ??? ????? ???? ???? ?? ???? readLine? ? ? ???
                                        tValue = fnTrimStringSpace tValue        -- ?? ??? ???? ? ?? ? ? ??? ??? (???? ?? ????? ??? ? ????)
                                        uiChkExportSelected.state = execute tValue
                                    )
                                    
                                    "<FBX_PATH>":(
                                        tValue = readLine tStream
                                        tValue = readLine tStream        -- ???? ???? ??? \r\n ? ?? ??? ????? ???? ???? ?? ???? readLine? ? ? ???
                                        tValue = fnTrimStringSpace tValue        -- ?? ??? ???? ? ?? ? ? ??? ??? (???? ?? ????? ??? ? ????)
                                        uiEdtExportPath.text = tValue
                                    )
                                    
                                )
                            )
                        )


                                    on DD88 open do
                                    (              
                                                     fnLoadSceneComment ()        -- ? ??? ?? ??? ???
                                                    )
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
                                    
                                    
                                        $.modifiers[#TurboSmooth_Pro].iterations = 3
                                    
                                    
                                        $.modifiers[#TurboSmooth_Pro].creaseEdgeWeights = 0
                                    
                                    
                                        $.modifiers[#TurboSmooth_Pro].creaseVertexWeights = 0
                                    
                                    
                                        $.modifiers[#TurboSmooth_Pro].creaseSmmoothingGroups = 1
                                    
                                    
                                        $.modifiers[#TurboSmooth_Pro].creaseValue = 2
                                    
                                    
                                        $.modifiers[#TurboSmooth_Pro].isolineDisplay = 0
                                    
                                    
                                            
                                    
                                    
                                    )
                                    on skinaddbone pressed do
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
                                                                                                
                                    
                                    
                                    )
                                    
                                    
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
                                    
                                    
                                    
                                    on btn5 pressed do
                                    (
                                    
                                    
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
                                    on btn8 pressed do
                                    (
                                    
                                    
                                    max select all
                                    
                                    
                                    $.material = StandardMaterial specularLevel:57 glossiness:22
                                    
                                    
                                    --$.wirecolor = color 115 115 115
                                    
                                    
                                    max select none
                                    
                                    
                                        
                                    
                                    
                                    )
                                    on btn11 pressed do
                                    ($.showFrozenInGray = off
                                    
                                    
                                    max freeze selection)
                                    on uiChkExportSelected changed var do
                                    (
                                    
                                                fnSaveSceneComment ()        -- ?? ?? ? ???? ???? ?? ??
                                            )(
                                    
                                    
                                            fnSaveSceneComment ()        
                                    
                                    
                                        )
                                    on uiEdtExportPath changed var do
                                    (
                                                fnSaveSceneComment ()        -- ?? ?? ? ???? ???? ?? ??
                                            )(
                                    
                                    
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
                                    exportFile ("C:\Users\user\Desktop\ " + maxfilename + ".obj") #noPrompt selectedOnly:true using:ObjExp
                                    --objExp.getIniName ()
                                    --print exporterPlugin.classes
                                    )
                                    on btn70 pressed do
                                        (max saveplus)
                                    on btn71 pressed do
                                        (max file merge)
                                    on btn72 pressed do
                                        (max file saveas)
                                    on btn73 pressed do
                                        (max file export selected)
                                    on btn74 pressed do
                                        (max file import)
                                    on btn80 pressed do
                                    (
                                    i = $.constrainType
                                    if i == 0 then
                                    $.constrainType = 1
                                    else
                                    $.constrainType = 0
                                    )
                                    on btn81 pressed do
                                    (
                                    macros.run "Ribbon - Modeling" "PolyShiftUseSelectedToggle"
                                    )
                                    on btn82 pressed do
                                    (
                                    i = $.ssUseEdgeDist
                                    if i == true do
                                    $.ssUseEdgeDist = off
                                    $.ssEdgeDist = 30
                                    if i == false do
                                    $.ssUseEdgeDist = on
                                    $.ssEdgeDist = 30
                                    )
                                    on btn12 pressed do
                                    (
                                    
                                    
                                                                            varAxis = getRefCoordSys() as string
                                    
                                    
                                            if varAxis == "hybrid" then toolMode.coordsys #local else toolMode.coordsys #view
                                    
                                    
                                        )
                                    on btn24 pressed do
                                    (
                                    
                                    
                                                                            varAxis = getRefCoordSys() as string
                                    
                                    
                                            if varAxis == "hybrid" then toolMode.coordsys #screen else toolMode.coordsys #view
                                    
                                    
                                        )
                                    on btn50 pressed do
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
                                    on btn76 pressed do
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
                                    on btn77 pressed do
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
                                    on btn105 pressed do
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
                                    on btn106 pressed do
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
                                    on btn107 pressed do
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
                                    on btn108 pressed do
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
                                    on btn109 pressed do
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
                                    on btn110 pressed do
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
                                    on btn111 pressed do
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
                                    on btn112 pressed do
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
                                )
                                

                                    createDialog DD88 pos:(point2 150 350)


