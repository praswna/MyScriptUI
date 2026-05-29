
--******************************************************************************************************
-- Created: 		--	"8.4.2019 ?. 13:16:12"
-- Last Updated:	--	"8.4.2019 ?. 13:16:14"
-- Version:			1.00
--
-- Author :  Kostadin Kotev / miau_u@yahoo.com / http://miauumaxscript.blogspot.bg/
-- Version:  3ds max 2009 
--
-- Discription: Set Grid Spacing to predefined values
-- Usage: RUN IT
--
--
--*******************************NN***********************************************************************
-- MODIFY THIS AT YOUR OWN RISK

macroscript miauuSetGridSpacing
category:"miauu"
tooltip:"Set Grid Spacing"
buttonText:"Set Grid Spacing"
(
	
	on execute do with undo "Set Grid Size" on
	(		 
		rcMenu rcMapSize
		(
			menuItem setGridSpacing1 "1" checked:false
			menuItem setGridSpacing5 "5" checked:false
			menuItem setGridSpacing10 "10" checked:false
			menuItem setGridSpacing50 "50" checked:false
			menuItem setGridSpacing100 "100" checked:false
			menuItem setGridSpacing500 "500" checked:false
			menuItem setGridSpacing1000 "1000" checked:false
			menuItem setGridSpacing5000 "5000" checked:false
			menuItem setGridSpacing10000 "10000" checked:false
			
			on setGridSpacing1 picked do SetGridSpacing 1
			on setGridSpacing5 picked do SetGridSpacing 5
			on setGridSpacing10 picked do SetGridSpacing 10
			on setGridSpacing50 picked do SetGridSpacing 50
			on setGridSpacing100 picked do SetGridSpacing 100
			on setGridSpacing500 picked do SetGridSpacing 500
			on setGridSpacing1000 picked do SetGridSpacing 1000
			on setGridSpacing5000 picked do SetGridSpacing 5000
			on setGridSpacing10000 picked do SetGridSpacing 10000			
		) 
		rcPos = mouse.screenpos
		popUpMenu rcMapSize pos:rcPos align:#align_vcentercenter		
	)
)