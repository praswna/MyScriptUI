(
Global floater_Scatter
Global floater_AssemblyTool
try (if floater_Scatter.dialogBar then (cui.UnRegisterDialogBar floater_Scatter); closeRolloutFloater floater_Scatter) catch()
	-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
local floaterTitle = "Scatter"
local iniPath = (getFilenamePath (getThisScriptFilename())) + "INI\\"
local iniFile = iniPath + "Scatter_Settings.ini"
local fl0W = 220; local fl0H = (ATfn_.GetINI 0 iniFile floaterTitle "LastSize" [fl0W,760])[2]
-- local fl0P = ATfn_.GetINI 0 iniFile floaterTitle "LastPosition" [50,50]
local colCHBX = ATfn_.GetINI 0 (iniPath + "AssemblyTool_Settings.ini") "Preferences" "color_PS_ChBxColor" [255,156,0]
local ExcludedControls = #("prgrs_SC_ProBar", "tmr_SC_prgrsFade", "btn_SC_DockLeft", "btn_SC_DockFloat", "btn_SC_DockRight", "razdel00")
	----=Scatter==========================================================================================================================
local roll_SC_Title = "Scatter"
local ToScatterArr
local ScatterOnArr
local UnitScale = units.decodeValue "6000mm"
local LastPath_OpenTexture = ATfn_.GetINI 1 iniFile roll_SC_Title "LastPath_OpenTexture" ""
local LastPath_SaveTexture = ATfn_.GetINI 1 iniFile roll_SC_Title "LastPath_SaveTexture" ""
local WorkingMapSize = [1024,1024]
local ScatterMapBlack = 0
local ScatterMapWhite = 255
local Scatter_BitmapFilename = (getFilenamePath (getThisScriptFilename())) + "ScatterMap.bmp"
local Scatter_FromEditorMap = Checker color1:black color2:white
local Scatter_BitmapTexture = BitmapTexture name:"Scatter_BitmapTexture" fileName:Scatter_BitmapFilename
local Scatter_MapMaterial = StandardMaterial name:"Scatter_MapMaterial" diffuseMap:Scatter_BitmapTexture
showTextureMap Scatter_MapMaterial Scatter_MapMaterial.diffusemap on
local ScatterMapPlane = GetNodeByName "ScatterMapPlane"
local LockKoef = 0.
local DSKoeff = sysInfo.DesktopSizeUnscaled[1]/sysInfo.DesktopSize[1]
local bmRollHon = 890*DSKoeff
local bmRollHoff = 518*DSKoeff
	-------
rollout rollout_SC_ roll_SC_Title
(
local yp1 = #(18, 158, 280, 371, 440, 584)
local DockX = 181; local DockW = 13; local rh = 3; local hc = [160,160,160]
button btn_SC_DockLeft "<" pos:[DockX-DockW,0] width:DockW height:10 tooltip:" Dock Left "
button btn_SC_DockFloat "::" pos:[DockX,0] width:DockW height:10 tooltip:" Float "
button btn_SC_DockRight ">" pos:[DockX+DockW,0] width:DockW height:10 tooltip:" Dock Right "
on btn_SC_DockLeft pressed do (ATfn_.DockFloaterSide floater_Scatter iniFile "left")
on btn_SC_DockRight pressed do (ATfn_.DockFloaterSide floater_Scatter iniFile "right")
on btn_SC_DockFloat pressed do (ATfn_.DockFloaterFloat floater_Scatter iniFile fl0W fl0H)
	-------
label lbl_SC_ToScater "With :" pos:[2,yp1[1]-16] tooltip:" Scatter With Objects "
radiobuttons rdbtn_SC_SelectedOrList "" labels:#("Selected","List") pos:[38,yp1[1]-16] columns:2 offsets:#([0,0],[5,0]) default:2 tooltip:" Scatter With Selected Scene Objects \n Or Scatter With Objects In List "
button btn_SC_ToScatterAddObj "+" width:22 height:21 pos:[0,yp1[1]] images:ATIcons[1] tooltip:" Add Scattered Objects "
button btn_SC_ToScatterRemoveObj "-" width:22 height:21 pos:[26,yp1[1]] images:ATIcons[2] tooltip:" Remove Objects From Scattered "
button btn_SC_ToScatterRemoveAllObj "_" width:22 height:21 pos:[52,yp1[1]] images:ATIcons[3] tooltip:" Remove All Scattered Objects From List "
button btn_SC_ToScatterSelectAll "All" width:22 height:21 pos:[78,yp1[1]] images:ATIcons[4] tooltip:" Select All Scattered Objects "
multiListBox mlbx_SC_ToScatter items:#() width:(fl0W-16) height:7 pos:[2,yp1[1]+22] selection:0 tooltip:" Scattered Objects "

label lbl_SC_ScatterOn "On :" pos:[2,yp1[2]-16] tooltip:" Scatter On Objects "
button btn_SC_ScatterOnAddObj "+" width:22 height:21 pos:[0,yp1[2]] images:ATIcons[1] tooltip:" Add Ground Objects "
button btn_SC_ScatterOnRemoveObj "-" width:22 height:21 pos:[26,yp1[2]] images:ATIcons[2] tooltip:" Remove Objects From Ground "
button btn_SC_ScatterOnRemoveAllObj "_" width:22 height:21 pos:[52,yp1[2]] images:ATIcons[3] tooltip:" Remove All Ground Objects From List "
button btn_SC_ScatterOnSelectAll "All" width:22 height:21 pos:[78,yp1[2]] images:ATIcons[4] tooltip:" Select All Ground Objects "
multilistBox mlbx_SC_ScatterOn items:#() width:(fl0W-16) height:7 pos:[2,yp1[2]+22] selection:0 tooltip:" For Scattered On Them Objects "

radiobuttons rdbtn_SC_RandomArray pos:[40,yp1[3]] labels:#("Random","Array") offsets:#([0,0],[10,0]) default:1

spinner spnr_SC_PObjCount "Count:" pos:[20,yp1[3]+16] width:64 range:[1,9999,50] type:#integer scale:1 enabled:(rdbtn_SC_RandomArray.state==1) toolTip:" Count Of Objects Used "
spinner spnr_SC_PObjOffset "Offset:" pos:[105,yp1[3]+16] width:76 range:[-9999,9999,0] type:#float scale:1 enabled:true toolTip:" Offset By Z "
checkButton chbtn_SC_PObjMatchFace "N" width:22 height:21 pos:[185,yp1[3]+12] images:ATIcons[21] checked:false highlightColor:colCHBX toolTip:" Align Scattered Object To Surface Normal "

label lbl_SC_ArrayCount "Count" pos:[27,yp1[3]+32] enabled:(rdbtn_SC_RandomArray.state==2)
spinner spnr_SC_ArrayCountX "X " pos:[9,yp1[3]+45] width:61 range:[1,9999,1] type:#integer enabled:(rdbtn_SC_RandomArray.state==2)
spinner spnr_SC_ArrayCountY "Y " pos:[9,yp1[3]+62] width:61 range:[1,9999,1] type:#integer enabled:(rdbtn_SC_RandomArray.state==2)
label lbl_SC_ArrayStep "Step" pos:[96,yp1[3]+32] enabled:(rdbtn_SC_RandomArray.state==2)
spinner spnr_SC_ArrayStepX "" pos:[73,yp1[3]+45] width:65 range:[0,99999,0] type:#float scale:0.1 enabled:(rdbtn_SC_RandomArray.state==2)
spinner spnr_SC_ArrayStepY "" pos:[73,yp1[3]+62] width:65 range:[0,99999,0] type:#float scale:0.1 enabled:(rdbtn_SC_RandomArray.state==2)
label lbl_SC_ArrayJitter "Jitter" pos:[162,yp1[3]+32] enabled:(rdbtn_SC_RandomArray.state==2)
spinner spnr_SC_ArrayJitterX "" pos:[141,yp1[3]+45] width:65 range:[0,99999,0] type:#float scale:0.1 enabled:(rdbtn_SC_RandomArray.state==2)
spinner spnr_SC_ArrayJitterY "" pos:[141,yp1[3]+62] width:65 range:[0,99999,0] type:#float scale:0.1 enabled:(rdbtn_SC_RandomArray.state==2)

button btn_SC_PObjRandomRotation "RandomRotation" pos:[-4,yp1[4]-12] width:28 height:28 border:false enabled:true images:ATIcons[9] tooltip:" Lmb - Random Rotate Selected \n Rmb - Restore Rotation "
label lbl_SC_PObjRotation "Rotation" pos:[36,yp1[4]-10] tooltip:" Random Rotation "
button btn_SC_PObjRotationReset "R" pos:[81,yp1[4]-9] width:14 height:14 images:ATIcons[19] toolTip:" Lmb - Reset Rotation Spiners Value \n Rmb - Random Rotation Spiners Value "
local RTogX = 0
checkButton chbtn_SC_PObjRotationXTogg "X" pos:[RTogX,yp1[4]+15] width:16 height:16 checked:false highlightColor:[204,64,64] tooltip:" Random X Rotation Toggle "
checkButton chbtn_SC_PObjRotationYTogg "Y" pos:[RTogX,yp1[4]+32] width:16 height:16 checked:false highlightColor:[63,164,63] tooltip:" Random Y Rotation Toggle "
checkButton chbtn_SC_PObjRotationZTogg "Z" pos:[RTogX,yp1[4]+49] width:16 height:16 checked:false highlightColor:[70,114,255] tooltip:" Random Z Rotation Toggle "
local RMinX = RTogX+15
label lbl_SC_PObjRotationMin "Min" pos:[RMinX+14,yp1[4]+2] tooltip:" Random Rotation "
spinner spnr_SC_PObjRotationXMin pos:[RMinX,yp1[4]+15] width:40 range:[-360,360,-0] type:#integer scale:1 enabled:(chbtn_SC_PObjRotationXTogg.state) toolTip:" Random X Rotation CCW "
spinner spnr_SC_PObjRotationYMin pos:[RMinX,yp1[4]+32] width:40 range:[-360,360,-0] type:#integer scale:1 enabled:(chbtn_SC_PObjRotationYTogg.state) toolTip:" Random Y Rotation CCW "
spinner spnr_SC_PObjRotationZMin pos:[RMinX,yp1[4]+49] width:40 range:[-360,360,-0] type:#integer scale:1 enabled:(chbtn_SC_PObjRotationZTogg.state) toolTip:" Random Z Rotation CCW "
local RMaxX = RMinX+40
label lbl_SC_PObjRotationMax "Max" pos:[RMaxX+10,yp1[4]+2] tooltip:" Random Rotation "
spinner spnr_SC_PObjRotationXMax pos:[RMaxX,yp1[4]+15] width:40 range:[-360,360,0] type:#integer scale:1 enabled:(chbtn_SC_PObjRotationXTogg.state) toolTip:" Random X Rotation CW "
spinner spnr_SC_PObjRotationYMax pos:[RMaxX,yp1[4]+32] width:40 range:[-360,360,0] type:#integer scale:1 enabled:(chbtn_SC_PObjRotationYTogg.state) toolTip:" Random Y Rotation CW "
spinner spnr_SC_PObjRotationZMax pos:[RMaxX,yp1[4]+49] width:40 range:[-360,360,0] type:#integer scale:1 enabled:(chbtn_SC_PObjRotationZTogg.state) toolTip:" Random Z Rotation CW "

button btn_SC_PObjRandomScale "RandomScale" pos:[108,yp1[4]-12] width:28 height:28 border:false enabled:true images:ATIcons[9] tooltip:" Lmb - Random Scale Selected \n Rmb - Restore Scale "
label lbl_SC_PObjScale "Scale" pos:[154,yp1[4]-10] tooltip:" Random Scale "
button btn_SC_PObjScaleReset "R" pos:[193,yp1[4]-9] width:14 height:14 images:ATIcons[19] toolTip:" Lmb - Reset Scale Spiners Value \n Rmb - Random Scale Spiners Value "
local STogX = 102
checkButton chbtn_SC_PObjScaleXTogg "X" pos:[STogX,yp1[4]+15] width:16 height:16 checked:false highlightColor:[204,64,64] tooltip:" Random X Scale Toggle "
checkButton chbtn_SC_PObjScaleYTogg "Y" pos:[STogX,yp1[4]+32] width:16 height:16 checked:false highlightColor:[63,164,63] tooltip:" Random Y Scale Toggle "
checkButton chbtn_SC_PObjScaleZTogg "Z" pos:[STogX,yp1[4]+49] width:16 height:16 checked:false highlightColor:[70,114,255] tooltip:" Random Z Scale Toggle "
local SMinX = STogX+29
checkButton chbtn_SC_PObjScaleLock "[" pos:[SMinX-12,yp1[4]+15] width:12 height:50 checked:true highlightColor:colCHBX tooltip:" Lock Scale Toggle "
label lbl_SC_PObjScaleMin "Min" pos:[SMinX+10,yp1[4]+2] tooltip:" Random Scale "
spinner spnr_SC_PObjScaleXMin pos:[SMinX,yp1[4]+15] width:38 range:[1,9999,100] type:#integer scale:1 enabled:(chbtn_SC_PObjScaleXTogg.state) toolTip:" Random X Scale Minimum "
spinner spnr_SC_PObjScaleYMin pos:[SMinX,yp1[4]+32] width:38 range:[1,9999,100] type:#integer scale:1 enabled:(chbtn_SC_PObjScaleYTogg.state) toolTip:" Random Y Scale Minimum "
spinner spnr_SC_PObjScaleZMin pos:[SMinX,yp1[4]+49] width:38 range:[1,9999,100] type:#integer scale:1 enabled:(chbtn_SC_PObjScaleZTogg.state) toolTip:" Random Z Scale Minimum "
local SMaxX = SMinX+38
label lbl_SC_PObjScaleMax "Max" pos:[SMaxX+8,yp1[4]+2] tooltip:" Random Scale "
spinner spnr_SC_PObjScaleXMax pos:[SMaxX,yp1[4]+15] width:38 range:[1,9999,100] type:#integer scale:1 enabled:(chbtn_SC_PObjScaleXTogg.state) toolTip:" Random X Scale Maximum "
spinner spnr_SC_PObjScaleYMax pos:[SMaxX,yp1[4]+32] width:38 range:[1,9999,100] type:#integer scale:1 enabled:(chbtn_SC_PObjScaleYTogg.state) toolTip:" Random Y Scale Maximum "
spinner spnr_SC_PObjScaleZMax pos:[SMaxX,yp1[4]+49] width:38 range:[1,9999,100] type:#integer scale:1 enabled:(chbtn_SC_PObjScaleZTogg.state) toolTip:" Random Z Scale Maximum "

button btn_SC_ScatterObjects "Scatter" pos:[0,yp1[5]] width:73 height:39 tooltip:" Scatter Objects "
button btn_SC_ReplaceSelected "Replace" pos:[75,yp1[5]] width:65 height:39 tooltip:" Randomly Replace Selected \n With Objects From List "
button btn_SC_ReScatterSelected "Rescatter" pos:[142,yp1[5]] width:65 height:39 tooltip:" Rescatter Selected Objects (No Copy) "

progressBar prgrs_SC_ProBar pos:[0,yp1[5]+42] width:(fl0W-13) height:10 value:0 color:orange
timer tmr_SC_prgrsFade interval:((3*1000/68) as integer) active:false
on tmr_SC_prgrsFade tick do (ATfn_.ProgBarFade prgrs_SC_ProBar tmr_SC_prgrsFade)

checkButton chbtn_SC_ScatterByMap "" pos:[6,yp1[6]-88] width:14 height:14 checked:true highlightColor:colCHBX toolTip:" Scatter By Map Toggle "
label lbl_SC_ScatterByMap "Scatter By Map" pos:[24,yp1[6]-88]

checkButton razdel00 "" tooltip:"" pos:[0,yp1[6]-72] width:fl0W height:rh highlightColor:hc checked:true enabled:false

button btn_SC_Map1CreatePlane "+" width:22 height:21 pos:[0,yp1[6]-67] images:ATIcons[20] tooltip:" Create Map Plane "
button btn_SC_Map1SelectMapPlane "S" width:22 height:21 pos:[23,yp1[6]-67] images:ATIcons[4] tooltip:" Select Map Plane "
checkbutton chbtn_SC_Map1FreezeMapPlane "F" width:22 height:21 pos:[46,yp1[6]-67] checked:false images:ATIcons[5] highlightColor:colCHBX tooltip:" Freeze Map Plane "
checkbutton chbtn_SC_Map1HideMapPlane "H" width:22 height:21 pos:[69,yp1[6]-67] checked:false images:ATIcons[6] highlightColor:colCHBX tooltip:" Hide Map Plane "
button btn_SC_Map1FitPlane "Fit" width:22 height:21 pos:[95,yp1[6]-67] images:ATIcons[13] tooltip:" Lmb - Fit Map Plane To Ground \n Rmb - Fit Square Map Plane To Ground "
spinner spnr_SC_Map1Opacity "Opacity:" pos:[148,yp1[6]-65] width:58 range:[0,100,50] type:#integer

bitmap bmp_SC_Map1Preview pos:[3,yp1[6]-45] width:200 height:200 align:#center

mapbutton mapbtn_SC_Map1NewMap "NewMap" pos:[0,yp1[6]+157] width:22 height:21 images:ATIcons[17] toolTip:" New Map To Active Slot "
button btn_SC_Map1FromEditor "From" pos:[23,yp1[6]+157] width:22 height:21 images:ATIcons[15] toolTip:" Copy Map From Active Slot "
button btn_SC_Map1OpenMap "Open" pos:[46,yp1[6]+157] width:22 height:21 images:ATIcons[8] toolTip:""
button btn_SC_Map1ToPhotoshop "ToPhotoshop" pos:[69,yp1[6]+157] width:22 height:21 images:ATIcons[7] toolTip:" Send To Photoshop "
button btn_SC_Map1UpdatePreview "Update" pos:[92,yp1[6]+157] width:22 height:21 images:ATIcons[14] toolTip:" Update Working Map Preview "
button btn_SC_Map1Snapshot "Snapshot" pos:[162,yp1[6]+157] width:22 height:21 checked:false images:ATIcons[11] toolTip:"  "
button btn_SC_Map1SaveMap "Save" pos:[185,yp1[6]+157] width:22 height:21 images:ATIcons[12] toolTip:""

checkbutton chbtn_SC_Map1TilingLock "[" pos:[2,yp1[6]+193] width:12 height:33 checked:true highlightColor:colCHBX
label lbl_SC_Map1Tiling "Coord.   Tiling" pos:[2,yp1[6]+179]
spinner spnr_SC_Map1TilingU "U:" pos:[24,yp1[6]+193] width:59 range:[-999,999,1.] type:#float scale:0.001
spinner spnr_SC_Map1TilingV "V:" pos:[24,yp1[6]+210] width:59 range:[-999,999,1.] type:#float scale:0.001
label lbl_SC_Map1Offset "Offset" pos:[110,yp1[6]+179]
spinner spnr_SC_Map1OffsetU "U:" pos:[95,yp1[6]+193] width:55 range:[-999,999,0.] type:#float scale:0.001
spinner spnr_SC_Map1OffsetV "V:" pos:[95,yp1[6]+210] width:55 range:[-999,999,0.] type:#float scale:0.001
label lbl_SC_Map1AngleW "Angle W" pos:[162,yp1[6]+196]
spinner spnr_SC_Map1AngleW pos:[154,yp1[6]+210] width:53 range:[-999,999,0.] type:#float scale:0.1
button btn_SC_Map1ResetCoord "R" pos:[189,yp1[6]+180] width:18 height:16 images:ATIcons[19] checked:false toolTip:" Reset Map Coordinates "
checkbutton chbtn_SC_Map1OutputInvert "Invert" pos:[2,yp1[6]+227] width:40 height:20 images:ATIcons[18] checked:false highlightColor:colCHBX
spinner spnr_SC_Map1OutputAmount "Output Amount:" pos:[75,yp1[6]+228] width:110 range:[-999,999,1.] type:#float scale:0.01
button btn_SC_Map1OutputReset "R" pos:[189,yp1[6]+228] width:18 height:16 images:ATIcons[19] checked:false toolTip:" Resets Output Amount, RGB Offset and \n RGB Level to Defaults "
spinner spnr_SC_Map1OutputRGBOffset "RGB Offset:" pos:[35,yp1[6]+246] width:85 range:[-999,999,0.] type:#float scale:0.01
spinner spnr_SC_Map1OutputRGBLevel "Level:" pos:[137,yp1[6]+246] width:70 range:[-999,999,1.] type:#float scale:0.01

spinner spnr_SC_Map1WorkingMapSize "Working Map Size:" pos:[51,yp1[6]+267] width:88 range:[0,9999,1024] type:#integer
spinner spnr_SC_Map1MapBlack "Black <=" pos:[33,yp1[6]+284] width:55 range:[0,255,0] type:#integer toolTip:" Working Map Black Threshold "
spinner spnr_SC_Map1MapWhite "White >=" pos:[125,yp1[6]+284] width:55 range:[0,255,255] type:#integer toolTip:" Working Map White Threshold "
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
local ToScatterControlsArr = for cntr in rollout_SC_.controls where (matchPattern cntr.name pattern:"*ToScatter*") collect cntr
local ByMapControlsArr = for cntr in rollout_SC_.controls where (matchPattern cntr.name pattern:"*_Map1*") collect cntr
local ArrayControls = for cntr in rollout_SC_.controls where (matchPattern cntr.name pattern:"*_Array*") collect cntr
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
	-----fn------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
FN fn_VerifyItems =
(
ToScatterArr = ATfn_.VerifyControlItems mlbx_SC_ToScatter
ScatterOnArr = ATfn_.VerifyControlItems mlbx_SC_ScatterOn
)
	-----fn------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
FN fn_compareByRayZMaxDecrease r1 r2 =
(
local r1ZMax = r1.pos.z
local r2ZMax = r2.pos.z
case of
	(
	(r1ZMax > r2ZMax): -1
	(r1ZMax < r2ZMax): 1
	default: 0
	)
)
	-----fn------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
FN fn_SaveBitmap Scatter_FromEditorMap Scatter_BitmapFilename =
(
-- local LastMap = renderMap Scatter_FromEditorMap size:WorkingMapSize
local LastMap = renderMap Scatter_FromEditorMap size:WorkingMapSize scale:UnitScale
LastMap.fileName = Scatter_BitmapFilename
save LastMap; close LastMap; free LastMap
)
	-----fn------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
FN fn_SetBitmapTextureValues Scatter_BitmapTexture =
(
Scatter_BitmapTexture.coords.U_Tiling = spnr_SC_Map1TilingU.value
Scatter_BitmapTexture.coords.V_Tiling = spnr_SC_Map1TilingV.value
Scatter_BitmapTexture.coords.U_Offset = spnr_SC_Map1OffsetU.value
Scatter_BitmapTexture.coords.V_Offset = spnr_SC_Map1OffsetV.value
Scatter_BitmapTexture.coords.W_angle = spnr_SC_Map1AngleW.value
Scatter_BitmapTexture.output.invert = chbtn_SC_Map1OutputInvert.state
Scatter_BitmapTexture.output.rgb_level = spnr_SC_Map1OutputRGBLevel.value
Scatter_BitmapTexture.output.rgb_offset = spnr_SC_Map1OutputRGBOffset.value
Scatter_BitmapTexture.output.output_amount = spnr_SC_Map1OutputAmount.value
)
	-----fn------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
FN fn_DefaultOutput =
(
chbtn_SC_Map1OutputInvert.state = false
spnr_SC_Map1OutputRGBLevel.value = 1.
spnr_SC_Map1OutputRGBOffset.value = 0.
spnr_SC_Map1OutputAmount.value = 1.
)
	-----fn------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
FN fn_DefaultCoord =
(
spnr_SC_Map1TilingU.value = 1.
spnr_SC_Map1TilingV.value = 1.
spnr_SC_Map1OffsetU.value = 0.
spnr_SC_Map1OffsetV.value = 0.
spnr_SC_Map1AngleW.value = 0.
)
	-----fn------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
FN fn_CreateScatterMapPlane =
(
local ScatterMapPlane = Plane name:"ScatterMapPlane" isFrozen:(chbtn_SC_Map1FreezeMapPlane.checked) isHidden:(chbtn_SC_Map1HideMapPlane.checked) width:1000 length:1000 widthsegs:1 lengthsegs:1 showFrozenInGray:false
-- undo off; ScatterMapPlane.rotation.controller = Rotation_Script(); undo on
undo off; setTransformLockFlags ScatterMapPlane #{4,5,6}; undo on
addModifier ScatterMapPlane (Edit_Mesh())
ScatterMapPlane.material = Scatter_MapMaterial
Scatter_MapMaterial.opacity = spnr_SC_Map1Opacity.value
showTextureMap Scatter_MapMaterial Scatter_MapMaterial.diffusemap on
return ScatterMapPlane
)
	-----fn---------------------------------------------------------------------------------------------------------------------------------------------------
FN fn_getSubMaps inArr deleteInputState =
(
local allSubMaps = #()
local subMaps = #()
for asmp in inArr do
	(
	subMaps = #(asmp)
	for smp in subMaps do
		(
-- 		join subMaps ( for i = 1 to (getNumSubTexmaps smp) where (Map = getSubTexmap smp i) != undefined collect Map )
		local getSub = #()
		for i = 1 to (getNumSubTexmaps smp) do
			(
			local Mat = copy (getSubTexmap smp i)
-- 			local Mat = (getSubTexmap smp i)
			setSubTexmap smp i Mat
-- 			if Mat != undefined then append getSub Mat
			if Mat != undefined then AppendIfUnique getSub Mat
			)
		join subMaps getSub
		)
	if deleteInputState then (deleteItem subMaps 1)
	for smp in subMaps do (append allSubMaps smp)
	subMaps = #()
	)
return allSubMaps
)
	-----fn---------------------------------------------------------------------------------------------------------------------------------------------------
	/*
FN fn_MapUnitsDivision Scatter_FromEditorMap UnitScale =
(
local SizeScaleClasses = #(Cellular, Dent, Marble, Noise, Perlin_Marble, Smoke, Speckle, Splat, Stucco)
local OffsetScaleClasses = #(Cellular, Dent, Marble, Noise, Perlin_Marble, Smoke, Speckle, Splat, Stucco, Water, Wood)
local allSubMaps = fn_getSubMaps #(Scatter_FromEditorMap) false
for m in allSubMaps do
	(
	if (FindItem SizeScaleClasses (ClassOf m) > 0) do (m.size /= UnitScale)
	if (FindItem OffsetScaleClasses (ClassOf m) > 0) do (m.coords.offset /= UnitScale)
	)
)
	-- */
	-----fn------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
FN fn_FitToGround ScatterMapPlane OnMinMax SquareState =
(
local SelMin = OnMinMax[3]; local SelMax = OnMinMax[4]
local ObjectsSize = SelMax - SelMin
local XSize = ObjectsSize[1]; local YSize = ObjectsSize[2]
local ScatterOnCenter = SelMin + (SelMax - SelMin)/2
if SquareState
then (ScatterMapPlane.width = ScatterMapPlane.length = amax XSize YSize)
else (ScatterMapPlane.width = XSize; ScatterMapPlane.length = YSize)
ScatterMapPlane.Position = [ScatterOnCenter[1],ScatterOnCenter[2],(SelMax[3] + (UnitScale/597.))]
)
	-----fn------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
FN fn_MapToPreview = (bmp_SC_Map1Preview.Bitmap = renderMap Scatter_BitmapTexture)
	-----fn------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on spnr_SC_Map1WorkingMapSize entered do (WorkingMapSize = [spnr_SC_Map1WorkingMapSize.value,spnr_SC_Map1WorkingMapSize.value])
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on spnr_SC_Map1MapBlack changed val do (if val > spnr_SC_Map1MapWhite.value then (spnr_SC_Map1MapWhite.value = val))
on spnr_SC_Map1MapBlack buttonup do (ScatterMapBlack = spnr_SC_Map1MapBlack.value; ScatterMapWhite = spnr_SC_Map1MapWhite.value)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on spnr_SC_Map1MapWhite changed val do (if val < spnr_SC_Map1MapBlack.value then (spnr_SC_Map1MapBlack.value = val))
on spnr_SC_Map1MapWhite buttonup do (ScatterMapBlack = spnr_SC_Map1MapBlack.value; ScatterMapWhite = spnr_SC_Map1MapWhite.value)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on rdbtn_SC_SelectedOrList changed state do (ToScatterControlsArr.enabled = btn_SC_ReplaceSelected.enabled = (state == 2))
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_Map1SaveMap pressed do
(
local NewPath = getSaveFileName caption:"Save Texture..." types:"All|*.*|" filename:LastPath_SaveTexture
if NewPath != undefined then
	(
	fn_SaveBitmap Scatter_BitmapTexture NewPath
	LastPath_SaveTexture = NewPath
	)
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_Map1OpenMap pressed do
(
local NewPath = getOpenFileName caption:"Load Texture..." types:"All|*.*|" filename:LastPath_OpenTexture
if NewPath != undefined then
	(	
	Scatter_BitmapTexture.fileName = NewPath
	fn_SaveBitmap Scatter_BitmapTexture Scatter_BitmapFilename
	Scatter_BitmapTexture.fileName = Scatter_BitmapFilename
	fn_SetBitmapTextureValues Scatter_BitmapTexture
	fn_MapToPreview()
	Scatter_MapMaterial.opacity = spnr_SC_Map1Opacity.value
	showTextureMap Scatter_MapMaterial Scatter_MapMaterial.diffusemap on
	LastPath_OpenTexture = NewPath
	)
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_Map1Snapshot pressed do
(
fn_SaveBitmap Scatter_BitmapTexture Scatter_BitmapFilename
fn_MapToPreview()							
fn_DefaultOutput(); fn_DefaultCoord()
fn_SetBitmapTextureValues Scatter_BitmapTexture
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_Map1ToPhotoshop pressed do
(
fn_SaveBitmap Scatter_BitmapTexture Scatter_BitmapFilename
fn_DefaultOutput(); fn_DefaultCoord()
local PsApp = CreateOLEObject "Photoshop.Application"
PsApp.open Scatter_BitmapFilename
PsApp.bringToFront()
releaseAllOLEObjects()
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_Map1UpdatePreview pressed do (fn_SetBitmapTextureValues Scatter_BitmapTexture; fn_MapToPreview())
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_Map1OutputReset pressed do (fn_DefaultOutput(); fn_SetBitmapTextureValues Scatter_BitmapTexture; fn_MapToPreview())
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_Map1ResetCoord pressed do (fn_DefaultCoord(); fn_SetBitmapTextureValues Scatter_BitmapTexture; fn_MapToPreview())
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_Map1FromEditor pressed do
(
Scatter_FromEditorMap = copy (meditMaterials[activeMeditslot])
if superClassOf Scatter_FromEditorMap == textureMap do
	(
-- 	fn_MapUnitsDivision Scatter_FromEditorMap UnitScale
	fn_SaveBitmap Scatter_FromEditorMap Scatter_BitmapFilename
	Scatter_BitmapTexture.fileName = Scatter_BitmapFilename
	fn_SetBitmapTextureValues Scatter_BitmapTexture
	Scatter_MapMaterial.diffuseMap = Scatter_BitmapTexture
	showTextureMap Scatter_MapMaterial Scatter_MapMaterial.diffusemap on
	fn_MapToPreview()
	)
redrawviews()
-- CompleteRedraw()
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on spnr_SC_Map1TilingU buttondown do
(
LockKoef = spnr_SC_Map1TilingV.value/spnr_SC_Map1TilingU.value
local val = spnr_SC_Map1TilingU.value
Scatter_BitmapTexture.coords.U_Tiling = val
if chbtn_SC_Map1TilingLock.checked then (Scatter_BitmapTexture.coords.V_Tiling = val*LockKoef; spnr_SC_Map1TilingV.value = val*LockKoef)
fn_MapToPreview()
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on spnr_SC_Map1TilingU changed val do
(
Scatter_BitmapTexture.coords.U_Tiling = val
if chbtn_SC_Map1TilingLock.checked then (Scatter_BitmapTexture.coords.V_Tiling = val*LockKoef; spnr_SC_Map1TilingV.value = val*LockKoef)
fn_MapToPreview()
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on spnr_SC_Map1TilingV buttondown do
(
LockKoef = spnr_SC_Map1TilingU.value/spnr_SC_Map1TilingV.value
local val = spnr_SC_Map1TilingV.value
Scatter_BitmapTexture.coords.V_Tiling = val
if chbtn_SC_Map1TilingLock.checked then (Scatter_BitmapTexture.coords.U_Tiling = val*LockKoef; spnr_SC_Map1TilingU.value = val*LockKoef)
fn_MapToPreview()
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on spnr_SC_Map1TilingV changed val do
(
Scatter_BitmapTexture.coords.V_Tiling = val
if chbtn_SC_Map1TilingLock.checked then (Scatter_BitmapTexture.coords.U_Tiling = val*LockKoef; spnr_SC_Map1TilingU.value = val*LockKoef)
fn_MapToPreview()
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on spnr_SC_Map1OffsetU changed val do (Scatter_BitmapTexture.coords.U_Offset = val; fn_MapToPreview())
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on spnr_SC_Map1OffsetV changed val do (Scatter_BitmapTexture.coords.V_Offset = val; fn_MapToPreview())
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on chbtn_SC_Map1OutputInvert changed state do (Scatter_BitmapTexture.output.invert = state; fn_MapToPreview())
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on spnr_SC_Map1OutputRGBLevel buttondown do (local val = spnr_SC_Map1OutputRGBLevel.value; Scatter_BitmapTexture.output.rgb_level = val; fn_MapToPreview())
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on spnr_SC_Map1OutputRGBLevel changed val do (Scatter_BitmapTexture.output.rgb_level = val; fn_MapToPreview())
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on spnr_SC_Map1OutputRGBOffset buttondown do (local val = spnr_SC_Map1OutputRGBOffset.value; Scatter_BitmapTexture.output.rgb_offset = val; fn_MapToPreview())
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on spnr_SC_Map1OutputRGBOffset changed val do (Scatter_BitmapTexture.output.rgb_offset = val; fn_MapToPreview())
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on spnr_SC_Map1OutputAmount buttondown do (local val = spnr_SC_Map1OutputAmount.value; Scatter_BitmapTexture.output.output_amount = val; fn_MapToPreview())
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on spnr_SC_Map1OutputAmount changed val do (Scatter_BitmapTexture.output.output_amount = val; fn_MapToPreview())
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on spnr_SC_Map1AngleW changed val do (Scatter_BitmapTexture.coords.W_angle = val; fn_MapToPreview())
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on spnr_SC_Map1Opacity changed val do (Scatter_MapMaterial.Opacity = val)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on mapbtn_SC_Map1NewMap picked map do
(
if MatEditor.mode != #basic then MatEditor.mode = #basic; MatEditor.Open()
meditMaterials[activeMeditslot] = map
actionman.executeAction 2 "40296"
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_ScatterObjects pressed do with undo on
(
local StartState = true
local ScatterOnObjects = #()
local ArhiveListToScatterArr = #()
if rdbtn_SC_SelectedOrList.state == 1 do
	(
	local selArr = selection as array
	if (ATfn_.CheckEmpty selArr)
	then
		(
		ArhiveListToScatterArr = deepCopy ToScatterArr
-- 		ToScatterArr = deepCopy (ATfn_.GetNHH selArr true)
		ToScatterArr = deepCopy (ATfn_.ArraysDifference (ATfn_.GetNHH selArr true) ScatterOnArr)
		)
	else (StartState = false)
	)
if StartState do
(
ScatterOnObjects = ATfn_.GetGeometry (ATfn_.GetArrayByHeads ScatterOnArr ObjectsOnly:true)
local OnCount = ScatterOnObjects.count; local ToCount = ToScatterArr.count
local CountX = spnr_SC_ArrayCountX.value; local CountY = spnr_SC_ArrayCountY.value
local Count = spnr_SC_PObjCount.value; if rdbtn_SC_RandomArray.state == 2 then Count = CountX*CountY
local Offset = spnr_SC_PObjOffset.value
local StopperLimit = 1000
if OnCount > 0 and ToCount > 0 then
(
clearSelection()
-- Global ScatteredObjs = #()
local ScatteredObjs = #()
local OnMinMax = ATfn_.GetMinMax ScatterOnObjects
ATfn_.SetPivot ToScatterArr 0 0 1 true --- Set Pivot
tmr_SC_prgrsFade.active = false; prgrs_SC_ProBar.value = 0; prgrs_SC_ProBar.color = orange
if rdbtn_SC_RandomArray.state == 1
then
(
if chbtn_SC_ScatterByMap.checked
then
	(
	ScatterMapPlane = GetNodeByName "ScatterMapPlane"
	if ScatterMapPlane != undefined
	then
		(
-- 		if queryBox "Scatter Map Plane Exists.\nFit Map Plane To Ground?" title:"Map Plane" beep:false
-- 		then
-- 			(
-- 			ScatterMapPlane.scale = [1,1,1]
-- 			fn_FitToGround ScatterMapPlane OnMinMax true
-- 			)
		)
	else
		(
		ScatterMapPlane = fn_CreateScatterMapPlane()
		fn_FitToGround ScatterMapPlane OnMinMax true
		)
	)
local WorkingMap = RenderMap Scatter_BitmapTexture size:WorkingMapSize
for n=1 to Count do
	(
-- 	if (((maxVersion())[1] / 1000) >= 13) do windows.processPostedMessages()
	if keyboard.escPressed then exit
	local GoGo = true
	local Stopper = 1
	local objScatter = undefined
	do(
	Stopper += 1
	if chbtn_SC_ScatterByMap.checked
	then
		(
		local SearchCoord = [(random ScatterMapPlane.min.x ScatterMapPlane.max.x), (random ScatterMapPlane.min.y ScatterMapPlane.max.y), ((amax OnMinMax[4][3] ScatterMapPlane.pos.z) + 100)]
		local SearchRay = ray SearchCoord [0,0,-1]
		local RayEx = (IntersectRayEx ScatterMapPlane SearchRay)
		local FaceVerts = meshop.getMapFace ScatterMapPlane 1 RayEx[2]
		local VertCoord_x = meshop.getMapVert ScatterMapPlane 1 FaceVerts.x
		local VertCoord_y = meshop.getMapVert ScatterMapPlane 1 FaceVerts.y
		local VertCoord_z = meshop.getMapVert ScatterMapPlane 1 FaceVerts.z 
		local VertCoord = VertCoord_x*RayEx[3].x + VertCoord_y*RayEx[3].y + VertCoord_z*RayEx[3].z
		local VColor = (getPixels WorkingMap [(WorkingMap.width)*(VertCoord.x), (WorkingMap.height)*(1. - (VertCoord.y))] 1)[1]
		local DesatColor = ((amin VColor.r VColor.g VColor.b) + (amax VColor.r VColor.g VColor.b))/2
		if DesatColor > (Random ScatterMapBlack ScatterMapWhite)
		then
			(
			local IntRayArr = #()
			for objOn in ScatterOnObjects do
				(
				local IntRay = IntersectRay objOn SearchRay
				if IntRay != undefined do (append IntRayArr IntRay)
				)
			if IntRayArr.count > 0 do
				(
				qSort IntRayArr fn_compareByRayZMaxDecrease
				objScatter = ATfn_.CopyObject ToScatterArr[random 1 ToCount] IInstance:false Frozen:false Hidden:false
				objScatter.pos = IntRayArr[1].pos
				if chbtn_SC_PObjMatchFace.checked then objScatter.dir = IntRayArr[1].dir
				objScatter.pos.Z += Offset
				GoGo = false
				append ScatteredObjs objScatter
-- 				redrawviews()
				)
			)
		)
	else
		(
		local SearchCoord = [(random OnMinMax[3][1] OnMinMax[4][1]), (random OnMinMax[3][2] OnMinMax[4][2]), (OnMinMax[4][3] + 100)]
		local SearchRay = ray SearchCoord [0,0,-1]
		local IntRayArr = #()
		for objOn in ScatterOnObjects do
			(
			local IntRay = IntersectRay objOn SearchRay
			if IntRay != undefined do (append IntRayArr IntRay)
			)
		if IntRayArr.count > 0 do
			(
			qSort IntRayArr fn_compareByRayZMaxDecrease
			objScatter = ATfn_.CopyObject ToScatterArr[random 1 ToCount] IInstance:false Frozen:false Hidden:false
			objScatter.pos = IntRayArr[1].pos
			if chbtn_SC_PObjMatchFace.checked then objScatter.dir = IntRayArr[1].dir
			objScatter.pos.Z += Offset
			GoGo = false
			append ScatteredObjs objScatter
-- 			redrawviews()
			)
		)
	  ) while (GoGo and Stopper < StopperLimit)
	prgrs_SC_ProBar.value = 100.0*n/Count
	redrawviews()
	)
)
else
(
local Roof = OnMinMax[4][3] + 100
local StepX = spnr_SC_ArrayStepX.value; local StepY = spnr_SC_ArrayStepY.value
for cy=1 to CountY do
	(
	local doExit = false
	if keyboard.escPressed then exit
	for cx=1 to CountX do 
		(
-- 		if (((maxVersion())[1] / 1000) >= 13) do windows.processPostedMessages()
		if keyboard.escPressed then exit
		local objScatter = undefined
		local JittX = Random (-spnr_SC_ArrayJitterX.value) spnr_SC_ArrayJitterX.value
		local JittY = Random (-spnr_SC_ArrayJitterY.value) spnr_SC_ArrayJitterY.value
		local SearchCoord = [OnMinMax[3][1] + StepX*cx + JittX, OnMinMax[3][2] + StepY*cy + JittY, Roof]
		local SearchRay = ray SearchCoord [0,0,-1]
		local IntRayArr = #()
		for objOn in ScatterOnObjects do
			(
			local IntRay = IntersectRay objOn SearchRay
			if IntRay != undefined do (append IntRayArr IntRay)
			)
		if IntRayArr.count > 0 do
			(
			qSort IntRayArr fn_compareByRayZMaxDecrease
			objScatter = ATfn_.CopyObject ToScatterArr[random 1 ToCount] IInstance:false Frozen:false Hidden:false
			objScatter.pos = IntRayArr[1].pos
			if chbtn_SC_PObjMatchFace.checked then objScatter.dir = IntRayArr[1].dir
			objScatter.pos.Z += Offset
			GoGo = false
			append ScatteredObjs objScatter
-- 			redrawviews()
			)
		prgrs_SC_ProBar.value = 100.0*((CountX*(cy-1))+cx)/Count
		redrawviews()
		if ((SearchCoord.x > OnMinMax[4][1]) and (SearchCoord.y > OnMinMax[4][2])) then doExit = true
		)
	if doExit do exit
	)
)
-- 	/*
for objct in ScatteredObjs do
	(
	local ScaleX = 1; local ScaleY = 1; local ScaleZ = 1;local ScaleLock = 1
	if chbtn_SC_PObjScaleXTogg.checked do (ScaleX = random (spnr_SC_PObjScaleXMin.value/100.) (spnr_SC_PObjScaleXMax.value/100.); ScaleLock = ScaleX)
	if chbtn_SC_PObjScaleYTogg.checked do (ScaleY = random (spnr_SC_PObjScaleYMin.value/100.) (spnr_SC_PObjScaleYMax.value/100.); ScaleLock = ScaleY)
	if chbtn_SC_PObjScaleZTogg.checked do (ScaleZ = random (spnr_SC_PObjScaleZMin.value/100.) (spnr_SC_PObjScaleZMax.value/100.); ScaleLock = ScaleZ)
-- 	local OS = objct.scale
-- 	if chbtn_SC_PObjScaleLock.checked then (objct.scale = OS*[ScaleLock,ScaleLock,ScaleLock]) else (objct.scale = OS*[ScaleX,ScaleY,ScaleZ])
	local newOS = if chbtn_SC_PObjScaleLock.checked then ([ScaleLock,ScaleLock,ScaleLock]) else ([ScaleX,ScaleY,ScaleZ])
	objct.scale = [1, 1, 1]
	in coordsys #local scale objct newOS
	)
	-- */
-- 	/*
for objct in ScatteredObjs do
	(
	local Xrot = 0; if chbtn_SC_PObjRotationXTogg.checked then (Xrot = random spnr_SC_PObjRotationXMin.value spnr_SC_PObjRotationXMax.value)
	local Yrot = 0; if chbtn_SC_PObjRotationYTogg.checked then (Yrot = random spnr_SC_PObjRotationYMin.value spnr_SC_PObjRotationYMax.value)
	local Zrot = 0; if chbtn_SC_PObjRotationZTogg.checked then (Zrot = random spnr_SC_PObjRotationZMin.value spnr_SC_PObjRotationZMax.value)
	in coordsys #local rotate objct (eulerangles Xrot Yrot Zrot)
	)
	-- */

select ScatteredObjs
ResetPivot ScatteredObjs
ResetPivot ToScatterArr
-- ScatteredObjs.wirecolor = ATfn_.RandomColor()
selection.wirecolor = ATfn_.RandomColor()

redrawviews()
prgrs_SC_ProBar.color = green; tmr_SC_prgrsFade.active = true
-- (dotNetClass "System.Media.SystemSounds").Asterisk.Play()
-- GlobalVars.remove "ScatteredObjs"
)
else (messageBox "The List Or Selection Is Emlpy." title:" Scatter" beep:false)
if rdbtn_SC_SelectedOrList.state == 1 then (ToScatterArr = deepCopy ArhiveListToScatterArr)
)
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_ReplaceSelected pressed do with undo on
(
-- local ReplacedArr = ATfn_.GetNHH (selection as array) true
local ReplacedArr = ATfn_.ArraysDifference (ATfn_.GetNHH (selection as array) true) ToScatterArr
ATfn_.SetPivot ReplacedArr 0 0 1 false
-- local ReplacedTMArr = for o in ReplacedArr collect o.transform
local rCount = ReplacedArr.count
if rCount > 0 and ToScatterArr.count > 0 do
(
callbacks.removeScripts id:#ATcallbacks_SC_
tmr_SC_prgrsFade.active = false; prgrs_SC_ProBar.value = 0; prgrs_SC_ProBar.color = orange
local ReplacedPosRotArr = for o in ReplacedArr collect #(o.rotation, o.pos)
delete ReplacedArr
ATfn_.SetPivot ToScatterArr 0 0 1 true
local ScatteredArr = #()
for n=1 to rCount do
(
-- if (((maxVersion())[1] / 1000) >= 13) do windows.processPostedMessages()
local objScatter = ATfn_.CopyObject ToScatterArr[random 1 ToScatterArr.count] IInstance:false Frozen:false Hidden:false
-- objScatter.transform = ReplacedTMArr[n]
objScatter.rotation = ReplacedPosRotArr[n][1]; objScatter.pos = ReplacedPosRotArr[n][2]
append ScatteredArr objScatter
prgrs_SC_ProBar.value = 100.0*n/rCount
redrawviews()
)
ResetPivot ToScatterArr
select ScatteredArr
selection.wirecolor = ATfn_.RandomColor()
prgrs_SC_ProBar.color = green; tmr_SC_prgrsFade.active = true
redrawviews()
callbacks.addScript #nodePostDelete "floater_Scatter.rollouts[1].fn_VerifyItems()" id:#ATcallbacks_SC_
callbacks.addScript #filePostOpenProcess "floater_Scatter.rollouts[1].fn_VerifyItems()" id:#ATcallbacks_SC_
)
)
	-------------------------------------------------------------------------------------------------------------------
on btn_SC_ReScatterSelected pressed do with undo on
(
-- local ReScatterArr = ATfn_.GetNHH (selection as array) true
local ReScatterArr = ATfn_.ArraysDifference (ATfn_.GetNHH (selection as array) true) ScatterOnArr
local ScatterOnObjects = ATfn_.GetGeometry (ATfn_.GetArrayByHeads ScatterOnArr ObjectsOnly:true)
local OnCount = ScatterOnObjects.count; local ReCount = ReScatterArr.count
local Offset = spnr_SC_PObjOffset.value
local StopperLimit = 1000
if OnCount > 0 and ReCount > 0 then
(
clearSelection()
local ScatteredObjs = #()
local OnMinMax = ATfn_.GetMinMax ScatterOnObjects
for o in ReScatterArr do o.rotation.controller.value = (quat 0 0 0 0)
-- ATfn_.SetPivot ReScatterArr 0 0 1 true
tmr_SC_prgrsFade.active = false
prgrs_SC_ProBar.value = 0
prgrs_SC_ProBar.color = orange
if chbtn_SC_ScatterByMap.checked
then
	(
	ScatterMapPlane = GetNodeByName "ScatterMapPlane"
	if ScatterMapPlane != undefined
	then
		(
-- 		if queryBox "Scatter Map Plane Exists.\nFit Map Plane To Ground?" title:"Map Plane" beep:false
-- 		then
-- 			(
-- 			ScatterMapPlane.scale = [1,1,1]
-- 			fn_FitToGround ScatterMapPlane OnMinMax true
-- 			)
		)
	else
		(
		ScatterMapPlane = fn_CreateScatterMapPlane()
		fn_FitToGround ScatterMapPlane OnMinMax true
		)
	)
local WorkingMap = RenderMap Scatter_BitmapTexture size:WorkingMapSize
for n=1 to ReCount do
	(
-- 	if (((maxVersion())[1] / 1000) >= 13) do windows.processPostedMessages()
	if keyboard.escPressed then exit
	local GoGo = true
	local Stopper = 1
	local objScatter = ReScatterArr[n]
	do(
	Stopper += 1
	if chbtn_SC_ScatterByMap.checked
	then
		(
		local SearchCoord = [(random ScatterMapPlane.min.x ScatterMapPlane.max.x), (random ScatterMapPlane.min.y ScatterMapPlane.max.y), ((amax OnMinMax[4][3] ScatterMapPlane.pos.z) + 100)]
		local SearchRay = ray SearchCoord [0,0,-1]
		local RayEx = (IntersectRayEx ScatterMapPlane SearchRay)
		local FaceVerts = meshop.getMapFace ScatterMapPlane 1 RayEx[2]
		local VertCoord_x = meshop.getMapVert ScatterMapPlane 1 FaceVerts.x
		local VertCoord_y = meshop.getMapVert ScatterMapPlane 1 FaceVerts.y
		local VertCoord_z = meshop.getMapVert ScatterMapPlane 1 FaceVerts.z 
		local VertCoord = VertCoord_x*RayEx[3].x + VertCoord_y*RayEx[3].y + VertCoord_z*RayEx[3].z
		local VColor = (getPixels WorkingMap [(WorkingMap.width)*(VertCoord.x), (WorkingMap.height)*(1. - (VertCoord.y))] 1)[1]
		local DesatColor = ((amin VColor.r VColor.g VColor.b) + (amax VColor.r VColor.g VColor.b))/2
		if DesatColor > (Random ScatterMapBlack ScatterMapWhite)
		then
			(
			local IntRayArr = #()
			for objOn in ScatterOnObjects do
				(
				local IntRay = IntersectRay objOn SearchRay
				if IntRay != undefined do (append IntRayArr IntRay)
				)
			if IntRayArr.count > 0 do
				(
				qSort IntRayArr fn_compareByRayZMaxDecrease
				objScatter.pos = IntRayArr[1].pos
				if chbtn_SC_PObjMatchFace.checked then objScatter.dir = IntRayArr[1].dir
				objScatter.pos.Z += Offset
				GoGo = false
				append ScatteredObjs objScatter
-- 				redrawviews()
				)
			)
		)
	else
		(
		local SearchCoord = [(random OnMinMax[3][1] OnMinMax[4][1]), (random OnMinMax[3][2] OnMinMax[4][2]), (OnMinMax[4][3] + 100)]
		local SearchRay = ray SearchCoord [0,0,-1]
		local IntRayArr = #()
		for objOn in ScatterOnObjects do
			(
			local IntRay = IntersectRay objOn SearchRay
			if IntRay != undefined do (append IntRayArr IntRay)
			)
		if IntRayArr.count > 0 do
			(
			qSort IntRayArr fn_compareByRayZMaxDecrease
			objScatter.pos = IntRayArr[1].pos
			if chbtn_SC_PObjMatchFace.checked then objScatter.dir = IntRayArr[1].dir
			objScatter.pos.Z += Offset
			GoGo = false
			append ScatteredObjs objScatter
-- 			redrawviews()
			)
		)
	  ) while (GoGo and Stopper < StopperLimit)
	prgrs_SC_ProBar.value = 100.0*n/ReCount
	redrawviews()
	)
-- 	/*
for objct in ScatteredObjs do
	(
	local ScaleX = 1; local ScaleY = 1; local ScaleZ = 1;local ScaleLock = 1
	if chbtn_SC_PObjScaleXTogg.checked do (ScaleX = random (spnr_SC_PObjScaleXMin.value/100.) (spnr_SC_PObjScaleXMax.value/100.); ScaleLock = ScaleX)
	if chbtn_SC_PObjScaleYTogg.checked do (ScaleY = random (spnr_SC_PObjScaleYMin.value/100.) (spnr_SC_PObjScaleYMax.value/100.); ScaleLock = ScaleY)
	if chbtn_SC_PObjScaleZTogg.checked do (ScaleZ = random (spnr_SC_PObjScaleZMin.value/100.) (spnr_SC_PObjScaleZMax.value/100.); ScaleLock = ScaleZ)
-- 	local OS = objct.scale
-- 	if chbtn_SC_PObjScaleLock.checked then (objct.scale = OS*[ScaleLock,ScaleLock,ScaleLock]) else (objct.scale = OS*[ScaleX,ScaleY,ScaleZ])
	local newOS = if chbtn_SC_PObjScaleLock.checked then ([ScaleLock,ScaleLock,ScaleLock]) else ([ScaleX,ScaleY,ScaleZ])
	objct.scale = [1, 1, 1]
	in coordsys #local scale objct newOS
	)
	-- */
-- 	/*
for objct in ScatteredObjs do
	(
	local Xrot = 0; if chbtn_SC_PObjRotationXTogg.checked then (Xrot = random spnr_SC_PObjRotationXMin.value spnr_SC_PObjRotationXMax.value)
	local Yrot = 0; if chbtn_SC_PObjRotationYTogg.checked then (Yrot = random spnr_SC_PObjRotationYMin.value spnr_SC_PObjRotationYMax.value)
	local Zrot = 0; if chbtn_SC_PObjRotationZTogg.checked then (Zrot = random spnr_SC_PObjRotationZMin.value spnr_SC_PObjRotationZMax.value)
	in coordsys #local rotate objct (eulerangles Xrot Yrot Zrot)
	)
	-- */

select ScatteredObjs
ResetPivot ScatteredObjs
ResetPivot ReScatterArr
selection.wirecolor = ATfn_.RandomColor()

redrawviews()
prgrs_SC_ProBar.color = green
tmr_SC_prgrsFade.active = true
-- (dotNetClass "System.Media.SystemSounds").Asterisk.Play()
-- GlobalVars.remove "ScatteredObjs"
)
else (messageBox "The List Or Selection Is Emlpy." title:" Scatter" beep:false)
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on mlbx_SC_ScatterOn selectionEnd do with undo off 
(
clearSelection()
local items = mlbx_SC_ScatterOn.items
select (for s in mlbx_SC_ScatterOn.selection collect (GetNodeByName items[s]))
redrawviews()
)
on mlbx_SC_ScatterOn rightclick do with undo off (mlbx_SC_ScatterOn.selection = #{})
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_ScatterOnAddObj pressed do with undo off
(
local selArr = ATfn_.GetNHH (selection as array) true
if (ATfn_.CheckEmpty selArr) do
	(
	ScatterOnArr = ATfn_.AddListBoxObjects selArr mlbx_SC_ScatterOn ScatterOnArr
	ToScatterArr = ATfn_.RemoveListBoxObjects selArr mlbx_SC_ToScatter ToScatterArr
	mlbx_SC_ScatterOn.selection = mlbx_SC_ToScatter.selection = #{}
	)
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_ScatterOnRemoveObj pressed do with undo off (ScatterOnArr = ATfn_.RemoveListBoxObjects (ATfn_.GetNHH (selection as array) true) mlbx_SC_ScatterOn ScatterOnArr; mlbx_SC_ScatterOn.selection = #{})
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_ScatterOnRemoveAllObj pressed do with undo off (ScatterOnArr = #(); mlbx_SC_ScatterOn.items = #())
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_ScatterOnSelectAll pressed do with undo on (clearSelection(); select ScatterOnArr; redrawviews())
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on mlbx_SC_ToScatter selectionEnd do with undo off 
(
clearSelection()
local items = mlbx_SC_ToScatter.items
select (for s in mlbx_SC_ToScatter.selection collect (GetNodeByName items[s]))
redrawviews()
)
on mlbx_SC_ToScatter rightclick do with undo off (mlbx_SC_ToScatter.selection = #{})
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_ToScatterAddObj pressed do with undo off
(
local selArr = ATfn_.GetNHH (selection as array) true
if (ATfn_.CheckEmpty selArr) do
	(
	ToScatterArr = ATfn_.AddListBoxObjects selArr mlbx_SC_ToScatter ToScatterArr
	ScatterOnArr = ATfn_.RemoveListBoxObjects selArr mlbx_SC_ScatterOn ScatterOnArr
	mlbx_SC_ScatterOn.selection = mlbx_SC_ToScatter.selection = #{}
	)
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_ToScatterRemoveObj pressed do with undo off (ToScatterArr = ATfn_.RemoveListBoxObjects (ATfn_.GetNHH (selection as array) true) mlbx_SC_ToScatter ToScatterArr; mlbx_SC_ToScatter.selection = #{})
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_ToScatterRemoveAllObj pressed do with undo off (ToScatterArr = #(); mlbx_SC_ToScatter.items = #())
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_ToScatterSelectAll pressed do with undo on (clearSelection(); select ToScatterArr; redrawviews())
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on rdbtn_SC_RandomArray changed state do
(
case state of
(
1:	
	(
	for cntr in ArrayControls do cntr.enabled = false; spnr_SC_PObjCount.enabled = true
	for cntr in #(chbtn_SC_ScatterByMap, lbl_SC_ScatterByMap) do (cntr.enabled = true)
	if chbtn_SC_ScatterByMap.checked
	then (for cntr in ByMapControlsArr do (cntr.enabled = true))
	)
2:	
	(
	for cntr in ArrayControls do cntr.enabled = true; spnr_SC_PObjCount.enabled = false
	for cntr in #(chbtn_SC_ScatterByMap, lbl_SC_ScatterByMap) do (cntr.enabled = false)
	for cntr in ByMapControlsArr do (cntr.enabled = false)
	)
)
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_PObjRandomRotation pressed do with undo on
(
local InArr = ATfn_.GetNHH (selection as array) true
for objct in InArr do
	(
	local Xrot = 0; if chbtn_SC_PObjRotationXTogg.checked then (Xrot = random spnr_SC_PObjRotationXMin.value spnr_SC_PObjRotationXMax.value)
	local Yrot = 0; if chbtn_SC_PObjRotationYTogg.checked then (Yrot = random spnr_SC_PObjRotationYMin.value spnr_SC_PObjRotationYMax.value)
	local Zrot = 0; if chbtn_SC_PObjRotationZTogg.checked then (Zrot = random spnr_SC_PObjRotationZMin.value spnr_SC_PObjRotationZMax.value)
	in coordsys #local rotate objct (eulerangles -Xrot -Yrot -Zrot)
	)
redrawViews()
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_PObjRandomRotation rightclick do with undo on (for o in (selection as array) do o.rotation.controller.value = (quat 0 0 0 0); redrawViews())
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on chbtn_SC_PObjRotationXTogg changed state do (spnr_SC_PObjRotationXMin.enabled = spnr_SC_PObjRotationXMax.enabled = state)
on chbtn_SC_PObjRotationYTogg changed state do (spnr_SC_PObjRotationYMin.enabled = spnr_SC_PObjRotationYMax.enabled = state)
on chbtn_SC_PObjRotationZTogg changed state do (spnr_SC_PObjRotationZMin.enabled = spnr_SC_PObjRotationZMax.enabled = state)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_PObjRotationReset pressed do (spnr_SC_PObjRotationXMin.value = spnr_SC_PObjRotationYMin.value = spnr_SC_PObjRotationZMin.value = spnr_SC_PObjRotationXMax.value = spnr_SC_PObjRotationYMax.value = spnr_SC_PObjRotationZMax.value = 0.)
on btn_SC_PObjRotationReset rightclick do
(
spnr_SC_PObjRotationXMin.value = random -360 0; spnr_SC_PObjRotationXMax.value = random 0 360
spnr_SC_PObjRotationYMin.value = random -360 0; spnr_SC_PObjRotationYMax.value = random 0 360
spnr_SC_PObjRotationZMin.value = random -360 0; spnr_SC_PObjRotationZMax.value = random 0 360
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_PObjRandomScale pressed do with undo on
(
local InArr = ATfn_.GetNHH (selection as array) true
for objct in InArr do
	(
	local ScaleX = 1; local ScaleY = 1; local ScaleZ = 1;local ScaleLock = 1
	if chbtn_SC_PObjScaleXTogg.checked do (ScaleX = random (spnr_SC_PObjScaleXMin.value/100.) (spnr_SC_PObjScaleXMax.value/100.); ScaleLock = ScaleX)
	if chbtn_SC_PObjScaleYTogg.checked do (ScaleY = random (spnr_SC_PObjScaleYMin.value/100.) (spnr_SC_PObjScaleYMax.value/100.); ScaleLock = ScaleY)
	if chbtn_SC_PObjScaleZTogg.checked do (ScaleZ = random (spnr_SC_PObjScaleZMin.value/100.) (spnr_SC_PObjScaleZMax.value/100.); ScaleLock = ScaleZ)
	local newOS = if chbtn_SC_PObjScaleLock.checked then ([ScaleLock,ScaleLock,ScaleLock]) else ([ScaleX,ScaleY,ScaleZ])
	objct.scale = [1, 1, 1]
	in coordsys #local scale objct newOS
	)
redrawViews()
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_PObjRandomScale rightclick do with undo on ((selection as array).scale = [1,1,1])
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on chbtn_SC_PObjScaleXTogg changed state do (if chbtn_SC_PObjScaleLock.state then (chbtn_SC_PObjScaleXTogg.state = chbtn_SC_PObjScaleYTogg.state = chbtn_SC_PObjScaleZTogg.state = state); spnr_SC_PObjScaleXMin.enabled = spnr_SC_PObjScaleXMax.enabled = chbtn_SC_PObjScaleXTogg.state; spnr_SC_PObjScaleYMin.enabled = spnr_SC_PObjScaleYMax.enabled = chbtn_SC_PObjScaleYTogg.state; spnr_SC_PObjScaleZMin.enabled = spnr_SC_PObjScaleZMax.enabled = chbtn_SC_PObjScaleZTogg.state)
on chbtn_SC_PObjScaleYTogg changed state do (if chbtn_SC_PObjScaleLock.state then (chbtn_SC_PObjScaleXTogg.state = chbtn_SC_PObjScaleYTogg.state = chbtn_SC_PObjScaleZTogg.state = state); spnr_SC_PObjScaleXMin.enabled = spnr_SC_PObjScaleXMax.enabled = chbtn_SC_PObjScaleXTogg.state; spnr_SC_PObjScaleYMin.enabled = spnr_SC_PObjScaleYMax.enabled = chbtn_SC_PObjScaleYTogg.state; spnr_SC_PObjScaleZMin.enabled = spnr_SC_PObjScaleZMax.enabled = chbtn_SC_PObjScaleZTogg.state)
on chbtn_SC_PObjScaleZTogg changed state do (if chbtn_SC_PObjScaleLock.state then (chbtn_SC_PObjScaleXTogg.state = chbtn_SC_PObjScaleYTogg.state = chbtn_SC_PObjScaleZTogg.state = state); spnr_SC_PObjScaleXMin.enabled = spnr_SC_PObjScaleXMax.enabled = chbtn_SC_PObjScaleXTogg.state; spnr_SC_PObjScaleYMin.enabled = spnr_SC_PObjScaleYMax.enabled = chbtn_SC_PObjScaleYTogg.state; spnr_SC_PObjScaleZMin.enabled = spnr_SC_PObjScaleZMax.enabled = chbtn_SC_PObjScaleZTogg.state)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on spnr_SC_PObjScaleXMin changed val do (if chbtn_SC_PObjScaleLock.state then (spnr_SC_PObjScaleXMin.value = spnr_SC_PObjScaleYMin.value = spnr_SC_PObjScaleZMin.value = val))
on spnr_SC_PObjScaleYMin changed val do (if chbtn_SC_PObjScaleLock.state then (spnr_SC_PObjScaleXMin.value = spnr_SC_PObjScaleYMin.value = spnr_SC_PObjScaleZMin.value = val))
on spnr_SC_PObjScaleZMin changed val do (if chbtn_SC_PObjScaleLock.state then (spnr_SC_PObjScaleXMin.value = spnr_SC_PObjScaleYMin.value = spnr_SC_PObjScaleZMin.value = val))
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on spnr_SC_PObjScaleXMax changed val do (if chbtn_SC_PObjScaleLock.state then (spnr_SC_PObjScaleXMax.value = spnr_SC_PObjScaleYMax.value = spnr_SC_PObjScaleZMax.value = val))
on spnr_SC_PObjScaleYMax changed val do (if chbtn_SC_PObjScaleLock.state then (spnr_SC_PObjScaleXMax.value = spnr_SC_PObjScaleYMax.value = spnr_SC_PObjScaleZMax.value = val))
on spnr_SC_PObjScaleZMax changed val do (if chbtn_SC_PObjScaleLock.state then (spnr_SC_PObjScaleXMax.value = spnr_SC_PObjScaleYMax.value = spnr_SC_PObjScaleZMax.value = val))
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_PObjScaleReset pressed do (spnr_SC_PObjScaleXMin.value = spnr_SC_PObjScaleYMin.value = spnr_SC_PObjScaleZMin.value = spnr_SC_PObjScaleXMax.value = spnr_SC_PObjScaleYMax.value = spnr_SC_PObjScaleZMax.value = 100)
on btn_SC_PObjScaleReset rightclick do
(
local minVal = 1; local zeroVal = 100; local maxVal = 500
if chbtn_SC_PObjScaleLock.checked
then
	(
	spnr_SC_PObjScaleXMin.value = spnr_SC_PObjScaleYMin.value = spnr_SC_PObjScaleZMin.value = random minVal zeroVal
	spnr_SC_PObjScaleXMax.value = spnr_SC_PObjScaleYMax.value = spnr_SC_PObjScaleZMax.value = random zeroVal maxVal
	)
else
	(
	spnr_SC_PObjScaleXMin.value = random minVal zeroVal; spnr_SC_PObjScaleYMin.value = random minVal zeroVal; spnr_SC_PObjScaleZMin.value = random minVal zeroVal
	spnr_SC_PObjScaleXMax.value = random zeroVal maxVal; spnr_SC_PObjScaleYMax.value = random zeroVal maxVal; spnr_SC_PObjScaleZMax.value = random zeroVal maxVal
	)
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on chbtn_SC_ScatterByMap changed state do
(
for cntr in ByMapControlsArr do (cntr.enabled = state)
ScatterMapPlane = GetNodeByName "ScatterMapPlane"
if state
then
	(
	if ScatterMapPlane != Undefined
	then (showTextureMap Scatter_MapMaterial Scatter_MapMaterial.diffusemap on)
	else
		(
		ScatterMapPlane = fn_CreateScatterMapPlane()
		if ScatterOnArr.count > 0 then (local OnMinMax = ATfn_.GetMinMax ScatterOnArr; fn_FitToGround ScatterMapPlane OnMinMax true)
		)
-- 	ScatterMapPlane.material = Scatter_MapMaterial
-- 	Scatter_MapMaterial.opacity = spnr_SC_Map1Opacity.value
	ScatterMapPlane.scale = [1,1,1]
	if not chbtn_SC_Map1HideMapPlane.checked do ScatterMapPlane.isHidden = false
	rollout_SC_.height = bmRollHon
-- 	print rollout_SC_.height
	)
else
	(
	if ScatterMapPlane != Undefined do ScatterMapPlane.isHidden = true
	rollout_SC_.height = bmRollHoff
	)
-- if rdbtn_SC_RandomArray.state == 2
-- then
-- 	(
-- 	rdbtn_SC_RandomArray.state = 1
-- 	for cntr in ArrayControls do cntr.enabled = false; spnr_SC_PObjCount.enabled = true
-- 	)
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_Map1CreatePlane pressed do
(
ScatterMapPlane = GetNodeByName "ScatterMapPlane"
if ScatterMapPlane == undefined
then
	(
	ScatterMapPlane = fn_CreateScatterMapPlane()
	if ScatterOnArr.count > 0 then (local OnMinMax = ATfn_.GetMinMax ScatterOnArr; fn_FitToGround ScatterMapPlane OnMinMax true)
	)
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_Map1SelectMapPlane pressed do (ScatterMapPlane = GetNodeByName "ScatterMapPlane"; if ScatterMapPlane != undefined do (select ScatterMapPlane))
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on chbtn_SC_Map1FreezeMapPlane changed state do (ScatterMapPlane = GetNodeByName "ScatterMapPlane"; if ScatterMapPlane != undefined do (ScatterMapPlane.isFrozen = state))
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on chbtn_SC_Map1HideMapPlane changed state do (ScatterMapPlane = GetNodeByName "ScatterMapPlane"; if ScatterMapPlane != undefined do (ScatterMapPlane.isHidden = state))
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_Map1FitPlane pressed do
(
ScatterMapPlane = GetNodeByName "ScatterMapPlane"; if ScatterMapPlane != undefined do
	(
	if ScatterOnArr.count > 0 
	then
		(
		local OnMinMax = ATfn_.GetMinMax ScatterOnArr
		ScatterMapPlane.scale = [1,1,1]
		fn_FitToGround ScatterMapPlane OnMinMax false
		)
	)
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on btn_SC_Map1FitPlane rightclick do
(
ScatterMapPlane = GetNodeByName "ScatterMapPlane"; if ScatterMapPlane != undefined do
	(
	if ScatterOnArr.count > 0 
	then
		(
		local OnMinMax = ATfn_.GetMinMax ScatterOnArr
		ScatterMapPlane.scale = [1,1,1]
		fn_FitToGround ScatterMapPlane OnMinMax true
		)
	)
)
	-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
on rollout_SC_ open do
	(
	Scatter_BitmapTexture.coords.U_Tiling = ATfn_.GetINI 0 iniFile roll_SC_Title "spnr_SC_Map1TilingU_Value" 1.
	Scatter_BitmapTexture.coords.V_Tiling = ATfn_.GetINI 0 iniFile roll_SC_Title "spnr_SC_Map1TilingV_Value" 1.
	Scatter_BitmapTexture.coords.U_Offset = ATfn_.GetINI 0 iniFile roll_SC_Title "spnr_SC_Map1OffsetU_Value" 0.
	Scatter_BitmapTexture.coords.V_Offset = ATfn_.GetINI 0 iniFile roll_SC_Title "spnr_SC_Map1OffsetV_Value" 0.
	Scatter_BitmapTexture.output.invert = ATfn_.GetINI 0 iniFile roll_SC_Title "chbtn_SC_Map1OutputInvert_State" false
	Scatter_BitmapTexture.output.rgb_level = ATfn_.GetINI 0 iniFile roll_SC_Title "spnr_SC_Map1OutputRGBLevel_Value" 1.
	Scatter_BitmapTexture.output.rgb_offset = ATfn_.GetINI 0 iniFile roll_SC_Title "spnr_SC_Map1OutputRGBOffset_Value" 0.
	Scatter_BitmapTexture.output.output_amount = ATfn_.GetINI 0 iniFile roll_SC_Title "spnr_SC_Map1OutputAmount_Value" 1.
	Scatter_BitmapTexture.coords.W_angle = ATfn_.GetINI 0 iniFile roll_SC_Title "spnr_SC_Map1AngleW_Value" 1.
	if ScatterMapPlane != Undefined and not IsDeleted ScatterMapPlane then
		(
		ScatterMapPlane.material = Scatter_MapMaterial
		ScatterMapPlane.isFrozen = chbtn_SC_Map1FreezeMapPlane.checked
		ScatterMapPlane.isHidden = chbtn_SC_Map1HideMapPlane.checked
		Scatter_MapMaterial.opacity = spnr_SC_Map1Opacity.value
		showTextureMap Scatter_MapMaterial Scatter_MapMaterial.diffusemap on
		)
	fn_MapToPreview()
	if floater_AssemblyTool != undefined do (floater_AssemblyTool.rollouts[1].chbtn_TL_Scatter.checked = true)
	callbacks.addScript #nodePostDelete "floater_Scatter.rollouts[1].fn_VerifyItems()" id:#ATcallbacks_SC_
	callbacks.addScript #filePostOpenProcess "floater_Scatter.rollouts[1].fn_VerifyItems()" id:#ATcallbacks_SC_
	)
on rollout_SC_ close do
	(
	try (delete ScatterMapPlane) catch()
	if floater_AssemblyTool != undefined do (floater_AssemblyTool.rollouts[1].chbtn_TL_Scatter.checked = false)
	setINISetting iniFile roll_SC_Title "LastPath_OpenTexture" LastPath_OpenTexture
	setINISetting iniFile roll_SC_Title "LastPath_SaveTexture" LastPath_SaveTexture
	ATfn_.SaveFloaterINI floater_Scatter iniFile ExcludedControls
	callbacks.removeScripts id:#ATcallbacks_SC_
	floater_Scatter = undefined
	freeSceneBitmaps()
	)
)
	----================================================================================================================================
floater_Scatter = ATfn_.CreateFloater floater_Scatter iniFile fl0W fl0H floaterTitle #(rollout_SC_)
on execute do
	(
	if (hasINISetting iniFile floaterTitle) do (ATfn_.LoadFloaterINI floater_Scatter iniFile ExcludedControls)
	local roll1 = floater_Scatter.rollouts[1]
	WorkingMapSize = [roll1.spnr_SC_Map1WorkingMapSize.value,roll1.spnr_SC_Map1WorkingMapSize.value]
	ScatterMapBlack = roll1.spnr_SC_Map1MapBlack.value
	ScatterMapWhite = roll1.spnr_SC_Map1MapWhite.value
	rollout_SC_.height = if roll1.chbtn_SC_ScatterByMap.checked then bmRollHon else bmRollHoff
	roll1.fn_VerifyItems()
	)
)