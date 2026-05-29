
macroScript BindLightToCamera
category: "0_RacoonScripts"
(
	/* #######################################################################################################################
	
	Copyright (C) 2015 Martin Geupel (http://www.racoon-artworks.de) , All Rights Reserved
	Permission is hereby granted, free of charge, to any person obtaining a copy of this software (the "Software"), to use, 
	copy, and/or distribute the software, subject to the following conditions:

	- The above copyright notice and this permission notice shall be included in all copies of the Software.
	- You may not misrepresent the name of the Original Author or the name of the Software.
	- You can distribute the Software only free of charge, you may not sell and/or rent the Software.

	THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE 
	WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR 
	COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR 
	OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
	
	##########################################################################################################################
	
	version = 1.0
	
	*/
	
	fn BindStuff LtSource cam reflHlpr =(
		local dist = 50
		
		local posCntrl = position_script()
		LtSource.position.controller = posCntrl --assign position script
		posCntrl.AddObject "reflObj" reflHlpr
		posCntrl.AddObject "camObj" cam
		posCntrl.script = "try(reflObj.pos + ((normalize (reflObj.pos - camObj.pos)) - 2*(dot (normalize (reflObj.pos - camObj.pos)) reflObj.dir) * reflObj.dir) *" + dist as string + ")catch([0,0,0])"
		
		local rotCntrl = LookAt_Constraint()
		LtSource.rotation.controller = rotCntrl
		rotCntrl.viewline_length_abs = false
		rotCntrl.appendTarget reflHlpr 100.0
		rotCntrl.target_axis = 2 -- z
		rotCntrl.target_axisFlip = true
		rotCntrl.upnode_world = false
		rotCntrl.pickUpNode = reflHlpr
		rotCntrl.StoUP_axis = 1 -- y 
		rotCntrl.upnode_axis = 0 -- x
	)

	fn camFilter obj = (superclassof obj == Camera and obj.isTarget == false)
	fn LightFilter obj = (superclassof obj == Light or superclassof obj == GeometryClass and obj.isTarget == false)
	fn HlprFilter obj = (superclassof obj == helper)
	
	rollout BindLightToCamRoll "Bind Light to Cam" width: 160(
		group "Pick objects" (
			pickbutton pkbLight "Pick Light source" width:110 height:26 align:#left filter:LightFilter
			pickbutton pkbCam "Pick Camera"  width:110 height:26 align:#left  filter:camFilter
			pickbutton pkbPoint "Pick Point Helper"  width:110 height:26 align:#left filter:HlprFilter
			button btnDefaultHlpf "New" width:28 height:26 align:#left pos:(pkbPoint.pos + [112, 0])
		)
		
		group "Bind Light to Camera" (
			button btnBind ">> BIND <<" width:133 height:26 align:#left 
		)
		
		group "Tools" (
			label lblDist "Distance of selected Light"  align:#left
			spinner spnDist "" fieldwidth:70 align:#left type:#worldunits range:[0.0, 99999.0, 50.0]
		)
		
		on spnDist changed val do(
			if selection.count == 1 then (
				sel = selection[1]
				if (superclassof sel == light or superclassof sel == GeometryClass and sel.isTarget == false) then(
					if classof sel.position.controller == position_script then (
						sel.position.controller.script = "try(reflObj.pos + ((normalize (reflObj.pos - camObj.pos)) - 2*(dot (normalize (reflObj.pos - camObj.pos)) reflObj.dir) * reflObj.dir) *" + val as string + ")catch([0,0,0])"
					)
				)
			)
		)
		
		on pkbLight picked obj do (
			pkbLight.text = obj.name
		)
		
		on pkbCam picked obj do (
			pkbCam.text = obj.name
		)
		
		on pkbPoint picked obj do (
			pkbPoint.text = obj.name
		)
		
		on btnDefaultHlpf pressed do (
			myHlpr = point wirecolor:green
			pkbPoint.object = myHlpr
			pkbPoint.text = myHlpr.name
		)
		
		on btnBind pressed do(
			if pkbLight.object != undefined and pkbCam.object != undefined and pkbPoint.object != undefined then(
				BindStuff pkbLight.object pkbCam.object pkbPoint.object
			)
			else( messageBox "Invalid Node selection" )
		)
	)
	createDialog BindLightToCamRoll


)




