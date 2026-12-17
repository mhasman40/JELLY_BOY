################################################################################
#
#  $Revision: 1.0 $
#
# MODIFICATIONS
#
# Revision 1.0 20050914 Initial revision
#
echo -text "--> Checking MM option..."
setvar -var 10 -value 0
getkey -id "ProcessType" -var 10 -strvar $ANSWER -errlabel SINGLE_ARC
goto -strvar $ANSWER
#MUPROC
echo -text "--> MultiProcess selected"
setvar -var 10 -value 0
getkey -id "AwTask1" -var 10 -strvar $ANSWER -errlabel NO_MROB1
goto -strvar $ANSWER
#SIPROC
echo -text "--> SingleProcess selected"
setvar -var 10 -value 0
getkey -id "TaskS1" -var 10 -strvar $ANSWER -errlabel NO_SROB1
goto -strvar $ANSWER
######################################
####### Multi Process section ########
######################################
#
#MROB1
config -filename  $BOOTPATH/Options/AWC/MultiPass/Config/sMP_ALL.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/AWC/MultiPass/Config/mMP_Basic.cfg -domain MMC -replace -internal
config -filename  $BOOTPATH/Options/AWC/MultiPass/Config/mMP_ALL.cfg -domain MMC -replace -internal
# Test if drivemodule key is present for ROB1
setvar -var 10 -value 0
#echo -text "--> Testing for Irb1"
getkey -id "Irb1" -var 10 -strvar $ANSWER -errlabel NO_DM1
#
echo -text "--> Installing AWC MultiPass in T_ROB1...(MultiProcess)"
config -filename  $BOOTPATH/Options/AWC/MultiPass/Config/sMP_T_ROB1.cfg -domain SYS -replace -internal
echo -text "--> AWC MultiPass installed in T_ROB1..."
#
goto -label MROB2
#NO_MROB1
# Test if drivemodule key is present for ROB1
setvar -var 10 -value 0
#echo -text "--> Testing for Irb1"
getkey -id "Irb1" -var 10 -strvar $ANSWER -errlabel NO_DM1
goto -label MROB2
#NO_DM1
goto -label MROB2

#MROB2
setvar -var 10 -value 0
getkey -id "AwTask2" -var 10 -strvar $ANSWER -errlabel NO
goto -strvar $ANSWER
#YES
# Test if drivemodule key is present for ROB2
setvar -var 10 -value 0
#echo -text "--> Testing for Irb2"
getkey -id "Irb2" -var 10 -strvar $ANSWER -errlabel NO_DM2
#
setvar -var 10 -value 0
echo -text "--> Testing for Multiple Serial Port Option..."
getkey -id "MSPMedia" -var 10 -strvar $ANSWER -errlabel NO_MSP
goto -strvar $ANSWER
#OPTMSP
#
echo -text "--> Installing AWC MultiPass in T_ROB2...(MultiProcess)"
config -filename  $BOOTPATH/Options/AWC/MultiPass/Config/sMP_T_ROB2.cfg -domain SYS -replace -internal
echo -text "--> AWC MultiPass installed in T_ROB2..."
goto -label END_LABEL
#NO_MSP
#NO
# Test if drivemodule key is present for ROB2
setvar -var 10 -value 0
#echo -text "--> Testing for Irb2"
getkey -id "Irb2" -var 10 -strvar $ANSWER -errlabel NO_DM2
goto -label END_LABEL
#NO_DM2
goto -label END_LABEL
#
######################################
####### Single Process section #######
######################################
#
#SROB1
config -filename  $BOOTPATH/Options/AWC/MultiPass/Config/sMP_ALL.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/AWC/MultiPass/Config/mMP_Basic.cfg -domain MMC -replace -internal
config -filename  $BOOTPATH/Options/AWC/MultiPass/Config/mMP_ALL.cfg -domain MMC -replace -internal
# Test if drivemodule key is present for ROB1
setvar -var 10 -value 0
#echo -text "--> Testing for Irb1"
getkey -id "Irb1" -var 10 -strvar $ANSWER -errlabel NO_DM_S1
#
echo -text "--> Installing AWC MultiPass in T_ROB1...(SingleProcess)"
config -filename  $BOOTPATH/Options/AWC/MultiPass/Config/sMP_T_ROB1.cfg -domain SYS -replace -internal
echo -text "--> AWC MultiPass installed in T_ROB1..."
#
goto -label SROB2
#NO_SROB1
# Test if drivemodule key is present for ROB1
setvar -var 10 -value 0
#echo -text "--> Testing for Irb1"
getkey -id "Irb1" -var 10 -strvar $ANSWER -errlabel NO_DM_S1
goto -label SROB2
#NO_DM_S1
goto -label SROB2

#SROB2
setvar -var 10 -value 0
getkey -id "TaskS2" -var 10 -strvar $ANSWER -errlabel NO
goto -strvar $ANSWER
#YES
# Test if drivemodule key is present for ROB2
setvar -var 10 -value 0
#echo -text "--> Testing for Irb2"
getkey -id "Irb2" -var 10 -strvar $ANSWER -errlabel NO_DM_S2
#
echo -text "--> Installing AWC MultiPass in T_ROB2...(SingleProcess)"

# Changed 03/18/09 under direction from Tommy S.
# These two entries were added for single process, when robot 2 is the only welding robot
config -filename  $BOOTPATH/Options/AWC/MultiPass/Config/sMP_ALL.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/AWC/MultiPass/Config/mMP_Basic.cfg -domain MMC -replace -internal
config -filename  $BOOTPATH/Options/AWC/MultiPass/Config/mMP_ALL.cfg -domain MMC -replace -internal

config -filename  $BOOTPATH/Options/AWC/MultiPass/Config/sMP_T_ROB2.cfg -domain SYS -replace -internal
echo -text "--> AWC MultiPass installed in T_ROB2..."
#
goto -label END_LABEL
#NO
# Test if drivemodule key is present for ROB2
setvar -var 10 -value 0
#echo -text "--> Testing for Irb2"
getkey -id "Irb2" -var 10 -strvar $ANSWER -errlabel NO_DM_S2
goto -label END_LABEL
#NO_DM_S2
goto -label END_LABEL
#
######################################
####### Single Arc section #######
######################################
#
#SINGLE_ARC
config -filename  $BOOTPATH/Options/AWC/MultiPass/Config/sMP_ALL.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/AWC/MultiPass/Config/mMP_Basic.cfg -domain MMC -replace -internal
config -filename  $BOOTPATH/Options/AWC/MultiPass/Config/mMP_ALL.cfg -domain MMC -replace -internal
echo -text "--> Installing AWC MultiPass T_ROB1 (No MM)"
#
echo -text "--> Installing AWC MultiPass..."
config -filename  $BOOTPATH/Options/AWC/MultiPass/Config/sMP_T_ROB1.cfg -domain SYS -replace -internal
echo -text "--> AWC MultiPass installed..."
#
goto -label END_LABEL
#AWC_AND_MULTIPASS
echo -text ""
include -path $BOOTPATH/Options/AWC/install.cmd
#END_LABEL
echo -text "Awc MultiPass installation complete."
