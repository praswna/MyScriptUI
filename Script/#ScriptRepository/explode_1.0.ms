/*---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
I modified it by referring to Hannes Delbeke's "Explode Baker".



---------------------------------------------------------------------------------
---------------------------------------------------------------------------------*/
try (destroydialog explodeRollout) catch()

rollout explodeRollout "Explode Baker" width:130 
(
	label lbl1 "Explode Script 3ds Max hannesdelbeke.com" pos:[5,5] width:130 height:26 enabled:false
	spinner spn1 "explode "  range:[1,1000,1]
	
	local combinedLP
	local LPMeshes = #()--TODO split into high poly and low poly array
	local centerAll = [0,0,0]
	local hasStartValue	= false
	local startPosArray = #()
	local HPMeshes= #()
	local linkedLPMeshes= #() -- can contain duplicates of the same LP mesh 
	local linkedHPoffset= #()

	
	fn getCenter=
	(		
		counter = 0
		for o in  objects do
		(
			append LPMeshes o
			--append centers o.pos
			centerAll += o.center --not pos since this can give wrong looking center
			counter += 1
		)
	
	
		
		centerAll /= counter --objects.center  
		print "center"
		print centerAll
	)
	fn getStartPos=
	(		
		--for obj in LPMeshes do (	
		for i = 1 to LPMeshes.count do	
		(
			append startPosArray LPMeshes[i].pos			
		)
	)
	
	fn explode=
	(	
		unhide LPMeshes
		for i = 1 to LPMeshes.count do
		(		
			--pivot offset is needed since if pivot isnt in center explode looks wrong
			pivotOffset = LPMeshes[i].pos-LPMeshes[i].center
		--	move LPMeshes[i] (-pivotOffset)			
		--	move LPMeshes[i] (-centerAll)
			explodeOffset = spn1.value				
			LPMeshes[i].pos = (startPosArray[i] - pivotOffset - centerAll) *explodeOffset-- amount of offset from center
			move LPMeshes[i]centerAll			
			move LPMeshes[i] (pivotOffset)
		)
	)
	
	fn explodeHP=
	(
		for i = 1 to HPMeshes.count do
		(
			--get linked lowpoly	
			linkedLPindex =  linkedLPMeshes[i]
			if linkedLPindex>0 do ( --check if not 0 - means no linked mesh found				
				HPMeshes[i].pos = LPMeshes[linkedLPindex].pos - linkedHPoffset[i]
			)			
		)
	)
	
	
	
	fn linkHP=
	(	
		for hp in HPMeshes do
		(
			HPname = trimright hp.name txt_suffixHP.text
			matchfound = false
			for  i = 1 to LPMeshes.count   do
			(
				--trimright hp.name txt_suffixHP		
				if matchPattern  LPMeshes[i].name pattern:(HPname+"*")ignoreCase:false do
				(
					--match found
					
					--add to
					
					--HPMeshes= #()
					append linkedLPMeshes i
					append linkedHPoffset (LPMeshes[i].pos - hp.pos )
					
					matchfound = true
					exit -- exit the for loop, match found
				)
			)
			
			--if no match found put 0 in the array
			if matchfound == false do
			(
				append linkedLPMeshes 0
				append linkedHPoffset [0,0,0]
			)
		)			
	)
	
	fn prepBakeLP=
	(
		if (combinedLP != undefined ) do 
		(
			delete combinedLP
		)
		
		--merge
		combinedLP = Box lengthsegs:1 widthsegs:1 heightsegs:1 length:10 width:10 height:10 mapcoords:on pos:[0,0,0] isSelected:on
		combinedLP.name = "combinedLP"
		/*
		modPanel.addModToSelection (Edit_Poly ()) ui:on
		deleteModifier $ 1
		maxOps.CollapseNodeTo $ 1 off*/

		macros.run "Modifier Stack" "Convert_to_Poly"		
		$.EditablePoly.SetSelection #Face #{1..6}
		$.EditablePoly.delete #Face
		
		maxOps.cloneNodes LPMeshes cloneType:#copy newNodes:&clonedLPMeshes #nodialog
		
		for i = 1 to clonedLPMeshes.count do
	    (
				polyop.attach combinedLP clonedLPMeshes[i]
	    )
		hide LPMeshes
		
		AddPModObjects  #(combinedLP) true true objList:HPMeshes
		
		--add projection
		--addModifier $ Projection() 
	--	modPanel.addModToSelection (Projection ()) ui:on
	)
	
	on spn1 changed a do
	(
		if hasStartValue==false then(
			getCenter()
			getStartPos()
			linkHP()
			hasStartValue = true
		)
		else
		(
			
		)
		
		undo "explode" on  --register undo
		(
			explode()
			explodeHP()
		)
	)
	on theButton pressed do
	(
		
		
		if hasStartValue==false then(
			getCenter()
			getStartPos()
			linkHP()
			hasStartValue = true
		)
		
		-- get start values		
		-- if start values then do stuff
		undo "explode" on  --register undo
		(
			prepBakeLP()
		)
	)
on close_btn pressed do 
(
	spn1.value = 1.0
	
	if hasStartValue==false then(
			getCenter()
			getStartPos()
			linkHP()
			hasStartValue = true
		)
		else
		(
			
		)
		
		undo "explode" on  --register undo
		(
			explode()
			explodeHP()
		)
		
	try (cui.unregisterDialogBar explodeRollout) catch()
	try (destroydialog explodeRollout) catch()
)

on explodeRollout close do 
(
	spn1.value = 1.0
	
	if hasStartValue==false then(
			getCenter()
			getStartPos()
			linkHP()
			hasStartValue = true
		)
		else
		(
			
		)
		
		undo "explode" on  --register undo
		(
			explode()
			explodeHP()
		)
		
	try (cui.unregisterDialogBar explodeRollout) catch()
	try (destroydialog explodeRollout) catch()
)

)

if ($combinedLP!= undefined) do
(
	delete $combinedLP
)


createDialog explodeRollout

-- objects center doesnt work with offset pivot points
