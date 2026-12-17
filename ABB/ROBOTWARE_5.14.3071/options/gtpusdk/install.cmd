# Install.cmd script for options in IRC5 
# Option FlexPendant Interface
echo -text ""
echo -text "Installing FlexPendant Interface"
register -type option -description gtpuSDK -path $BOOTPATH

# CAB   : cfg (definitions & configurations)
config -filename $BOOTPATH/ScreenMakerSys.cfg -domain SYS
config -filename $BOOTPATH/ScreenMakerMmc.cfg -domain MMC

echo -text ""
echo -text "Done installing FlexPendant Interface"
echo -text ""
