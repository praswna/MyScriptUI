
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
	dotNetControl 'mButton_10' "System.Windows.Forms.Button" 

	dotNetControl 'mButton_11' "System.Windows.Forms.Button" across:10
	dotNetControl 'mButton_12' "System.Windows.Forms.Button" 
	dotNetControl 'mButton_13' "System.Windows.Forms.Button" 
	dotNetControl 'mButton_14' "System.Windows.Forms.Button" 
	dotNetControl 'mButton_15' "System.Windows.Forms.Button" 
	dotNetControl 'mButton_16' "System.Windows.Forms.Button" 
	dotNetControl 'mButton_17' "System.Windows.Forms.Button" 
	dotNetControl 'mButton_18' "System.Windows.Forms.Button" 
	dotNetControl 'mButton_19' "System.Windows.Forms.Button" 
	dotNetControl 'mButton_20' "System.Windows.Forms.Button" 
) 
	HyperLink 'at_page' "Guide Video" address:"https://www.artstation.com/artwork/yJYgy5" color:(color 155 155 155) align:#right 	
	----------------------------------------------------------End UI
	on ColorToUVPos open do
	(
	mcolor = dotnetclass "System.drawing.color" 
	malign = dotnetclass "System.Drawing.ContentAlignment"
		
	maxBackColor = colorMan.getColor #background
	DotNetBackColor = mColor.FromArgb (maxBackColor[1] * 255.0f) (maxBackColor[2] * 255.0f) (maxBackColor[3] * 255.0f)
			
	---------------------------------------------------------- Button Option
	mButton_01.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_01.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 192 188 177

	mButton_02.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_02.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 182 175 163

	mButton_03.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_03.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 116 117 111

	mButton_04.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_04.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 68 69 72

	mButton_05.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_05.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 102 105 112

	mButton_06.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_06.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 84 88 93

	mButton_07.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_07.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 103 100 95

	mButton_08.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_08.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 120 121 116

	mButton_09.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_09.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 90 93 98

	mButton_10.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_10.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 52 52 51

	mButton_11.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_11.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 176 177 170

	mButton_12.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_12.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 72 87 102

	mButton_13.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_13.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 154 89 46

	mButton_14.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_14.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 77 78 99

	mButton_15.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_15.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 65 80 85

	mButton_16.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_16.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 49 104 153

	mButton_17.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_17.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 192 85 1

	mButton_18.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_18.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 190 152 37

	mButton_19.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_19.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 38 93 60

	mButton_20.flatstyle = dotnetobject "System.Windows.Forms.FlatStyle" Flat
	mButton_20.backcolor =  (DotNetClass "System.Drawing.Color").fromARGB 128 19 20
			
	)
	
	
	----------------------------------------------------------
	fn UV_pos_Mover UV_X UV_Y = 
	(
		if subObjectLevel == 4 or subObjectLevel == 5 then (
		modPanel.addModToSelection (Unwrap_UVW ()) ui:on
		$.modifiers[Unwrap_UVW].faceToVertSelect() 
		$.modifiers[#unwrap_uvw].unwrap2.ScaleSelectedCenter 0.0001 0
		$.modifiers[#unwrap_uvw].unwrap.moveX UV_X 
		$.modifiers[#unwrap_uvw].unwrap.moveY UV_Y 
		convertToPoly $
		subobjectLevel = 5
		max select none
			)
	)

	on mButton_01 click do	(UV_pos_Mover 0.05 0.95	)
	on mButton_02 click do	(UV_pos_Mover 0.16 0.95 )
	on mButton_03 click do	(UV_pos_Mover 0.27 0.95 )
	on mButton_04 click do	(UV_pos_Mover 0.38 0.95 )
	on mButton_05 click do	(UV_pos_Mover 0.48 0.95 )
	on mButton_06 click do	(UV_pos_Mover 0.59 0.95 )
	on mButton_07 click do	(UV_pos_Mover 0.69 0.95 )
	on mButton_08 click do	(UV_pos_Mover 0.79 0.95 )
	on mButton_09 click do 	(UV_pos_Mover 0.89 0.95	)
	on mButton_10 click do	(UV_pos_Mover 0.96 0.95 )
	
	on mButton_11 click do	(UV_pos_Mover 0.05 0.9	)
	on mButton_12 click do	(UV_pos_Mover 0.16 0.9	)
	on mButton_13 click do	(UV_pos_Mover 0.27 0.9	)
	on mButton_14 click do	(UV_pos_Mover 0.38 0.9	)
	on mButton_15 click do	(UV_pos_Mover 0.48 0.9	)
	on mButton_16 click do	(UV_pos_Mover 0.59 0.9	)
	on mButton_17 click do	(UV_pos_Mover 0.69 0.9	)
	on mButton_18 click do	(UV_pos_Mover 0.79 0.9	)
	on mButton_19 click do	(UV_pos_Mover 0.89 0.9	)
	on mButton_20 click do	(UV_pos_Mover 0.96 0.9	)

	
	)

createdialog ColorToUVPos 420 70 style:#(#style_toolwindow, #style_sysmenu) 
