#
echo -text "SmarTac - PIB Configuration"
#

config -filename $BOOTPATH/Options/SmarTac/European/config/sysSmarTacEU_1.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/SmarTac/European/config/procSmarTacEU_1.cfg -domain PROC -replace
