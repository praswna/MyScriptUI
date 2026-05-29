import glob
import os
import tkinter.ttk as ttk
from tkinter import *


#tkinter

root = Tk() 
root.title("UDIM_renamer")
root.resizable(False,False )

path_tex = Entry(root, width = 100)
path_tex.insert(END, r'D:\ALIKE\03.Graphics\GraphicTrunk\Town\Res\TW_SKM_Res_Lumber_A01\4_Marmoset\Textures')

################################################################ Rename

#1001
udim_tex_1001 = Entry(root)
udim_tex_1001.insert(END, "1001")
label1001 = Label(root, text=">>>>")
udim_tex_01 = Entry(root)
udim_tex_01.insert(END, "01")

udim_tex_1002 = Entry(root)
udim_tex_1002.insert(END, "1002")
label1002 = Label(root, text=">>>>")
udim_tex_02 = Entry(root)
udim_tex_02.insert(END, "02")

udim_tex_1003 = Entry(root)
udim_tex_1003.insert(END, "1003")
label1003 = Label(root, text=">>>>")
udim_tex_03 = Entry(root)
udim_tex_03.insert(END, "03")

#1011
udim_tex_1011 = Entry(root)
udim_tex_1011.insert(END, "1011")
label1011 = Label(root, text=">>>>")
udim_tex_11 = Entry(root)
udim_tex_11.insert(END, "01")

udim_tex_1012 = Entry(root)
udim_tex_1012.insert(END, "1012")
label1012 = Label(root, text=">>>>")
udim_tex_12 = Entry(root)
udim_tex_12.insert(END, "02")

udim_tex_1013 = Entry(root)
udim_tex_1013.insert(END, "1013")
label1013 = Label(root, text=">>>>")
udim_tex_13 = Entry(root)
udim_tex_13.insert(END, "03")

#1021
udim_tex_1021 = Entry(root)
udim_tex_1021.insert(END, "1021")
label1021 = Label(root, text=">>>>")
udim_tex_21 = Entry(root)
udim_tex_21.insert(END, "01")

udim_tex_1022 = Entry(root)
udim_tex_1022.insert(END, "1022")
label1022 = Label(root, text=">>>>")
udim_tex_22 = Entry(root)
udim_tex_22.insert(END, "02")

udim_tex_1023 = Entry(root)
udim_tex_1023.insert(END, "1023")
label1023 = Label(root, text=">>>>")
udim_tex_23 = Entry(root)
udim_tex_23.insert(END, "03")

################################################################ END

image_format = ["png", "jpg", "tga"]
combobox = ttk.Combobox(root, values= image_format)
combobox.set("tga")

#def

def run_renamer() :
    format = combobox.get()
    file_path = glob.glob(path_tex.get() + r'/' + f'*.{format}' )

    def renamer( num, rename ) :
        if num in path: 
            new_name = path.replace(num,rename)
            os.rename(path, new_name)

    for path in file_path :
        renamer( udim_tex_1001.get(), udim_tex_01.get())
        renamer( udim_tex_1002.get(), udim_tex_02.get())
        renamer( udim_tex_1003.get(), udim_tex_03.get())

        renamer( udim_tex_1011.get(), udim_tex_11.get())
        renamer( udim_tex_1012.get(), udim_tex_12.get())
        renamer( udim_tex_1013.get(), udim_tex_13.get())

        renamer( udim_tex_1021.get(), udim_tex_21.get())
        renamer( udim_tex_1022.get(), udim_tex_22.get())
        renamer( udim_tex_1023.get(), udim_tex_23.get())
    print ("ok")


btn = Button(root, text="click", command = run_renamer )

#grid

path_tex.grid(row=0,column=0, columnspan=3)

#1001
udim_tex_1001.grid(row=1,column=0, sticky=E+W ) 
label1001.grid(row=1,column=1, sticky=E+W ) 
udim_tex_01.grid(row=1,column=2, sticky=E+W)

udim_tex_1002.grid(row=2,column=0, sticky=E+W ) 
label1002.grid(row=2,column=1, sticky=E+W ) 
udim_tex_02.grid(row=2,column=2, sticky=E+W)

udim_tex_1003.grid(row=3,column=0, sticky=E+W ) 
label1003.grid(row=3,column=1, sticky=E+W ) 
udim_tex_03.grid(row=3,column=2, sticky=E+W)
#1011
udim_tex_1011.grid(row=5,column=0, sticky=E+W ) 
label1011.grid(row=5,column=1, sticky=E+W ) 
udim_tex_11.grid(row=5,column=2, sticky=E+W)

udim_tex_1012.grid(row=6,column=0, sticky=E+W ) 
label1012.grid(row=6,column=1, sticky=E+W ) 
udim_tex_12.grid(row=6,column=2, sticky=E+W)

udim_tex_1013.grid(row=7,column=0, sticky=E+W ) 
label1013.grid(row=7,column=1, sticky=E+W ) 
udim_tex_13.grid(row=7,column=2, sticky=E+W)
#1021
udim_tex_1021.grid(row=9,column=0, sticky=E+W ) 
label1021.grid(row=9,column=1, sticky=E+W ) 
udim_tex_21.grid(row=9,column=2, sticky=E+W)

udim_tex_1022.grid(row=10,column=0, sticky=E+W ) 
label1022.grid(row=10,column=1, sticky=E+W ) 
udim_tex_22.grid(row=10,column=2, sticky=E+W)

udim_tex_1023.grid(row=11,column=0, sticky=E+W ) 
label1023.grid(row=11,column=1, sticky=E+W ) 
udim_tex_23.grid(row=11,column=2, sticky=E+W)

btn.grid(row=13,column=1,sticky=E+W)
combobox.grid(row=13,column=2, sticky=E+W)

root.mainloop()