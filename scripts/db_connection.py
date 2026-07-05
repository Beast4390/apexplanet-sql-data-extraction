import pandas as pd
import mysql.connector

conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="root123",
    database="covid_analysis"
)

query = """
SELECT `Country/Region`, Confirmed
FROM covid19_cleaned
ORDER BY Confirmed DESC
LIMIT 10;
"""

df = pd.read_sql(query, conn)

print(df)

conn.close()