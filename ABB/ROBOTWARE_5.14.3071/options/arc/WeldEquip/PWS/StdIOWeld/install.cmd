# Install.cmd script for StandardIO Welder Power Source
#
################################################################################
#
#  $Revision: 1.0 $
#
# MODIFICATIONS
#
# Revision 1.0	2004/08/18 Initial revision

echo -text "Installing StandardIO Welder Power Source..."

/* Register XML definitions */
register -type cfgrules -domain PROC -prepath $BOOTPATH/WeldEquip/PWS/StdIOWeld/rules/ -postpath arc_eq_cfgrules.xml
register -type cfgtext -domain PROC -prepath $BOOTPATH/WeldEquip/PWS/StdIOWeld/language/ -postpath /arc_eq_cfgtext.xml

/* Create the entries */
invoke -entry cfg_create_proc_types_from_xml_def -strarg "arc_eq_cfgrules" -nomode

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
echo -text "--> Installing StandardIOWelder Equipment Class in T_ROB1 (MultiProcess)"
/* Load configuration */
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pIntEQ_T_ROB1.cfg -domain PROC -replace  
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC1_EQUIP_T_ROB1.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC2_EQUIP_T_ROB1.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel MROB2
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC3_EQUIP_T_ROB1.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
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
echo -text "--> Installing StandardIOWelder Equipment Class in T_ROB2 (MultiProcess)"
/* Load configuration */
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pIntEQ_T_ROB2.cfg -domain PROC -replace  
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC1_EQUIP_T_ROB2.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC2_EQUIP_T_ROB2.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel MROB3
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC3_EQUIP_T_ROB2.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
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
echo -text "--> Installing StandardIOWelder Equipment Class in T_ROB3 (MultiProcess)"
/* Load configuration */
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pIntEQ_T_ROB3.cfg -domain PROC -replace  
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC1_EQUIP_T_ROB3.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC2_EQUIP_T_ROB3.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel MROB4
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC3_EQUIP_T_ROB3.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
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
echo -text "--> Installing StandardIOWelder Equipment Class in T_ROB4 (MultiProcess)"
/* Load configuration */
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pIntEQ_T_ROB4.cfg -domain PROC -replace  
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC1_EQUIP_T_ROB4.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC2_EQUIP_T_ROB4.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel END_LABEL
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC3_EQUIP_T_ROB4.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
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
echo -text "--> Installing StandardIOWelder Equipment Class in T_ROB1 (Single Process)"
/* Load configuration */
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pIntEQ_T_ROB1.cfg -domain PROC -replace  
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC1_EQUIP_T_ROB1.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC2_EQUIP_T_ROB1.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel SROB2
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC3_EQUIP_T_ROB1.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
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
echo -text "--> Installing StandardIOWelder Equipment Class in T_ROB2 (Single Process)"
/* Load configuration */
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pIntEQ_T_ROB2.cfg -domain PROC -replace  
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC1_EQUIP_T_ROB2.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC2_EQUIP_T_ROB2.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel SROB3
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC3_EQUIP_T_ROB2.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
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
echo -text "--> Installing StandardIOWelder Equipment Class in T_ROB3 (Single Process)"
/* Load configuration */
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pIntEQ_T_ROB3.cfg -domain PROC -replace  
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC1_EQUIP_T_ROB3.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC2_EQUIP_T_ROB3.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel SROB4
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC3_EQUIP_T_ROB3.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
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
echo -text "--> Installing StandardIOWelder Equipment Class in T_ROB4 (Single Process)"
/* Load configuration */
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pIntEQ_T_ROB4.cfg -domain PROC -replace  
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC1_EQUIP_T_ROB4.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC2_EQUIP_T_ROB4.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel END_LABEL
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC3_EQUIP_T_ROB4.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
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
echo -text "--> Installing StandardIOWelder Equipment Class in T_ROB1 (No MM)"
/* Load configuration */
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pIntEQ_T_ROB1.cfg -domain PROC -replace  
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC1_EQUIP_T_ROB1.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC2_EQUIP_T_ROB1.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel END_LABEL
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename  $BOOTPATH/WeldEquip/PWS/StdIOWeld/CFG/pARC3_EQUIP_T_ROB1.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
#END_LABEL
echo -text "StandardIO Welder Power Source installation complete."

