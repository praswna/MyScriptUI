(
local classIODir = dotNetClass "System.IO.Directory"
local userScriptsDir = (GetDir #userScripts) + "\AssemblyTool\\"
local tmpDir = (GetDir #temp) + "\AssemblyTool\\"
local tmpRunner = tmpDir + "Utopia-AssemblyTool.mcr"
local tmpFiles = for f in (getFiles (tmpDir + "\*")) where (not (matchPattern f pattern:"*.mcr")) collect f
local installedRunner = (GetDir #usermacros) + "\\" + "Utopia-AssemblyTool.mcr"
local installedFiles = for f in tmpFiles collect (userScriptsDir + "\\" + (filenameFromPath f))
on execute do
	(
	if ((doesFileExist installedRunner) or (doesFileExist installedFiles[1]))
	then
		(
		if queryBox "Uninstall AssemblyTool script?" title:"Uninstall" beep:false
		then
			(
			for ms in installedFiles do (if doesFileExist ms do (try (deleteFile ms) catch ()))
			if doesFileExist installedRunner do (try (deleteFile installedRunner) catch ())
			if queryBox "Delete Script Directory and Settings .ini Files?" title:"Uninstall" beep:false
				then (try (if (classIODir.Exists userScriptsDir) do (classIODir.Delete userScriptsDir true)) catch())
			)
		)
	else
		(
		try
			(
			makeDir userScriptsDir
			for n=1 to tmpFiles.count do
				(
				if doesFileExist installedFiles[n] do deleteFile installedFiles[n]
				copyFile tmpFiles[n] installedFiles[n]
				)
			if doesFileExist installedRunner do deleteFile installedRunner
			copyFile tmpRunner installedRunner
			fileIn installedRunner
			messageBox "Successfully Installed!\nCustomize -> Customize User Interface -> Toolbars -> Category -> Utopia -> Assembly Tool" title:"Install" beep:false
			)
		catch (messageBox "Can Not Install Assembly Tool." title:"Warning!!!" beep:true)
		)
	if (classIODir.Exists tmpDir) do (classIODir.Delete tmpDir true)
	for tmp in getDirectories (sysInfo.tempdir + "mzptmp*") do
		(try (if (classIODir.Exists tmp) do (classIODir.Delete tmp true)) catch ())
	)
)