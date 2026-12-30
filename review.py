import csv
from pathlib import Path
import sqlite3
import sys

folder = Path(__file__).parent


def review(db):
    return db.execute((folder / "review.sql").read_text())


if __name__ == "__main__":
    db = sqlite3.connect(":memory:")
    db.executescript((folder / "seed.sql").read_text())
    rows = review(db)
    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow([field[0] for field in rows.description])
    writer.writerows(rows)
    db.close()
