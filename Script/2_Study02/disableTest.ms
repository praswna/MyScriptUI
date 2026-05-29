rollout disableTest "Disable Test"
(
	button btnDoSomething "Do something"
 
	on disableTest open do
		callbacks.addScript #selectionSetChanged "disableTest.btnDoSomething.enabled = selection.count == 0" id:#disableButton
 
	on disableTest closed do
		callbacks.removeScripts #selectionSetChanged id:#disableButton
)
createDialog disableTest