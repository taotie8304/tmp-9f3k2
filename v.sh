#!/bin/bash
echo ==ROUTE_PATH_DEF==
grep -n "route_path" /www/server/panel/BTPanel/__init__.py | head -n 20
echo ==REQ_CHECK_FULL==
sed -n '225,362p' /www/server/panel/BTPanel/__init__.py
echo ==SAFE_FUNC==
sed -n '2547,2595p' /www/server/panel/class/public.py
echo ==ENDV==
