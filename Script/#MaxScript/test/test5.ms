global EventCallbackWrapper
(
   if (globalvars.isglobal #EventCallbackWrapper) do
   (
      if isstruct (d = globalvars.get #EventCallbackWrapper) do d.destroyCallback owner:d
   )
   EventCallbackWrapper =
   (
      struct EventCallbackStruct
      (
         id,
         callbackContainer,
         fn doCallbacks event handles = 
         (
            owner_def = valOps.current_frame_owner()
            nodes = for handle in handles where isvalidnode (node = GetAnimByHandle handle) collect node
            
            format "> % %
" event nodes
            ------ format "> % %
" event nodes <this struct instance id>   ------> try to make it works
         ),
         fn destroyCallback owner:this =
         (
            owner.callbackContainer = undefined
            gc light:on
         ),
            
         on create do
         (
            id = (random -1e9 1e9)
            callbackContainer = NodeEventCallback all:doCallbacks
         )
      )
   )
   EventCallbackWrapper = EventCallbackWrapper()
   ok
)