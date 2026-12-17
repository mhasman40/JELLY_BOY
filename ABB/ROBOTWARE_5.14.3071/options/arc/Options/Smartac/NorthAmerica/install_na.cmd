#
echo -text "SmarTac - Standard Configuration"
#
register -type cfgrules -domain PROC -prepath $BOOTPATH/Options/SmarTac/NorthAmerica/rules/ -postpath smtcna_cfgrules.xml
register -type cfgtext -domain PROC -prepath $BOOTPATH/Options/SmarTac/NorthAmerica/language/ -postpath /smtcna_cfgtext.xml
invoke -entry cfg_create_proc_types_from_xml_def -strarg "smtcna_cfgrules" -nomode
