#!/bin/bash

if [ $# -eq 0 ]; then
echo "Usage: sudo ./setup.sh N"
exit 1
fi

N="$1"

for group in "sales$N" "hr$N"; do
if getent group "$group" > /dev/null; then
echo "$group already exists"

else
groupadd "$group"
fi

done

for user in "ali$N" "sara$N" "omar$N" "zara$N"; do
if id "$user" > /dev/null 2>&1; then
echo "$user already exists"

else
useradd -m "$user"
fi

if [ "$user" = "ali$N" ] || [ "$user" = "sara$N" ]; then
group="sales$N"

else
group="hr$N"
fi

if id "$user" | grep -w "$group" > /dev/null; then
echo "$user is already in $group"

else
usermod -aG "$group" "$user"
fi

done

for group in "sales$N" "hr$N"; do
folder="/srv/$group"
if [ -d "$folder" ]; then
echo "$folder already exists"

else
mkdir -p "$folder"
chown root:"$group" "$folder"
chmod 2770 "$folder"
fi

done

if [ -d /srv/backups ]; then
echo "/srv/backups already exists"

else
    mkdir -p /srv/backups
    chown root:root /srv/backups
    chmod 700 /srv/backups
fi
echo "Office setup complete"
