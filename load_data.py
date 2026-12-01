import pandas as pd
import sqlite3

# 1. Read the CSV file from the data folder
df = pd.read_csv('../data/life_expectancy_raw.csv')

# 2. Connect to SQLite database (this will create life_expectancy.db)
conn = sqlite3.connect('../life_expectancy.db')

# 3. Load the data into a table
df.to_sql('life_expectancy_data', conn, if_exists='replace', index=False)

print("Database created and data loaded successfully!")
conn.close()