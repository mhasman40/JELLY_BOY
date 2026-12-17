# Install.cmd script for the fox system rel 2.0 /pe 950604
#
# Option config files
################################################################################
#
#  Install subject: awd (Arc)
#  $Revision: 1.21 $
#
# MODIFICATIONS
# $Log: install.cmd,v $
# Revision 1.21  2004/10/24 18:01:22  SIGADMIN
# Patch: jeah2210H13M04S36 Solved SPR: 1020087 Test status: SS Log: Added Linefeed in .cfg files to make the encryption work;
#
# Revision 1.20  2004/10/22 11:03:35  jeah
# Removed echo lines
#
# Revision 1.19  2004-09-28 15:44:10+02  jeah
# Added installation of new config files.
#
# Revision 1.18  2004-08-25 10:30:41+02  jeah
# Added support for new relkeys
#
# Revision 1.17  2004-08-06 13:20:44+02  jeah
# Clearing globalUseFlag at PP movement and removed aw_text.$LANG
#
# Revision 1.17  2004/04/25 17:07:45  SIGADMIN
# Patch: jeah2304H15M40S11 Solved SPR: None Test status: SS Log: Integrated Errorhandler is now encrypted.;
#
# Revision 1.16  2004/04/23 08:41:07  jeah
# Added support for MM.
#
# Revision 1.16  2004/04/12 19:01:34  SIGADMIN
# Patch: jeah0804H13M29S19 Solved SPR: 1013072 Test status: SS Log: Added error messages via XML ;
#
# Revision 1.15  2004/04/08 11:23:44  jeah
# Added error messages via XML files
#
# Revision 1.13  2004-03-23 16:32:41+01  tojoh
# Added registration of xml files
#
# Revision 1.12  2004-01-12 16:44:47+01  jeah
# Added creation of Arc directory structure for a MM system.
#
# Revision 1.11  2004-01-09 13:19:51+01  jeah
# Removed /tps path from registration.
#
# Revision 1.10  2003-12-16 16:36:16+01  jeah
# Added Arc instructions in MMC_PALETTE
#
# Revision 1.9  2003/12/12 20:00:39  SIGADMIN
# Patch: jeah1212H13M39S17 Solved SPR: 1015929 Test status: SS Log: Moved system modules to HOME;
#
# Revision 1.8  2003/12/12 12:36:17  jeah
# Moved system module to HOME
#
# Revision 1.6  2003-11-24 13:45:05+01  jeah
# Added:  register -type option -description arc -path $BOOTPATH/tps
#
# Revision 1.5  2003-09-26 09:31:50+02  jeah
# Added installation files for MT
#
# Revision 1.5  2003/06/10 19:00:28  SIGADMIN
# Patch: jeah0906H14M40S20 Solved SPR: None Test status: SS Log: Code converted to build-in Shared, AWUSER module removed.;
#
# Revision 1.4  2003/06/09 12:27:13  jeah
# <>
#
# Revision 1.3  2002/11/18 21:04:12  SIGADMIN
# Patch: jeah1511H15M53S10 Solved SPR: None Test status: SS Log: Added installation of default eio.cfg;
#
# Revision 1.2  2002/11/15 14:35:41  jeah
# Added installation of aweio.cfg
#
# Revision 1.1  2002-10-21 10:24:38+02  tojoh
# Added root variable and installation of AWTEXT.SYS
#
# Revision 1.0  2002-07-05 15:15:05+02  akol
# Initial revision
#
# Revision 1.2  1999/08/19 11:00:11  bjfu
#
# Initial revision
#
#
################################################################################
# Install.cmd script for installation of the basic Arc add-on package.
#
# Use:
#      this file will be included by the root to the main installation script
#      with the specific 'include' command.
#
################################################################################
#
if -var 70 -value 10 -label MY_END
echo -text "--> Installing RW Arc..."
#
/* Register XML definitions */
register -type cfgrules -domain PROC -prepath $BOOTPATH/ArcBase/rules/ -postpath arc_cfgrules.xml
register -type cfgtext -domain PROC -prepath $BOOTPATH/ArcBase/language/ -postpath /arc_cfgtext.xml
invoke -entry cfg_create_proc_types_from_xml_def -strarg "arc_cfgrules" -nomode

/* Register XML definitions */
register -type cfgrules -domain PROC -prepath $BOOTPATH/ArcBase/rules/ -postpath arc_eq_int_cfgrules.xml
register -type cfgtext -domain PROC -prepath $BOOTPATH/ArcBase/language/ -postpath /arc_eq_int_cfgtext.xml
invoke -entry cfg_create_proc_types_from_xml_def -strarg "arc_eq_int_cfgrules" -nomode

setvar -var 10 -value 0
getkey -id "PowerSource" -var 10 -strvar $ANSWER -errlabel SKIP_STDIO
ifstr -strvar $ANSWER -value "F4500MW" -label STDIO
goto -label SKIP_STDIO
#STDIO
echo -text "--> Loading StdIO Rules..."
/* Register XML definitions */
register -type cfgrules -domain PROC -prepath $BOOTPATH/ArcBase/rules/ -postpath arc_stnd_io_cfgrules.xml
register -type cfgtext -domain PROC -prepath $BOOTPATH/ArcBase/language/ -postpath /arc_stnd_io_cfgtext.xml
invoke -entry cfg_create_proc_types_from_xml_def -strarg "arc_stnd_io_cfgrules" -nomode
#SKIP_STDIO

/* Load configuration */
config -filename  $BOOTPATH/ArcBase/config/PROC/pArcSystem1.cfg -domain PROC -replace
config -filename $BOOTPATH/ArcBase/config/PROC/pARC_UNITS.cfg -domain PROC -internal

#
echo -text "--> Checking MM option..."
setvar -var 10 -value 0
getkey -id "ProcessType" -var 10 -strvar $ANSWER -errlabel SINGLE_ARC
goto -strvar $ANSWER
#MUPROC
echo -text "--> MultiProcess selected"
include -path $BOOTPATH/ArcBase/install_ArcDomain.cmd
include -path $BOOTPATH/ArcBase/install_ArcCommon.cmd
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_DT
echo -text "--> Installing datatypes for One Additional System (ArcL1/ArcC1) ..."
config -filename $BOOTPATH/ArcBase/config/SYS/sArcOneAddDT.cfg -domain SYS -internal
#TWO_ADD_DT
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel NO_ADD_DT
echo -text "--> Installing datatypes for Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename $BOOTPATH/ArcBase/config/SYS/sArcTwoAddDT.cfg -domain SYS -internal
#NO_ADD_DT
setvar -var 10 -value 0
getkey -id "AwTask1" -var 10 -strvar $ANSWER -errlabel NO_MROB1
goto -strvar $ANSWER
#SIPROC
echo -text "--> SingleProcess selected"
include -path $BOOTPATH/ArcBase/install_ArcDomain.cmd
include -path $BOOTPATH/ArcBase/install_ArcCommon.cmd
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_DT
echo -text "--> Installing datatypes for One Additional System (ArcL1/ArcC1) ..."
config -filename $BOOTPATH/ArcBase/config/SYS/sArcOneAddDT.cfg -domain SYS -internal
#TWO_ADD_DT
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel NO_ADD_DT
echo -text "--> Installing datatypes for Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename $BOOTPATH/ArcBase/config/SYS/sArcTwoAddDT.cfg -domain SYS -internal
#NO_ADD_DT
setvar -var 10 -value 0
getkey -id "TaskS1" -var 10 -strvar $ANSWER -errlabel NO_SROB1
goto -strvar $ANSWER
#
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
echo -text "--> Installing Arc in ROB1"
config -filename $BOOTPATH/ArcBase/config/SYS/sArc1Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/SYS/sArc1DefTsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/PROC/pARC1_T_ROB1.cfg -domain PROC
setvar -var 10 -value 0
getkey -id "GapDesc" -var 10 -strvar $ANSWER -errlabel NO_GAP
echo -text "--> Installing GAP_PROC_SETTINGS in T_ROB1 ..."
config -filename $BOOTPATH/ArcBase/config/PROC/pARC1_GAP_T_ROB1.cfg -domain PROC
#NO_GAP
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename $BOOTPATH/ArcBase/config/SYS/sArcOneAddSys1Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/PROC/pArcSystem2.cfg -domain PROC -replace
config -filename $BOOTPATH/ArcBase/config/PROC/pARC2_T_ROB1.cfg -domain PROC
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel OPT_TRACK
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename $BOOTPATH/ArcBase/config/SYS/sArcTwoAddSys1Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/PROC/pArcSystem3.cfg -domain PROC -replace
config -filename $BOOTPATH/ArcBase/config/PROC/pARC2_T_ROB1.cfg -domain PROC
config -filename $BOOTPATH/ArcBase/config/PROC/pARC3_T_ROB1.cfg -domain PROC
#OPT_TRACK
setvar -var 10 -value 0
getkey -id "OptTrack" -var 10 -strvar $ANSWER -errlabel MROB2
goto -strvar $ANSWER
#YES
echo -text "--> Installing Sensor Calibration files for Optical tracker in T_ROB1 ..."
goto -label MROB2
#NO_MROB1
# Test if drivemodule key is present for ROB1
setvar -var 10 -value 0
#echo -text "--> Testing for Irb1"
getkey -id "Irb1" -var 10 -strvar $ANSWER -errlabel NO_DM1
#echo -text "--> Not installing Complete Arc in ROB1, only awBase.sys"
config -filename $BOOTPATH/ArcBase/config/SYS/sArcR1.cfg -domain SYS -internal
goto -label MROB2
#NO_DM1
#echo -text "--> No DM for ROB1, not awBase in this task..."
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
echo -text "--> Installing Arc in ROB2"
config -filename $BOOTPATH/ArcBase/config/SYS/sArc2Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/SYS/sArc2DefTsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/PROC/pARC1_T_ROB2.cfg -domain PROC
setvar -var 10 -value 0
getkey -id "GapDesc" -var 10 -strvar $ANSWER -errlabel NO_GAP
echo -text "--> Installing GAP_PROC_SETTINGS in T_ROB2 ..."
config -filename $BOOTPATH/ArcBase/config/PROC/pARC1_GAP_T_ROB2.cfg -domain PROC
#NO_GAP
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename $BOOTPATH/ArcBase/config/SYS/sArcOneAddSys2Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/PROC/pArcSystem2.cfg -domain PROC -replace
config -filename $BOOTPATH/ArcBase/config/PROC/pARC2_T_ROB2.cfg -domain PROC
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel OPT_TRACK
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename $BOOTPATH/ArcBase/config/SYS/sArcTwoAddSys2Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/PROC/pArcSystem3.cfg -domain PROC -replace
config -filename $BOOTPATH/ArcBase/config/PROC/pARC2_T_ROB2.cfg -domain PROC
config -filename $BOOTPATH/ArcBase/config/PROC/pARC3_T_ROB2.cfg -domain PROC
#OPT_TRACK
setvar -var 10 -value 0
getkey -id "OptTrack" -var 10 -strvar $ANSWER -errlabel MROB3
goto -strvar $ANSWER
#YES
echo -text "--> Installing Sensor Calibration files for Optical tracker in T_ROB2 ..."
goto -label MROB3
#NO
# Test if drivemodule key is present for ROB2
setvar -var 10 -value 0
#echo -text "--> Testing for Irb2"
getkey -id "Irb2" -var 10 -strvar $ANSWER -errlabel NO_DM2
#echo -text "--> Not installing Arc in ROB2, only awBase.sys"
config -filename $BOOTPATH/ArcBase/config/SYS/sArcR2.cfg -domain SYS -internal
goto -label MROB3
#NO_DM2
#echo -text "--> No DM for ROB2, not awBase in this task..."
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
echo -text "--> Installing Arc in ROB3"
config -filename $BOOTPATH/ArcBase/config/SYS/sArc3Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/SYS/sArc3DefTsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/PROC/pARC1_T_ROB3.cfg -domain PROC
setvar -var 10 -value 0
getkey -id "GapDesc" -var 10 -strvar $ANSWER -errlabel NO_GAP
echo -text "--> Installing GAP_PROC_SETTINGS in T_ROB3 ..."
config -filename $BOOTPATH/ArcBase/config/PROC/pARC1_GAP_T_ROB3.cfg -domain PROC
#NO_GAP
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename $BOOTPATH/ArcBase/config/SYS/sArcOneAddSys3Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/PROC/pArcSystem2.cfg -domain PROC -replace
config -filename $BOOTPATH/ArcBase/config/PROC/pARC2_T_ROB3.cfg -domain PROC
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel OPT_TRACK
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename $BOOTPATH/ArcBase/config/SYS/sArcTwoAddSys3Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/PROC/pArcSystem3.cfg -domain PROC -replace
config -filename $BOOTPATH/ArcBase/config/PROC/pARC2_T_ROB3.cfg -domain PROC
config -filename $BOOTPATH/ArcBase/config/PROC/pARC3_T_ROB3.cfg -domain PROC
#OPT_TRACK
setvar -var 10 -value 0
getkey -id "OptTrack" -var 10 -strvar $ANSWER -errlabel MROB4
goto -strvar $ANSWER
#YES
echo -text "--> Installing Sensor Calibration files for Optical tracker in T_ROB3 ..."
goto -label MROB4
#NO
# Test if drivemodule key is present for ROB3
setvar -var 10 -value 0
#echo -text "--> Testing for Irb3"
getkey -id "Irb3" -var 10 -strvar $ANSWER -errlabel NO_DM3
#echo -text "--> Not installing Arc in ROB3, only awBase.sys"
config -filename $BOOTPATH/ArcBase/config/SYS/sArcR3.cfg -domain SYS -internal
goto -label MROB4
#NO_DM3
#echo -text "--> No DM for ROB3, not awBase in this task..."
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
echo -text "--> Installing Arc in ROB4"
config -filename $BOOTPATH/ArcBase/config/SYS/sArc4Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/SYS/sArc4DefTsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/PROC/pARC1_T_ROB4.cfg -domain PROC
setvar -var 10 -value 0
getkey -id "GapDesc" -var 10 -strvar $ANSWER -errlabel NO_GAP
echo -text "--> Installing GAP_PROC_SETTINGS in T_ROB4 ..."
config -filename $BOOTPATH/ArcBase/config/PROC/pARC1_GAP_T_ROB4.cfg -domain PROC
#NO_GAP
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename $BOOTPATH/ArcBase/config/SYS/sArcOneAddSys4Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/PROC/pArcSystem2.cfg -domain PROC -replace
config -filename $BOOTPATH/ArcBase/config/PROC/pARC2_T_ROB4.cfg -domain PROC
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel OPT_TRACK
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename $BOOTPATH/ArcBase/config/SYS/sArcTwoAddSys4Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/PROC/pArcSystem3.cfg -domain PROC -replace
config -filename $BOOTPATH/ArcBase/config/PROC/pARC2_T_ROB4.cfg -domain PROC
config -filename $BOOTPATH/ArcBase/config/PROC/pARC3_T_ROB4.cfg -domain PROC
#OPT_TRACK
setvar -var 10 -value 0
getkey -id "OptTrack" -var 10 -strvar $ANSWER -errlabel MY_END
goto -strvar $ANSWER
#YES
echo -text "--> Installing Sensor Calibration files for Optical tracker in T_ROB4 ..."
goto -label MY_END
#NO
# Test if drivemodule key is present for ROB4
setvar -var 10 -value 0
#echo -text "--> Testing for Irb4"
getkey -id "Irb4" -var 10 -strvar $ANSWER -errlabel NO_DM4
echo -text "--> Not installing Arc in ROB4, only awBase.sys"
config -filename $BOOTPATH/ArcBase/config/SYS/sArcR4.cfg -domain SYS -internal
goto -label MY_END
#NO_DM4
#echo -text "--> No DM for ROB4, not awBase in this task..."
goto -label MY_END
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
echo -text "--> Installing Single Arc in ROB1"
config -filename $BOOTPATH/ArcBase/config/SYS/sArc1Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/SYS/sArc1DefTsk.cfg -domain SYS -internal
setvar -var 10 -value 0
getkey -id "GapDesc" -var 10 -strvar $ANSWER -errlabel NO_GAP
echo -text "--> Installing GAP_PROC_SETTINGS in T_ROB1 ..."
config -filename $BOOTPATH/ArcBase/config/PROC/pARC1_GAP_T_ROB1.cfg -domain PROC
#NO_GAP
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename $BOOTPATH/ArcBase/config/SYS/sArcOneAddSys1Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/PROC/pArcSystem2.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel OPT_TRACK
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename $BOOTPATH/ArcBase/config/SYS/sArcTwoAddSys1Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/PROC/pArcSystem3.cfg -domain PROC -replace
#OPT_TRACK
setvar -var 10 -value 0
getkey -id "OptTrack" -var 10 -strvar $ANSWER -errlabel SROB2
goto -strvar $ANSWER
#YES
echo -text "--> Installing Sensor Calibration files for Optical tracker in T_ROB1 ..."
goto -label SROB2
#NO_SROB1
# Test if drivemodule key is present for ROB1
setvar -var 10 -value 0
#echo -text "--> Testing for Irb1"
getkey -id "Irb1" -var 10 -strvar $ANSWER -errlabel NO_DM_S1
#echo -text "--> Not installing Arc in ROB1, only awBase.sys"
config -filename $BOOTPATH/ArcBase/config/SYS/sArcR1.cfg -domain SYS -internal
goto -label SROB2
#NO_DM_S1
#echo -text "--> No DM for ROB1, not awBase in this task..."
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
echo -text "--> Installing Single Arc in ROB2"
config -filename $BOOTPATH/ArcBase/config/SYS/sArc2Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/SYS/sArc2DefTsk.cfg -domain SYS -internal
setvar -var 10 -value 0
getkey -id "GapDesc" -var 10 -strvar $ANSWER -errlabel NO_GAP
echo -text "--> Installing GAP_PROC_SETTINGS in T_ROB2 ..."
config -filename $BOOTPATH/ArcBase/config/PROC/pARC1_GAP_T_ROB2.cfg -domain PROC
#NO_GAP
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename $BOOTPATH/ArcBase/config/SYS/sArcOneAddSys2Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/PROC/pArcSystem2.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel OPT_TRACK
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename $BOOTPATH/ArcBase/config/SYS/sArcTwoAddSys2Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/PROC/pArcSystem3.cfg -domain PROC -replace
#OPT_TRACK
setvar -var 10 -value 0
getkey -id "OptTrack" -var 10 -strvar $ANSWER -errlabel SROB3
goto -strvar $ANSWER
#YES
echo -text "--> Installing Sensor Calibration files for Optical tracker in T_ROB2 ..."
goto -label SROB3
#NO
# Test if drivemodule key is present for ROB2
setvar -var 10 -value 0
#echo -text "--> Testing for Irb2"
getkey -id "Irb2" -var 10 -strvar $ANSWER -errlabel NO_DM_S2
#echo -text "--> Not installing Arc in ROB2, only awBase.sys"
config -filename $BOOTPATH/ArcBase/config/SYS/sArcR2.cfg -domain SYS -internal
goto -label SROB3
#NO_DM_S2
#echo -text "--> No DM for ROB2, not awBase in this task..."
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
echo -text "--> Installing Single Arc in ROB3"
config -filename $BOOTPATH/ArcBase/config/SYS/sArc3Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/SYS/sArc3DefTsk.cfg -domain SYS -internal
setvar -var 10 -value 0
getkey -id "GapDesc" -var 10 -strvar $ANSWER -errlabel NO_GAP
echo -text "--> Installing GAP_PROC_SETTINGS in T_ROB3 ..."
config -filename $BOOTPATH/ArcBase/config/PROC/pARC1_GAP_T_ROB3.cfg -domain PROC
#NO_GAP
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename $BOOTPATH/ArcBase/config/SYS/sArcOneAddSys3Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/PROC/pArcSystem2.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel OPT_TRACK
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename $BOOTPATH/ArcBase/config/SYS/sArcTwoAddSys3Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/PROC/pArcSystem3.cfg -domain PROC -replace
#OPT_TRACK
setvar -var 10 -value 0
getkey -id "OptTrack" -var 10 -strvar $ANSWER -errlabel SROB4
goto -strvar $ANSWER
#YES
echo -text "--> Installing Sensor Calibration files for Optical tracker in T_ROB3 ..."
goto -label SROB4
#NO
setvar -var 10 -value 0
#echo -text "--> Testing for Irb3"
getkey -id "Irb3" -var 10 -strvar $ANSWER -errlabel NO_DM_S3
#echo -text "--> Not installing Arc in ROB3, only awBase.sys"
config -filename $BOOTPATH/ArcBase/config/SYS/sArcR3.cfg -domain SYS -internal
goto -label SROB4
#NO_DM_S3
#echo -text "--> No DM for ROB3, not awBase in this task..."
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
echo -text "--> Installing Single Arc in ROB4"
config -filename $BOOTPATH/ArcBase/config/SYS/sArc4Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/SYS/sArc4DefTsk.cfg -domain SYS -internal
setvar -var 10 -value 0
getkey -id "GapDesc" -var 10 -strvar $ANSWER -errlabel NO_GAP
echo -text "--> Installing GAP_PROC_SETTINGS in T_ROB4 ..."
config -filename $BOOTPATH/ArcBase/config/PROC/pARC1_GAP_T_ROB4.cfg -domain PROC
#NO_GAP
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename $BOOTPATH/ArcBase/config/SYS/sArcOneAddSys4Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/PROC/pArcSystem2.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel OPT_TRACK
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename $BOOTPATH/ArcBase/config/SYS/sArcTwoAddSys4Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/PROC/pArcSystem3.cfg -domain PROC -replace
#OPT_TRACK
setvar -var 10 -value 0
getkey -id "OptTrack" -var 10 -strvar $ANSWER -errlabel MY_END
goto -strvar $ANSWER
#YES
echo -text "--> Installing Sensor Calibration files for Optical tracker in T_ROB4 ..."
goto -label MY_END
#NO
setvar -var 10 -value 0
#echo -text "--> Testing for Irb4"
getkey -id "Irb4" -var 10 -strvar $ANSWER -errlabel NO_DM_S4
#echo -text "--> Not installing Arc in ROB4, only awBase.sys"
config -filename $BOOTPATH/ArcBase/config/SYS/sArcR4.cfg -domain SYS -internal
goto -label MY_END
#NO_DM_S4
#echo -text "--> No DM for ROB4, not awBase in this task..."
goto -label MY_END
#
######################################
####### Single Arc section #######
######################################
#
#SINGLE_ARC
echo -text "--> Installing Single Arc..."
include -path $BOOTPATH/ArcBase/install_ArcDomain.cmd
config -filename $BOOTPATH/ArcBase/config/SYS/awsysrp.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/SYS/awSys.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/ArcBase/config/SYS/awSys_ECC.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/PROC/pARC1_T_ROB1.cfg -domain PROC
setvar -var 10 -value 0
getkey -id "GapDesc" -var 10 -strvar $ANSWER -errlabel NO_GAP
echo -text "--> Installing GAP_PROC_SETTINGS in T_ROB1 ..."
config -filename $BOOTPATH/ArcBase/config/PROC/pARC1_GAP_T_ROB1.cfg -domain PROC
#NO_GAP
include -path $BOOTPATH/ArcBase/install_ArcCommon.cmd
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
echo -text "--> Installing One Additional System (ArcL1/ArcC1) ..."
config -filename $BOOTPATH/ArcBase/config/SYS/sArcOneAddSys1Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/SYS/sArcOneAddDT.cfg -domain SYS -internal
config -filename  $BOOTPATH/ArcBase/config/PROC/pArcSystem2.cfg -domain PROC -replace
config -filename $BOOTPATH/ArcBase/config/PROC/pARC2_T_ROB1.cfg -domain PROC
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel OPT_TRACK
echo -text "--> Installing Two Additional Systems (ArcL1/ArcC1 + ArcL2/ArcC2 ) ..."
config -filename $BOOTPATH/ArcBase/config/SYS/sArcTwoAddSys1Tsk.cfg -domain SYS -internal
config -filename $BOOTPATH/ArcBase/config/SYS/sArcTwoAddDT.cfg -domain SYS -internal
config -filename  $BOOTPATH/ArcBase/config/PROC/pArcSystem3.cfg -domain PROC -replace
config -filename $BOOTPATH/ArcBase/config/PROC/pARC2_T_ROB1.cfg -domain PROC
config -filename $BOOTPATH/ArcBase/config/PROC/pARC3_T_ROB1.cfg -domain PROC
#OPT_TRACK
setvar -var 10 -value 0
getkey -id "OptTrack" -var 10 -strvar $ANSWER -errlabel MY_END
goto -strvar $ANSWER
#YES
echo -text "--> Installing Sensor Calibration files for Optical tracker in T_ROB1 ..."
goto -label MY_END
#
#MY_END
setvar -var 70 -value 10
echo -text "--> RW Arc installation complete..."
ifvc -label COPY_XML_MASK
goto -label COMPLETE
#COPY_XML_MASK
copy -from $BOOTPATH/ArcBase/tps/TpsProcessAdaptions.xml  -to $RELEASE/vcbin/TpsProcessAdaptions.xml

#COMPLETE