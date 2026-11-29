#!/bin/bash
if [ -z "$BGD" ]; then BGD=1 nohup bash "$0" > /root/u3.log 2>&1 & echo BG3_STARTED; exit 0; fi
cd /root || exit 1
echo START $(date)
echo PX
curl -s -m 1800 -T yopinsd_files.tar.gz "https://pixeldrain.com/api/file/yopinsd_files.tar.gz" -o px.json -w "px=%{http_code}\n"
head -c 400 px.json; echo
echo LB
if [ -s yopinsd_files.tar.gz ]; then
curl -s -m 3600 -F "reqtype=fileupload" -F "time=72h" -F "fileToUpload=@yopinsd_files.tar.gz" https://litterbox.catbox.moe/resources/internals/api.php -o lb.txt -w "lb=%{http_code}\n"
head -c 200 lb.txt; echo
fi
echo DONE3 $(date)
