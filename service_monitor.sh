#!/bin/bash

services=(sshd httpd nginx)
time=$(date +%m-%d-%y_%H_%M_%S)
argument=$1
exit_code=0
admin_group="admin"
log_file="/var/log/service_monitor.log"

# Validate argument
if [ $# -ne 1 ]
then
        echo "Usage: $0 status|recover"
        exit 2
fi

if [ "$argument" != status ] && [ "$argument" != recover ]
then
        echo "Invalid argument. Use status or recover."
        exit 2
fi

# Check administrative privileges
if [ "$argument" == recover ]
then
        if ! id -nG | grep -qw "$admin_group"
        then
                echo "Access denied. You are not an admin."
                exit 2
        fi

        if ! sudo -v
        then
                echo "Sudo authentication failed."
                exit 2
        fi
fi

for i in "${services[@]}"
do
        if [ "$argument" == status ]
        then
                systemctl status "$i" --no-pager || exit_code=1
        fi

        if [ "$argument" == recover ]
        then
                check=$(systemctl show "$i" -p LoadState --value)

                if [ "$check" == not-found ]
                then
                        echo "$time | $i | NOT FOUND" | sudo tee -a "$log_file"
                        exit_code=2

                else
                        if systemctl is-active "$i" &> /dev/null
                        then
                                echo "$time | $i | RUNNING" | sudo tee -a "$log_file"

                        else
                                echo "$time | $i | STOPPED" | sudo tee -a "$log_file"

                                if sudo systemctl start "$i" --no-ask-password &> /dev/null
                                then
                                        echo "$time | $i | SUCCESS" | sudo tee -a "$log_file"

                                else
                                        echo "$time | $i | FAILED TO START" | sudo tee -a "$log_file"
                                        exit_code=2
                                fi
                        fi
                fi
        fi
done

exit "$exit_code"