#
echo -text "SmarTac - PIB Configuration"
#
register -type cfgrules -domain PROC -prepath $BOOTPATH/Options/SmarTac/European/rules/ -postpath smtceu_cfgrules.xml
register -type cfgtext -domain PROC -prepath $BOOTPATH/Options/SmarTac/European/language/ -postpath /smtceu_cfgtext.xml
invoke -entry cfg_create_proc_types_from_xml_def -strarg "smtceu_cfgrules" -nomode
