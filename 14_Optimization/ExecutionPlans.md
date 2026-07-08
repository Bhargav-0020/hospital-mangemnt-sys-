# Execution Plans (Conceptual)

Execution plans show how the database will run a query: which indexes are used, join order, estimated row counts, and costly operators.

## What to look for

- Full table scans on large tables
- Joins without indexes on join keys
- Huge estimated vs actual row count differences
- Sort/temporary table operations on large datasets

## How to use (MySQL)

- `EXPLAIN <query>;`
- `EXPLAIN ANALYZE <query>;` (MySQL 8.0.18+)

## How to use (SQL Server)

- Include Actual Execution Plan in SSMS
- Use `SET STATISTICS IO ON;` and `SET STATISTICS TIME ON;`

