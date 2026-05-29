fn mapEdgesToEdge modi: node: = with undo off
(
   node = selection[1]
   if modi == unsupplied do modi = getWrap()
   edges = modi.getSelectedEdges()
   per_edge = #()
   for f=1 to modi.numberPolygons() do
   (
      map_verts = #()
      geo_verts = #()
      for k=1 to modi.numberPointsInFace f do
      (
         m = modi.getVertexIndexFromFace f k
         append map_verts m
         g = modi.getVertexGeomIndexFromFace f k
         append geo_verts g
      )
      append map_verts map_verts[1]
      map_edges = for k=1 to map_verts.count-1 collect
      (
         modi.selectVertices #{map_verts[k],map_verts[k+1]}
         modi.vertToEdgeSelect()
         e = (modi.getSelectedEdges() as array)[1]
      )
      append geo_verts geo_verts[1]
      geo_edges = for k=1 to geo_verts.count-1 collect
      (
         (patch.getEdges node geo_verts[k] geo_verts[k+1])[1]
      )
      for k=1 to map_edges.count do
      (
         i = map_edges[k]
         if per_edge[i] != undefined and per_edge[i] != geo_edges[k] do format "% % %
" i per_edge[i] geo_edges[k] 
         per_edge[i] = geo_edges[k]
      )
   )
   modi.selectEdges edges
   per_edge
)

mapEdgesToEdge()