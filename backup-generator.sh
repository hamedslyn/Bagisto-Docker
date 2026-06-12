#get env vars
source setenv.sh

db_container_id=$(docker ps -aqf "name=${DB_CONTAINER}")
now=$(date +%d%m%Y-%H:%M:%S)
mkdir /var/www/bagisto-backup
filename=/var/www/bagisto-backup/'backup-'$now


docker exec ${db_container_id} /usr/bin/mysqldump -u ${DB_USERNAME} --password=${DB_PASSWORD} ${DB_DATABASE} > $filename.sql
