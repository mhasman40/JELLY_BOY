# Register path for aw GUI
register -type option -description arc -path $BOOTPATH/ArcBase
#
# Make required directories
mkdir -path $HOME/Arc
mkdir -path $HOME/Arc/ConfigTemplates
mkdir -path "../temp/"
#########################################################
# Rapid national Language dependent files (Rapid sys) #
#########################################################
#
register -type elogmes -domain_no 11 -min 400 -max 599 -prepath $BOOTPATH/ArcBase/language/ -postpath /awd_elogtext.xml
register -type elogtitle -prepath $BOOTPATH/ArcBase/language/ -postpath /awd_elogtitles.xml

# Language file for textstrings
setstr -strvar $TMP_ARC -value $BOOTPATH
setstr -strvar $BOOTPATH -value "$TMP_ARC/ArcBase"
include -path "$RELEASE/system/instlang.cmd"
setstr -strvar $BOOTPATH -value "$TMP_ARC"
#
#######################################
# National Language Independent files #
#######################################
#
# Rapid : cfg (Rapid programming rules)
config -filename $BOOTPATH/ArcBase/config/MMC/awmmc.cfg -domain MMC -replace
config -filename $BOOTPATH/ArcBase/config/MMC/cMecComm.cfg -domain MMC -replace -internal
#
# IEH :
echo -text "Adding Integrated Error handler ..."
config -filename $BOOTPATH/ArcBase/config/MMC/awErrHndmmc.cfg -domain MMC -replace
config -filename $BOOTPATH/ArcBase/config/SYS/awNoSimPrompt.cfg -domain SYS -replace
#
# EIO   : cfg (definitions & configurations)
#config -filename $BOOTPATH/ArcBase/config/EIO/aweio.cfg -domain EIO
config -filename $BOOTPATH/ArcBase/config/EIO/aweioMMC.cfg -domain EIO -replace -internal



