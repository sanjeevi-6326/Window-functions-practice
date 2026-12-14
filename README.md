# SQL Window Functions: 10 Problems

**Database:** SQLite (through Python). **Data:** made-up sample sales, 2 regions x 90 days (Jan to Mar 2026, full months), fixed random seed.

## Run
    python solve.py

Queries are in `queries.sql`, results (first 6 rows of each) in `output.txt`.

| # | Problem | Function |
|---|---|---|
| 1 | Previous day's sales | LAG |
| 2 | Next day's sales | LEAD |
| 3 | Day-on-day change | LAG |
| 4 | Running total | SUM OVER |
| 5 | 7-day moving average | AVG with ROWS frame |
| 6 | Month-to-date total | SUM OVER |
| 7 | Month-on-month growth | LAG |
| 8 | Top 3 days | RANK |
| 9 | Share of region total | SUM OVER |
| 10 | Days beating the previous day | LAG + CTE |

## Choices
- `PARTITION BY region` keeps each region's calculation separate.
- `ROWS BETWEEN 6 PRECEDING AND CURRENT ROW` covers 7 days because there is exactly one row per region per day.
- A CTE is used to filter on a window result, since window functions are not allowed in `WHERE`.

## What I would do differently next time
Test with missing dates and use a real public dataset.
