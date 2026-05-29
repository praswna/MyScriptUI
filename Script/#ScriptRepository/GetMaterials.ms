/*

Script Name:	GetMaterials.ms
Compatible:	3dsMax 2012 and higher
Version:		v1.01
Release date:  1 April 2014
Last update:	14 May, 2018
Code by:		Hernan Rodenstein
Website:		http://www.splinedynamics.com/free-3dsmax-scripts/

Description:
Displays the materials for the currently selected objects in the Slate Material Editor

*/

macroScript GetMaterials
category:"0_Spline Dynamics - free scripts"
tooltip:"Get materials"
buttontext:"GetMats"

(
	-- *** Opens the Material Editor and shows just the materials for the selected objects ***
	if (selection.count > 0) then
	(
		sme.Open()
		--DELETE AND CREATE A NEW VIEW
		sme.DeleteView 1 false
		NewView = sme.GetView(sme.CreateView "View1")
		--POPULATE THE VIEW
		for obj in selection do
		(
			NewView.CreateNode obj.material[0,0]
		)
		--ARRANGE THE VIEW
		actionMan.executeAction 369891408 "40060"
	)
	else
	(
		messagebox "You must have at least one object selected!"
	)
)