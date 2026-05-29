try (DestroyDialog MaterialSet) catch()
rollout MaterialSet "MaterialSet" 
(
	local ScriptRepository = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#ScriptRepository/"
	local MaxScriptDir = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MaxScript/"
	local MiniScriptDir = "C:/Users/" + sysInfo.username + "/Dropbox/MyScriptUI/Script/#MiniScript/"
	
	group""(
			button Material_Null "M.Null" height:15  align:#left 
			button Material_One "M.One" height:15  align:#left 
			button Material_Random "M.Random" height:15  align:#left 
			button Material_Gray_Standard "M.Gray.Standard" height:15  align:#left 
			button Material_Gray_Physical "M.Gray.Physical" height:15  align:#left 
			button Material_Specular_0 "M.Specular.0" height:15  align:#left 
			button Get_Material "GetMaterial" height:15  align:#left 
			button WireColorToMaterial "WireColorToMaterial" height:15  align:#left 
			button CheckMaterial "CheckMaterial" height:15  align:#left )
			
			fn tryCatch code = (	try(code) catch() )
			
			on Material_Null pressed do(	 tryCatch( for obj in selection do  ($.mat = null) ))
			on Material_One pressed do(	  tryCatch( $.mat = null	; $.wirecolor = color (random 0 255) (random 0 255) (random 0 255) ))
			on Material_Random pressed do(	 tryCatch(	for obj in selection do (obj.wirecolor = color (random 0 255) (random 0 255) (random 0 255)) ))
			on Material_Gray_Standard pressed do( tryCatch( $.material = StandardMaterial specularLevel:57 glossiness:22 ))
			on Material_Gray_Physical pressed do( tryCatch( $.material = Physical_Material roughness:0.6  ))
			on Material_Specular_0 pressed do( tryCatch(for obj in Selection do ( if obj.material as string == "Standardmaterial:Standard__Legacy" then obj.material.specularLevel = 0 ; else obj.material.roughness = 1 )) )
			on Get_Material pressed do ( tryCatch( fileIn(MiniScriptDir +  "GetMaterial.ms" ) ) )
			on WireColorToMaterial pressed do( tryCatch( fileIn(MiniScriptDir +  "WirecolorToMaterial.ms" ) ) )
			on CheckMaterial pressed do(
				
				mat = StandardMaterial name:"Checker_Mat"
				chk = Checker name:"CheckerMap"
				mat.diffuseMap = chk
				mat.showInViewport = true
				
				tryCatch( $.material = mat )

				)
			)

createDialog MaterialSet pos:[( mouse.screenpos.x + 0 ),( mouse.screenpos.y + 20 )]	