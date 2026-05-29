timer theTimer interval:1000 active:true
	local con = dotNetClass "system.windows.forms.control"
		on theTimer tick do 
		(
			if con.MouseButtons==con.MouseButtons.middle do
			(
			   print "wee"
			)
		)