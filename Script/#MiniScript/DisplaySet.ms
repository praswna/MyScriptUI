try (DestroyDialog DisplaySet) catch()
rollout DisplaySet "DisplaySet" 
(
	
	group""(
		button Display_backfacecull "Backfacecull" height:15 align:#left
		on Display_backfacecull Pressed do
			( if $.backfacecull == on then $.backfacecull = off else $.backfacecull = on )
	)
	group""(
			button Display_Default "Default" height:15 align:#left
			button Display_Flat "Flat" height:15 align:#left
			button Display_Perfomance "Perfomance" height:15 align:#left ) 
	group""(	
			button Display_ViewportLight1 "ViewportLight1" height:15 align:#left
			button Display_ViewportLight2 "ViewportLight2" height:15 align:#left
			button Display_ShawShade "ShawShade"	height:15 align:#left

			on Display_Default Pressed do	 ( actionMan.executeAction -844228238 "13"  ; actionMan.executeAction 0 "63566" )  -- Views: Default Shading  Viewport Lighting and Shadows: Standard
			on Display_Flat Pressed do	  ( actionMan.executeAction -844228238 "13"  ; actionMan.executeAction 0 "554")  -- Views: Viewport Visual Style Consistent Colors
			on Display_Perfomance Pressed do  ( actionMan.executeAction 0 "63566" ; actionMan.executeAction -844228238 "14"  ) -- Viewport Lighting and Shadows: Performance
			on Display_ViewportLight1 Pressed do ( (NitrousGraphicsManager.GetActiveViewportSetting()).DefaultLightMode = #OneLight )
			on Display_ViewportLight2 Pressed do   ( (NitrousGraphicsManager.GetActiveViewportSetting()).DefaultLightMode = #TwoLights)
			on Display_ShawShade Pressed do   (try($.EditablePoly.ToggleShadedFaces ()) catch ())
			

			)
			group"HighQuality"(
				button Display_HighQuality "HighQuality" height:15 align:#left	
				
				
				button AmbientOcclusionToggle "AmbientOcclusionToggle" height:15 align:#left	
				button Shadows "Shadows" height:15 align:#left	
				
				button DefaultLights "DefaultLights" height:15 align:#left	
				button Transparency "Transparency" height:15 align:#left	
				
				on Display_HighQuality Pressed do ( actionMan.executeAction 0 "63566" ; actionMan.executeAction -844228238 "12" ) -- Viewport Lighting and Shadows: High Quality

				on AmbientOcclusionToggle Pressed do (actionMan.executeAction -844228238 "0" ) -- Viewport Lighting and Shadows: Viewport Shadows Ambient Occlusion Toggle
				on Shadows Pressed do (actionMan.executeAction -844228238 "5" ) -- Shadows
				
				on DefaultLights Pressed do (actionMan.executeAction -844228238 "7")  -- Viewport Lighting and Shadows: Viewport Lighting Illuminate with Default Lights
				on Transparency Pressed do (actionMan.executeAction 0 "40607" )--Transparency
			)
			
			
	group""(
			button Selection_Highlight "Highlight" height:15 align:#left
			button Selection_Bracket "Bracket" height:15 align:#left
			)
		on Selection_Highlight Pressed do	 (actionMan.executeAction 0 "470") -- Tools: Viewport Selection Show Selection Highlight Toggle
		on Selection_Bracket Pressed do	 (actionMan.executeAction 0 "370")  -- Tools: Viewport Selection Show Selection Bracket Toggle

)
createDialog DisplaySet pos:[( mouse.screenpos.x + 0 ),( mouse.screenpos.y + 20 )] --style:#(#style_border)