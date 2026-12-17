# Install.cmd script for Production Monitoring
#
################################################################################
#
#  $Revision: 1.0 $
#
# MODIFICATIONS
#
# Revision 1.0	2004/08/18 Initial revision

echo -text "Installing Production Monitoring..."

register -type elogmes -domain_no 11 -min 1600 -max 1699 -prepath $BOOTPATH/Options/ProdMon/language/ -postpath /pm_elogtext.xml

# Language file for textstrings
setstr -strvar $TMP_ARC -value $BOOTPATH
setstr -strvar $BOOTPATH -value "$TMP_ARC/Options/ProdMon"
include -path "$RELEASE/system/instlang.cmd"
setstr -strvar $BOOTPATH -value "$TMP_ARC"

register -type cfgrules -domain PROC -prepath $BOOTPATH/Options/ProdMon/rules/ -postpath pm_cfgrules.xml
register -type cfgtext -domain PROC -prepath $BOOTPATH/Options/ProdMon/language/ -postpath /pm_cfgtext.xml
invoke -entry cfg_create_proc_types_from_xml_def -strarg "pm_cfgrules" -nomode

echo -text "--> Loading shared components"
config -filename $BOOTPATH/Options/ProdMon/Config/procPM.cfg -domain PROC -replace 

#
#config -filename $BOOTPATH/Options/ProdMon/Config/sMecComm_shared.cfg -domain SYS -replace -internal
#config -filename $BOOTPATH/Options/ProdMon/Config/cMecComm.cfg -domain MMC -replace -internal

# Need to load WebWare protocol data if GAP has not already loaded it.
setvar -var 10 -value 0
getkey -id "GapDesc" -var 10 -strvar $ANSWER -errlabel NOGAP
echo -text "--> Production Manager is loaded."
echo -text "--> Installing Production Manager rules..."
register -type cfgrules -domain PROC -prepath $BOOTPATH/Options/ProdMon/rules/ -postpath gappm_cfgrules.xml
register -type cfgtext -domain PROC -prepath $BOOTPATH/Options/ProdMon/language/ -postpath /gappm_cfgtext.xml
invoke -entry cfg_create_proc_types_from_xml_def -strarg "gappm_cfgrules" -nomode
echo -text "--> Production Manager rules installed."
config -filename $BOOTPATH/Options/ProdMon/Config/procPM_GAP.cfg -domain PROC -replace 
goto -label NEXT
#NOGAP
echo -text "--> Production Manager is not loaded."
echo -text "--> Loading WebWare communication data to compensate."
config -filename $BOOTPATH/Options/ProdMon/Config/sPM_BaseData.cfg -domain SYS -replace -internal
#NEXT

config -filename $BOOTPATH/Options/ProdMon/Config/sPM_BaseShrd.cfg -domain SYS -replace -internal


#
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
#echo -text "--> Loading components for task 1"
#config -filename $BOOTPATH/Options/ProdMon/Config/sMecComm_1.cfg -domain SYS -replace -internal

#NOROB1
setvar -var 10 -value 0
getkey -id "AwTask2" -var 10 -strvar $ANSWER -errlabel NOROB2
goto -strvar $ANSWER
#YES
#echo -text "--> Loading components for task 2"
#config -filename $BOOTPATH/Options/ProdMon/Config/sMecComm_2.cfg -domain SYS -replace -internal

#NOROB2
setvar -var 10 -value 0
getkey -id "AwTask3" -var 10 -strvar $ANSWER -errlabel NOROB3
goto -strvar $ANSWER
#YES
#echo -text "--> Loading components for task 3"
#config -filename $BOOTPATH/Options/ProdMon/Config/sMecComm_3.cfg -domain SYS -replace -internal

#NOROB3
setvar -var 10 -value 0
getkey -id "AwTask4" -var 10 -strvar $ANSWER -errlabel ENDPM
goto -strvar $ANSWER
#YES
#echo -text "--> Loading components for task 4"
#config -filename $BOOTPATH/Options/ProdMon/Config/sMecComm_4.cfg -domain SYS -replace -internal

goto -label ENDPM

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
#echo -text "--> Loading components for task 1"
#config -filename $BOOTPATH/Options/ProdMon/Config/sMecComm_1.cfg -domain SYS -replace -internal
goto -label ENDPM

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
#echo -text "--> Loading components for task 2"
#config -filename $BOOTPATH/Options/ProdMon/Config/sMecComm_2.cfg -domain SYS -replace -internal
goto -label ENDPM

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
#echo -text "--> Loading components for task 3"
#config -filename $BOOTPATH/Options/ProdMon/Config/sMecComm_3.cfg -domain SYS -replace -internal
goto -label ENDPM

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
#echo -text "--> Loading components for task 4"
#config -filename $BOOTPATH/Options/ProdMon/Config/sMecComm_4.cfg -domain SYS -replace -internal
goto -label ENDPM

#NO_SROB4
#echo -text "--> No DM for ROB4, not awBase in this task..."
goto -label ENDPM

######################################
####### Single Arc ###################
######################################
#
#SINGLE_ARC
#echo -text "--> Loading components for task 1"
#config -filename $BOOTPATH/Options/ProdMon/Config/sMecComm_1.cfg -domain SYS -replace -internal

#ENDPM

echo -text "Production Monitoring installation complete."
#END_LABEL

