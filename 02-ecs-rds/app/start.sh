#!/bin/sh
# Container entry point: checks the database connection, renders the result, starts nginx.

apk add --no-cache postgresql-client >/dev/null

if RESULT=$(psql -tAc 'select version()' 2>&1); then
  STATUS="Database connection: OK"
else
  STATUS="Database connection: FAILED (see CloudWatch logs)"
  echo "$RESULT"
  RESULT=""
fi

cat > /usr/share/nginx/html/index.html <<HTML
<!doctype html>
<html lang="en">
<head><meta charset="utf-8"><title>ECS + RDS test page</title></head>
<body>
  <h1>ECS Fargate + RDS test page</h1>
  <p>$STATUS</p>
  <p>$RESULT</p>
</body>
</html>
HTML

exec nginx -g 'daemon off;'
