#!/bin/bash


Usage=$( df -h / | awk 'NR==2{print $5}' | sed 's/%//')

#Usage=80 Boundary Testing،
#Usage=90 Boundary Testing،
#Usage="" Boundary Testing،
#Usage="abc"


threshold=80

if [[ ! "$Usage" =~ ^[0-9]+$ ]]
then
        echo "Error: Invalid disk usage" | tee -a /root/juneor-script/disk_monitor.log
    exit 2
fi

if [ "$Usage" -gt "$threshold" ]
then
        echo
        echo "$(date +%m-%d-%y_%H_%M_%S)" | tee -a /root/juneor-script/disk_monitor.log
        echo "Disk Usage: $Usage%" | tee -a /root/juneor-script/disk_monitor.log
        echo "Status: Warning" | tee -a /root/juneor-script/disk_monitor.log



else
        echo "$(date +%m-%d-%y_%H_%M_%S)" | tee -a /root/juneor-script/disk_monitor.log
       echo "Disk Usage: $Usage%" | tee -a /root/juneor-script/disk_monitor.log
       echo "Status: Normal"  | tee -a /root/juneor-script/disk_monitor.log

fi

