#!/bin/sh
set -e

sh docker-entrypoint.sh

# Launch Rails server in production on dynamic $PORT
bundle exec rails server -b 0.0.0.0 -p ${PORT:-3000}
