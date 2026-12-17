#
echo -text "SmarTac - PIB Configuration"
#

config -filename $BOOTPATH/Options/SmarTac/European/config/sysSmarTacEU_3.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/SmarTac/European/config/procSmarTacEU_3.cfg -domain PROC -replace
