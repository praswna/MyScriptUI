(
	-- dynamically build RCMenu + event handlers	
	numSels = getNumNamedSelSets()
	-- get all named selections and sort them alphabetically
	sel_list = #()
	for i = 1 to numSels do (
		append sel_list (getNamedSelSetName i)
	)
	sort sel_list
	-- build menu
	i = 0
	menustr = "RCMenu QuickSelsubMenu (\n"
	append menustr ("menuItem m_title \"QuickSelection v1.2\" enabled:false\n")
	append menustr ("separator sep0\n")
	-- collect named selection sets
	for selname in sel_list do (
		itemname = "m" + (i as string)
		selstr = "selectionSets[\"" + selname + "\"]"
		append menustr ("MenuItem " + itemname + " \"&" + selname + "\"\n")
		append menustr ("on " + itemname + " picked do ( select " + selstr + "; unhide " + selstr + " )\n")
		i += 1
	)
	-- add copyright entry
	append menustr ("separator sep1\n")
	append menustr ("menuItem m_extra \"© '03 martin@breidt.net\"\n")
	append menustr ("on m_extra picked do ( ShellLaunch \"mailto:martin@breidt.net\" \"\" )\n")
	append menustr (")\n")
	QuickSelSubMenu = execute menustr
 
	-- show popup menu
	popUpMenu QuickSelsubMenu
-- 	popUpMenu QuickSelsubMenu pos:mouse.screenpos align:#align_vcentercenter
)

