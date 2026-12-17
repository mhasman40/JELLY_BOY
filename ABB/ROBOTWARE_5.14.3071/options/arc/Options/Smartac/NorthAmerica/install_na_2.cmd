#
echo -text "SmarTac - Standard Configuration"
#

config -filename $BOOTPATH/Options/SmarTac/NorthAmerica/config/sysSmarTacNA_2.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/SmarTac/NorthAmerica/config/procSmarTacNA_2.cfg -domain PROC -replace
