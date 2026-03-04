from app.db.session import get_conn

def get_all_shows():
    sql = """
    SELECT 
        s.show_id,
        s.title,
        s.subtitle,
        v.name AS venue_name,
        s.date_time,
        s.duration_minutes,
        s.capacity_override,
        s.status,
        s.ticket_policy,
        s.ticket_type,
        s.ticket_price,
        st.name AS staff_name
    FROM shows s
    LEFT JOIN venues v ON v.venue_id = s.venue_id
    LEFT JOIN staff st ON st.staff_id = s.staff_id
    ORDER BY s.date_time DESC
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql)
        return cur.fetchall()


def create_show(data: dict):
    sql = """
    INSERT INTO shows (
        title,
        subtitle,
        venue_id,
        staff_id,
        date_time,
        duration_minutes,
        capacity_override,
        status,
        ticket_policy,
        ticket_type,
        ticket_price
    )
    VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s)
    """

    with get_conn() as conn:
        cur = conn.cursor()
        cur.execute(sql, (
            data["title"],
            data.get("subtitle"),
            data["venue_id"],
            data["staff_id"],
            data.get("date_time"),
            data.get("duration_minutes"),
            data.get("capacity_override"),
            data.get("status"),
            data.get("ticket_policy"),
            data["ticket_type"],
            data["ticket_price"]
        ))
        conn.commit()

    return {"message": "Show adaugat cu succes"}

def update_show(show_id: int, data: dict):
    allowed = [
        "title",
        "subtitle",
        "venue_id",
        "staff_id",
        "date_time",
        "duration_minutes",
        "capacity_override",
        "status",
        "ticket_policy",
        "ticket_type",
        "ticket_price"
    ]

    fields = []
    values = []

    for field in allowed:
        if field in data and data[field] not in ("", None):
            fields.append(f"{field} = %s")
            values.append(data[field])

    if not fields:
        return {"message": "Nimic de modificat"}

    sql = f"""
    UPDATE shows
    SET {', '.join(fields)}
    WHERE show_id = %s
    """

    with get_conn() as conn:
        cur = conn.cursor()
        cur.execute(sql, (*values, show_id))
        conn.commit()

    return {"message": "Show modificat cu succes"}


# def delete_show_by_title(title: str):
    with get_conn() as conn:
        cur = conn.cursor()
        cur.execute("DELETE FROM shows WHERE title = %s", (title,))
        conn.commit()

    return {"message": "Show sters cu succes"}

def delete_show_by_title(title: str) -> bool:
    with get_conn() as conn:
        cur = conn.cursor()

        cur.execute("SELECT show_id FROM shows WHERE title=%s", (title,))
        row = cur.fetchone()
        if not row:
            return False
        show_id = row[0]
        cur.execute("DELETE FROM tickets WHERE show_id=%s", (show_id,))

        try:
            cur.execute("DELETE FROM performances WHERE show_id=%s", (show_id,))
        except:
            pass
        
        try:
            cur.execute("DELETE FROM orders WHERE show_id=%s", (show_id,))
        except:
            pass

        try:
            cur.execute("DELETE FROM review_feedback WHERE show_id=%s", (show_id,))
        except:
            pass

        try:
            cur.execute("DELETE FROM venues WHERE show_id=%s", (show_id,))
        except:
            pass
        
        try:
            cur.execute("DELETE FROM staff WHERE show_id=%s", (show_id,))
        except:
            pass

        cur.execute("DELETE FROM shows WHERE show_id=%s", (show_id,))

        conn.commit()
        return True