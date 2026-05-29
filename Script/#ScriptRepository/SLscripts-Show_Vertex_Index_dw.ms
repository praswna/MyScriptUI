

try (destroydialog VertexIndexShow_Rollout) catch()
rollout VertexIndexShow_Rollout "VertexIndexShow" 
(
	

local VertexIndexShow = false
local lastviewport
	
group"VertexIndexShow"
(
	label 'tri_count_lbl' ""
	button 'on_btn' "on"  width:134 height:28 align:#left
	button 'off_btn' "off"  width:134 height:28 align:#left
)


on VertexIndexShow_Rollout open do (	tri_count_lbl.text = ($.mesh.numfaces as string))




on on_btn pressed do
(
	if $.mesh.numfaces < 10000 then 
	(
		modPanel.setCurrentObject $.baseObject
		subObjectLevel = 1
		max select all
			
		global VertexShow
		UnregisterRedrawViewsCallback
		fn VertexShow = 
		(
			try
			(
				if viewport.activeViewport != lastviewport do 
				(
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
		RegisterRedrawViewsCallback VertexShow
		gw.UpdateScreen()
	)
	else messagebox "Select some object first!" title:"Warning" beep:off 
)


	
on off_btn pressed do
	(
		UnregisterRedrawViewsCallback VertexShow
		gw.UpdateScreen()
	)
	
)
createdialog VertexIndexShow_Rollout  style:#(#style_toolwindow, #style_sysmenu) 
-- macros.run "0_SLscripts" "Show_Vertex_Index"
