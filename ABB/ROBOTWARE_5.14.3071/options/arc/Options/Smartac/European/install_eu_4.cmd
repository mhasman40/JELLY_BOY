#
echo -text "SmarTac - PIB Configuration"
#

config -filename $BOOTPATH/Options/SmarTac/European/config/sysSmarTacEU_4.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/SmarTac/European/config/procSmarTacEU_4.cfg -domain PROC -replace
