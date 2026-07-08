# Query Optimization Notes

## Common improvements

- Filter early: add selective `WHERE` clauses before joining large tables.
- Return only needed columns (avoid `SELECT *` in reports).
- Use proper indexes for join keys and filter columns.
- Avoid functions on indexed columns in filters (can prevent index usage).

## Example

If you frequently query “appointments for a doctor in a date range”, an index on `(doctor_id, appointment_datetime)` helps.

See `Indexes.sql`.

