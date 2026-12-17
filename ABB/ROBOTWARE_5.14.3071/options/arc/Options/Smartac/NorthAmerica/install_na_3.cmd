#
echo -text "SmarTac - Standard Configuration"
#

config -filename $BOOTPATH/Options/SmarTac/NorthAmerica/config/sysSmarTacNA_3.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/SmarTac/NorthAmerica/config/procSmarTacNA_3.cfg -domain PROC -replace
