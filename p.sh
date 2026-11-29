#!/bin/bash
echo ==LOCAL_CBECHK==
curl -s -D- -o /dev/null "http://127.0.0.1:8888/cbechk"
echo ==LOCAL_CBECHK_Q==
curl -s -D- -o /dev/null "http://127.0.0.1:8888/cbechk?probe=zzq6621"
echo ==LOCAL_ROOT==
curl -s -D- -o /dev/null "http://127.0.0.1:8888/"
echo ==HAIRPIN_CBECHK==
curl -s -m 10 -D- -o /dev/null "http://156.225.30.106:8888/cbechk"
echo ==VERSION==
cat /www/server/panel/data/version.pl 2>/dev/null; echo
echo ==LIMITIP==
cat /www/server/panel/data/limitip.conf 2>/dev/null; echo
echo ==DATAFILES==
ls /www/server/panel/data | grep -iE 'domain|bind|ssl|ip' 
echo ==ERRLOG==
tail -n 15 /www/server/panel/logs/error.log 2>/dev/null
echo ==ENDP==
