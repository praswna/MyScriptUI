
maxFiles =  getFiles (maxfilepath + "*.max")
makeDir (scriptsPath + "/MaxFileBatchRenderCapture")
CaptureFolder = (scriptsPath + "/MaxFileBatchRenderCapture/")


fn captureFN = 
(
-- 	ViewSize = getViewSize()
-- 	if ViewSize[2] < ViewSize[2] then ( max tool maximize )
	
	viewport.setLayout #layout_2v
	
	actionMan.executeAction -844228238 "13"  
	actionMan.executeAction 0 "63566" --default shade 
	
	viewport.SetShowEdgeFaces false
	viewport.setRenderLevel #smooth
-- 	viewWire = viewport.isWire() as string
-- 	if viewWire =="true" then ( actionMan.executeAction 0 "369" )
	
	dummybox = box()
	dummybox.height = 200
	select dummybox
	max vpt front
	max zoomext sel
	delete dummybox
	clearSelection()
	completeRedraw ()
	
	sleep 3
	
	img = gw.getViewportDib() -- take a shot
	
	sleep
	img.fileName = (CaptureFolder + maxFileName + ".png") 
	save img frame:1 
	close img
	
	print (maxFileName + "완료되었습니다" )
)

if maxFiles.count > 0 then 
(
    for maxFile in maxFiles do 
	(
        try 
		(
            -- .max 파일 열기
            loadMaxFile maxFile useFileUnits:true quiet:true allowPrompts:false
            -- 스크립트 실행
            captureFN()
        ) 
		catch (print ("파일을 열거나 스크립트를 실행하는 중 오류 발생: " ; sleep 3  )
        )
    )
    print "모든 파일 처리가 완료되었습니다."
) 

else 
(
    print "폴더에 .max 파일이 없습니다."
)