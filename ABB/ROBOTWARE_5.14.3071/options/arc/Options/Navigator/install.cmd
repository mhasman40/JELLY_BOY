# Install.cmd script for Navigator
#
################################################################################
#
#  $Revision: 1.0 $
#
# MODIFICATIONS
#
# Revision 1.0	2005/04/26 Initial revision

echo -text "Installing Navigator..."

/* Register text files */
# Language file for textstrings
setstr -strvar $TMP_GAP -value $BOOTPATH
setstr -strvar $BOOTPATH -value "$TMP_GAP/Options/Navigator"
include -path "$RELEASE/system/instlang.cmd"
setstr -strvar $BOOTPATH -value "$TMP_GAP"

setvar -var 10 -value 0
getkey -id "Navigator" -var 10 -strvar $ANSWER -errlabel END_LABEL
#YES
/* Register XML definitions, create cfg instances */
register -type elogmes -domain_no 11 -min 1750 -max 1799 -prepath $BOOTPATH/Options/Navigator/language/ -postpath /nav_elogtext.xml

register -type cfgrules -domain PROC -prepath $BOOTPATH/Options/Navigator/rules/ -postpath navig_cfgrules.xml
register -type cfgtext -domain PROC -prepath $BOOTPATH/Options/Navigator/language/ -postpath /navig_cfgtext.xml
invoke -entry cfg_create_proc_types_from_xml_def -strarg "navig_cfgrules" -nomode
config -filename  $BOOTPATH/Options/Navigator/config/navig_mmc.cfg -domain MMC -replace -internal

setvar -var 10 -value 0
getkey -id "ProcessType" -var 10 -strvar $ANSWER -errlabel SINGLE_TSK
goto -strvar $ANSWER
#MUPROC
setvar -var 10 -value 0
getkey -id "AwTask1" -var 10 -strvar $ANSWER -errlabel MROB2
goto -strvar $ANSWER

#MROB1
config -filename  $BOOTPATH/Options/Navigator/config/sNavig_1.cfg -domain SYS -replace
setvar -var 10 -value 0
getkey -id "ProductionMonitoring" -var 10 -strvar $ANSWER -errlabel CONTINUE
goto -strvar $ANSWER
#YES
config -filename  $BOOTPATH/Options/Navigator/config/sNavigMon_1.cfg -domain SYS -replace
config -filename  $BOOTPATH/Options/Navigator/config/navigMon_mmc.cfg -domain MMC -replace -internal
#CONTINUE
config -filename  $BOOTPATH/Options/Navigator/config/pNavig_1.cfg -domain PROC -replace

#MROB2
setvar -var 10 -value 0
getkey -id "AwTask2" -var 10 -strvar $ANSWER -errlabel MROB3
goto -strvar $ANSWER
#YES
config -filename  $BOOTPATH/Options/Navigator/config/sNavig_2.cfg -domain SYS -replace
setvar -var 10 -value 0
getkey -id "ProductionMonitoring" -var 10 -strvar $ANSWER -errlabel CONTINUE
goto -strvar $ANSWER
#YES
config -filename  $BOOTPATH/Options/Navigator/config/sNavigMon_2.cfg -domain SYS -replace
#CONTINUE
config -filename  $BOOTPATH/Options/Navigator/config/pNavig_2.cfg -domain PROC -replace

#MROB3
setvar -var 10 -value 0
getkey -id "AwTask3" -var 10 -strvar $ANSWER -errlabel MROB4
goto -strvar $ANSWER
#YES
config -filename  $BOOTPATH/Options/Navigator/config/sNavig_3.cfg -domain SYS -replace
setvar -var 10 -value 0
getkey -id "ProductionMonitoring" -var 10 -strvar $ANSWER -errlabel CONTINUE
goto -strvar $ANSWER
#YES
config -filename  $BOOTPATH/Options/Navigator/config/sNavigMon_3.cfg -domain SYS -replace
#CONTINUE
config -filename  $BOOTPATH/Options/Navigator/config/pNavig_3.cfg -domain PROC -replace

#MROB4
setvar -var 10 -value 0
getkey -id "AwTask4" -var 10 -strvar $ANSWER -errlabel END_LABEL
goto -strvar $ANSWER
#YES
config -filename  $BOOTPATH/Options/Navigator/config/sNavig_4.cfg -domain SYS -replace
setvar -var 10 -value 0
getkey -id "ProductionMonitoring" -var 10 -strvar $ANSWER -errlabel CONTINUE
goto -strvar $ANSWER
#YES
config -filename  $BOOTPATH/Options/Navigator/config/sNavigMon_4.cfg -domain SYS -replace
#CONTINUE
config -filename  $BOOTPATH/Options/Navigator/config/pNavig_4.cfg -domain PROC -replace
goto -label END_LABEL


#SIPROC
setvar -var 10 -value 0
getkey -id "TaskS1" -var 10 -strvar $ANSWER -errlabel SROB2
goto -strvar $ANSWER
#SROB1
config -filename  $BOOTPATH/Options/Navigator/config/sNavig_1.cfg -domain SYS -replace
setvar -var 10 -value 0
getkey -id "ProductionMonitoring" -var 10 -strvar $ANSWER -errlabel CONTINUE
goto -strvar $ANSWER
#YES
config -filename  $BOOTPATH/Options/Navigator/config/sNavigMon_1.cfg -domain SYS -replace
config -filename  $BOOTPATH/Options/Navigator/config/navigMon_mmc.cfg -domain MMC -replace -internal
#CONTINUE
config -filename  $BOOTPATH/Options/Navigator/config/pNavig_1.cfg -domain PROC -replace

#SROB2
setvar -var 10 -value 0
getkey -id "TaskS2" -var 10 -strvar $ANSWER -errlabel SROB3
goto -strvar $ANSWER
#YES
config -filename  $BOOTPATH/Options/Navigator/config/sNavig_2.cfg -domain SYS -replace
setvar -var 10 -value 0
getkey -id "ProductionMonitoring" -var 10 -strvar $ANSWER -errlabel CONTINUE
goto -strvar $ANSWER
#YES
config -filename  $BOOTPATH/Options/Navigator/config/sNavigMon_2.cfg -domain SYS -replace
#CONTINUE
config -filename  $BOOTPATH/Options/Navigator/config/pNavig_2.cfg -domain PROC -replace

#SROB3
setvar -var 10 -value 0
getkey -id "TaskS3" -var 10 -strvar $ANSWER -errlabel SROB4
goto -strvar $ANSWER
#YES
config -filename  $BOOTPATH/Options/Navigator/config/sNavig_3.cfg -domain SYS -replace
setvar -var 10 -value 0
getkey -id "ProductionMonitoring" -var 10 -strvar $ANSWER -errlabel CONTINUE
goto -strvar $ANSWER
#YES
config -filename  $BOOTPATH/Options/Navigator/config/sNavigMon_3.cfg -domain SYS -replace
#CONTINUE
config -filename  $BOOTPATH/Options/Navigator/config/pNavig_3.cfg -domain PROC -replace

#SROB4
setvar -var 10 -value 0
getkey -id "TaskS4" -var 10 -strvar $ANSWER -errlabel END_LABEL
goto -strvar $ANSWER
#YES
config -filename  $BOOTPATH/Options/Navigator/config/sNavig_4.cfg -domain SYS -replace
setvar -var 10 -value 0
getkey -id "ProductionMonitoring" -var 10 -strvar $ANSWER -errlabel CONTINUE
goto -strvar $ANSWER
#YES
config -filename  $BOOTPATH/Options/Navigator/config/sNavigMon_4.cfg -domain SYS -replace
#CONTINUE
config -filename  $BOOTPATH/Options/Navigator/config/pNavig_4.cfg -domain PROC -replace
goto -label END_LABEL

#SINGLE_TSK
config -filename  $BOOTPATH/Options/Navigator/config/sNavig_1.cfg -domain SYS -replace
setvar -var 10 -value 0
getkey -id "ProductionMonitoring" -var 10 -strvar $ANSWER -errlabel CONTINUE
goto -strvar $ANSWER
#YES
config -filename  $BOOTPATH/Options/Navigator/config/sNavigMon_1.cfg -domain SYS -replace
config -filename  $BOOTPATH/Options/Navigator/config/navigMon_mmc.cfg -domain MMC -replace -internal
#CONTINUE
config -filename  $BOOTPATH/Options/Navigator/config/pNavig_1.cfg -domain PROC -replace

#END_LABEL
echo -text "Navigator installation complete."
