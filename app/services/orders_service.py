from app.db.session import get_conn

def insert_order(customer_id, promo_id, total_amount, currency):
    sql = """
    INSERT INTO orders(customer_id,promo_id,total_amount,currency,status)
    VALUES (%s,%s,%s,%s,'CREATED')
    """
    with get_conn() as conn:
        cur = conn.cursor()
        cur.execute(sql, (customer_id, promo_id, total_amount, currency))
        return {"order_id": cur.lastrowid}


def update_order_status(order_id, status):
    with get_conn() as conn:
        cur = conn.cursor()
        cur.execute(
            "UPDATE orders SET status=%s WHERE order_id=%s",
            (status, order_id)
        )
        return {"status": "updated"}


def delete_order(order_id):
    with get_conn() as conn:
        cur = conn.cursor()
        cur.execute("DELETE FROM orders WHERE order_id=%s", (order_id,))
        return {"status": "deleted"}


def orders_by_status():
    sql = """
    SELECT status, COUNT(*) cnt
    FROM orders
    GROUP BY status
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql)
        return cur.fetchall()
