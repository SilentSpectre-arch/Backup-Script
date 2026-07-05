#!/bin/bash

read -p "Enter source directory:" SOURCE

read -p "Enter Backup directory:" BACKUP_DIR

DATE=$(date +%Y-%m-%d)

FILE_NAME="backup-$DATE.tar.gz"

if [ ! -d "$SOURCE" ];then
	echo "Error: Directory does not exist"
	exit 1
else
	mkdir -p "$BACKUP_DIR"
	
	echo "Backup process...."

	echo "*********"
	
	tar -czf "$BACKUP_DIR/$FILE_NAME" "$SOURCE"
	
	find "$BACKUP_DIR" -name "*.tar.gz" -mtime +30 -delete
	
	echo "The backup operation successfull"

	echo 

	echo "The backup file is valid for 30 days and will be automatically deletedafterward"

	exit 0
fi

	
