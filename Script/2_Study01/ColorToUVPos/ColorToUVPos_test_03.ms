clearListener()

vert_sel = $.GetSelection #vertex

-- polyop.setMapFace $ 1 1 ([0,0,0] [0,0,0] [0,0,0])
-- i = $.GetSelection #Vertex
-- j = polyop.getVert $ 1
-- polyop.getmapface $ 1 6

if subObjectLevel = 5 then 
(
	$.EditablePoly.ConvertSelection #Element #Vertex 
	subobjectLevel = 1
)
else if  subObjectLevel = 4 then
(
	$.EditablePoly.ConvertSelection #Face #Vertex
	subobjectLevel = 1
)

vert_sel = $.GetSelection #vertex

for i in vert_sel do
	( polyop.setMapVert $ 1 i [0.05,0.9,0])	



-- vert_num = polyop.getNumMapVerts $ 1
-- polyop.setMapFace $ 1 6 #([0.01,0.01,0.01], 3, 4, 2)
-- polyop.setNumMapVerts $ 1 1