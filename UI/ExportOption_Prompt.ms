
fPath = "C:/Users/" + sysInfo.username +  "/Desktop/" 

t = Textplus()
t.ResetString()
t.AppendString "Export_Option"

oPath = (fPath + t.name)
print opath
select t
exportFile (oPath) selectedOnly:true using:ObjExp
delete t

deleteFile (oPath+".obj")
