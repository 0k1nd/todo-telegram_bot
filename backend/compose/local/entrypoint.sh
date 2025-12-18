#!/bin/sh
set -e

if [ ! -x /opt/venv/bin/python ]; then
  echo "Bootstrapping /opt/venv with uv sync..."
  uv sync --locked
fi

sleep 3

uv run python manage.py makemigrations --noinput || true
uv run python manage.py migrate --noinput
uv run python manage.py collectstatic --noinput

uv run python manage.py ensure_superuser || true

exec "$@"
