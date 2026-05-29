# -*- coding: utf-8 -*-

import mset
import os


################################################################################################### sceneList
sceneList = []

PluginPath = mset.getPluginPath()
file_path = os.path.join(os.path.dirname(PluginPath), "RenderPath.txt")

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
    
    ro.images.samples = 30
    # ro.images.rayTraceDenoiseMode = 'on'
    # ro.images.rayTraceDenoiseQuality = 'high'
    # ro.images.rayTraceDenoiseStrength = 0.9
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
                    filename_old = os.path.basename(sceneFile)
                    filename = filename_old.replace("CH_RM_PC", "CH_SKM_PC")
                    dir_path = os.path.dirname(os.path.dirname(sceneFile)) 

                    # JPEG

                    text = (filename.split(".")[0])  + "_Pose.jpg" # if "_Pose" not in (filename.split(".")[0]) else (filename.split(".")[0]) + ".jpg"
                    outputPath = dir_path + "/" + text 
                    render(ro, 'JPEG', False, outputPath)

                    # # PNG
                    # text = (filename.split(".")[0])  + "_Pose.png" if "_Pose" not in (filename.split(".")[0]) else (filename.split(".")[0]) + ".png"
                    # outputPath = dir_path + "/" + text 
                    # render(ro, 'PNG', True, outputPath)

                    # # PSD
                    # text = (filename.split(".")[0])  + "_Pose.psd" if "_Pose" not in (filename.split(".")[0]) else (filename.split(".")[0]) + ".psd"
                    # outputPath = dir_path + "/" + text 
                    # render(ro, 'PSD', True, outputPath)
                    
                    mset.clearTestLog()
                    print (text)
        except FileNotFoundError:
            print("The file is not a scene file!")
###################################################################################################  end batchRender

batchRender()