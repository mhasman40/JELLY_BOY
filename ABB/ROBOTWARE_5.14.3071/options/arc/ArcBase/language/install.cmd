fileexist -path $BOOTPATH/language/$LANG/arc_text.xml -label INSTALL_FILE
goto -label END
#INSTALL_FILE
echo -text "Installing arc_text.xml"
text -filename $BOOTPATH/language/$LANG/arc_text.xml -package $LANG
#END
