# -*- coding: utf-8 -*-

import mset
import os

# mset.saveScene("")
################################################################################################### sceneList
sceneList = []

PluginPath = mset.getPluginPath()
file_path = os.path.join(os.path.dirname(PluginPath), "RenderVideos.txt")
# decoded_text = file_path.decode('utf-8')
if not os.path.exists(file_path):
    with open(file_path, "w"):
        pass  # creates an empty file
else :
    with open(file_path, "r") as file:
        for line in file:
            sceneList.append(line.strip())
################################################################################################### batchRender

def batchRender():
    for sceneFile in sceneList:
        if(not os.path.isfile(sceneFile)):
            print("Scene " + sceneFile + " does not exist! Continuing...")
            continue  
        try:  
            mset.loadScene(sceneFile)
            mset.renderVideos()
            mset.clearTestLog()
        except FileNotFoundError:
            print("The file is not a scene file!")
###################################################################################################  end batchRender

batchRender()