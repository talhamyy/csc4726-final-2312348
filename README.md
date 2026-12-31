#MINI OFFICE SERVER

CSC-4726 Systems & Network Administration

Name: TalhaKhan
Reg ID: 2312348
Section: OPEN C
N: 348

## For Setup.sh
The script basically creates the sales and HR groups, their users, shared firectories and backup directory.
It also keep a check on existing accounts and directories for a safe run again
CMD: 
sudo ./setups.sh 348


## For Backup.sh
The script creates a backup of team directly, compressed in size. Gets saved in /srv/backups with the latest date
CMD:
sudo ./backup.sh sales 348


## For CRON Schedule
30 2 * * * /home/talha/csc4726-final-2312348/backup.sh sales348
30 2 * * * /home/talha/csc4726-final-2312348/backup.sh hr348

Both jobs run every day at 2:30 AM using root's crontab.


## Enivronemnt
I had to use WSL1 becuase hardware virtualization is disabled/blocked on my laptop, so I used 'sudo service cron start' to start CRON.
Due to a GNU Tar compatibility issue on Ubuntu 26.04 with WSL1, I used a compatible GNU Tar executable from Ubuntu 24.04 at /usr/local/bin/tar-wsl1.
Moreover, the backup script uses standard tar when this compatible executable is not available.


## For real life server improvement
On a real server, I would follow the 3-2-1 backup rule. I will keep a backup on separate storage and another copy off-site.
I would restrict script modification to administrators and regularly test backup restoration.
