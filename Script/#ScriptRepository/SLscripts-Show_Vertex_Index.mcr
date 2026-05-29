macroScript Show_Vertex_Index
	category:"0_SLscripts"
	buttontext:"ShowVertexI"
	toolTip:"Show selected vertices' index in the viewport"
(
	local VertexIndexShow = false
	local lastviewport
	global Laca_callbacks
	global redrawscr_laca()
	
	fn redrawscr_laca = gw.updatescreen()

	fn VertexShow = (
		try (
			if viewport.activeViewport != lastviewport do (
				completeredraw()
				lastViewport = viewport.activeViewport 
			)
			if (selection.count == 1) and ((classof $.baseobject == Editable_Mesh) or (classof $.baseobject == Editable_Poly)) then
			(
				gw.setTransform (matrix3 1)
				if (classof $ == Editable_Mesh) then
					for gw_i in (getvertselection $) do
						gw.wtext ((gw.wTransPoint (getvert $ gw_i)) + [5,-5,0]) (gw_i as string) color:[231,217,55]
				else
					for gw_i in (polyop.getvertselection $.baseobject) do
						gw.wtext ((gw.wTransPoint (polyop.getvert $ gw_i)) + [5,-5,0]) (gw_i as string) color:[231,217,55]
				gw.enlargeupdaterect #whole
			)
		)
		catch()
	)
	
	on ischecked return VertexIndexShow
	
	on Execute do (
		if VertexIndexShow then (
			Laca_callbacks -= 1
			unregisterRedrawviewscallback VertexShow
			if Laca_callbacks == 0 then unregisterRedrawViewsCallback redrawscr_laca
		)
		else (
			if Laca_callbacks != undefined then Laca_callbacks += 1
			if Laca_callbacks == undefined then Laca_callbacks = 1
			registerRedrawviewscallback VertexShow
			unregisterRedrawViewsCallback redrawscr_laca
			registerRedrawviewsCallback redrawscr_laca
		)
		VertexIndexShow = not VertexIndexShow
		forcecompleteredraw()
		updateToolbarbuttons()
	)
)
