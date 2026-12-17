################################################################################
#
#  $Revision: 1.0 $
#
# MODIFICATIONS
#
# Revision 1.0 20050914 Initial revision
#
echo -text "Installing WeldGuide MultiPass..."
#
#AWC
setvar -var 10 -value 0
getkey -id "AWC" -var 10 -strvar $ANSWER -errlabel AWC_AND_MULTIPASS
goto -strvar $ANSWER
#YES
echo -text "WeldGuide already installed, only Multipass installation needed."
include -path $BOOTPATH/Options/AWC/MultiPass/install_multipass.cmd
goto -label END_LABEL
#AWC_AND_MULTIPASS
echo -text "WeldGuide not selected, so both WeldGuide & WeldGuide MultiPass is installed..."
include -path $BOOTPATH/Options/AWC/install.cmd
include -path $BOOTPATH/Options/AWC/MultiPass/install_multipass.cmd
#END_LABEL
echo -text "WeldGuide MultiPass installation complete."

