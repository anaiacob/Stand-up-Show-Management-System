from contextlib import contextmanager
from app.db.connection import create_connection

@contextmanager
def get_conn():
    """
    Context manager pentru conexiunea la DB.
    Asigura:
    - commit la succes
    - rollback la eroare
    - close automat
    """
    conn = create_connection()
    try:
        yield conn
        conn.commit()
    except Exception as e:
        conn.rollback()
        print("Rollback DB:", e)
        raise e
    finally:
        conn.close()
