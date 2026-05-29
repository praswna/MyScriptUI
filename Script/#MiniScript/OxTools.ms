
	
	

try (DestroyDialog OxTools) catch()

rollout OxTools "OxTools" --width:150 height:368
(
	
	group""(
	spinner 'Ox_pushAwayDistance' "pushAwayDistance"  range:[0,10,0.1] type: #float scale:0.1 fieldWidth: 30  align:#left
	checkbox Ox_SelectedOnly "SelectedOnly"  align:#left across:2
	checkbutton Ox_autoPushAway "Auto" align:#right 
		
		

-- 	spinner 'Ox_BrushStrength' "BrushStrength"  range:[0,10,1] type: #integer scale:1 fieldWidth: 30   align:#left
		
	)
	group""(
	button 'Ox_Plant_btn' "Plant" align:#left )

	
	group""(
	button 'Ox_Add_btn' "Quick Hair" align:#left across:2
	button 'Ox_Set_btn' "Set" align:#left 
	)
	
	group"Brush"(
	button 'Ox_select_btn' "Select" align:#left across:2
	button 'Ox_move_btn' "Move" align:#left 
	button 'Ox_cut_btn' "Cut" align:#left across:2
	button 'Ox_grow_btn' "Grow" align:#left 
	)



	
	group""(
	button 'Ox_Edit_Guides_btn' "EditGuide" align:#left
	button 'Ox_Change_Width_btn' "ChangeWidth"   align:#left
	button 'Ox_Mesh_From_Strands_btn' "MeshFromStrandsl"	align:#left
	button 'Ox_Strand_Detail_btn' "Detail"	align:#left
	button 'Ox_Strand_Length_btn' "Length"	align:#left
	
	
	) 

	
	group""(
	button 'Ox_Surface_Comb_btn' "SurfaceComb" align:#left	
	button 'Ox_Strand_Curling_btn' "Curling" align:#left
	button 'Ox_Strand_Frizz_btn' "Frizz"    align:#left
	)
	group""(
	button 'Ox_Clump_btn' "Clump"		align:#left
	button 'Ox_Clustering_btn' "Clustering"		align:#left
	)
	group""(
	button 'Ox_Render_Settings_btn' "RenderSettings"    align:#left
	button 'Ox_Rotate_Strands_btn' "Rotate"    align:#left
	button 'Ox_Strand_Symmetry_btn' "Symmetry"	align:#left
	)
		

	
	on Ox_select_btn pressed do  (subObjectLevel = 3 ;  $.modifiers[#Ox_Edit_Guides].SetBrushType 0 ) -- select
	on Ox_move_btn pressed do  (subObjectLevel = 3 ; $.modifiers[#Ox_Edit_Guides].SetBrushType 1 ) -- select
	on Ox_cut_btn pressed do  (subObjectLevel = 3 ; $.modifiers[#Ox_Edit_Guides].SetBrushType 4 ) -- select
	on Ox_grow_btn pressed do  (subObjectLevel = 3 ; $.modifiers[#Ox_Edit_Guides].SetBrushType 5 ) -- select
	
	fn MeshFromStrandsOff a =(
	try with redraw off
		(
			try(	$.modifiers[#Ox_Mesh_From_Strands].enabled = off  )  catch()
			modPanel.addModToSelection (a ()) ui:on
			$.modifiers[#Ox_Mesh_From_Strands].enabled = on
			showEndResult = true
			
			getModNum = modPanel.getModifierIndex $ (modPanel.getCurrentObject() )
			setCommandPanelTaskMode mode:#create; setCommandPanelTaskMode mode:#modify
			modPanel.setCurrentObject $.modifiers[getModNum]
		)
	catch()
	)
	
	on Ox_Render_Settings_btn pressed do ( MeshFromStrandsOff(Ox_Render_Settings) )
	on Ox_Strand_Length_btn pressed do ( MeshFromStrandsOff(Ox_Strand_Length) )

	on Ox_Plant_btn pressed do
	(
		$.modifiers[#Ox_Edit_Guides].CreateRoot()
	)
	


	on Ox_Surface_Comb_btn pressed do ( MeshFromStrandsOff(Ox_Surface_Comb) )
	on Ox_Set_btn pressed do 
	(
		modPanel.setCurrentObject $.modifiers[#Ox_Guides_from_Surface]
		$.modifiers[#Ox_Guides_from_Surface].count = 30
		$.modifiers[#Ox_Guides_from_Surface].guideLength = 5
	)

	on Ox_Add_btn pressed do (macros.run "Ornatrix" "Ox_Add_Hair"  ) 

		
	on Ox_SelectedOnly changed state do
	(
		if state == off then ($.modifiers[#Ox_Edit_Guides].selectedBrushAffectSelectedOnly = off)
		else ($.modifiers[#Ox_Edit_Guides].selectedBrushAffectSelectedOnly = on)
	)
	on Ox_autoPushAway changed state do
	(
		if state == off then ($.modifiers[#Ox_Edit_Guides].autoPushAway = off)
		else ($.modifiers[#Ox_Edit_Guides].autoPushAway = on)
	)

	
	on Ox_Strand_Detail_btn pressed do	 ( MeshFromStrandsOff(Ox_Strand_Detail) )
	on Ox_Strand_Symmetry_btn pressed do 	( MeshFromStrandsOff(Ox_Strand_Symmetry) ; $.modifiers[#Ox_Strand_Symmetry].mirrorAxis = 0 )
	on pushAwayDistance pressed do (	$.modifiers[#Ox_Edit_Guides].pushAwayDistance = 0.1 )
		
	on Ox_Edit_Guides_btn pressed do ( MeshFromStrandsOff(Ox_Edit_Guides) )
	on Ox_Change_Width_btn pressed do (MeshFromStrandsOff(Ox_Change_Width) )

	on Ox_Mesh_From_Strands_btn pressed do( MeshFromStrandsOff(Ox_Mesh_From_Strands) )
	on Ox_Strand_Curling_btn pressed do ( MeshFromStrandsOff(Ox_Strand_Curling) )
			
	on Ox_Strand_Frizz_btn pressed do ( MeshFromStrandsOff(Ox_Strand_Frizz) )
	on Ox_Clump_btn pressed do( MeshFromStrandsOff(Ox_Clump) )
on Ox_Clustering_btn pressed do( MeshFromStrandsOff(Ox_Strand_Clustering) )
	
	
	on Ox_Rotate_Strands_btn pressed do
		(
			try
				(
					( MeshFromStrandsOff(Ox_Rotate_Strands) )
					$.modifiers[#Ox_Rotate_Strands].angle = 90
					$.modifiers[#Ox_Rotate_Strands].orientBasedOnStrandShape = on
				)
			catch()
		) 
	on Ox_Strand_Detail_btn pressed do ( MeshFromStrandsOff(Ox_Strand_Detail) )

	
	fn OxStateCallBack a b = 
	(
		getMod = modPanel.getCurrentObject() as string
		if getMod == "Ox_Edit_Guides:Ox Edit Guides" then 
		(
			print "OxStateCallBack"
			Chk_selectedBrushAffectSelectedOnly = $.modifiers[#Ox_Edit_Guides].selectedBrushAffectSelectedOnly
			Chk_autoPushAway = $.modifiers[#Ox_Edit_Guides].autoPushAway
			Chk_selectedBrushStrength = $.modifiers[#Ox_Edit_Guides].selectedBrushStrength
			
			Ox_SelectedOnly.state =	Chk_selectedBrushAffectSelectedOnly
			Ox_autoPushAway.state  = Chk_autoPushAway
		-- 	Ox_BrushStrength.value = Chk_selectedBrushStrength
		)
	)
	

	on OxTools open do
	(
		nodeChange1 = nodeEventCallback subobjectSelectionChanged:OxStateCallBack
	)
	on OxTools close do
	(
		nodeChange1 = undefined
		gc light:true
	)	
		
)	
createDialog OxTools  pos:[( mouse.screenpos.x - 190 ) ,( mouse.screenpos.y - 300 )]
