TurboModGetClass = getClassInstances TurboSmooth_Pro

if TurboModGetClass[1].enabled == false then 
	(getClassInstances TurboSmooth_Pro).enabled = true
else (getClassInstances TurboSmooth_Pro).enabled = false


-- for i in getClassInstances TurboSmooth_Pro do
-- 	(print i.enabled)