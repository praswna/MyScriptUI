
try (destroydialog ColorToUVPos) catch()
rollout ColorToUVPos "ColorToUVPos" width:420 height:70
(
	group  "Color To UV Position" 
	(
	dotNetControl 'mButton_01' "System.Windows.Forms.Button" across:10
	dotNetControl 'mButton_02' "System.Windows.Forms.Button" 
	dotNetControl 'mButton_03' "System.Windows.Forms.Button" 
	dotNetControl 'mButton_04' "System.Windows.Forms.Button" 
	dotNetControl 'mButton_05' "System.Windows.Forms.Button" 
	dotNetControl 'mButton_06' "System.Windows.Forms.Button" 
	dotNetControl 'mButton_07' "System.Windows.Forms.Button" 
	dotNetControl 'mButton_08' "System.Windows.Forms.Button" 
	dotNetControl 'mButton_09' "System.Windows.Forms.Button" 
	dotNetControl 'mButton_10' "System.Windows.Forms.Button"  ) 
	HyperLink 'at_page' "Guide Video" address:"https://www.artstation.com/artwork/yJYgy5" color:(color 155 155 155) align:#right 	
	----------------------------------------------------------End UI
	on ColorToUVPos open do
	(
	mcolor = dotnetclass "System.drawing.color" 
	malign = dotnetclass "System.Drawing.ContentAlignment"
		
	maxBackColor = colorMan.getColor #background
	DotNetBackColor = mColor.FromArgb (maxBackColor[1] * 255.0f) (maxBackColor[2] * 255.0f) (maxBackColor[3] * 255.0f)
			
	---------------------------------------------------------- Button Option
	mButton_01.text = "Add Start"
	mButton_01.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_01.TextAlign = malign.BottomCenter
	mButton_01.imagealign = malign.topcenter
	mButton_01.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 175 178 183

	mButton_02.text = "Add Start"
	mButton_02.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_02.TextAlign = malign.BottomCenter
	mButton_02.imagealign = malign.topcenter
	mButton_02.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 145 148 155

	mButton_03.text = "Add Start"
	mButton_03.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_03.TextAlign = malign.BottomCenter
	mButton_03.imagealign = malign.topcenter
	mButton_03.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 133 136 143

	mButton_04.text = "Add Start"
	mButton_04.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_04.TextAlign = malign.BottomCenter
	mButton_04.imagealign = malign.topcenter
	mButton_04.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 125 128 135

	mButton_05.text = "Add Start"
	mButton_05.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_05.TextAlign = malign.BottomCenter
	mButton_05.imagealign = malign.topcenter
	mButton_05.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 120 123 130

	mButton_06.text = "Add Start"
	mButton_06.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_06.TextAlign = malign.BottomCenter
	mButton_06.imagealign = malign.topcenter
	mButton_06.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 111 114 119

	mButton_07.text = "Add Start"
	mButton_07.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_07.TextAlign = malign.BottomCenter
	mButton_07.imagealign = malign.topcenter
	mButton_07.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 106 109 116

	mButton_08.text = "Add Start"
	mButton_08.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_08.TextAlign = malign.BottomCenter
	mButton_08.imagealign = malign.topcenter
	mButton_08.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 98 101 106

	mButton_09.text = "Add Start"
	mButton_09.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_09.TextAlign = malign.BottomCenter
	mButton_09.imagealign = malign.topcenter
	mButton_09.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 90 93 98

	mButton_10.text = "Add Start"
	mButton_10.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_10.TextAlign = malign.BottomCenter
	mButton_10.imagealign = malign.topcenter
	mButton_10.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 68 69 73


		
	mButton_01.ImageIndex = 0
	mButton_01.ImageList = ImgList
	mButton_02.imageindex = 1
	mButton_02.ImageList = ImgList
	)
	
	
	----------------------------------------------------------
	

	on mButton_01 click do
	(
	if subObjectLevel == 4 or subObjectLevel == 5 then (
	modPanel.addModToSelection (Unwrap_UVW ()) ui:on
	$.modifiers[Unwrap_UVW].faceToVertSelect() 
	$.modifiers[#unwrap_uvw].unwrap2.ScaleSelectedCenter 0.0001 0
	$.modifiers[#unwrap_uvw].unwrap.moveX 0.05
	$.modifiers[#unwrap_uvw].unwrap.moveY 0.95
	convertToPoly $
	subobjectLevel = 5 )
	)
	
	on mButton_02 click do
	(
	if subObjectLevel == 4 or subObjectLevel == 5 then (
	modPanel.addModToSelection (Unwrap_UVW ()) ui:on
	$.modifiers[Unwrap_UVW].faceToVertSelect() 
	$.modifiers[#unwrap_uvw].unwrap2.ScaleSelectedCenter 0.0001 0
	$.modifiers[#unwrap_uvw].unwrap.moveX 0.16
	$.modifiers[#unwrap_uvw].unwrap.moveY 0.95
	convertToPoly $
	subobjectLevel = 5 )
	)
	
	on mButton_03 click do
	(
	if subObjectLevel == 4 or subObjectLevel == 5 then (
	modPanel.addModToSelection (Unwrap_UVW ()) ui:on
	$.modifiers[Unwrap_UVW].faceToVertSelect() 
	$.modifiers[#unwrap_uvw].unwrap2.ScaleSelectedCenter 0.0001 0
	$.modifiers[#unwrap_uvw].unwrap.moveX 0.27
	$.modifiers[#unwrap_uvw].unwrap.moveY 0.95
	convertToPoly $
	subobjectLevel = 5 )
	)
	
	on mButton_04 click do
	(
	if subObjectLevel == 4 or subObjectLevel == 5 then (
	modPanel.addModToSelection (Unwrap_UVW ()) ui:on
	$.modifiers[Unwrap_UVW].faceToVertSelect() 
	$.modifiers[#unwrap_uvw].unwrap2.ScaleSelectedCenter 0.0001 0
	$.modifiers[#unwrap_uvw].unwrap.moveX 0.38
	$.modifiers[#unwrap_uvw].unwrap.moveY 0.95
	convertToPoly $
	subobjectLevel = 5 )
	)
	
	on mButton_05 click do
	(
	if subObjectLevel == 4 or subObjectLevel == 5 then (
	modPanel.addModToSelection (Unwrap_UVW ()) ui:on
	$.modifiers[Unwrap_UVW].faceToVertSelect() 
	$.modifiers[#unwrap_uvw].unwrap2.ScaleSelectedCenter 0.0001 0
	$.modifiers[#unwrap_uvw].unwrap.moveX 0.48
	$.modifiers[#unwrap_uvw].unwrap.moveY 0.95
	convertToPoly $
	subobjectLevel = 5 )
	)
	
	on mButton_06 click do
	(
	if subObjectLevel == 4 or subObjectLevel == 5 then (
	modPanel.addModToSelection (Unwrap_UVW ()) ui:on
	$.modifiers[Unwrap_UVW].faceToVertSelect() 
	$.modifiers[#unwrap_uvw].unwrap2.ScaleSelectedCenter 0.0001 0
	$.modifiers[#unwrap_uvw].unwrap.moveX 0.59
	$.modifiers[#unwrap_uvw].unwrap.moveY 0.95
	convertToPoly $
	subobjectLevel = 5 )
	)
	
	on mButton_07 click do
	(
	if subObjectLevel == 4 or subObjectLevel == 5 then (
	modPanel.addModToSelection (Unwrap_UVW ()) ui:on
	$.modifiers[Unwrap_UVW].faceToVertSelect() 
	$.modifiers[#unwrap_uvw].unwrap2.ScaleSelectedCenter 0.0001 0
	$.modifiers[#unwrap_uvw].unwrap.moveX 0.69
	$.modifiers[#unwrap_uvw].unwrap.moveY 0.95
	convertToPoly $
	subobjectLevel = 5 )
	)
	
	on mButton_08 click do
	(
	if subObjectLevel == 4 or subObjectLevel == 5 then (
	modPanel.addModToSelection (Unwrap_UVW ()) ui:on
	$.modifiers[Unwrap_UVW].faceToVertSelect() 
	$.modifiers[#unwrap_uvw].unwrap2.ScaleSelectedCenter 0.0001 0
	$.modifiers[#unwrap_uvw].unwrap.moveX 0.79
	$.modifiers[#unwrap_uvw].unwrap.moveY 0.95
	convertToPoly $
	subobjectLevel = 5 )
	)
	
	on mButton_09 click do
	(
	if subObjectLevel == 4 or subObjectLevel == 5 then (
	modPanel.addModToSelection (Unwrap_UVW ()) ui:on
	$.modifiers[Unwrap_UVW].faceToVertSelect() 
	$.modifiers[#unwrap_uvw].unwrap2.ScaleSelectedCenter 0.0001 0
	$.modifiers[#unwrap_uvw].unwrap.moveX 0.89
	$.modifiers[#unwrap_uvw].unwrap.moveY 0.95
	convertToPoly $
	subobjectLevel = 5 )
	)
	
	on mButton_10 click do
	(
	if subObjectLevel == 4 or subObjectLevel == 5 then (
	modPanel.addModToSelection (Unwrap_UVW ()) ui:on
	$.modifiers[Unwrap_UVW].faceToVertSelect() 
	$.modifiers[#unwrap_uvw].unwrap2.ScaleSelectedCenter 0.0001 0
	$.modifiers[#unwrap_uvw].unwrap.moveX 0.96
	$.modifiers[#unwrap_uvw].unwrap.moveY 0.95
	convertToPoly $
	subobjectLevel = 5 )
	)
	
)
 createdialog ColorToUVPos 420 70 style:#(#style_toolwindow, #style_sysmenu) 