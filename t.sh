#!/bin/bash
echo ==SAFECOULD==
cat /www/server/panel/data/safecould 2>/dev/null; echo
echo ==INITBIND==
strings /www/server/panel/data/initBind.pl 2>/dev/null | head -n 20
echo ==HIDS_TABLES==
/www/server/panel/pyenv/bin/python - <<'EOF'
import sqlite3
try:
    c=sqlite3.connect('/www/server/panel/data/bt_hids.db')
    cur=c.cursor()
    ts=[r[0] for r in cur.execute("select name from sqlite_master where type='table'")]
    print('T', ts)
    for t in ts:
        try:
            print(t, cur.execute('select * from '+t+' limit 5').fetchall())
        except Exception as e:
            print(t, 'ERR', e)
except Exception as e:
    print('HIDSERR', e)
EOF
echo ==BINDING_ROWS==
/www/server/panel/pyenv/bin/python - <<'EOF'
import sqlite3
try:
    c=sqlite3.connect('/www/server/panel/data/default.db')
    cur=c.cursor()
    print('SCHEMA', cur.execute('PRAGMA table_info(binding)').fetchall())
    print('ROWS', cur.execute('select * from binding limit 5').fetchall())
except Exception as e:
    print('BINDERR', e)
EOF
echo ==URLMATCH_SRC==
grep -n "def url_match" -A 12 /www/server/panel/BTPanel/__init__.py
echo ==HOSTTEST==
curl -s -o /dev/null -w "host-cbechk %{http_code} %{size_download}\n" -H "Host: www.cbechk.com" "http://127.0.0.1:8888/cbechk"
curl -s -o /dev/null -w "host-yopinsd %{http_code} %{size_download}\n" -H "Host: www.yopinsd.com" "http://127.0.0.1:8888/cbechk"
echo ==ENDRT==
