
import mysql.connector
from db_config import DB_CONFIG

def connect_db():
    connection = mysql.connector.connect(**DB_CONFIG)
    return connection
