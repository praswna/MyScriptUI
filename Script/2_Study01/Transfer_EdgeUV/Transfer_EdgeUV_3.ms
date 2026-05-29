get_edge = polyop.getEdgeSelection $

-- $.EditablePoly.ConvertSelection #Edge #Vertex

-- get_Vert = $.EditablePoly.GetSelection #Vertex


modPanel.addModToSelection (Unwrap_UVW () ) 

subobjectLevel = 2

$.modifiers[Unwrap_UVW].setSelectedGeomEdges get_edge
$.modifiers[#unwrap_uvw].unwrap6.setSelectedGeomEdgesByNode get_edge $.baseobject

