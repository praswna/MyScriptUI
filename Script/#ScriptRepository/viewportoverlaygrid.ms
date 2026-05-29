plugin simpleManipulator GridOverlay
	name:"Grid Overlay"
	category:"Manipulators"
	classID:#(0x17952b6f, 0x3cb2876b)
--	author:"Vojtech Cada"
(
	local emptyCaption = ""
	local forceUpdate = "(local grids = getClassInstances GridOverlay; for g in grids do g.color = g.color)"
	local forceUpdateConditional = "if viewport.getType() == #view_camera do (local grids = getClassInstances GridOverlay; for g in grids where g.cameraOnly do g.color = g.color)"

	fn isActiveCallback id =
	(
		local stream = stringStream ""
		callbacks.show id:id to:stream
		filePos stream > 0
	)
	
	fn makeLine start end =
	(
		local flags = gizmoUseScreenSpace + gizmoActiveViewportOnly
		local giz = manip.makeGizmoShape()

		giz.addPoint start; giz.addPoint end
 		this.addGizmoShape giz flags (this.color / 255) (this.color / 255)
	)

	fn makeSpline start end =
	(
		local spline = splineShape prefix:"SplineGrid"

		addNewSpline spline
		addKnot spline 1 #corner #line start
		addKnot spline 1 #corner #line end
		updateShape spline

		spline.wirecolor = this.color
	)

	fn getBiasedParam bias n nMax factor:2 =
	(
		local param = n as double / nMax
		local power = abs(bias) * factor + 1

		if bias > 0 then 1 - (1 - param)^power
		else if bias < 0 then param^power
		else param
	)

	-- credit for safe-frame crop area calculation goes to denisT
	fn getViewBox =
	(
		local crop, x = y = 0
		local size = getViewSize()
		local ratio = getRendImageAspect()

		if displaySafeFrames then 
		(
			if ratio < (size.x / size.y) then
			(
				crop = [size.y * ratio, size.y]
				x = 0.5 * (size.x - crop.x) + 1
			)
			else
			(
				crop = [size.x, size.x / ratio]
				y = 0.5 * (size.y - crop.y) + 1
			)

			Box2 x y crop.x crop.y
		)
		else Box2 x y size.x size.y
	)

	fn makeSplineGrid cam horizontalDivs verticalDivs horizontalBias verticalBias =
	(
		local dist = cam.target_distance
		local width = dist * tan (cam.fov / 2) * 2
		local height = width / rendImageAspectRatio

		local camTM = cam.transform * transMatrix -cam.pos
		local gridTM = camTM * transMatrix (cam.pos - cam.dir * dist)

		local leftTop = [-width / 2, height / 2, 0] * gridTM
		local rightTop = [width / 2, height / 2, 0] * gridTM
		local leftBottom = [-width / 2, -height / 2, 0] * gridTM

		for h = 1 to horizontalDivs - 1 do
			makeSpline (leftTop + width * gridTM.row1 * getBiasedParam horizontalBias h horizontalDivs) \
			           (leftBottom + width * gridTM.row1 * getBiasedParam horizontalBias h horizontalDivs)
		for v = 1 to verticalDivs - 1 do
			makeSpline (leftTop - height * gridTM.row2 * getBiasedParam verticalBias v verticalDivs) \
			           (rightTop - height * gridTM.row2 * getBiasedParam verticalBias v verticalDivs)
	)

	parameters main rollout:params
	( 
		color type:#color default:(colorMan.getColor #manipulatorsInactive * 255) ui:cpColor
		horizontalDivs type:#integer default:2 animatable:off ui:spnHorizDivs
		verticalDivs type:#integer default:2 animatable:off ui:spnVertDivs
		horizontalBias type:#float default:0 animatable:off ui:spnHorizBias
		verticalBias type:#float default:0 animatable:off ui:spnVertBias
		cameraOnly type:#boolean default:off animatable:off ui:chxCameraOnly
	)

	rollout params "Divisions"
	(
		colorPicker cpColor "Line Color:" align:#center width:115
	   	spinner spnHorizDivs "Horizontal: " type:#integer range:[1, 50, 3]
		spinner spnVertDivs "Vertical: " type:#integer range:[1, 50, 3]
		spinner spnHorizBias "Horizontal Bias: " type:#float range:[-1, 1, 0] scale:0.025
		spinner spnVertBias "Vertical Bias: " type:#float range:[-1, 1, 0] scale:0.025
		checkBox chxCameraOnly " Camera Only" align:#right
	)

	rollout tools "Tools"
	(
		button btnCreateSplines "Extract as Spline Grid"

		on btnCreateSplines pressed do with undo "Create Spline Grid" on
		(
			if not displaySafeFrames do return messageBox "Only works when the Live Area Safe Frame is active."
			local cam = getActiveCamera()
			if not isValidNode cam do return messageBox "Only works in camera view."
			local target = if isProperty cam #target do cam.target
			if not isValidNode target do return messageBox "Only works with target cameras."

			makeSplineGrid cam horizontalDivs verticalDivs horizontalBias verticalBias
			redrawViews()
		)
	)

	on canManipulate target return off

	on postCreate do if not isActiveCallback #viewportGridUpdate do
	(
		callbacks.addScript #viewportSafeFrameToggle forceUpdate id:#viewportGridUpdate
		callbacks.addScript #viewportChange forceUpdateConditional id:#viewportGridUpdate
	)
	
	tool create numPoints:1 (;)

	on updateGizmos do
	(
		this.clearGizmos()

		if not cameraOnly or isValidNode (getActiveCamera()) do
		(
			local viewBox = this.getViewBox()
			local leftTop = [viewBox.left, viewBox.top, 0]
			local rightTop = [viewBox.right, viewBox.top, 0]
			local leftBottom = [viewBox.left, viewBox.bottom, 0]

			for h = 1 to horizontalDivs - 1 do
				makeLine (leftTop + viewBox.w * x_axis * getBiasedParam horizontalBias h horizontalDivs) \
				         (leftBottom + viewBox.w * x_axis * getBiasedParam horizontalBias h horizontalDivs)
			for v = 1 to verticalDivs - 1 do
				makeLine (leftTop + viewBox.h * y_axis * getBiasedParam verticalBias v verticalDivs) \
				         (rightTop + viewBox.h * y_axis * getBiasedParam verticalBias v verticalDivs)
		)

		return emptyCaption
	)
)
