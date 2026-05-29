import os
import glob

dir_path = r'D:\ALIKE\03.Graphics\GraphicTrunk\Town\Res\TW_SKM_Res_Lumber_A01\4_Marmoset\Textures'
file_path = glob.glob( dir_path + r'\*.tga' )
def run() :
    def renamer( num, rename ) :
        if num in path: 
            new_name = path.replace(num,rename)
            os.rename(path, new_name)

    for path in file_path :
        renamer( '1001', '01')
        renamer( '1002', '02')
        renamer( '1003', '03')

        renamer( '1011', '01')
        renamer( '1012', '02')
        renamer( '1013', '03')

        renamer( '1021', '01')
        renamer( '1022', '02')
        renamer( '1023', '03')



run()