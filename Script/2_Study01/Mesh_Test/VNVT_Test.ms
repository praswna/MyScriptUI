
python.execute @"
import glob
import os
import getpass
import time
from pymxs import runtime as rt

################################################################################################
################################################################################################

projectDir = r'D:\MD_Work\Body_Segmentation\GF09\GF09_Export_KR'
	
################################################################################################
################################################################################################

def createFolder(directory):
    try:
        if not os.path.exists(directory):
            os.makedirs(directory)
    except OSError:
        print ('Error: Creating directory. ' +  directory)
createFolder(r'C:\Users\MD_01\Desktop\Test_txt')
	
LocalTime = time.strftime('%Y-%m-%d__%H_%M_%S_', time.localtime())
username = getpass.getuser()
Deskpath = os.path.join('C:/Users', username,'Desktop')

out_name = ( Deskpath + r'\Test_txt\Vt_Test__'+ LocalTime + '.txt' )

out_file = open(out_name, 'w', encoding='utf-8')

out_file.write('ObjName;vn_count;vt_count;vt_broken;group;MRGB' + '\n')

filepaths  = glob.glob( projectDir + r'\*.obj' )
objCount = len(filepaths)

for i in range(objCount):  

	objName = (os.path.basename(filepaths[i]) )
	objList = objName[:-4]

	openObj = open( filepaths[i] ,'r',encoding='utf-8' ) 

	data = openObj.read()
	v = data.count('v ')
	vt = data.count('vt')
	vn = data.count('vn')
	group = data.count('g ')
	MRGB = data.count('MRGB')
	if (vt / v) < 1.5:
		vt_Test = 'ok'
	else:
		vt_Test = 'broken'
	
	out_file.write(str(objList) + ';' + str(vn) + ';' + str(vt) + ';' + str(vt_Test) + ';' + str(group) + ';' + str(MRGB) + ';' + '\n' )
out_file.close()
rt.shellLaunch(r'C:\Program Files (x86)\OpenOffice 4\program\scalc.exe', out_name)

"
