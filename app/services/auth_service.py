import hashlib
from app.db.session import get_conn

def hash_password(password: str) -> str:
    return hashlib.sha256(password.encode()).hexdigest()


def authenticate_user(email: str, password: str):
    sql = """
    SELECT u.user_id, u.customer_id, u.email, u.role
    FROM users u
    WHERE u.email=%s AND u.password_hash=%s
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql, (email, hash_password(password)))
        return cur.fetchone()


def register_user(first_name, last_name, email, phone, password):
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)

        cur.execute("SELECT 1 FROM users WHERE email=%s", (email,))
        if cur.fetchone():
            return None

        cur.execute("""
            INSERT INTO customers(first_name, last_name, email, phone)
            VALUES (%s,%s,%s,%s)
        """, (first_name, last_name, email, phone))
        customer_id = cur.lastrowid

        cur.execute("""
            INSERT INTO users(customer_id,email,password_hash,role)
            VALUES (%s,%s,%s,'CLIENT')
        """, (customer_id, email, hash_password(password)))

        return {
            "user_id": cur.lastrowid,
            "customer_id": customer_id,
            "email": email,
            "role": "CLIENT"
        }
