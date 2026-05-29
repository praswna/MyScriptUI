-- disableSceneRedraw()
-- with redraw off 

-- suspendEditing which:#modify alwaysSuspend:true

$.EditablePoly.ConvertSelection #Edge #Border
subobjectLevel = 3
actionMan.executeAction 369982487 "40060"  -- Editable Poly: Cap
$.ConvertSelection #CurrentLevel #Edge
subobjectLevel = 2
$.EditablePoly.ConvertSelection #Edge #Face requireAll:on


-- resumeEditing which:#modify alwaysSuspend:true

-- enableSceneRedraw ()