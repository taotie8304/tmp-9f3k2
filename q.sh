#!/bin/bash
echo ==BTVER==
cat /www/server/panel/data/version.pl 2>/dev/null; echo
ls /www/server/panel/data/version* 2>/dev/null
cat /www/server/panel/class/common.py 2>/dev/null | grep -m2 -iE "version *=|__version" 
echo ==CFGJSON==
head -c 1500 /www/server/panel/config/config.json 2>/dev/null; echo
echo ==DB==
/www/server/panel/pyenv/bin/python - <<'EOF'
import sqlite3
try:
    c=sqlite3.connect('/www/server/panel/data/default.db')
    cur=c.cursor()
    print('TABLES', [r[0] for r in cur.execute("select name from sqlite_master where type='table'")])
    try:
        print('CONFIG', cur.execute('select * from config').fetchall())
    except Exception as e:
        print('CONFIGERR', e)
except Exception as e:
    print('DBERR', e)
EOF
echo ==REQLOGS==
ls /www/server/panel/logs/request/ 2>/dev/null
echo ==LASTREQ==
LAST=$(ls /www/server/panel/logs/request/*.json 2>/dev/null | tail -n 1)
echo "F=$LAST"
tail -c 1200 "$LAST" 2>/dev/null; echo
echo ==ENDQ==
