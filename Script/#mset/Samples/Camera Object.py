"""
Camera Objects

Every aspect of a Toolbag Camera can be controlled by our Python interface,
the following is a few common areas you may want to adjust, such as
depth of field, post-processing effects, etc.
"""
import mset

cam = mset.CameraObject()
cam.name = "Python Camera"

# Adjust camera limits
cam.limits.farLimit = 10

# Adjust depth of field
cam.lens.dofMode = 1
cam.lens.dofStop = 0.7
cam.lens.dofAnamorphicRatio = 0.6

# Adjust postprocessing
cam.postEffect.sharpen = 0.3
cam.postEffect.vignetteStrength = 0.4
cam.postEffect.bloomBrightness = 0.1
cam.postEffect.bloomSize = 4.0
