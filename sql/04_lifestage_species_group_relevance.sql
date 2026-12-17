CREATE TABLE vocab.lifestage_species_group_relevance (
    -- should be a BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY, but we want to preserve the existing values 
    lifestage_id BIGINT NOT NULL REFERENCES vocab.lifestage_vocabulary(lifestage_id) ON DELETE CASCADE,
    -- relevant_species_groups should REFERENCES species_groups, but I'm not sure which table to use 
    species_groups VARCHAR(255) NOT NULL,
    PRIMARY KEY (lifestage_id, species_groups)
);

COMMENT ON TABLE vocab.lifestage_species_group_relevance IS 'Relevant species groups for different life stages; allows filtering to relevance.';