global EventCallbackWrapper
(
   if (globalvars.isglobal #EventCallbackWrapper) do
   (
      if isstruct (d = globalvars.get #EventCallbackWrapper) do d.destroyCallback owner:d
   )
   EventCallbackWrapper =
   (
      local _this
      struct EventCallbackStruct
      (
         id,
         callbackContainer,
         fn doCallbacks event handles =
         (
            nodes = for handle in handles where isvalidnode (node = GetAnimByHandle handle) collect node
            
            format "> % % %
" event nodes _this.id
         ),
         fn destroyCallback owner:this =
         (
            owner.callbackContainer = undefined
            gc light:on
         ),

         on create do
         (
            _this = this
            id = (random -1e9 1e9) as integer            
            callbackContainer = NodeEventCallback all:doCallbacks
         )
      )
   )

   EventCallbackWrapper = EventCallbackWrapper()
   ok
)