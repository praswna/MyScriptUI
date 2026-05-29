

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
	
	version: 1.00
	
	changelog:
	*v1.00 - [2015/07/15] -----------------------------------------------------------------------------
	- Initial public release
	
	*/
	
	macroScript QuickSplineClone
	category: "0_RacoonScripts"
	(
		undo off (
			try(destroyDialog ::quickSplineCloneRoll)catch()
			quickSplineClone_iso_x = getinisetting "$plugcfg\\RacoonScripts.ini" "quickSplineClone" "pos_x" as integer
			quickSplineClone_iso_y = getinisetting "$plugcfg\\RacoonScripts.ini" "quickSplineClone" "pos_y" as integer
			
			maxClonesPerSpline = 500 -- Limit of instances per spline
			
			splineObjects = #()  -- splines where objects are placed to
			cloneObjects = #()  -- the original objects which are to be cloned and placed
			dataObjects = #()  -- the SplineCloneObj class instances
			collapsedShapes = #() -- when picked splines are primitives (rectangle, text, ...) they need to be cloned and collpased to a spline
			allNewObjs = #()  -- all generated instances (+hierarchies)
			
			fn DelCollapsedShapes =( -- delete the collapsed cloned shapes (if any)
				validShapes = for o in collapsedShapes where not isdeleted o collect o
				delete validShapes
			)
			
			fn CleanScene =(
				DelCollapsedShapes() -- clean all old collapsed shapes
				allNewObjs = for o in allNewObjs where not isdeleted o collect o -- clean the clones array from deleted objects
				delete allNewObjs -- delete all new instances
				dataObjects = #()  -- delete all SplineCloneObj class instances
			)
			
			fn collectChildren obj =( -- get all children (hierarchy) of obj
				collected = #()
				append collected obj
				if obj.children.count != 0 then(
					for o in obj.children do(
						join collected (collectChildren o)
					)
				)
				collected
			)
			
			struct SplineCloneObj (
				maxnode,  -- the shape object
				splineID,  -- the spline ID (which of the x splines in a shape)
				collapsedShape = undefined,  -- if the shape object is a primitive (rectangle, text etc), a collapsed copy is provided
				clones = #(),  -- the cloned max objects 
				lastCloneID = #(0),  -- the positions of the added clone in the cloneObjects array (to make sure no identical objects will be placed behind each other)
				
				
				fn cloneAndAppend id type =(  -- makes an instances/clone/reference and adds it to the clones list
					newInstance
					undo off (
						case type of( 
								1: maxops.clonenodes cloneObjects[id] cloneType:#copy actualNodeList:&c newNodes:&newInstance expandHierarchy:true
								2: maxops.clonenodes cloneObjects[id] cloneType:#instance actualNodeList:&c newNodes:&newInstance expandHierarchy:true
								3: maxops.clonenodes cloneObjects[id] cloneType:#reference actualNodeList:&c newNodes:&newInstance expandHierarchy:true
						)
					)
					join allNewObjs newInstance  -- append all new cloned instances (+hierarchies) to an array accessable everywhere in the script
					append clones newInstance[1]  -- append the clones instance (no hierarchy) to the local class holder
				),
				
				fn updateCL dist num lockFirst orient offset type rotationVal zUp =(  -- update method if some parameters are changed or objects are created on open
					if collapsedShape != undefined then maxnode = collapsedShape  -- if there is a collapsed copy: take that as maxnode
					
					allLns = getSegLengths maxnode splineID  -- get all lengts #(segments, ... , total length)
					totalLen = allLns[allLns.count]  -- total added length of the spline segments
					
					if num == 0 and dist != 0 then(  -- the "relative" mode
						num = floor (totalLen / dist)  -- number of clones 
						if num > maxClonesPerSpline then num = maxClonesPerSpline -- clamp number to threshold
						dist = num * dist -- new distance (total distance, first to last) = distance * number
					)
					if clones.count < num then(  -- if the provided object count is higher than the count of clones we already have
						for p = clones.count to num - 1 do(  -- loop through missing count...
							if cloneObjects.count == 1 then(  -- if there's only 1 object type to clone
								cloneAndAppend 1 type  -- ...and add new ones
								append lastCloneID 1  -- and set the lastcloneID
							)
							else(  -- if there's more than 1 different object to clone
								rndNum = random 1 cloneObjects.count  -- chose a random one out of the cloneObjects array 
								while rndNum == lastCloneID[lastCloneID.count] do rndNum = random 1 cloneObjects.count  -- if the chosen one is identical with the last one, try again
								cloneAndAppend rndNum type  -- then append it
								append lastCloneID rndNum -- and set the lastcloneID
							)
						)
					)
					else( -- if the count is lower or the same...
						while clones.count > num do(  -- if it's higher
							delete (collectChildren (clones[clones.count]))
							deleteItem clones clones.count  -- delete the elements in the 2 arrays
							deleteItem lastCloneID lastCloneID.count 
						)
					)
					
					-- following lines are for positioning the clones on the spline
					for cnt = 1 to clones.count do(  -- for each clone do..
						if dist > totalLen or dist == 0.0 then maxLen = totalLen else maxLen = dist  -- if the provided distance is bigger than the total length or zero set the maximum length to the spline length (= even distribution along the whole spline)
						current
						if lockFirst then(  -- function parameter
							if cnt == 1 then current = 0 else current = ((cnt - 1) as float) / (clones.count - 1.0)  -- this locks the first clone to the starting vertex of the spline
						)else(
							current = (cnt as float) / clones.count -- if not just space this evenly with the others somewhere on the spline (important for closed splines)
						)
						
						relPathPos = ((maxLen * current) / totalLen) -- the position of the clones in relative space (0-1)
						pos = interpCurve3D maxnode splineID relPathPos -- the absolute position in world space
						directionVec = tangentCurve3D maxnode splineID relPathPos 
						upVec = [0,0,1] -- the temporary upvector 
						sideVec = - (cross directionVec upVec) 
						
						if not zUp then(
							upVec =  cross directionVec sideVec
						)
						else(
							upVec =  [0,0,1] 
							directionVec =  cross sideVec upVec
							sideVec = - cross directionVec upVec
						)
						
						rotMatrix
						orgScale = clones[cnt].scale -- save the original scale
						case orient of (  -- different orientation if x , y or z is chosen for direction to look at
							1: rotMatrix = (matrix3 directionVec sideVec upVec (pos + (sideVec*offset)) )
							2: rotMatrix = (matrix3 directionVec upVec sideVec (pos + (sideVec*offset)) )
							3: rotMatrix =  (matrix3 sideVec upVec directionVec (pos + (sideVec*offset)) )
						)
						orthogonalize rotMatrix -- eliminate any skewing or scaling in the matrix
						clones[cnt].transform = rotMatrix  -- set the tranforms for the current clone
						in coordsys local rotate clones[cnt] (Eulerangles 0 0 rotationVal)
						clones[cnt].scale = orgScale -- reassign the original scale
						
						
						
					)				
				),
				
				fn clearClones =(  -- delete all clones and reset the properties
					try(
						for obj in clones do(
							delete (collectChildren obj)
						)
					)catch()
					clones = #()
					lastCloneID = #(0)
				)
			)
			
			fn splineFilt obj = (superclassof obj == Shape and classof obj != NURBSCurveshape)
			
			rollout quickSplineCloneRoll "QuickSplineClone" width:272 height:192(
				button pbtnShape "pick Shapes" width:120 height:28 across:2
				button pbtnObjs "pick Objects" width:120 height:28
				
				label lblMaxDist "Max distance:" pos:[8,46] width:68 height:16
				spinner spnDist "" pos:[76,46] width:72 height:16 range:[0.0, 999999999, 0.0] type:#worldunits
				label lblCount "Count:" pos:[158,46] width:36 height:16
				spinner spnCount "" pos:[192,46] width:72 height:16 range:[0, 10000, 20] type:#integer
				
				label lblSeed "Seed:" pos:[163,68] width:36 height:16
				spinner spnSeed "" pos:[192,68] width:72 height:16 range:[1, 10000, 1234] type:#integer
				label lblOffset "Offset:" pos:[156,92] width:36 height:16
				spinner spnOffset "" pos:[192,92] width:72 height:16 range:[-100000, 100000, 0] type:#worldunits
				checkbox chkLockFirst "Lock first to start" pos:[12,116] width:104 height:16 checked:true
				label lblRotation "Rotation:" pos:[146,116] width:45 height:16
				spinner spnRotOffset "" pos:[192,116] width:72 height:16 range:[-360.0, 360.0, 0] type:#float
				
				radioButtons rdoCloneType "" pos:[12,64] width:73 height:48 labels:#("Copy", "Instance", "Reference") columns:1 default:2
				radioButtons rdoOrientation "" pos:[104,64] width:30 height:48 labels:#("X", "Y", "Z") columns:1 default:1
				checkbox chkKeepUPvector "Force Z-up" pos:[12,136] width:104 height:16 checked:false
				
				button btnOK "OK" pos:[24,160] width:108 height:24
				button btnCancel "Cancel" pos:[140,160] width:108 height:24
				
				fn updateAll =(
					with redraw off (
						try(
							cmdPnlMode = getCommandPanelTaskMode()
							if cmdPnlMode != #create then setCommandPanelTaskMode #create 
							for elem in dataObjects do(
								elem.updateCL spnDist.value spnCount.value chkLockFirst.checked rdoOrientation.state spnOffset.value rdoCloneType.state spnRotOffset.value chkKeepUPvector.checked
							)
							setCommandPanelTaskMode cmdPnlMode 
							allNewObjs = for o in allNewObjs where not isdeleted o collect o  -- clean the clones array from deleted objects
						)catch(
							messageBox "Some objects may have been deleted or are invalid.\nThe script will now close." title:"Error occured!"
							DelCollapsedShapes()
							allNewObjs = for o in allNewObjs where not isdeleted o collect o
							delete allNewObjs
							destroyDialog quickSplineCloneRoll
						)
					)
				)
				
				
				fn StartDistribution =(  -- create the SplineCloneObj class instances (called when spline or object selections are changed)
					seed spnSeed.value
					
					if cloneObjects != undefined and cloneObjects.count != 0 then(
						for obj in splineObjects do(
							needsCollapsedShape = false
							shapCnt = try(  -- needed because Spline texts or e.g. rectangles etc cannot be accessed with numsplines
								numSplines obj
							)catch(   -- if primitive
								needsCollapsedShape = true  
								clpsd = copy obj  -- copy the object
								convertToSplineShape clpsd  -- covert it to a editable spline
								clpsd.ishidden = true  -- hide it
								clpsd.name = clpsd.name + "_SCRIPTCOPY"  -- name it 
								append collapsedShapes clpsd  -- append it to a collecting list
								numSplines clpsd  -- return the number of sub splines
							)  -- if the method does not work, just return spline id 0 (e.g. rectangles or other base objects)
							for splID = 1 to shapCnt do(
								if needsCollapsedShape then(
									append dataObjects (SplineCloneObj obj splID (collapsedShapes[collapsedShapes.count]))  -- if orig shape is a primitve, also provide the copy
								)else(
									append dataObjects (SplineCloneObj obj splID)   -- create a class instance for each selected shape and each spline in that object
								)
							)
						)
						updateAll()
					)
				)
				
				
				on pbtnShape pressed do(  -- when shape selection is changed
					CleanScene()
					splineObjects = selectByName title:"Select splines" filter:splineFilt
					StartDistribution()
				)
				on pbtnObjs pressed do( -- when object selection is changed
					CleanScene()
					cloneObjects = selectByName title:"Select nodes to clone"
					StartDistribution()  
				)
				
				on spnDist changed arg do updateAll()
				on spnCount changed arg do updateAll()
				on spnOffset changed arg do updateAll()
				on spnRotOffset changed arg do updateAll()
				on chkLockFirst changed state do updateAll()
				on chkKeepUPvector changed state do updateAll()
				on rdoOrientation changed state do updateAll()
				on rdoCloneType changed state do (
					for elem in dataObjects do elem.clearClones()
					updateAll()
				)
				
				on spnSeed changed arg do(
					seed arg
					for elem in dataObjects do elem.clearClones()
					updateAll()
				)
				
				on btnOK pressed do(
					selectionSets["quickSplineClone"] = allNewObjs  -- make a selection set of all created instances
					DelCollapsedShapes()  -- delete collapsed shape copies
					destroyDialog quickSplineCloneRoll
				)
				
				on btnCancel pressed do( 
					CleanScene()
					destroyDialog quickSplineCloneRoll
				)
				
				on quickSplineCloneRoll close do(
					setinisetting "$plugcfg\\RacoonScripts.ini" "quickSplineClone" "pos_x" ((GetDialogPos quickSplineCloneRoll).x  as string)
					setinisetting "$plugcfg\\RacoonScripts.ini" "quickSplineClone" "pos_y" ((GetDialogPos quickSplineCloneRoll).y  as string)
				)
			)
			
			
			createDialog quickSplineCloneRoll pos:[quickSplineClone_iso_x, quickSplineClone_iso_y]
		)
	)
)





