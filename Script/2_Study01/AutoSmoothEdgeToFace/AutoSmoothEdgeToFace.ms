if selection.count != 0  and  classOf $.baseobject == Editable_Poly then
(

	selEdge = $.EditablePoly.getSelection #Edge 
	$.EditablePoly.SelectEdgeRing ()
	$.EditablePoly.ConvertSelection #Edge #Face
	subobjectLevel = 4

	$.autoSmoothThreshold = 180
-- 	macros.run "Editable Polygon Object" "EPoly_Autosmooth"
	polyop.autoSmooth $
	subobjectLevel = 2
	$.EditablePoly.setSelection #Edge selEdge
)