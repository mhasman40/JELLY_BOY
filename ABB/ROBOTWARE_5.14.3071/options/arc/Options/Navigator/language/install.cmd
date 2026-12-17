fileexist -path $BOOTPATH/language/$LANG/navig_text.xml -label INSTALL_FILE
goto -label END
#INSTALL_FILE
echo -text "Installing navig_text.xml"
text -filename $BOOTPATH/language/$LANG/navig_text.xml -package $LANG
#END
