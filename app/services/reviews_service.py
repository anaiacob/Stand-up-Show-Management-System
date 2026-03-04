from app.db.session import get_conn

def insert_review(show_id, customer_id, rating, comment):
    with get_conn() as conn:
        cur = conn.cursor()
        cur.execute("""
            INSERT INTO review_feedback(show_id,customer_id,rating,comment)
            VALUES (%s,%s,%s,%s)
        """, (show_id, customer_id, rating, comment))
        return {"review_id": cur.lastrowid}


def update_review_visibility(review_id, visible):
    with get_conn() as conn:
        cur = conn.cursor()
        cur.execute(
            "UPDATE review_feedback SET visible=%s WHERE review_id=%s",
            (visible, review_id)
        )
        return {"status": "updated"}


def delete_review(review_id):
    with get_conn() as conn:
        cur = conn.cursor()
        cur.execute("DELETE FROM review_feedback WHERE review_id=%s", (review_id,))
        return {"status": "deleted"}


def average_rating_per_show():
    sql = """
    SELECT s.title, AVG(r.rating) avg_rating
    FROM shows s
    JOIN review_feedback r ON r.show_id=s.show_id
    GROUP BY s.title
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql)
        return cur.fetchall()
