CREATE TABLE vocab.lifestage_vocabulary (
    -- should be a BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY, but we want to preserve the existing values 
    lifestage_id BIGINT NOT NULL PRIMARY KEY,
    lifestage_name VARCHAR(255) NOT NULL,
    description VARCHAR(1000) NULL,
    is_deprecated BOOLEAN NOT NULL DEFAULT FALSE
);

COMMENT ON TABLE vocab.lifestage_vocabulary IS 'Lifestage vocabulary for Biota, based on EPA ECOTOX.';