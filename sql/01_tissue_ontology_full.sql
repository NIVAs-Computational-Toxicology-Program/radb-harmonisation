CREATE TABLE vocab.tissue_ontology_full (
    -- should be a BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY, but we want to preserve the existing values 
    tissue_id BIGINT NOT NULL PRIMARY KEY,
    tissue_name VARCHAR(255) NOT NULL,
    description VARCHAR(1000) NULL,
    uberon_id VARCHAR(255) NULL,
    brenda_id VARCHAR(255) NULL,
    rnum INT NOT NULL,
    is_deprecated BOOLEAN NOT NULL DEFAULT FALSE
);

COMMENT ON TABLE vocab.tissue_ontology_full IS 'Tissue ontology annotated with BTO/UBERON IDs, descriptions.';