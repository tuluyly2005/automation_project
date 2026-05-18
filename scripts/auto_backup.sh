
#!/bin/bash

# Khai báo đường dẫn project
PROJECT_DIR=~/automation_project

# Thư mục data
DATA_DIR=$PROJECT_DIR/data

# Thư mục backup
BACKUP_DIR=$PROJECT_DIR/backups

# Thư mục log
LOG_DIR=$PROJECT_DIR/logs

# File log
LOG_FILE=$LOG_DIR/backup.log

# Lấy thời gian hiện tại
TIME=$(date +"%Y-%m-%d_%H-%M")

# Thời gian ghi log
DATE_LOG=$(date +"%Y-%m-%d %H:%M:%S")

# Kiểm tra thư mục backup có tồn tại không
if [ ! -d "$BACKUP_DIR" ]; then

    # Nếu chưa có thì tạo
    mkdir -p "$BACKUP_DIR"

    echo "Da tao thu muc backups"

else

    # Nếu đã tồn tại
    echo "Thu muc backups da ton tai"

fi

# Tạo tên file backup
BACKUP_FILE="data_backup_$TIME.tar.gz"

# Nén thư mục data
tar -czf $BACKUP_DIR/$BACKUP_FILE $DATA_DIR

# Kiểm tra backup thành công hay không
if [ $? -eq 0 ]; then

    STATUS="Thanh cong"

else

    STATUS="That bai"

fi

# Kiểm tra Internet
ping -c 1 google.com > /dev/null 2>&1

# Kiểm tra kết quả ping
if [ $? -eq 0 ]; then

    NETWORK_STATUS="Co Internet"

    echo "Internet dang hoat dong"

else

    NETWORK_STATUS="Khong co Internet"

    echo "Khong co ket noi mang"

fi

# Ghi log
echo "==========================" >> $LOG_FILE

echo "Thoi gian: $DATE_LOG" >> $LOG_FILE

echo "File backup: $BACKUP_FILE" >> $LOG_FILE

echo "Trang thai backup: $STATUS" >> $LOG_FILE

echo "Trang thai mang: $NETWORK_STATUS" >> $LOG_FILE
