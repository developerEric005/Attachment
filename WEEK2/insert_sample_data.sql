INSERT INTO Judges (JudgeName, CourtStation)
VALUES ('Justice Mwangi', 'Nairobi'),
    ('Justice Wanjiku', 'Nakuru');
INSERT INTO CourtRooms (RoomName)
VALUES ('Court Room 1'),
    ('Court Room 2');
INSERT INTO Cases (
        CaseNumber,
        CaseType,
        FilingDate,
        Status,
        JudgeID,
        CourtRoomID
    )
VALUES ('JR/2026/001', 'Civil', '2026-06-01', 'Active', 1, 1),
    (
        'JR/2026/002',
        'Criminal',
        '2026-06-03',
        'Pending',
        2,
        2
    );
INSERT INTO Litigants (FullName, Phone, CaseID)
VALUES ('John Kamau', '0712345678', 1),
    ('Mary Wanjiru', '0723456789', 2);
INSERT INTO Hearings (CaseID, HearingDate, Outcome)
VALUES (1, '2026-07-10', 'Adjourned'),
    (2, '2026-07-15', 'Scheduled');