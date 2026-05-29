try (DestroyDialog DetachSplines) catch()

rollout DetachSplines "DetachSplines"
(
	
	Group "DetachSplines"	(
	button DetachSplines "Detach" 
		)
	
	/*
		Deta	ches splines by rebuilding each spline in a new shape.
	*/
	fn ExplodeShape_Copy Shp =
	(
		local SplineCount = numSplines Shp
		
		for Spl = 1 to SplineCount do
		(
			SplineCopy = splineShape name:(uniqueName (Shp.name + "_Exploded_"))
			addNewSpline SplineCopy
			KnotCount = numKnots Shp Spl
			for Knt = 1 to KnotCount do
			(
				if Knt < KnotCount or isClosed Shp Spl then
					addKnot SplineCopy 1 (getKnotType Shp Spl Knt) (getSegmentType Shp Spl Knt) (getKnotPoint Shp Spl Knt) (getInVec Shp Spl Knt) (getOutVec Shp Spl Knt)
				else
					addKnot SplineCopy 1 (getKnotType Shp Spl Knt) #Curve (getKnotPoint Shp Spl Knt) (getInVec Shp Spl Knt) (getOutVec Shp Spl Knt)
			)

			if isClosed Shp Spl then close SplineCopy 1
			updateShape SplineCopy		
		)
	)

	/*
		Detaches splines by copying the entire shape and deleting splines.
	*/
	fn ExplodeShape_Delete Shp =
	(
		local SplineCount = numSplines Shp
		
		for Spl = 1 to SplineCount do
		(
			ShapeCopy = copy Shp name:(uniqueName (Shp.name + "_Exploded_"))
			DelSpline = 1
			for SplineIndex = 1 to SplineCount do
			(
				if SplineIndex == Spl then
					DelSpline += 1
				else
					deleteSpline ShapeCopy DelSpline
			)
		)
		
		
	)
	
	
	 fn detachSpline sp name: = if iskindof sp SplineShape do
	 (
		if (num = numsplines sp) > 1 do
		(
			splines = for i=1 to num collect
			(
				s = copy sp name:(if name != unsupplied then (name + (formattedprint i format:"02d")) else name)
				maxOps.colorById s.inode.handle &s.wirecolor
					
				for k=1 to (i-1) do deletespline s 1	
				for k=i to (num-1) do deletespline s 2
				updateshape s 
				s
			)
		)
	 )
 
	
	on DetachSplines pressed do ( try(detachSpline $) catch() ) 
	--ExplodeShape_Copy $

	
)
	
createDialog DetachSplines  pos:[ ( mouse.screenpos.x + 10 ), ( mouse.screenpos.y + 20 )]

