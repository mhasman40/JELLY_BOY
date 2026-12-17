fileexist -path $BOOTPATH/language/$LANG/prodmon_text.xml -label INSTALL_FILE
goto -label END
#INSTALL_FILE
echo -text "Installing prodmon_text.xml"
text -filename $BOOTPATH/language/$LANG/prodmon_text.xml -package $LANG
#END
