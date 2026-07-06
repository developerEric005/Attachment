USE CourtCaseManagement;
SHOW INDEX
FROM Cases;
SHOW INDEX
FROM Judges;
EXPLAIN
SELECT *
FROM Cases
WHERE Status = 'Active';
EXPLAIN
SELECT *
FROM Judges
WHERE JudgeName = 'Justice Mwangi';
EXPLAIN
SELECT c.CaseNumber,
    c.CaseType,
    j.JudgeName,
    cr.RoomName
FROM Cases c
    JOIN Judges j ON c.JudgeID = j.JudgeID
    JOIN CourtRooms cr ON c.CourtRoomID = cr.CourtRoomID
WHERE c.Status = 'Active';