if -var 57 -value 10 -label END_LABEL
echo -text "Installing Continuos Application Platform option"

register -type elogmes -domain_no 11 -min 0 -max 199 -prepath $BOOTPATH/language/ -postpath /cap_elogtext.xml
register -type elogtitle -prepath $BOOTPATH/language/ -postpath /cap_elogtitles.xml

config -filename $BOOTPATH/cap_system.cfg -domain SYS  -internal
config -filename $BOOTPATH/rlcap.cfg -domain MMC

append -from $BOOTPATH/opt_cap.cmd -to $INTERNAL/opt_l2.cmd

ifvc -label VC_POWERPACK
goto -label OPTICAL

#VC_POWERPACK
echo -text "--> Installing CAP support for ArcWeldPP ..."
xcopy -from $BOOTPATH/RS/* -to $HOME/RS -create_dest_dir

#OPTICAL
setvar -var 10 -value 0
getkey -id "OptTrack" -var 10 -strvar $ANSWER -errlabel CAPLTC
goto -strvar $ANSWER
#YES
include -path $BOOTPATH/../si/install.cmd
goto -label ENDLTC
#NO

#CAPLTC
setvar -var 10 -value 0
getkey -id "CapTrack" -var 10 -strvar $ANSWER -errlabel ENDLTC
goto -strvar $ANSWER
#YES
include -path $BOOTPATH/../si/install.cmd
goto -label ENDLTC
#NO

#ENDLTC
setvar -var 57 -value 10
#END_LABEL

