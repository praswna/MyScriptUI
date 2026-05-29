(
	if NoteHelperPluginClass2DisplayCallBackFN != undefined do unregisterRedrawViewsCallback NoteHelperPluginClass2DisplayCallBackFN
	
	plugin Helper NoteHelperPluginClass2 name:"Note" classID:#(1195347381, 1112092112) category:"Standard" extends:point replaceUI:true
	(
		parameters pblock rollout:params
		(
			text type:#string animatable:true ui:txt default:"Place Note Here"
			color type:#color animatable:true ui:colPck default:((colorMan.getColor #text)*255.0)
		)
		
		rollout params "Note Text2:"
		(
			EditText txt "" width:(params.width-10) height:100 align:#center
			
			colorPicker colPck "" width:(params.width-10) height:26 align:#center
		)
		
		tool create 
		(
			on mousePoint click do 
			(
				delegate.size = 0
				delegate.cross = false 
				delegate.axistripod = false 
				delegate.centermarker = true 
				delegate.Box = false 
				delegate.constantscreensize = false 
				delegate.drawontop = false
				nodeTM.translation = gridPoint
				#stop 
			)
		) 
	)
	
	if NoteHelperPluginClass2 != undefined do 
	(
		
		global NoteHelperPluginClass2DisplayCallBackFN = fn NoteHelperPluginClass2DisplayCallBackFN =
		(
			if not hideByCategory.helpers do
			(
				for obj in helpers where classOf obj == NoteHelperPluginClass2 AND not obj.isHidden do
				(
					local objpos = obj.pos
					gw.setTransform(Matrix3 1)
					newpos = gw.htranspoint objpos
					gw.hText newpos ("\""+obj.text+"\"") color:obj.color
				)
				gw.enlargeUpdateRect #whole
				gw.updatescreen()
			)
		)
		
		registerRedrawViewsCallback NoteHelperPluginClass2DisplayCallBackFN
	)
)