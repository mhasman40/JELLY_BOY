fileexist -path $BOOTPATH/language/$LANG/wdm_text.xml -label INSTALL_FILE
goto -label END
#INSTALL_FILE
echo -text "Installing wdm_text.xml"
text -filename $BOOTPATH/language/$LANG/wdm_text.xml -package $LANG
#END
