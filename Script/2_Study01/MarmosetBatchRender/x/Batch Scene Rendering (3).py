"""
Batch Rendering

To render a set of scenes individually, you could create a scene with the lights/camera set up
how you would like, then run this plugin after configuring a list of files you want to render.
"""

import mset
import time

# List of scenes to load and render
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

"D:/ALIKE/03.Graphics/GraphicTrunk/Town/Res/TW_SKM_Res_PowerPlant_C01/4_Marmoset/TW_SKM_Res_PowerPlant_C01.tbscene"
"D:/ALIKE/03.Graphics/GraphicTrunk/Town/Res/TW_SKM_Res_PowerPlant_A01/4_Marmoset/TW_SKM_Res_PowerPlant_A01.tbscene",
"D:/ALIKE/03.Graphics/GraphicTrunk/Town/Res/TW_SKM_Res_PowerPlant_B01/4_Marmoset/TW_SKM_Res_PowerPlant_B01.tbscene",
]


# Renders all scenes in the scene list

def batchRender():
    for sceneFile in sceneList:
            mset.loadScene(sceneFile)
            scene = mset.getAllObjects()
            # Find a Camera:
            # for c in scene:
            #     if isinstance(c, mset.CameraObject):
            #         cam: mset.CameraObject = c
                    # cam.position = [-205,558,167]
                    # cam.rotation = [-11,-25,527]
                    # print(cam.position)
                    # print(cam.rotation)

            ## Find a RenderObject:
            for o in scene:
                if isinstance(o, mset.RenderObject):
                    ro: mset.RenderObject = o
                    #ro.images.outputPath = "D:/Temp"
                    # ro.images.format = 'PNG' 
                    ro.images.format = 'JPEG' 
                    ro.images.samples = 100
                    ro.images.overwrite = True
                    ro.images.transparency = False

                    ro.images.rayTraceDenoiseMode = 'on'
                    ro.images.rayTraceDenoiseQuality = 'medium'
                    ro.images.rayTraceDenoiseStrength = 0.7

                    ro.renderImages()
                    # time.sleep(5)

            # for o in scene:
            #     if isinstance(o, mset.RenderObject):
            #         ro: mset.RenderObject = o
            #         #ro.images.outputPath = "D:/Temp"
            #         ro.images.format = 'PNG' 
            #         ro.images.samples = 10
            #         ro.images.overwrite = True
            #         ro.images.transparency = True
            #         ro.renderImages()



# UI Functionality
window = mset.UIWindow("Batch Renderer")
window.visible = True


def addScene():
    path = mset.showOpenFileDialog()
    if path != '':
        sceneList.append(path)
    renderUI()


def editScene(field, index):
    path = mset.showOpenFileDialog()
    if path != '':
        field.value = path
        sceneList[index] = path


def renderUI():
    window.clearElements()

    # add_button = mset.UIButton("Add Scene")
    # add_button.onClick = addScene
    # window.addElement(add_button)

    # window.addReturn()

    # for index, scene in enumerate(sceneList):
    #     field = mset.UITextField()
    #     field.value = scene
    #     window.addElement(field)

    #     file_button = mset.UIButton("...")
    #     file_button.onClick = lambda f=field, i=index: editScene(f, i)
    #     window.addElement(file_button)
    #     window.addReturn()

    # window.addReturn()

    render_button = mset.UIButton("Render Image")
    render_button.onClick = lambda: batchRender()
    window.addElement(render_button)


    close_button = mset.UIButton("Close")
    close_button.onClick = lambda: mset.shutdownPlugin()
    window.addElement(close_button)


renderUI()
