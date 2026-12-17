echo -text "Installing WDM AristoMigIntegrated Settings..."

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
config -filename $BOOTPATH/Options/WDM/PWS/AristoMigIntegrated/pAristo_set_1.cfg -domain PROC -replace 

#NOROB1
setvar -var 10 -value 0
getkey -id "AwTask2" -var 10 -strvar $ANSWER -errlabel NOROB2
goto -strvar $ANSWER
#YES
echo -text "--> Loading components for task 2"
config -filename $BOOTPATH/Options/WDM/PWS/AristoMigIntegrated/pAristo_set_2.cfg -domain PROC -replace 

#NOROB2
setvar -var 10 -value 0
getkey -id "AwTask3" -var 10 -strvar $ANSWER -errlabel NOROB3
goto -strvar $ANSWER
#YES
echo -text "--> Loading components for task 3"
config -filename $BOOTPATH/Options/WDM/PWS/AristoMigIntegrated/pAristo_set_3.cfg -domain PROC -replace 

#NOROB3
setvar -var 10 -value 0
getkey -id "AwTask4" -var 10 -strvar $ANSWER -errlabel ENDWDM
goto -strvar $ANSWER
#YES
echo -text "--> Loading components for task 4"
config -filename $BOOTPATH/Options/WDM/PWS/AristoMigIntegrated/pAristo_set_4.cfg -domain PROC -replace 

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
config -filename $BOOTPATH/Options/WDM/PWS/AristoMigIntegrated/pAristo_set_1.cfg -domain PROC -replace 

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
config -filename $BOOTPATH/Options/WDM/PWS/AristoMigIntegrated/pAristo_set_2.cfg -domain PROC -replace 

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
config -filename $BOOTPATH/Options/WDM/PWS/AristoMigIntegrated/pAristo_set_3.cfg -domain PROC -replace 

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
config -filename $BOOTPATH/Options/WDM/PWS/AristoMigIntegrated/pAristo_set_4.cfg -domain PROC -replace 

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
config -filename $BOOTPATH/Options/WDM/PWS/AristoMigIntegrated/pAristo_set_1.cfg -domain PROC -replace 

#ENDWDM

#include -path $BOOTPATH/Options/WDM/PWS/install_pws.cmd

echo -text "WDM AristoMigIntegrated install complete."
#END_LABEL
