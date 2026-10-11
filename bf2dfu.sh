#!/bin/bash
SER_DEV=/dev/ttyACM0
SER_BAUD=115200
stty -F $SER_DEV $SER_BAUD raw
echo  -ne '####\r\n' > $SER_DEV
#cat $SER_DEV > /dev/tty
read -r cline < $SER_DEV 
echo "$cline"
echo  -ne 'dfu\r\n' > $SER_DEV
read -r cline < $SER_DEV 
echo "$cline"
source ./dfuf.sh $1
