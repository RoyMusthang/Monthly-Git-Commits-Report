#!/bin/bash

# ---------- INPUTS ----------
read -rp "Caminho da pasta com os repositórios: " BASE_DIR
read -rp "Email usado nos commits: " AUTHOR_EMAIL
read -rp "Ano (ex: 2026): " YEAR
read -rp "Mês (ex: 01): " MONTH

# ---------- VALIDACOES ----------
if [ ! -d "$BASE_DIR" ]; then
  # sou pai de ninguém pra fazer suporte a mil e uma formas, vai essa
  echo "❌ Diretório inválido: $BASE_DIR"
  exit 1
fi

if [[ ! "$MONTH" =~ ^(0[1-9]|1[0-2])$ ]]; then
  echo "❌ Mês inválido. Use 01 até 12."
  exit 1
fi

if [[ ! "$YEAR" =~ ^[0-9]{4}$ ]]; then
  echo "❌ Ano inválido."
  exit 1
fi

# ---------- PERIODO ----------
SINCE="$YEAR-$MONTH-01"
UNTIL="$(date -d "$SINCE +1 month" +%Y-%m-01)"

# ---------- LOG ----------
echo
echo "Commits de $MONTH/$YEAR"
echo "======================"
echo

for repo in "$BASE_DIR"/*; do
  if [ -d "$repo/.git" ]; then
    (
      cd "$repo" || exit

      COMMITS=$(git log \
        --author="$AUTHOR_EMAIL" \
        --since="$SINCE" \
        --until="$UNTIL" \
        --pretty=format:"%ad | %h | %s" \
        --date=short)

      if [ -n "$COMMITS" ]; then
        echo "Repo: $(basename "$repo")"
        echo "$COMMITS"
        echo
      fi
    )
  fi
done
