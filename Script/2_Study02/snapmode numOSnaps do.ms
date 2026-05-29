  for i = 1 to snapmode.numOSnaps do
   (
   format "%: name: \"%\"\n" i (snapmode.getOSnapName i)
   for j = 1 to (snapmode.getOSnapNumItems i) do
   format " %: name: \"%\"; tooltip: \"%\"; state: %\n" j \
   (snapmode.getOSnapItemName i j) \
   (snapmode.getOSnapItemToolTip i j) \
   (snapmode.getOSnapItemActive i j)
   )