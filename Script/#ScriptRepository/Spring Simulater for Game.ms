
macroScript SpringSimulator
category:"0_SpringSimulator"
buttontext:"SpringSimulator"
toolTip:"SpringSimulator"
(
try(closeRolloutFloater m_springNewFloater)catch()
	
global m_springNewFloater, m_rolloutSpring, m_rolloutAbout	

rollout m_rolloutSpring "SpringSimulator for Game Ver 1.6"						
(
	global m_initialPoint = #()
	global m_springController = #()
	global m_intervalValue = 3		
	global m_keyCount = 2	
	global m_keyCountLoop = 1	
	global m_collectFirstBoneList = #()	
	global m_collectOnlySpringControllerObject = #()	
	global m_selectedFirstBoneName

	button btnReflesh "REFLESH" width:150
	button btnPlayAnimation "Play Animation" across:2 width:100
	button btnStopAnimation "Stop Animation" width:100
	button btnShowGeometry "ShowGeometry" across:2 width:100
	button btnHideGeometry "HideGeometry" width:100	

	group "Target Bone KeyHelper : Once Animation"
	(
		button btnResetKey "RESET" across:3 width:60
		label lblkeyCount "KeyOffset : 2" width:80
		button btnMakeKey "MakeKey" width:60
		slider slKeyRange "" ticks:2 range:[2,20,2] type:#integer		
	)	

	group "Target Bone KeyHelper : Loop Animation"
	(
		button btnResetKeyLoop "RESET" across:3 width:60
		label lblkeyCountLoop "KeyOffset : 1" width:80
		button btnMakeKeyLoop "MakeKey" width:60
		slider slKeyRangeLoop "" ticks:2 range:[2,20,2] type:#integer		
	)	

	group "Select Target Bone"
	(
		button btnApplySpringController "Apply Spring Controller" width:230 
	)

	group "Select FirstBone in the list"
	(
		button btnResetSpringController "RESET" width:230 
		listbox listFirstBoneList "" width:230 height:8 selection:0
	)

	group "Adjust Spring Weight" 
	(
		button btnLight "Light" across:3 enabled:false width:65 height:16
		button btnDefault "Default" enabled:false width:65 height:16
		button btnHeavy "Heavy" enabled:false width:65 height:16
		label lblSpringWeight "WeightValue"		
	)
	
	group "Base Spring Controller"
	(
		listbox listSpringController "" width:230 height:1
		button btnSpringOn "SpringOn" width:80 height:16 across:2 enabled:false
		button btnSpringOff "SpringOff" width:80 height:16 enabled:false		
	)	

	group "Biped Figure Mode"
	(
		checkbox chkEnableBipedinPlaceMode "Go to Biped Figure Mode" width:220 height:16	
	)

	group "Modify Spring Controller's Weight"
	(
		spinner spSpringControl "" range:[0,100,100] enabled:false
		slider slSpringControl "X,Y,Z_Effect : " range:[0,100,100]  offset:[0,-18]	type:#integer enabled:false
		label lblDisplayRearrangementMessage "If Weight is changed,Click Rearrangement Button"
		button btnRearrangementSpringProperty "Rearrangement Spring Attribute" width:230
	)		

	group "Select interval Between Keys and Bake !!" 
	(
		radiobuttons rbNaming "" enabled:true labels:#("1", "2", "3", "4", "5") default:3 columns:5
		label lblDisplayKeyinterval "interval is 3" 
		button btnApplySimulationToOriginalBone "BAKE!!" width:220 height:16			
	)

	fn ApplyKeyTo selected slidertime =
	(
		addNewKey selected.pos.controller slidertime
		addNewKey selected.rotation.controller slidertime
		addNewKey selected.scale.controller slidertime
	)
	
	fn DeleteKeyTo selected  =
	(	
		deleteKeys selected.pos.controller
		deleteKeys selected.rotation.controller
		deleteKeys selected.scale.controller 
	)

	fn DeleteUnNeeded selected = 
	(
		clearSelection()		
		tempselect = #()
		select (execute ("$" + selected.name + "...IK*"))	
		join tempselect selection
		select (execute ("$" + selected.name + "...Point*"))
		join tempselect selection
		select (execute ("$" + selected.name + "...Ctrl*"))
		join tempselect selection
		delete tempselect
		tempselect = #()			
		clearSelection()	
	)

	fn InitProperty selected = 
	(
		select (getnodebyname(selected))	
		$.wirecolor = Green
		$.Box = on
		$.size = 5
		$.constantscreensize = on	
	)

	fn SetSpringControllerEffect selected effectValue =
	(
		selected.pos.controller.x_effect = effectValue
		selected.pos.controller.y_effect = effectValue
		selected.pos.controller.z_effect = effectValue	
	)	
	
	fn InitArray = 
	(
		m_collectFirstBoneList = #()	
		m_collectOnlySpringControllerObject = #()			
		listSpringController.items = #()	
	)

	fn InitArrayForReset = 
	(
		m_collectOnlySpringControllerObject = #()		
		listSpringController.items = #()
	)

	fn InitValue =
	(
		m_intervalValue = 3		
		m_keyCount = 2	
		slKeyRange.value = m_keyCount
		lblkeyCount.text = "KeyOffset : 2" 
		m_keyCountLoop = 1
		slKeyRangeLoop.value = m_keyCountLoop
		lblkeyCountLoop.text = "KeyOffset : 1" 
	)
	
	fn InitWidget = 
	(
		slSpringControl.controller = undefined
		spSpringControl.controller = undefined
		spSpringControl.setKeyBrackets = false	
		spSpringControl.enabled = false
		slSpringControl.enabled = false
		btnRearrangementSpringProperty.enabled = false
		btnResetSpringController.enabled = false
		btnSpringOn.enabled = false
		btnSpringOff.enabled = false		
		btnLight.enabled = false
		btnDefault.enabled = false
		btnHeavy.enabled = false			
		rbNaming.enabled = false
		btnApplySimulationToOriginalBone.enabled = false

		InitValue()
	)
	
	fn FirstBoneList = 
	(
		clearSelection()
		m_collectFirstBoneList = #()
		select $*_FirstBone

		for i = 1 to selection.count do
			append m_collectFirstBoneList selection[i].name		
	)

	fn CheckBipedFigureMode =
	(
		bipedAll = for o in objects where classOf o == Biped_Object collect o

		if bipedAll.count != 0 then
		(
			select bipedAll[1]	
			chkEnableBipedinPlaceMode.enabled = true
		)
		else
			chkEnableBipedinPlaceMode.enabled = false
	)
	
	fn InitTool = 
	(
		InitArray()
		InitWidget()
		FirstBoneList()
		listFirstBoneList.items = m_collectFirstBoneList		
		clearSelection()
		
		CheckBipedFigureMode()
	)

	fn ToolPlayAnimation = 
	(
		playAnimation()
	)

	fn ToolStopAnimation = 
	(
		stopAnimation()
		slidertime = animationRange.start
	)

	on m_rolloutSpring open do
	(
		InitTool()
	)	
	
	on btnReflesh pressed do
	(
		listFirstBoneList.selection = 0
		InitTool()
	)

	on btnShowGeometry pressed do
	(
		hideByCategory.geometry = false
	)
	
	on btnHideGeometry pressed do
	(
		hideByCategory.geometry = true
	)	

	on btnApplySpringController pressed do
	(
		if selection.count == 1 and classOf $ == BoneGeometry then
		(	
			if findString $.name "_FirstBone" == undefined then
			(
				if isAnimPlaying() == false then
				(
					selectInitialBone = $	
					
					if ($.pos.controller.keys.count > 0) then
					(
						select selectInitialBone
						
						targetBonekeyList = #()
						
						for i = 1 to $.pos.controller.keys.count do
							append targetBonekeyList $.pos.controller.keys[i].time 						
						
						animButtonState = true
						
						slidertime = animationRange.start

						selected = $
						$.name = $.name + "_FirstBone"
						clearSelection()
						select (execute ("$" + selected.name + "...*"))		
						
						objs = selection as array
						
						collectPointA = #()
						collectPointB = #()
						collectIKA = #()

						for i = 1 to objs.count do
						(
							Point transform:(matrix3 [1,0,0] [0,0,1] [0,-1,0] [0,0,0]) isSelected:on
							$.name = uniquename "CtrlSpring"
							Append collectPointA $
							InitProperty $.name
							$.transform = objs[i].transform
						)

						for i = 1 to objs.count do
						(
							Point transform:(matrix3 [1,0,0] [0,0,1] [0,-1,0] [0,0,0]) isSelected:on
							Append collectPointB $
							InitProperty $.name
							$.transform = objs[i].transform
						)

						delete collectPointA[1]
						deleteitem collectPointA 1
						delete collectPointA[1]
						deleteitem collectPointA 1
						delete collectPointB[1]
						deleteitem collectPointB 1
						delete collectPointB[1]
						deleteitem collectPointB 1

						for i = 1 to objs.count do
						(
							if objs[i].children != 0 then
							(
								IKSys.ikChain objs[i+1] objs[i+2] "IKHISolver"
								append collectIKA $
							)
							else exit()
						)
					
						for i = 1 to collectIKA.count do
							collectIKA[i].transform.controller.goalSize = 5

						for i = 1 to collectPointB.count do
							collectPointB[i].parent = objs[i]

						for i = 1 to collectPointA.count do
							collectPointA[i].parent = collectPointB[i]

						for i = 1 to collectPointA.count do
							collectIKA[i].parent = collectPointA[i]			

						for i = 1 to collectPointA.count do
						(
							select collectPointA[i]
							$.pos.controller = SpringPositionController ()
							$.pos.controller.setmass 300
							$.pos.controller.setTension 1 2
							$.pos.controller.setDampening 1 0.5
							$.pos.controller.steps = 1

							SetSpringControllerEffect collectPointA[i] 100
							$.pos.controller.setdrag i			
						)
						
						animButtonState = true

						for j = 1 to targetBonekeyList.count do at time targetBonekeyList[j]
						(
							slidertime = targetBonekeyList[j]
							
							for i = 1 to collectPointA.count do
							(
								SetSpringControllerEffect collectPointA[i] 100
								collectPointA[i].pos.controller.setdrag i
							)
						)						
						
						slidertime = animationRange.end
						
						for i = 1 to collectPointA.count do
						(
							SetSpringControllerEffect collectPointA[i] 0
							collectPointA[i].pos.controller.setdrag i
						)
					
						slidertime = animationRange.start

						select objs[1]		
						FirstBoneList()
						listFirstBoneList.items = m_collectFirstBoneList		
					)		
					else
						messageBox "Please MakeKey in the target bone first"
				)
				else
					messageBox "Please Stop Animation First !!"	
			)
			else
				messageBox "May be already have spring controller settings !!, Choose others. "
		)
		else
			messageBox "Please Select First Bone!!"
	)
	
	on btnResetSpringController pressed do
	(
		if listFirstBoneList.selected != undefined then
		(	
			if (getnodebyname listFirstBoneList.selected != NULL) do
			(
				clearSelection()
				select (getnodebyname listFirstBoneList.selected)
				slidertime = animationRange.start
				select $
				selected = $		
				DeleteUnNeeded selected
				
				arrayIndex = findItem m_collectFirstBoneList selected.name
				deleteItem m_collectFirstBoneList arrayIndex
				listFirstBoneList.items = m_collectFirstBoneList
					
				select (getnodebyname selected.name)	
				$.name=(substring $.name 1 ($.name.count-10))
					
				InitArrayForReset()
				InitWidget()	
			)
		)
		else 
			messageBox "Please Select First Bone in the First Bone List"	
	)	
	
	on slKeyRange changed val do
	(
		result = mod val 2
		
		if (result != 0) do
			val += 1
		
		m_keyCount = val
		
		lblkeyCount.text =  "KeyOffset : " + m_keyCount as string
	)

	on slKeyRangeLoop changed val do
	(
		result = mod val 2
		
		if (result == 0) do
		(
			if (val > 1) do
				val -= 1
		)
		
		m_keyCountLoop = val
		
		lblkeyCountLoop.text =  "KeyOffset : " + m_keyCountLoop as string
	)	

	fn ResetTargetKey =
	(
		if selection.count == 1 and classOf $ == BoneGeometry then
		(			
			if isAnimPlaying() == false then
			(			
				collectTempBones = #()
				selected = $
				select (execute ("$" + selected.name + "...*"))	

				collectTemp = #()
				join collectTemp selection

				for i = 1 to collectTemp.count do
				(
					if (classOf collectTemp[i] == BoneGeometry) do
						append collectTempBones collectTemp[i]
				)

				for i = 1 to collectTempBones.count do
				(
					for t = animationRange.start to animationRange.end by 1 do at time t
					(
						deleteKeys collectTempBones[i].pos.controller
						deleteKeys collectTempBones[i].rotation.controller
						deleteKeys collectTempBones[i].scale.controller 
					)
				)

				listFirstBoneList.selection = 0
				listSpringController.items = #()			
			)
			else
				messageBox "Please Stop Animation First !!"	
		)
		else 
			messageBox "Please Select Target Bone in the First Bone List or Select manually"	
	)
	
	on btnResetKey pressed do
	(
		ResetTargetKey()
	)

	on btnResetKeyLoop pressed do
	(
		ResetTargetKey()
	)	

	fn MakeHelperKeys keyCountValue =
	(
		animButtonState = true
		
		for t = animationRange.start to animationRange.end by 1 do at time t
			DeleteKeyTo $
		
		animate on

		keyOffset = ((animationRange.end - animationRange.start) / (keyCountValue + 1))

		collectKeyOffsets = #()

		for t = 1 to keyCountValue do
			Append collectKeyOffsets ((animationRange.start + (t * keyOffset)))

		for t = 1 to collectKeyOffsets.count do
		(
			sliderTime = collectKeyOffsets[t]
			ApplyKeyTo $ sliderTime
		) 		
		
		sliderTime = animationRange.start
		ApplyKeyTo $ sliderTime
		
		sliderTime = animationRange.end	
		ApplyKeyTo $ sliderTime

		listFirstBoneList.selection = 0
		listSpringController.items = #()
	)
	
	on btnMakeKey pressed do
	(
		if selection.count == 1 and classOf $ == BoneGeometry then
		(	
			if isAnimPlaying() == false then
				MakeHelperKeys m_keyCount
			else
				messageBox "Please Stop Animation First !!"			
		)
		else 
			messageBox "Please Select Target Bone in the First Bone List or Select targetBone manually"	
	)	

	on btnMakeKeyLoop pressed do
	(
		if selection.count == 1 and classOf $ == BoneGeometry then
		(	
			if isAnimPlaying() == false then
				MakeHelperKeys m_keyCountLoop
			else
				messageBox "Please Stop Animation First !!"			
		)
		else 
			messageBox "Please Select Target Bone in the First Bone List or Select targetBone manually"	
	)		

	fn SpringControl springStep =
	(
		m_collectOnlySpringControllerObject = #()

		if m_springController.count > 0 do
		(
			append m_collectOnlySpringControllerObject m_springController[1].name

			for i = 1 to m_springController.count do
				m_springController[i].pos.controller.steps = springStep
		)	

		max motion mode
		
		listSpringController.items = m_collectOnlySpringControllerObject
		
		slSpringControl.value = m_springController[1].pos.controller.x_effect		
			
		slSpringControl.controller = m_springController[1].pos.controller.x_effect.controller
		spSpringControl.controller = m_springController[1].pos.controller.x_effect.controller	
	)

	on btnSpringOn pressed do
	(
		if m_springController.count != 0 do
		(
			if isAnimPlaying() == false then
				SpringControl (1)	
			else
				messageBox "Please Stop Animation First !!"	
		)			
	)
	
	on btnSpringOff pressed do
	(
		if m_springController.count != 0 do
		(	
			if isAnimPlaying() == false then
				SpringControl (0)
			else
				messageBox "Please Stop Animation First !!"					
		)			
	)
	
	on listSpringController selected nameindex do
	(
		if (getnodebyname listSpringController.selected != NULL) then
		(
			stopAnimation()

			max motion mode
			select (getnodebyname listSpringController.selected)

			spSpringControl.enabled = true
			slSpringControl.enabled = true	
			btnRearrangementSpringProperty.enabled = true	
			spSpringControl.setKeyBrackets = true		

			slSpringControl.value = m_springController[1].pos.controller.x_effect		
				
			slSpringControl.controller = m_springController[1].pos.controller.x_effect.controller
			spSpringControl.controller = m_springController[1].pos.controller.x_effect.controller		
		)
		else
		(
			listFirstBoneList.items = #()
			listSpringController.items = #()
			InitArray()
			InitWidget()
		)
	)	
	
	on listFirstBoneList selected nameindex do
	(
		if listFirstBoneList.items.count != 0  then
		(
			if listFirstBoneList.selected != undefined then
			(
				if (getnodebyname listFirstBoneList.selected != NULL) then
				(
					ToolStopAnimation()

					select (getnodebyname listFirstBoneList.selected)
					
					selected = $
					m_selectedFirstBoneName = $.name
					clearSelection()
					select (execute ("$" + selected.name + "...ctrlspring*"))				

					m_springController = #()
					join m_springController selection

					m_collectOnlySpringControllerObject = #()

					if m_springController.count > 0 do
						append m_collectOnlySpringControllerObject m_springController[1].name	

					max motion mode

					listSpringController.items = m_collectOnlySpringControllerObject
					listSpringController.selection = 0
					
					select (getnodebyname listFirstBoneList.selected)
					
					btnSpringOn.enabled = true
					btnSpringOff.enabled = true		
					btnLight.enabled = true
					btnDefault.enabled = true
					btnHeavy.enabled = true	
					rbNaming.enabled = true
					btnApplySimulationToOriginalBone.enabled = true
					btnResetSpringController.enabled = true
					
					slSpringControl.controller = undefined
					spSpringControl.controller = undefined	
					spSpringControl.enabled = false
					slSpringControl.enabled = false	
					btnRearrangementSpringProperty.enabled = false		
					spSpringControl.setKeyBrackets = false			
				)	
				else
				(
					listFirstBoneList.items = #()
					InitArray()
					InitWidget()
				)			
			)
			else
			(
				InitArray()
				InitWidget()
			)				
		)
		else
		(
			messageBox "Please Select 1st Bone for Adjust Spring Weight!! or There is No FirstBone in your Scene!!"
			InitArray()
			InitWidget()
		)
	)
	
	on btnStopAnimation pressed do
	(
		ToolStopAnimation()
	)

	on btnPlayAnimation pressed do
	(
		ToolPlayAnimation()
	)
	
	fn SetSpringAttribute effectValue dragValue message = 
	(
		if isAnimPlaying() == false then
		(
			slidertime = animationRange.start
			
			for i = 1 to listSpringController.items.count do
			(
				select (getnodebyname (listSpringController.items[i]))
				seleced = $
				SetSpringControllerEffect seleced effectValue
				$.pos.controller.setdrag (i * dragValue)
			)
			
			animButtonState = true
			
			collectTimes = #()
			
			for i = 1 to $.pos.controller.x_effect.keys.count do
				append collectTimes $.pos.controller.x_effect.keys[i].time 			
			
			for j = 1 to collectTimes.count do at time collectTimes[j]
			(
				slidertime = collectTimes[j]

				for i = 1 to listSpringController.items.count do
				(
					select (getnodebyname (listSpringController.items[i]))
					seleced = $
					SetSpringControllerEffect seleced effectValue
					$.pos.controller.setdrag (i * dragValue)
				)
			)				

			slidertime = animationRange.end
			
			for i = 1 to listSpringController.items.count do
			(
				select (getnodebyname (listSpringController.items[i]))
				seleced = $
				SetSpringControllerEffect seleced 0
				$.pos.controller.setdrag (i * dragValue)
			)
			
			select (getnodebyname m_selectedFirstBoneName)
			
			slidertime = animationRange.start					

			lblSpringWeight.text =  message
			slSpringControl.value = m_springController[1].pos.controller.x_effect	
			spSpringControl.value = m_springController[1].pos.controller.x_effect
		)
		else
			messageBox "Please Stop Animation First !!"	
	)

	on btnLight pressed do
	(
		if listSpringController.items.count != 0 and  (getnodebyname (listSpringController.items[1])) != undefined then
			SetSpringAttribute 100 1.5 "Light"
		else
		(
			messageBox "Please Select 1st Bone for Adjust Spring Weight!!"
			InitArray()
			InitWidget()				
		)
	)
	
	on btnDefault pressed do
	(
		if listSpringController.items.count != 0 and (getnodebyname (listSpringController.items[1])) != undefined then
			SetSpringAttribute 100 1 "Default"
		else
		(
			messageBox "Please Select 1st Bone for Adjust Spring Weight!!"
			InitArray()
			InitWidget()				
		)		
	)

	on btnHeavy pressed do
	(
		if listSpringController.items.count != 0 and (getnodebyname (listSpringController.items[1])) != undefined then
			SetSpringAttribute 70 1 "Heavy"
		else
		(
			messageBox "Please Select 1st Bone for Adjust Spring Weight!!"
			InitArray()
			InitWidget()			
		)
	)
	
	on chkEnableBipedinPlaceMode changed State do
	(
		bipedAll = for o in objects where classOf o == Biped_Object collect o

		if bipedAll.count != 0 then
		(
			select bipedAll[1]	

			if chkEnableBipedinPlaceMode.state == true then
				$.controller.figureMode= true
			else
				$.controller.figureMode= false
		)
		else
			MessageBox "There is No Biped Objects in the Scenes!!"		
	)
	
	on slSpringControl changed val do
	(
		animButtonState = true
		
		if listSpringController.items.count != 0 and m_springController.count != 0 do
		(	
			if (getnodebyname listSpringController.selected != NULL) do
			(
				select (getnodebyname listSpringController.selected)
				
				for i = 1 to m_springController.count do
				(
					m_springController[i].pos.controller.x_effect = slSpringControl.value
					m_springController[i].pos.controller.y_effect = slSpringControl.value
					m_springController[i].pos.controller.z_effect = slSpringControl.value
				)
			)
		)
	)

	on btnRearrangementSpringProperty pressed do
	(
		animButtonState = true
		
		if listSpringController.items.count != 0 and m_springController.count != 0 do
		(	
			if (getnodebyname listSpringController.selected != NULL) do
			(
				select (getnodebyname listSpringController.selected)

				collectSpringKeys = #()
				collectSpringValues = #()

				for i = 1 to $.pos.controller.x_effect.keys.count do
					append collectSpringKeys $.pos.controller.x_effect.keys[i].time

				for i = 1 to collectSpringKeys.count do
				(
					slidertime = collectSpringKeys[i]
					append collectSpringValues $.pos.controller.x_effect
				)

				for i = 1 to m_springController.count do
				(
					for t = animationRange.start to animationRange.end by 1 do at time t
					(
						deleteKeys m_springController[i].pos.controller
						deleteKeys m_springController[i].rotation.controller
						deleteKeys m_springController[i].scale.controller 
					)
				)	

				for t = 1 to collectSpringKeys.count do
				(
					slidertime = collectSpringKeys[t]

					for i = 1 to m_springController.count do
					(
						m_springController[i].pos.controller.x_effect = collectSpringValues[t]
						m_springController[i].pos.controller.y_effect = collectSpringValues[t]
						m_springController[i].pos.controller.z_effect = collectSpringValues[t]
					)
				)
			)
		)
	)

	on rbNaming changed val do
	(
		nameType = val
		lblDisplayKeyinterval.text = "interval is " + (nameType as string)
		m_intervalValue = nameType
	)

	on btnApplySimulationToOriginalBone pressed do
	(
		if listFirstBoneList.selected != undefined then
		(
			if (getnodebyname listFirstBoneList.selected != NULL) do
			(
				select (getnodebyname listFirstBoneList.selected)
				
				$.name=(substring $.name 1 ($.name.count-10))
										
				collectSpringRelated = #()
				selectFirstBoneforSpring = #()
				
				append selectFirstBoneforSpring $

				select $
				selected = $
				clearSelection()
				select (execute ("$" + selected.name + "...*"))	
				
				collectBoneAndMesh = for o in selection where classOf o == BoneGeometry or classOf o == Editable_mesh collect o						

				join collectSpringRelated collectBoneAndMesh
				
				deleteitem collectSpringRelated 1
				
				collectSpringRelated.count
				
				transforms = #()
				frames = #()
				collectBones = #()

				for t = animationRange.start to animationRange.end by m_intervalValue do
				(
					for i = 1 to collectSpringRelated.count do
					(
						sliderTime  = t
						at time t
						append collectBones collectSpringRelated[i]
						append transforms collectSpringRelated[i].transform
						append frames t
					)
				)
				
				for i = 1 to collectSpringRelated.count do
				(
					sliderTime = animationRange.end
					at time sliderTime
					append collectBones collectSpringRelated[i]
					append transforms collectSpringRelated[i].transform
					append frames animationRange.end
				)	
				
				DeleteUnNeeded selectFirstBoneforSpring[1]		

				for i = 1 to collectBones.count do
				(
					animate on
					at time frames[i]
					collectBones[i].transform = transforms[i]
				)

				slidertime = animationRange.start
				clearSelection()

				select (execute ("$" + selectFirstBoneforSpring[1].name + "...*"))	
				tempselect = #()			

				clearSelection()
				select (execute ("$" + selectFirstBoneforSpring[1].name + "...TempEndBone*"))	

				try(delete $)catch()
				
				collectSpringRelated = #()
				FirstBoneList()
				listFirstBoneList.items = m_collectFirstBoneList		
				listSpringController.items = #()	
				
				if m_collectFirstBoneList.count == 0 do
				(
					InitArray()
					InitWidget()					
				)	
			)
		)
		else 
			messageBox "Please Select First Bone in the First Bone List"		
	)	
)

rollout m_rolloutAbout "Tutorial and About"
(
	group "About"
	(
		label lblVersion "Spring Simulator for Game Ver 1.6" 
		label lblName "by Ryong-il Kim"  
		hyperLink hypMailToMe "insaneoops@naver.com" color:blue hoverColor:white visitedColor:red address:"mailto:insaneoops@naver.com" align:#center
	)	

	group "Tutorial" 
	(
		hyperLink hypTutorial1 "SpringController OnceAnimation" color:blue hoverColor:white visitedColor:red address:"https://www.youtube.com/watch?v=skVP9AkuXHM"
		hyperLink hypTutorial2 "SpringController LoopAnimation" color:blue hoverColor:white visitedColor:red address:"https://www.youtube.com/watch?v=9mSMB1ycK2o"
		hyperLink hypTutorial3 "Run SpringController" color:blue hoverColor:white visitedColor:red address:"https://www.youtube.com/watch?v=zcsWQOLpWoA"
		hyperLink hypTutorial4 "Stand SpringController" color:blue hoverColor:white visitedColor:red address:"https://www.youtube.com/watch?v=zeh5sVMq9MA"
		hyperLink hypTutorial5 "AttackRange SpringController" color:blue hoverColor:white visitedColor:red address:"https://www.youtube.com/watch?v=TmsZDU_ieog"
		hyperLink hypTutorial6 "Character with cape" color:blue hoverColor:white visitedColor:red address:"https://www.youtube.com/watch?v=eorotrFehVk"
	)
)	

m_springNewFloater = newRolloutFloater "Spring Simulator" 270 925
addRollout m_rolloutSpring m_springNewFloater
addRollout m_rolloutAbout m_springNewFloater rolledUp:true
)