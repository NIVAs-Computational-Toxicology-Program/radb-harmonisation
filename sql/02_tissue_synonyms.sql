CREATE TABLE vocab.tissue_synonyms (
    synonym_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tissue_name VARCHAR(255) NOT NULL,
    tissue_id BIGINT NOT NULL REFERENCES vocab.tissue_ontology_full(tissue_id) ON DELETE CASCADE,
    synonym VARCHAR(255) NOT NULL,
    syn_source VARCHAR(255) NOT NULL
);

COMMENT ON TABLE vocab.tissue_synonyms IS 'UBERON/BTO tissue synonyms for dropdown matching.';