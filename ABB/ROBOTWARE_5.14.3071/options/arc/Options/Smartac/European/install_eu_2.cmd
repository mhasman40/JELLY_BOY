#
echo -text "SmarTac - PIB Configuration"
#

config -filename $BOOTPATH/Options/SmarTac/European/config/sysSmarTacEU_2.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/SmarTac/European/config/procSmarTacEU_2.cfg -domain PROC -replace
