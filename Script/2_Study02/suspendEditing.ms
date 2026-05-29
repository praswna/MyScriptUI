suspendEditing which:#modify alwaysSuspend:false
resumeEditing which:#modify alwaysSuspend:false 

suspendEditing which:<panel_name> 
alwaysSuspend:<bool>
resumeEditing which:<panel_name> 
alwaysSuspend:<bool>

명령 패널에 롤아웃이 일시 중지/재개 표시됩니다. 그만큼 패널_이름 값은 다음에 대해 설명된 대로입니다. setCommandPanelTaskMode 명령.

만약에 which :가 지정되지 않으면 모든 패널이 일시 중지되거나 재개됩니다.

만약에 alwaysSuspend :이 true(기본값은 true)이면 명령 실행 시 패널이 선택되지 않은 경우에도 패널이 일시 중지됩니다.

SuspendEditing과 ResumeEditing 사이의 단계에서 예외가 발생할 수 있는 경우 편집 상태를 적절하게 복원할 수 있도록 try/catch에서 해당 단계를 수행 해야 합니다 .