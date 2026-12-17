# Why did a $135 sales report show $240?

A synthetic checkout audit in SQLite. Run **python check.py** with Python 3.12 from this folder. It creates an in-memory database, reproduces the defect and checks the correction.

| Region | Orders | Original net | Paid | Refunded | Correct net |
|---|---:|---:|---:|---:|---:|
| South | 2 | $240 | $150 | $15 | $135 |
| North | 2 | $0 | $25 | $25 | $0 |

## Trace the extra $105

In [the fixture](fixture.sql), order 1 has two legitimate $60 charges and refunds of $10 and $5. [The original join](broken.sql) pairs each charge with each refund. That doubles the order's $105 net. Order 2 adds $30 in both versions.

[The fix](fixed.sql) totals each ledger by order before joining. DISTINCT on amounts would discard a legitimate $60 charge. Left joins retain the unpaid order, and failed payments contribute nothing.

## Acceptance criteria

[The test](check.py) checks each region, then adds 100 refunds one at a time and compares every new result with independent ledger totals. The extra refunds deliberately stress negative balances. All amounts use integer cents in a single currency. This is a payments report, not accrual accounting.
