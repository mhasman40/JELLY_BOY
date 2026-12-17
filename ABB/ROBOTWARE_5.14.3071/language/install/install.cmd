# Install.cmd script for text files
#

# Rapid Language Text Registration
include -path "$RELEASE/system/instlang.cmd"


# Elog Language Text Registration
register -new -type elogtext -file elogtext_registry.xml
register -type elogmes -domain_no 1 -min 2 -max 173 -prepath $BOOTPATH/../ -postpath /Controller/Elog/opr_elogtext_1.xml
register -type elogmes -domain_no 1 -min 174 -max 1229 -prepath $BOOTPATH/../ -postpath /Controller/Elog/opr_elogtext_2.xml
register -type elogmes -domain_no 1 -min 1230 -max 2514 -prepath $BOOTPATH/../ -postpath /Controller/Elog/opr_elogtext_3.xml
register -type elogmes -domain_no 2 -min 10 -max 177 -prepath $BOOTPATH/../ -postpath /Controller/Elog/sys_elogtext_1.xml
register -type elogmes -domain_no 2 -min 178 -max 290 -prepath $BOOTPATH/../ -postpath /Controller/Elog/sys_elogtext_2.xml
register -type elogmes -domain_no 2 -min 291 -max 470 -prepath $BOOTPATH/../ -postpath /Controller/Elog/sys_elogtext_3.xml
register -type elogmes -domain_no 2 -min 471 -max 620 -prepath $BOOTPATH/../ -postpath /Controller/Elog/sys_elogtext_4.xml
register -type elogmes -domain_no 3 -min 1810 -max 4101 -prepath $BOOTPATH/../ -postpath /Controller/Elog/hw_elogtext_1.xml
register -type elogmes -domain_no 3 -min 4200 -max 7076 -prepath $BOOTPATH/../ -postpath /Controller/Elog/hw_elogtext_2.xml
register -type elogmes -domain_no 3 -min 7077 -max 7246 -prepath $BOOTPATH/../ -postpath /Controller/Elog/hw_elogtext_3.xml
register -type elogmes -domain_no 3 -min 7247 -max 9418 -prepath $BOOTPATH/../ -postpath /Controller/Elog/hw_elogtext_4.xml
register -type elogmes -domain_no 3 -min 9419 -max 9531 -prepath $BOOTPATH/../ -postpath /Controller/Elog/hw_elogtext_5.xml
register -type elogmes -domain_no 4 -min 1 -max 104 -prepath $BOOTPATH/../ -postpath /Controller/Elog/arl_elogtext_1.xml
register -type elogmes -domain_no 4 -min 105 -max 253 -prepath $BOOTPATH/../ -postpath /Controller/Elog/arl_elogtext_2.xml
register -type elogmes -domain_no 4 -min 254 -max 566 -prepath $BOOTPATH/../ -postpath /Controller/Elog/arl_elogtext_3.xml
register -type elogmes -domain_no 4 -min 567 -max 705 -prepath $BOOTPATH/../ -postpath /Controller/Elog/arl_elogtext_4.xml
register -type elogmes -domain_no 4 -min 706 -max 1002 -prepath $BOOTPATH/../ -postpath /Controller/Elog/arl_elogtext_5.xml
register -type elogmes -domain_no 4 -min 1003 -max 1467 -prepath $BOOTPATH/../ -postpath /Controller/Elog/arl_elogtext_6.xml
register -type elogmes -domain_no 4 -min 1468 -max 1572 -prepath $BOOTPATH/../ -postpath /Controller/Elog/arl_elogtext_7.xml
register -type elogmes -domain_no 4 -min 1573 -max 1688 -prepath $BOOTPATH/../ -postpath /Controller/Elog/arl_elogtext_8.xml
register -type elogmes -domain_no 4 -min 1690 -max 1797 -prepath $BOOTPATH/../ -postpath /Controller/Elog/arl_elogtext_9.xml
register -type elogmes -domain_no 5 -min 21 -max 172 -prepath $BOOTPATH/../ -postpath /Controller/Elog/moc_elogtext_1.xml
register -type elogmes -domain_no 5 -min 173 -max 267 -prepath $BOOTPATH/../ -postpath /Controller/Elog/moc_elogtext_2.xml
register -type elogmes -domain_no 5 -min 268 -max 350 -prepath $BOOTPATH/../ -postpath /Controller/Elog/moc_elogtext_3.xml
register -type elogmes -domain_no 5 -min 351 -max 439 -prepath $BOOTPATH/../ -postpath /Controller/Elog/moc_elogtext_4.xml
register -type elogmes -domain_no 7 -min 1001 -max 1229 -prepath $BOOTPATH/../ -postpath /Controller/Elog/io_elogtext_1.xml
register -type elogmes -domain_no 7 -min 1230 -max 1352 -prepath $BOOTPATH/../ -postpath /Controller/Elog/io_elogtext_2.xml
register -type elogmes -domain_no 7 -min 1353 -max 1442 -prepath $BOOTPATH/../ -postpath /Controller/Elog/io_elogtext_3.xml
register -type elogmes -domain_no 7 -min 1443 -max 1522 -prepath $BOOTPATH/../ -postpath /Controller/Elog/io_elogtext_4.xml
register -type elogmes -domain_no 8 -min 1 -max 3 -prepath $BOOTPATH/../ -postpath /Controller/Elog/usr_elogtext_1.xml
register -type elogmes -domain_no 10 -min 0 -max 0 -prepath $BOOTPATH/../ -postpath /Controller/Elog/int_elogtext_1.xml
register -type elogmes -domain_no 11 -min 4800 -max 4814 -prepath $BOOTPATH/../ -postpath /Controller/Elog/miscproc_elogtext_1.xml
register -type elogmes -domain_no 12 -min 1 -max 12 -prepath $BOOTPATH/../ -postpath /Controller/Elog/cfg_elogtext_1.xml
register -type elogmes -domain_no 15 -min 330 -max 330 -prepath $BOOTPATH/../ -postpath /Controller/Elog/rapid_elogtext_1.xml
register -type elogtitle -prepath $BOOTPATH/../ -postpath /Controller/Elog/domain_elogtitles.xml
register -type elogdomain -prepath $BOOTPATH/../ -postpath /Controller/Elog/elog_domains.xml


# UAS Text Language Registration
register -new -type uastext -file uastext_registry.xml
register -type uastext -domain "Builtin" -prepath $BOOTPATH/../ -postpath /Controller/uas/uastext.xml

# Cfg Text Language Registration
# Clear the registry file
register -new -type cfgtext -file cfgtext_registry.xml
# Note: Domains must match RobAPI's domains
#
getkey -id "PSCOption" -var 10 -strvar $ANSWER -errlabel NO_SAFEMOVE
ifstr -strvar $ANSWER -value "PREMIUM" -label SAFEMOVE
#NO_SAFEMOVE
register -type cfgtext -domain EIO -prepath $BOOTPATH/../ -postpath /Controller/Cfg/cir_eio_cfgtext.xml
goto -label NEXT
#SAFEMOVE
register -type cfgtext -domain EIO -prepath $BOOTPATH/../ -postpath /Controller/Cfg/cir_eio_sm_cfgtext.xml
#NEXT

register -type cfgtext -domain EIO -prepath $BOOTPATH/../ -postpath /Controller/Cfg/eio_cfgtext.xml
register -type cfgtext -domain SIO -prepath $BOOTPATH/../ -postpath /Controller/Cfg/sio_cfgtext.xml
register -type cfgtext -domain SYS -prepath $BOOTPATH/../ -postpath /Controller/Cfg/cir_sys_cfgtext.xml
register -type cfgtext -domain MOC -prepath $BOOTPATH/../ -postpath /Controller/Cfg/moc_cfgtext.xml
register -type cfgtext -domain MMC -prepath $BOOTPATH/../ -postpath /Controller/Cfg/cir_mmc_cfgtext.xml

getkey -id "MT" -var 10 -strvar $ANSWER -errlabel ST
goto -label END_ST
#ST
register -type cfgtext -domain SYS -prepath $BOOTPATH/../ -postpath /Controller/Cfg/cir_sys_st_cfgtext.xml
#END_ST

# Devices Text Language registration
register -type devices_text -prepath $BOOTPATH/../ -postpath /Controller/devices/SYS_devices_text.xml

goto -label NO_ERROR
#ERROR
echo -text "Error during installation of language: $LANG!"
#NO_ERROR
