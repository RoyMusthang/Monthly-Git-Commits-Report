#!/bin/bash

AUTHOR_EMAIL="josuevitorp.lobo@gmail.com"
YEAR=2026
MONTH=02

git log \
  --author="$AUTHOR_EMAIL" \
  --since="$YEAR-$MONTH-01" \
  --until="$YEAR-$MONTH-31" \
  --pretty=format:"%ad | %h | %s" \
  --date=short
