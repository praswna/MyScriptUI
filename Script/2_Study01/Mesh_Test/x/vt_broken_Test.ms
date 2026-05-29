python.execute @"
import glob
import os
import getpass
import time
from pymxs import runtime as rt

LocalTime = time.strftime('%Y-%m-%d__%H_%M_%S_', time.localtime())
username = getpass.getuser()
Deskpath = os.path.join('C:/Users', username,'Desktop')

projectDir = r'D:\MD_Work\Body_Segmentation\RA30\RA30_Export\RA30_Export_Decimation'
out_name = ( Deskpath + r'\Test_txt\VnVt_Test__'+ LocalTime + '.txt' )
out_file = open(out_name, 'w')
out_file.write('ObjName,vt ok/broken,' + '\n')

filepaths  = glob.glob( projectDir + r'\*.obj' )
objCount = len(filepaths)
for i in range(objCount):  
	objName = (os.path.basename((str(filepaths[i]) ) ) )
	objList = objName.replace('.obj','')
	
	openObj = open( filepaths[i] ,'r',encoding='utf-8' ) 
	data = openObj.read()
	v = data.count('v ')
	vt = data.count('vt')
	vn = data.count('vn')
	
	if (vt / v) < 1.5:
		vt_Test = 'ok'
	else:
		vt_Test = 'broken'
		
	out_file.write( objList + ',' + str(vt_Test) + ',' + '\n' )

out_file = open(out_name, 'w')
rt.shellLaunch(r'C:\Program Files (x86)\Notepad++\notepad++.exe' ,out_name	)

"	