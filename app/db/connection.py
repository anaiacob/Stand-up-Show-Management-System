import os
import mysql.connector
from mysql.connector import Error

def create_connection():
    """
    Creeaza o conexiune MySQL folosind variabilele din .env
    """
    try:
        connection = mysql.connector.connect(
            host=os.getenv("DB_HOST", "localhost"),
            port=int(os.getenv("DB_PORT", "3306")),
            user=os.getenv("DB_USER", "root"),
            password=os.getenv("DB_PASSWORD", ""),
            database=os.getenv("DB_NAME", "tema_bd"),
            autocommit=False
        )

        if connection.is_connected():
            return connection

    except Error as e:
        print("Eroare conexiune MySQL:", e)
        raise e
