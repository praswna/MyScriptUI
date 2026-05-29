
import mset
import os

sceneList = [
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Base/TW_SKM_Base_Castle_A01/4_Marmoset/TW_SKM_Base_Castle_A01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Base/TW_SKM_Base_Castle_B01/4_Marmoset/TW_SKM_Base_Castle_B01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Base/TW_SKM_Base_Castle_C01/4_Marmoset/TW_SKM_Base_Castle_C01.tbscene",

    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Etc/TW_SKM_Etc_Floating_A01/4_Marmoset/TW_SKM_Etc_Floating_A01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Func/TW_SKM_Func_Balloon_A01/4_Marmoset/TW_SKM_Func_Balloon_A01.tbscene",

    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Func/TW_SKM_Func_BuildEquip_A01/4_Marmoset/TW_SKM_Func_BuildEquip_A01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Func/TW_SKM_Func_BuildEquip_B01/4_Marmoset/TW_SKM_Func_BuildEquip_B01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Func/TW_SKM_Func_BuildEquip_C01/4_Marmoset/TW_SKM_Func_BuildEquip_C01.tbscene",

    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Func/TW_SKM_Func_CardGrowth_A01/4_Marmoset/TW_SKM_Func_CardGrowth_A01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Func/TW_SKM_Func_CardGrowth_B01/4_Marmoset/TW_SKM_Func_CardGrowth_B01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Func/TW_SKM_Func_CardGrowth_C01/4_Marmoset/TW_SKM_Func_CardGrowth_C01.tbscene",

    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Func/TW_SKM_Func_Consume_A01/4_Marmoset/TW_SKM_Func_Consume_A01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Func/TW_SKM_Func_Consume_B01/4_Marmoset/TW_SKM_Func_Consume_B01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Func/TW_SKM_Func_Consume_C01/4_Marmoset/TW_SKM_Func_Consume_C01.tbscene",

    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Func/TW_SKM_Func_Explore_A01/4_Marmoset/TW_SKM_Func_Explore_A01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Func/TW_SKM_Func_Explore_B01/4_Marmoset/TW_SKM_Func_Explore_B01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Func/TW_SKM_Func_Explore_C01/4_Marmoset/TW_SKM_Func_Explore_C01.tbscene",

    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Func/TW_SKM_Func_SpellEquip_A01/4_Marmoset/TW_SKM_Func_SpellEquip_A01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Func/TW_SKM_Func_SpellEquip_B01/4_Marmoset/TW_SKM_Func_SpellEquip_B01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Func/TW_SKM_Func_SpellEquip_C01/4_Marmoset/TW_SKM_Func_SpellEquip_C01.tbscene",

    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Func/TW_SKM_Func_UnitEquip_A01/4_Marmoset/TW_SKM_Func_UnitEquip_A01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Func/TW_SKM_Func_UnitEquip_B01/4_Marmoset/TW_SKM_Func_UnitEquip_B01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Func/TW_SKM_Func_UnitEquip_C01/4_Marmoset/TW_SKM_Func_UnitEquip_C01.tbscene",

    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Res/TW_SKM_Res_Lumber_A01/4_Marmoset/TW_SKM_Res_Lumber_A01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Res/TW_SKM_Res_Lumber_B01/4_Marmoset/TW_SKM_Res_Lumber_B01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Res/TW_SKM_Res_Lumber_C01/4_Marmoset/TW_SKM_Res_Lumber_C01.tbscene",

    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Res/TW_SKM_Res_Mine_A01/4_Marmoset/TW_SKM_Res_Mine_A01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Res/TW_SKM_Res_Mine_B01/4_Marmoset/TW_SKM_Res_Mine_B01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Res/TW_SKM_Res_Mine_C01/4_Marmoset/TW_SKM_Res_Mine_C01.tbscene",

    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Res/TW_SKM_Res_OilSilo_A01/4_Marmoset/TW_SKM_Res_OilSilo_A01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Res/TW_SKM_Res_OilSilo_B01/4_Marmoset/TW_SKM_Res_OilSilo_B01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Res/TW_SKM_Res_OilSilo_C01/4_Marmoset/TW_SKM_Res_OilSilo_C01.tbscene",

    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Res/TW_SKM_Res_PowerPlant_A01/4_Marmoset/TW_SKM_Res_PowerPlant_A01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Res/TW_SKM_Res_PowerPlant_B01/4_Marmoset/TW_SKM_Res_PowerPlant_B01.tbscene",
    "D:/ALIKE/03.Graphics/GraphicTrunk/Town/Res/TW_SKM_Res_PowerPlant_C01/4_Marmoset/TW_SKM_Res_PowerPlant_C01.tbscene"
]
def batchRender():
    for sceneFile in sceneList:
        if(not os.path.isfile(sceneFile)):
            print("Scene " + sceneFile + " does not exist! Continuing...")
            continue  
        try:  
            mset.loadScene(sceneFile)

            scene = mset.getAllObjects()
######### CAMERA
            # for c in scene:
            #     if isinstance(c, mset.CameraObject):
            #         cam: mset.CameraObject = c
                    # cam.position = [-205,558,167]
                    # cam.rotation = [-11,-25,527]
                    # print(cam.position)
                    # print(cam.rotation)
######### JPG
            for o in scene:
                if isinstance(o, mset.RenderObject):
                    ro: mset.RenderObject = o
                    ro.images.format = 'JPEG' 
                    ro.images.samples = 100
                    ro.images.overwrite = True
                    ro.images.transparency = False                 
                    ro.images.rayTraceDenoiseMode = 'on'
                    ro.images.rayTraceDenoiseQuality = 'high'
                    ro.images.rayTraceDenoiseStrength = 0.9

                    
                    filename = os.path.basename(sceneFile)
                    text = (filename.split(".")[0]) + "_Pose.jpg"
                    
                    dir_path = os.path.dirname(os.path.dirname(sceneFile)) ##### D:\ALIKE\03.Graphics\GraphicTrunk\Town\Base\TW_SKM_Base_Castle_A01\
                    # dir_path = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(sceneFile))))  ##### D:\ALIKE\03.Graphics\GraphicTrunk\Town\

                    ro.images.outputPath = dir_path + "/" + text 
                    ro.renderImages()
######### PNG
            for o in scene:
                if isinstance(o, mset.RenderObject):
                    ro: mset.RenderObject = o
                    ro.images.format = 'PNG' 
                    ro.images.samples = 100
                    ro.images.overwrite = True
                    ro.images.transparency = True                 
                    ro.images.rayTraceDenoiseMode = 'on'
                    ro.images.rayTraceDenoiseQuality = 'high'
                    ro.images.rayTraceDenoiseStrength = 0.9

                    
                    filename = os.path.basename(sceneFile)
                    text = (filename.split(".")[0]) + "_Pose.png"
                    
                    dir_path = os.path.dirname(os.path.dirname(sceneFile)) ##### D:\ALIKE\03.Graphics\GraphicTrunk\Town\Base\TW_SKM_Base_Castle_A01\
                    # dir_path = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(sceneFile))))  ##### D:\ALIKE\03.Graphics\GraphicTrunk\Town\

                    ro.images.outputPath = dir_path + "/" + text 
                    ro.renderImages()
        except FileNotFoundError:
            print("The file is not a scene file!")

batchRender()
