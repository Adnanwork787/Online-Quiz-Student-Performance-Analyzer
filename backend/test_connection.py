
from database import connect_db

try:
    connection = connect_db()

    if connection.is_connected():
        print("MySQL connected successfully!")

    connection.close()

except Exception as error:
    print("Connection failed:", error)
