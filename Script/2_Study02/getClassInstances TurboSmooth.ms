theNodes = #()
for o in getClassInstances TurboSmooth_Pro do 
(
	for n in refs.dependentNodes o where isValidNode n do
	(
		appendIfUnique theNodes n
	)
)
print theNodes