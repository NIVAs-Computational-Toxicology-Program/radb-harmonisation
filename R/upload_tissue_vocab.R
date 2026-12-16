library(DBI)
library(nanoparquet)
library(here)

tissue_ontology_annotated_table_clean <- read_parquet(here(
  "data/processed/tissue_ontology_annotated_table_clean.parquet"
))

synonyms_unique <- read_parquet(here(
  "data/processed/tissue_ontology_synonyms_table.parquet"
))

# Write to local db (default)

# con_local <- dbConnect(
#   RPostgres::Postgres(),
#   dbname = "radb_local",
#   host = "localhost",
#   port = 5432,
#   user = Sys.getenv("LOCALUSER"),
#   password = Sys.getenv("LOCALPASSWORD")
# )

# Write to RADB

# # read in project-specific renviron
readRenviron(here::here(".Renviron"))

# Check renviron variables exist
pg_sysenv <- Sys.getenv(c(
  "PGHOST",
  "PGPORT",
  "PGDATABASE",
  "PGUSER",
  "PGPASSWORD"
))

# check all exist
stopifnot(!("" %in% pg_sysenv))
# assign in environment
list2env(as.list(pg_sysenv), envir = globalenv())

con_radb <- dbConnect(
  RPostgres::Postgres(),
  dbname = PGDATABASE,
  host = PGHOST,
  port = PGPORT,
  user = PGUSER,
  password = PGPASSWORD
)

dbExecute(
  con_radb,
  "CREATE SCHEMA IF NOT EXISTS vocab;"
)

# write the tables
dbWriteTable(
  conn = con_radb,
  name = Id(schema = "vocab", table = "tissue_ontology_full"),
  value = tissue_ontology_annotated_table_clean,
  overwrite = TRUE # TODO: Disable before final
)

dbWriteTable(
  conn = con_radb,
  name = Id(schema = "vocab", table = "tissue_synonyms"),
  value = synonyms_unique,
  overwrite = TRUE
)

dbExecute(
  con_radb,
  "ALTER TABLE vocab.tissue_ontology_full ADD PRIMARY KEY (tissue_id);"
)

dbExecute(
  con_radb,
  "ALTER TABLE vocab.tissue_synonyms ADD PRIMARY KEY (synonym_id);"
)

dbExecute(
  con_radb,
  "COMMENT ON TABLE vocab.tissue_ontology_full IS 'Tissue ontology annotated with BTO/UBERON IDs, descriptions.'"
)

dbExecute(
  con_radb,
  "COMMENT ON TABLE vocab.tissue_synonyms IS 'UBERON/BTO tissue synonyms for dropdown matching.'"
)


dbDisconnect(con_radb)
