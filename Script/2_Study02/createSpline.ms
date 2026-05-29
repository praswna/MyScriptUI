bvs = splineshape adaptive:on wirecolor:yellow 
bvs.name = "bvs"
addNewSpline bvs
addKnot bvs 1 #corner #curve [0,0,0]
addKnot bvs 1 #corner #curve [1,0,1]
addKnot bvs 1 #corner #curve [0,0,2]
UpdateShape bvs

