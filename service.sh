#!/system/bin/sh

MODDIR=${0%/*}

sleep 5

setprop service.adb.tcp.port 5555

stop adbd
sleep 2
start adbd

exit 0