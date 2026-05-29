import glob
import os
import getpass
import time
LocalTime = time.strftime('%Y-%m-%d__%H_%M_%S_', time.localtime())
username = getpass.getuser()
Deskpath = os.path.join("C:\\Users", username,"Desktop")

projectDir = r"D:\MD_Work\Body_Segmentation\RA30\RA30_Export\RA30_Export_Decimation"
out_name = ( Deskpath + r"\VnVt_Test__"+ LocalTime + ".txt" )
out_file = open(out_name, 'w')
out_file.write("ObjName,vt,vn" + "\n")

filepaths  = glob.glob( projectDir + r"\*.obj" )
objCount = len(filepaths)
for i in range(objCount):  
    objName = (os.path.basename((str(filepaths[i]) ) ) )
    objList = objName.replace(".obj","")
    openObj = open( filepaths[i] ,'r',encoding='utf-8' ) 
    data = openObj.read()
    vt = data.count('vt')
    vn = data.count('vn')
    out_file.write(objList +","+ str(vt) +","+ str(vn) +'\n')

out_file = open(out_name, 'w')

