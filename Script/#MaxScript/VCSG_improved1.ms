global VCSG

try (cui.unregisterDialogBar VCSG) catch()
try (destroydialog VCSG) catch()

-- SG 비트값 배열: SG1=1, SG2=2, SG3=4 ... SG16=32768 (2의 거듭제곱)
_SG_BITS = #(1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024, 2048, 4096, 8192, 16384, 32768)

-- SG 번호별 버텍스 컬러 팔레트 (1~16번 순서)
_SG_COLORS = #(
	(color 230  50  50),
	(color 200 200   0),
	(color 120 200  60),
	(color  90 150 230),
	(color 240 150 190),
	(color 145   0 224),
	(color 224   0 224),
	(color 182 175 163),
	(color   0 255   0),
	(color  49 104 153),
	(color 154  89  46),
	(color 128  19  20),
	(color   0 145 124),
	(color  49 104 153),
	(color 124   0 124),
	(color   0   0   0)
)

rollout VCSG "VCSG" width:200 height:200
(
	-- 3ds Max 기본 Smoothing Groups 다이얼로그 열기
	Group "SmoothingGroupsDialog" (
		button 'SmoothingGroupsDialog_btn' "SmoothingGroupsDialog" width:150
	)
	-- SG 일괄 적용 버튼
	Group "SG" (
		button 'setBySG_bt' "Set Smooth" width:150  -- 전체 면을 SG별로 버텍스 컬러 지정
		button 'smt_gr1'    "Smooth 1"   width:150  -- 전체 면을 SG1로 통일
	)
	-- 버텍스 컬러 표시 제어
	Group "Vertex Color" (
		checkbutton 'Vcol_on_off' "Vertexcolor on/off"  width:150  -- 선택 오브젝트 버텍스 컬러 표시 토글
		button      'clear_Vcol' "Vertexcolor clear"    width:150  -- 선택 오브젝트 버텍스 컬러 채널 초기화
	)
	-- 하드 엣지 관련 작업
	Group "HardEdge Control" (
		button 'sel_SG'        "Select HardEdge"   width:150  -- SG가 다른 경계 엣지 선택 (PolyTools 매크로)
		button 'cut_SG'        "Cut HardEdge"      width:150  -- SG 경계 엣지를 Split하여 분리
		button 'HardEdge_Disp' "HardEdge Display " width:150  -- 하드 엣지 표시 토글 (hardedgedisplay)
		button 'Weld_001'      "Weld0.001"          width:150  -- 선택 버텍스를 0.001 거리 기준으로 Weld
	)
	-- 폴리 엣지와 UV 엣지 변환
	Group "Edge <> UV" (
		button 'HardEdgeUvCutAutomation' "HardEdge Uv Cut Automation" width:150  -- 하드 엣지 기준으로 UV 심 자동 분리
		button 'Edge_To_UV'              "Edge To UV"                 width:150  -- 선택 폴리 엣지 → Unwrap UV 엣지로 변환 선택
		button 'UV_To_Edge'              "UV To Edge"                 width:150  -- 선택 UV 엣지 → 폴리 엣지로 역변환 선택
	)
	-- UV 엘리먼트별 스케일 조정
	Group "Elements Scale for SG" (
		button 'Ele_scale' "Elements Scale for SG" width:150  -- UV 엘리먼트 단위로 98% 스케일 적용 후 오버랩 확인
	)
	-- 자동 스무딩 각도 설정
	Group "Auto SG" (
		button  'AutoSG22' "22" width:30 across:4  -- autoSmooth 22도 프리셋
		button  'AutoSG25' "25" width:30           -- autoSmooth 25도 프리셋
		button  'AutoSG28' "28" width:30           -- autoSmooth 28도 프리셋
		button  'AutoSG30' "30" width:30           -- autoSmooth 30도 프리셋
		slider  'SG_sld' "SG :" width:170 range:[0,180,20] type:#float ticks:10 across:3  -- 스무딩 각도 슬라이더
		label   'SG_lbl' "20"   width:40           -- 현재 각도 표시 레이블
		spinner 'SG_spn' ""     width:40 range:[0,180,20] type:#float scale:0.1 fieldWidth:40  -- 각도 수동 입력
	)
	-- SG 번호별 버텍스 컬러 할당 버튼 모음
	Group "Color" (
		-- 윗줄 (얇은 버튼): 버텍스 컬러만 할당, SG 변경 없음
		checkbutton 'selBySG1_color'  "    " checked:true width:20 height:10 highlightColor:(_SG_COLORS[1])  tooltip:"Assign VertexColor Only" across:8
		checkbutton 'selBySG2_color'  "    " checked:true width:20 height:10 highlightColor:(_SG_COLORS[2])  tooltip:"Assign VertexColor Only"
		checkbutton 'selBySG3_color'  "    " checked:true width:20 height:10 highlightColor:(_SG_COLORS[3])  tooltip:"Assign VertexColor Only"
		checkbutton 'selBySG4_color'  "    " checked:true width:20 height:10 highlightColor:(_SG_COLORS[4])  tooltip:"Assign VertexColor Only"
		checkbutton 'selBySG5_color'  "    " checked:true width:20 height:10 highlightColor:(_SG_COLORS[5])  tooltip:"Assign VertexColor Only"
		checkbutton 'selBySG6_color'  "    " checked:true width:20 height:10 highlightColor:(_SG_COLORS[6])  tooltip:"Assign VertexColor Only"
		checkbutton 'selBySG7_color'  "    " checked:true width:20 height:10 highlightColor:(_SG_COLORS[7])  tooltip:"Assign VertexColor Only"
		checkbutton 'selBySG8_color'  "    " checked:true width:20 height:10 highlightColor:(_SG_COLORS[8])  tooltip:"Assign VertexColor Only"

		-- 아랫줄 (두꺼운 버튼): 좌클릭=해당 SG 폴리 선택 / 우클릭=SG+버텍스 컬러 동시 할당
		checkbutton 'selBySG1'  " 1 " width:20 height:15 highlightColor:(_SG_COLORS[1])  tooltip:"Assign VertexColor AND SG" across:8
		checkbutton 'selBySG2'  " 2 " width:20 height:15 highlightColor:(_SG_COLORS[2])  tooltip:"Assign VertexColor AND SG"
		checkbutton 'selBySG3'  " 3 " width:20 height:15 highlightColor:(_SG_COLORS[3])  tooltip:"Assign VertexColor AND SG"
		checkbutton 'selBySG4'  " 4 " width:20 height:15 highlightColor:(_SG_COLORS[4])  tooltip:"Assign VertexColor AND SG"
		checkbutton 'selBySG5'  " 5 " width:20 height:15 highlightColor:(_SG_COLORS[5])  tooltip:"Assign VertexColor AND SG"
		checkbutton 'selBySG6'  " 6 " width:20 height:15 highlightColor:(_SG_COLORS[6])  tooltip:"Assign VertexColor AND SG"
		checkbutton 'selBySG7'  " 7 " width:20 height:15 highlightColor:(_SG_COLORS[7])  tooltip:"Assign VertexColor AND SG"
		checkbutton 'selBySG8'  " 8 " width:20 height:15 highlightColor:(_SG_COLORS[8])  tooltip:"Assign VertexColor AND SG"

		checkbutton 'selBySG9_color'  "    " checked:true width:20 height:10 highlightColor:(_SG_COLORS[9])  tooltip:"Assign VertexColor Only" across:8
		checkbutton 'selBySG10_color' "    " checked:true width:20 height:10 highlightColor:(_SG_COLORS[10]) tooltip:"Assign VertexColor Only"
		checkbutton 'selBySG11_color' "    " checked:true width:20 height:10 highlightColor:(_SG_COLORS[11]) tooltip:"Assign VertexColor Only"
		checkbutton 'selBySG12_color' "    " checked:true width:20 height:10 highlightColor:(_SG_COLORS[12]) tooltip:"Assign VertexColor Only"
		checkbutton 'selBySG13_color' "    " checked:true width:20 height:10 highlightColor:(_SG_COLORS[13]) tooltip:"Assign VertexColor Only"
		checkbutton 'selBySG14_color' "    " checked:true width:20 height:10 highlightColor:(_SG_COLORS[14]) tooltip:"Assign VertexColor Only"
		checkbutton 'selBySG15_color' "    " checked:true width:20 height:10 highlightColor:(_SG_COLORS[15]) tooltip:"Assign VertexColor Only"
		checkbutton 'selBySG16_color' "    " checked:true width:20 height:10 highlightColor:(_SG_COLORS[16]) tooltip:"Assign VertexColor Only"

		checkbutton 'selBySG9'  " 9 " width:20 height:15 highlightColor:(_SG_COLORS[9])  tooltip:"Assign VertexColor AND SG" across:8
		checkbutton 'selBySG10' "10"  width:20 height:15 highlightColor:(_SG_COLORS[10]) tooltip:"Assign VertexColor AND SG"
		checkbutton 'selBySG11' "11"  width:20 height:15 highlightColor:(_SG_COLORS[11]) tooltip:"Assign VertexColor AND SG"
		checkbutton 'selBySG12' "12"  width:20 height:15 highlightColor:(_SG_COLORS[12]) tooltip:"Assign VertexColor AND SG"
		checkbutton 'selBySG13' "13"  width:20 height:15 highlightColor:(_SG_COLORS[13]) tooltip:"Assign VertexColor AND SG"
		checkbutton 'selBySG14' "14"  width:20 height:15 highlightColor:(_SG_COLORS[14]) tooltip:"Assign VertexColor AND SG"
		checkbutton 'selBySG15' "15"  width:20 height:15 highlightColor:(_SG_COLORS[15]) tooltip:"Assign VertexColor AND SG"
		checkbutton 'selBySG16' "16"  width:20 height:15 highlightColor:(_SG_COLORS[16]) tooltip:"Assign VertexColor AND SG"
	)
	Group "Infomation" (
		button 'VCSG_close' "Close" width:150 height:21 align:#center  -- 다이얼로그 닫기
	)

	------------------------------------------------------------------------
	local nodeVertsChange = undefined  -- 서브오브젝트 선택 변경 콜백 핸들 (해제용)
	local _sgBtns  = #()               -- selBySG1~16 버튼 배열 (open 시 초기화)
	local _colBtns = #()               -- selBySG1_color~16_color 버튼 배열

	------------------------------------------------------------------------
	-- 선택 오브젝트가 Editable Poly인지 확인하고 baseobject 반환
	-- 모디파이어 스택이 있는 경우 baseobject로 패널 이동
	-- 반환: baseobject | undefined (선택 없음 또는 오류)
	fn _getValidBase = (
		if $ == undefined do return undefined
		if selection.count == 0 do return undefined
		local obj = $
		try (
			if classof obj.baseobject != Editable_Poly do (
				if getCommandPanelTaskMode() != #modify do max modify mode
				modPanel.setCurrentObject obj.baseobject
			)
			obj.baseobject
		) catch (undefined)
	)

	-- Modify 패널로 전환하고 Face(4) 서브오브젝트 모드로 진입
	-- 반환: true(성공) | false(오브젝트 없음)
	fn _setupFaceMode = (
		if getCommandPanelTaskMode() != #modify do max modify mode
		local base = _getValidBase()
		if base == undefined do return false
		if subobjectLevel != 4 do subobjectLevel = 4
		true
	)

	-- 선택된 모든 오브젝트에 버텍스 컬러 표시 활성화
	fn _enableVCol = (
		for obj in selection do (
			obj.showVertexColors   = true
			obj.vertexColorsShaded = true
		)
	)

	-- _sgBtns 배열의 모든 SG 버튼 상태를 일괄 설정
	fn _setSGBtnStates stateVal = (
		for btn in _sgBtns do btn.state = stateVal
	)

	-- _colBtns 배열의 모든 컬러 버튼 상태를 일괄 설정
	fn _setColBtnStates stateVal = (
		for btn in _colBtns do btn.state = stateVal
	)

	-- SG 비트값 → _SG_BITS 배열 인덱스 변환 (없으면 0)
	fn _sgBitToIndex bitVal = (
		findItem _SG_BITS bitVal
	)

	-- nodeEventCallback 핸들러: 서브오브젝트 선택 변경 시 호출
	-- 첫 번째 선택 면의 SG를 읽어 대응 SG 버튼을 하이라이트
	fn _onSelectionChange a b = (
		try (
			local base = _getValidBase()
			if base == undefined do return ()
			local faceArr = polyop.getFaceSelection base as Array
			if faceArr.count == 0 or faceArr[1] == undefined do return ()
			local sgBit = polyop.getFaceSmoothGroup base faceArr[1]
			_setSGBtnStates false
			local idx = _sgBitToIndex sgBit
			if idx > 0 do _sgBtns[idx].state = true
		) catch ()
	)

	-- 지정 SG 비트값에 해당하는 폴리곤을 선택하고 대응 버튼 활성화
	fn _selectBySG sgBit = (
		local base = _getValidBase()
		if base == undefined do return ()
		if _setupFaceMode() == false do return ()
		$.baseobject.EditablePoly.selectBySmoothGroup sgBit
		local idx = _sgBitToIndex sgBit
		if idx > 0 do _sgBtns[idx].state = true
		CompleteRedraw()
	)

	-- 선택 면에 SG 할당 + 대응 버텍스 컬러 지정 + 버튼 활성화
	fn _setSG sgBit = (
		local base = _getValidBase()
		if base == undefined do return ()
		if _setupFaceMode() == false do return ()
		$.baseobject.EditablePoly.setSmoothingGroups sgBit -1 1
		_enableVCol()
		local idx = _sgBitToIndex sgBit
		if idx > 0 do (
			$.baseobject.EditablePoly.SetFaceColor _SG_COLORS[idx] #VertexColor
			_sgBtns[idx].state = true
		)
		Vcol_on_off.state = on
		CompleteRedraw()
	)

	-- 선택 면에 버텍스 컬러만 할당 (SG 변경 없음)
	fn _setColOnly sgBit = (
		local base = _getValidBase()
		if base == undefined do return ()
		if _setupFaceMode() == false do return ()
		_enableVCol()
		local idx = _sgBitToIndex sgBit
		if idx > 0 do
			$.baseobject.EditablePoly.SetFaceColor _SG_COLORS[idx] #VertexColor
		CompleteRedraw()
		_setColBtnStates true
	)

	-- 메시 전체를 SG별로 순회하여 각 SG에 대응하는 버텍스 컬러 일괄 적용
	-- 사용 중인 SG 번호의 버튼만 활성화
	fn _setBySG_All = (
		local base = _getValidBase()
		if base == undefined do return ()
		if _setupFaceMode() == false do return ()
		_setSGBtnStates false
		_enableVCol()
		local usedFlags = #(false,false,false,false,false,false,false,false,
		                     false,false,false,false,false,false,false,false)
		for i = 1 to 16 do (
			$.baseobject.EditablePoly.selectBySmoothGroup _SG_BITS[i]
			$.baseobject.EditablePoly.SetFaceColor _SG_COLORS[i] #VertexColor
			local sel = polyop.getFaceSelection base as Array
			if sel.count > 0 do usedFlags[i] = true
		)
		max select none
		for i = 1 to 16 do (
			if usedFlags[i] do _sgBtns[i].state = true
		)
		Vcol_on_off.state = on
	)

	-- 지정 각도로 autoSmooth 적용 후 SG별 버텍스 컬러 갱신
	-- 슬라이더/스피너/레이블도 동기화
	fn _autoSmooth angle = (
		local base = _getValidBase()
		if base == undefined do return ()
		if _setupFaceMode() == false do return ()
		max select all
		for obj in selection do (
			obj.autoSmoothThreshold = angle
			polyop.autoSmooth obj
		)
		max select none
		SG_sld.value = angle
		SG_spn.value = angle
		SG_lbl.text  = angle as string
		_setBySG_All()
	)

	------------------------------------------------------------------------
	-- 다이얼로그 열릴 때: 버튼 배열 초기화 + 콜백 등록
	on VCSG open do (
		_sgBtns  = #(selBySG1,  selBySG2,  selBySG3,  selBySG4,
		             selBySG5,  selBySG6,  selBySG7,  selBySG8,
		             selBySG9,  selBySG10, selBySG11, selBySG12,
		             selBySG13, selBySG14, selBySG15, selBySG16)
		_colBtns = #(selBySG1_color,  selBySG2_color,  selBySG3_color,  selBySG4_color,
		             selBySG5_color,  selBySG6_color,  selBySG7_color,  selBySG8_color,
		             selBySG9_color,  selBySG10_color, selBySG11_color, selBySG12_color,
		             selBySG13_color, selBySG14_color, selBySG15_color, selBySG16_color)
		nodeVertsChange = nodeEventCallback subobjectSelectionChanged:_onSelectionChange
	)

	-- 다이얼로그 닫힐 때: 콜백 해제 (메모리 누수 방지)
	on VCSG close do (
		if nodeVertsChange != undefined do (
			try (nodeVertsChange = undefined; gc light:true) catch()
		)
	)

	-- Close 버튼: 도킹 해제 후 다이얼로그 파괴 (close 이벤트가 콜백 정리)
	on VCSG_close pressed do (
		try (cui.unregisterDialogBar VCSG) catch()
		try (destroydialog VCSG) catch()
	)

	-- SmoothingGroupsDialog: 첫 번째 선택 오브젝트의 SG 플로터 창 열기
	on SmoothingGroupsDialog_btn pressed do (
		local sel = selection as array
		if sel.count > 0 do (
			select sel[1]
			if _setupFaceMode() do $.EditablePoly.SmGrpFloater()
		)
	)

	-- Set Smooth: 전체 메시를 SG별로 순회하여 버텍스 컬러 일괄 적용
	on setBySG_bt pressed do ( _setBySG_All() )

	-- Smooth 1: 전체 면의 SG를 초기화(0)한 뒤 SG1로 통일
	on smt_gr1 pressed do (
		local base = _getValidBase()
		if base != undefined do (
			if _setupFaceMode() do (
				max select all
				$.EditablePoly.setSmoothingGroups 0 -1 1
				$.EditablePoly.setSmoothingGroups 1 -1 1
				max select none
				Vcol_on_off.state = on
			)
		)
	)

	-- Auto SG 프리셋 버튼 (22/25/28/30도)
	on AutoSG22 pressed do ( _autoSmooth 22 )
	on AutoSG25 pressed do ( _autoSmooth 25 )
	on AutoSG28 pressed do ( _autoSmooth 28 )
	on AutoSG30 pressed do ( _autoSmooth 30 )

	-- 슬라이더 변경 시 스피너·레이블 동기화 후 autoSmooth 실행
	on SG_sld changed val do (
		SG_spn.value = val
		SG_lbl.text  = val as string
		_autoSmooth val
	)
	-- 스피너 변경 시 슬라이더·레이블 동기화 후 autoSmooth 실행
	on SG_spn changed val do (
		SG_sld.value = val
		SG_lbl.text  = val as string
		_autoSmooth val
	)

	-- HardEdge Display: hardedgedisplay 0↔1 토글
	on HardEdge_Disp pressed do (
		try (
			if $.hardedgedisplay == 0 then ($.hardedgedisplay = 1)
			else if $.hardedgedisplay == 1 then ($.hardedgedisplay = 0)
		) catch()
	)

	-- Weld 0.001: 선택 버텍스를 거리 0.001 이하로 Weld
	on Weld_001 pressed do (
		$.weldThreshold = 0.001
		polyop.weldVertsByThreshold $ #selection
	)

	-- Vertex Color on/off: 선택 오브젝트 버텍스 컬러 표시 토글
	on Vcol_on_off changed state do (
		local sel = selection as array
		for obj in sel do (
			obj.showVertexColors   = (state == on)
			obj.vertexColorsShaded = true
		)
		select sel
		CompleteRedraw()
	)

	-- Vertex Color clear: 버텍스 컬러 채널(0) 초기화 후 Editable Poly로 콜랩스
	on clear_Vcol pressed do (
		local sel = selection as array
		local i = 1
		for obj in sel do (
			format "[%/%] % - Clearing vertex color...\n" i sel.count obj.name
			try (
				modPanel.setCurrentObject obj.baseobject
				channelInfo.ClearChannel obj 0
				obj.showVertexColors = false
			) catch (
				format "  ERROR: failed on %\n" obj.name
			)
			i += 1
		)
		convertToPoly sel
	)

	------------------------------------------------------------------------
	-- SG 버튼: 좌클릭(changed) = 해당 SG 폴리 선택
	--          우클릭(rightClick) = 버튼 초기화 후 SG + 버텍스 컬러 할당
	------------------------------------------------------------------------
	on selBySG1  changed state do ( _selectBySG _SG_BITS[1]  )
	on selBySG2  changed state do ( _selectBySG _SG_BITS[2]  )
	on selBySG3  changed state do ( _selectBySG _SG_BITS[3]  )
	on selBySG4  changed state do ( _selectBySG _SG_BITS[4]  )
	on selBySG5  changed state do ( _selectBySG _SG_BITS[5]  )
	on selBySG6  changed state do ( _selectBySG _SG_BITS[6]  )
	on selBySG7  changed state do ( _selectBySG _SG_BITS[7]  )
	on selBySG8  changed state do ( _selectBySG _SG_BITS[8]  )
	on selBySG9  changed state do ( _selectBySG _SG_BITS[9]  )
	on selBySG10 changed state do ( _selectBySG _SG_BITS[10] )
	on selBySG11 changed state do ( _selectBySG _SG_BITS[11] )
	on selBySG12 changed state do ( _selectBySG _SG_BITS[12] )
	on selBySG13 changed state do ( _selectBySG _SG_BITS[13] )
	on selBySG14 changed state do ( _selectBySG _SG_BITS[14] )
	on selBySG15 changed state do ( _selectBySG _SG_BITS[15] )
	on selBySG16 changed state do ( _selectBySG _SG_BITS[16] )

	on selBySG1  rightClick do ( _setSGBtnStates false; _setSG _SG_BITS[1]  )
	on selBySG2  rightClick do ( _setSGBtnStates false; _setSG _SG_BITS[2]  )
	on selBySG3  rightClick do ( _setSGBtnStates false; _setSG _SG_BITS[3]  )
	on selBySG4  rightClick do ( _setSGBtnStates false; _setSG _SG_BITS[4]  )
	on selBySG5  rightClick do ( _setSGBtnStates false; _setSG _SG_BITS[5]  )
	on selBySG6  rightClick do ( _setSGBtnStates false; _setSG _SG_BITS[6]  )
	on selBySG7  rightClick do ( _setSGBtnStates false; _setSG _SG_BITS[7]  )
	on selBySG8  rightClick do ( _setSGBtnStates false; _setSG _SG_BITS[8]  )
	on selBySG9  rightClick do ( _setSGBtnStates false; _setSG _SG_BITS[9]  )
	on selBySG10 rightClick do ( _setSGBtnStates false; _setSG _SG_BITS[10] )
	on selBySG11 rightClick do ( _setSGBtnStates false; _setSG _SG_BITS[11] )
	on selBySG12 rightClick do ( _setSGBtnStates false; _setSG _SG_BITS[12] )
	on selBySG13 rightClick do ( _setSGBtnStates false; _setSG _SG_BITS[13] )
	on selBySG14 rightClick do ( _setSGBtnStates false; _setSG _SG_BITS[14] )
	on selBySG15 rightClick do ( _setSGBtnStates false; _setSG _SG_BITS[15] )
	on selBySG16 rightClick do ( _setSGBtnStates false; _setSG _SG_BITS[16] )

	------------------------------------------------------------------------
	-- 컬러 버튼: 좌클릭/우클릭 모두 버텍스 컬러만 할당 (SG 변경 없음)
	------------------------------------------------------------------------
	on selBySG1_color  changed state do ( _setColOnly _SG_BITS[1]  )
	on selBySG2_color  changed state do ( _setColOnly _SG_BITS[2]  )
	on selBySG3_color  changed state do ( _setColOnly _SG_BITS[3]  )
	on selBySG4_color  changed state do ( _setColOnly _SG_BITS[4]  )
	on selBySG5_color  changed state do ( _setColOnly _SG_BITS[5]  )
	on selBySG6_color  changed state do ( _setColOnly _SG_BITS[6]  )
	on selBySG7_color  changed state do ( _setColOnly _SG_BITS[7]  )
	on selBySG8_color  changed state do ( _setColOnly _SG_BITS[8]  )
	on selBySG9_color  changed state do ( _setColOnly _SG_BITS[9]  )
	on selBySG10_color changed state do ( _setColOnly _SG_BITS[10] )
	on selBySG11_color changed state do ( _setColOnly _SG_BITS[11] )
	on selBySG12_color changed state do ( _setColOnly _SG_BITS[12] )
	on selBySG13_color changed state do ( _setColOnly _SG_BITS[13] )
	on selBySG14_color changed state do ( _setColOnly _SG_BITS[14] )
	on selBySG15_color changed state do ( _setColOnly _SG_BITS[15] )
	on selBySG16_color changed state do ( _setColOnly _SG_BITS[16] )

	on selBySG1_color  rightClick do ( _setColOnly _SG_BITS[1]  )
	on selBySG2_color  rightClick do ( _setColOnly _SG_BITS[2]  )
	on selBySG3_color  rightClick do ( _setColOnly _SG_BITS[3]  )
	on selBySG4_color  rightClick do ( _setColOnly _SG_BITS[4]  )
	on selBySG5_color  rightClick do ( _setColOnly _SG_BITS[5]  )
	on selBySG6_color  rightClick do ( _setColOnly _SG_BITS[6]  )
	on selBySG7_color  rightClick do ( _setColOnly _SG_BITS[7]  )
	on selBySG8_color  rightClick do ( _setColOnly _SG_BITS[8]  )
	on selBySG9_color  rightClick do ( _setColOnly _SG_BITS[9]  )
	on selBySG10_color rightClick do ( _setColOnly _SG_BITS[10] )
	on selBySG11_color rightClick do ( _setColOnly _SG_BITS[11] )
	on selBySG12_color rightClick do ( _setColOnly _SG_BITS[12] )
	on selBySG13_color rightClick do ( _setColOnly _SG_BITS[13] )
	on selBySG14_color rightClick do ( _setColOnly _SG_BITS[14] )
	on selBySG15_color rightClick do ( _setColOnly _SG_BITS[15] )
	on selBySG16_color rightClick do ( _setColOnly _SG_BITS[16] )

	------------------------------------------------------------------------
	-- Cut HardEdge: SG가 다르거나 SG=0인 경계 엣지를 수집하여 splitEdges 실행
	on cut_SG pressed do
	(
		try(
			alledges = #{1..(polyop.getNumEdges $.baseobject)}
			alledges -= polyop.getOpenEdges $.baseobject  -- 경계(열린) 엣지 제외
			splitedges = #{}
			for i in alledges do
			(
				edgefaces = polyop.getFacesUsingEdge $.baseobject i as array
				smoothgroup1 = polyop.getFaceSmoothgroup $.baseobject edgefaces[1]
				smoothgroup2 = polyop.getFaceSmoothgroup $.baseobject edgefaces[2]
				if smoothgroup1 != smoothgroup2 or smoothgroup1 == 0 or smoothgroup2 == 0 do splitedges[i] = true
			)
			polyop.setEdgeSelection $.baseobject splitedges
			$.EditablePoly.splitEdges ()
		)
		catch()
	)

	-- Select HardEdge: PolyTools 매크로 SharpEdges 실행
	on sel_SG pressed do
	(
		macros.run "PolyTools" "SharpEdges"
	)

	-- Edge To UV: 선택된 폴리 엣지를 Unwrap UV 엣지로 변환하여 선택
	-- 엣지→버텍스 쌍 수집 후 Unwrap_UVW를 추가하여 UV 공간에서 대응 엣지 선택
	on Edge_To_UV pressed do
	(
		try
		(
			ts1=timestamp()
			setWaitCursor()
			clearlistener()

			obj = selection[1]

			edgesSel = obj.GetSelection #Edge
			edgesToParseArr = edgesSel as array

			-- 각 엣지를 버텍스 쌍으로 변환
			for i=1 to edgesToParseArr.count do
			(
				ed = edgesToParseArr[i]
				obj.SetSelection #Edge #{ed}
				obj.EditablePoly.ConvertSelection #Edge #Vertex
				edgesToParseArr[i] = obj.GetSelection #Vertex
			)

			obj.SetSelection #Edge edgesSel  -- 원래 엣지 선택 복원

			subobjectlevel = 0

			uvEdges = #{}
			modPanel.addModToSelection (Unwrap_UVW ()) ui:on  -- Unwrap_UVW 추가

			-- 버텍스 쌍 기준으로 UV 엣지 수집
			for i in edgesToParseArr do
			(
				subobjectlevel = 1
				obj.modifiers[Unwrap_UVW].setSelectedGeomVerts i
				obj.modifiers[#unwrap_uvw].unwrap6.setSelectedGeomVertsByNode i $
				obj.modifiers[Unwrap_UVW].vertToEdgeSelect()
				uvEdges += obj.modifiers[Unwrap_UVW].getSelectedEdges()
			)

			subobjectlevel = 2
			obj.modifiers[Unwrap_UVW].selectEdges uvEdges  -- 최종 UV 엣지 선택

			setArrowCursor()
			clearlistener()
			format "time: % ms" (timestamp()-ts1)
		)
		catch()
	)

	-- HardEdge UV Cut Automation: 선택 오브젝트를 Editable Poly로 변환 후
	-- Planar UV 초기화 → 하드 엣지 감지 → UV 심 자동 분리(breakSelected)
	on HardEdgeUvCutAutomation pressed do
	(
		try(
			setWaitCursor()
			sel = selection as array
			for obj in sel do
			(
				convertTo obj Editable_Poly
				uvmod = Unwrap_UVW()
				AddModifier obj uvmod
				obj.modifiers[Unwrap_UVW].SelectFaces #{1..(PolyOp.GetNumFaces obj)}
				obj.modifiers[Unwrap_UVW].mappingMode 1  -- Planar 매핑 적용

				maxOps.CollapseNode obj true  -- 스택 콜랩스 (UV 초기화 확정)
				print  ( obj.name + "  ___UV Initialize___"

				if getCommandPanelTaskMode() != #modify do max modify mode
				if modPanel.getCurrentObject() != Editable_poly then modPanel.setCurrentObject obj.baseobject
				if subobjectLevel != 2 then subobjectLevel = 2
				PolyToolsSelect.HardEdges ()  -- 하드 엣지 선택
				print ( obj.name + " __ hardEdges __"+(((polyop.getEdgeSelection obj) as array).count as string) )

				-- 하드 엣지를 버텍스 쌍으로 변환
				edgesSel = obj.GetSelection #Edge
				edgesToParseArr = edgesSel as array

				for i=1 to edgesToParseArr.count do
				(
					ed = edgesToParseArr[i]
					obj.SetSelection #Edge #{ed}
					obj.EditablePoly.ConvertSelection #Edge #Vertex
					edgesToParseArr[i] = obj.GetSelection #Vertex
				)
				obj.SetSelection #Edge edgesSel
				print  ( obj.name + " __ EdgeToVertex __" + ((edgesToParseArr.count)as string) )

				subobjectlevel = 0
				uvEdges = #{}
				AddModifier obj uvmod  -- UV 심 작업용 Unwrap_UVW 재추가

				-- 버텍스 쌍 기준으로 UV 엣지 수집
				for i in edgesToParseArr do
				(
					subobjectlevel = 1
					obj.modifiers[Unwrap_UVW].setSelectedGeomVerts i
					obj.modifiers[#unwrap_uvw].unwrap6.setSelectedGeomVertsByNode i $
					obj.modifiers[Unwrap_UVW].vertToEdgeSelect()
					uvEdges += obj.modifiers[Unwrap_UVW].getSelectedEdges()
				)
				subobjectlevel = 2
				obj.modifiers[Unwrap_UVW].selectEdges uvEdges
				obj.modifiers[Unwrap_UVW].breakSelected()  -- UV 심 분리
				print  ( obj.name + " __UV break __" + ((uvEdges.count)as string) )

				select sel
				)
				setArrowCursor()
				print  "End HardEdgeUvCutAutomation ")
		)
		catch(print"error")
	)

	-- UV To Edge: 선택된 UV 엣지를 폴리 엣지로 역변환하여 선택
	-- Edit_Poly 모디파이어를 활용해 UV 버텍스 쌍 → 폴리 엣지 매핑
	on UV_To_Edge pressed do
	(
		try(
			fn NS_TransferUvEdgesToPoly =
			(
				local obj = selection[1]
				local unwMod = obj.modifiers[Unwrap_UVW]

				modPanel.setCurrentObject unwMod

				local edgesSel = unwMod.getSelectedEdges()

				if not edgesSel.isEmpty then (
					ts1 = timestamp()
					setWaitCursor()

					-- UV 엣지 → UV 버텍스 → 연결 엣지 전체 수집
					subobjectlevel = 1
					unwMod.edgeToVertSelect()

					local vertsAll = unwMod.getSelectedGeomVerts()

					unwMod.vertToEdgeSelect()

					local edgesAll = unwMod.getSelectedEdges()
					local edgesExclude = edgesAll - edgesSel
					-- 처리 방향 최적화: 더 적은 쪽을 제외 방식으로 처리
					local betterToExclude = edgesExclude.numberset < edgesSel.numberset
					local edgesToParse = if betterToExclude then edgesExclude else edgesSel
					local edgesToParseArr = edgesToParse as array
					local cSelectEdges = unwMod.selectEdges

					-- 각 UV 엣지를 UV 버텍스 쌍으로 변환
					for i=1 to edgesToParseArr.count do (
						ed = edgesToParseArr[i]
						cSelectEdges #{ed}
						unwMod.edgeToVertSelect()
						edgesToParseArr[i] = unwMod.getSelectedGeomVerts()
					)
					unwMod.selectEdges edgesSel  -- 원래 UV 엣지 선택 복원
					subobjectlevel = 0

					-- Edit_Poly로 UV 버텍스 쌍 → 폴리 엣지 변환
					op = Edit_Poly()
					local polyEdges = #{}
					local epSetSelection = op.SetSelection
					local epConvertSelection = op.ConvertSelection
					local epGetSelection = op.GetSelection

					modPanel.addModToSelection op ui:on
					op.SetOperation #UnhideAllVertex
					if betterToExclude then (
						epSetSelection #Vertex vertsAll node:obj
						epConvertSelection #Vertex #Edge requireAll:true
						polyEdges = epGetSelection #Edge node:obj
					)
					for vPair in edgesToParseArr do (
						epSetSelection #Vertex vPair node:obj
						epConvertSelection #Vertex #Edge requireAll:true
						if betterToExclude then polyEdges -= op.GetSelection #Edge node:obj
						else polyEdges += epGetSelection #Edge node:obj
					)
					epSetSelection #Edge polyEdges node:obj
					subobjectlevel = 2
					setArrowCursor()
					clearlistener()
					format "time: % ms" (timestamp()-ts1)
				)
			)
			NS_TransferUvEdgesToPoly()
		)
		catch()
	)

	-- Elements Scale for SG: Unwrap UVW 모디파이어가 활성화된 상태에서
	-- UV 엘리먼트 단위로 98% 스케일 적용 후 오버랩 면 선택
	on Ele_scale pressed do
	(
		fn ScaleSelect = (
			$.modifiers[#unwrap_uvw].unwrap2.selectElement()
			$.modifiers[#unwrap_uvw].unwrap2.ScaleSelectedCenter 0.98 0
		)

		get_mod = modPanel.getCurrentObject() as string
		if get_mod == "Unwrap_UVW:Unwrap UVW" then
		(
			setWaitCursor()
			uv_mod = $.modifiers[Unwrap_UVW]
			uv_mod.unwrap2.setTVSubObjectMode 3  -- UV Face 서브오브젝트 모드
			max select all
			all_face = uv_mod.getSelectedFaces()
			all_face_Arr = all_face as array
			exclud_face = #{}
			excluded_all_face_Arr = #(1)  -- 더미 시드 (첫 번째 면부터 시작)
			max select none

			-- 미처리 면이 남아 있는 동안 엘리먼트 단위로 반복 스케일
			for i=1 to all_face_Arr.count do
			(
				findItem_i = findItem excluded_all_face_Arr i
				if findItem_i != 0 then
				(
					$.modifiers[Unwrap_UVW].selectFaces #{excluded_all_face_Arr[1]}
					ScaleSelect()
					exclud_face = join exclud_face (uv_mod.getSelectedFaces())
					excluded_all_face = all_face - exclud_face
					excluded_all_face_Arr = excluded_all_face as array
				)
				else ( continue )
				max select none
			)
			uv_mod.selectOverlappedFaces()  -- 스케일 후 오버랩 면 선택
			setArrowCursor()
		)
	)
)

createDialog VCSG style:#(#style_border,#style_sysmenu, #style_minimizebox,#style_maximizebox,#style_titlebar)
cUI.RegisterDialogBar VCSG style:#(#cui_dock_left)
cui.dockDialogBar VCSG #cui_dock_left
