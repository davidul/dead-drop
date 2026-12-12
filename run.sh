#! /usr/bin/env sh
set -e

export FLASK_APP=dd-app

# Create the database on first run only, so restarts don't wipe stored drops.
if [ ! -f db ]; then
  flask init-db
fi

gunicorn --workers=2 -b 0.0.0.0:8080 'dd-app:create_app()'
