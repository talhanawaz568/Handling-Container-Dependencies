import os
import psycopg2
from time import sleep

def connect_db():
    try:
        # These details must match your docker-compose environment variables
        conn = psycopg2.connect(
            host="db",
            database="postgres",
            user="postgres",
            password=os.getenv("POSTGRES_PASSWORD")
        )
        print("Successfully connected to database!")
        conn.close()
        return True
    except Exception as e:
        print(f"Connection failed: {e}")
        return False

if __name__ == "__main__":
    # Give the DB a second to breathe even after the port is open
    sleep(2) 
    connect_db()
