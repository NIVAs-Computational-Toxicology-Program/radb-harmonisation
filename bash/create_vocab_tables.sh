#!/usr/bin/env bash
set -euo pipefail
# set -e (errexit): exist if any command returns non-0
# -u (nounset): undefined variables error rather than failing silently
# -o pipefail: error if anything in a pipe|line fails (rather than just the last command)

# # run from console with bash bash/create_vocab_tables.sh 

# Connection comes from the environment (PGHOST, PGPORT, PGDATABASE, PGUSER)
# and a pgpass file, so no credentials live in the repo.

# load envvars from .Renviron
set -a
source .Renviron
set +a

cd sql

args=()
for f in [0-9][0-9]_*.sql; do   # glob sorts lexically, so 00_ runs before 01_
  args+=(-f "$f")
done

psql -v ON_ERROR_STOP=1 --single-transaction "${args[@]}"


