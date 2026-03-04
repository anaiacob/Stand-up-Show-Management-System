from datetime import datetime
from app.db.session import get_conn

def get_shows():
    sql = """
    SELECT s.show_id, s.title, s.date_time,
              s.ticket_price,
              a.name AS artist 
    FROM shows s
    LEFT JOIN artists a ON s.artist_id = a.artist_id
    WHERE s.status = 'Programat'
    """
    
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql)
        return cur.fetchall()



def get_show_details(show_id):
    sql = """
    SELECT s.show_id, s.title, s.subtitle, s.date_time, s.duration_minutes,
           s.ticket_price, s.ticket_policy,
              a.name AS artist, g.name AS genre, v.name AS venue_name, v.location AS venue_location
    FROM shows s
    LEFT JOIN artists a ON s.artist_id = a.artist_id
    LEFT JOIN genres g ON a.genre_id = g.genre_id
    LEFT JOIN venues v ON s.venue_id = v.venue_id
    WHERE s.show_id = %s
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql, (show_id,))
        return cur.fetchone()


def get_available_seats(show_id):
    sql = """
    SELECT seat_id, seat_label
    FROM seats
    WHERE venue_id = (
        SELECT venue_id FROM shows WHERE show_id = %s
    )
    AND seat_id NOT IN (
        SELECT seat_id FROM tickets
        WHERE show_id = %s AND status = 'Vandut'
    )
    """
    with get_conn() as conn:
        cursor = conn.cursor(dictionary=True)
        cursor.execute(sql, (show_id, show_id))
        return cursor.fetchall()


def create_order(cart):
    db = get_conn()
    cursor = db.cursor()

    cursor.execute("""
        INSERT INTO orders (status, created_at)
        VALUES ('In asteptare', NOW())
    """)
    order_id = cursor.lastrowid

    for item in cart:
        for seat_id in item["seats"]:
            cursor.execute("""
                INSERT INTO tickets
                (show_id, order_id, ticket_type, price, seat_id, status, issued_at)
                VALUES (%s, %s, %s, %s, %s, 'Vandut', NOW())
            """, (
                item["show_id"],
                order_id,
                "Standard",
                item["price"],
                seat_id
            ))

    db.commit()
    return {"message": "Comanda plasata", "order_id": order_id}
