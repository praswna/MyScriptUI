plugin simpleMeshMod transformMesh
	name:"Transform Mesh"
	classID:#(0x7942f61b, 0x49a65f97)
--	author:"Vojtech Cada"
(
	fn arr2vec arr = [arr[1], arr[2], arr[3]]
	fn vec2euler vec = eulerAngles vec.x vec.y vec.z
	
	parameters main rollout:params
	(
		pos type:#worldUnitsTab tabSize:3 ui:(spnPosX, spnPosY, spnPosZ) showAllInTV:true
		rot type:#angleTab tabSize:3 ui:(spnRotX, spnRotY, spnRotZ) showAllInTV:true
		scale type:#percentTab tabSize:3 ui:(spnScaleX, spnScaleY, spnScaleZ) showAllInTV:true
		uniformScale type:#boolean default:off animatable:off ui:chbLockScale
		coordsysMode type:#integer default:1 animatable:off ui:rbCoordsys
		node type:#node useNodeTmValidity:on subAnim:on ui:pbTMNode
	)

	rollout params "Parameters"
	(
		radioButtons rbCoordsys "Transform coordsys: " labels:#("Local", "Node:") columns:1 align:#right offsets:#([10,2], [10,6]) offset:[-87,0]
		pickButton pbTMNode "NONE" autoDisplay:on width:76 height:19 align:#right offset:[-12,-21] enabled:(coordsysMode == 2)

		spinner spnPosX "Position X:" range:[-1e9, 1e9, 0] type:#worldUnits align:#right offset:[-15,10]
		spinner spnPosY "Position Y:" range:[-1e9, 1e9, 0] type:#worldUnits align:#right offset:[-15,0]
		spinner spnPosZ "Position Z:" range:[-1e9, 1e9, 0] type:#worldUnits align:#right offset:[-15,0]

		spinner spnRotX "Rotation X:" range:[-1e9, 1e9, 0] align:#right offset:[-15,10]
		spinner spnRotY "Rotation Y:" range:[-1e9, 1e9, 0] align:#right offset:[-15,0]
		spinner spnRotZ "Rotation Z:" range:[-1e9, 1e9, 0] align:#right offset:[-15,0]

		spinner spnScaleX "Scale X:" range:[0, 1e9, 100] align:#right offset:[-15,10]
		spinner spnScaleY "Scale Y:" range:[0, 1e9, 100] align:#right offset:[-15,0] enabled:(not uniformScale) indeterminate:uniformScale
		spinner spnScaleZ "Scale Z:" range:[0, 1e9, 100] align:#right offset:[-15,0] enabled:(not uniformScale) indeterminate:uniformScale
		checkButton chbLockScale iconName:"Common\Lock" iconSize:[12, 12] width:16 height:16 align:#right offset:[5,-63]
		checkButton spacerY width:16 height:16 align:#right offset:[5,0] enabled:off
		checkButton spacerZ width:16 height:16 align:#right offset:[5,0] enabled:off

		on rbCoordsys changed state do pbTMNode.enabled = state == 2

		on chbLockScale changed state do
			#(spnScaleY, spnScaleZ).enabled = not (#(spnScaleY, spnScaleZ).indeterminate = state)
	)

	on create do scale = #(100,100,100)

	on modifyMesh do
	(
		local tm = scaleMatrix (0.01 * (if uniformScale then [scale[1], scale[1], scale[1]] else arr2vec scale)) * (vec2euler (arr2vec rot)) as matrix3 * transMatrix (arr2vec pos)
		if coordsysMode == 2 and isValidNode this.node do tm = XFormMat tm (owningNode.transform * inverse this.node.transform)
		(join #() mesh.vertices).pos *= tm
	)
)