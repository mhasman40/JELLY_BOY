# Install.cmd script for FroniusTPS4K5K Welder Power Source
#
################################################################################
#
#  $Revision: 1.0 $
#
# MODIFICATIONS
#
# Revision 1.0	2004/08/18 Initial revision
# 051029 TS removed loding config for second ant third weld system
#

echo -text "Installing FroniusTPS4K5K Power Source..."

/* Register text files */
# Language file for textstrings
setstr -strvar $TMP_FRON -value $BOOTPATH
setstr -strvar $BOOTPATH -value "$TMP_FRON/WeldEquip/PWS/FroniusTPS4K5K"
include -path "$RELEASE/system/instlang.cmd"
setstr -strvar $BOOTPATH -value "$TMP_FRON"

# Create cfg help directory
mkdir -path $HOME/Arc/ConfigTemplates/FroniusTPS4K5K
copy -from $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/ReadMe.txt -to $HOME/Arc/ConfigTemplates/FroniusTPS4K5K/ReadMe.txt

/* Register XML definitions */
register -type cfgrules -domain PROC -prepath $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/rules/ -postpath fron_eq_cfgrules.xml
register -type cfgtext -domain PROC -prepath $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/language/ -postpath /fron_eq_cfgtext.xml

/* Create the entries */
invoke -entry cfg_create_proc_types_from_xml_def -strarg "fron_eq_cfgrules" -nomode

config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/eARC_EIO_UNIT.cfg -domain EIO -replace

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
echo -text "--> Installing Fronius5000MW Equipment Class in T_ROB1 (MultiProcess)"
/* Load configuration */
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/eARC1_EQUIP_T_ROB1.cfg -domain EIO -replace
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/pIntEQ_T_ROB1.cfg -domain PROC -replace
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/pARC1_EQUIP_T_ROB1.cfg -domain PROC -replace
copy -from $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/SetWF_to_IPM_ROB1.cfg -to $HOME/Arc/ConfigTemplates/FroniusTPS4K5K/SetWF_to_IPM_ROB1.cfg
copy -from $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/SetWF_to_MPM_ROB1.cfg -to $HOME/Arc/ConfigTemplates/FroniusTPS4K5K/SetWF_to_MPM_ROB1.cfg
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
echo -text "--> Installing FroniusTPS4K5K Equipment Class in T_ROB2 (MultiProcess)"
/* Load configuration */
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/eARC1_EQUIP_T_ROB2.cfg -domain EIO -replace
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/pIntEQ_T_ROB2.cfg -domain PROC -replace
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/pARC1_EQUIP_T_ROB2.cfg -domain PROC -replace
copy -from $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/SetWF_to_IPM_ROB2.cfg -to $HOME/Arc/ConfigTemplates/FroniusTPS4K5K/SetWF_to_IPM_ROB2.cfg
copy -from $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/SetWF_to_MPM_ROB2.cfg -to $HOME/Arc/ConfigTemplates/FroniusTPS4K5K/SetWF_to_MPM_ROB2.cfg
goto -label MROB3
#NO
# Test if drivemodule key is present for ROB2
setvar -var 10 -value 0
#echo -text "--> Testing for Irb2"
getkey -id "Irb2" -var 10 -strvar $ANSWER -errlabel NO_DM2
goto -label MROB3
#NO_DM2
goto -label MROB3

#MROB3
setvar -var 10 -value 0
getkey -id "AwTask3" -var 10 -strvar $ANSWER -errlabel NO
goto -strvar $ANSWER
#YES
# Test if drivemodule key is present for ROB3
setvar -var 10 -value 0
#echo -text "--> Testing for Irb3"
getkey -id "Irb3" -var 10 -strvar $ANSWER -errlabel NO_DM3
#
echo -text "--> Installing FroniusTPS4K5K Equipment Class in T_ROB3 (MultiProcess)"
/* Load configuration */
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/eARC1_EQUIP_T_ROB3.cfg -domain EIO -replace
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/pIntEQ_T_ROB3.cfg -domain PROC -replace
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/pARC1_EQUIP_T_ROB3.cfg -domain PROC -replace
copy -from $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/SetWF_to_IPM_ROB3.cfg -to $HOME/Arc/ConfigTemplates/FroniusTPS4K5K/SetWF_to_IPM_ROB3.cfg
copy -from $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/SetWF_to_MPM_ROB3.cfg -to $HOME/Arc/ConfigTemplates/FroniusTPS4K5K/SetWF_to_MPM_ROB3.cfg
goto -label MROB4
#NO
# Test if drivemodule key is present for ROB3
setvar -var 10 -value 0
#echo -text "--> Testing for Irb3"
getkey -id "Irb3" -var 10 -strvar $ANSWER -errlabel NO_DM3
goto -label MROB4
#NO_DM3
goto -label MROB4

#MROB4
setvar -var 10 -value 0
getkey -id "AwTask4" -var 10 -strvar $ANSWER -errlabel NO
goto -strvar $ANSWER
#YES
# Test if drivemodule key is present for ROB4
setvar -var 10 -value 0
#echo -text "--> Testing for Irb4"
getkey -id "Irb4" -var 10 -strvar $ANSWER -errlabel NO_DM4
#
echo -text "--> Installing FroniusTPS4K5K Equipment Class in T_ROB4 (MultiProcess)"
/* Load configuration */
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/eARC1_EQUIP_T_ROB4.cfg -domain EIO -replace
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/pIntEQ_T_ROB4.cfg -domain PROC -replace
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/pARC1_EQUIP_T_ROB4.cfg -domain PROC -replace
copy -from $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/SetWF_to_IPM_ROB4.cfg -to $HOME/Arc/ConfigTemplates/FroniusTPS4K5K/SetWF_to_IPM_ROB4.cfg
copy -from $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/SetWF_to_MPM_ROB4.cfg -to $HOME/Arc/ConfigTemplates/FroniusTPS4K5K/SetWF_to_MPM_ROB4.cfg
goto -label END_LABEL
#NO
# Test if drivemodule key is present for ROB4
setvar -var 10 -value 0
#echo -text "--> Testing for Irb4"
getkey -id "Irb4" -var 10 -strvar $ANSWER -errlabel NO_DM4
goto -label END_LABEL
#NO_DM4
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
echo -text "--> Installing FroniusTPS4K5K Equipment Class in T_ROB1 (Single Process)"
/* Load configuration */
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/eARC1_EQUIP_T_ROB1.cfg -domain EIO -replace
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/pIntEQ_T_ROB1.cfg -domain PROC -replace
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/pARC1_EQUIP_T_ROB1.cfg -domain PROC -replace
copy -from $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/SetWF_to_IPM_ROB1.cfg -to $HOME/Arc/ConfigTemplates/FroniusTPS4K5K/SetWF_to_IPM_ROB1.cfg
copy -from $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/SetWF_to_MPM_ROB1.cfg -to $HOME/Arc/ConfigTemplates/FroniusTPS4K5K/SetWF_to_MPM_ROB1.cfg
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
echo -text "--> Installing FroniusTPS4K5K Equipment Class in T_ROB2 (Single Process)"
/* Load configuration */
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/eARC1_EQUIP_T_ROB2.cfg -domain EIO -replace
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/pIntEQ_T_ROB2.cfg -domain PROC -replace
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/pARC1_EQUIP_T_ROB2.cfg -domain PROC -replace
copy -from $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/SetWF_to_IPM_ROB2.cfg -to $HOME/Arc/ConfigTemplates/FroniusTPS4K5K/SetWF_to_IPM_ROB2.cfg
copy -from $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/SetWF_to_MPM_ROB2.cfg -to $HOME/Arc/ConfigTemplates/FroniusTPS4K5K/SetWF_to_MPM_ROB2.cfg
goto -label SROB3
#NO
# Test if drivemodule key is present for ROB2
setvar -var 10 -value 0
#echo -text "--> Testing for Irb2"
getkey -id "Irb2" -var 10 -strvar $ANSWER -errlabel NO_DM_S2
goto -label SROB3
#NO_DM_S2
goto -label SROB3

#SROB3
setvar -var 10 -value 0
getkey -id "TaskS3" -var 10 -strvar $ANSWER -errlabel NO
goto -strvar $ANSWER
#YES
# Test if drivemodule key is present for ROB3
setvar -var 10 -value 0
#echo -text "--> Testing for Irb3"
getkey -id "Irb3" -var 10 -strvar $ANSWER -errlabel NO_DM_S3
#
echo -text "--> Installing FroniusTPS4K5K Equipment Class in T_ROB3 (Single Process)"
/* Load configuration */
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/eARC1_EQUIP_T_ROB3.cfg -domain EIO -replace
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/pIntEQ_T_ROB3.cfg -domain PROC -replace
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/pARC1_EQUIP_T_ROB3.cfg -domain PROC -replace
copy -from $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/SetWF_to_IPM_ROB3.cfg -to $HOME/Arc/ConfigTemplates/FroniusTPS4K5K/SetWF_to_IPM_ROB3.cfg
copy -from $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/SetWF_to_MPM_ROB3.cfg -to $HOME/Arc/ConfigTemplates/FroniusTPS4K5K/SetWF_to_MPM_ROB3.cfg
goto -label SROB4
#NO
setvar -var 10 -value 0
#echo -text "--> Testing for Irb3"
getkey -id "Irb3" -var 10 -strvar $ANSWER -errlabel NO_DM_S3
goto -label SROB4
#NO_DM_S3
goto -label SROB4

#SROB4
setvar -var 10 -value 0
getkey -id "TaskS4" -var 10 -strvar $ANSWER -errlabel NO
goto -strvar $ANSWER
#YES
# Test if drivemodule key is present for ROB4
setvar -var 10 -value 0
#echo -text "--> Testing for Irb4"
getkey -id "Irb4" -var 10 -strvar $ANSWER -errlabel NO_DM_S4
#
echo -text "--> Installing FroniusTPS4K5K Equipment Class in T_ROB4 (Single Process)"
/* Load configuration */
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/eARC1_EQUIP_T_ROB4.cfg -domain EIO -replace
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/pIntEQ_T_ROB4.cfg -domain PROC -replace
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/pARC1_EQUIP_T_ROB4.cfg -domain PROC -replace
copy -from $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/SetWF_to_IPM_ROB4.cfg -to $HOME/Arc/ConfigTemplates/FroniusTPS4K5K/SetWF_to_IPM_ROB4.cfg
copy -from $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/SetWF_to_MPM_ROB4.cfg -to $HOME/Arc/ConfigTemplates/FroniusTPS4K5K/SetWF_to_MPM_ROB4.cfg
goto -label END_LABEL
#NO
setvar -var 10 -value 0
#echo -text "--> Testing for Irb4"
getkey -id "Irb4" -var 10 -strvar $ANSWER -errlabel NO_DM_S4
goto -label END_LABEL
#NO_DM_S4
goto -label END_LABEL
#
######################################
####### Single Arc section #######
######################################
#
#SINGLE_ARC
echo -text "--> Installing FroniusTPS4K5K Equipment Class in T_ROB1 (No MM)"
/* Load configuration */
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/eARC1_EQUIP_T_ROB1.cfg -domain EIO -replace
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/pIntEQ_T_ROB1.cfg -domain PROC -replace
config -filename  $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/pARC1_EQUIP_T_ROB1.cfg -domain PROC -replace
copy -from $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/SetWF_to_IPM_ROB1.cfg -to $HOME/Arc/ConfigTemplates/FroniusTPS4K5K/SetWF_to_IPM_ROB1.cfg
copy -from $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/CFG/SetWF_to_MPM_ROB1.cfg -to $HOME/Arc/ConfigTemplates/FroniusTPS4K5K/SetWF_to_MPM_ROB1.cfg
#END_LABEL
echo -text "FroniusTPS4K5K Power Source installation complete."

