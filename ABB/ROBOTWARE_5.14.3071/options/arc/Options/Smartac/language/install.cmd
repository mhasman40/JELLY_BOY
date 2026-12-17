fileexist -path $BOOTPATH/language/$LANG/smtc_text.xml -label INSTALL_FILE
goto -label END
#INSTALL_FILE
echo -text "Installing smtc_text.xml"
text -filename $BOOTPATH/language/$LANG/smtc_text.xml -package $LANG
#END
