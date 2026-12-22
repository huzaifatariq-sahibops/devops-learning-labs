#!/usr/bin/env bash
# Two-tier app with plain docker commands: a user-defined network so the app reaches
# MySQL by name, and a named volume so the data survives the container.
# Usage: ./run.sh up | test | down
set -euo pipefail
cd "$(dirname "$0")"
DB_PASSWORD="${DB_PASSWORD:-change-me-locally}"

up() {
  docker network create twotier-net >/dev/null 2>&1 || true
  docker volume create mysql-data >/dev/null
  docker run -d --name mysql --network twotier-net -v mysql-data:/var/lib/mysql \
    -e MYSQL_ROOT_PASSWORD="$DB_PASSWORD" -e MYSQL_DATABASE=feedback \
    mysql:8.4
  docker build -t twotier-app ./app
  docker run -d --name app --network twotier-net -p 5000:5000 \
    -e DB_HOST=mysql -e DB_USER=root -e DB_PASSWORD="$DB_PASSWORD" -e DB_NAME=feedback \
    twotier-app
}

wait_healthy() {
  for _ in $(seq 1 60); do
    curl -sf localhost:5000/health >/dev/null && return 0
    sleep 2
  done
  echo "App did not become healthy. Logs:" >&2
  docker logs app >&2
  docker logs mysql 2>&1 | tail -n 20 >&2
  return 1
}

test_app() {
  wait_healthy
  curl -sf -X POST localhost:5000/feedback -H 'Content-Type: application/json' -d '{"message":"works"}'
  echo
  docker rm -f app >/dev/null                      # replace the app container...
  docker run -d --name app --network twotier-net -p 5000:5000 \
    -e DB_HOST=mysql -e DB_USER=root -e DB_PASSWORD="$DB_PASSWORD" -e DB_NAME=feedback twotier-app >/dev/null
  wait_healthy
  curl -sf localhost:5000/feedback | grep -q works && echo "data kept after replacing the app container"
}

down() {
  docker rm -f app mysql >/dev/null 2>&1 || true
  docker network rm twotier-net >/dev/null 2>&1 || true
  docker volume rm mysql-data >/dev/null 2>&1 || true
}

case "${1:-up}" in
  up) up ;; test) test_app ;; down) down ;;
  *) echo "Usage: $0 up|test|down" >&2; exit 1 ;;
esac
