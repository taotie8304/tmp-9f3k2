#!/bin/bash
echo ==GETADMINPATH_DEF==
grep -n "def get_admin_path" -A 14 /www/server/panel/class/public.py
echo ==SETADMINPATH_DEF==
grep -n "def set_admin_path" -A 14 /www/server/panel/class/public.py
echo ==INIT_ROUTES==
sed -n '140,205p' /www/server/panel/BTPanel/__init__.py
echo ==INIT_404==
grep -n "404" /www/server/panel/BTPanel/__init__.py | head -n 15
echo ==ERRLOG_TAIL==
tail -n 6 /www/server/panel/logs/error.log
echo ==DATA_RECENT==
ls -lat /www/server/panel/data | head -n 15
echo ==ENDS==
