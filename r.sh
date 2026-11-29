#!/bin/bash
echo ==ADMINPATH_FILE==
wc -c /www/server/panel/data/admin_path.pl
xxd /www/server/panel/data/admin_path.pl | head -n 3
echo ==DB_CONFIG_SCHEMA==
/www/server/panel/pyenv/bin/python - <<'EOF'
import sqlite3
c=sqlite3.connect('/www/server/panel/data/default.db')
cur=c.cursor()
print('SCHEMA', cur.execute('PRAGMA table_info(config)').fetchall())
print('ROWS', cur.execute('select * from config').fetchall())
try:
    print('DOMAIN_SCHEMA', cur.execute('PRAGMA table_info(domain)').fetchall())
    print('DOMAIN_ROWS', cur.execute('select * from domain').fetchall())
except Exception as e:
    print('DOMAINERR', e)
EOF
echo ==PATH_TESTS==
for p in cbechk admin login cbechk_index; do
  curl -s -o /dev/null -w "$p %{http_code} %{size_download}\n" "http://127.0.0.1:8888/$p"
done
echo ==ADMINPATH_SRC==
grep -n "admin_path" /www/server/panel/BTPanel/__init__.py | head -n 12
echo ==PANEL_PROC==
ps -o pid,lstart,cmd -p 23287
echo ==ENDR==
