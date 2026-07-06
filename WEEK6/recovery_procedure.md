Database Recovery Procedure

To restore the database after data loss, I used the backup file created earlier.

Steps Followed

1. Opened MySQL Workbench.
2. Selected **Server > Data Import**.
3. Chose the `CourtCaseManagement_Backup.sql` file.
4. Imported the backup into the CourtCaseManagement database.
5. Executed a SELECT query to verify that all records had been restored.

Observation

The deleted record was successfully recovered after importing the backup file. This confirmed that the backup process had captured all the database objects and data correctly.
