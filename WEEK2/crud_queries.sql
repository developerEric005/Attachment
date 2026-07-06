-- SELECT
SELECT *
FROM Judges;
-- INSERT
INSERT INTO Cases (
        CaseNumber,
        CaseType,
        FilingDate,
        Status,
        JudgeID,
        CourtRoomID
    )
VALUES ('JR/2026/003', 'Family', '2026-06-10', 'Active', 1, 2);
-- UPDATE
UPDATE Cases
SET Status = 'Closed'
WHERE CaseID = 1;
-- DELETE
DELETE FROM Cases
WHERE CaseID = 3;