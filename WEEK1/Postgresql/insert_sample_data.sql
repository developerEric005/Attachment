INSERT INTO Judges(JudgeName, Court)
VALUES ('Justice Mwangi', 'High Court'),
    ('Justice Wanjiru', 'Environment Court');
INSERT INTO CourtRooms(RoomName, Location)
VALUES ('Room A', 'Nairobi'),
    ('Room B', 'Nakuru');
INSERT INTO Cases (
        CaseNumber,
        CaseType,
        FilingDate,
        Status,
        JudgeID,
        CourtRoomID
    )
VALUES ('JR/2026/001', 'Civil', '2026-01-12', 'Active', 1, 1),
    (
        'JR/2026/002',
        'Criminal',
        '2026-02-05',
        'Pending',
        2,
        2
    );
INSERT INTO Litigants (FullName, Role, CaseID)
VALUES ('John Kamau', 'Plaintiff', 1),
    ('Mary Wambui', 'Defendant', 1);
INSERT INTO Hearings (CaseID, HearingDate, Outcome)
VALUES (1, '2026-02-15', 'Adjourned'),
    (2, '2026-03-10', 'Ongoing');