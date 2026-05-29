/**
	This script randomly creates a number of spheres within a defined square volume
	and connects them with splines, if they are within the defined intersection radius.
	Cool for neural networks, galaxy star maps and so on.
	
	Some experimentation is needed to get the desired result. Hit ESC on the keyboard
	during the 	build process to cancel it.
	
	written by Christoph B?ter 2011
	www.cbuelter.de 
**/
macroScript NodeNetwork
	category:"0_NodeNetwork"
	toolTip:"NodeNetwork"
(
try(destroyDialog ro_3dNodeNetwork)catch()
rollout ro_3dNodeNetwork "3D node network" width:158 height:367
(
	local arrSpheres = #()
	local arrLines = #()
	
	spinner spnX "X: " pos:[71,36] width:75 height:16 range:[-999999,999999,100] type:#integer scale:1
	spinner spnY "Y: " pos:[71,55] width:75 height:16 enabled:false range:[-999999,999999,100] type:#integer scale:1
	spinner spnZ "Z: " pos:[71,75] width:75 height:16 enabled:false range:[-999999,999999,100] type:#integer scale:1

	spinner spnIntersecRad "Intersec. Radius:" pos:[24,103] width:122 height:16 range:[0,999999,20] type:#float scale:0.1
	spinner spnAmount "Amount: " pos:[56,141] width:90 height:16 range:[3,999999,100] type:#integer scale:1
	spinner spnSegments "Segments: " pos:[43,163] width:103 height:16 range:[0,99999,8] type:#integer scale:1
	spinner spnRadius "Radius: " pos:[44,185] width:103 height:16 range:[0,99999,1] type:#float scale:0.1
	spinner spnThickness "Thickness: " pos:[40,231] width:106 height:16 range:[0,99999,0.15] type:#float scale:0.1
	spinner spnSides "Sides: " pos:[43,253] width:103 height:16 range:[0,99999,3] type:#integer scale:1
	GroupBox grp1 "Spheres: " pos:[3,125] width:152 height:87
	GroupBox grp2 "Grid: " pos:[3,21] width:152 height:76
	GroupBox grp3 "Lines: " pos:[3,215] width:152 height:60
	button btnBuild "Build" pos:[5,316] width:100 height:36
	checkbox chkRemove "Remove old when building" pos:[6,298] width:145 height:16 checked:true
	colorPicker cpSpheres "" pos:[6,149] width:20 height:27 color:(color 255 0 0)
	colorPicker cpLines "" pos:[6,240] width:20 height:27 color:(color 0 0 0)
	checkbutton ckbLink " L" pos:[40,54] width:20 height:20 checked:true
	progressBar pb1 "" pos:[5,353] width:148 height:10 color:(color 0 0 0)
	colorPicker cpIntersect "" pos:[6,180] width:20 height:27 color:(color 0 0 255)
	checkbox chkRedraw "Watch it build up (slower)" pos:[6,281] width:145 height:16 checked:true
	HyperLink lbl1 "by Christoph Buelter" pos:[30,4] width:150 height:16 color:(color 0 0 255) address:"http://www.cbuelter.de"
	
	--function to create lines between spheres:
	fn drawLineBetweenTwoPoints pointA pointB =
	(
		ss = SplineShape name:(uniquename "3d_node_line") pos:pointA thickness:spnThickness.value render_displayRenderMesh:true sides:spnSides.value wirecolor:cpLines.color
		addNewSpline ss
		addKnot ss 1 #corner #line PointA
		addKnot ss 1 #corner #line PointB
		updateShape ss
		ss
	)--end fn	
	
	button btnKill "Remove" pos:[106,316] width:47 height:36
	on spnX changed val do
	(
		if ckbLink.checked do
		(
			spnY.value = val
			spnZ.value = val
		)--end if
	)--end on
	on btnBuild pressed do
	(
		pb1.value = 0
		
		if chkRemove.checked do 
		(
			for s in arrSpheres where isValidNode s do delete s
			for l in arrLines where isValidNode l do delete l
		)--end for
		
		arrSpheres = #()
		arrLines = #()
		
		--scatter spheres:
		for x=1 to spnAmount.value while not keyboard.ESCpressed do
		(
			sphr = sphere name:(uniquename "3d_node_sphere") position:[(random 0 spnX.value),(random 0 spnY.value),(random 0 spnZ.value)] radius:spnIntersecRad.value segments:8 wirecolor:cpSpheres.color isHidden:true
			append arrSpheres sphr
		)--end for
		
		--connect intersecting spheres:
		for s=1 to arrSpheres.count while not keyboard.ESCpressed do
		(
			for o=1 to arrSpheres.count while not keyboard.ESCpressed do
			(
				if arrSpheres[s] != arrSpheres[o] do
				(
					if intersects arrSpheres[s] arrSpheres[o] do
					(
						append arrLines (drawLineBetweenTwoPoints arrSpheres[s].Position arrSpheres[o].Position)
						arrSpheres[s].wirecolor = cpIntersect.color
						
						if chkRedraw.checked do redrawViews()
					)--end if
				)--end if
				
			--cosmetics:
			arrSpheres[s].segments = spnSegments.value
			arrSpheres[s].radius = spnRadius.value
			arrSpheres[s].isHidden = false
				
			)--end for
						
			pb1.value = 100.0 / arrSpheres.count * s 
		)--end for		
	)--end on
	on ckbLink changed state do
	(
		if ckbLink.checked do
		(
			spnY.value = spnX.value
			spnZ.value = spnX.value
		)--end if
		
		spnY.enabled = not state
		spnZ.enabled = not state
	)--end on
	on btnKill pressed do
	(
		pb1.value = 0
		for s in arrSpheres where isValidNode s do delete s
		for l in arrLines where isValidNode l do delete l	
		arrSpheres = #()
		arrLines = #()
	)--end on
)
createDialog ro_3dNodeNetwork
)