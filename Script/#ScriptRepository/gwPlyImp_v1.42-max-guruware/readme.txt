this archive contains gw::PLY v1.42 Importer/Exporter plugins for 3dsmax 2017-2023

install:
copy the gw_PlyIO-Folder contained in this zip-file to C:\ProgramData\Autodesk\ApplicationPlugins\


Importer MXS
------------------------------------
plyimp.GetIniName() - return filename of used ini-file

bool   plyimp.getResetScene
void   plyimp.setResetScene(bool)
bool   plyimp.getFlipAxis
void   plyimp.setFlipAxis(bool)
bool   plyimp.getSmoothModel
void   plyimp.setSmoothModel(bool)
bool   plyimp.getCenterPivot
void   plyimp.setCenterPivot(bool)
bool   plyimp.getWeldVertices()
void   plyimp.setWeldVertices(bool)
bool   plyimp.getLoadNormals
void   plyimp.setLoadNormals(bool)
bool   plyimp.getLoadTextureCoords
void   plyimp.setLoadTextureCoords(bool)
bool   plyimp.getLoadVertexColors
void   plyimp.setLoadVertexColors(bool)
bool   plyimp.getLoadVertexIllum
void   plyimp.setLoadVertexIllum(bool)
bool   plyimp.getVertexColorDeGammaCorrect
void   plyimp.setVertexColorDeGammaCorrect(bool)
bool   plyimp.getLoadVertexAlpha
void   plyimp.setLoadVertexAlpha(bool)
int    plyimp.getLoadMaterials
void   plyimp.setLoadMaterials(int)
bool   plyimp.getConvertScale
void   plyimp.setConvertScale(bool)
double plyimp.getScale
void   plyimp.setScale(double)
int    plyimp.getFileUnits
void   plyimp.setFileUnits(int)

FileUnits:
0 inch
1 feet
2 miles
3 millimeters
4 centimeters
5 meters
6 kilometers
------------------------------------

Exporter MXS
------------------------------------
plyexp.GetIniName() - return filename of used ini-file

use mxs-ini functions to read/write params

------------------------------------
01.04.2022
-= guruware =-
