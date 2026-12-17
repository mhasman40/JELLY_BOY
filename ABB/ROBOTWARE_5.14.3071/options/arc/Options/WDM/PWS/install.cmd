#
#  History:
#    070321  bjro:  Added cases to handle new powersources in 5.09
#                     (ARISTOMIGINT and EXTWELD will use MigRob and 
#                     StandardIO data respectively) SPR 1029363
#

#POWERSOURCE
setvar -var 10 -value 0
getkey -id "PowerSource" -var 10 -strvar $ANSWER -errlabel NO_POWERSOURCE

config -filename $BOOTPATH/Options/WDM/config/pDefaultSigSettings.cfg -domain PROC -replace 

goto -strvar $ANSWER

#RPB
include -path $BOOTPATH/Options/WDM/PWS/RPB/install.cmd
goto -label ENDWDMPWS

#ARCITEC
include -path $BOOTPATH/Options/WDM/PWS/Arcitec/install.cmd
goto -label ENDWDMPWS

#MIGROB
include -path $BOOTPATH/Options/WDM/PWS/MigRob/install.cmd
goto -label ENDWDMPWS

#F5000MW
include -path $BOOTPATH/Options/WDM/PWS/Fronius5000MW/install.cmd
goto -label ENDWDMPWS

#F4500MW
include -path $BOOTPATH/Options/WDM/PWS/FroniusTPS4K5K/install.cmd
goto -label ENDWDMPWS

#ELUD
include -path $BOOTPATH/Options/WDM/PWS/ESABLUD/install.cmd
goto -label ENDWDMPWS

#LPW455M
include -path $BOOTPATH/Options/WDM/PWS/LincolnPW455M/install.cmd
goto -label ENDWDMPWS

#MAUTOAXCESS
include -path $BOOTPATH/Options/WDM/PWS/MillerAA/install.cmd
goto -label ENDWDMPWS

#MDELTAWELD
include -path $BOOTPATH/Options/WDM/PWS/MillerDW/install.cmd
goto -label ENDWDMPWS

#STDIOWELD
include -path $BOOTPATH/Options/WDM/PWS/StdIOWeld/install.cmd
goto -label ENDWDMPWS

#SIMWELD
include -path $BOOTPATH/Options/WDM/PWS/SimWeld/install.cmd
goto -label ENDWDMPWS

#EXTWELD
include -path $BOOTPATH/Options/WDM/PWS/StdIOWeld/install.cmd
goto -label ENDWDMPWS

#ARISTOMIGINT
include -path $BOOTPATH/Options/WDM/PWS/MigRob/install.cmd
goto -label ENDWDMPWS

#NO_POWERSOURCE
echo -text "--> No PowerSource selected..."

#ENDWDMPWS
