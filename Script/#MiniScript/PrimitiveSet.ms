try (DestroyDialog PrimitiveSet) catch()
rollout PrimitiveSet "PrimitiveSet" 
(
	group"Spline"(
	button 'Line_btn' "Line"   height:15 align:#left	
	)
	group"Object"(
	
	button 'Plane_btn' "Plane"  height:15 align:#left
	button 'Box_btn' "Box"   height:15 align:#left
	button 'Cylinder_btn' "Cylinder"   height:15 align:#left
	button 'Sphere_btn' "Sphere"   height:15 align:#left
	)
	
	group"Quad"(
	button 'QuadSphere_btn' "QuadSphere" height:15 align:#left 
	button 'QuadCylinder_btn' "QuadCylinder"  height:15 align:#left
	)

	on Plane_btn pressed do		(StartObjectCreation Plane ) 
	on Box_btn pressed do		(StartObjectCreation Box  )
	on Cylinder_btn pressed do		(StartObjectCreation Cylinder ) 
	on Sphere_btn pressed do		(StartObjectCreation Sphere  )


	on Line_btn pressed do		(StartObjectCreation Line )
	
	on QuadSphere_btn pressed do	(	StartObjectCreation QuadSphere ) 
	on QuadCylinder_btn pressed do		(	StartObjectCreation quadCylinder )

)
createDialog PrimitiveSet  pos:[( mouse.screenpos.x - 190 ), ( mouse.screenpos.y + 0 )]