
try (DestroyDialog MaterialSet) catch()

rollout w2m_cont "Wirecolor to Material"
(
	fn isValidMaterialClass idx =
	(
		matClassArr = #(PhysicalMaterial, ai_standard_surface, VRayMtl, CoronaMtl, FStorm, Standardmaterial)
		isValid = (if (findItem material.classes matClassArr[idx])==0 then false else true)
	)
	
	fn createMaterial idx col =
	(
		mat = case idx of (
			1: PhysicalMaterial base_color:col
			2: ai_standard_surface base_color:col
			3: VRayMtl diffuse:col
			4: CoronaMtl colorDiffuse:col
			5: FStorm diffuse:col
			default: Standardmaterial diffuse:col
		)
	)
	
	dropdownlist dplistMaterial "Material type" items:#("Physical Material", "Arnold Standard Surface", "VRay material", "Corona material", "FStorm material", "Standard material") selection:6 align:#center offset:[0,4]
	group "Work on" 
	(
		radiobuttons rbWorkOn columns:2 labels:#("Selection", "All Objects") offsets:#([0,2], [0,2]) align:#left default:1
	)
	group "Affect" 
	(
		radiobuttons rbAffect columns:2 labels:#("Geom.", "Geom. + Shapes") offsets:#([0,2], [-22,2]) align:#left default:1
	)
	button btnBuildMats "BUILD MATERIALS" width:160 height:30 align:#center offset:[0,6]
	
	label txtAbout1 "Wirecolor to Material V1.0" align:#center offset:[0,12]
	hyperLink hlinkAbout "www.SplineDynamics.com" color:(color 135 170 38) hoverColor:yellow visitedColor:(color 135 170 38) address:"http://www.splinedynamics.com" align:#center offset:[0,-2]
	
	-- *** Align multiple objects ***
	on btnBuildMats pressed do
	(			
		if (rbWorkOn.state==1 and selection.count>0) or rbWorkOn.state==2 then
		(
			undo "Wirecolor to Material" on (
				
				objArr = (if rbWorkOn.state==1 then selection else objects)
				
				if (isValidMaterialClass dplistMaterial.selection) then (
					
					-- Filter only geometry / shapes
					if rbAffect.state==1 then (
						objArr = (for obj in objArr where (superClassOf obj)==GeometryClass and obj.material==undefined collect obj) as array
					) else (
						objArr = (for obj in objArr where ((superClassOf obj)==GeometryClass or (superClassOf obj)==shape) and obj.material==undefined collect obj) as array
					)
					
					-- Get all wirecolors in objArr
					wirecolArr = #()
					for obj in objArr do (
						appendIfUnique wirecolArr obj.wirecolor
					)
					
					-- Build a material with each wirecolor
					matArr = #()
					matIdx = dplistMaterial.selection
					for n=1 to wirecolArr.count do (
						matArr[n] = createMaterial matIdx wirecolArr[n]
						matArr[n].name = ("Color "+n as string)
					)
					
					-- Assign materials
					for obj in objArr do (
						idx = findItem wirecolArr obj.wirecolor
						obj.material = matArr[idx]
					)
					messageBox (matArr.count as string + " materials created.")
					
				) else (
					messageBox "Invalid material type. Missing renderer.\nPlease choose another type."
				)
				
			)
		) else (
			messagebox "Please select objects."
		)	
	)--end on attach_byproximity
) -- end rollout

createDialog w2m_cont pos:[( mouse.screenpos.x + 0 ),( mouse.screenpos.y + 20 )]