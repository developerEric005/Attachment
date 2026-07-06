USE CourtCaseManagement;
CREATE VIEW CaseSummary AS
SELECT c.CaseID,
    c.CaseNumber,
    c.CaseType,
    c.Status,
    j.JudgeName,
    cr.RoomName
FROM Cases c
    JOIN Judges j ON c.JudgeID = j.JudgeID
    JOIN CourtRooms cr ON c.CourtRoomID = cr.CourtRoomID;