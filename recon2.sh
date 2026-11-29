#!/bin/bash
S=/www/wwwroot/www.yopinsd.com
echo TOT; du -sh "$S"
echo ARGZ; ls -lh "$S"/*.tar.gz 2>/dev/null
echo BAK; du -sh "$S/backup" 2>/dev/null
echo ENVF; ls -la "$S/.env" 2>/dev/null
echo ENVK; grep -E '^(DB_|DATABASE_)' "$S/.env" 2>/dev/null | grep -vi pass
echo DBM; ls -l /www/server/mysql/bin/mysqldump 2>/dev/null
echo BKEND
