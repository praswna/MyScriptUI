global nodeVertsChange

function exampleFn s e = (for a in e do print (getAnimByHandle a))

nodeVertsChange = nodeEventCallback subobjectSelectionChanged:exampleFn

/*
To remove callback:

nodeVertsChange = undefined
gc light:true

*/

