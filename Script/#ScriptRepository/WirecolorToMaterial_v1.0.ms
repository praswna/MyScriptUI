/*
***  WIRECOLOR TO MATERIAL v1.0  ***

Script Name:	WirecolorToMaterial_v1.0.ms
Compatible:	3dsMax 2015 and higher
Version:		1.0
Release date:  July 1, 2020
Last update:	July 1, 2020
Code by:		Hernan A. Rodenstein
Website:		www.splinedynamics.com/free-3dsmax-scripts/

Description: 
Easily create and assign materials based on object's wirecolor.

Features:
* 6 material types/ render engines supported: Physical material, Arnold Standard Surface, VRay material, Corona material, FStorm, Standard material,  
* Work on selection or process all objects in scene at once   
* Choose to affect only geometry or geometry + shapes
* It builds only 1 material per wirecolor, avoiding the creation of unnecessary material duplicates
* Excludes objects with materials already asssigned

Revision History: 

- (first version)

*/

macroScript Wirecolor_to_Material
category:"0_Spline Dynamics - free scripts"
tooltip:"Wirecolor to Material"
buttontext:"Wire2Mat"
(
	global w2m_floater
	global w2m_pos = [500,300]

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
		
		dropdownlist dplistMaterial "Material type" items:#("Physical Material", "Arnold Standard Surface", "VRay material", "Corona material", "FStorm material", "Standard material") selection:2 align:#center offset:[0,4]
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

	try (
		closerolloutfloater w2m_floater
		w2m_pos = w2m_floater.pos
	)catch()
	w2m_floater = newrolloutfloater "Wirecolor to Material" 200 266
	w2m_floater.pos = w2m_pos
	addrollout w2m_cont w2m_floater rolledup:false	
)