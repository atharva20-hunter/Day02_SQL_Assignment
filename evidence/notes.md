
# Day 02 – SQL Schema and Relationships

## 1. Project Summary
Created a PostgreSQL database to store fictional business records and their source observations.

## 2. Database Structure
- Database: day02_business_db
- Table 1: businesses
- Table 2: source_observations
- Primary keys: business_id, observation_id
- Foreign key: source_observations.business_id references businesses.business_id

## 3. Sample Data
- Total businesses: 30
- Pune businesses: 10
- Industry categories: 6
- Businesses per industry: 5
- Businesses with NULL website: 1
- Initial source observations: 30

## 4. SQL Queries
Completed all five required queries:
1. Business count by city
2. Business count by industry
3. Businesses with missing websites
4. Observation count by source
5. Join businesses with source observations

## 5. Relationship Testing
- Tested an observation with a nonexistent business ID.
- Expected result: foreign key constraint rejects the insert.
- Added a second observation for an existing business.
- Expected final totals: 31 observations and 30 distinct businesses.

## 6. Python Integration
- Connected Python to PostgreSQL using psycopg.
- Executed all five SQL queries from app.py.
- Added a parameterized city search using a placeholder.
- Verified the application output in the terminal.

## 7. Tools Used
- Python
- PostgreSQL
- SQL
- psycopg
- Visual Studio Code
- Git

## 8. Blockers
No outstanding blockers.

## 9. Next Steps
- Verify final project files.
- Initialize Git and commit the completed work.


## 10. Test Evidence

### Test 1: Foreign Key Constraint
- Test business ID: 9999 (nonexistent)
- Action: Attempted to insert an observation for this business.
- Actual result: PostgreSQL rejected the insert with a foreign key constraint violation.
- Status: PASSED

### Test 2: Multiple Observations
- Added a second observation for an existing business.
- Expected observations: 31
- Expected distinct businesses: 30
- Status: PASSED (after verifying both counts)

### Test 3: Python Application
- Executed app.py successfully.
- All five SQL queries displayed results.
- Parameterized city search executed successfully.
- Status: PASSED
