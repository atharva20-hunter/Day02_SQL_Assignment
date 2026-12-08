# Day 02 – Business Data Handbook

## 1. Project Overview

This project stores fictional business information and source observations using PostgreSQL.

All records are synthetic sample data created for learning and testing.

## 2. Businesses Table

Table name: businesses

| Column | Data Type | Rules | Description |
|---|---|---|---|
| business_id | INTEGER | Primary Key | Unique business ID |
| business_name | VARCHAR(150) | NOT NULL | Business name |
| city | VARCHAR(100) | NOT NULL | Business city |
| industry | VARCHAR(100) | NOT NULL | Business industry |
| website | VARCHAR(255) | NULL allowed | Business website |

## 3. Source Observations Table

Table name: source_observations

| Column | Data Type | Rules | Description |
|---|---|---|---|
| observation_id | INTEGER | Primary Key | Unique observation ID |
| business_id | INTEGER | Foreign Key, NOT NULL | Related business |
| source_name | VARCHAR(100) | NOT NULL | Information source |
| source_url | VARCHAR(255) | NULL allowed | Source web address |
| observed_at | TIMESTAMP | NOT NULL | Observation date and time |

## 4. Relationship

- One business can have multiple observations.
- Each observation belongs to an existing business.
- businesses.business_id is the Primary Key.
- source_observations.business_id is the Foreign Key.

## 5. Sample Data Requirements

- 30 fictional businesses.
- Exactly 10 businesses in Pune.
- 6 industry categories, with 5 businesses per category.
- Exactly 1 business with a NULL website.
- Initially, 1 observation per business.
- Fictional sample data only.

## 6. Testing Requirements

- Count businesses by city.
- Count businesses by industry.
- Find businesses with missing websites.
- Count observations by source.
- Join businesses with observations.
- Test rejection of an observation referencing a nonexistent business.
- Add a second observation for one business.
- Verify 31 observations and 30 unique businesses.

## 7. Python Integration

Use Python with PostgreSQL and parameterized SQL queries.
Database name: day02_business_db

## 8. Validation Rules

- business_id must be unique and cannot be NULL.
- observation_id must be unique and cannot be NULL.
- business_name, city and industry cannot be NULL.
- source_name and observed_at cannot be NULL.
- website and source_url can be NULL.
- Every observation must reference an existing business.
- Multiple observations for one business are allowed.