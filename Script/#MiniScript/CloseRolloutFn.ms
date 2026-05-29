fn CloseRolloutFn = 
(
	try( DestroyDialog Modifyer ) catch() 
	try( DestroyDialog MariusSilaghi ) catch() 		
	try( DestroyDialog VojtechCada ) catch() 		
	try( DestroyDialog ScriptSet ) catch()
	try( DestroyDialog SplineSet ) catch()
	try( DestroyDialog FFDSet ) catch()
	try( DestroyDialog PrimitiveSet ) catch()
	try( DestroyDialog OptimizeSet) catch()
	try( DestroyDialog CompoundSet) catch()
	try( DestroyDialog DisplaySet) catch()
	try( DestroyDialog InterfaceSet) catch()
	try( DestroyDialog miniScriptSet) catch()
	
	try( DestroyDialog DisplaySet) catch()
	try( DestroyDialog MaterialSet) catch()
	try( DestroyDialog SmoothingGroups) catch()
	try( DestroyDialog MarmosetAutoRenamer) catch()
	try( DestroyDialog w2m_cont) catch()
	try( DestroyDialog miniScriptSet) catch()
	try( DestroyDialog HideMesh) catch()
	try( DestroyDialog InterfaceSet) catch()
	try( DestroyDialog StackOff) catch()
	try( DestroyDialog TargetOpacity) catch()
	
	try( DestroyDialog w2m_floater) catch()
	try( DestroyDialog w2m_cont) catch()
 
 
)
CloseRolloutFn()