SELECT c.CaseNumber,
    j.JudgeName,
    cr.RoomName
FROM Cases c
    JOIN Judges j ON c.JudgeID = j.JudgeID
    JOIN CourtRooms cr ON c.CourtRoomID = cr.CourtRoomID;