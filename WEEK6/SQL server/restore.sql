USE master;

RESTORE DATABASE CourtCaseManagement
FROM DISK = 'C:\Backup\CourtCaseManagement.bak'
WITH REPLACE;
