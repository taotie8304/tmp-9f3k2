#!/bin/bash
echo ==URLMATCH_WHERE==
grep -rn "url_match" /www/server/panel/BTPanel /www/server/panel/class 2>/dev/null | head -n 10
echo ==SAFE_WHERE==
grep -rn "def path_safe_check" /www/server/panel/class /www/server/panel/BTPanel 2>/dev/null | head -n 5
echo ==PUBLIC_ADMINPATH==
grep -n "admin_path" /www/server/panel/class/public.py | head -n 20
echo ==INIT_100_180==
sed -n '100,180p' /www/server/panel/BTPanel/__init__.py
echo ==INIT_1850_1920==
sed -n '1850,1920p' /www/server/panel/BTPanel/__init__.py
echo ==ENDX==
