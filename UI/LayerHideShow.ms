macroScript LayerHideShow
category:"0_MS"
toolTip:"LayerHideShow"
(
i = (layerManager.getLayerFromName "slice").isHidden
if i == false then
	(
	(
		layerManager.getLayerFromName "slice").isHidden = true
		viewport.SetRenderLevel  #smoothhighlights
		--$.vertexTicks = off
	)
else if i == true then
	(
		(layerManager.getLayerFromName "slice").isHidden = false
		viewport.SetRenderLevel #flat
		--$.vertexTicks = on
	)
	
)
