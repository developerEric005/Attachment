Week 5 Documentation

Objective

During this week, I learned how to secure the Court Case Management database by creating user accounts and assigning appropriate privileges.

User Accounts

I created three database users:

- db_admin
- court_clerk
- auditor

Each user was assigned different privileges based on their responsibilities.

Privileges Assigned

The database administrator received full access to the database. The court clerk was allowed to view, add and update records, while the auditor was granted read-only access.

Testing User Permissions

I tested each user account by performing different SQL operations. The administrator was able to execute all commands. The court clerk successfully inserted and updated records but could not perform restricted operations after privileges were revoked. The auditor was only able to retrieve records using SELECT statements.

Observation

The practical exercise demonstrated how database security can be enforced through user accounts and privileges. Assigning appropriate permissions helps protect sensitive information and prevents unauthorized modifications to the database.
