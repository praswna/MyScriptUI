--만든이 : 이상원
--사용 환경 : Max 2009 이상

global SIC 

try (cui.unregisterDialogBar SIC) catch()
try (destroydialog SIC) catch()  
rollout SIC "SIC v0.20" width:1630 height:36
(
	label 'lbl62' "FBX:" pos:[5,17] width:26 height:15 
	label 'lbl63' "FBX.path:" pos:[4,0] width:47 height:15 
	edittext 'uiEdtExportPath' "" pos:[50,0] width:802 height:15 readOnly:true   
	button 'uiBtnExportAnimQuick' "Quick Export" pos:[28,17] width:77 height:15 across:4  
	button 'uiBtnExportAnim' "Export" pos:[108,17] width:48 height:15  
	button 'uiBtnExportAnimAs' "Export As..." pos:[159,17] width:75 height:15  
	checkbox 'uiChkExportSelected' "Selected" pos:[239,17] width:65 height:15 checked:true  
	button 'Open_Folder' "Open Folder" pos:[316,17] width:75 height:15  
 
	button 'SIC_Close' "Close" pos:[1150,2] width:30 height:30  iconName:"RenderFrameWindow/ClearGeometryCache" tooltip:"Close" iconSize:[16,16] 
	

--------------------------------------------------------------------------------------------------------------Exp opt
	button 'Eprpt' "Prompt" pos:[856,17] width:44 height:15 across:3 
	button 'chkchk' "ChkOpt" pos:[856,2] width:44 height:15 
	checkbox 'vt_chk' "vt" pos:[905,17] width:32 height:15 
	checkbox 'nm_chk' "vn" pos:[937,17] width:32 height:15 
	checkbox 'chk_FlipYZ' "FlipYZ" pos:[904,1] width:48 height:15 
	checkbox 'chk_crMat' "ExMat" pos:[1032,1] width:48 height:15 
	checkbox 'chk_smt' "smt" pos:[969,17] width:38 height:15 
	checkbox 'chk_exMat' "CrMat" pos:[1087,1] width:48 height:15 
	checkbox 'chk_Line' "Line" pos:[959,1] width:40 height:15 
	checkbox 'opt_v' "v" pos:[1060,17] width:28 height:15 
	checkbox 'opt_n' "n" pos:[1086,17] width:28 height:15 
	checkbox 'opt_t' "t" pos:[1114,17] width:28 height:15 
	label 'optimize_lbl' "optimize:" pos:[1019,17] width:41 height:15 
	label 'lbl41' "Mat:" pos:[1007,1] width:26 height:15 
	
	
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
    function fnTrimStringSpace str =    -- 입력된 스트링의 앞 뒤 공백을 제거함. 탭도 제거. 결과값을 리턴함
    (
        if classof str != String do return false
        if str.count == 0 do return str
        
        tStr = copy str
        
        trimCount = 0
        for o = 1 to tStr.count do        -- 전반부 삭제
        (
            -- 앞에서 공백이나 개행이나 탭이 아닌 일반 문자가 발견되면 전반부 삭제 종료
            if tStr[o] != "\n" and tStr[o] != "\r" and tStr[o] != "\t" and tStr[o] != " " do exit
            trimCount += 1        -- 전반부 삭제할 숫자 증가
        )
        if trimCount != 0 do (tStr = replace tStr 1 trimCount "")
        
        if tStr.count == 0 do return tStr        -- 전반부 삭제 후 tStr이 완전히 비었을 수도 있음
        
        for o = tStr.count to 1 by -1 do    -- 후반부는 뒤에서부터 하나씩 제거
        (
            -- 공백이나 개행이나 탭이 아닌 일반 문자가 발견되면 삭제 종료
            if tStr[o] != "\n" and tStr[o] != "\r" and tStr[o] != "\t" and tStr[o] != " " do exit
            tStr = replace tStr o 1 ""        -- 끝의 문자 하나를 제거
        )
        
        return tStr
    )

    function fnResetSIC =        -- 롤아웃을 초기화한다. 주로 새로운 씬을 오픈한 직후 깨끗한 씬에서 디폴트값으로 되돌리기 위해 사용됨. 이 작업을 해야 디폴트값이 한결같다.
    (
--         uiRadioOptSel.state = 1
--         uiChkDoDiffuseWhite.checked = true
--         uiChkDoScale.checked = true
        uiEdtExportPath.text = ""
        uiChkExportSelected.checked = true
        
--         fnCountCurrentFile ()        -- 현재 파일이 몇 번째 파일인지 카운트 하여 툴에 표시
    )
    
    function fnGetFileComments =    -- 파일 코맨트 내용을 스트링으로 얻어옴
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
	
    function fnSetFileComments str =    -- 파일 코맨트에 스트링을 써넣음
    (
        fileProperties.addProperty #summary "Comments" str
    )
    
    function fnSaveSceneComment =        -- 현재 내용들을 씬 코맨트에 일괄 저장하는 함수
    (
		tStream = stringStream ""
        tStr = fnTrimStringSpace uiEdtExportPath.text        -- 혹시 실수로 들어갔을 수 있는 앞 뒤 공백을 제거함
        format "<FBX_PATH>\r\n%\r\n" tStr to:tStream
        
        fnSetFileComments (tStream as string)        -- 최종 스트링을 파일 프로퍼티에 기록
    )
    
    function fnLoadSceneComment =        -- 씬 코맨트 값을 읽어서 셋팅
    (
        fnResetSIC()
        --------------------------------------------- 일단 SIC 내용을 초기화 한다. 저장된 내용을 불러오기 전에 툴이 최초 디폴트 값으로 롤백되어야 함.안그러면 작업도중 변경된 일부 값들이 남게 될 수 있음.
        ----------------------------------------------예를 들어, 구버전으로 저장한 맥스파일을 불렀는데 신버전의 기능은 지정되어 있지 않아서 해당 내용이 작업 도중의 것으로 잘못 기록된다던가 하는 문제를 막기 위해 초기화 필요
        
        tStream = fnGetFileComments () as stringStream
        
        while (eof tStream) == false do        -- 스트림의 끝까지 읽으면 루프 끝
        (
            tStr = readLine tStream
            tStr = fnTrimStringSpace tStr        -- 혹시 실수로 들어갔을 수 있는 앞 뒤 공백을 제거함
            tStr = toUpper tStr        -- 모두 대문자로 변환. 예약어는 기본적으로 대문자 사용이 원칙이지만 실수가 있더라도 작동하도록 함
            
            case tStr of
            (
                "<OPTION_CHECK_SELECTED>":(
                    tValue = readLine tStream
                    tValue = readLine tStream        -- 프로퍼티 입력창의 개행은 \r\n 두 번의 개행이 필요하므로 키워드에 해당되는 값을 얻으려면 readLine을 두 번 해야함
                    tValue = fnTrimStringSpace tValue        -- 혹시 실수로 들어갔을 수 있는 앞 뒤 공백을 제거함 (수동으로 파일 프로퍼티를 수정할 수 있으니까)
                    uiRadioOptSel.state = tValue as integer
                )
                
                "<DO_DIFFUSE_WHITE_CHECK>":(
                    tValue = readLine tStream
                    tValue = readLine tStream        -- 프로퍼티 입력창의 개행은 \r\n 두 번의 개행이 필요하므로 키워드에 해당되는 값을 얻으려면 readLine을 두 번 해야함
                    tValue = fnTrimStringSpace tValue        -- 혹시 실수로 들어갔을 수 있는 앞 뒤 공백을 제거함 (수동으로 파일 프로퍼티를 수정할 수 있으니까)
                    uiChkDoDiffuseWhite.state = execute tValue
                )
                
                "<DO_SCALE_CHECK>":(
                    tValue = readLine tStream
                    tValue = readLine tStream        -- 프로퍼티 입력창의 개행은 \r\n 두 번의 개행이 필요하므로 키워드에 해당되는 값을 얻으려면 readLine을 두 번 해야함
                    tValue = fnTrimStringSpace tValue        -- 혹시 실수로 들어갔을 수 있는 앞 뒤 공백을 제거함 (수동으로 파일 프로퍼티를 수정할 수 있으니까)
                    uiChkDoScale.state = execute tValue
                )
                
                "<OPTION_EXPORT_SELECTED>":(
                    tValue = readLine tStream
                    tValue = readLine tStream        -- 프로퍼티 입력창의 개행은 \r\n 두 번의 개행이 필요하므로 키워드에 해당되는 값을 얻으려면 readLine을 두 번 해야함
                    tValue = fnTrimStringSpace tValue        -- 혹시 실수로 들어갔을 수 있는 앞 뒤 공백을 제거함 (수동으로 파일 프로퍼티를 수정할 수 있으니까)
                    uiChkExportSelected.state = execute tValue
                )
                
                "<FBX_PATH>":(
                    tValue = readLine tStream
                    tValue = readLine tStream        -- 프로퍼티 입력창의 개행은 \r\n 두 번의 개행이 필요하므로 키워드에 해당되는 값을 얻으려면 readLine을 두 번 해야함
                    tValue = fnTrimStringSpace tValue        -- 혹시 실수로 들어갔을 수 있는 앞 뒤 공백을 제거함 (수동으로 파일 프로퍼티를 수정할 수 있으니까)
                    uiEdtExportPath.text = tValue
                )
                
            )
        )
    )--end rollout

    




	on SIC open do
	(
		ChkObjExpOpt()
	    callbacks.removeScripts id:#SICPreExport
	--         callbacks.addScript #preExport "SIC.uiBtnCheck.pressed ()" id:#SICPreExport
	        
		callbacks.addScript #filePostOpen "SIC.fnResetSIC ()\nSIC.fnLoadSceneComment ()" id:#SICCallbackOpen
		callbacks.addScript #systemPostNew "SIC.fnResetSIC ()\nSIC.fnLoadSceneComment ()" id:#SICCallbackNew
		callbacks.addScript #systemPostReset "SIC.fnResetSIC ()\nSIC.fnLoadSceneComment ()" id:#SICCallbackReset
		
		fnLoadSceneComment ()        -- 씬 코맨트 값을 읽어서 셋팅함
	)
	on SIC close do
	(
	-- 			callbacks.removeScripts id:#SICPreExport
	        
	        callbacks.removeScripts id:#SICCallbackOpen
	        callbacks.removeScripts id:#SICCallbackNew
	        callbacks.removeScripts id:#SICCallbackReset
	    )
	on uiEdtExportPath changed var do
	(
	        fnSaveSceneComment ()        -- 현재 값을 씬 코맨트에 기록하는 함수 발동
	    )
	on uiBtnExportAnimQuick pressed do
	(
	    if uiEdtExportPath.text == "" do (
	        messagebox "Export As... 버튼으로 먼저 경로를 설정해주세요"
	        return ()
	    )
	    
	--         exportFile uiEdtExportPath.text #noPrompt using:exporterPlugin.classes[8] selectedOnly:uiChkExportSelected.state
	    exportFile uiEdtExportPath.text #noPrompt selectedOnly:uiChkExportSelected.state
	)
	on uiBtnExportAnim pressed do
	(
	    if uiEdtExportPath.text == "" do (
	        messagebox "Export As... 버튼으로 먼저 경로를 설정해주세요"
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
	on uiChkExportSelected changed var do
	(
	        fnSaveSceneComment ()        -- 현재 값을 씬 코맨트에 기록하는 함수 발동
	    )
	on Open_Folder pressed do
	(
		rootdepth = 1 as integer
		rootpath = ""
		theFS = filterString uiEdtExportPath.text "\\"
		theNewPath = ""
		for i = 1 to theFS.count-rootdepth do theNewPath += theFS[i] + "\\"
		
		shelllaunch "c:\\windows\\explorer" ("/e," + theNewPath)
	)
	on SIC_Close pressed do
	(
		try (cui.unregisterDialogBar SIC) catch()
		try (destroydialog SIC) catch()  
	)
	on Eprpt pressed do
	(
		fPath = "C:/Users/" + sysInfo.username +  "/Desktop/" 
		
		t = Textplus()
		t.ResetString()
		t.AppendString "Export_Option"
		convertToPoly t
		select t
	-- 		modPanel.addModToSelection (shell ()) ui:on
		max zoomext sel
		CompleteRedraw()
		
		oPath = (fPath + t.name)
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

createDialog SIC style:#(#style_border,#style_sysmenu, #style_minimizebox,#style_maximizebox,#style_titlebar)
cUI.RegisterDialogBar SIC style:#(#cui_dock_top)
cui.dockDialogBar SIC #cui_dock_top