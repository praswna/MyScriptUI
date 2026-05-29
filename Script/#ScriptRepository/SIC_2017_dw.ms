--만든이 : 이상원
--사용 환경 : Max 2009 이상

global SIC        -- SIC 롤아웃명을 글로벌 변수로 인식하기 위해 초기에 한 번 사용
-- try (destroydialog SIC) catch()  
try (cui.unregisterDialogBar SIC) catch()
try (destroydialog SIC) catch()  
rollout SIC "SIC v0.20" width:1000 height:35 
(
	edittext 'uiEdtExportPath' "" pos:[-3,1] width:1000 height:17 readOnly:true align:#left 
	button 'uiBtnExportAnimQuick' "Quick Export" pos:[2,19] width:77 height:15 across:4 align:#left 
	button 'uiBtnExportAnim' "Export" pos:[82,19] width:48 height:15 align:#left 
	button 'uiBtnExportAnimAs' "Export As..." pos:[133,19] width:75 height:15 align:#left 
	checkbox 'uiChkExportSelected' "Selected" pos:[213,19] width:65 height:15 checked:true align:#left 
    button 'Open_Folder' "Open Folder" pos:[290,19] width:75 height:15 align:#left 
	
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

    on SIC open do (
--         callbacks.removeScripts id:#SICPreExport
--         callbacks.addScript #preExport "SIC.uiBtnCheck.pressed ()" id:#SICPreExport
        
        callbacks.addScript #filePostOpen "SIC.fnResetSIC ()\nSIC.fnLoadSceneComment ()" id:#SICCallbackOpen
        callbacks.addScript #systemPostNew "SIC.fnResetSIC ()\nSIC.fnLoadSceneComment ()" id:#SICCallbackNew
        callbacks.addScript #systemPostReset "SIC.fnResetSIC ()\nSIC.fnLoadSceneComment ()" id:#SICCallbackReset
        
        fnLoadSceneComment ()        -- 씬 코맨트 값을 읽어서 셋팅함
    )
    
    on SIC close do (
--         callbacks.removeScripts id:#SICPreExport
        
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
)

createDialog SIC style:#(#style_border,#style_sysmenu, #style_minimizebox,#style_maximizebox,#style_titlebar)
-- SetDialogPos SIC [210,130]
cUI.RegisterDialogBar SIC style:#(#cui_dock_top)
cui.dockDialogBar SIC #cui_dock_top