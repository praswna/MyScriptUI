macroScript rBMultiMat
category:"0_rB"
toolTip:"rBMultiMat"
(

	/* 
		rBMultiMat
		Script for creating one multimaterial in many objects with many materials.
		Select objects with different materials, click "multiMat", all material in selected objects will become 1 multimaterial
		Works like attaching ePoly objects.
		Usefull in working with many materials in scene, or maybe just to condensed multimaterial.
		Multimaterial created will be sorted by name.
		Non destructive end result using Edit_Poly for multiple ids and materialID on single id.

		Usage:
			-. drag and drop or run.
			-. Undo works without guarantee.

		Created by Rivanoor Bren, April 2021
		https://rivanoor.info/
		v0.1.0: Init dev
	*/


	clearListener()
	try( destroyDialog ::rBMultiMat_ELNLCE5tKhtTx8yq )catch()

	local ms_rel="0", ms_ver="1", ms_rev="0", ms_title="rBMultiMat", rollTitle=ms_title+" v"+ms_rel+"."+ ms_ver+"."+ms_rev
	struct rbRollINI (
		iniFile = sysInfo.tempdir+"\\rBTools.ini",
		iniDefNames,
		iniDefVals,
		fn INI mode = (
			for i=1 to iniDefNames.count collect (
				if mode == "get" then (
					if (val=getinisetting iniFile ms_title iniDefNames[i])=="" then (INI "set"; iniDefVals[i]) else (val as (if (cls = classof (execute val)) == UndefinedClass then string else cls))
				) else (
					setinisetting iniFile ms_title iniDefNames[i] (iniDefVals[i] as string)
				)
			)
		)
	); rbRoll = rbRollINI()
	local iniDefNames = #( "posX","posY","rollW","rollH"), iniDefVals =#(10,10,120,60)
	rbRoll.iniDefNames = iniDefNames
	rbRoll.iniDefVals = iniDefVals
	local getDefIniVals = rbRoll.INI "get"

	fn GetNodeFacesByMatID node = (
		local snapshotMode = if classof node == Editable_Poly then false else true
		local obj = if snapshotMode then (obj = copy node; convertToPoly obj) else node
		local getfacematid = polyop.getfacematid, nF=obj.numfaces, r=for j=1 to 65535 collect #{}
		for j=1 to nF do append r[getfacematid obj j] j
		if snapshotMode then delete obj
		rC=r.count; for j=1 to rC where not r[j].isempty collect #(j, r[j])
	)

	fn isSelected = selection.count > 0
	fn compareNames v1 v2 = case of ((tolower v1.name < tolower v2.name): -1; (tolower v1.name > tolower v2.name): 1; default: 0)
	fn PadNum Num Pad = (local a=""; for n = (Pad - (Num as string).count) to 1 by -1 do a += "0"; a+Num as string)
	fn getUniqueName basename arr =(
		local Pad=3, n=1, b=n as string
		while b.count < Pad do (
			local newname = basename +"_"+ PadNum n Pad; 
			if finditem arr newname == 0 do return newname
			n += 1
		)
	)
	fn mBox str = messageBox str title:rolltitle beep:false
	fn qBox str = queryBox str title:rolltitle beep:false

	local hl_c = color 200 200 200, groupResult=false, groupResultQ=true

	rollout rBMultiMat_ELNLCE5tKhtTx8yq ms_title (
		button bt1 "multiMat" tooltip:"Select objects first.\nShift click:Fast mode, selected objects will be converted to editable poly.\nRightClick for help" width:100 height:30
		hyperLink homeHref "" address:"https://rivanoor.info/2021/04/07/rbmultimat/" align:#center hoverColor:hl_c visitedColor:hl_c offset:[-20,0]
		on bt1 pressed do (
			local convert = if keyboard.shiftPressed then true else false
			if isSelected() then undo "rBMultiMat" on (				
				local oriMats=#(), mats=#(), excludedMats=#(), processMulti=false, matIDMod=#(),
				 	usedMatNames= for m in scenematerials where matchpattern m.name pattern:(ms_title+"*") collect m.name,
				 	matName=getUniqueName ms_title usedMatNames,
				 	objs=selection as array, oriObjs=#()
				for o in objs where (mat=o.material) != undefined and canconvertto o Editable_Poly do (
					if (findItem oriMats mat) == 0 and (findItem excludedMats mat) == 0 then (
						if classof mat == MultiMaterial then ( -- ask
							if not processMulti then (
								processMulti = qBox ("material \""+mat.name+"\" is a multimaterial. Condensed to new material?\nNo: discard this material and also its object.\nYes: reassign condensed ID.")
							)
							if processMulti then (append oriMats mat) else append excludedMats mat
						) else (append oriMats mat)
					)
					if (findItem oriMats mat)>0 then (
						if classof mat == MultiMaterial then (
							oIDs=GetNodeFacesByMatID o
							for i in oIDs do (if findItem mats mat[i[1]] == 0 then append mats mat[i[1]] )
							append oriObjs #(o, mat, oIDs)
						)
						else (
							if findItem mats mat == 0 then append mats mat
							append oriObjs #(o, mat)
						)
					)
				)
				if mats.count == 0 do return format "Can't find any material to process. Try again.\n"
				qsort mats compareNames
				objs = #() -- reset objs
				local newMat = meditMaterials[medit.GetActiveMtlSlot()] = multimaterial numsubs:mats.count materialList:mats name:matName
				if not convert then (max modify mode) else (max create mode)
				for o in oriObjs do with redraw off (
					-- format "%\n" o
					local obj=o[1], mat=o[2]
					if classOf mat == multiMaterial then (
						oIDs = o[3]
						if oIDs.count > 1 then (
							if not convert then (
								select obj
								addModifier obj (Edit_Poly name:matName)
								theObject = modPanel.getCurrentObject()
								subObjectLevel = 4
								for i in oIDs do (
									local matID= i[1], faceArr = i[2]
									max select none
									theObject.Select #Face faceArr
									theObject.SetOperation #SetMaterial
									n = findItem mats mat[matID]
									theObject.MaterialIDtoSet = n-1 -- 0base
									-- format "o:% -- f:% -- mats: %[%] -- mat: %[%]\n" obj.name faceArr mats[n].name n mat[matID].name matID
								)
								subObjectLevel = 0
							) else (
								converttoPoly obj
								for i in oIDs do (
									local matID= i[1], faceArr = i[2]
									n = findItem mats mat[matID]
									polyop.setFaceMatID obj faceArr n
								)
							)
						) else (
							n = findItem mats mat[oIDs[1][1]]
							matIDMod[n] = if matIDMod[n] == undefined then Materialmodifier materialid:n name:matName else matIDMod[n]
							addModifier obj matIDMod[n]
							if convert do converttoPoly obj
						)
					) else (
						n = findItem mats mat
						matIDMod[n] = if matIDMod[n] == undefined then Materialmodifier materialid:n name:matName else matIDMod[n]
						addModifier obj matIDMod[n]
						if convert do converttoPoly obj
					)
					append objs obj
					obj.material = newMat
				)
				
				if groupResultQ then ( groupResult = qbox "Group result?"; groupResultQ=false )
				if groupResult then ( group objs name:matName select:true; $.pivot.z=$.min.z ) else select objs


			) else format "Nothing is selected\n"
		)
		on bt1 rightclick do (
			local res = "---------------- "+rollTitle + " help --------------------\n\n"
			res += "Create multimaterial for selected object.\n"
			res += "Kinda similar with material created when attaching polys, only it works for objects.\n"
			res += "How it works:\n"
			res += "It collect materials on selected objects, append them to one multimaterial.\n"
			res += "Object without material will be discarded.\n"
			res += "If material is already multimaterial:\n"
			res += "	-. A confimation box whether to discard this material or not.\n"
			res += "	-. When material is discarded, its objects also discarded.\n"
			res += "	-. If object only has one ID, materialID will be added to stack.\n"
			res += "	-. If object has many ids, edit_Poly()  will be added to stack.\n"
			res += "	-. In fast mode (Shift+click), objects with multiple ids detected\n"
			res += "	   will be converted to ePoly. Be warned, all modifiers will be lost.\n\n\n"
			res += "Rivanoor Bren ©2021 ~ https://rivanoor.info\n"
			mBox res
		)
		on rBMultiMat_ELNLCE5tKhtTx8yq open do homeHref.text=" v"+ms_rel+"."+ ms_ver+"."+ms_rev
		on rBMultiMat_ELNLCE5tKhtTx8yq close do (
			rbRoll.iniDefNames=#("posX","posY")
			rbRoll.iniDefVals=#( (GetDialogPos rBMultiMat_ELNLCE5tKhtTx8yq).x, (GetDialogPos rBMultiMat_ELNLCE5tKhtTx8yq).y)
			rbRoll.INI "set"
		)
	)

	createDialog rBMultiMat_ELNLCE5tKhtTx8yq getDefIniVals[3] getDefIniVals[4] pos:[getDefIniVals[1], getDefIniVals[2]]
	format "% loaded\n" rolltitle
)