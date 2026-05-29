 (
   rollout first_rollout "1st Rollout" category:2
   (
   label rights "First"
   )
   rollout second_rollout "2nd Rollout" category:1
   (
   label second "Second"
   )
   rf = newRolloutFloater "Rollout Order Test" 200 140
   addRollout first_rollout rf
   addRollout second_rollout rf
   )