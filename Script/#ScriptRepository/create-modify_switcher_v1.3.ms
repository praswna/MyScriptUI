/*
 Script: Create-Modify switcher
 Author: Nikolay Litvinov
 1.3 Switches on "select mode"
 Created in the 3dsMax 2012
 The only one hotkey toggles Create mode and Modify mode.
*/
macroScript CreMod_switcher 
category:"0_Niklit Scripts" 
tooltip: "Create-Modify switcher"
(
if getCommandPanelTaskMode() != #create then (max create mode) Else (max modify mode)
max select
)
messagebox("Actions are stored in Category: \"Niklit Scripts\"")