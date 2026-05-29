try(destroyDialog UnitSetup_Text)catch()
	
rollout UnitSetup_Text "UnitSetup_Text" width:162 height:300
(
	
	label 'unit' "Unit Setup : -" pos:[5,15] width:152 height:17 align:#left
	Group "Propeties" 
	(
	button 'unit_chk' "Unit_chk" across:2
	button 'unit_setup' "Unit Setup" 
	)
	
	fn unit_che_fn =
	(
	real_World_Scale = rootScene[#Populate].Populate.controller.realWorldScale
	internal_Scale = rootScene[#Populate].Populate.controller.internalScale
	SeatMax_TalkDist = rootScene[#Populate].Populate.controller.SeatMaxTalkDist

	
	if internal_Scale == 1 then unit.text = "Unit Setup : cm"
		else if internal_Scale == 10 then unit.text = "Unit Setup : mm"
		else if internal_Scale == 0.01 then unit.text = "Unit Setup : m"
		else unit.text = "Unit Setup : inch, feet, miles"
	)
	
	on UnitSetup_Text open do
	(
			
	real_World_Scale = rootScene[#Populate].Populate.controller.realWorldScale
	internal_Scale = rootScene[#Populate].Populate.controller.internalScale
	SeatMax_TalkDist = rootScene[#Populate].Populate.controller.SeatMaxTalkDist
	
	-- 	if SeatMax_TalkDist == 300 then unit.text = "Unit Setup : cm"
	-- 		else if SeatMax_TalkDist == 3000 then unit.text = "Unit Setup : mm"
	-- 		else if SeatMax_TalkDist == 3 then unit.text = "Unit Setup : m"
	
	if internal_Scale == 1 then unit.text = "Unit Setup : cm"
		else if internal_Scale == 10 then unit.text = "Unit Setup : mm"
		else if internal_Scale == 0.01 then unit.text = "Unit Setup : m"
		else unit.text = "Unit Setup : inch, feet, miles"
		
	)
	
	on unit_chk pressed do
	(
	real_World_Scale = rootScene[#Populate].Populate.controller.realWorldScale
	internal_Scale = rootScene[#Populate].Populate.controller.internalScale
	SeatMax_TalkDist = rootScene[#Populate].Populate.controller.SeatMaxTalkDist
	
	-- 	if SeatMax_TalkDist == 300 then unit.text = "Unit Setup : cm"
	-- 		else if SeatMax_TalkDist == 3000 then unit.text = "Unit Setup : mm"
	-- 		else if SeatMax_TalkDist == 3 then unit.text = "Unit Setup : m"
	
	if internal_Scale == 1 then unit.text = "Unit Setup : cm"
		else if internal_Scale == 10 then unit.text = "Unit Setup : mm"
		else if internal_Scale == 0.01 then unit.text = "Unit Setup : m"
		else unit.text = "Unit Setup : inch, feet, miles"
	
		
	)

	on unit_setup pressed do
	(
		max unitsetup
	)
)
CreateDialog UnitSetup_Text