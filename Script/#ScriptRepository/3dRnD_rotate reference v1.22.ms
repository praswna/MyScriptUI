/*
-- Rotate Reference --
-- Copyright : © 2009-2021  3D | R.n.D, All rights reserved
-- Author    : Bayan Al Safadi
-------------------------------------

--This Script will allow you to Rotate and Move an object based on two source picks to a destination two picks similar to align command in autocad !

-- Run script or drag and drop to 3ds max, then go to customize user interface and assign it as keyboard shortcut or quad menu under  "3D_RnD"  Category 

--it works with :
		- Single objects selected
		- Multiple objects selected
		- Groups
		- Vertices, edges, polygons and elements inside editable poly object
		- Vertices, edges, polygons and elements inside edit_poly modifier
		- Vertices, edges, faces,  polygons and elements inside editable mesh object
		- Vertices, segments, splines inside editable_spline object
		
-- choose a method from above (single object, multi objects, groups .... etc ) and apply script then pick two starting points then pick two destination points ( you can use snap ).

-- its possible to skip the 1st destination point which will use the 1st source point instead !

-- You can work on which view you want, however the perspective and ortho view will work like top view.

-- Version   : 1.22

--this software is provided on an "as is" basis, without warranty of any kind, express or implied, including without limitation, any implied warranties of merchantability,

--the entire risk as to the quality and performance of the software is borne by you, and it is your responsibility to ensure that it does what you require it to do prior to using it

--the author is not responsible for any indirect, special, incidental, or consequential damages of any character including, without limitation, damages for loss of goodwill,

--work stoppage, computer failure or malfunction, or any and all other commercial damages or losses.

------------------------------------- */
macroScript rotate_reference category:"3D_RnD" tooltip:"Rotate Reference" buttontext:"Rotate Reference"
(

 viewtest =  (
	view = viewport.getType ()
	
	if view == #view_top or \
		view == #view_bottom or \
		view == #view_persp_user or \	
		view == #view_iso_user or \
		view == #view_spot or \
		view == #view_camera or \
		view == #view_shape or \
		view == #view_grid do (
			vtest1 = 0
			
			
			
		)
	if view == #view_right or \
		view == #view_left do (
			vtest1 = 1
			
			

		)	
	
		if view == #view_front or \
		view == #view_back do (
			vtest1 = 2
			
		
			

		)		
		
		
	)
	
fn angl vec = (
	
	if vtest1 == 0 do (
		vv1 = 1
		vv2 = 2
	)
	if vtest1 == 1 do (
		vv1 = 2
		vv2 = 3
	)
	if vtest1 == 2 do (
		vv1 = 1
		vv2 = 3
	)
	---------------------------------------------------------------
	if 	vec[vv1] == 0 and \
		vec[vv2] == 0 do
	return 0
	
	if 	vec[vv1] > 0 and \
		vec[vv2] == 0 do
	return 0
	
	if 	vec[vv1] == 0 and \
		vec[vv2] > 0 do
	return 90
	
	if 	vec[vv1] < 0 and \
		vec[vv2] == 0 do
	return 180
	
	if 	vec[vv1] == 0 and \
		vec[vv2] < 0 do
	return 270
	----------------------------------------------------------------
	
	if 	vec[vv1] > 0 and \
		vec[vv2] > 0 do
	(
		veca1 = vec[vv2]/vec[vv1]
			veca = atan veca1
			return veca
		
	)
	
	if 	vec[vv1] < 0 and \
		vec[vv2] > 0 do
	(
		veca1 = vec[vv2]/vec[vv1]
			veca2 = atan veca1
			veca = veca2 + 180
			return veca
		
	)
	
	if 	vec[vv1] < 0 and \
		vec[vv2] < 0 do
	(
		veca1 = vec[vv2]/vec[vv1]
			veca2 = atan veca1
			veca = veca2 + 180
			return veca
		
	)
	
	if 	vec[vv1] > 0 and \
		vec[vv2] < 0 do
	(
		veca1 = vec[vv2]/vec[vv1]
			veca2 = atan veca1
			veca = veca2 + 360
			return veca
		
	)
	
	
	
)

fn find_upper_grp obj=
	(
		parent = obj.parent
		if parent != undefined then (
			if isGroupHead parent == true and \ 
		isOpenGroupHead parent == false then (
			
			return find_upper_grp parent
		)
		else return obj
		)
		else (
			
			return obj
		)
	)
	
fn get_knots_by_spline thespline = (
	
	selsp = getSplineSelection  thespline
	kntsel  = #()
	for i in selsp do (
		num = numknots thespline i
					
					
						for ii = 1 to num do (
						knttemp = #()
					 append knttemp i
					 append knttemp ii
					 append kntsel knttemp)
		)
	return kntsel 
	)
fn get_knots_by_segment thespline =(
			kntsel  = #()
			tempknot = #()
			num = numSplines thespline 
			for spl = 1 to num do (
				segs = getSegSelection thespline spl
				for i in segs do (
					 knttemp = #()
					try (
					a = tempknot[1][1] as integer
					b = tempknot[1][2] as integer )
					catch ()
					--format " a:% spl:% | b:% i:% | tempknot:%\n" a spl b i tempknot

					if (not (a ==  spl and b == i) or tempknot.count == 0 ) do (
					--print "approved"
					 append knttemp spl
					 append knttemp i
					 append kntsel knttemp
						)
					tempknot = #()
				 	 knttemp = #()
					 append knttemp spl
					 append knttemp (i + 1)
					 append kntsel knttemp
					append tempknot  knttemp
					)
				closed = isClosed thespline spl 
				
					if closed do (
						last = kntsel.count
						deleteItem kntsel last
						)
				)
		
		return kntsel 
		)
	-------------------------------------------text functions----------------------------------------------
global txt = ""

global a = [0,0,0]
global b = [0,0,0]
global a2 = [0,0,0]
global b2 = [0,0,0]

	fn fbtext  =
(
  gw.setTransform (matrix3 1)
gw.hText  [5,5,0] txt color:yellow
  gw.enlargeUpdateRect #whole  
)
	fn ptxt1 = 
	(
		  gw.setTransform (matrix3 1)

gw.Marker a #plusSign
gw.Text  a "1st src" color:yellow
  gw.enlargeUpdateRect #whole  
	)
		fn ptxt2 = 
	(
		  gw.setTransform (matrix3 1)

gw.Marker b #plusSign
gw.Text  b "2nd src" color:yellow
  gw.enlargeUpdateRect #whole  
	)
			fn ptxt3 = 
	(
		  gw.setTransform (matrix3 1)

gw.Marker a2 #plusSign
gw.Text  a2 "1st des" color:yellow
  gw.enlargeUpdateRect #whole  
	)
	
	
	-------------------------------------------text functions----------------------------------------------
	
	-------------------------------------------pick points------------------------------------------------------
	fn pickpoints = (
			
	
	txt = "Pick 1st point of source position"
	registerRedrawViewsCallback fbtext
		b = undefined 
		a2 = undefined
		b2 = undefined
		a = pickpoint snap:#3d
		
	
	
	
		if classof a == point3 do (
			txt = "Pick 2nd point of source position"
			registerRedrawViewsCallback fbtext
			registerRedrawViewsCallback ptxt1
			
			b = pickpoint snap:#3d rubberBand:a
			
			
		)
	
		
	
		if classof b == point3 do (
			txt = "Pick 1st point of destination position or right click to use same source point"
			registerRedrawViewsCallback fbtext
			registerRedrawViewsCallback ptxt2
			
			a2 = pickpoint snap:#3d
						
			
		)
	
		if classof a2 != point3 do (
			if classof b == point3 do (
				a2 = a)
			)
			
		
	
		if classof a2 == point3 do (
			txt = "Pick 2nd point of destination position"
			registerRedrawViewsCallback fbtext
			registerRedrawViewsCallback ptxt3
			
			b2 = pickpoint snap:#3d rubberBand:a2
			
		)
	
			
		points_array = #(a,b,a2,b2)
		return points_array
	)
	
	-------------------------------------------pick points------------------------------------------------------
	
obj = undefined 

		--------------------------pick object---------------------------------
		if selection.count == 0 do
		(
			meth = 0
	txt = "Pick one object "
	registerRedrawViewsCallback fbtext
	global obj1 = pickobject()
		if obj1 != undefined do
		(
			obj = find_upper_grp obj1
			
		)
		)
		--------------------------pick object---------------------------------
		
		
		-------------------------one selected---------------------------------
		if selection.count == 1 do
		(
			
			
			----------------------normal method-----------------------------
		if subObjectLevel == undefined or subObjectLevel ==  0 then
				(

						meth = 0
						obj = selection as array
				)
			--------------------------------------------------------------------
					else (
						
						try (ind = modPanel.getModifierIndex $ (modPanel.getCurrentObject()))
							catch (ind = 1)
						themod = (modPanel.getCurrentObject ()) as string
						obj = #()
						------------------------------ editable poly method---------------------
						if themod == "Editable Poly" and subObjectLevel == 1 do (
						

						meth = 1
						obj = (polyop.getVertSelection $ ) as array
							
							
						)
						if themod == "Editable Poly" and ( subObjectLevel == 2 or subObjectLevel == 3) do (
							

						meth = 1
						obj = (polyop.getVertsUsingEdge  $ #selection ) as array
							
						)
						if themod == "Editable Poly" and ( subObjectLevel == 4 or subObjectLevel == 5) do (
							

						meth = 1
						obj = (polyOp.getVertsUsingFace $ #selection ) as array
						
						)
						
						------------------------------editable poly method---------------------
						------------------------------editpoly method--------------------------
						if themod ==  "Edit_Poly:Edit Poly" do (
						
						
						$.modifiers[ind].ConvertSelection  #CurrentLevel #Vertex 
						obj = ($.modifiers[ind].GetSelection #Vertex ) as array 
						meth = 2
						
						)
					
						------------------------------editpoly method--------------------------
						
						------------------------------editable mesh method---------------------
						if (themod == "Editable Mesh" and subObjectLevel == 1)  do (
						

						meth = 3
						obj = (getVertSelection $) as array
						
						)
						if (themod == "Editable Mesh" and subObjectLevel == 2)  do (
							

						meth = 3
						obj = (meshop.getVertsUsingEdge $ #selection) as array
							
						)
						if (themod == "Editable Mesh" and (subObjectLevel == 3 or subObjectLevel == 4 or subObjectLevel == 5)) do (
							

						meth = 3
						obj = (meshop.getVertsUsingFace $ #selection) as array
							
						)
						------------------------------editable mesh method--------------------
						------------------------------editmesh-----------------------------------
						if themod == "Edit_Mesh:Edit Mesh" do (
						
						obj = undefined 
						
						messageBox "can't work on Edit_Mesh Modifier!"
							
							
						)
						
						
						------------------------------editmesh-----------------------------------
 						------------------------------editablespline----------------------------------
						
						if (themod == "Editable Spline" or themod == "Line") do
						(
							
						sub = subObjectLevel 
						curmod = modPanel.getCurrentObject()
						curmodnme = curmod as string
						modPanel.addModToSelection (Edit_Spline ()) ui:on
						nummod = $.modifiers.count
						maxOps.CollapseNodeTo $ nummod true
						modPanel.setCurrentObject $.baseobject
							
						subObjectLevel = sub
						if sub == 1  do (
						
						
						meth = 4
						kntsel  = #()
						num = numSplines $
						for st = 1 to (num) do
							 (
							sel = getKnotSelection $ st
								if sel.count != 0 do(
								
									for i in sel do (
										knttemp = #()
								 append knttemp st
								 append knttemp i
								 append kntsel knttemp))
								 
							 )
					obj = kntsel
						
						)
						
						if  sub == 2  do (
						
						meth = 4
						obj = get_knots_by_segment $
						)
						
						if sub == 3  do (
						
						meth = 4
						obj = get_knots_by_spline $
						)
					)
						------------------------------editablespline----------------------------------  
						------------------------------editspline----------------------------------
					
						if themod == "Edit_Spline:Edit Spline"  do (
							obj = undefined 
						
						messageBox "can't work on Edit_Spline Modifier!"
							)
/*						if (ClassOf $.modifiers[ind] == Edit_Spline and subObjectLevel == 1)  do (
						--print "editespline meth 4-1"
						meth = 4
						kntsel  = #()
						num = numSplines $.modifiers[ind]
						for st = 1 to (num) do
							 (
							sel = getKnotSelection $.modifiers[ind] st
								if sel.count != 0 do(
								
									for i in sel do (
										knttemp = #()
								 append knttemp st
								 append knttemp i
								 append kntsel knttemp))
								 
							 )
					obj2 = kntsel
						format "editespline meth 4-1: %\n" obj2
						)
						
						if (ClassOf $.modifiers[ind] == Edit_Spline and subObjectLevel == 2)  do (
						modPanel.setCurrentObject $.modifiers[ind]
						--print "editspline meth 4-2"
						meth = 4
						obj2 = get_knots_by_segment $
						format "editespline meth 4-2: %\n" obj2
						)
						
						if (ClassOf $.modifiers[ind] == Edit_Spline and subObjectLevel == 3)  do (
						modPanel.setCurrentObject $.modifiers[ind]
						--print "editspline meth 4-3"
						meth = 4
						obj2 = get_knots_by_spline $
						format "editespline meth 4-3: %\n" obj2
						)
						------------------------------editspline---------------------------------- 
						*/
						
					)
			
	 

		)
		-------------------------one selected---------------------------------
		
		
		-------------------------bunch selected-------------------------------
		if selection.count > 1 do
		(
			meth = 0
			obj = #()
			obj = selection as array 
	

	for i = obj.count to 1 by -1 do (
	if  isGroupMember obj[i] == true and \ 
		isOpenGroupMember obj[i] == false then 
		(
			deleteitem obj i
		)
		else  (
	if  isGroupHead obj[i] == true and \ 
		isOpenGroupHead obj[i] == true do 
		(
			deleteitem obj i
		)
		)
	)
	--print obj
		)
		-------------------------bunch selected-------------------------------

	if obj != undefined do (
	
	points = pickpoints()
		if classof points[1] == point3 and classof points[2] == point3 and classof points[3] == point3 and classof points[4] == point3 do
		(
		v1=points[2]-points[1]
			v1r = angl v1
			
			----------------------------------------
			if vtest1 == 0 do (
			v1d = distance [points[1][1],points[1][2],0]  [points[2][1],points[2][2],0]
			)
			if vtest1 == 1 do (
			v1d = distance [0,points[1][2],points[1][3]]  [0,points[2][2],points[2][3]]
			)
			if vtest1 == 2 do (
			v1d = distance [points[1][1],0,points[1][3]]  [points[2][1],0,points[2][3]]
			)
			
			----------------------------------------
			v2=points[4]-points[3]
			v2r = angl v2
			
			---------------------------------------
			if vtest1 == 0 do (
			v2d = distance [points[3][1],points[3][2],0]  [points[4][1],points[4][2],0]
			)
			if vtest1 == 1 do (
			v2d = distance [0,points[3][2],points[3][3]]  [0,points[4][2],points[4][3]]
			)
			if vtest1 == 2 do (
			v2d = distance [points[3][1],0,points[3][3]]  [points[4][1],0,points[4][3]]
			)
			
			---------------------------------------
			vrot1 = v2r - v1r
			
			vmove1 = points[3]-points[1]
			---------------------------------------
			if vtest1 == 0 do (
			vmove = [vmove1[1],vmove1[2],0]
			)
			if vtest1 == 1 do (
			vmove = [0,vmove1[2],vmove1[3]]
			)
			if vtest1 == 2 do (
			vmove = [vmove1[1],0,vmove1[3]]
			)
			
			
		
			
			------------------------------------
			
			
			if vtest1 == 0 do (
			vrot = eulerangles 0 0 vrot1
			)
			if vtest1 == 1 do (
			vrot = eulerangles ( vrot1) 0 0 
			)
			if vtest1 == 2 do (
			vrot = eulerangles 0 (-1 * vrot1) 0
			)
			
			------------------------------------
			
			orig = points[1]
			------------------------------------
			if vtest1 == 0 do (
			matrixx = matrix3 [1,0,0] [0,1,0] [0,0,1] [orig[1],orig[2],0]
			)
			if vtest1 == 1 do (
			matrixx = matrix3 [1,0,0] [0,1,0] [0,0,1] [0,orig[2],orig[3]]
			)
			if vtest1 == 2 do (
			matrixx = matrix3 [1,0,0] [0,1,0] [0,0,1] [orig[1],0,orig[3]]
			)
			------------------------------------
			matrixx2 = matrix3 [1,0,0] [0,1,0] [0,0,1] [orig[1],orig[2],orig[3]]


			--------------------------method 0---------------------------
				if meth == 0 do (
				in coordsys matrixx about coordsys rotate obj vrot
				move obj vmove
			) 
			--------------------------method 0---------------------------
			--------------------------method 1---------------------------
			if meth == 1 do (
				for v in obj do
					(
						in coordsys matrixx
						vertex_position = (polyOp.getVert $ v) 
						--------------------------------------------------------
						if vtest1 == 0 do (
						RotateZzz = (rotateZMatrix vrot1) * matrixx
						)
						if vtest1 == 1 do (
						RotateZzz = (rotateXMatrix  vrot1) * matrixx 
						)
						if vtest1 == 2 do (
						RotateZzz = (rotateYMatrix (-1 * vrot1)) * matrixx 
						)
						
						--------------------------------------------------------
						polyOp.setVert $ v (vertex_position * RotateZzz)
					)
					
				
					polyop.moveVert $ obj vmove
				
				
				
				
			)
			--------------------------method 1---------------------------
			--------------------------method 2---------------------------
			
			if meth == 2 do (
				so = ($.modifiers[ind].GetVertex  obj[1]) 
				
				
				-----------------------------------
				if vtest1 == 0 do (
						matrixx3 = matrix3 [1,0,0] [0,1,0] [0,0,1] [orig[1],orig[2],so[3]]
						)
				if vtest1 == 1 do (
						matrixx3 = matrix3 [1,0,0] [0,1,0] [0,0,1] [so[1],orig[2],orig[3]]
						)
				if vtest1 == 2 do (
						matrixx3 = matrix3 [1,0,0] [0,1,0] [0,0,1] [orig[1],so[2],orig[3]]
						)		
				------------------------------------
				
				$.modifiers[ind].RotateSelection vrot axis:matrixx
				$.modifiers[ind].Commit ()
				--$.modifiers[ind].ScaleSelection vscale axis:matrixx3
				--$.modifiers[ind].Commit ()
				$.modifiers[ind].MoveSelection vmove axis:matrixx
				$.modifiers[ind].Commit ()
			)
			--------------------------method 2---------------------------
			--------------------------method 3---------------------------
			
			if meth == 3 do (
				for v in obj do
					(
						in coordsys matrixx
						vertex_position = (meshop.getVert $ v) 
						--------------------------------------------------------
						if vtest1 == 0 do (
						RotateZzz = (rotateZMatrix vrot1) * matrixx
						)
						if vtest1 == 1 do (
						RotateZzz = (rotateXMatrix  vrot1) * matrixx 
						)
						if vtest1 == 2 do (
						RotateZzz = (rotateYMatrix (-1 * vrot1)) * matrixx 
						)
						
						--------------------------------------------------------
						meshop.setVert $ v (vertex_position * RotateZzz)
					)
					
					/* so = (meshop.getVert $ obj[1]) 
					
						for n in obj do
					(
						-----------------------------------
						if vtest1 == 0 do (
						matrixx3 = matrix3 [1,0,0] [0,1,0] [0,0,1] [orig[1],orig[2],so[3]]
						)
						if vtest1 == 1 do (
						matrixx3 = matrix3 [1,0,0] [0,1,0] [0,0,1] [so[1],orig[2],orig[3]]
						)
						if vtest1 == 2 do (
						matrixx3 = matrix3 [1,0,0] [0,1,0] [0,0,1] [orig[1],so[2],orig[3]]
						)
						------------------------------------
						in coordsys matrixx3 
						vertex_position = (meshop.getVert $ n) 
						
						
					
						scalemmm = (scalematrix vscale) * matrixx3
						
						meshop.setVert $ n (vertex_position * scalemmm)
					) */
					meshop.moveVert $ obj vmove
				
				
				
				
			)
			--------------------------method 3---------------------------
			--------------------------method 4---------------------------
			if meth == 4 do (
						with undo on (


					
						
						
								for v in obj do
					(
						in coordsys matrixx
						vertex_position = (getKnotPoint $ v[1] v[2])---point A Coordinates) 
						in coordsys matrixx
						invec_pos = (getInVec $ v[1] v[2])
						in coordsys matrixx
						outvec_pos = (getoutVec $ v[1] v[2])
						--------------------------------------------------------
						if vtest1 == 0 do (
						RotateZzz = (rotateZMatrix vrot1) * matrixx
						)
						if vtest1 == 1 do (
						RotateZzz = (rotateXMatrix  vrot1) * matrixx 
						)
						if vtest1 == 2 do (
						RotateZzz = (rotateYMatrix (-1 * vrot1)) * matrixx 
						)
						
						--------------------------------------------------------
						setKnotPoint  $ v[1] v[2] (vertex_position * RotateZzz)
						setInVec  $ v[1] v[2] (invec_pos * RotateZzz)
						setoutVec  $ v[1] v[2] (outvec_pos * RotateZzz)
							
						
					)
						--so =	getKnotPoint $ obj[1][1] obj[1][2]
					
					
/* 						for n in obj do
					(
						-----------------------------------
						if vtest1 == 0 do (
						matrixx3 = matrix3 [1,0,0] [0,1,0] [0,0,1] [orig[1],orig[2],so[3]]
						)
						if vtest1 == 1 do (
						matrixx3 = matrix3 [1,0,0] [0,1,0] [0,0,1] [so[1],orig[2],orig[3]]
						)
						if vtest1 == 2 do (
						matrixx3 = matrix3 [1,0,0] [0,1,0] [0,0,1] [orig[1],so[2],orig[3]]
						)
						------------------------------------
						in coordsys matrixx3 
						vertex_position = (getKnotPoint $ n[1] n[2]) 
						in coordsys matrixx3 
						invec_pos = (getInVec $ n[1] n[2])
						in coordsys matrixx3 
						outvec_pos = (getoutVec $ n[1] n[2])
						
					
						scalemmm = (scalematrix vscale) * matrixx3
						setKnotPoint  $ n[1] n[2] (vertex_position * scalemmm)
						setInVec  $ n[1] n[2] (invec_pos * scalemmm)
						setoutVec  $ n[1] n[2] (outvec_pos * scalemmm)
					)  */
					
					for m in obj do (
						vertex_position = (getKnotPoint $ m[1] m[2])
						invec_pos = (getInVec $ m[1] m[2])
						outvec_pos = (getoutVec $ m[1] m[2])
						
						--print vertex_position
						--print vmove
						
						vertex_positionnew = vertex_position + vmove
						invec_posnew = invec_pos + vmove
						outvec_posnew = outvec_pos + vmove
						setKnotPoint  $ m[1] m[2] vertex_positionnew
						setInVec  $ m[1] m[2] invec_posnew
						setoutVec  $ m[1] m[2] outvec_posnew
						)
					
					
				
			)
			updateShape $
			forceCompleteRedraw()
			)
			--------------------------method 4---------------------------
		))
	
	
	(
		
			txt = "thank you"
	unregisterRedrawViewsCallback  fbtext
	unregisterRedrawViewsCallback  ptxt1
	unregisterRedrawViewsCallback  ptxt2
	unregisterRedrawViewsCallback  ptxt3
	--unregisterRedrawViewsCallback  ptxt4
 
		
	)
	
)