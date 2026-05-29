-- 3ds Max에서 삼각형 수가 3만 개 이상인 객체를 숨기는 스크립트
(
    -- 삼각형 기준값 설정
    local triLimit = 30000 

    -- 모든 객체를 반복
    for obj in geometry do
    (
        try
        (
            -- 삼각형 수 계산
            local triCount = getPolygonCount obj
            local triCountTotal = triCount[1] + triCount[2]

            -- 삼각형 수가 기준값 이상인 경우 숨김
            if triCountTotal > triLimit then
            (
                format "숨김 처리: % - TRI: %\n" obj.name triCountTotal
                obj.isHidden = true
            )
        )
		
        catch
        (
            -- 오류 처리 (예: 지원되지 않는 객체 타입)
            format "오류: %\n" obj.name
        )
    )
    format "스크립트 완료.\n"
)