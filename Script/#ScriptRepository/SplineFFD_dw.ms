(
global secc1 -- Basic Parameters
global rfSplineFFD
global mode=0
local floaterHeight
local floaterWidth
	
rollout secc1 "Spline FFD" width:150 height:220
(
	group "Base object"(
		pickbutton pickObject "Pick object" width:132 height:35 tooltip:"Pick editable mesh ground object"
	)
	group "Activate"(
		spinner normalizespl "Spline segs." width:100 height:15 range:[1,999,4] type:#integer enabled:false
		label curvelength_lbl "Lenth segs:" 
		checkbutton create "Active" width:132 height:35  tooltip:"Conform objects"  enabled:false
	)

	global xVert = 0
	global yVert = 0
	global zVert = 0
	global xKnot = 0
	global yKnot = 0
	global zKnot = 0
	global knotPos
	global vertDist = 0
	global vertNum=0
	global paramArray=#()
	global lenArray=#()
	global vertOrden=#()
	
	global obj
	global spl
	
	fn get_knot =(
		in coordsys world xKnot = (knotPos[1])
		in coordsys world yKnot = (knotPos[2])
		in coordsys world zKnot = (knotPos[3])
	)
	
	fn get_vert a=(
			in coordsys world xVert = (pickObject.object.selectedVerts[a].pos.x)
			in coordsys world yVert = (pickObject.object.selectedVerts[a].pos.y)
			in coordsys world zVert = (pickObject.object.selectedVerts[a].pos.z)
	)
	
	fn mover_sinsoft=(
		for j=1 to pickObject.object.selectedVerts.count do(
			real_indice=findItem  vertOrden j
			get_vert real_indice
			in coordsys world knotPos =(lengthInterp  spl 1 lenArray[j]) as point3
			if mode==2 then (
				in coordsys world knotPos =(pathInterp  spl 1 paramArray[j]) as point3
			)
			get_knot()
			undo on(
			in coordsys world move pickObject.object.selectedVerts[real_indice] [xknot-xVert, yknot-yVert, zknot-zVert]	
		)
	)
)
	
	fn whenmodified = --define a callback function
	(
		mover_sinsoft()
	)

fn reiniciar2=(
	xVert = 0
	yVert = 0
	zVert = 0
	xKnot = 0
	yKnot = 0
	zKnot = 0
	knotPos
	vertDist = 0
	vertNum=0
	paramArray=#()
	vertOrden=#()
)

fn reiniciar=(
	obj=undefined
	spl=undefined
	reiniciar2()
)

on pickObject picked obj do (
	reiniciar()
	if (classof obj==Editable_Mesh) then (convertTo obj editable_poly)
	if (classof obj==editable_poly) then (
		pickObject.text = pickObject.object.name
		normalizespl.enabled=true
		create.enabled=true
	)
	)
	
fn ordenar_vertices=(
		--ordenar puntos en vector vertOrden
		for j=1 to pickObject.object.selectedVerts.count do(
			get_vert j
			vertOrden[j]=1
			in coordsys world knotPos =(getKnotPoint spl 1 1) as point3
			get_knot()
			in coordsys world disMin = sqrt((pow (xKnot-xVert) 2) + (pow (yKnot-yVert) 2)+(pow (zKnot-zVert) 2))
			for k=2 to vertNum do(
				in coordsys world knotPos =(getKnotPoint spl 1 k) as point3
				get_knot()
				in coordsys world vertDist = sqrt((pow (xKnot-xVert) 2) + (pow (yKnot-yVert) 2)+(pow (zKnot-zVert) 2))
				if (vertDist<disMin) do (
					disMin=vertDist
					vertOrden[j]=k
				)
			)
		)
)

	--obtener listado de posiciones relativas en splines
	fn parametrizar_knots =(
		paramArray=#()
		lenArray=#()
		for i=1 to vertNum do(
			in coordsys world knotPos =(getKnotPoint spl 1 i) as point3
			param_actual=(nearestPathParam spl 1 knotpos)
			append paramArray param_actual
			append lenArray (pathToLengthParam spl 1 param_actual)
		)
	)
	
	fn normalizar_spl=(
		addmodifier spl (Normalize_Spline2())
		spl.modifiers[#Normalize_Spline].length = curvelength(spl)/normalizespl.value
		conVertToSplineShape spl
	)

	fn crear_spline = (
		--crear spline a partir de seleccion de aristas
		spl= getnodebyname "Smooth_spline"
		try delete spl catch()
		pickObject.object.EditablePoly.createShape "Smooth_spline" true pickObject.object
		spl= getnodebyname "Smooth_spline"
		conVertToSplineShape spl
		vertNum=numknots spl
		spl.vertexTicks = on
	
		parametrizar_knots()	
		ordenar_vertices()
	)
	
	fn adquirir_spl spl_t=(
		if (classOf spl_t != line) and (classOf spl_t != SplineShape) then(
			messagebox "Pick shape"
 		)else(
			spl=spl_t
			deselect
			selectMore spl
		)
	)
	
			
	on create changed state  do (
		if state==true then (
			if pickObject.object.selectedEdges.count == 0 then (
				messagebox "Select at least one vertex"
			)
			else (	
				reiniciar2()
				pickObject.object.ConvertSelection #edge #vertex
				crear_spline()
				normalizar_spl()
				convertToMesh pickObject.object
				select spl
				subObjectLevel=1
				whenmodified()
				when geometry spl changes id:#geometriachange obj do
				(
					whenmodified()
				)
			)
		)
		else (
			deleteAllChangeHandlers   id:#geometriachange
			convertTo pickObject.object editable_poly
			spl= getnodebyname "Smooth_spline"
			--create.enabled=false
			try delete spl catch()
		)--end else
	)--end create changed

)

rollout Opt "Options" width:162 height:96
(
	radioButtons rdo1 "Move parameters" pos:[8,8] width:82 height:46 labels:#("Length","Vertex position")
	on rdo1 changed state do  mode=rdo1.state
)

rollout inf "About"
(
	label _1 "Spline FFD 1.1"
	label _2 "by Luis Llamas"
	label _3 "www.luisllamas.es"
)

if (rfSplineFFD != undefined) then CloseRolloutFloater rfSplineFFD
	floaterWidth = 175
	floaterHeight = 295
	rfSplineFFD = newRolloutFloater "Spline FFD" floaterWidth floaterHeight 750 200
	addRollout secc1 rfSplineFFD
	addRollout opt rfSplineFFD
	addrollout  inf rfSplineFFD rolledUp:True
	secc1.open = true
)