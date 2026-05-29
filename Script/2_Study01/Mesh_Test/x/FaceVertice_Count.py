# obj파일에서 'v'와 'f'를 읽어서 더한 값을 출력함 

with open(r'C:\Users\MD_01\Desktop\RA30_MD076U_Iliococcygeus_(Levator_Ani)_Muscle.obj') as f:
    lines = f.readlines()

vertices = len([line for line in lines if line.startswith('v ')])
faces = len([line for line in lines if line.startswith('f ')])

print(vertices , faces)