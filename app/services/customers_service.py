from app.db.session import get_conn

def insert_customer(first_name, last_name, email, phone):
    sql = """
    INSERT INTO customers(first_name,last_name,email,phone)
    VALUES (%s,%s,%s,%s)
    """
    with get_conn() as conn:
        cur = conn.cursor()
        cur.execute(sql, (first_name, last_name, email, phone))
        return {"customer_id": cur.lastrowid}


def update_customer(customer_id, first_name, last_name, phone):
    sql = """
    UPDATE customers
    SET first_name=%s,last_name=%s,phone=%s
    WHERE customer_id=%s
    """
    with get_conn() as conn:
        cur = conn.cursor()
        cur.execute(sql, (first_name, last_name, phone, customer_id))
        return {"status": "updated"}


def delete_customer(customer_id):
    with get_conn() as conn:
        cur = conn.cursor()
        cur.execute("DELETE FROM customers WHERE customer_id=%s", (customer_id,))
        return {"status": "deleted"}


def customers_with_total_spent():
    sql = """
    SELECT c.email, COALESCE(SUM(o.total_amount),0) total_spent
    FROM customers c
    LEFT JOIN orders o ON o.customer_id=c.customer_id
    GROUP BY c.email
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql)
        return cur.fetchall()

