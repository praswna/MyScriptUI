
(	-- toggle between 5.0 and 45.0 angle snap
 
	globalInstance = (dotNetClass "Autodesk.Max.GlobalInterface").instance	
	currentAngle = globalInstance.coreinterface7.SnapAngle_ as integer
 
	if currentAngle != 5 then currentAngle = 5 else currentAngle = 45
	globalInstance.coreinterface7.SnapAngle_ = currentAngle
 
)