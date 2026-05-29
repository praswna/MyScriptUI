"""
Adjust Render Settings

To adjust Toolbag's render settings, traverse the scene until
you find an object that inherits the `RenderObject` class.
From there assign settings as needed.

For more details on what settings can be adjusted,
visit the documentation for the `RenderObject` class.

https://www.marmoset.co/toolbag/python#mset.RenderObject
"""
import mset

scene = mset.getAllObjects()

for o in scene:
    if isinstance(o, mset.RenderObject):
        ro: mset.RenderObject = o

        # Render Settings
        ro.options.useRayTracing = True
        ro.options.rayTraceDiffuseIntensity = 1.4
        ro.options.raytraceReflectionIntensity = .5
        ro.options.rayTraceDenoiseMode = "gpu"
        ro.options.rayTraceDenoiseQuality = "low"
        ro.options.rayTraceDenoiseStrength = 0.9

        ro.options.useShadowCascades = True
        ro.options.shadowQuality = "mega"
        ro.options.shadowBias = .04

        ro.options.watermarkEnabled = True

        # Output Settings
        ro.images.outputPath = "D:/Pictures"
        ro.images.rayTraceDenoiseMode = "cpu"
        ro.videos.rayTraceDenoiseQuality = "medium"
        ro.videos.rayTraceDenoiseStrength = .95

        ro.videos.outputPath = "D:/Videos"
        ro.videos.rayTraceDenoiseMode = "gpu"
        ro.videos.rayTraceDenoiseQuality = "high"
        ro.videos.rayTraceDenoiseStrength = .95

        for rp in ro.renderPasses:
            rp.enabled = True
        for camRef in ro.cameras:
            cam = camRef.camera
            cam.name = "Render " + cam.name
            camRef.enabled = True

        # Export Images/Videos
        # ro.renderImages()
        # ro.renderVideos()