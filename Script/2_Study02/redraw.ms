disableSceneRedraw()
enableSceneRedraw()


with redraw off 



-- EXAMPLE USAGE:

with redraw off
for t=0 to 10 do
(
sliderTime=t
exportFile ("outfile_"+(t as string)+".dxf") #noPrompt selectedOnly:true
)