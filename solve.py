"""10 SQL window function problems on a small made-up sales table (SQLite)."""
import sqlite3
import random
from datetime import date, timedelta

random.seed(42)
db = sqlite3.connect(":memory:")
db.execute("CREATE TABLE sales (sale_date TEXT, region TEXT, amount INTEGER)")
for d in range(90):
    day = date(2026, 1, 1) + timedelta(days=d)
    for region in ("North", "South"):
        db.execute("INSERT INTO sales VALUES (?,?,?)", (day.isoformat(), region, random.randint(100, 1000)))

text = open("queries.sql").read()
for block in text.split("-- Q")[1:]:
    title, query = block.split("\n", 1)
    cur = db.execute(query)
    cols = [c[0] for c in cur.description]
    rows = cur.fetchall()
    print(f"\nQ{title}")
    print(" | ".join(cols))
    for row in rows[:6]:
        print(" | ".join(str(v) for v in row))
    print(f"({len(rows)} rows)")
