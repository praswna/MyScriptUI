-- timeSlider.setVisible off
-- timeSlider.isVisible()

-- trackbar.visibleBoolean = true
-- trackbar.visible = true
-- trackbar.filterName

-- trackbar.setVisible = false

-- Try(If (TimeSlider.IsVisible ()) == False then (TimeSlider.SetVisible True) else (TimeSlider.SetVisible False))Catch()
-- Try(If (statusPanel.visible ) == False then (statusPanel.visible  = True) else (statusPanel.visible = False))Catch()

if trackbar.visible == false then 
	( trackbar.visible = true 
	timeSlider.setVisible on	
		) 
else 
	( trackbar.visible = false 
		timeSlider.setVisible off
		)
