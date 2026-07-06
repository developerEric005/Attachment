Week 8 Documentation

Objective

During this week, I learned how to use database views and triggers to improve data retrieval and automate database operations.

Practical Activities

I created a view named `CaseSummary` to display case details together with the assigned judge and courtroom information. I also created an audit table to store activity logs and implemented an `AFTER INSERT` trigger that automatically records every new case added to the database.

Testing

I inserted a new case into the `Cases` table and verified that the trigger automatically added a corresponding record to the `CaseAudit` table. I also queried the `CaseSummary` view to confirm that it displayed the expected information from multiple related tables.

Observation

I observed that views simplify complex SQL queries by presenting data in a single virtual table. I also observed that triggers execute automatically when predefined events occur, making them useful for maintaining audit trails and enforcing business rules.
