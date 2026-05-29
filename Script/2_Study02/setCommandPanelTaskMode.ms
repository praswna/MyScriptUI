setCommandPanelTaskMode mode:#create
setCommandPanelTaskMode mode:#modify




활성 명령 패널을 가져오거나 설정하는 데 다음 방법이 사용됩니다.

setCommandPanelTaskMode [ 모드 :]<패널_이름>
지정된 명령 패널을 활성으로 설정합니다. 유효한 패널_이름 값은 다음과 같습니다

#create -- 패널 만들기
 #modify -- 수정 패널
 #hierarchy -- 계층 패널
 #motion -- 모션 패널
 #display -- 디스플레이 패널
 #utility -- 유틸리티 패널
구문은 SetCommandPanelTaskMode 전환할 패널 이름을 모드 키워드 인수로 지정하거나 단순히 메서드에 대한 인수로 지정할 수 있도록 3ds Max 7 에서 수정되었습니다 .