#!/usr/bin/env bash
# Rejoue la base et les requêtes sur un PostgreSQL 16 et un MySQL 8.4 jetables, sorties dans preuves/.
# Usage : bash tout.sh   (Docker doit tourner ; télécharge les deux images si elles sont absentes)
# Sous MySQL, les requêtes 05 et 11 (FULL JOIN) doivent échouer : --force continue après l'erreur.
set -eu
cd "$(dirname "$0")"
mkdir -p preuves
P=pg-jointures; M=my-jointures
trap 'docker stop "$P" "$M" >/dev/null 2>&1 || true' EXIT
docker run -d --rm --name "$P" -e POSTGRES_PASSWORD=demo postgres:16-alpine >/dev/null
# Par TCP : le serveur temporaire de l'initialisation n'écoute que sur le socket local.
until docker exec "$P" pg_isready -h 127.0.0.1 -U postgres -q; do sleep 1; done
cat donnees.sql requetes.sql | docker exec -i "$P" sh -c \
  'psql -h 127.0.0.1 -U postgres -a -P null=NULL 2>&1' > preuves/postgresql.txt
docker run -d --rm --name "$M" -e MYSQL_ROOT_PASSWORD=demo -e MYSQL_DATABASE=demo mysql:8.4 >/dev/null
until docker exec "$M" mysql -h 127.0.0.1 -uroot -pdemo -e 'SELECT 1' >/dev/null 2>&1; do sleep 1; done
cat donnees.sql requetes.sql | docker exec -i "$M" sh -c \
  'mysql -h 127.0.0.1 -uroot -pdemo --default-character-set=utf8mb4 --force --verbose --table demo 2>&1' > preuves/mysql.txt
echo "sorties dans preuves/"
