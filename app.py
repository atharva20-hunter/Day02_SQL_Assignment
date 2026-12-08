
import psycopg
from getpass import getpass

# 1. Get database password securely
password = getpass("Enter PostgreSQL password: ")

# 2. Connect to PostgreSQL
connection = psycopg.connect(
    dbname="day02_business_db",
    user="postgres",
    password=password,
    host="localhost",
    port="5432"
)

print("\nSuccessfully connected to PostgreSQL!")

# 3. Define a function to execute and display queries
def run_query(cursor, title, sql):
    print(f"\n{'=' * 60}")
    print(title)
    print('=' * 60)

    cursor.execute(sql)

    # Get column names
    columns = [description.name for description in cursor.description]
    print(" | ".join(columns))
    print("-" * 60)

    # Display query results
    for row in cursor.fetchall():
        print(" | ".join(str(value) for value in row))


try:
    with connection.cursor() as cursor:

        # QUERY 1: Count businesses by city
        run_query(
            cursor,
            "QUERY 1: BUSINESSES BY CITY",
            """
            SELECT city, COUNT(*) AS total_businesses
            FROM businesses
            GROUP BY city
            ORDER BY city;
            """
        )

        # QUERY 2: Count businesses by industry
        run_query(
            cursor,
            "QUERY 2: BUSINESSES BY INDUSTRY",
            """
            SELECT industry, COUNT(*) AS total_businesses
            FROM businesses
            GROUP BY industry
            ORDER BY industry;
            """
        )

        # QUERY 3: Find businesses with missing websites
        run_query(
            cursor,
            "QUERY 3: MISSING WEBSITES",
            """
            SELECT business_id, business_name, city
            FROM businesses
            WHERE website IS NULL;
            """
        )

        # QUERY 4: Count observations by source
        run_query(
            cursor,
            "QUERY 4: OBSERVATIONS BY SOURCE",
            """
            SELECT source_name, COUNT(*) AS total_observations
            FROM source_observations
            GROUP BY source_name
            ORDER BY source_name;
            """
        )

        # QUERY 5: Join businesses with source observations
        run_query(
            cursor,
            "QUERY 5: BUSINESS AND SOURCE OBSERVATIONS",
            """
            SELECT
                b.business_id,
                b.business_name,
                b.city,
                o.source_name,
                o.source_url,
                o.observed_at
            FROM businesses AS b
            INNER JOIN source_observations AS o
                ON b.business_id = o.business_id
            ORDER BY b.business_id;
            """
        )

        # BONUS: Parameterized SQL query
        city = input("\nEnter a city to search businesses: ")

        cursor.execute(
            """
            SELECT business_name, city, industry
            FROM businesses
            WHERE city = %s
            ORDER BY business_name;
            """,
            (city,)
        )

        print(f"\nBusinesses in {city}:")
        for row in cursor.fetchall():
            print(row)

finally:
    connection.close()
    print("\nDatabase connection closed.")

