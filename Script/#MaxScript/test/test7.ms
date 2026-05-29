function enable_event = (
  
  callbacks.addScript #selectionSetChanged "check_selection()" id:#m3dLearnEvent
  
 )
  function disable_event = (
  
  callbacks.addScript #selectionSetChanged "check_selection()" id:#m3dLearnEvent
  
 )
 ------------------------------
 
 function check_selection = (
  this_sel_count = (selection as array).count
  dynamite.lbl_num_picked.text = "num picked: " + (this_sel_count as string)
  if this_sel_count == 1 then (
   dynamite.edt4.enabled = true
   dynamite.edt4.text = "enabled"
  )
  
  else
  (
   dynamite.edt4.enabled = false
   dynamite.edt4.text = "disabled"
  )
 )

rollout dynamite "Untitled" width:231 height:65
(


 
 edittext edt4 "" pos:[1,3] width:155 height:24 enabled:false
 label lbl_num_picked "Num Picked: 0" pos:[8,35] width:118 height:25
  
 on dynamite close do (
  disable_event()
 )
  
 on dynamite open do
 (
   check_selection()
   enable_event()
  )
)
createDialog dynamite