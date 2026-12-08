
-- DAY 02: BUSINESS DATABASE SCHEMA

-- TABLE 1: Businesses
CREATE TABLE businesses (
    business_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    business_name VARCHAR(150) NOT NULL,
    city VARCHAR(100) NOT NULL,
    industry VARCHAR(100) NOT NULL,
    website VARCHAR(255)
);

-- TABLE 2: Source Observations
CREATE TABLE source_observations (
    observation_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    business_id INTEGER NOT NULL,
    source_name VARCHAR(100) NOT NULL,
    source_url VARCHAR(255),
    observed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_business
        FOREIGN KEY (business_id)
        REFERENCES businesses(business_id)
);
