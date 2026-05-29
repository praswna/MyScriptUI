fn ScaleSelect = 
	(
	$.modifiers[Unwrap_UVW].selectFaces #{excluded_all_face_Arr[1]}
	$.modifiers[#unwrap_uvw].unwrap2.selectElement()
	$.modifiers[#unwrap_uvw].unwrap2.ScaleSelectedCenter 0.9 0
	)
get_mod = modPanel.getCurrentObject() as string
if get_mod == "Unwrap_UVW:Unwrap UVW"  then
(
	setWaitCursor()   
	uv_mod = $.modifiers[Unwrap_UVW]
	uv_mod.unwrap2.setTVSubObjectMode 3
	max select all
	all_face = uv_mod.getSelectedFaces() --getSelectedFaces()
	all_face_Arr = all_face as array
	exclud_face = #{}
	excluded_all_face_Arr =#(1)
	max select none

	for i=1 to all_face_Arr.count do
	(
		findItem_i = findItem excluded_all_face_Arr i
		if findItem_i != 0 then
		(
			ScaleSelect()
			exclud_face = join exclud_face (uv_mod.getSelectedFaces() )
			excluded_all_face = all_face - exclud_face
			excluded_all_face_Arr = excluded_all_face as array
		)
		else ( continue )
		max select none
	)
	uv_mod.selectOverlappedFaces()
	setArrowCursor()
)