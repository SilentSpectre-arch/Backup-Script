# 💾 Backup-Script

A Bash script to create compressed backups of directories with automatic cleanup of old backup files

## Features

- Create backups of any directory
- Compress backups using `gzip `
- Generate timestamped backup filenames
- Automatically create the backup directory if it doesn't exist
- Remove old backup files after 30 days
- Interactive user input for source and backup directories

## Usage

```bash
chmod 755 backup.sh
./backup.sh
```

Follow the prompts:

```text
Enter source directory:
Enter backup directory:
```

## Example Output

```text
amir@cyborg:~/Projects/Backup-script$ ./backup.sh 
Enter source directory:/home/amir/Projects
Enter Backup directory:home/amir/backups
Backup process....
*********
tar: Removing leading `/' from member names
The backup operation successfull

The backup file is valid for 30 days and will be automatically deletedafterward
```

## Tech Stack

- Bash Shell Scripting
- GNU tar
- Linux Command Line Utilities

## Project Structure

```text
Backup-script/
|---- backup.sh
|---- README.md
|---- LICENSE
```

## Notes

- Designed for linux systems.
- Backups are compressed in `.tar.gz` format.
- The backup directory is created automatically if it does not exist.
- Old backups are removed after 30 days

## Author

Made with ❤️ for Linux system administration.