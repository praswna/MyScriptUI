	global id_changer
	global id_changer_selectedFacesChanged
	con = dotNetClass "system.windows.Forms.Control"
	try (destroydialog id_changer) catch()  
	rollout id_changer "id_changer 1.5" width:162 height:240
	(
		label currentIDlabel "Selected ID:" pos:[2,3]
		label currentID "-" pos:[68,3]
		label select "select ID" pos:[117,3]
		label countIDlabel "#:" pos:[2,83]
		label countID "" pos:[15,83] align:#left
		label st "set ID" pos:[131,83]

		checkbutton b1 "1" pos:[0,20] width:20 height:20 highlightColor:(color 230 50 50)
		checkbutton b2 "2" pos:[20,20] width:20 height:20 highlightColor: (color 200 200 0) 
		checkbutton b3 "3" pos:[40,20] width:20 height:20 highlightColor: (color 120 200 60)
		checkbutton b4 "4" pos:[60,20] width:20 height:20 highlightColor: (color 90 150 230)
		checkbutton b5 "5" pos:[80,20] width:20 height:20 highlightColor: (color 240 150 190)
		checkbutton b6 "6" pos:[100,20] width:20 height:20 highlightColor:(color 145 0 224) 
		checkbutton b7 "7" pos:[120,20] width:20 height:20 highlightColor:(color 224 0 224) 
		checkbutton b8 "8" pos:[140,20] width:20 height:20 highlightColor:(color 224 224 224)

		checkbutton b9 "9" pos:[0,40] width:20 height:20 highlightColor:    (color 0 255 0) 
		checkbutton b10 "10" pos:[20,40] width:20 height:20 highlightColor: (color 124 45 0) 
		checkbutton b11 "11" pos:[40,40] width:20 height:20 highlightColor: (color 124 124 0)
		checkbutton b12 "12" pos:[60,40] width:20 height:20 highlightColor: (color 145 124 0)
		checkbutton b13 "13" pos:[80,40] width:20 height:20 highlightColor: (color 0 145 124)
		checkbutton b14 "14" pos:[100,40] width:20 height:20 highlightColor:(color 145 0 124) 
		checkbutton b15 "15" pos:[120,40] width:20 height:20 highlightColor:(color 124 0 124)
		checkbutton b16 "16" pos:[140,40] width:20 height:20 highlightColor:(color 0 0 0) 

		checkbutton m1 "1" pos:[0,100] width:20 height:20 highlightColor:  (color 230 50 50) 
		checkbutton m2 "2" pos:[20,100] width:20 height:20 highlightColor: (color 200 200 0) 
		checkbutton m3 "3" pos:[40,100] width:20 height:20 highlightColor: (color 120 200 60)
		checkbutton m4 "4" pos:[60,100] width:20 height:20 highlightColor: (color 90 150 230)
		checkbutton m5 "5" pos:[80,100] width:20 height:20 highlightColor: (color 240 150 190)
		checkbutton m6 "6" pos:[100,100] width:20 height:20 highlightColor:(color 145 0 224) 
		checkbutton m7 "7" pos:[120,100] width:20 height:20 highlightColor:(color 224 0 224) 
		checkbutton m8 "8" pos:[140,100] width:20 height:20 highlightColor:(color 224 224 224)

		checkbutton m9 "9" pos:[0,120] width:20 height:20 highlightColor:    (color 0 255 0) 
		checkbutton m10 "10" pos:[20,120] width:20 height:20 highlightColor: (color 124 45 0) 
		checkbutton m11 "11" pos:[40,120] width:20 height:20 highlightColor: (color 124 124 0)
		checkbutton m12 "12" pos:[60,120] width:20 height:20 highlightColor: (color 145 124 0)
		checkbutton m13 "13" pos:[80,120] width:20 height:20 highlightColor: (color 0 145 124)
		checkbutton m14 "14" pos:[100,120] width:20 height:20 highlightColor:(color 145 0 124)
		checkbutton m15 "15" pos:[120,120] width:20 height:20 highlightColor:(color 124 0 124)
		checkbutton m16 "16" pos:[140,120] width:20 height:20 highlightColor:(color 0 0 0) 

		group"utill"(
		button clear_Vcol "clear Vcol" across:2
		button off_state_btn "off state" 
		button mat_null "mat null" across:2
			)

		fn off_state = 
		(
		b1.state = false
		b2.state = false
		b3.state = false
		b4.state = false
		b5.state = false
		b6.state = false
		b7.state = false
		b8.state = false
		b9.state = false
		b10.state = false
		b11.state = false
		b12.state = false
		b13.state = false
		b14.state = false
		b15.state = false
		b16.state = false

		m1.state = false
		m2.state = false
		m3.state = false
		m4.state = false
		m5.state = false
		m6.state = false
		m7.state = false
		m8.state = false
		m9.state = false
		m10.state = false
		m11.state = false
		m12.state = false
		m13.state = false
		m14.state = false
		m15.state = false
		m16.state = false
		)
		on mat_null pressed do ($.material = null )
		on off_state_btn pressed do	(	off_state()	)
		on clear_Vcol pressed do
		(
			if($!=undefined) do	subobjectLevel = 0
			
			channelInfo.ClearChannel $ 0
			convertToPoly $
			$.showVertexColors = false
			max select none
		)

		fn clearCounters =
		(
			currentID.text = ""
			countID.text = ""
		)
		
		fn updateSelectedID_ePoly = 
		(
			sel=polyop.getFaceSelection $ as array
			
			--update count
			countID.text = sel.count as string
			
			--some faces must be selected
			if( sel.count<1) then
			(
				clearCounters()
				return false
			)

			--get first selected face setMaterialID
			matID = polyop.getFaceMatID $ sel[1]

			allSame = true
			for i = 1 to sel.count do 
			(
				if( polyop.getFaceMatID $ sel[i] != matID) then
				(
					allSame=false
					exit
				)
			)
			if(allSame) then currentID.text = matID as string else currentID.text = "--"
		)

		fn updateSelectedID_polyMesh =
		(
			sel = $.modifiers[#Edit_Poly].GetSelection #face
			countID.text = sel.numberSet as string
			
			currentID.text = "--"
			possibleID = 0
			sel=$.modifiers[#Edit_Poly].GetSelection #face

			for i = 1 to sel.count do
			(
				if (sel[i] == true AND possibleID == 0) do possibleID = (polyOp.getFaceMatID $ i)
				
				if (sel[i] == true AND (polyOp.getFaceMatID $ i) != possibleID) do return false
			)
			currentID.text = possibleID as string
		)
		
		fn updateSelectedID callback id =
		(
			--one ePoly must be selected
			if( selection.count!=1 OR subobjectLevel!=4 ) then 
			(
				clearCounters()
				return false
			)

			if( (classof $) == Editable_Poly ) do updateSelectedID_ePoly()
			
			if( (classof $) == PolyMeshObject ) do updateSelectedID_polyMesh()
		)
		
		fn removeFacesWithSpecificIDfromArray arr findId useBitArray:false =
		(
			for faceId = arr.count to 1 by -1 do
			(
				if (useBitArray == true) then
				(
					if (polyOp.getFaceMatID $ faceId == findId) do arr[faceId] = false
				)
				else
				(
					if (polyOp.getFaceMatID $ arr[faceId] == findId) do deleteItem arr faceId
				)
			)
		)
		
		fn selectID_ePoly id =
		(
			-- deselection
			if (con.modifierKeys == con.modifierKeys.Alt) then
			(
				sel = polyop.getFaceSelection $ as array
				removeFacesWithSpecificIDfromArray sel id
				polyop.setFaceSelection $ sel
			)
			else -- select new or add (with ctrl)
			(
				clearSelectionBool = (con.modifierKeys != con.modifierKeys.Control)
				$.EditablePoly.selectByMaterial id clearCurrentSelection:clearSelectionBool
			)
		)

		fn selectID_polyMesh id =
		(
			if (con.modifierKeys == con.modifierKeys.Alt) then
			(
				sel = $.modifiers[#Edit_Poly].GetSelection #Face --bitArray
				removeFacesWithSpecificIDfromArray sel id useBitArray:true
				$.modifiers[#Edit_Poly].SetSelection #Face sel
			)
			else -- select new or add to selection
			(
				if (con.modifierKeys != con.modifierKeys.Control) then
				(
					$.modifiers[#Edit_Poly].SetSelection #Face #{}
				)
				$.modifiers[#Edit_Poly].selectByMaterialID = id-1
				$.modifiers[#Edit_Poly].checkbuttonOp #SelectByMaterial
			)
		)
		
		fn selectID id =
		(
			if (ClassOf($) == Editable_Poly) then
			(
				if (subobjectLevel != 4) then subobjectLevel = 4
				selectID_ePoly id
			)
			
			if( ClassOf($) == PolyMeshObject) then
			(
				if (subobjectLevel != 4) then subobjectLevel = 4
				selectID_polyMesh id
			)
			redrawViews()
		)

		fn setID_ePoly id =
		(
			$.EditablePoly.setMaterialIndex id 1

			if( (polyop.getFaceSelection $ as array).count >= 1) do
			(
				currentID.text = id as string
			)
		)
		
		fn setID_polyMesh id =
		(
			$.modifiers[#Edit_Poly].SetOperation #SetMaterial
			$.modifiers[#Edit_Poly].materialIDToSet = id-1
			$.modifiers[#Edit_Poly].Commit ()	
			
			if( ($.modifiers[#Edit_Poly].GetSelection #face).count >= 1) do
			(
				currentID.text = id as string
			)
		)		
		
		fn setID id =
		(
			if (ClassOf($) == Editable_Poly) then
			(
				if (subobjectLevel != 4) then subobjectLevel = 4
				setID_ePoly id
			)
			if (ClassOf($) == PolyMeshObject) then
			(
				if (subobjectLevel != 4) then subobjectLevel = 4
				setID_polyMesh id
			)
			
			$.showVertexColors = true
			$.vertexColorsShaded = true
						
			setBycol = case id of 
			(
			1 : color 230 50 50
			2 : color 200 200 0
			3 : color 120 200 60
			4 : color 90 150 230
			5 : color 240 150 190
			6 : color 145 0 224
			7 : color 224 0 224
			8 : color 224 224 224
			9 : color 0 255 0
			10 : color 124 045 0
			11 : color 124 124 0
			12 : color 145 124 0
			13 : color 0 145 124
			14: color 145 0 124
			15 : color 124 0 124
			16 : color 0 0 0
			)
			
			$.baseobject.EditablePoly.SetFaceColor (setBycol) #VertexColor
		)

		on b1 changed state do ( selectID(1) )
		on b2 changed state do ( selectID(2) )
		on b3 changed state do ( selectID(3) )
		on b4 changed state do ( selectID(4) )
		on b5 changed state do ( selectID(5) )
		on b6 changed state do ( selectID(6) )
		on b7 changed state do ( selectID(7) )
		on b8 changed state do ( selectID(8) )
		on b9 changed state do ( selectID(9) )
		on b10 changed state do ( selectID(10) )
		on b11 changed state do ( selectID(11) )
		on b12 changed state do ( selectID(12) )
		on b13 changed state do ( selectID(13) )
		on b14 changed state do ( selectID(14) )
		on b15 changed state do ( selectID(15) )
		on b16 changed state do ( selectID(16) )
		on b17 changed state do ( selectID(17) )
		on b18 changed state do ( selectID(18) )
		on b19 changed state do ( selectID(19) )
		on b20 changed state do ( selectID(20) )
		on b21 changed state do ( selectID(21) )
		on b22 changed state do ( selectID(22) )
		on b23 changed state do ( selectID(23) )
		on b24 changed state do ( selectID(24) )
		on m1 changed state do ( setID(1) )
		on m2 changed state do ( setID(2) )
		on m3 changed state do ( setID(3) )
		on m4 changed state do ( setID(4) )
		on m5 changed state do ( setID(5) )
		on m6 changed state do ( setID(6) )
		on m7 changed state do ( setID(7) )
		on m8 changed state do ( setID(8) )
		on m9 changed state do ( setID(9) )
		on m10 changed state do ( setID(10) )
		on m11 changed state do ( setID(11) )
		on m12 changed state do ( setID(12) )
		on m13 changed state do ( setID(13) )
		on m14 changed state do ( setID(14) )
		on m15 changed state do ( setID(15) )
		on m16 changed state do ( setID(16) )
		on m17 changed state do ( setID(17) )
		on m18 changed state do ( setID(18) )
		on m19 changed state do ( setID(19) )
		on m20 changed state do ( setID(20) )
		on m21 changed state do ( setID(21) )
		on m22 changed state do ( setID(22) )
		on m23 changed state do ( setID(23) )
		on m24 changed state do ( setID(24) )

		on id_changer close do
		(
			id_changer_selectedFacesChanged = undefined
			gc()
		)
	)
	CreateDialog id_changer
	id_changer_selectedFacesChanged = NodeEventCallback mouseUp:true subobjectSelectionChanged:id_changer.updateSelectedID

