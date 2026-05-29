-- https://www.klaasnienhuis.nl/2011/09/xpath-xml-in-maxscript-within-3dsmax/

dotNet.loadAssembly "system.xml"
xmlDoc=dotNetObject "system.xml.xmlDocument"
filename="C:\Users\user\AppData\Local\Autodesk\3dsMax\2022 - 64bit\ENU\RecentDocuments.xml"
xmlDoc.load filename
myNodes = xmlDoc.selectNodes("//MaxApp.RecentDocument/FilePath")
FilePath = (for i = 0 to myNodes.count-1 collect myNodes.itemOf[i].innertext)
theFS = filterString FilePath[1] "\\"
print theFS[theFS.count]
