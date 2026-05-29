# -*- coding: utf-8 -*-

import mset
import os

mset.saveScene("")
################################################################################################### sceneList
sceneList = []

PluginPath = mset.getPluginPath()
file_path = os.path.join(os.path.dirname(PluginPath), "MarmosetBatchRender_RenderPath.txt")
# decoded_text = file_path.decode('utf-8')
if not os.path.exists(file_path):
    with open(file_path, "w"):
        pass  # creates an empty file
else :
    with open(file_path, "r") as file:
        for line in file:
            sceneList.append(line.strip())
################################################################################################### batchRender

def render(ro, format, transparency, outputPath):
    ro.images.format = format
    ro.images.transparency = transparency
    ro.images.overwrite = True
    
    ro.images.samples = 300
    ro.images.rayTraceDenoiseMode = 'cpu' #### 'off', 'cpu', or 'gpu'.
    ro.images.rayTraceDenoiseQuality = 'high' ### Can be 'low', 'medium', or 'high'.
    ro.images.rayTraceDenoiseStrength = 0.9
    ro.images.outputPath = outputPath
    ro.renderImages()

def batchRender():
    for sceneFile in sceneList:
        if(not os.path.isfile(sceneFile)):
            print("Scene " + sceneFile + " does not exist! Continuing...")
            continue  
        try:  
            mset.loadScene(sceneFile)
            scene = mset.getAllObjects()
            for o in scene:
                if isinstance(o, mset.RenderObject):
                    ro: mset.RenderObject = o
                    filename1 = os.path.basename(sceneFile)
                    filename2 = filename1.replace("CH_RM_PC", "CH_SKM_PC")
                    dir_path = os.path.dirname(os.path.dirname(sceneFile)) 

                    # JPEG
                    filename3 =  (filename2.split(".")[0])
                    filename4 = filename3 + "_Pose.jpg" if "Pose" not in filename3 else filename3 + ".jpg"
                    outputPath = dir_path + "/" + filename4 
                    render(ro, 'JPEG', False, outputPath)

                    # PNG
                    filename3 =  (filename2.split(".")[0])
                    filename4 = filename3 + "_Pose.png" if "Pose" not in filename3 else filename3 + ".png"
                    outputPath = dir_path + "/" + filename4 
                    render(ro, 'PNG', True, outputPath)

                    # PSD
                    filename3 =  (filename2.split(".")[0])
                    filename4 = filename3 + "_Pose.psd" if "Pose" not in filename3 else filename3 + ".psd"
                    outputPath = dir_path + "/" + filename4 
                    render(ro, 'PSD', True, outputPath)

                    
                    mset.clearTestLog()
        except FileNotFoundError:
            print("The file is not a scene file!")
###################################################################################################  end batchRender

batchRender()