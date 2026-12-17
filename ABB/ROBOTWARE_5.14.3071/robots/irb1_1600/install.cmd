# Robot install.cmd script for IRC5 
#
# Install questions
#    var 1  = irb type
#    var 2  = mounting type
#    var 3  = irb variant
#    var 10 = temp use.
echo -text ""
echo -text "IRB 1600 family"
echo -text ""

setvar -var 10 -value 0
getkey -id "Irb1Desc" -var 10 -strvar $IRBDESC -errlabel NODESC
echo -text "Installing $IRBDESC"
#NODESC
getkey -id "Irb1Select" -var 10 -strvar $ANSWER -errlabel ERROR
goto -strvar $ANSWER

#IRB1600_5_145
config -filename  $BOOTPATH/irbcfg/SEC_1600_1.45_5_1.cfg.enc -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/INT_1600_1.45_5_1.cfg -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/EXT_1600_1.45_5_1.cfg -domain MOC
getkey -id "PSCOption" -var 10 -strvar $DUMMY -errlabel END_LABEL
copy -from $BOOTPATH/irbcfg/PSC_1600_1.45_5_1.sxml -to $OPTIONS/PSC/psc_irobot_1.sxml
goto -label END_LABEL
#IRB1600_6_145
config -filename  $BOOTPATH/irbcfg/SEC_1600_1.45_6_1.cfg.enc -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/INT_1600_1.45_6_1.cfg -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/EXT_1600_1.45_6_1.cfg -domain MOC
getkey -id "PSCOption" -var 10 -strvar $DUMMY -errlabel END_LABEL
copy -from $BOOTPATH/irbcfg/PSC_1600_1.45_6_1.sxml -to $OPTIONS/PSC/psc_irobot_1.sxml
goto -label END_LABEL
#IRB1600_5_145_H
config -filename  $BOOTPATH/irbcfg/SEC_1600_1.45_5_TYPEA_1.cfg.enc -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/INT_1600_1.45_5_TYPEA_1.cfg -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/EXT_1600_1.45_5_TYPEA_1.cfg -domain MOC
getkey -id "PSCOption" -var 10 -strvar $DUMMY -errlabel END_LABEL
copy -from $BOOTPATH/irbcfg/PSC_1600_1.45_5_TYPEA_1.sxml -to $OPTIONS/PSC/psc_irobot_1.sxml
goto -label END_LABEL
#IRB1600_7_145
config -filename  $BOOTPATH/irbcfg/SEC_1600_1.45_7_1.cfg.enc -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/INT_1600_1.45_7_1.cfg -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/EXT_1600_1.45_7_1.cfg -domain MOC
getkey -id "PSCOption" -var 10 -strvar $DUMMY -errlabel END_LABEL
copy -from $BOOTPATH/irbcfg/PSC_1600_1.45_7_1.sxml -to $OPTIONS/PSC/psc_irobot_1.sxml
goto -label END_LABEL
#IRB1600_8_145
config -filename  $BOOTPATH/irbcfg/SEC_1600_1.45_8_1.cfg.enc -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/INT_1600_1.45_8_1.cfg -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/EXT_1600_1.45_8_1.cfg -domain MOC
getkey -id "PSCOption" -var 10 -strvar $DUMMY -errlabel END_LABEL
copy -from $BOOTPATH/irbcfg/PSC_1600_1.45_8_1.sxml -to $OPTIONS/PSC/psc_irobot_1.sxml
goto -label END_LABEL
#IRB1600_7_145_H
config -filename  $BOOTPATH/irbcfg/SEC_1600_1.45_7_TYPEA_1.cfg.enc -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/INT_1600_1.45_7_TYPEA_1.cfg -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/EXT_1600_1.45_7_TYPEA_1.cfg -domain MOC
getkey -id "PSCOption" -var 10 -strvar $DUMMY -errlabel END_LABEL
copy -from $BOOTPATH/irbcfg/PSC_1600_1.45_7_TYPEA_1.sxml -to $OPTIONS/PSC/psc_irobot_1.sxml
goto -label END_LABEL
#IRB1600_5_121
config -filename  $BOOTPATH/irbcfg/SEC_1600_1.2_5_1.cfg.enc -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/INT_1600_1.2_5_1.cfg -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/EXT_1600_1.2_5_1.cfg -domain MOC
getkey -id "PSCOption" -var 10 -strvar $DUMMY -errlabel END_LABEL
copy -from $BOOTPATH/irbcfg/PSC_1600_1.2_5_1.sxml -to $OPTIONS/PSC/psc_irobot_1.sxml
goto -label END_LABEL
#IRB1600_6_121
config -filename  $BOOTPATH/irbcfg/SEC_1600_1.2_6_1.cfg.enc -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/INT_1600_1.2_6_1.cfg -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/EXT_1600_1.2_6_1.cfg -domain MOC
getkey -id "PSCOption" -var 10 -strvar $DUMMY -errlabel END_LABEL
copy -from $BOOTPATH/irbcfg/PSC_1600_1.2_6_1.sxml -to $OPTIONS/PSC/psc_irobot_1.sxml
goto -label END_LABEL
#IRB1600_5_121_H
config -filename  $BOOTPATH/irbcfg/SEC_1600_1.2_5_TYPEA_1.cfg.enc -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/INT_1600_1.2_5_TYPEA_1.cfg -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/EXT_1600_1.2_5_TYPEA_1.cfg -domain MOC
getkey -id "PSCOption" -var 10 -strvar $DUMMY -errlabel END_LABEL
copy -from $BOOTPATH/irbcfg/PSC_1600_1.2_5_TYPEA_1.sxml -to $OPTIONS/PSC/psc_irobot_1.sxml
goto -label END_LABEL
#IRB1600_7_121
config -filename  $BOOTPATH/irbcfg/SEC_1600_1.2_7_1.cfg.enc -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/INT_1600_1.2_7_1.cfg -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/EXT_1600_1.2_7_1.cfg -domain MOC
getkey -id "PSCOption" -var 10 -strvar $DUMMY -errlabel END_LABEL
copy -from $BOOTPATH/irbcfg/PSC_1600_1.2_7_1.sxml -to $OPTIONS/PSC/psc_irobot_1.sxml
goto -label END_LABEL
#IRB1600_8_121
config -filename  $BOOTPATH/irbcfg/SEC_1600_1.2_8_1.cfg.enc -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/INT_1600_1.2_8_1.cfg -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/EXT_1600_1.2_8_1.cfg -domain MOC
getkey -id "PSCOption" -var 10 -strvar $DUMMY -errlabel END_LABEL
copy -from $BOOTPATH/irbcfg/PSC_1600_1.2_8_1.sxml -to $OPTIONS/PSC/psc_irobot_1.sxml
goto -label END_LABEL
#IRB1600_7_121_H
config -filename  $BOOTPATH/irbcfg/SEC_1600_1.2_7_TYPEA_1.cfg.enc -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/INT_1600_1.2_7_TYPEA_1.cfg -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/EXT_1600_1.2_7_TYPEA_1.cfg -domain MOC
getkey -id "PSCOption" -var 10 -strvar $DUMMY -errlabel END_LABEL
copy -from $BOOTPATH/irbcfg/PSC_1600_1.2_7_TYPEA_1.sxml -to $OPTIONS/PSC/psc_irobot_1.sxml
goto -label END_LABEL
#IRB1600ID_1_50_4
config -filename  $BOOTPATH/irbcfg/SEC_1600ID_1.5_4_1.cfg.enc -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/INT_1600ID_1.5_4_1.cfg -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/EXT_1600ID_1.5_4_1.cfg -domain MOC
getkey -id "PSCOption" -var 10 -strvar $DUMMY -errlabel END_LABEL
copy -from $BOOTPATH/irbcfg/PSC_1600ID_1.5_4_1.sxml -to $OPTIONS/PSC/psc_irobot_1.sxml
goto -label END_LABEL
#IRB1600IDA_1_50_4
config -filename  $BOOTPATH/irbcfg/SEC_1600ID_1.5_4_TYPEA_1.cfg.enc -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/INT_1600ID_1.5_4_TYPEA_1.cfg -domain MOC -internal
config -filename  $BOOTPATH/irbcfg/EXT_1600ID_1.5_4_TYPEA_1.cfg -domain MOC
getkey -id "PSCOption" -var 10 -strvar $DUMMY -errlabel END_LABEL
copy -from $BOOTPATH/irbcfg/PSC_1600ID_1.5_4_TYPEA_1.sxml -to $OPTIONS/PSC/psc_irobot_1.sxml
goto -label END_LABEL

#ERROR
echo -text "Error when installing robot files"
goto -label END_LABEL
#END_LABEL
echo -text "No calibration data available"
config -filename  $BOOTPATH/irbcfg/uncalib_1.cfg -domain MOC
