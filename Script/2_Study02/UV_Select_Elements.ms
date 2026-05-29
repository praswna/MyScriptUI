-- $.modifiers[Unwrap_UVW].vertToEdgeSelect()

$.modifiers[Unwrap_UVW].unwrap2.setTVSubObjectMode 3
max select all
all_face = $.modifiers[Unwrap_UVW].getSelectedFaces() --getSelectedFaces()
all_face_Arr = all_face as array

$.modifiers[Unwrap_UVW].selectFaces #{all_face_Arr[1]}
$.modifiers[#unwrap_uvw].unwrap2.selectElement()

sel_ele = $.modifiers[Unwrap_UVW].getSelectedFaces()
all_face2 = all_face - sel_ele
all_face2_arr = all_face2 as array
$.modifiers[Unwrap_UVW].selectFaces #{all_face2_Arr[1]}
$.modifiers[#unwrap_uvw].unwrap2.selectElement()