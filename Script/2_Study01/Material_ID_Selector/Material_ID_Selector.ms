try (destroydialog MaterialScript) catch()  
rollout MaterialScript "Material_Script" 
(
	Group "Sel Mat ID"(
	button 'Sel_1' "1" across:5
	button 'Sel_2' "2"
	button 'Sel_3' "3"
	button 'Sel_4' "4"
	button 'Sel_5' "5"
		)
	Group "Set Mat ID"(
	button 'Set_1' "1" across:5
	button 'Set_2' "2"
	button 'Set_3' "3"
	button 'Set_4' "4"
	button 'Set_5' "5"
		)
	Group "Set Mat"(
	button 'SetMatCol' "SetMatCol")


	fn SelByMat SelMatNum=
	(
		get_mod = modPanel.getCurrentObject() as string
		if get_mod == "Unwrap_UVW:Unwrap UVW"  then 
		( 
			$.modifiers[#unwrap_uvw].selectByMatID SelMatNum
		)
		if get_mod == "Editable Poly" then 
		(
					subObjectLevel = 4
			$.EditablePoly.selectByMaterial SelMatNum
		)
	)
	
	fn SetByMat SetMatNum= 
	(
		get_mod = modPanel.getCurrentObject() as string
		if get_mod == "Unwrap_UVW:Unwrap UVW"  then 
		( 
			$.modifiers[#unwrap_uvw].setSelectMatID SetMatNum
		)
		if get_mod == "Editable Poly" then 
		(
			subObjectLevel = 4
			polyOp.setFaceMatID $ (polyOp.getFaceSelection $) SetMatNum
		)
	)

	
	
	fn MatCol MatNum = 
	(
		subObjectLevel = 4
		$.EditablePoly.selectByMaterial MatNum
		faceCount = polyop.getFaceSelection $ as array
		if faceCount.count != 0 then 
		(
			case MatNum of 
			(
			1 : $.material = StandardMaterial name:"Mat_01" specularLevel:57 glossiness:22 Diffuse:(color 150 91 91)
			2 : $.material = StandardMaterial name:"Mat_02" specularLevel:57 glossiness:22 Diffuse:(color 91 116 150)
			3 : $.material = StandardMaterial name:"Mat_03" specularLevel:57 glossiness:22 Diffuse:(color 91 150 112)
			4 : $.material = StandardMaterial name:"Mat_04" specularLevel:57 glossiness:22 Diffuse:(color 142 150 91)
			5 : $.material = StandardMaterial name:"Mat_05" specularLevel:57 glossiness:22 Diffuse:(color 119 91 150)		
			)
		)
	)
	
	on SetMatCol pressed do
	(
	for i=1 to 5 do (MatCol i)
	)

	on Sel_1 pressed do (SelByMat 1)
	on Sel_2 pressed do (SelByMat 2)
	on Sel_3 pressed do (SelByMat 3)
	on Sel_4 pressed do (SelByMat 4)
	on Sel_5 pressed do (SelByMat 5)
	
	on Set_1 pressed do (SetByMat 1)
	on Set_2 pressed do (SetByMat 2)
	on Set_3 pressed do (SetByMat 3)
	on Set_4 pressed do (SetByMat 4)
	on Set_5 pressed do (SetByMat 5)
)

createDialog MaterialScript