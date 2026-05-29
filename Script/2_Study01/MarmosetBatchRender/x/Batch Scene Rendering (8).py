
import mset 
import os

PluginPath = mset.getPluginPath()
file_path = (os.path.dirname(PluginPath) + "/" + 'RenderPath.txt') 

with open(file_path, "r") as file:
    sceneList = [line.replace("\\", "/") for line in file.readlines()]

samples = 300
rayTraceDenoiseMode = 'on'
rayTraceDenoiseQuality = 'high'
rayTraceDenoiseStrength = 0.9

def batchRender():
    for sceneFile in sceneList:
        if(not os.path.isfile(sceneFile)):
            print("Scene " + sceneFile + " does not exist! Continuing...")
            continue  
        try:  
            mset.loadScene(sceneFile)
            scene = mset.getAllObjects()
################################################################################################### CAMERA
            # for c in scene:
            #     if isinstance(c, mset.CameraObject):
            #         cam: mset.CameraObject = c
                    # cam.position = [-205,558,167]
                    # cam.rotation = [-11,-25,527]
                    # print(cam.position)
                    # print(cam.rotation)

################################################################################################### JPG
            # for o in scene:
            #     if isinstance(o, mset.RenderOptions):
            #         ropt: mset.RenderOptions = o
            #         ropt.rayTraceBounces = 2

            for o in scene:
                if isinstance(o, mset.RenderObject):
                    ro: mset.RenderObject = o
                    ro.images.format = 'JPEG' 
                    ro.images.samples = samples
                    ro.images.overwrite = True
                    ro.images.transparency = False                 
                    ro.images.rayTraceDenoiseMode = rayTraceDenoiseMode
                    ro.images.rayTraceDenoiseQuality = rayTraceDenoiseQuality
                    ro.images.rayTraceDenoiseStrength = rayTraceDenoiseStrength

                    filename_old = os.path.basename(sceneFile)
                    filename = filename_old.replace("CH_RM_PC", "CH_SKM_PC")
                    text = (filename.split(".")[0])  + ".jpg"
                    dir_path = os.path.dirname(os.path.dirname(sceneFile)) 
                    
                    ro.images.outputPath = dir_path + "/" + text 
                    ro.renderImages()

################################################################################################### PNG
            for o in scene:
                if isinstance(o, mset.RenderObject):
                    ro: mset.RenderObject = o
                    ro.images.format = 'PNG' 
                    ro.images.samples = samples
                    ro.images.overwrite = True
                    ro.images.transparency = True                 
                    ro.images.rayTraceDenoiseMode = rayTraceDenoiseMode
                    ro.images.rayTraceDenoiseQuality = rayTraceDenoiseQuality
                    ro.images.rayTraceDenoiseStrength = rayTraceDenoiseStrength

                    filename_old = os.path.basename(sceneFile)
                    filename = filename_old.replace("CH_RM_PC", "CH_SKM_PC")
                    text = (filename.split(".")[0])  + ".png"
                    dir_path = os.path.dirname(os.path.dirname(sceneFile)) 
                    
                    ro.images.outputPath = dir_path + "/" + text 
                    ro.renderImages()

################################################################################################### PSD
            for o in scene:
                if isinstance(o, mset.RenderObject):
                    ro: mset.RenderObject = o
                    ro.images.format = 'PSD' 
                    ro.images.samples = samples
                    ro.images.overwrite = True
                    ro.images.transparency = True                 
                    ro.images.rayTraceDenoiseMode = rayTraceDenoiseMode
                    ro.images.rayTraceDenoiseQuality = rayTraceDenoiseQuality
                    ro.images.rayTraceDenoiseStrength = rayTraceDenoiseStrength

                    filename_old = os.path.basename(sceneFile)
                    filename = filename_old.replace("CH_RM_PC", "CH_SKM_PC")
                    text = (filename.split(".")[0])  + ".psd"
                    dir_path = os.path.dirname(os.path.dirname(sceneFile)) 
                    
                    ro.images.outputPath = dir_path + "/" + text 
                    ro.renderImages()

################################################################################################### 
        except FileNotFoundError:
            print("The file is not a scene file!")

window = mset.UIWindow("Batch Renderer")

# window.height = 2000
window.width = 1000
window.visible = True

field = mset.UILabel("")
field.text = "".join(sceneList)
window.addElement(field)

window.addReturn()

count_field = mset.UILabel("")
count_field.text = "Render Count : " + str(len(sceneList))
window.addElement(count_field)

window.addReturn()

Render_button = mset.UIButton("Render Images")
Render_button.onClick = batchRender
window.addElement(Render_button)

close_button = mset.UIButton("Close")
close_button.onClick = lambda: mset.shutdownPlugin()
window.addElement(close_button)
