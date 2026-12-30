import sqlite3
import unittest
from review import review, folder as root


class Checks(unittest.TestCase):
    def test_review_and_remediation(self):
        db = sqlite3.connect(":memory:")
        self.addCleanup(db.close)
        db.executescript((root / "seed.sql").read_text())
        self.assertEqual([(r[0],r[3]) for r in review(db)],
                         [(2,"Inactive owner"),(3,"Outside team policy"),(99,"Missing staff record")])
        db.execute("DELETE FROM grants WHERE staff_id IN (2,3,99)")
        self.assertEqual(list(review(db)), [])
