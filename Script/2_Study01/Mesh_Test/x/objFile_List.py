# 오브젝트 파일 리스트를 txt파일로 출력함

import glob
import os

projectDir = r"D:\MD_Work\Body_Segmentation\RA30\RA30_Export\RA30_Export_Decimation"
filepaths  = glob.glob( projectDir + r"\*.obj" )

out_name = ( projectDir + r"\Obj_list.txt" )
out_file = open(out_name, 'w')
out_file.write("ObjList" + "\n")

objCount = len(filepaths)

for i in range(objCount):  
    objName = (os.path.basename((str(filepaths[i]) ) ) )
    objList = objName.replace(".obj","")
    openObj = open( filepaths[i] ,'r',encoding='utf-8' ) 
    out_file.write(objList +"," +'\n')
    
out_file = open(out_name, 'w')
