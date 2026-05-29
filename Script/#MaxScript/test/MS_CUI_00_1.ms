global DD88
try (destroydialog DD88) catch()
            rollout DD88 "dd_script_1.07" width:200 height:550
            (
                label 'lbl1' "dd_script" pos:[73,3] width:51 height:18 align:#left
                spinner 'spn2' "" pos:[108,20] width:74 height:16 range:[1,180,20] scale:0.1 align:#left
                label 'lbl5' "smoothing group" pos:[22,20] width:84 height:24 enabled:true align:#left
                slider 'sld2' "" pos:[23,41] width:154 height:25 range:[0,180,0] scale:2 align:#left
                button 'btn10' "trubo pro" pos:[106,72] width:80 height:16 align:#left
                button 'btn3' "Skin+bone" pos:[19,92] width:80 height:16 align:#left
                button 'btn14' "Skin+Qexp All" pos:[105,92] width:80 height:16 align:#left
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
                
                button 'btn70' "+" pos:[6,449] width:91 height:76 align:#left
                button 'btn71' "merge" pos:[105,470] width:80 height:16 align:#left
                button 'btn72' "save as" pos:[105,489] width:80 height:16 align:#left
                button 'btn73' "export sel" pos:[105,508] width:80 height:16 align:#left
                button 'btn74' "import" pos:[105,451] width:80 height:16 align:#left
                
                groupBox 'grp6' "toggle" pos:[2,194] width:194 height:104 align:#left
                button 'btn80' "edge const" pos:[106,213] width:38 height:37 align:#left
                button 'btn81' "shift select" pos:[151,213] width:38 height:37 align:#left
                button 'btn82' "edge dist" pos:[61,213] width:38 height:37 align:#left
                button 'btn12' "view local " pos:[16,213] width:38 height:37 align:#left
                groupBox 'grp7' "file" pos:[1,433] width:194 height:107 align:#left
                
          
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

     
    
    on uiChkExportSelected changed var do (

        fnSaveSceneComment ()        -- ?? ?? ? ???? ???? ?? ??
    )
    
    on uiEdtExportPath changed var do (
        fnSaveSceneComment ()        -- ?? ?? ? ???? ???? ?? ??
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
                on btn3 pressed do
                    (
                    
                    if $skin != undefined do
                        $skin.name = "non_skin"
                    
                    $.name = "skin"
                    i =  $Bone001
                        
                    if ( i == undefined) then
                        BoneSys.createBone [0,0,0] [5,0,0] [0,0,1]
                    
                    
                    modPanel.addModToSelection (Skin ()) ui:on
                    skinOps.addBone $skin.modifiers[#Skin] $Bone001 1   
                    
                        
                    select $Bone001
                    max freeze selection
                    
                    
                    )
                on btn14 pressed do
                (
                
                    max create mode
                    max select all
                    macros.run "Modifier Stack" "Convert_to_Poly"
                
              if $skin != undefined do
                        $skin.name = "non_skin"
                    
                    $.name = "skin"
                    i =  $Bone001
                        
                    if ( i == undefined) then
                        BoneSys.createBone [0,0,0] [5,0,0] [0,0,1]
                    
                    
                    modPanel.addModToSelection (Skin ()) ui:on
                    skinOps.addBone $skin.modifiers[#Skin] $Bone001 1   
                    
                        
                    select $Bone001
                    max freeze selection
                    max select all
                            
                
                
                        if uiEdtExportPath.text == "" do
                
                
                            (
                
                
                            messagebox "Export As... "
                
                
                            return ()
                
                
                            )
                
                
                            exportFile uiEdtExportPath.text #noPrompt selectedOnly:uiChkExportSelected.state
                
                
                            
                
                
                        macros.run "Modifier Stack" "Convert_to_Poly"
                
                
                            
                
                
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
                on btn12 pressed do
                (
                
                
                                                        varAxis = getRefCoordSys() as string
                
                
                        if varAxis == "hybrid" then toolMode.coordsys #local else toolMode.coordsys #view
                
                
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
                on btn98 pressed do
                (
                
                
                                                        varAxis = getRefCoordSys() as string
                
                
                        if varAxis == "hybrid" then toolMode.coordsys #local else toolMode.coordsys #view
                
                
                    )
                on btn99 pressed do
                (
                
                
                                                        varAxis = getRefCoordSys() as string
                
                
                        if varAxis == "hybrid" then toolMode.coordsys #local else toolMode.coordsys #view
                
                
                    )
                on btn100 pressed do
                (
                
                
                                                        varAxis = getRefCoordSys() as string
                
                
                        if varAxis == "hybrid" then toolMode.coordsys #local else toolMode.coordsys #view
                
                
                    )
            on DD88 open do(              
             fnLoadSceneComment ()        -- ? ??? ?? ??? ???
            )
    
            )
                createDialog DD88
        