macroscript nonQuadSelector
	category:"0_nonQuadSelector"
	buttonText:"nonQuadSelector"
	toolTip:"nonQuadSelector"
(
global nonQuadSelectorDialog
try (destroyDialog nonQuadSelectorDialog)catch()
rollout nonQuadSelectorAboutDialog " About non-Quad Selector" width:156
(
	label lb0 "non-Quad Selector" offset:[0,6]
	label lb1 "Version 0.11 beta"
	label lb2 "By Olivier Vandecasteele" offset:[0,6]
	label lb3 "email: arketip@skynet.be"
	HyperLink hp1 "website: arketip" address:"http://users.skynet.be/arketip/arketipToolboxENG.htm" align:#center
	button abtClose_osd "Ok" offset:[0,6]
on abtClose_osd pressed do (destroyDialog nonQuadSelectorAboutDialog)
)
rollout nonQuadSelectorDialog "nonQuadSelector"
(
group "non-Quad Selector"
(
	checkbutton find3_osd "3" checked:true align:#left offset:[4,0] across:5
	checkbutton find4_osd "4" align:#left offset:[2,0]
	checkbutton find5_osd "5" checked:true align:#left offset:[0,0]
	checkbutton find6_osd "6" checked:true align:#left offset:[-2,0]
	checkbutton find7more_osd "7+" checked:true align:#left offset:[-4,0]
	
	edittext numberFaces_osd "" text:"poly: ---" width:84 readOnly:true across:2
	edittext percentFaces_osd "" text:"--.--%" width:48 offset:[16,0] readOnly:true 
	edittext numberTriangles_osd "" text:"tri: ---" width:84 readOnly:true across:2
	edittext percentTriFaces_osd "" text:"--.--%" width:48 offset:[16,0] readOnly:true
	
	
	button findFaces_osd "Select Faces" across:2 align:#left offset:[14,0]
	button abt_osd "?" width:19 align:#right offset:[-18,0]

)

fn selectXfaces obj faceTypeToSel =
	(
	if subobjectlevel!=4 do subobjectlevel=4
	local theFacesToSel=#{}
	local numFaces=polyOp.getNumFaces obj
	local theFaces=#{1..numFaces}
	polyOpGetVertsUsingFace=polyOp.getVertsUsingFace
	local countTRI=0, countTRIsel=0
	for f in theFaces do
		(
		local polyType=(polyOpGetVertsUsingFace obj f).numberset
		if polyType!=0 do (
			countTRI+=(polyType-2)
			if polyType>=7 do polyType=7
			if faceTypeToSel[polyType] do (
				append theFacesToSel f
				countTRIsel+=(polyType-2)
				)
			)
		)
	polyOp.setFaceSelection obj theFacesToSel
	local selectedFacesCounter=theFacesToSel.numberset
	local iFacesPercent=(selectedFacesCounter as float/numFaces as float)*100.0
	local iTriFacesPercent=(countTRIsel as float/countTRI as float)*100.0
	local nDigits=100.0
	iFacesPercent=(floor((iFacesPercent*nDigits)+0.5)/nDigits)
	numberFaces_osd.text="poly: "+(selectedFacesCounter as string)+" /"+(numFaces as string)
	numberTriangles_osd.text="tri: "+(countTRIsel as string)+" /"+(countTRI as string)
	percentFaces_osd.text=( substring (iFacesPercent as string) 1 5 )+"%"
	percentTriFaces_osd.text=( substring (iTriFacesPercent as string) 1 5 )+"%"
	)

on findFaces_osd pressed do
	(
	if selection.count!=0 do
		(
		local obj=selection[1]
		if selection.count!=1 do select obj
		local classOfBaseObject= classof obj.baseObject
		if classOfBaseObject==Editable_Poly
			then (
				local mp = modPanel.getCurrentObject()
				if mp==undefined do ( max modify mode ; mp = modPanel.getCurrentObject() )
				if mp!=obj.baseObject do ( modPanel.setCurrentObject obj.baseObject ; mp = modPanel.getCurrentObject() )
				local faceTypeToSel=#{}
				if find3_osd.checked do append faceTypeToSel 3
				if find4_osd.checked do append faceTypeToSel 4
				if find5_osd.checked do append faceTypeToSel 5
				if find6_osd.checked do append faceTypeToSel 6
				if find7more_osd.checked do append faceTypeToSel 7
				selectXfaces obj.baseObject faceTypeToSel
				max views redraw
				)
			else messageBox("not an poly") title:"nonQuadSelector error"
		)
	)--on
on abt_osd pressed do (createDialog nonQuadSelectorAboutDialog modal:true)
)--rollout
createDialog nonQuadSelectorDialog 156 128
cui.RegisterDialogBar nonQuadSelectorDialog minSize:[154,132] maxSize:[154,132] style:#(#cui_floatable,#cui_dock_left,#cui_dock_right,#cui_handles)
)--macro
