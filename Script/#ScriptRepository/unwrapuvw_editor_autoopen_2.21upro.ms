/*
created		2015-05-21
modified	2016-05-11
Author: Nikolay Litvinov
There is no need to take care in the modifer UnwrapUVW to disable IgnoreBackFaceCull.
And automatically enable UV Editor
1)Assigns unwrap UVW
2)Disables IgnoreBackFaceCull off
3)Entry in the UV Editor
4)Set subobjectLevel = polygons
5)Enables Freeform Mode transformations

*/
macroScript UnwrapUVW_Editor_AutOOpen
	Category:"Niklit Scripts"
	Tooltip:"UnwrapUVW Editor AutOOpen"

(
if not keyboard.escPressed then
	(
	global gco
	fn gco_fn = (gco=modPanel.getCurrentObject())
	fn FN_Unwrap_Editor=(
	gco_fn()
	gco.setIgnoreBackFaceCull off
	gco.edit()
	gco.unwrap.move()
	gco.unwrap2.setFreeFormMode on
	gco.setTileMapBrightness 0.6
	)


	if selection.count>0 do
		(
	geom=(for i in selection where superclassof i==GeometryClass collect i)
	clearselection()
	select geom

		gco_fn()
		if classof gco!=Unwrap_UVW
		then
				if ( (getfaceselection selection[1].mesh).numberset==0 and subobjectlevel==4 or subobjectlevel==5)
				then (
					--subobjectlevel=0;
					try (modPanel.addModToSelection (Unwrap_Pro ()) ui:on) catch (modPanel.addModToSelection (Unwrap_UVW ()) ui:on); 
					gco_fn(); 
					FN_Unwrap_Editor(); 
					--subobjectlevel=1
					if gco.getCurrentMap()!=3 do gco.setCurrentMap 3
					)
				else
				(
					geomSet=For obj in selection where superclassof obj == GeometryClass collect obj
					clearSelection(); select geomSet; 
					try (modPanel.addModToSelection (Unwrap_Pro ()) ui:on) catch (modPanel.addModToSelection (Unwrap_UVW ()) ui:on)
					gco_fn() -- update gco for Unwrap modifier
					FN_Unwrap_Editor()
					--subobjectlevel=1
					if gco.getCurrentMap()!=3 do gco.setCurrentMap 3
				)
		else (
				FN_Unwrap_Editor()
				--subobjectlevel=1
				if gco.getCurrentMap()!=3 do gco.setCurrentMap 3
			 )
		)
	)
	else
	(
	gco=modPanel.getCurrentObject()
	if classof gco!=Uvwmap
	then
		(
		if subobjectlevel==4 or subobjectlevel==5 then
		(
		modPanel.addModToSelection (Uvwmap ()) ui:on
		gco=modPanel.getCurrentObject()
				fn UVWgizmoAllign_fn=(
				subobjectlevel=1
				mtx=gco.Gizmo.transform
				mtx.row1=-(inverse(getViewTM())).row1
				mtx.row2=-(inverse(getViewTM())).row2
				mtx.row3=	(inverse(getViewTM())).row3
				gco.Gizmo.transform=mtx
				UIAccessor.PressButton (for i in (windows.getChildrenHWND (windows.getDesktopHWND())) where i[5]=="Fit" do exit with i[1])
				mtx=undefined
				)
		UVWgizmoAllign_fn()
		)
		else
			(
			modPanel.addModToSelection (Uvwmap ()) ui:on
			fco= modPanel.getCurrentObject()
			max modify mode
			subobjectlevel=1
			(
				with redraw off
				(
					BBo=nodeGetBoundingBox selection[1] (matrix3 1)
					xBB=BBo[2].x-BBo[1].x
					yBB=BBo[2].y-BBo[1].y
					zBB=BBo[2].z-BBo[1].z

					xOrder=(xBB<yBB and xBB<zBB)
					yOrder=(yBB<xBB and yBB<zBB)
					zOrder=(zBB<xBB and zBB<yBB)

					case of
					(
					xOrder:fco.axis = 0
					yOrder:fco.axis = 1
					zOrder:fco.axis = 2
					)
				)
			)
			UIAccessor.PressButton (for i in (windows.getChildrenHWND (windows.getDesktopHWND())) where i[5]=="Fit" do exit with i[1])
			max rotate
			)
		)
	else (
			fn UVWgizmoAllign_fn=(
				subobjectlevel=1
				mtx=gco.Gizmo.transform
				mtx.row1=-(inverse(getViewTM())).row1
				mtx.row2=-(inverse(getViewTM())).row2
				mtx.row3=	(inverse(getViewTM())).row3
				gco.Gizmo.transform=mtx
				UIAccessor.PressButton (for i in (windows.getChildrenHWND (windows.getDesktopHWND())) where i[5]=="Fit" do exit with i[1])
				mtx=undefined
				)
		UVWgizmoAllign_fn()
		)
	)
)