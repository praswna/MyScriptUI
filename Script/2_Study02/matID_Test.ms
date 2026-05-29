uvmod = $.modifiers[#unwrap_uvw]
uvmod.baseMaterial_list 

get_mod = modPanel.getCurrentObject() as string
if get_mod == "Unwrap_UVW:Unwrap UVW"  then 
( 
$.modifiers[#unwrap_uvw].setSelectMatID SetMatNum
)
if get_mod == "Editable Poly" then 
(
	polyOp.setFaceMatID $ (polyOp.getFaceSelection $) SetMatNum
)