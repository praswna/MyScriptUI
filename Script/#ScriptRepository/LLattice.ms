/*
--Lattice creator--

Creates lattice/blob like objects around the choosen object.

--V2.0--
Changed UI.
Changed globals to locals.
Added update function.
Added effects(ATM only 2, melt/grow), and a particle view opener/closer.
Changed the way the meshsmooth modifier is transfered from lattice to finished object, instead of deleting the first modifier and adding another meshsmooth, it copys the original, then adds it back.
Changed help rollout.
Changed selection, press the start button to start, then when finished, press it again.


--V1.6--
Changed the random select function, thanks to barigazy.
Improved script, thanks again to barigazy.

--V1.5--
Added detection for Editable_poly objects.
Added low poly detection.
Added option for tessallating low poly objects.
Changed manual, ring, loop, grow and shrink selection options for quicker selection.
Fixed problem where the previous orginal object was used for the new lattice.
Allowed name changing for the orginal object.
*/
macroScript LLattice
	category:"0_LLattice"
	toolTip:"LLattice"
--Random select functions (Thanks to barigazy)
(
fn rndSelFN obj sel perc type =
(
	perc /= 100.0
	case type of
	(
		(#verts): if sel.count == 0 do sel = #{1..(obj.verts.count)} as array
		(#edges): if sel.count == 0 do sel = #{1..(obj.edges.count)} as array
		(#faces): if sel.count == 0 do sel = #{1..(obj.faces.count)} as array
	)
	local rndSel = (for i in sel where random 0.0 1.0 <= perc collect i)
	case type of
	(
		(#verts): obj.selectedverts = rndSel
		(#edges): obj.selectededges = rndSel
		(#faces): obj.selectedfaces = rndSel
	)
)

rollout about_rlt "Lattice - About" width:168 height:104
(
	label l1 "Lattice Creator" pos:[48,8] width:78 height:16
	label l2 "Created by cheese3000" pos:[24,24] width:120 height:16
	label l3 "For any feedback or" pos:[32,48] width:120 height:16
	label l4 "Suggestions please visit" pos:[24,64] width:120 height:16
	HyperLink l5 "www.scriptspot.com" pos:[32,80] width:104 height:15 color:(color 0 0 255) hovercolor:(color 255 255 255) address:"http://www.scriptspot.com/3ds-max/scripts/lattice"
)

rollout help_rlt "Lattice - Help" width:240 height:96
(
	label lbl "Select a object with the ''Select object'' button. Click create. Change settings until desired lattice is created. Click ''commit''" pos:[16,48] width:208 height:99999
	button btn1 "Usage" pos:[8,8] width:56 height:24
	button btn2 "Lattice" pos:[64,8] width:56 height:24
	button btn3 "Selection" pos:[120,8] width:56 height:24
	button btn4 "Finish" pos:[176,8] width:56 height:24
	GroupBox grpbx "Usage" pos:[8,32] width:224 height:99999
	on btn1 pressed do
	(
		grpbx.text="Usage"
		lbl.text="Choose a object.\nClick create.\nChange settings until desired lattice/blob  is created(for information on what the settings do, choose on of the above options).\nClick commit."
		help_rlt.height=144
	)
	on btn2 pressed do
	(
		grpbx.text="Lattice"
		lbl.text="Vertices/Edges/Faces: Where the lattice is placed(choose Selected+one of the above to manage where the lattice/blob is).\n\nDensity: The amount of lattice pieces(particles).\n\nMelt: How much the lattice melts over the object.\n\nHeight: Thickness of the lattice.\n\nSegs: The height segments of the lattice.\n\nSmooth: Smoothing value of the meshsmooth modifier.\n\nUpdate: Updates lattice(check the checkbox next to it the button to automatically update).\n\nColor: Wirecolor of the Lattice.\n\nSeed: The seed of the Lattice."
		help_rlt.height=368
	)
	on btn3 pressed do
	(
		grpbx.text="Selection"
		lbl.text="Start: Selects original object, and places it in the choosen sub-object level(only if one is choosen)(if the button displays stop, then it will deselect).\n\nGrow: Grows selection.\n\nShrink: Shrinks selection.\n\nRing: Selects by ring.\n\nLoop: Selects by loop.\n\nRandom: Selects random faces, within the defined percentage.\n\nAmount: Percentage."
		help_rlt.height=274
	)
	on btn4 pressed do
	(
		grpbx.text="Finish"
		lbl.text="Commit: Ends creation and converts Lattice to Editable poly/mesh/patch.\n\nConvert to: What the Lattice will be converted to.\n\nKeep object: When commit is pressed the original object will be kept.\n\nKeep smooth modifier: When commit is pressed the meshsmooth modifier will be transferred to the new object."
		help_rlt.height=208
	)
)

rollout lattice_creator "Lattice creator(blobifier)" width:216 height:496
(
	local rand=random 1 99999
	local l_birth
	local l_pos
	local l_speed
	local l_display
	local l_pf
	local l_event
	local created
	local picked
	local latticeobj
	local obj
	local sel
	local meltgrow
	fn updateLattice=
	(
		org=l_pos.location
		l_pos.location=0
		l_pos.location=org
		latticeobj.Vol__Select.level=0
		latticeobj.Vol__Select.level=1
		completeRedraw()
	)
	fn pickfilter obj = superClassOf obj == GeometryClass
	
	GroupBox Latticebox "Lattice" pos:[8,0] width:200 height:200
	pickbutton pick "Select object" pos:[16,16] width:88 height:32 filter:pickFilter toolTip:"Select object to create Lattice around"
	button create "Create" pos:[112,16] width:88 height:32 toolTip:"Create Lattice"
	radiobuttons location "" pos:[16,56] width:146 height:48 labels:#("Vertices", "Sel. verts", "Edges", "Sel. edges", "Faces", "Sel. faces") columns:2
	spinner density "Density: " pos:[32,104] width:72 height:16 range:[0,999999,50] type:#integer
	spinner melt_amount "Melt: " pos:[128,104] width:72 height:16 range:[0,999999,35]
	spinner height "Height: " pos:[32,128] width:72 height:16 range:[0,99999,2] type:#worldunits
	spinner segs "Segs: " pos:[128,128] width:72 height:16 range:[0,50,0] type:#integer
	spinner Smooth_amount "Smooth: " pos:[32,152] width:72 height:16 range:[0,10,1] type:#integer
	colorPicker lattice_Color "Color" pos:[112,152] width:88 height:16 title:"Choose a color for the Lattice" color:[rand,rand,rand]
	spinner SeedValue "Seed: " pos:[120,176] width:80 height:16 range:[1,99999,rand] type:#integer
	button Updt "Update" pos:[40,176] width:56 height:16 toolTip:"Update lattice"
	checkbox auto "" pos:[16,176] width:16 height:16
	
	GroupBox selectionbox "Selection" pos:[8,200] width:200 height:80
	checkbutton start_sel "Start" pos:[16,216] width:48 height:24
	button grow_sel "Grow" pos:[72,216] width:40 height:24 toolTip:"Grow selection."
	button shrink_sel "Shrink" pos:[120,216] width:40 height:24 toolTip:"Shrink selection."
	button ring_sel "Ring" pos:[168,216] width:32 height:24 toolTip:"Select by ring."
	button loop_sel "Loop" pos:[168,248] width:32 height:24 toolTip:"Select by Loop"
	button random_sel "Random" pos:[16,248] width:48 height:24 toolTip:"Randomly select Vertices, Edges or faces within the choosen percentage. If Vertices, Edges or Faces are already selected it will lower the amount selected to the choosen percentage."
	spinner rand_amount "Amount: " pos:[89,252] width:71 height:16
	
	GroupBox Effectbox "Effects" pos:[8,280] width:200 height:48
	checkbutton melt_grow "Melt/Grow" pos:[16,296] width:88 height:24 enabled:false
	button open_view "Particle view" pos:[112,296] width:88 height:26
	
	GroupBox Finishbox "Finish" pos:[8,328] width:200 height:104
	button commit "Commit" pos:[16,344] width:88 height:32 toolTip:"End creation"
	radiobuttons Convert "" pos:[112,360] width:92 height:48 labels:#("Editable Poly", "Editable Mesh", "Editable Patch") columns:1
	label ConvertText " Convert to" pos:[112,344] width:56 height:16
	checkbox KeepSmooth "Keep smooth modifier" pos:[16,408] width:120 height:16
	checkbox KeepObject "Keep object" pos:[16,384] width:80 height:16
	
	GroupBox Generalbox "General" pos:[8,432] width:200 height:56
	button AboutScript "About" pos:[16,448] width:88 height:32 toolTip:"About the script"
	button HelpScript "Help" pos:[112,448] width:88 height:32 toolTip:"Help with the script"
	
	--Effects
	on melt_grow changed state do
	(
		if state==false then
		(
			destroydialog meltgrow
			l_speed.speed=0
			l_speed.variation=0
			l_speed.direction=0
			l_speed.reverse=false
			l_speed.divergence=0
			l_birth.emit_start=0
			l_birth.emit_stop=0
			if Auto.state==true do
			(
				updateLattice()
			)
		)
		else
		(
			rollout meltgrow "Melt/grow" width:160 height:240
			(
				checkbox use_melt "Melt" pos:[8,8] width:40 height:16 checked:true
				checkbox use_grow "Grow" pos:[56,8] width:48 height:16
				GroupBox meltbox "Melt" pos:[8,24] width:144 height:144
				dropdownList melt_direction "" pos:[16,40] width:128 height:21 items:#("Down", "Up", "Icon out", "Random 3d")
				spinner melt_speed "Speed: " pos:[24,72] width:120 height:16 range:[-9999,9999,100] type:#float
				spinner melt_var "Variance: " pos:[24,96] width:120 height:16 type:#float range:[0,9999,20]
				spinner melt_div "Divergence: " pos:[24,120] width:120 height:16 type:#float range:[0,9999,10]
				spinner melt_seed "Seed: " pos:[24,144] width:120 height:16 range:[0,999999,791378] type:#integer
				
				GroupBox growbox "Grow" pos:[8,168] width:144 height:64
				spinner grow_start "Start: " pos:[24,184] width:120 height:16 range:[-999,9999,0] type:#integer
				spinner grow_stop "Stop: " pos:[24,208] width:120 height:16 range:[-999,9999,0] type:#integer
				on melt_speed changed state do
				(
					if use_melt.state==true do
					(
						l_speed.speed=state
					)
					if Auto.state==true do
					(
						updateLattice()
					)
				)
				on melt_var changed state do
				(
					if use_melt.state==true do
					(
						l_speed.variation=state
					)
					if Auto.state==true do
					(
						updateLattice()
					)
				)
				on melt_div changed state do
				(
					if use_melt.state==true do
					(
						l_speed.divergence=state
					)
					if Auto.state==true do
					(
						updateLattice()
					)
				)
				on melt_seed changed state do
				(
					if use_melt.state==true do
					(
						l_speed.random_seed=state
					)
					if Auto.state==true do
					(
						updateLattice()
					)
				)
				on melt_direction selected state do
				(
					if use_melt.state==true do
					(
						case state of
						(
							1:(
								l_speed.direction=0
								l_speed.reverse=false
							)
							2:(
								l_speed.direction=0
								l_speed.reverse=true
							)
							3:(
								l_speed.direction=1
								l_speed.reverse=false
							)
							4:(
								l_speed.direction=3
								l_speed.reverse=false
							)
						)
					)
					if Auto.state==true do
					(
						updateLattice()
					)
				)
				on meltgrow close do
				(
					melt_grow.state=false
					l_speed.speed=0
					l_speed.variation=0
					l_speed.direction=0
					l_speed.reverse=false
					l_speed.divergence=0
					l_birth.emit_start=0
					l_birth.emit_stop=0
					if Auto.state==true do
					(
						updateLattice()
					)
				)
				on use_melt changed state do
				(
					if state==false then
					(
						if use_grow.state==false then
						(
							use_melt.state=true
						)
						else
						(
							l_speed.speed=0
							l_speed.variation=0
							l_speed.direction=0
							l_speed.reverse=false
							l_speed.divergence=0
						)
					)
					else
					(
						l_speed.speed=melt_speed.value
						l_speed.variation=melt_var.value
						case melt_direction.selection of
						(
							1:(
								l_speed.direction=0
								l_speed.reverse=false
							)
							2:(
								l_speed.direction=0
								l_speed.reverse=true
							)
							3:(
								l_speed.direction=1
								l_speed.reverse=false
							)
							4:(
								l_speed.direction=3
								l_speed.reverse=false
							)
						)
						l_speed.divergence=melt_div.value
					)
					if Auto.state==true do
					(
						updateLattice()
					)
				)
				on use_grow changed state do
				(
					if state==false then
					(
						if use_melt.state==false then
						(
							use_grow.state=true
						)
						else
						(
							l_birth.emit_start=0
							l_birth.emit_stop=0
						)
					)
					else
					(
						l_birth.emit_start=grow_start.value
						l_birth.emit_stop=grow_stop.value
					)
					if Auto.state==true do
					(
						updateLattice()
					)
				)
				on grow_start changed state do
				(
					if use_grow.state==true do
					(
						l_birth.emit_start=state*TicksPerFrame
					)
					if state > grow_stop.value do
					(
						grow_stop.value=state+1
						if use_grow.state==true do
						(
							l_birth.emit_stop=grow_stop.value*TicksPerFrame
						)
					)
					if Auto.state==true do
					(
						updateLattice()
					)
				)
				on grow_stop changed state do
				(
					if use_grow.state==true do
					(
						l_birth.emit_stop=state*TicksPerFrame
					)
					if state < grow_start.value do
					(
						grow_start.value=state-1
						if use_grow.state==true do
						(
							l_birth.emit_start=grow_start.value*TicksPerFrame
						)
					)
					if Auto.state==true do
					(
						updateLattice()
					)
				)
			)
			createdialog meltgrow
			l_speed.speed=100
			l_speed.variation=20
			l_speed.direction=0
			l_speed.reverse=false
			l_speed.divergence=10
			l_birth.emit_start=0
			l_birth.emit_stop=0
			if Auto.state==true do
			(
				updateLattice()
			)
		)
	)
	on open_view pressed do
	(
		actionMan.executeAction 135018554 "32771"
	)
	on location changed state do
	(
		if Created==true do
		(
			case state of
			(
				1: l_pos.location=1
				2: l_pos.location=5
				3: l_pos.location=2
				4: l_pos.location=6
				5: l_pos.location=3
				6: l_pos.location=7
			)
			if Auto.state==true do
			(
				updateLattice()
			)
		)
	)
	on density changed state do
	(
		if Created==true do
		(
			l_birth.amount=state
			l_birth.rate=state
			if Auto.state==true do
			(
				updateLattice()
			)
		)
	)
	on melt_amount changed state do
	(
		if Created==true do
		(
			latticeobj.Vol__Select.falloff=state
			if auto.state==true do
			(
				updateLattice()
			)
		)
	)
	on height changed state do
	(
		if Created==true do
		(
			latticeobj.shell.outerAmount=state
			if auto.state==true do
			(
				updateLattice()
			)
		)
	)
	on Updt pressed do--updating lattice
	(
		if Created==true do
		(
			org=l_pos.location
			l_pos.location=0
			l_pos.location=org
			latticeobj.Vol__Select.level=0
			latticeobj.Vol__Select.level=1
			completeRedraw()
		)
	)
	on Smooth_amount changed state do
	(
		if Created==true do
		(
			latticeobj.meshsmooth.iterations=state
			if auto.state==true do
			(
				updateLattice()
			)
		)
	)
	on segs changed state do
	(
		if Created==true do
		(
			latticeobj.shell.Segments=state
			if auto.state==true do
			(
				updateLattice()
			)
		)
	)
	on SeedValue changed state do
	(
		if Created==true do
		(
			l_pos.Random_Seed=state
			if auto.state==true do
			(
				updateLattice()
			)
		)
	)
	on Lattice_color changed state do
	(
		if Created==true do
		(
			latticeobj.wirecolor=state
			if auto.state==true do
			(
				updateLattice()
			)
		)
	)
	on start_sel changed state do
	(
		if state==true then
		(
			start_sel.text="Stop"
		)
		else
		(
			start_sel.text="Start"
		)
		if created==true do
		(
			if state==true then
			(
				max modify mode
				unhide obj
				select obj
				sel=true
				case location.state of
				(
					2: subobjectlevel=1
					4: subobjectlevel=2
					6: subobjectlevel=4
				)
				if auto.state==true do
				(
					updateLattice()
				)
			)
			else
			(
				hide obj
				obj.isSelected=false
				if auto.state==true do
				(
					updateLattice()
				)
				sel=false
			)
		)
	)
	on random_sel pressed do
	(
		local VertSel=polyop.getvertselection
		local EdgeSel=polyop.getedgeselection
		local FaceSel=polyop.getfaceselection
		if Created==true do
		(
			max modify mode
			if sel==false do
			(
				unhide obj
				select obj
				sel=true
			)
			case location.state of
			(
				2: subobjectlevel=1
				4: subobjectlevel=2
				6: subobjectlevel=4
			)
			case location.state of
			(
				2: rndSelFN pick.object ((VertSel pick.object) as array) rand_Amount.value #verts
				4: rndSelFN pick.object ((Edgesel pick.object) as array) rand_Amount.value #edges
				6: rndSelFN pick.object ((FaceSel pick.object) as array) rand_Amount.value #faces
			)
			if auto.state==true do
			(
				updateLattice()
			)
		)
	)
	on ring_sel pressed do
	(
		if Created==true do
		(
			max modify mode
			if sel==false do
			(
				unhide obj
				select obj
				sel=true
			)
			case location.state of
			(
				2: subobjectlevel=1
				4: subobjectlevel=2
				6: subobjectlevel=4
			)
			macros.run "PolyTools" "Ring"
			if auto.state==true do
			(
				updateLattice()
			)
		)
	)
	on loop_sel pressed do --selecting by loop
	(
		if Created==true do
		(
			max modify mode
			if sel==false do
			(
				unhide obj
				select obj
				sel=true
			)
			case location.state of
			(
				2: subobjectlevel=1
				4: subobjectlevel=2
				6: subobjectlevel=4
			)
			macros.run "PolyTools" "Loop"
			if auto.state==true do
			(
				updateLattice()
			)
		)
	)
	on grow_sel pressed do --gorwing selection
	(
		if Created==true do
		(
			max modify mode
			if sel==false do
			(
				unhide obj
				select obj
				sel=true
			)
			case location.state of
			(
				2: subobjectlevel=1
				4: subobjectlevel=2
				6: subobjectlevel=4
			)
			macros.run "Ribbon - Modeling" "GrowSelection"
			if auto.state==true do
			(
				updateLattice()
			)
		)
	)
	on shrink_sel pressed do --shrinking selection
	(
		if Created==true do
		(
			max modify mode
			if sel==false do
			(
				unhide obj
				select obj
				sel=true
			)
			case location.state of
			(
				2: subobjectlevel=1
				4: subobjectlevel=2
				6: subobjectlevel=4
			)
			macros.run "Ribbon - Modeling" "ShrinkSelection"
			if auto.state==true do
			(
				updateLattice()
			)
		)
	)
	on commit pressed do
	(
		if Created==true do
		(
			melt_grow.enabled=false
			destroydialog meltgrow
			smoothMod=copy latticeobj.meshsmooth 
			if keepsmooth.state==true do
			(
				deleteModifier latticeobj 1
			)
			case convert.state of
			(
				1: converttopoly latticeobj
				2: converttomesh latticeobj
				3: convertto latticeobj (editable_patch)
			)
			if keepsmooth.state==true do
			(
				addmodifier latticeobj smoothMod
			)
			unhide obj
			obj.name="Original lattice object"
			if keepobject.state==false do
			(
				delete obj
			)
			delete l_PF
			delete l_birth
			delete l_pos
			delete l_speed
			delete l_display
			delete l_event
			Created=false
			picked=false
			pick.text="Select object"
			deleteallchangehandlers()
		)
	)
	on AboutScript pressed do
	(
		createdialog about_rlt
	)
	on HelpScript pressed do
	(
		createdialog help_rlt
	)
	on pick picked selected do
	(
		picked=false
		proceed=true
		if Created==true do
		(
			if querybox "Continue? This will end current Lattice creation" title:"Lattice creator(blobifier)" then
			(
				proceed=true
				obj.name="Unfinished lattice(original)"
				obj=selected
				Created=false
			)
			else
			(
				proceed=false
			)
		)
		if proceed==true do
		(
			if classof Selected==Editable_poly then
			(
				proceed=true
			)
			else
			(
				if querybox "This will convert object to Editable Poly, continue?" title:"Lattice creator" then
				(
					convertto Selected (editable_poly)
					proceed=true
				)
				else
				(
					proceed=false
				)
			)
			if proceed==true do
			(
				obj=selected
				Pick.text=(obj.name as string)
				obj.name="Lattice_Original"
				picked=true
				when name selected change do
				(
					obj.name="Lattice_Original"
				)
				when transform Selected change do
				(
					transform=obj.transform
					if Created==true do
					(
						latticeobj.transform=transform
					)
				)
				when topology Selected change do
				(
					if Created==true do
					(
						format "Warning:\nChanging orginal objects geometry may have undesired effects on lattice\n"
					)
				)
				when selected deleted do
				(
					picked=false
					pick.text="Select object"
					deleteallchangehandlers()
				)
			)
		)
	)
	on create pressed do
	(
		if picked==false then
		(
			messagebox "Please select a object" title:"Lattice creator(blobifier)"
		)
		else
		(
			hide obj
			Created=true
			melt_grow.enabled=true
			--Setting up the particles
			
			l_pf=PF_Source()
			l_pf.name="Lattice-Particles"
			particleFlow.BeginEdit()
			l_birth=Birth()
			l_birth.Emit_Start=0
			l_birth.Emit_Stop=0
			l_birth.Amount=Density.value
			l_birth.rate=Density.value
			l_pos=Position_Object()
			l_pos.Emitter_Objects=#($'Lattice_Original')
			l_pos.Random_Seed=SeedValue.value
			l_speed=speed()
			l_speed.speed=0
			l_speed.variation=0
			l_speed.direction=0
			l_speed.reverse=off
			l_speed.Divergence=0
			l_speed.Random_Seed=random 1 99999
			l_display=DisplayParticles()
			l_display.Type=0
			l_event=Event()
			l_event.setPViewLocation 20 100
			l_pf.setPViewLocation 20 10
			l_event.AppendAction l_birth
			l_event.AppendAction l_pos
			l_event.AppendAction l_speed
			l_event.AppendAction l_display
			l_pf.AppendInitialActionList l_event
			particleFlow.endEdit()
			
			case rdo4v of
			(
				1: l_pos.location=1
				2: l_pos.location=5
				3: l_pos.location=2
				4: l_pos.location=6
				5: l_pos.location=3
				6: l_pos.location=7
			)
			
			if polyop.getNumFaces obj <= 15 do
			(
				nf=polyop.getnumfaces obj
				if querybox ("Warning, the choosen object has " + (nf as string) + " faces, which may result in a low quality lattice.\nTesselate object?") title:"Lattice creator" do
				(
					addmodifier obj (tessellate())
					obj.tessellate.faceType=1
					obj.tessellate.type=0
					obj.tessellate.tension=0
					obj.tessellate.iterations=0
					if polyop.getnumfaces obj<=7 do
					(
						obj.tessellate.iterations = 1
					)
					obj.tessellate.updateWhen = 0
					converttopoly obj
				)
			)
			
			latticeobj=copy obj
			latticeobj.name="Lattice"
			latticeobj.wirecolor=lattice_color.color
			addmodifier latticeobj (Vol__Select())
			latticeobj.Vol__Select.level=1
			latticeobj.Vol__Select.method=1
			latticeobj.Vol__Select.invert=on
			latticeobj.Vol__Select.type=1
			latticeobj.Vol__Select.volume=3
			latticeobj.Vol__Select.node=l_pf
			latticeobj.Vol__Select.UseAffectRegion=on
			latticeobj.Vol__Select.falloff=melt_amount.value
			latticeobj.Vol__Select.pinch=0
			latticeobj.Vol__Select.bubble=0
			addmodifier latticeobj (deletemesh())
			addmodifier latticeobj (shell())
			latticeobj.shell.innerAmount=0
			latticeobj.shell.outerAmount=height.value
			latticeobj.shell.Segments=segs.value
			addmodifier latticeobj (meshsmooth())
			latticeobj.meshsmooth.iterations=Smooth_amount.value
			when latticeobj deleted do
			(
				Created=false
				deleteallchangehandlers()
			)
			when obj deleted do
			(
				Created=false
				picked=false
				pick.text="Select object"
				deleteallchangehandlers()
			)
			when l_pf deleted do
			(
				Created=false
				deleteallchangehandlers()
			)
			when l_birth deleted do
			(
				Created=false
				deleteallchangehandlers()
			)
			when l_pos deleted do
			(
				Created=false
				deleteallchangehandlers()
			)
			when l_speed deleted do
			(
				Created=false
				deleteallchangehandlers()
			)
			when l_event deleted do
			(
				Created=false
				deleteallchangehandlers()
			)
			when transform latticeobj change do
			(
				nt=latticeobj.transform
				obj.transform=nt
			)
		)
	)
)
createdialog lattice_creator
)