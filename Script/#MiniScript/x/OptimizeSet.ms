try (DestroyDialog OptimizeSet) catch()
rollout OptimizeSet "OptimizeSet" 
(
	group"OptimizeSet"(
		button 'ProOptimizer_btn' "ProOptimizer" align:#left height:15 
		button 'Retopology_btn' "Retopology" align:#left height:15 
		button 'MeshCleaner_btn' "MeshCleaner" align:#left height:15 
		button 'STLCheck_btn' "STL Check" align:#left height:15 
		button 'DeleteIsolatedVertex_btn' "Delete Isolated Vertex" align:#left height:15 ) 
		
		on ProOptimizer_btn pressed do
		(
			po = ProOptimizer ()
			sel = selection as Array
			for obj in sel do
				(
					addModifier obj po
					obj.modifiers[#ProOptimizer].KeepUV = on
					obj.modifiers[#ProOptimizer].Calculate = on
				)
			max modify mode
		)
		on Retopology_btn pressed do
			(modPanel.addModToSelection (RetopologyComponent ()) ui:on)
		on MeshCleaner_btn pressed do
			(modPanel.addModToSelection (MeshCleaner ()) ui:on)
		on STLCheck_btn pressed do
			(modPanel.addModToSelection (STL_Check ()) ui:on)
		on DeleteIsolatedVertex_btn pressed do
			($.EditablePoly.deleteIsoVerts ())
				
		
)
createDialog OptimizeSet 150 200 ( mouse.screenpos.x - 180 ) ( mouse.screenpos.y + 0 ) --style:#(#style_border)