macroScript LocalView
	category:"0_LocalView"
	toolTip:"LocalView"
(
maniptype = toolMode.commandmode as string
varAxis = getRefCoordSys() as string
case of
(
(varAxis == "hybrid"): toolMode.coordsys #local
(varAxis == "screen"): toolMode.coordsys #view
(varAxis == "parent"): toolMode.coordsys #view
(varAxis == "local"): toolMode.coordsys #view
(varAxis == "gimbal"): toolMode.coordsys #view
(varAxis == "grid"): toolMode.coordsys #view
(varAxis == "working"): toolMode.coordsys #view
(varAxis == "world"): toolMode.coordsys #local
)
)