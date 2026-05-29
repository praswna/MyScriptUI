
	rootdepth = 2 as integer
    fn removeLastDir thePath =
    (
        theFS = filterString thepath "\\"
        theNewPath = ""
        for i = 1 to theFS.count-rootdepth do theNewPath += theFS[i] + "\\"
        theNewPath
    )
	rootpath = ""
	rootpath = removelastdir maxfilepath
	
	shelllaunch "c:\\windows\\explorer" ("/e," + rootpath)
	
	
	
    

