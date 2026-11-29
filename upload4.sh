#!/bin/bash
cd /root || exit 1
sha256sum yopinsd_db.sql.gz yopinsd_files.tar.gz > sums.txt
curl -s -m 300 -F "reqtype=fileupload" -F "time=72h" -F "fileToUpload=@yopinsd_db.sql.gz" https://litterbox.catbox.moe/resources/internals/api.php
echo
curl -s -m 120 -F "reqtype=fileupload" -F "time=72h" -F "fileToUpload=@sums.txt" https://litterbox.catbox.moe/resources/internals/api.php
echo
