try(
if getCommandPanelTaskMode() != #create do max modify mode
if classof $ != Editable_poly then modPanel.setCurrentObject $.baseobject
if subobjectLevel != 1 then subobjectLevel = 1
	
macros.run "Editable Polygon Object" "EPoly_TargetWeld")
catch()
