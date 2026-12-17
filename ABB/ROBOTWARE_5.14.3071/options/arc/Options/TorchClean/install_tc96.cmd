# Install.cmd script for TorchClean TC96 version
#
################################################################################
#
#  $Revision: 1.0 $
#
# MODIFICATIONS
#
# Revision 1.0	2004/08/18 Initial revision

echo -text "Installing ABB TC96 TorchServices..."

setvar -var 75 -value 0
setvar -var 80 -value 0
setvar -var 90 -value 0
setvar -var 95 -value 0

/* Register text files */
# Language file for textstrings
setstr -strvar $TMP_GAP -value $BOOTPATH
setstr -strvar $BOOTPATH -value "$TMP_GAP/Options/TorchClean"
include -path "$RELEASE/system/instlang.cmd"
setstr -strvar $BOOTPATH -value "$TMP_GAP"

getkey -id "TorchClean" -var 80 -strvar $ANSWER -errlabel SPRAY
#YES
/* Register XML definitions, create cfg instances */
register -type elogmes -domain_no 11 -min 1700 -max 1749 -prepath $BOOTPATH/Options/TorchClean/language/ -postpath /tc_elogtext.xml

register -type cfgrules -domain PROC -prepath $BOOTPATH/Options/TorchClean/rules/ -postpath tcmcA_cfgrules.xml
register -type cfgtext -domain PROC -prepath $BOOTPATH/Options/TorchClean/language/ -postpath /tcmcA_cfgtext.xml
invoke -entry cfg_create_proc_types_from_xml_def -strarg "tcmcA_cfgrules" -nomode
config -filename  $BOOTPATH/Options/TorchClean/config/tcmc_mmc.cfg -domain MMC -replace -internal
setvar -var 80 -value 10
#SPRAY
getkey -id "TorchSpray" -var 90 -strvar $ANSWER -errlabel CUT
#YES
register -type cfgrules -domain PROC -prepath $BOOTPATH/Options/TorchClean/rules/ -postpath tcspA_cfgrules.xml
register -type cfgtext -domain PROC -prepath $BOOTPATH/Options/TorchClean/language/ -postpath /tcspA_cfgtext.xml
invoke -entry cfg_create_proc_types_from_xml_def -strarg "tcspA_cfgrules" -nomode
config -filename  $BOOTPATH/Options/TorchClean/config/tcsp_mmc.cfg -domain MMC -replace -internal
setvar -var 90 -value 10
#CUT
getkey -id "WireCutter" -var 95 -strvar $ANSWER -errlabel CONFIG
#YES
register -type cfgrules -domain PROC -prepath $BOOTPATH/Options/TorchClean/rules/ -postpath tcwcA_cfgrules.xml
register -type cfgtext -domain PROC -prepath $BOOTPATH/Options/TorchClean/language/ -postpath /tcwcA_cfgtext.xml
invoke -entry cfg_create_proc_types_from_xml_def -strarg "tcwcA_cfgrules" -nomode
config -filename  $BOOTPATH/Options/TorchClean/config/tcwc_mmc.cfg -domain MMC -replace -internal
setvar -var 95 -value 10

#CONFIG
getkey -id "ProductionMonitoring" -var 10 -strvar $ANSWER -errlabel CONTINUE
goto -strvar $ANSWER
#YES
config -filename  $BOOTPATH/Options/TorchClean/config/tcMon_mmc.cfg -domain MMC -replace -internal
setvar -var 75 -value 10
#CONTINUE
/* Load configuraitions */
setvar -var 10 -value 0
getkey -id "ProcessType" -var 10 -strvar $ANSWER -errlabel SINGLE_TSK
goto -strvar $ANSWER
#MUPROC
setvar -var 10 -value 0
getkey -id "AwTask1" -var 10 -strvar $ANSWER -errlabel MROB2
goto -strvar $ANSWER
#MROB1
if -var 75 -value 10 -label PRMO
goto -label CONTINUE
#PRMO
config -filename  $BOOTPATH/Options/TorchClean/config/stcmon_1.cfg -domain SYS -replace -internal
#CONTINUE
if -var 80 -value 10 -label TSMC
goto -label TSSP_CHECK
#TSMC
config -filename  $BOOTPATH/Options/TorchClean/config/stcmcA_1.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcmcA_1.cfg -domain PROC -replace
#TSSP_CHECK
if -var 90 -value 10 -label TSSP
goto -label TSWC_CHECK
#TSSP
config -filename  $BOOTPATH/Options/TorchClean/config/stcspA_1.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcspA_1.cfg -domain PROC -replace
#TSWC_CHECK
if -var 95 -value 10 -label TSWC
goto -label MROB2
#TSWC
config -filename  $BOOTPATH/Options/TorchClean/config/stcwcA_1.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcwcA_1.cfg -domain PROC -replace
#MROB2
setvar -var 10 -value 0
getkey -id "AwTask2" -var 10 -strvar $ANSWER -errlabel MROB3
goto -strvar $ANSWER
#YES
if -var 75 -value 10 -label PRMO
goto -label CONTINUE
#PRMO
config -filename  $BOOTPATH/Options/TorchClean/config/stcmon_2.cfg -domain SYS -replace -internal
#CONTINUE
if -var 80 -value 10 -label TSMC
goto -label TSSP_CHECK
#TSMC
config -filename  $BOOTPATH/Options/TorchClean/config/stcmcA_2.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcmcA_2.cfg -domain PROC -replace
#TSSP_CHECK
if -var 90 -value 10 -label TSSP
goto -label TSWC_CHECK
#TSSP
config -filename  $BOOTPATH/Options/TorchClean/config/stcspA_2.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcspA_2.cfg -domain PROC -replace
#TSWC_CHECK
if -var 95 -value 10 -label TSWC
goto -label MROB3
#TSWC
config -filename  $BOOTPATH/Options/TorchClean/config/stcwcA_2.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcwcA_2.cfg -domain PROC -replace
#MROB3
setvar -var 10 -value 0
getkey -id "AwTask3" -var 10 -strvar $ANSWER -errlabel MROB4
goto -strvar $ANSWER
#YES
if -var 75 -value 10 -label PRMO
goto -label CONTINUE
#PRMO
config -filename  $BOOTPATH/Options/TorchClean/config/stcmon_3.cfg -domain SYS -replace -internal
#CONTINUE
if -var 80 -value 10 -label TSMC
goto -label TSSP_CHECK
#TSMC
config -filename  $BOOTPATH/Options/TorchClean/config/stcmcA_3.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcmcA_3.cfg -domain PROC -replace
#TSSP_CHECK
if -var 90 -value 10 -label TSSP
goto -label TSWC_CHECK
#TSSP
config -filename  $BOOTPATH/Options/TorchClean/config/stcspA_3.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcspA_3.cfg -domain PROC -replace
#TSWC_CHECK
if -var 95 -value 10 -label TSWC
goto -label MROB4
#TSWC
config -filename  $BOOTPATH/Options/TorchClean/config/stcwcA_3.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcwcA_3.cfg -domain PROC -replace
#MROB4
setvar -var 10 -value 0
getkey -id "AwTask4" -var 10 -strvar $ANSWER -errlabel END_LABEL
goto -strvar $ANSWER
#YES
if -var 75 -value 10 -label PRMO
goto -label CONTINUE
#PRMO
config -filename  $BOOTPATH/Options/TorchClean/config/stcmon_4.cfg -domain SYS -replace -internal
#CONTINUE
if -var 80 -value 10 -label TSMC
goto -label TSSP_CHECK
#TSMC
config -filename  $BOOTPATH/Options/TorchClean/config/stcmcA_4.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcmcA_4.cfg -domain PROC -replace
#TSSP_CHECK
if -var 90 -value 10 -label TSSP
goto -label TSWC_CHECK
#TSSP
config -filename  $BOOTPATH/Options/TorchClean/config/stcspA_4.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcspA_4.cfg -domain PROC -replace
#TSWC_CHECK
if -var 95 -value 10 -label TSWC
goto -label END_LABEL
#TSWC
config -filename  $BOOTPATH/Options/TorchClean/config/stcwcA_4.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcwcA_4.cfg -domain PROC -replace
goto -label END_LABEL

#SIPROC
setvar -var 10 -value 0
getkey -id "TaskS1" -var 10 -strvar $ANSWER -errlabel SROB2
goto -strvar $ANSWER
#SROB1
if -var 75 -value 10 -label PRMO
goto -label CONTINUE
#PRMO
config -filename  $BOOTPATH/Options/TorchClean/config/stcmon_1.cfg -domain SYS -replace -internal
#CONTINUE
if -var 80 -value 10 -label TSMC
goto -label TSSP_CHECK
#TSMC
config -filename  $BOOTPATH/Options/TorchClean/config/stcmcA_1.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcmcA_1.cfg -domain PROC -replace
#TSSP_CHECK
if -var 90 -value 10 -label TSSP
goto -label TSWC_CHECK
#TSSP
config -filename  $BOOTPATH/Options/TorchClean/config/stcspA_1.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcspA_1.cfg -domain PROC -replace
#TSWC_CHECK
if -var 95 -value 10 -label TSWC
goto -label SROB2
#TSWC
config -filename  $BOOTPATH/Options/TorchClean/config/stcwcA_1.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcwcA_1.cfg -domain PROC -replace
#SROB2
setvar -var 10 -value 0
getkey -id "TaskS2" -var 10 -strvar $ANSWER -errlabel SROB3
goto -strvar $ANSWER
#YES
if -var 75 -value 10 -label PRMO
goto -label CONTINUE
#PRMO
config -filename  $BOOTPATH/Options/TorchClean/config/stcmon_2.cfg -domain SYS -replace -internal
#CONTINUE
if -var 80 -value 10 -label TSMC
goto -label TSSP_CHECK
#TSMC
config -filename  $BOOTPATH/Options/TorchClean/config/stcmcA_2.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcmcA_2.cfg -domain PROC -replace
#TSSP_CHECK
if -var 90 -value 10 -label TSSP
goto -label TSWC_CHECK
#TSSP
config -filename  $BOOTPATH/Options/TorchClean/config/stcspA_2.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcspA_2.cfg -domain PROC -replace
#TSWC_CHECK
if -var 95 -value 10 -label TSWC
goto -label SROB3
#TSWC
config -filename  $BOOTPATH/Options/TorchClean/config/stcwcA_2.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcwcA_2.cfg -domain PROC -replace
#SROB3
setvar -var 10 -value 0
getkey -id "TaskS3" -var 10 -strvar $ANSWER -errlabel SROB4
goto -strvar $ANSWER
#YES
if -var 75 -value 10 -label PRMO
goto -label CONTINUE
#PRMO
config -filename  $BOOTPATH/Options/TorchClean/config/stcmon_3.cfg -domain SYS -replace -internal
#CONTINUE
if -var 80 -value 10 -label TSMC
goto -label TSSP_CHECK
#TSMC
config -filename  $BOOTPATH/Options/TorchClean/config/stcmcA_3.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcmcA_3.cfg -domain PROC -replace
#TSSP_CHECK
if -var 90 -value 10 -label TSSP
goto -label TSWC_CHECK
#TSSP
config -filename  $BOOTPATH/Options/TorchClean/config/stcspA_3.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcspA_3.cfg -domain PROC -replace
#TSWC_CHECK
if -var 95 -value 10 -label TSWC
goto -label SROB4
#TSWC
config -filename  $BOOTPATH/Options/TorchClean/config/stcwcA_3.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcwcA_3.cfg -domain PROC -replace
#SROB4
setvar -var 10 -value 0
getkey -id "TaskS4" -var 10 -strvar $ANSWER -errlabel END_LABEL
goto -strvar $ANSWER
#YES
if -var 75 -value 10 -label PRMO
goto -label CONTINUE
#PRMO
config -filename  $BOOTPATH/Options/TorchClean/config/stcmon_4.cfg -domain SYS -replace -internal
#CONTINUE
if -var 80 -value 10 -label TSMC
goto -label TSSP_CHECK
#TSMC
config -filename  $BOOTPATH/Options/TorchClean/config/stcmcA_4.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcmcA_4.cfg -domain PROC -replace
#TSSP_CHECK
if -var 90 -value 10 -label TSSP
goto -label TSWC_CHECK
#TSSP
config -filename  $BOOTPATH/Options/TorchClean/config/stcspA_4.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcspA_4.cfg -domain PROC -replace
#TSWC_CHECK
if -var 95 -value 10 -label TSWC
goto -label END_LABEL
#TSWC
config -filename  $BOOTPATH/Options/TorchClean/config/stcwcA_4.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcwcA_4.cfg -domain PROC -replace
goto -label END_LABEL


#SINGLE_TSK
if -var 75 -value 10 -label PRMO
goto -label CONTINUE
#PRMO
config -filename  $BOOTPATH/Options/TorchClean/config/stcmon_1.cfg -domain SYS -replace -internal
#CONTINUE
if -var 80 -value 10 -label TSMC
goto -label TSSP_CHECK
#TSMC
config -filename  $BOOTPATH/Options/TorchClean/config/stcmcA_1.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcmcA_1.cfg -domain PROC -replace
#TSSP_CHECK
if -var 90 -value 10 -label TSSP
goto -label TSWC_CHECK
#TSSP
config -filename  $BOOTPATH/Options/TorchClean/config/stcspA_1.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcspA_1.cfg -domain PROC -replace
#TSWC_CHECK
if -var 95 -value 10 -label TSWC
goto -label END_LABEL
#TSWC
config -filename  $BOOTPATH/Options/TorchClean/config/stcwcA_1.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/TorchClean/config/ptcwcA_1.cfg -domain PROC -replace

#END_LABEL
echo -text "ABB TC96 TorchServices installation complete."

