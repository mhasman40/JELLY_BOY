# Install.cmd script for ServoRobot Sensor
#
################################################################################
#
#  $Revision: 1.0 $
#
# MODIFICATIONS
#
# Revision 1.0	2004/08/18 Initial revision

echo -text "Installing Optical Tracking..."

/* Register XML definitions */
register -type cfgrules -domain PROC -prepath $BOOTPATH/Options/OptTrackEquip/SR/rules/ -postpath arc_sensor_cfgrules.xml
register -type cfgtext -domain PROC -prepath $BOOTPATH/Options/OptTrackEquip/SR/lang/ -postpath /arc_sensor_cfgtext.xml

register -type cfgrules -domain PROC -prepath $BOOTPATH/Options/OptTrackEquip/SR/rules/ -postpath arc_int_sensor_cfgrules.xml
register -type cfgtext -domain PROC -prepath $BOOTPATH/Options/OptTrackEquip/SR/lang/ -postpath /arc_int_sensor_cfgtext.xml

/* Create the entries */
invoke -entry cfg_create_proc_types_from_xml_def -strarg "arc_sensor_cfgrules" -nomode
invoke -entry cfg_create_proc_types_from_xml_def -strarg "arc_int_sensor_cfgrules" -nomode

# Install SIO ( Common for MM and Single configuration)
echo -text "Installing SIO parameters..."
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sioArcSensSR.cfg -domain SIO -replace
#
# Install EIO for Optical Searching ( Common for MM and Single configuration)
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/eOptSensScan.cfg -domain EIO -replace -internal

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
echo -text "--> Installing Optical Tracking files in T_ROB1 (MultiProcess)"
/* Load configuration */
#config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB1.cfg -domain SYS -internal  
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pIntSENS_T_ROB1.cfg -domain PROC -replace  
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC1_SENS_T_ROB1.cfg -domain PROC -replace  
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC2_SENS_T_ROB1.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel NO_ADD_SYS
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB1_AddSys.cfg -domain SYS -internal 
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC3_SENS_T_ROB1.cfg -domain PROC -replace
goto -label MROB2
#NO_ADD_SYS
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB1.cfg -domain SYS -internal 
#
goto -label MROB2
#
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
echo -text "--> Installing Optical Tracking files in T_ROB2 (MultiProcess)"
/* Load configuration */
#config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB2.cfg -domain SYS -internal  
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pIntSENS_T_ROB2.cfg -domain PROC -replace  
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC1_SENS_T_ROB2.cfg -domain PROC -replace 
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC2_SENS_T_ROB2.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel NO_ADD_SYS
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB2_AddSys.cfg -domain SYS -internal 
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC3_SENS_T_ROB2.cfg -domain PROC -replace
goto -label MROB3 
#NO_ADD_SYS
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB2.cfg -domain SYS -internal 
#
goto -label MROB3
#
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
echo -text "--> Installing Optical Tracking files in T_ROB3 (MultiProcess)"
/* Load configuration */
#config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB3.cfg -domain SYS -internal  
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pIntSENS_T_ROB3.cfg -domain PROC -replace  
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC1_SENS_T_ROB3.cfg -domain PROC -replace  
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC2_SENS_T_ROB3.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel NO_ADD_SYS
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB3_AddSys.cfg -domain SYS -internal 
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC3_SENS_T_ROB3.cfg -domain PROC -replace
goto -label MROB4
#NO_ADD_SYS
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB3.cfg -domain SYS -internal 
#
goto -label MROB4
#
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
echo -text "--> Installing Optical Tracking files in T_ROB4 (MultiProcess)"
/* Load configuration */
#config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB4.cfg -domain SYS -internal  
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pIntSENS_T_ROB4.cfg -domain PROC -replace  
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC1_SENS_T_ROB4.cfg -domain PROC -replace  
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC2_SENS_T_ROB4.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel NO_ADD_SYS
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB4_AddSys.cfg -domain SYS -internal 
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC3_SENS_T_ROB4.cfg -domain PROC -replace
goto -label END_LABEL
#NO_ADD_SYS
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB4.cfg -domain SYS -internal 
#
goto -label END_LABEL
#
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
echo -text "--> Installing Optical Tracking files in T_ROB1 (Single Process)"
/* Load configuration */
#config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB1.cfg -domain SYS -internal  
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pIntSENS_T_ROB1.cfg -domain PROC -replace  
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC1_SENS_T_ROB1.cfg -domain PROC -replace  
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC2_SENS_T_ROB1.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel NO_ADD_SYS
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB1_AddSys.cfg -domain SYS -internal 
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC3_SENS_T_ROB1.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
goto -label SROB2
#NO_ADD_SYS
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB1.cfg -domain SYS -internal 
#
goto -label SROB2
#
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
echo -text "--> Installing Optical Tracking files in T_ROB2 (Single Process)"
/* Load configuration */
#config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB2.cfg -domain SYS -internal  
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pIntSENS_T_ROB2.cfg -domain PROC -replace  
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC1_SENS_T_ROB2.cfg -domain PROC -replace  
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC2_SENS_T_ROB2.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel NO_ADD_SYS
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB2_AddSys.cfg -domain SYS -internal 
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC3_SENS_T_ROB2.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
goto -label SROB3
#NO_ADD_SYS
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB2.cfg -domain SYS -internal 
#
goto -label SROB3
#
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
echo -text "--> Installing Optical Tracking files in T_ROB3 (Single Process)"
/* Load configuration */
#config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB3.cfg -domain SYS -internal  
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pIntSENS_T_ROB3.cfg -domain PROC -replace  
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC1_SENS_T_ROB3.cfg -domain PROC -replace  
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC2_SENS_T_ROB3.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel NO_ADD_SYS
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB3_AddSys.cfg -domain SYS -internal 
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC3_SENS_T_ROB3.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
goto -label SROB4
#NO_ADD_SYS
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB3.cfg -domain SYS -internal 
#
goto -label SROB4
#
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
echo -text "--> Installing Optical Tracking files in T_ROB4 (Single Process)"
/* Load configuration */
#config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB4.cfg -domain SYS -internal  
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pIntSENS_T_ROB4.cfg -domain PROC -replace  
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC1_SENS_T_ROB4.cfg -domain PROC -replace  
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC2_SENS_T_ROB4.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel NO_ADD_SYS
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB4_AddSys.cfg -domain SYS -internal 
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC3_SENS_T_ROB4.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS, INSERT CORRECT KEYID FROM RELKEY !!!
goto -label END_LABEL
#NO_ADD_SYS
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB4.cfg -domain SYS -internal 
#
goto -label END_LABEL
#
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
echo -text "--> Installing Optical Tracking files in T_ROB1 (No MM)"
/* Load configuration */
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pIntSENS_T_ROB1.cfg -domain PROC -replace  
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC1_SENS_T_ROB1.cfg -domain PROC -replace  
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC2_SENS_T_ROB1.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel NO_ADD_SYS
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB1_AddSys.cfg -domain SYS -internal 
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/pARC3_SENS_T_ROB1.cfg -domain PROC -replace
# --------> ADDITION FOR SELECTING ADDITIONAL ARC SYSTEMS
goto -label END_LABEL
#NO_ADD_SYS
config -filename  $BOOTPATH/Options/OptTrackEquip/SR/Config/sArcSensSR_T_ROB1.cfg -domain SYS -internal 
#
#END_LABEL
#
echo -text "Checking for AWC installation..."
setvar -var 10 -value 0
getkey -id "AWC" -var 10 -strvar $ANSWER -errlabel NO_AWC
goto -strvar $ANSWER
#NO_AWC
#echo -text "No AWC in Key, installing Multipass and hidden WG for LT..."
include -path $BOOTPATH/Options/OptTrackEquip/SR/install_MP4LT.cmd
include -path $BOOTPATH/Options/AWC/MultiPass/install_multipass.cmd
#YES
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel NO_ADD_SYS
config -filename $BOOTPATH/Options/OptTrackEquip/SR/config/mOptSensAddSys.cfg -domain MMC -replace -internal
goto -label CONT
#NO_ADD_SYS
config -filename $BOOTPATH/Options/OptTrackEquip/SR/config/mOptSens.cfg -domain MMC -replace -internal
#CONT
echo -text "Optical Tracking installation complete."

