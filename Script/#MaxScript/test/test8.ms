fn messgebox_fn a b= 
(
    messagebox "animation On"
)
 
callbacks.addScript #animateOn "messgebox_fn()" id:#myanimationOn

nodeVertsChange = nodeEventCallback subobjectSelectionChanged:messgebox_fn

callbackItem = undefined
gc light:true
