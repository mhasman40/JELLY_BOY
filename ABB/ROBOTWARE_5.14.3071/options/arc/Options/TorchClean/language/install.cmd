fileexist -path $BOOTPATH/language/$LANG/tc_text.xml -label INSTALL_FILE
goto -label END
#INSTALL_FILE
echo -text "Installing tc_text.xml"
text -filename $BOOTPATH/language/$LANG/tc_text.xml -package $LANG
#END
