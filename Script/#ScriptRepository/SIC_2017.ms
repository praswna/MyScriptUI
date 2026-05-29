--만든이 : 이상원
--사용 환경 : Max 2009 이상
global SIC        -- SIC 롤아웃명을 글로벌 변수로 인식하기 위해 초기에 한 번 사용
try (destroydialog SIC) catch()        -- 혹시 열려있는 SIC 있으면 강제 종료
rollout SIC "SIC v0.20" width:220
(
    group "File Open" (
        button uiBtnPrevFile "<< Prev." width:60 align:#left across:3
        label uiLabel1 "0 / 0" offset:[0, 2]
        button uiBtnNextFile "Next >>" width:60 align:#right
    )
    button uiBtnCheck "CHECK" width:100
    
    radioButtons uiRadioOptSel labels:#("Selected", "All Objects") default:1
    
    checkbox uiChkDoDiffuseWhite "재질이 흰색인지 검사             " checked:true
    checkbox uiChkDoScale "잘못된 스케일 검사          " checked:true
    
    group "Export" (
    
        label uiLabExportPathText "Export Path:" align:#left offset:[0, 6] across:2
        checkBox uiChkExportSelected "Selected" checked:true offset:[2, 3]
        editText uiEdtExportPath readOnly:true
        button uiBtnExportAnimQuick "Quick Export" width:80 offset:[0, 0] across:3
        button uiBtnExportAnim "Export" offset:[6, 0]
        button uiBtnExportAnimAs "Export As..." offset:[4, 0]
    )
    button uiBtnAbout "About..."
    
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
    
    function fnGetThisFileIndex =        -- 현재 오픈된 파일이 현재 폴더 내에서 몇 번째 파일인지 번호를 리턴한다. 저장되지 않은 상태라면 false 를 리턴
    (
        if maxFileName == "" OR maxFilePath == "" do return false        -- 아직 저장되지 않은 상태 false 리턴
        
        tArrAll = getFiles (maxFilePath + "*.max")        -- 현재 폴더의 파일명들을 배열로 얻어온다
        
        for o = 1 to tArrAll.count do (
            if tArrAll[o] == (maxFilePath + maxFileName) do return o        -- 현재 오픈된 파일을 발견하면 번호를 리턴
        )
        
        return false        -- 여기까지 오면 뭔가 이상한 상황이다. 일단 false 리턴
    )
    
    function fnCountCurrentFile = (        -- 현재 파일이 몇 번째 파일인지 카운트 하여 툴에 표시
        uiLabel1.text = "0 / 0"        -- 일단 초기화 해야함
        tArrAll = getFiles (maxFilePath + "*.max")        -- 현재 폴더의 파일명들을 배열로 얻어온다
        if tArrAll.count == 0 do return ()        -- 아무것도 없으면 그냥 리턴
        tIndex = fnGetThisFileIndex ()        -- 현재 열려있는 파일 순번을 얻어온다
        if tIndex == false do (tIndex = 0)
        uiLabel1.text = (tIndex as string) + " / " + (tArrAll.count as string)
    )
    
    function fnResetSIC =        -- 롤아웃을 초기화한다. 주로 새로운 씬을 오픈한 직후 깨끗한 씬에서 디폴트값으로 되돌리기 위해 사용됨. 이 작업을 해야 디폴트값이 한결같다.
    (
        uiRadioOptSel.state = 1
        uiChkDoDiffuseWhite.checked = true
        uiChkDoScale.checked = true
        uiEdtExportPath.text = ""
        uiChkExportSelected.checked = true
        
        fnCountCurrentFile ()        -- 현재 파일이 몇 번째 파일인지 카운트 하여 툴에 표시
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
        
        format "<OPTION_CHECK_SELECTED>\r\n%\r\n" (uiRadioOptSel.state as string) to:tStream
        format "<DO_DIFFUSE_WHITE_CHECK>\r\n%\r\n" (uiChkDoDiffuseWhite.state as string) to:tStream
        format "<DO_SCALE_CHECK>\r\n%\r\n" (uiChkDoScale.state as string) to:tStream
        
        format "<OPTION_EXPORT_SELECTED>\r\n%\r\n" (uiChkExportSelected.state as string) to:tStream
        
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
    )
    
    
    function fnGetDiffuseColor mat =        -- mat의 디퓨즈컬러를 얻어오는 함수
    (
        returnColor = try mat.diffuse catch undefined
        if (classof returnColor) == Color then (return returnColor) else (return undefined)
    )
    
    function fnGetNameStrFromArr arr =        -- 오브젝트 배열로부터 이름 스트링을 얻어오는 함수
    (
        if arr.count == 0 do (return "")
        retStr = ""
        for o in arr do
        (
            retStr += o.name + "\n"
        )
        return retStr
    )
    
    function fnRemoveBone arr =        -- 배열에서 본 오브젝트를 제거한 배열을 리턴함
    (
        tArr = #()
        for o in arr do
        (
            if o.boneEnable == false do (append tArr o)
        )
        
        return tArr
    )
    
    function fnCheckBaseColor =        -- 선택 베이스컬러가 흰색으로 되어있는지 검사.
    (
        returnObj = #()
        
        if uiRadioOptSel.state == 1 then tArr = (selection as array) else tArr = (objects as array)
        
        for o in tArr do
        (
            case (classof o.material) of
            (
                Standardmaterial:
                (
                    if (fnGetDiffuseColor o.material) != white do (appendIfUnique returnObj o)
                )
                Multimaterial:
                (
                    for p = 1 to o.material.count do
                    (
                        if (fnGetDiffuseColor o.material[p]) != white do (appendIfUnique returnObj o)
                    )
                )
                default: ( )
            )
        )
        
        returnObj = fnRemoveBone returnObj        -- 본 제외
        
        if returnObj.count != 0 do (messagebox ("[재질이 흰색인지 검사] - Error Objects\n" + (fnGetNameStrFromArr returnObj)) title:"SIC Allert")
    )
    
    function fnCheckScale =        -- 선택 오브젝트의 스케일이 100%인지
    (
        returnObj = #()
        
        if uiRadioOptSel.state == 1 then tArr = (selection as array) else tArr = (objects as array)
        
        for o in tArr do
        (
            if (execute (o.transform.scale as string)) != [1, 1, 1] do (append returnObj o)        -- 알 수 없는 이유로 바이패드의 트랜스폼에서 추출한 [1, 1, 1] 스케일은 숫자로 입력한 [1, 1, 1] 스케일과 틀린 값으로 인식되어 어쩔 수 없이 스트링으로 한 번 변환 후 다시 Point3 로 되돌아옴
        )
        
--         returnObj = fnRemoveBone returnObj        -- 본 제외
        
        if returnObj.count != 0 do (messagebox ("[잘못된 스케일 검사] - Error Objects\n" + (fnGetNameStrFromArr returnObj)) title:"SIC Allert")
    )
    
    on uiBtnPrevFile pressed do (
        tArrAll = getFiles (maxFilePath + "*.max")        -- 현재 폴더의 파일명들을 배열로 얻어온다
        if tArrAll.count == 0 do return ()
        tIndex = fnGetThisFileIndex ()        -- 현재 열려있는 파일 순번을 얻어온다
        if tIndex == false do return ()
        if tIndex == 1 do (
            messagebox "처음 파일입니다"
            return ()
        )
        loadMaxFile tArrAll[tIndex - 1] quiet:true
        
        fnCountCurrentFile ()        -- 현재 파일이 몇 번째 파일인지 카운트 하여 툴에 표시
    )
    
    on uiBtnNextFile pressed do (
        tArrAll = getFiles (maxFilePath + "*.max")        -- 현재 폴더의 파일명들을 배열로 얻어온다
        if tArrAll.count == 0 do return ()
        tIndex = fnGetThisFileIndex ()        -- 현재 열려있는 파일 순번을 얻어온다
        if tIndex == false do return ()
        if tIndex == tArrAll.count do (
            messagebox "마지막 파일입니다"
            return ()
        )
        loadMaxFile tArrAll[tIndex + 1] quiet:true
        
        fnCountCurrentFile ()        -- 현재 파일이 몇 번째 파일인지 카운트 하여 툴에 표시
    )
    
    on uiBtnCheck pressed do (
        if uiChkDoDiffuseWhite.state do fnCheckBaseColor ()        -- Diffuse White 검사
        if uiChkDoScale.state do fnCheckScale ()                        -- Scale 검사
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
    
    on uiRadioOptSel changed var do (
        fnSaveSceneComment ()        -- 현재 값을 씬 코맨트에 기록하는 함수 발동
    )
    
    on uiChkDoDiffuseWhite changed var do (
        fnSaveSceneComment ()        -- 현재 값을 씬 코맨트에 기록하는 함수 발동
    )
    
    on uiChkDoScale changed var do (
        fnSaveSceneComment ()        -- 현재 값을 씬 코맨트에 기록하는 함수 발동
    )
    
    on uiChkExportSelected changed var do (
        fnSaveSceneComment ()        -- 현재 값을 씬 코맨트에 기록하는 함수 발동
    )
    
    on uiEdtExportPath changed var do (
        fnSaveSceneComment ()        -- 현재 값을 씬 코맨트에 기록하는 함수 발동
    )
    
    on SIC open do (
        callbacks.removeScripts id:#SICPreExport
        callbacks.addScript #preExport "SIC.uiBtnCheck.pressed ()" id:#SICPreExport
        
        callbacks.addScript #filePostOpen "SIC.fnResetSIC ()\nSIC.fnLoadSceneComment ()" id:#SICCallbackOpen
        callbacks.addScript #systemPostNew "SIC.fnResetSIC ()\nSIC.fnLoadSceneComment ()" id:#SICCallbackNew
        callbacks.addScript #systemPostReset "SIC.fnResetSIC ()\nSIC.fnLoadSceneComment ()" id:#SICCallbackReset
        
        fnLoadSceneComment ()        -- 씬 코맨트 값을 읽어서 셋팅함
    )
    
    on SIC close do (
        callbacks.removeScripts id:#SICPreExport
        
        callbacks.removeScripts id:#SICCallbackOpen
        callbacks.removeScripts id:#SICCallbackNew
        callbacks.removeScripts id:#SICCallbackReset
    )
    
    on uiBtnAbout pressed do
    (
        shellLaunch "http://cafe.naver.com/pinksox/5279"; ""
    )
    
)
createDialog SIC style:#(#style_titlebar, #style_toolwindow, #style_sysmenu) lockWidth:true