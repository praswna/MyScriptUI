try (DestroyDialog UsedRAM) catch()

rollout UsedRAM "UsedRAM" 
	
(
progressBar prgrs_UT_UsedRAM value:0 color:green tooltip:" Memory Used "
timer tmr_UT_UpdateRAM interval:100 active:true
button btn_UT_AllMethods "All" tooltip:" Free Scene Bitmaps \n Clear Undo Buffer \n Garbage Collection "
	
on tmr_UT_UpdateRAM tick do
(
	escapeEnable = false
	local curCol = prgrs_UT_UsedRAM.color
	local percentsMem = (sysinfo.getSystemMemoryInfo())[1] as float
	prgrs_UT_UsedRAM.value = percentsMem
	curCol.h = 100 - percentsMem
	prgrs_UT_UsedRAM.color = curCol
)

FN fn_messageMemoryInfo Start End strPlus = (messageBox (strPlus + (((floor (abs ((Start - End)/(1024*1024))) as integer)) as string) + "  mb") title:"Freed Memory" beep:false)
on btn_UT_AllMethods pressed do
(
	local freeMem_Start = (sysinfo.getSystemMemoryInfo())[3]
	freeSceneBitmaps()
	clearUndoBuffer()
	gc()
	local freeMem_End = (sysinfo.getSystemMemoryInfo())[3]
	fn_messageMemoryInfo freeMem_Start freeMem_End "Free Scene Bitmaps\nClear Undo Buffer\nGarbage Collection\n\nFreed : "
)

)
createDialog UsedRAM  150 80 ( mouse.screenpos.x - 180 ) ( mouse.screenpos.y + 0 )