echo -text "Installing Weld Data Monitoring..."
#
# Register path for aw GUI
register -type option -description wdm_gui -path $BOOTPATH/Options/WDM

# Language file for textstrings
setstr -strvar $TMP_GAP -value $BOOTPATH
setstr -strvar $BOOTPATH -value "$TMP_GAP/Options/WDM"
include -path "$RELEASE/system/instlang.cmd"
setstr -strvar $BOOTPATH -value "$TMP_GAP"
#
register -type elogmes -domain_no 11 -min 2500 -max 2599 -prepath $BOOTPATH/Options/WDM/language/ -postpath /wdm_elogtext.xml
#
register -type cfgrules -domain PROC -prepath $BOOTPATH/Options/WDM/rules/ -postpath wdm_cfgrules.xml
register -type cfgtext -domain PROC -prepath $BOOTPATH/Options/WDM/language/ -postpath /wdm_cfgtext.xml
invoke -entry cfg_create_proc_types_from_xml_def -strarg "wdm_cfgrules" -nomode
echo -text "WDM text loaded"

# added 2007-05-04 for SPR1029589.  Reintroduces 5.08 sampling mechanism.
config -filename $BOOTPATH/Options/WDM/config/eio_WDM_dwell.cfg -domain EIO -replace -internal 

copy -from $BOOTPATH/Options/WDM/code/WDM_Shared.sys -to ../INTERNAL/WDM_Shared.sys 
copy -from $BOOTPATH/Options/WDM/code/WDM_Back.sys -to ../INTERNAL/WDM_Back.sys 
copy -from $BOOTPATH/Options/WDM/code/WDM_Fore.sys -to ../INTERNAL/WDM_Fore.sys 
copy -from $BOOTPATH/Options/WDM/code/WDM_Trig.sys -to ../INTERNAL/WDM_Trig.sys 

config -filename $BOOTPATH/Options/WDM/config/sys_WDM_shared.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/WDM/config/mmc_WDM.cfg -domain MMC -replace -internal


echo -text "--> Checking MM option..."
setvar -var 10 -value 0
getkey -id "ProcessType" -var 10 -strvar $ANSWER -errlabel SINGLE_ARC
goto -strvar $ANSWER

######################################
####### Multi Process section ########
######################################
#MUPROC
echo -text "--> MultiProcess selected"


setvar -var 10 -value 0
getkey -id "AwTask1" -var 10 -strvar $ANSWER -errlabel NOROB1
goto -strvar $ANSWER
#MROB1
echo -text "--> Loading components for task 1"
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Back_1.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Fore_1.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Dwell_1.cfg -domain SYS -replace -internal

#NOROB1
setvar -var 10 -value 0
getkey -id "AwTask2" -var 10 -strvar $ANSWER -errlabel NOROB2
goto -strvar $ANSWER
#YES
echo -text "--> Loading components for task 2"
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Fore_2.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Back_2.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Dwell_2.cfg -domain SYS -replace -internal

#NOROB2
setvar -var 10 -value 0
getkey -id "AwTask3" -var 10 -strvar $ANSWER -errlabel NOROB3
goto -strvar $ANSWER
#YES
echo -text "--> Loading components for task 3"
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Fore_3.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Back_3.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Dwell_3.cfg -domain SYS -replace -internal

#NOROB3
setvar -var 10 -value 0
getkey -id "AwTask4" -var 10 -strvar $ANSWER -errlabel ENDWDM
goto -strvar $ANSWER
#YES
echo -text "--> Loading components for task 4"
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Fore_4.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Back_4.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Dwell_4.cfg -domain SYS -replace -internal

goto -label ENDWDM

######################################
####### Single Process section #######
######################################
#SIPROC
echo -text "--> SingleProcess selected"

setvar -var 10 -value 0
getkey -id "TaskS1" -var 10 -strvar $ANSWER -errlabel NO_SROB1
goto -strvar $ANSWER

#SROB1
# Test if drivemodule key is present for ROB1
setvar -var 10 -value 0
#echo -text "--> Testing for Irb1"
getkey -id "Irb1" -var 10 -strvar $ANSWER -errlabel NO_SROB1
echo -text "--> Loading components for task 1"
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Fore_1.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Back_1.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Dwell_1.cfg -domain SYS -replace -internal

goto -label ENDWDM

#NO_SROB1
#echo -text "--> No DM for ROB1, not awBase in this task..."
goto -label SROB2

#SROB2
setvar -var 10 -value 0
getkey -id "TaskS2" -var 10 -strvar $ANSWER -errlabel NO_SROB2
goto -strvar $ANSWER
#YES
# Test if drivemodule key is present for ROB2
setvar -var 10 -value 0
#echo -text "--> Testing for Irb2"
getkey -id "Irb2" -var 10 -strvar $ANSWER -errlabel NO_SROB2
echo -text "--> Loading components for task 2"
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Fore_2.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Back_2.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Dwell_2.cfg -domain SYS -replace -internal

goto -label ENDWDM

#NO_SROB2
#echo -text "--> No DM for ROB2, not awBase in this task..."
goto -label SROB3

#SROB3
setvar -var 10 -value 0
getkey -id "TaskS3" -var 10 -strvar $ANSWER -errlabel NO_SROB3
goto -strvar $ANSWER
#YES
# Test if drivemodule key is present for ROB3
setvar -var 10 -value 0
#echo -text "--> Testing for Irb3"
getkey -id "Irb3" -var 10 -strvar $ANSWER -errlabel NO_SROB3
echo -text "--> Loading components for task 3"
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Fore_3.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Back_3.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Dwell_3.cfg -domain SYS -replace -internal

goto -label ENDWDM

#NO_SROB3
#echo -text "--> No DM for ROB3, not awBase in this task..."
goto -label SROB4

#SROB4
setvar -var 10 -value 0
getkey -id "TaskS4" -var 10 -strvar $ANSWER -errlabel NO_SROB4
goto -strvar $ANSWER
#YES
# Test if drivemodule key is present for ROB4
setvar -var 10 -value 0
#echo -text "--> Testing for Irb4"
getkey -id "Irb4" -var 10 -strvar $ANSWER -errlabel NO_SROB4
echo -text "--> Loading components for task 4"
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Fore_4.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Back_4.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Dwell_4.cfg -domain SYS -replace -internal

goto -label ENDWDM

#NO_SROB4
#echo -text "--> No DM for ROB4, not awBase in this task..."
goto -label ENDWDM

######################################
####### Single Arc ###################
######################################
#
#SINGLE_ARC
echo -text "--> Loading components for task 1"
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Fore_1.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Back_1.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/Options/WDM/config/sys_WDM_Dwell_1.cfg -domain SYS -replace -internal

#ENDWDM

include -path $BOOTPATH/Options/WDM/PWS/install.cmd

echo -text "WDM installation complete."
#END_LABEL
