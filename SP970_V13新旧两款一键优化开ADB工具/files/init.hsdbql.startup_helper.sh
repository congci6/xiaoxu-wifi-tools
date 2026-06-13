#!/system/bin/sh

mkdir /sdcard/.startup/ > /dev/null
mkdir /sdcard/.startup/logs/ > /dev/null
mkdir /sdcard/.startup/shell/ > /dev/null
for i in /sdcard/.startup/shell/*.sh; do (if [ -r $i ]; then sh $i; fi)& done;wait;
