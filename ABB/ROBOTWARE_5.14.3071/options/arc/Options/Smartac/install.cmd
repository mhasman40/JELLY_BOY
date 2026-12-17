#
# History:
#   070411  frhed Dummy comment to resolve delivery problem
#   070328  brjo  Added missing config declarations for ProdMon
#                 for non-multimove cases. SPR 1029449.
#
echo -text "SmarTac 8.0"
# Language file for textstrings
setstr -strvar $TMP_GAP -value $BOOTPATH
setstr -strvar $BOOTPATH -value "$TMP_GAP/Options/Smartac"
include -path "$RELEASE/system/instlang.cmd"
setstr -strvar $BOOTPATH -value "$TMP_GAP"
#
register -type elogmes -domain_no 11 -min 1550 -max 1599 -prepath $BOOTPATH/Options/SmarTac/language/ -postpath /smtc_elogtext.xml

register -type cfgrules -domain PROC -prepath $BOOTPATH/Options/SmarTac/rules/ -postpath smtc_cfgrules.xml
register -type cfgtext -domain PROC -prepath $BOOTPATH/Options/SmarTac/language/ -postpath /smtc_cfgtext.xml
invoke -entry cfg_create_proc_types_from_xml_def -strarg "smtc_cfgrules" -nomode

#
setvar -var 80 -value 0
getkey -id "SmtcStyle" -var 80 -strvar $ANSWER -errlabel NA
goto -strvar $ANSWER
#EU
setstr -strvar $TYPE1 -value "European"
setstr -strvar $TYPE2 -value "eu"
goto -label NEXT
#NA
setstr -strvar $TYPE1 -value "NorthAmerica"
setstr -strvar $TYPE2 -value "na"
#NEXT

include -path $BOOTPATH/Options/SmarTac/$TYPE1/install_$TYPE2.cmd

config -filename $BOOTPATH/Options/SmarTac/config/mmcSmarTac.cfg -domain MMC -replace -internal
config -filename $BOOTPATH/Options/SmarTac/config/procSmarTacSpd.cfg -domain PROC -replace
#
setvar -var 75 -value 0
getkey -id "ProductionMonitoring" -var 10 -strvar $ANSWER -errlabel CONTINUE
goto -strvar $ANSWER
#YES
setvar -var 75 -value 10
config -filename $BOOTPATH/Options/SmarTac/config/mmcPM_SMT.cfg -domain MMC -replace -internal
#CONTINUE

#
/* Load configurations */
setvar -var 10 -value 0
getkey -id "ProcessType" -var 10 -strvar $ANSWER -errlabel SINGLE_TSK
goto -strvar $ANSWER
#MUPROC
setvar -var 10 -value 0
getkey -id "AwTask1" -var 10 -strvar $ANSWER -errlabel MROB2
goto -strvar $ANSWER
#MROB1
/* Load for task one... */
config -filename $BOOTPATH/Options/SmarTac/config/sysSmarTacBase_1.cfg -domain SYS -replace -internal
include -path $BOOTPATH/Options/SmarTac/$TYPE1/install_$TYPE2_1.cmd
config -filename $BOOTPATH/Options/SmarTac/config/sysSmarTac_1.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/SmarTac/config/procSmarTacSet_1.cfg -domain PROC -replace 
#
if -var 75 -value 10 -label PRMO
goto -label CONTINUE
#PRMO
config -filename $BOOTPATH/Options/SmarTac/config/sysPM_SMT_1.cfg -domain SYS -replace -internal 
#CONTINUE
#
setvar -var 10 -value 0
#MROB2
getkey -id "AwTask2" -var 10 -strvar $ANSWER -errlabel MROB3
goto -strvar $ANSWER
#YES
/* Load for task two.. */
config -filename $BOOTPATH/Options/SmarTac/config/sysSmarTacBase_2.cfg -domain SYS -replace -internal
include -path $BOOTPATH/Options/SmarTac/$TYPE1/install_$TYPE2_2.cmd
config -filename $BOOTPATH/Options/SmarTac/config/sysSmarTac_2.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/SmarTac/config/procSmarTacSet_2.cfg -domain PROC -replace 
#
if -var 75 -value 10 -label PRMO
goto -label CONTINUE
#PRMO
config -filename $BOOTPATH/Options/SmarTac/config/sysPM_SMT_2.cfg -domain SYS -replace -internal 
#CONTINUE
#
setvar -var 10 -value 0
#MROB3
getkey -id "AwTask3" -var 10 -strvar $ANSWER -errlabel MROB4
goto -strvar $ANSWER
#YES
/* Load for task three... */
config -filename $BOOTPATH/Options/SmarTac/config/sysSmarTacBase_3.cfg -domain SYS -replace -internal
include -path $BOOTPATH/Options/SmarTac/$TYPE1/install_$TYPE2_3.cmd
config -filename $BOOTPATH/Options/SmarTac/config/sysSmarTac_3.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/SmarTac/config/procSmarTacSet_3.cfg -domain PROC -replace 
#
if -var 75 -value 10 -label PRMO
goto -label CONTINUE
#PRMO
config -filename $BOOTPATH/Options/SmarTac/config/sysPM_SMT_3.cfg -domain SYS -replace -internal 
#CONTINUE
#
setvar -var 10 -value 0
#MROB4
getkey -id "AwTask4" -var 10 -strvar $ANSWER -errlabel END_LABEL
goto -strvar $ANSWER
#YES
/* Load for task four... */
config -filename $BOOTPATH/Options/SmarTac/config/sysSmarTacBase_4.cfg -domain SYS -replace -internal
include -path $BOOTPATH/Options/SmarTac/$TYPE1/install_$TYPE2_4.cmd
config -filename $BOOTPATH/Options/SmarTac/config/sysSmarTac_4.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/SmarTac/config/procSmarTacSet_4.cfg -domain PROC -replace 
#
if -var 75 -value 10 -label PRMO
goto -label CONTINUE
#PRMO
config -filename $BOOTPATH/Options/SmarTac/config/sysPM_SMT_4.cfg -domain SYS -replace -internal 
#CONTINUE
#
goto -label END_LABEL

#SIPROC
setvar -var 10 -value 0
getkey -id "TaskS1" -var 10 -strvar $ANSWER -errlabel SROB2
goto -strvar $ANSWER
#SROB1
/* Load for task one... */
config -filename $BOOTPATH/Options/SmarTac/config/sysSmarTacBase_1.cfg -domain SYS -replace -internal
include -path $BOOTPATH/Options/SmarTac/$TYPE1/install_$TYPE2_1.cmd
config -filename $BOOTPATH/Options/SmarTac/config/sysSmarTac_1.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/SmarTac/config/procSmarTacSet_1.cfg -domain PROC -replace 
#
if -var 75 -value 10 -label PRMO
goto -label CONTINUE
#PRMO
config -filename $BOOTPATH/Options/SmarTac/config/sysPM_SMT_1.cfg -domain SYS -replace -internal 
#CONTINUE
#
setvar -var 10 -value 0
#SROB2
getkey -id "TaskS2" -var 10 -strvar $ANSWER -errlabel SROB3
goto -strvar $ANSWER
#YES
/* Load for task two... */
config -filename $BOOTPATH/Options/SmarTac/config/sysSmarTacBase_2.cfg -domain SYS -replace -internal
include -path $BOOTPATH/Options/SmarTac/$TYPE1/install_$TYPE2_2.cmd
config -filename $BOOTPATH/Options/SmarTac/config/sysSmarTac_2.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/SmarTac/config/procSmarTacSet_2.cfg -domain PROC -replace 
#
if -var 75 -value 10 -label PRMO
goto -label CONTINUE
#PRMO
config -filename $BOOTPATH/Options/SmarTac/config/sysPM_SMT_2.cfg -domain SYS -replace -internal 
#CONTINUE
#
setvar -var 10 -value 0
#SROB3
getkey -id "TaskS3" -var 10 -strvar $ANSWER -errlabel SROB4
goto -strvar $ANSWER
#YES
/* Load for task three... */
config -filename $BOOTPATH/Options/SmarTac/config/sysSmarTacBase_3.cfg -domain SYS -replace -internal
include -path $BOOTPATH/Options/SmarTac/$TYPE1/install_$TYPE2_3.cmd
config -filename $BOOTPATH/Options/SmarTac/config/sysSmarTac_3.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/SmarTac/config/procSmarTacSet_3.cfg -domain PROC -replace 
#
if -var 75 -value 10 -label PRMO
goto -label CONTINUE
#PRMO
config -filename $BOOTPATH/Options/SmarTac/config/sysPM_SMT_3.cfg -domain SYS -replace -internal 
#CONTINUE
#
setvar -var 10 -value 0
#SROB4
getkey -id "TaskS4" -var 10 -strvar $ANSWER -errlabel END_LABEL
goto -strvar $ANSWER
#YES
/* Load for task four... */
config -filename $BOOTPATH/Options/SmarTac/config/sysSmarTacBase_4.cfg -domain SYS -replace -internal
include -path $BOOTPATH/Options/SmarTac/$TYPE1/install_$TYPE2_4.cmd
config -filename $BOOTPATH/Options/SmarTac/config/sysSmarTac_4.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/SmarTac/config/procSmarTacSet_4.cfg -domain PROC -replace 
#
if -var 75 -value 10 -label PRMO
goto -label CONTINUE
#PRMO
config -filename $BOOTPATH/Options/SmarTac/config/sysPM_SMT_4.cfg -domain SYS -replace -internal 
#CONTINUE
#
goto -label END_LABEL


#SINGLE_TSK
/* Load for task one... */
config -filename $BOOTPATH/Options/SmarTac/config/sysSmarTacBase_1.cfg -domain SYS -replace -internal
include -path $BOOTPATH/Options/SmarTac/$TYPE1/install_$TYPE2_1.cmd
config -filename $BOOTPATH/Options/SmarTac/config/sysSmarTac_1.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/SmarTac/config/procSmarTacSet_1.cfg -domain PROC -replace 
#
if -var 75 -value 10 -label PRMO
goto -label CONTINUE
#PRMO
config -filename $BOOTPATH/Options/SmarTac/config/sysPM_SMT_1.cfg -domain SYS -replace -internal 
#CONTINUE
#

echo -text "SmarTac load complete"

#END_LABEL
