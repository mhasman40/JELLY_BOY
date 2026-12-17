ifvc -label VC_SKIP_DN3

creat -name /dnfbc/DNET_PCI2: -pmode 0 -errlabel ERROR_DNFBC

task -slotname DNread2 -entp read_ts -pri 72 -vwopt 0x1c -stcks 10000 -nosync -auto
readparam -devicename /DNET_PCI2:/bus_read -rmode 1 -buffersize 100
invoke -entry dnfbc_tk_activate -strarg "DNET2" -nomode
goto -label VC_SKIP_DN4

#VC_SKIP_DN3

creat -name /simfbc/DNET_PCI2: -pmode 0

#VC_SKIP_DN4
#ERROR_DNFBC