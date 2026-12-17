fileexist -path $BOOTPATH/language/$LANG/fron_text.xml -label INSTALL_FILE
goto -label END
#INSTALL_FILE
echo -text "Installing fron_text.xml"
text -filename $BOOTPATH/language/$LANG/fron_text.xml -package $LANG
#END
