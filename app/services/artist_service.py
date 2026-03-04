from app.db.session import get_conn


def get_all_artists():
    sql = """
    SELECT 
        a.name,
        a.stage_name,
        g.name AS genre_name,
        a.bio,
        a.email,
        a.phone
    FROM artists a
    LEFT JOIN artist_genres ga ON ga.artist_id = a.artist_id
    LEFT JOIN genres g ON g.genre_id = ga.genre_id
    ORDER BY a.name ASC
    """
    with get_conn() as conn:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql)
        return cur.fetchall()


# def create_artist(data: dict):
#     sql = """
#     INSERT INTO artists (
#         name,
#         stage_name,
#         bio,
#         email,
#         phone
#     )
#     VALUES (%s,%s,%s,%s,%s)
#     """

#     with get_conn() as conn:
#         cur = conn.cursor()
#         cur.execute(sql, (
#             data.get("name"),
#             data.get("stage_name"),
#             data.get("bio"),
#             data.get("email"),
#             data.get("phone")
#         ))
#         conn.commit()

#     return {"message": "Artist adaugat cu succes"}

def create_artist(data):
    with get_conn() as conn:
        cur = conn.cursor()
        cur.execute("""
            INSERT INTO artists (name, stage_name, bio, email, phone)
            VALUES (%s, %s, %s, %s, %s)
        """, (
            data.get("name"),
            data.get("stage_name"),
            data.get("bio"),
            data.get("email"),
            data.get("phone")
        ))
        conn.commit()
        return {"status": "ok"}


def update_artist(artist_id: int, data: dict):
    allowed = [
        "name",
        "stage_name",
        "bio",
        "email",
        "phone"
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
    UPDATE artists
    SET {', '.join(fields)}
    WHERE artist_id = %s
    """

    with get_conn() as conn:
        cur = conn.cursor()
        cur.execute(sql, (*values, artist_id))
        conn.commit()

    return {"message": "Artist modificat cu succes"}



def delete_artist_by_name(name: str) -> bool:
    with get_conn() as conn:
        cur = conn.cursor()

        cur.execute("SELECT artist_id FROM artists WHERE name=%s", (name,))
        row = cur.fetchone()
        if not row:
            return False

        artist_id = row[0]

        cur.execute("DELETE FROM artist_genres WHERE artist_id=%s", (artist_id,))
        cur.execute("DELETE FROM performance WHERE artist_id=%s", (artist_id,))
        cur.execute("DELETE FROM artists WHERE artist_id=%s", (artist_id,))

        conn.commit()
        return True