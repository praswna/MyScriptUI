-- uvmod = $.modifiers[#unwrap_uvw]
-- uvmod.baseMaterial_list 
-- uvmod.setSelectMatID 2
-- clearListener()
get_mod = modPanel.getCurrentObject() as string
if get_mod == "Unwrap_UVW:Unwrap UVW"  then ( print ("11"))
if get_mod == "Editable Poly" then ( print ("22"))