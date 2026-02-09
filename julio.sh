#!/bin/bash

BASE_DIR="$HOME/2M-payments"
AUTHOR_EMAIL="josuevitorp.lobo@gmail.com"
YEAR=2026
MONTH=01

echo "Commits de $MONTH/$YEAR"
echo "======================"
echo

for repo in "$BASE_DIR"/*; do
  if [ -d "$repo/.git" ]; then
    cd "$repo" || continue

    COMMITS=$(git log \
      --author="$AUTHOR_EMAIL" \
      --since="$YEAR-$MONTH-01" \
      --until="$YEAR-$MONTH-31" \
      --pretty=format:"%ad | %h | %s" \
      --date=short)

    if [ -n "$COMMITS" ]; then
      echo "Repo: $(basename "$repo")"
      echo "$COMMITS"
      echo
    fi
  fi
done
