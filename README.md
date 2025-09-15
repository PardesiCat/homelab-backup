## My homelab backup script for my personal usage

before usage need to generate the restic init first by

```copy
restic -r /home/myusername/BACKUPS/RESTIC init
```
> Configs and init configs must be set in main script

### Cronjob every nigh 12.30 am

```copy
30 0 * * * /home/myusername/BACKUPS/SCRIPTS/catbackup.sh
```
