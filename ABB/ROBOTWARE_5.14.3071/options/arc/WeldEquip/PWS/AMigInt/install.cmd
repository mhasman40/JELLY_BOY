# Install.cmd script for AristoMig integrated power source
#
################################################################################
#
#  $Revision: 1.0 $
#
# MODIFICATIONS
#
# Revision 1.0	2005/01/xx Initial revision

echo -text "Installing AristoMig integrated power source..."

# Register path for Integrated Power Source GUI
register -type option -description integratedps_gui -path $BOOTPATH/WeldEquip/PWS/IntPS

/* Register XML definitions */
register -type elogmes -domain_no 11 -min 2400 -max 2449 -prepath $BOOTPATH/WeldEquip/PWS/AMigInt/language/ -postpath /aristomigint_elogtext.xml

register -type cfgrules -domain PROC -prepath $BOOTPATH/WeldEquip/PWS/AMigInt/rules/ -postpath aristomigint_eq_cfgrules.xml
register -type cfgtext -domain PROC -prepath $BOOTPATH/WeldEquip/PWS/AMigInt/language/ -postpath /aristomigint_eq_cfgtext.xml

register -type cfgrules -domain PROC -prepath $BOOTPATH/WeldEquip/PWS/AMigInt/rules/ -postpath amigu_cfgrules.xml
register -type cfgtext -domain PROC -prepath $BOOTPATH/WeldEquip/PWS/AMigInt/language/ -postpath /amigu_cfgtext.xml

/* Create the entries */
invoke -entry cfg_create_proc_types_from_xml_def -strarg "aristomigint_eq_cfgrules" -nomode
invoke -entry cfg_create_proc_types_from_xml_def -strarg "amigu_cfgrules" -nomode

# Configure AristoMig integrated type
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/aristomigint_type.cfg -domain EIO -replace

# Configure AristoMig integrated MMC
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/cAristoMigUser.cfg -domain MMC

# Configure internal equipment structure
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArcEquipInt.cfg -domain PROC -replace

setvar -var 10 -value 0
getkey -id "ProcessType" -var 10 -strvar $ANSWER -errlabel SINGLE_ARC
goto -strvar $ANSWER
#MUPROC
setvar -var 10 -value 0
getkey -id "AwTask1" -var 10 -strvar $ANSWER -errlabel NO_MROB1
goto -strvar $ANSWER
#SIPROC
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
getkey -id "Irb1" -var 10 -strvar $ANSWER -errlabel NO_DM1
#
/* Load configuration */
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/sAristoMigUserR1.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pAristoMigUserR1.cfg -domain PROC -replace
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc1EquipR1.cfg -domain PROC -replace
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc2EquipR1.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel MROB2
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc2EquipR1.cfg -domain PROC -replace
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc3EquipR1.cfg -domain PROC -replace
goto -label MROB2
#NO_MROB1
# Test if drivemodule key is present for ROB1
setvar -var 10 -value 0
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
getkey -id "Irb2" -var 10 -strvar $ANSWER -errlabel NO_DM2
#
/* Load configuration */
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/sAristoMigUserR2.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pAristoMigUserR2.cfg -domain PROC -replace
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc1EquipR2.cfg -domain PROC -replace
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc2EquipR2.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel MROB3
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc2EquipR2.cfg -domain PROC -replace
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc3EquipR2.cfg -domain PROC -replace
goto -label MROB3
#NO
# Test if drivemodule key is present for ROB2
setvar -var 10 -value 0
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
getkey -id "Irb3" -var 10 -strvar $ANSWER -errlabel NO_DM3
#
/* Load configuration */
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/sAristoMigUserR3.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pAristoMigUserR3.cfg -domain PROC -replace
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc1EquipR3.cfg -domain PROC -replace
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc2EquipR3.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel MROB4
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc2EquipR3.cfg -domain PROC -replace
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc3EquipR3.cfg -domain PROC -replace
goto -label MROB4
#NO
# Test if drivemodule key is present for ROB3
setvar -var 10 -value 0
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
getkey -id "Irb4" -var 10 -strvar $ANSWER -errlabel NO_DM4
#
/* Load configuration */
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/sAristoMigUserR4.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pAristoMigUserR4.cfg -domain PROC -replace
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc1EquipR4.cfg -domain PROC -replace
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc2EquipR4.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel END_LABEL
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc2EquipR4.cfg -domain PROC -replace
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc3EquipR4.cfg -domain PROC -replace
goto -label END_LABEL
#NO
# Test if drivemodule key is present for ROB4
setvar -var 10 -value 0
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
getkey -id "Irb1" -var 10 -strvar $ANSWER -errlabel NO_DM_S1
#
/* Load configuration */
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/sAristoMigUserR1.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pAristoMigUserR1.cfg -domain PROC -replace
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc1EquipR1.cfg -domain PROC -replace
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc2EquipR1.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel SROB2
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc2EquipR1.cfg -domain PROC -replace
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc3EquipR1.cfg -domain PROC -replace
goto -label SROB2
#NO_SROB1
# Test if drivemodule key is present for ROB1
setvar -var 10 -value 0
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
getkey -id "Irb2" -var 10 -strvar $ANSWER -errlabel NO_DM_S2
#
/* Load configuration */
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/sAristoMigUserR2.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pAristoMigUserR2.cfg -domain PROC -replace
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc1EquipR2.cfg -domain PROC -replace
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc2EquipR2.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel SROB3
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc2EquipR2.cfg -domain PROC -replace
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc3EquipR2.cfg -domain PROC -replace
goto -label SROB3
#NO
# Test if drivemodule key is present for ROB2
setvar -var 10 -value 0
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
getkey -id "Irb3" -var 10 -strvar $ANSWER -errlabel NO_DM_S3
#
/* Load configuration */
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/sAristoMigUserR3.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pAristoMigUserR3.cfg -domain PROC -replace
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc1EquipR3.cfg -domain PROC -replace
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc2EquipR3.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel SROB4
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc2EquipR3.cfg -domain PROC -replace
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc3EquipR3.cfg -domain PROC -replace
goto -label SROB4
#NO
setvar -var 10 -value 0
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
getkey -id "Irb4" -var 10 -strvar $ANSWER -errlabel NO_DM_S4
#
/* Load configuration */
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/sAristoMigUserR4.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pAristoMigUserR4.cfg -domain PROC -replace
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc1EquipR4.cfg -domain PROC -replace
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc2EquipR4.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel END_LABEL
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc2EquipR4.cfg -domain PROC -replace
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc3EquipR4.cfg -domain PROC -replace
goto -label END_LABEL
#NO
setvar -var 10 -value 0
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
/* Load configuration */
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/sAristoMigUserR1.cfg -domain SYS -replace -internal
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pAristoMigUserR1.cfg -domain PROC -replace
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc1EquipR1.cfg -domain PROC -replace
setvar -var 10 -value 0
getkey -id "ARCSYS2" -var 10 -strvar $ANSWER -errlabel TWO_ADD_SYS
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc2EquipR1.cfg -domain PROC -replace
#TWO_ADD_SYS
setvar -var 10 -value 0
getkey -id "ARCSYS3" -var 10 -strvar $ANSWER -errlabel END_LABEL
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc2EquipR1.cfg -domain PROC -replace
config -filename $BOOTPATH/WeldEquip/PWS/AMigInt/Cfg/pArc3EquipR1.cfg -domain PROC -replace

#END_LABEL
echo -text "AristoMig integrated power source installation complete."
