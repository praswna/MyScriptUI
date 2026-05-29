	if selection.count == 0 then messagebox "Select some object first!" title:"Warning" beep:off else
	(
		max modify mode
		modPanel.setCurrentObject $.baseobject
	)