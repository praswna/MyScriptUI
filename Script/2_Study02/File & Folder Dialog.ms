-- dno_OpenFileDialog = dotNetObject  "System.Windows.Forms.OpenFileDialog"

-- dno_OpenFileDialog.Filter = "All Files (*.*)|*.*"

-- dno_OpenFileDialog.showDialog()

-- dno_OpenFileDialog.FileName 

-- [??] File & Folder Dialog ???? (TAN - Technical Artists Network) | ??? ??

dno_OpenFileDialog = dotNetObject "System.Windows.Forms.OpenFileDialog"
dno_OpenFileDialog.Filter = "3ds Max (*.max)|*.max"
dno_OpenFileDialog.ShowDialog()
loadMaxFile dno_OpenFileDialog.FileName useFileUnits:true quiet:true