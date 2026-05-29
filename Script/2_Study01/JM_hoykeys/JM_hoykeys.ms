macroScript JM_Chamfer
category:"#_JM_hotkeys"
toolTip:"#JM_Chamfer"
(
  if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
	(
-- 	$.PopupDialog #Chamfer
	$.toggleCommandMode #ChamferEdge
	$.edgeChamfer = 1
	$.edgeChamferMiteringType = 1
	$.edgeChamferSmooth = off
	)
)


macroScript JM_Symmetry
category:"#_JM_hotkeys"
toolTip:"#JM_Symmetry"
(
  if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
	(
		$.modifiers.enabled = false
		modPanel.addModToSelection (symmetry ()) ui:on        
			
		$.modifiers[#Symmetry].PlanarX = on
		$.modifiers[#Symmetry].PlanarZ = off
		$.modifiers[#Symmetry].PlanarY = off
		$.modifiers[#Symmetry].PlanarFlipX = off
		$.modifiers[#Symmetry].slice = 1
		$.modifiers[#Symmetry].weld = 1
		$.modifiers[#Symmetry].threshold = 0.01
		$.modifiers.enabled = true
	)
)
