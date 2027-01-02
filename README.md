# CSC 4726 Final Project - Mini Office Server

## Student Information
- Name: Fahim Ahmad
- Registration Number: 2212361
- Section: BSCS-Elective (D)
- N: 361
- Course: CSC 4726 Systems and Network Administration
- Semester: Fall 2026

## Project Overview
This project sets up a small office server on Ubuntu (WSL2) with two teams, Sales and HR. Each team has its own group, users, and shared folder. It also covers file permissions, access control, compressed backups, cron jobs, and restoring deleted files.

## Script 1: setup.sh
`setup.sh` creates the `sales361` and `hr361` groups, adds the four users (`ali361`, `sara361`, `omar361`, `zara361`) with home folders, and sets up `/srv/sales361`, `/srv/hr361`, and `/srv/backups` with the right owners and permissions. It checks if groups and users already exist first, so running it twice is safe.

```bash
sudo ./setup.sh 361
```

## Script 2: backup.sh
`backup.sh` makes a compressed `.tar.gz` backup of a team folder inside `/srv/backups` using today's date. It stops with a message if no team name is given or if the folder does not exist.

```bash
sudo ./backup.sh sales361
sudo ./backup.sh hr361
```

## Cron Jobs
Both jobs are set in root's crontab and saved in `crontab.txt`:

```cron
30 2 * * * /home/moonh/csc4726-final-2212361/backup.sh sales361
30 2 * * * /home/moonh/csc4726-final-2212361/backup.sh hr361
```

These run every night at 2:30 AM to back up both team folders automatically. They run as root because normal users cannot open the team folders or `/srv/backups`.

## Security and Permissions
- Team folders are owned by `root` with their team group and mode `2770`.
- The setgid bit keeps new files in the team's group.
- Users from one team cannot open the other team's folder.
- `/srv/backups` is mode `700`, so only root can access it.

## On a Real Office Server
On a real office server, I would follow the 3-2-1 rule: keep 3 copies of the data on 2 different storage types, with 1 copy off-site like in the cloud. I would also encrypt backups, clean up old files automatically, check logs for failed cron jobs, and test restores regularly.

## Technologies Used
- Ubuntu WSL2
- Bash scripting
- Linux users, groups, and permissions
- tar and gzip
- Cron
- Git and GitHub
