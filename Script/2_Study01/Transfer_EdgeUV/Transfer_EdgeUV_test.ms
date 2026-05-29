$.EditablePoly.ConvertSelection #Edge #Vertex
get_Vert = $.EditablePoly.GetSelection #Vertex
modPanel.addModToSelection (Unwrap_UVW () ) 
subobjectLevel = 1
$.modifiers[Unwrap_UVW].setSelectedGeomVerts get_Vert

$.modifiers[#unwrap_uvw].unwrap6.setSelectedGeomVertsByNode get_Vert $
$.modifiers[Unwrap_UVW].vertToEdgeSelect()
subobjectLevel = 2