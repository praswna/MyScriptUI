
import mset 
import os
import subprocess


################################################################################################### sceneList 
sceneList = []

PluginPath = mset.getPluginPath()
file_path = os.path.join(os.path.dirname(PluginPath), "RenderPathLog.txt")

if not os.path.exists(file_path):
    with open(file_path, "w"):
        pass  # creates an empty file

with open(file_path, "r") as file:
    for line in file:
        sceneList.append(line.strip())

################################################################################################### samples

samples = 300
rayTraceDenoiseMode = 'on'
rayTraceDenoiseQuality = 'high'
rayTraceDenoiseStrength = 0.9

################################################################################################### batchRender()

def batchRender():
    for sceneFile in sceneList:
        if(not os.path.isfile(sceneFile)):
            print("Scene " + sceneFile + " does not exist! Continuing...")
            continue  
        try:  
            mset.loadScene(sceneFile)
            scene = mset.getAllObjects()
################################################################################################### jpg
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
                    # filename = filename_old.replace("CH_RM_PC", "CH_SKM_PC")
                    text = (filename.split(".")[0])  + ".jpg"
                    dir_path = os.path.dirname(os.path.dirname(sceneFile)) 
                    
                    ro.images.outputPath = dir_path + "/" + text 
                    ro.renderImages()

################################################################################################### png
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

################################################################################################### psd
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
                    mset.clearTestLog()
                    print (text)
        except FileNotFoundError:
            print("The file is not a scene file!")
################################################################################################### 

def addScene():
    global sceneList
    sceneList = []
    path = mset.showOpenFileDialog()
    
    with open(path, "r") as file:
        for line in file:
            sceneList.append(line.strip())
    renderUI()

def openTxt(): 
    subprocess.Popen(["notepad.exe", file_path])

def wTxt():
    with open(file_path, "w") as file:
        for scene in sceneList:
            file.write(scene + "\n")

window = mset.UIWindow("Marmoset Batch Renderer")
################################################################ renderUI
def renderUI():
    window.clearElements()
    window.width = 800
    window.visible = True
################################################################ RenderPathLog
    add_button = mset.UIButton("Load RenderPath")
    add_button.onClick = addScene
    window.addElement(add_button)

    add_button = mset.UIButton("Open RenderPathLog.txt")
    add_button.onClick = openTxt
    window.addElement(add_button)

    window.addReturn()

################################################################ Render SceneList
    field = mset.UILabel("")
    field.text = "\n".join(sceneList)
    window.addElement(field)

    window.addReturn()
################################################################ Render Count
    count_field = mset.UILabel("")
    count_field.text = "Render Count : " + str(len(sceneList))
    window.addElement(count_field)

    window.addReturn()

    Chk_rayTraceDenoiseMode = mset.UICheckBox()
    Chk_rayTraceDenoiseMode.label = " RayTraceDenoiseMode"
    Chk_rayTraceDenoiseMode.value = True
    window.addElement(Chk_rayTraceDenoiseMode)
    window.addReturn()
    def rayTraceDenoiseModeChange():
        global rayTraceDenoiseMode
        if Chk_rayTraceDenoiseMode.value == True:
            rayTraceDenoiseMode = 'on'
        else:
            rayTraceDenoiseMode = 'off'

    Chk_rayTraceDenoiseMode.onChange = rayTraceDenoiseModeChange

################################################################ samples
    sampleSliderTxt = mset.UILabel("")
    sampleSliderTxt.text = "Sample : "
    window.addElement(sampleSliderTxt)

    sampleSlider = mset.UISliderFloat()
    sampleSlider.width = 300
    sampleSlider.value = 100
    sampleSlider.max = 1000
    sampleSlider.min = 1
    def sampleChange():
        global samples
        samples = int(sampleSlider.value)
        print (samples)
    sampleSlider.onChange = sampleChange
    window.addElement(sampleSlider)
################################################################ 
    window.addReturn()

    Render_button = mset.UIButton("Render Images")
    Render_button.onClick = batchRender
    window.addElement(Render_button)

    close_button = mset.UIButton("Close")
    close_button.onClick = lambda: mset.shutdownPlugin()
    window.addElement(close_button)

    wTxt()

renderUI()