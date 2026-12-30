#!/bin/bash

if [ $# -eq 0 ]; then
echo "Usage: sudo ./backup.sh team"
exit 1
fi

team="$1"

folder="/srv/$team"

tar_command="tar"

if [ -x /usr/local/bin/tar-wsl1 ]; then
tar_command="/usr/local/bin/tar-wsl1"
fi

if [ -d "$folder" ]; then
backup="/srv/backups/${team}_$(date +%F).tar.gz"

if "$tar_command" -czf "$backup" "$folder"; then
	echo "Backup saved to $backup"   

else
 exit 1
fi

else
    echo "$folder does not exist"
    exit 1
fi
