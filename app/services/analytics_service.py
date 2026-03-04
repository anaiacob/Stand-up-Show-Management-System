from app.db.session import get_conn

# Orders + Customers
def orders_with_customers(status=None):
    sql = """
    SELECT o.order_id, o.status, c.first_name, c.last_name, c.email
    FROM orders o
    JOIN customers c ON c.customer_id = o.customer_id
    WHERE (%s IS NULL OR o.status = %s)
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql, (status, status))
        return cur.fetchall()


# Orders + Promotions
def orders_with_promotions():
    sql = """
    SELECT o.order_id, p.code, o.total_amount
    FROM orders o
    JOIN promotions p ON p.promo_id = o.promo_id
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql)
        return cur.fetchall()


# Tickets + Shows
def tickets_with_shows(show_id):
    sql = """
    SELECT t.ticket_id, s.title, t.status
    FROM tickets t
    JOIN shows s ON s.show_id = t.show_id
    WHERE s.show_id = %s
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql, (show_id,))
        return cur.fetchall()


# Shows + Venues
def shows_with_venues():
    sql = """
    SELECT s.title, s.date_time, v.name AS venue
    FROM shows s
    JOIN venues v ON v.venue_id = s.venue_id
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql)
        return cur.fetchall()


# Reviews + Customers
def reviews_with_customers(show_id):
    sql = """
    SELECT r.rating, r.comment, c.email
    FROM review_feedback r
    JOIN customers c ON c.customer_id = r.customer_id
    WHERE r.show_id = %s
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql, (show_id,))
        return cur.fetchall()


# Shows + Staff
def shows_with_staff():
    sql = """
    SELECT s.title, st.name AS staff_name
    FROM shows s
    JOIN staff st ON st.staff_id = s.staff_id
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql)
        return cur.fetchall()


# Staff + Venues
def staff_with_venues():
    sql = """
    SELECT st.name, v.name AS venue
    FROM staff_venues sv
    JOIN staff st ON st.staff_id = sv.staff_id
    JOIN venues v ON v.venue_id = sv.venue_id
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql)
        return cur.fetchall()


# Shows + Artists (via performances)
def shows_with_artists():
    sql = """
    SELECT s.title, a.name AS artist
    FROM performances p
    JOIN shows s ON s.show_id = p.show_id
    JOIN artists a ON a.artist_id = p.artist_id
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql)
        return cur.fetchall()


# Artists + Genres
def artists_with_genres():
    sql = """
    SELECT a.name AS artist, g.name AS genre
    FROM artist_genres ag
    JOIN artists a ON a.artist_id = ag.artist_id
    JOIN genres g ON g.genre_id = ag.genre_id
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql)
        return cur.fetchall()


# Customers + Orders (LEFT JOIN)
def customers_with_orders():
    sql = """
    SELECT c.email, o.order_id
    FROM customers c
    LEFT JOIN orders o ON o.customer_id = c.customer_id
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql)
        return cur.fetchall()


# Shows + Tickets (LEFT JOIN)
def shows_with_ticket_count():
    sql = """
    SELECT s.title, COUNT(t.ticket_id) AS tickets
    FROM shows s
    LEFT JOIN tickets t ON t.show_id = s.show_id
    GROUP BY s.title
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql)
        return cur.fetchall()


# Venues + Seat map
def venues_with_seats():
    sql = """
    SELECT v.name, COUNT(sm.seat_id) AS seats
    FROM venues v
    JOIN seat_map sm ON sm.venue_id = v.venue_id
    GROUP BY v.name
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql)
        return cur.fetchall()

# Shows peste media de bilete vandute
def shows_above_avg_sales():
    sql = """
    SELECT show_id
    FROM tickets
    GROUP BY show_id
    HAVING COUNT(*) >
      (SELECT AVG(cnt) FROM (SELECT COUNT(price) cnt FROM tickets GROUP BY show_id) x)
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql)
        return cur.fetchall()


def top_customers_by_year(year):
    sql = """
        SELECT
            c.customer_id,
            c.first_name,
            c.last_name,
            %s AS order_year,
            COUNT(o.order_id) AS total_orders,
            SUM(o.total_amount) AS total_spent,
            AVG(o.total_amount) AS avg_order_value
        FROM customers c
        JOIN orders o ON c.customer_id = o.customer_id
        WHERE o.created_at IS NOT NULL
        AND YEAR(o.created_at) = %s
        GROUP BY c.customer_id
        HAVING SUM(o.total_amount) > (
            SELECT AVG(yearly_spent)
            FROM (
                SELECT
                    SUM(o2.total_amount) AS yearly_spent
                FROM orders o2
                WHERE YEAR(o2.created_at) = %s
                GROUP BY o2.customer_id
            ) t
        )
        ORDER BY total_spent DESC;

    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql, (year, year, year))
        return cur.fetchall()

# Shows sold-out
def sold_out_shows():
    sql = """
    SELECT s.title
    FROM shows s
    WHERE (SELECT COUNT(*) FROM tickets t WHERE t.show_id=s.show_id)
        >= (SELECT capacity FROM venues v WHERE v.venue_id=s.venue_id)
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql)
        return cur.fetchall()


# Clienti fara comenzi (NOT EXISTS)
def inactive_customers(since_date):
    sql = """
    SELECT c.email
    FROM customers c
    WHERE NOT EXISTS (
        SELECT 1 FROM orders o
        WHERE o.customer_id=c.customer_id
          AND o.created_at >= %s
    )
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql, (since_date,))
        return cur.fetchall()


# Artists cu mai mult de X show-uri
def artists_with_min_shows(min_shows):
    sql = """
    SELECT a.name, COUNT(p.show_id) shows
    FROM artists a
    JOIN performances p ON p.artist_id = a.artist_id
    GROUP BY a.name
    HAVING COUNT(p.show_id) >= %s
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql, (min_shows,))
        return cur.fetchall()


# Venues cele mai folosite
def most_used_venues():
    sql = """
    SELECT v.name, COUNT(s.show_id) shows
    FROM venues v
    JOIN shows s ON s.venue_id = v.venue_id
    GROUP BY v.name
    ORDER BY shows DESC
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql)
        return cur.fetchall()


# Average rating per show
def average_rating_per_show():
    sql = """
    SELECT s.title, AVG(r.rating) avg_rating
    FROM shows s
    JOIN review_feedback r ON r.show_id = s.show_id
    GROUP BY s.title
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql)
        return cur.fetchall()


# Revenue per show (SUM + JOIN)
def revenue_per_show():
    sql = """
    SELECT s.title, SUM(t.price) revenue
    FROM shows s
    JOIN tickets t ON t.show_id = s.show_id
    WHERE t.status='SOLD'
    GROUP BY s.title
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql)
        return cur.fetchall()
