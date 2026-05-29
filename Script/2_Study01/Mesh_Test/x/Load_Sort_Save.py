# 텍스트 파일을 읽어서 list로 정렬하고 export 함 

filepath = r"C:\Users\prasw\Desktop\List_01.txt"
savepath = r"C:\Users\prasw\Desktop\Save_01.txt"

with open(filepath) as f:
    lines = f.readlines()

lines.sort(reverse=True)
# lines = [line.rstrip('\n') for line in lines]

with open(savepath,'w',encoding='UTF-8') as f:
    for i in lines:
        f.write(i)
