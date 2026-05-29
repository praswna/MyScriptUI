	
-- try (cui.unregisterDialogBar HideMesh) catch()
-- try (closeRolloutFloater HideMesh) catch()
try (DestroyDialog HideMesh) catch()

rollout HideMesh "Hide Mesh" --width:150 height:368
(
	group""(
	button 'Mesh_Unhide' "Unhide All"	
	
	button 'Mesh_Hide_Sel' "Hide Selected"   
	button 'Mesh_Hide_Unsel' "Hide UnSelected" 
	) 
	
	on Mesh_Hide_Unsel pressed do
	(
-- 		max modify mode
-- 		modPanel.setCurrentObject $.baseobject
-- 		subobjectLevel = 4
		try(macros.run "Ribbon - Modeling" "HideUnSelected")catch()
		)
	on Mesh_Hide_Sel pressed do
	(
-- 		max modify mode
-- 		modPanel.setCurrentObject $.baseobject
-- 		subobjectLevel = 4
		try(macros.run "Ribbon - Modeling" "HideSelected") catch()
		
		)
	on Mesh_Unhide pressed do
	(
-- 		max modify mode
-- 		modPanel.setCurrentObject $.baseobject
-- 		subobjectLevel = 4
		try(macros.run "Ribbon - Modeling" "UnhideAll") catch()
		)
		
)	
createDialog HideMesh  pos:[( mouse.screenpos.x - 190 ) ,( mouse.screenpos.y + 0 )]
-- cUI.RegisterDialogBar HideMesh 
-- cui.FloatDialogBar HideMesh 