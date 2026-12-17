# Install script for RW5.0 DeviceNet Master/Slave Dual option

echo -text "Installing DeviceNet Master/Slave..."
config -filename  $BOOTPATH/dn_single.cfg -domain EIO
config -filename  $BOOTPATH/dn_dual.cfg -domain EIO
append -from $BOOTPATH/dnopt_single.cmd -to $INTERNAL/opt_l0.cmd
append -from $BOOTPATH/dnopt_dual.cmd -to $INTERNAL/opt_l0.cmd
append -from $BOOTPATH/dnopt_last.cmd -to $INTERNAL/opt_l0.cmd
echo -text "...done"
