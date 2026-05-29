
sel = selection as array 
clearListener()

for j=1 to sel.count/2 do
(
low_name = j as string + "_low" as string
high_name = j as string + "_high" as string 
	
low_node = getNodeByName low_name
high_node = getNodeByName high_name
	
low_center = (low_node.max + low_node.min)/2
high_center = (high_node.max + high_node.min)/2

low_abs_value = low_node.max - low_node.min	
high_abs_value = high_node.max - high_node.min	

x_pos_value = abs (low_center.x - high_center.x)
x_pos_result = x_pos_value / low_abs_value.x
print x_pos_result

if x_pos_result > 0.01 then low_node.wirecolor = color 255 0 0 
else if x_pos_result > 0.001 then low_node.wirecolor = color 255 125 0 
else if x_pos_result == 0 then low_node.wirecolor = color 0 255 0 

)


