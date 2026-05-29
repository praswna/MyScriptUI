macroscript myMacro_btnnext
category:"mycategory"
tooltip:"TOOLTIP NEEDED"
buttonText:"TEXT NEEDED"
 
(
	on execute do
	(
		if myRollout.open then
		(
			btnnext.pressed()
		)
		else
		(
			--	"run something else"
		)
	)
)
 
macroscript myMacro_btnPrev
category:"mycategory"
tooltip:"TOOLTIP NEEDED"
buttonText:"TEXT NEEDED"
 
(
	on execute do
	(
		if myRollout.open then
		(
			myMacro_btnPrev.pressed()
		)
		else
		(
			--	"run something else"
		)
	)
)