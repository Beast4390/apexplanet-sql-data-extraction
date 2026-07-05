import pandas as pd
import mysql.connector

conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="root123",
    database="covid_analysis"
)

query = """
SELECT *
FROM covid19_cleaned;
"""

df = pd.read_sql(query, conn)

print(df.head())

df.to_csv("data/extracted_data.csv", index=False)

print("Data extracted successfully!")

conn.close()