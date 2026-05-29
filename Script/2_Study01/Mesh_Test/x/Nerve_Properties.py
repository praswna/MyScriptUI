# 텍스트 파일 내부에서 특정 문자열패턴을 찾고 출력함 

import os
import getpass
import time
import re

LocalTime = time.strftime('%Y-%m-%d__%H_%M_%S_', time.localtime())
username = getpass.getuser()
Deskpath = os.path.join("C:\\Users", username,"Desktop")
FilePath = open(r"D:\MD_Work\Body_Segmentation\RA30\RA30_VMD\RA26_Ref\8.0_Vicky_Nerves_4_1_20.vmd", 'r',encoding='utf-8')
out_name = ( Deskpath + r"\Nerve_data__"+ LocalTime + ".txt" )
out_file = open(out_name, 'w')

data = FilePath.read()

NerveID = re.compile('TableID........"')
AF = re.compile('Aff........"')
EF = re.compile('Eff........"')
SS = re.compile('SpecialSense="(.+?)"')
# VMD_Name = re.compile(r'Nerve ID=""(.+?)"')

FindNerve = NerveID.findall(data)
FindAF = AF.findall(data)
FindEF = EF.findall(data)
FindSS = SS.findall(data)
# FindName = VMD_Name.findall(data)

NerveCount = len(FindNerve)
out_file.write("NerveName,Afferent,Efferent,SpecialSense," + "\n")

for i in range(NerveCount):
    NerveID = str(FindNerve[i])
    SpecialSenseName = str(FindSS[i])
    AfferentName = str(FindAF[i])
    EfferentName = str(FindEF[i])

    if AfferentName[10] == "0" : 
        AfferentName = "No"
    elif AfferentName[10] == "1" : 
        AfferentName = "Yes"

    if EfferentName[10] == "0" : 
        EfferentName = "No"
    elif EfferentName[10] == "1" : 
        EfferentName = "Yes"

    if SpecialSenseName == "0" : 
        SpecialSenseName = "No"
    elif SpecialSenseName == "1" : 
        SpecialSenseName = "Yes"

    out_file.write(NerveID[9:15] +","+ AfferentName +"," + EfferentName +","+ SpecialSenseName + '\n')
     

out_file.close
