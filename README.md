# Hospital Management System (SQL)

This project is a complete, end-to-end SQL practice project that models a small hospital: patients, staff, departments, appointments, admissions, pharmacy, billing, insurance, and medical records.

## What’s inside

- `01_Project_Documentation/`: Project write-up (problem, objectives, architecture, etc.)
- `02_Database/`: Database + schema scripts (create, constraints, relationships, maintenance scripts)
- `03_ER_Diagram/`: ER diagram source (`.drawio`) and image (if you export it)
- `04_SampleData/`: Sample inserts for every table
- `05_CRUD/`: Insert/Update/Delete/Select examples
- `06_SQL_Basics/`: Beginner → advanced query practice
- `07_Joins/`: Join examples for this schema
- `08_Functions/`: SQL built-in functions examples
- `09_Views/`: Views for reporting
- `10_StoredProcedures/`: Procedures (common operations)
- `11_Functions/`: User-defined functions
- `12_Triggers/`: Triggers for auditing + integrity
- `13_Reports/`: Reporting queries
- `14_Optimization/`: Indexing + optimization notes
- `15_Security/`: Users/roles/permissions + backup/restore templates
- `16_ETL/`: Import/export templates

## Quick start (deploy locally)

These scripts are written to be **mostly ANSI SQL** with a **MySQL-friendly** default. If you’re using SQL Server or PostgreSQL, you may need minor syntax adjustments (e.g., auto-increment/identity, date functions).

Recommended execution order:

1. `02_Database/CreateDatabase.sql`
2. `02_Database/CreateTables.sql`
3. `02_Database/Constraints.sql`
4. `02_Database/Relationships.sql`
5. (Optional) `02_Database/AlterTables.sql` and `02_Database/RenameTables.sql`
6. Load sample data from `04_SampleData/` (run `Departments.sql` first)
7. Run practice queries from `05_CRUD/`, `06_SQL_Basics/`, `07_Joins/`, `08_Functions/`
8. Create views/procedures/functions/triggers from folders `09_Views/` to `12_Triggers/`

## Notes about ER diagram and spreadsheet

- `03_ER_Diagram/ERDiagram.drawio` is included. Open it in diagrams.net (draw.io) and export a PNG as `ERDiagram.png`.
- `01_Project_Documentation/DataDictionary.xlsx` is a **spreadsheet placeholder** you can open and save as a real Excel file. (Git can store `.xlsx`, but generating a real binary Excel file isn’t reliable in a text-only environment.)

