import glob
import os
import getpass
import time
	
################################################################################################
################################################################################################

projectDir = r'D:\MD_Work\Body_Segmentation\VK_F_GF05_Vicky\obj'
	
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
out_file.write('ObjName,vt count,ok/broken,' + '\n')

filepaths  = glob.glob( projectDir + r'\*.obj' )
objCount = len(filepaths)

for i in range(objCount):  
    # file = open('c:\directory path\filename.txt', 'w')
	objName = (os.path.basename(filepaths[i]) )
	objList = objName[:-4]

	openObj = open( filepaths[i] ,'r',encoding='utf-8' ) 

	data = openObj.read()
	v = data.count('v ')
	vt = data.count('vt')
	vn = data.count('vn')
	
	if (vt / v) < 1.5:
		vt_Test = 'ok'
	else:
		vt_Test = 'broken'
	
	# out_file.write(str(objList) + str('\n') )
	# out_file.close()
	out_file.write(str(objList) + ',' + str(vn) + ',' + str(vt) + ',' + str(vt_Test) + ',' +  '\n' )

# out_file = open(out_name, 'w')
# out_file.close()