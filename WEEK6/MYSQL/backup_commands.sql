USE CourtCaseManagement;

SHOW TABLES;

SELECT * FROM Hearings;

DELETE FROM Hearings
WHERE HearingID=2;

SELECT * FROM Hearings;