#!/usr/bin/env bash
# Обновить сайт одной командой: ./deploy.sh "сообщение коммита"
set -euo pipefail
cd "$(dirname "$0")"

MSG="${1:-chore: update site}"

git add -A
if ! git diff --cached --quiet; then
  git commit -m "$MSG"
else
  echo "Изменений нет — коммит не нужен."
fi

git push origin main
echo "Отправлено. Деплой запустится автоматически:"
echo "https://github.com/Maksim426/deltix-site/actions"
echo "Сайт: https://maksim426.github.io/deltix-site/"
