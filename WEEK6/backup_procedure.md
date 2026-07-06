Database Backup Procedure

During this practical session, I created a backup of the CourtCaseManagement database using MySQL Workbench.

Steps Followed

1. Opened MySQL Workbench.
2. Selected **Server > Data Export**.
3. Chose the CourtCaseManagement database.
4. Selected **Export to Self-Contained File**.
5. Saved the backup as `CourtCaseManagement_Backup.sql`.
6. Started the export process.
7. Verified that the backup file was successfully created.

Observation

The backup file contained SQL statements for creating the database objects and inserting all existing records. This file can be used to recover the database in case of accidental data loss or system failure.
