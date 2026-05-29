theFile = openfile "c:/testtext.txt"
txtArray = #()
if openfile != undefined then
(
	while not eof theFile do
	(
		append txtArray (readline theFile)
	)
	close theFile
)