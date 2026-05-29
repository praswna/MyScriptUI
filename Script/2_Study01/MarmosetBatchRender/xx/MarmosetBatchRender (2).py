
import mset
import os

sceneList = [
    ##OUTSOURCING##
    "D:/ALIKE/03.Graphics/GraphicTrunk/Character/PC/CH_SKM_PC_MechaGolem_A01/4_Marmoset/CH_RM_PC_MechaGolem_A01_Pose.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Character/PC/CH_SKM_PC_Spectre_A01/4_Marmoset/CH_RM_PC_Spectre_A01_Pose.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Character/PC/CH_SKM_PC_Bomber_A01/4_Marmoset/CH_RM_PC_Bomber_A01_Pose.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Character/PC/CH_SKM_PC_Bombat_A01/04_Marmoset/CH_RM_PC_BombBat_A01_Pose.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Character/PC/CH_SKM_PC_FoolGiant_A01/4_Marmoset/CH_RM_PC_FoolZiant_A01_Pose.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Character/PC/CH_SKM_PC_LittleYetti_A01/4_Marmoset/CH_RM_PC_LittleYetti_A01_Pose.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Character/PC/CH_SKM_PC_AngryLamb_A01/4_Marmoset/CH_RM_PC_AngryLamb_A01_Pose.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Character/PC/CH_SKM_PC_Necromancer_A01/4_Marmoset/CH_RM_PC_Necromancer_A01_Pose.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Character/PC/CH_SKM_PC_FireFlyTree_A01/4_Marmoset/CH_SKM_PC_FireFlyTree_A01_Pose.tbscene"
    "D:/ALIKE/03.Graphics/GraphicTrunk/Character/PC/CH_SKM_PC_Astrologist_A01/4_Marmoset/CH_RM_PC_Astrologist_A01_Pose.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Character/PC/CH_SKM_PC_CardSoldier_A01/4_Marmoset/CH_RM_PC_CardSoldier_A01_Pose.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Character/PC/CH_SKM_PC_MoonWarrior_A01/4_Marmoset/CH_RM_PC_MoonWarrior_A01_Pose.tbscene",

    ##INHOUSE##
    "D:/ALIKE/03.Graphics/GraphicTrunk/Character/PC/CH_SKM_PC_GatlingGun_A01/4_Marmoset/CH_SKM_PC_GatlingGun_A01_Pose.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Character/PC/CH_SKM_PC_FountainofMana_A01/4_Marmoset/CH_SKM_PC_FountainofMana_A01_Pose.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Character/PC/CH_SKM_PC_Wisp_A01/4_Marmoset/CH_SKM_PC_Wisp_A01_Pose.tbscene"

]

samples = 1
rayTraceDenoiseMode = 'off'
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

window = mset.UIWindow("Marmoset Batch Renderer")
Render_button = mset.UIButton("Render Images")
Render_button.onClick = batchRender
window.addElement(Render_button)