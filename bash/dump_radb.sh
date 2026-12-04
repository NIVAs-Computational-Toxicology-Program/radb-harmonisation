# Dump db to local
# requires radb pw
pg_dump -h shinylab.niva.corp -U radb_user -Fc radb -f data/raw/backup.dump

# requires local pw
createdb -U postgres radb_local

pg_restore -U postgres --no-owner --no-privileges -d radb_local data/raw/backup.dump