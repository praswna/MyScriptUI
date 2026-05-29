(
	rcMenu rcMapSize
	(
		menuItem setGridSpacing1 "1" checked:false
		menuItem setGridSpacing5 "5" checked:false
		menuItem setGridSpacing10 "10" checked:false
		menuItem setGridSpacing50 "50" checked:false
		menuItem setGridSpacing100 "100" checked:false
		menuItem setGridSpacing500 "500" checked:false
		menuItem setGridSpacing1000 "1000" checked:false
		menuItem setGridSpacing5000 "5000" checked:false
		menuItem setGridSpacing10000 "10000" checked:false
 
		subMenu "Sub Menu" 
		(
			menuItem subMenu01 "SubMenu 01"
			menuItem subMenu02 "SubMenu 02"
			subMenu "Another Sub Menu"
			(
				menuItem subMenu03 "SubMenu 03"
				menuItem subMenu04 "SubMenu 04"
			)
		)
 
		on subMenu03 picked do (print "Sub Menu 03 was pressed")
 
		on setGridSpacing1 picked do SetGridSpacing 1
		on setGridSpacing5 picked do SetGridSpacing 5
		on setGridSpacing10 picked do SetGridSpacing 10
		on setGridSpacing50 picked do SetGridSpacing 50
		on setGridSpacing100 picked do SetGridSpacing 100
		on setGridSpacing500 picked do SetGridSpacing 500
		on setGridSpacing1000 picked do SetGridSpacing 1000
		on setGridSpacing5000 picked do SetGridSpacing 5000
		on setGridSpacing10000 picked do SetGridSpacing 10000			
	) 
	rcPos = mouse.screenpos
	popUpMenu rcMapSize pos:rcPos align:#align_vcentercenter		
)