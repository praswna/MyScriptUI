rollout Marmoset_Renamer "Marmoset_Renamer" width:210 height:70
(
	Group ""(
	button 'Renamer_low' "_low" across:2
	button 'Renamer_high' "_high"
-- 	button 'Pos_Tester' "POS_Tester"

	)
	

	on Renamer_low pressed do
	(
		sel = selection as array
		total_value = #()

		for obj in sel do 
		(
			obj_value = #()
			append obj_value obj.max.z
			append obj_value obj.name
			append total_value obj_value
		)

		fn sortByNameOrCount arr1 arr2 type: maxtomin: =
		(
			local first, second
			first = arr1[1] ; second = arr2[1]
			
			case of 
			(
				(first < second): if not maxtomin then -1 else 1
				(first > second): if not maxtomin then 1 else -1
				default:0
			)
		)

		qsort total_value sortByNameOrCount maxtomin:true
		multiple = 255 / $.count 
		j = 1 

		for i in total_value do
		(
			--rename
			obj_name = getNodeByName i [2]
			select obj_name
			obj_name.name = j as string + "_low"
			--color
			count_color = j * multiple
			obj_name.wirecolor = color  0 count_color 0
			
			
			j += 1
		)
	)
	on Renamer_high pressed do
	(
		sel = selection as array
		total_value = #()

		for obj in sel do 
		(
			obj_value = #()
			append obj_value obj.max.z
			append obj_value obj.name
			append total_value obj_value
		)

		fn sortByNameOrCount arr1 arr2 type: maxtomin: =
		(
			local first, second
			first = arr1[1] ; second = arr2[1]
			
			case of 
			(
				(first < second): if not maxtomin then -1 else 1
				(first > second): if not maxtomin then 1 else -1
				default:0
			)
		)

		qsort total_value sortByNameOrCount maxtomin:true
		multiple = 255 / $.count 
		j = 1 

		for i in total_value do
		(
			--rename
			obj_name = getNodeByName i [2]
			select obj_name
			obj_name.name = j as string + "_high"
			--color
			count_color = j * multiple
			obj_name.wirecolor = color  0 0 count_color
			
			
			j += 1
		)
	)
	on Pos_Tester pressed do
	(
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
	)

)

CreateDialog Marmoset_Renamer