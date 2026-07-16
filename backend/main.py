import os
import sqlite3
from pathlib import Path
from fastapi import FastAPI
from fastapi.staticfiles import StaticFiles
from fastapi.middleware.cors import CORSMiddleware

BASE_DIR = Path(__file__).resolve().parent.parent
DB_PATH = BASE_DIR / "library.db"
SCHEMA_PATH = BASE_DIR / "schema.sql"

app = FastAPI(title="Поиск по библиотеке Центра")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)


def init_db_if_needed():
    if not DB_PATH.exists():
        conn = sqlite3.connect(DB_PATH)
        conn.executescript(SCHEMA_PATH.read_text(encoding="utf-8"))
        conn.commit()
        conn.close()


def lower_ru(value):
    return value.lower() if value is not None else value


def get_conn():
    conn = sqlite3.connect(DB_PATH)
    conn.row_factory = sqlite3.Row
    conn.create_function("LOWER_RU", 1, lower_ru)
    return conn


@app.on_event("startup")
def on_startup():
    init_db_if_needed()

REFERENCE_TABLES = {
    "author":     ("authors",     "book_authors",     "author_id"),
    "country":    ("countries",   "book_countries",   "country_id"),
    "period":     ("periods",     "book_periods",     "period_id"),
    "theme":      ("themes",      "book_themes",      "theme_id"),
    "person":     ("persons",     "book_persons",     "person_id"),
    "discipline": ("disciplines", "book_disciplines", "discipline_id"),
    "subject":    ("subjects",    "book_subjects",    "subject_id"),
    "museum":     ("museums",     "book_museums",     "museum_id"),
}


@app.get("/api/filters")
def get_filters():
    conn = get_conn()
    cur = conn.cursor()
    result = {}
    for key, (table, _junction, _fk) in REFERENCE_TABLES.items():
        cur.execute(f"SELECT id, name FROM {table} ORDER BY name")
        result[table] = [dict(row) for row in cur.fetchall()]
    conn.close()
    return result


@app.get("/api/search")
def search(
    text: str = "",
    author_id: int = 0,
    country_id: int = 0,
    period_id: int = 0,
    theme_id: int = 0,
    person_id: int = 0,
    discipline_id: int = 0,
    subject_id: int = 0,
    museum_id: int = 0,
):
    conn = get_conn()
    cur = conn.cursor()

    query = "SELECT DISTINCT b.* FROM books b"
    joins = []
    conditions = []
    params = []

    filter_values = {
        "author": author_id,
        "country": country_id,
        "period": period_id,
        "theme": theme_id,
        "person": person_id,
        "discipline": discipline_id,
        "subject": subject_id,
        "museum": museum_id,
    }

    for key, value in filter_values.items():
        if value:
            _table, junction, fk = REFERENCE_TABLES[key]
            alias = f"j_{key}"
            joins.append(f"JOIN {junction} {alias} ON {alias}.book_id = b.id")
            conditions.append(f"{alias}.{fk} = ?")
            params.append(value)

    if text:
        conditions.append("LOWER_RU(b.title) LIKE LOWER_RU(?)")
        params.append(f"%{text}%")

    query += " " + " ".join(joins)
    if conditions:
        query += " WHERE " + " AND ".join(conditions)
    query += " ORDER BY b.title"

    cur.execute(query, params)
    books = [dict(row) for row in cur.fetchall()]

    for book in books:
        bid = book["id"]

        cur.execute(
            "SELECT a.name, ba.role FROM authors a JOIN book_authors ba ON ba.author_id=a.id WHERE ba.book_id=?",
            (bid,),
        )
        book["authors"] = [dict(r) for r in cur.fetchall()]

        for key, (table, junction, fk) in REFERENCE_TABLES.items():
            if key == "author":
                continue
            cur.execute(
                f"SELECT t.name FROM {table} t JOIN {junction} j ON j.{fk}=t.id WHERE j.book_id=?",
                (bid,),
            )
            book[f"{key}s"] = [r["name"] for r in cur.fetchall()]

    conn.close()
    return books


frontend_dir = BASE_DIR / "frontend"
app.mount("/", StaticFiles(directory=frontend_dir, html=True), name="frontend")


if __name__ == "__main__":
    import uvicorn
    port = int(os.environ.get("PORT", 8000))
    uvicorn.run(app, host="0.0.0.0", port=port)
