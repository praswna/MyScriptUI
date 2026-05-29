sel = $*
for obj in sel do 
	(
		str = substring obj.name 6 6
		obj.name = str
	)
	