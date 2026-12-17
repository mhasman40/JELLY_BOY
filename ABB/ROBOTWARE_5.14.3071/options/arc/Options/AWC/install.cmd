################################################################################
#
#  $Revision: 1.0 $
#
# MODIFICATIONS
#
# Revision 1.0 20050914 Initial revision
#
echo -text "Installing Awc Sensor..."
#
# Create cfg help directory
mkdir -path $HOME/Arc/ConfigTemplates/WeldGuide
copy -from $BOOTPATH/Options/AWC/Config/WG_IRC5.cfg -to $HOME/Arc/ConfigTemplates/WeldGuide/WG_IRC5.cfg
copy -from $BOOTPATH/Options/AWC/Config/WG_IRC5.plc -to $HOME/Arc/ConfigTemplates/WeldGuide/WG_IRC5.plc
#
# Register path for aw GUI
register -type option -description awc -path $BOOTPATH/Options/AWC

/* Register XML definitions */
register -type cfgrules -domain PROC -prepath $BOOTPATH/Options/AWC/rules/ -postpath awc_cfgrules.xml
register -type cfgtext -domain PROC -prepath $BOOTPATH/Options/AWC/language/ -postpath /awc_cfgtext.xml

/* Create the entries */
invoke -entry cfg_create_proc_types_from_xml_def -strarg "awc_cfgrules" -nomode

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
# Test if drivemodule key is present for ROB1
setvar -var 10 -value 0
#echo -text "--> Testing for Irb1"
getkey -id "Irb1" -var 10 -strvar $ANSWER -errlabel NO_DM1
#
echo -text "--> Installing AWC in T_ROB1 (MultiProcess)"
setvar -var 10 -value 0
#
echo -text "--> Testing for Multiple Serial Port Option..."
getkey -id "MSPMedia" -var 10 -strvar $ANSWER -errlabel NO_MSP
goto -strvar $ANSWER
#OPTMSP
echo -text "--> MSP Option Present..."
config -filename  $BOOTPATH/Options/AWC/Config/siAWC2_T_ROB1.cfg -domain SIO -replace
goto -label MSP_CONT
#NO_MSP
echo -text "--> MSP Option not Present..."
config -filename  $BOOTPATH/Options/AWC/Config/siAWC_T_ROB1.cfg -domain SIO -replace
#MSP_CONT
/* Load configuration */
config -filename  $BOOTPATH/Options/AWC/Config/sAWC_T_ROB1.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/AWC/Config/pAWC_T_ROB1.cfg -domain PROC -replace
copy -from $BOOTPATH/Options/AWC/Config/eWG_T_ROB1.cfg -to $HOME/Arc/ConfigTemplates/WeldGuide/eWG_T_ROB1.cfg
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
echo -text "--> Installing AWC in T_ROB2 (MultiProcess)"
#
setvar -var 10 -value 0
echo -text "--> Testing for Multiple Serial Port Option..."
getkey -id "MSPMedia" -var 10 -strvar $ANSWER -errlabel NO_MSP
goto -strvar $ANSWER
#OPTMSP
echo -text "--> MSP Option Present..."
/* Load configuration */
config -filename  $BOOTPATH/Options/AWC/Config/siAWC2_T_ROB1.cfg -domain SIO -replace
config -filename  $BOOTPATH/Options/AWC/Config/sAWC_T_ROB2.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/AWC/Config/pAWC_T_ROB2.cfg -domain PROC -replace
copy -from $BOOTPATH/Options/AWC/Config/eWG_T_ROB2.cfg -to $HOME/Arc/ConfigTemplates/WeldGuide/eWG_T_ROB2.cfg
goto -label MSP_CONT
#NO_MSP
echo -text "--> MSP Option not Present..."
#config -filename  $BOOTPATH/Options/AWC/Config/siAWC_T_ROB1.cfg -domain SIO -replace
echo -text "--> MSP & COM2 must be present to be able to install AWC in T_ROB2..."
#MSP_CONT
goto -label END_LABEL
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
# Test if drivemodule key is present for ROB1
setvar -var 10 -value 0
#echo -text "--> Testing for Irb1"
getkey -id "Irb1" -var 10 -strvar $ANSWER -errlabel NO_DM_S1
#
echo -text "--> Installing AWC in T_ROB1 (Single Process)"
setvar -var 10 -value 0
echo -text "--> Testing for Multiple Serial Port Option..."
getkey -id "MSPMedia" -var 10 -strvar $ANSWER -errlabel NO_MSP
goto -strvar $ANSWER
#OPTMSP
echo -text "--> MSP Option Present..."
config -filename  $BOOTPATH/Options/AWC/Config/siAWC2_T_ROB1.cfg -domain SIO -replace
goto -label MSP_CONT
#NO_MSP
echo -text "--> MSP Option not Present..."
config -filename  $BOOTPATH/Options/AWC/Config/siAWC_T_ROB1.cfg -domain SIO -replace
#MSP_CONT
/* Load configuration */
config -filename  $BOOTPATH/Options/AWC/Config/sAWC_T_ROB1.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/AWC/Config/pAWC_T_ROB1.cfg -domain PROC -replace
copy -from $BOOTPATH/Options/AWC/Config/eWG_T_ROB1.cfg -to $HOME/Arc/ConfigTemplates/WeldGuide/eWG_T_ROB1.cfg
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
echo -text "--> Installing AWC in T_ROB2 (Single Process)"
/* Load configuration */

# Changed 03/18/09 under direction from Tommy S.
# This loads COM2, should be COM1 for single process
#config -filename  $BOOTPATH/Options/AWC/Config/siAWC_T_ROB2.cfg -domain SIO -replace
# This file was added and changed to COM1
config -filename  $BOOTPATH/Options/AWC/Config/siAWC_T_ROB2_COM1.cfg -domain SIO -replace

config -filename  $BOOTPATH/Options/AWC/Config/sAWC_T_ROB2.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/AWC/Config/pAWC_T_ROB2.cfg -domain PROC -replace
copy -from $BOOTPATH/Options/AWC/Config/eWG_T_ROB2.cfg -to $HOME/Arc/ConfigTemplates/WeldGuide/eWG_T_ROB2.cfg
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
echo -text "--> Installing AWC in T_ROB1 (No MM)"
#
setvar -var 10 -value 0
echo -text "--> Testing for Multiple Serial Port Option..."
getkey -id "MSPMedia" -var 10 -strvar $ANSWER -errlabel NO_MSP
goto -strvar $ANSWER
#OPTMSP
echo -text "--> MSP Option Present..."
config -filename  $BOOTPATH/Options/AWC/Config/siAWC2_T_ROB1.cfg -domain SIO -replace
goto -label MSP_CONT
#NO_MSP
echo -text "--> MSP Option not Present..."
config -filename  $BOOTPATH/Options/AWC/Config/siAWC_T_ROB1.cfg -domain SIO -replace
#MSP_CONT
/* Load configuration */
config -filename  $BOOTPATH/Options/AWC/Config/sAWC_T_ROB1.cfg -domain SYS -replace -internal
config -filename  $BOOTPATH/Options/AWC/Config/pAWC_T_ROB1.cfg -domain PROC -replace
copy -from $BOOTPATH/Options/AWC/Config/eWG_T_ROB1.cfg -to $HOME/Arc/ConfigTemplates/WeldGuide/eWG_T_ROB1.cfg
#
#END_LABEL
echo -text "Awc Sensor installation complete."

