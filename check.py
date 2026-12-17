"""Reconcile the report against two independent transaction ledgers."""
from pathlib import Path
import sqlite3

db = sqlite3.connect(':memory:')
sql = lambda name: Path(name + '.sql').read_text()
db.executescript(sql('fixture'))
wrong = db.execute(sql('broken')).fetchall()
report = db.execute(sql('fixed')).fetchall()
assert wrong == [('North', 0), ('South', 24000)]
assert report == [('North', 2, 2500, 2500, 0), ('South', 2, 15000, 1500, 13500)]
print('Original:', wrong, 'Corrected:', report)
for i in range(100):
    db.execute('INSERT INTO refunds VALUES (?,1,?)', (100+i, i+1))
    total = sum(row[-1] for row in db.execute(sql('fixed')))
    independent = db.execute("""
        SELECT (SELECT SUM(cents) FROM charges WHERE status='paid')
             - (SELECT SUM(cents) FROM refunds)
    """).fetchone()[0]
    assert total == independent, (i, total, independent)
print('PASS: 100 additional reconciliation checks')
