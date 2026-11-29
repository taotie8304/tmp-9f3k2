#!/bin/bash
if [ -z "$BGD" ]; then BGD=1 nohup bash "$0" > /root/u.log 2>&1 & echo BG_STARTED; exit 0; fi
cd /root || exit 1
echo START $(date)
sha256sum yopinsd_db.sql.gz yopinsd_files.tar.gz
curl -s -X POST https://api.gofile.io/accounts -o acc2.json
TOK=$(grep -o '"token":"[^"]*"' acc2.json | head -1 | cut -d'"' -f4)
echo "TOKLEN=${#TOK}"
if [ ${#TOK} -lt 10 ]; then echo NOTOK; cat acc2.json; exit 1; fi
for pair in "yopinsd_db.sql.gz updb.json" "yopinsd_files.tar.gz upfiles.json"; do
  set -- $pair
  F=$1; J=$2
  echo "UPSTART $F $(date +%H%M%S)"
  curl -s -m 5400 -H "Authorization: Bearer $TOK" -F "file=@/root/$F" https://store1.gofile.io/contents/uploadfile -o $J -w "http=%{http_code}\n"
  grep -o '"status":"[^"]*"' $J | head -1
  ID=$(grep -o '"id":"[^"]*"' $J | head -1 | cut -d'"' -f4)
  echo "CID=$ID"
  grep -o '"downloadPage":"[^"]*"' $J | head -1
  if [ -n "$ID" ]; then
    curl -s -H "Authorization: Bearer $TOK" "https://api.gofile.io/contents/$ID?wt=4fd6sg89d7s6" -o l_$J
    grep -o '"link":"[^"]*"' l_$J | head -1
  fi
  echo "UPEND $F $(date +%H%M%S)"
done
echo DONE $(date)
