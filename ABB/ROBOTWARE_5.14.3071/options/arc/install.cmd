# Install.cmd script for EasyArc on IRC5 /heje 040601
#
################################################################################
#
#  $Revision: 1.0 $
#
# MODIFICATIONS
# Revision 1.0  2004-06-01 Initial revision
#
#
################################################################################
#
if -var 70 -value 10 -label END_LABEL
echo -text "Installing EasyArc Product Group..."

# Install mandatory components
include -path $BOOTPATH/ArcBase/install.cmd

# Checking to see if WDM is selected. If so load ProdMon...
setvar -var 10 -value 0
getkey -id "WDM" -var 10 -strvar $ANSWER -errlabel PRODMON
goto -strvar $ANSWER

#PRODMON
setvar -var 10 -value 0
getkey -id "ProductionMonitoring" -var 10 -strvar $ANSWER -errlabel POWERSOURCE
goto -strvar $ANSWER
#YES
echo -text "Installing Production Monitor Base..."
#   Production Monitoring Base 
include -path $BOOTPATH/Options/ProdMon/install.cmd
#   Production Monitoring for Arc
include -path $BOOTPATH/ArcBase/install_arcpm.cmd
echo -text "Production Monitor Base Installed."

goto -label POWERSOURCE

#POWERSOURCE
setvar -var 10 -value 0
getkey -id "PowerSource" -var 10 -strvar $ANSWER -errlabel NO_POWERSOURCE
goto -strvar $ANSWER

#NO_POWERSOURCE
echo -text "--> No PowerSource selected..."
#, installing Basic Arc + instructions..."
include -path $BOOTPATH/WeldEquip/PWS/StdIOWeld/install.cmd
goto -label OPTTRACK

#RPB
include -path $BOOTPATH/WeldEquip/PWS/StdIOWeld/install.cmd
goto -label OPTTRACK

#ARCITEC
include -path $BOOTPATH/WeldEquip/PWS/Arcitec/install.cmd
goto -label OPTTRACK

#MIGROB
include -path $BOOTPATH/WeldEquip/PWS/MigRob/install.cmd
goto -label OPTTRACK

#ARISTOMIGINT
include -path $BOOTPATH/WeldEquip/PWS/AMigInt/install.cmd
goto -label OPTTRACK

#F5000MW
echo -text "--> Old F5000MWN selected, installing StandardIOWelder ..."
include -path $BOOTPATH/WeldEquip/PWS/StdIOWeld/install.cmd
goto -label OPTTRACK

#F4500MW
echo -text "--> New F4500MWN selected, installing FroniusTPS4K5K ..."
include -path $BOOTPATH/WeldEquip/PWS/FroniusTPS4K5K/install.cmd
goto -label OPTTRACK

#ELUD
include -path $BOOTPATH/WeldEquip/PWS/ESABLUD/install.cmd
goto -label OPTTRACK

#LPW455M
include -path $BOOTPATH/WeldEquip/PWS/LincolnPW455M/install.cmd
goto -label OPTTRACK

#MAUTOAXCESS
include -path $BOOTPATH/WeldEquip/PWS/MillerAA/install.cmd
goto -label OPTTRACK

#MDELTAWELD
include -path $BOOTPATH/WeldEquip/PWS/MillerDW/install.cmd
goto -label OPTTRACK

#STDIOWELD
include -path $BOOTPATH/WeldEquip/PWS/StdIOWeld/install.cmd
goto -label OPTTRACK

#SIMWELD
include -path $BOOTPATH/WeldEquip/PWS/SimWeld/install.cmd
goto -label EXTWELD

#EXTWELD
echo -text "Installing Basic Arc, EquipmentClass must be installed by external option.."
goto -label OPTTRACK

#OPTTRACK
setvar -var 10 -value 0
getkey -id "OptTrack" -var 10 -strvar $ANSWER -errlabel TSC
goto -strvar $ANSWER
#YES
include -path $BOOTPATH/Options/OptTrackEquip/SR/install.cmd
goto -label TSC

#TSC
setvar -var 10 -value 0
getkey -id "TorchSC" -var 10 -strvar $ANSWER -errlabel SMARTAC
goto -strvar $ANSWER

#TC96
include -path $BOOTPATH/Options/TorchClean/install_tc96.cmd
goto -label SMARTAC

#TC97
include -path $BOOTPATH/Options/TorchClean/install_tc97.cmd
goto -label SMARTAC

#TC2000
include -path $BOOTPATH/Options/TorchClean/install_tc2000.cmd
goto -label SMARTAC

#SMARTAC
setvar -var 10 -value 0
getkey -id "SmarTac" -var 10 -strvar $ANSWER -errlabel BULLSEYE
goto -strvar $ANSWER
#YES
include -path $BOOTPATH/Options/SmarTac/install.cmd
goto -label BULLSEYE

#BULLSEYE
setvar -var 10 -value 0
getkey -id "BullsEye" -var 10 -strvar $ANSWER -errlabel NAVIGATOR
goto -strvar $ANSWER
#YES
include -path $BOOTPATH/Options/BullsEye/install.cmd
goto -label NAVIGATOR

#NAVIGATOR
setvar -var 10 -value 0
getkey -id "Navigator" -var 10 -strvar $ANSWER -errlabel AWC
goto -strvar $ANSWER
#YES
echo -text "Installing Navigator..."
include -path $BOOTPATH/Options/Navigator/install.cmd
echo -text "Navigator Installed."
goto -label AWC

#AWC
setvar -var 10 -value 0
getkey -id "AWC" -var 10 -strvar $ANSWER -errlabel AWC_MULTIPASS
goto -strvar $ANSWER
#YES
include -path $BOOTPATH/Options/AWC/install.cmd
goto -label AWC_MULTIPASS

#AWC_MULTIPASS
setvar -var 10 -value 0
getkey -id "AWCMP" -var 10 -strvar $ANSWER -errlabel WDM
goto -strvar $ANSWER
#YES
include -path $BOOTPATH/Options/AWC/MultiPass/install.cmd
goto -label WDM

#WDM
setvar -var 10 -value 0
getkey -id "WDM" -var 10 -strvar $ANSWER -errlabel END_LABEL
goto -strvar $ANSWER
#YES
include -path $BOOTPATH/Options/WDM/install.cmd
goto -label END_LABEL

#
#END_LABEL
echo -text "EasyArc Product Group installation complete."
setvar -var 70 -value 10
