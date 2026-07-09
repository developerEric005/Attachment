CREATE DATABASE CourtCaseManagement;
GO USE CourtCaseManagement;
GO CREATE TABLE Judges (
        JudgeID INT IDENTITY(1, 1) PRIMARY KEY,
        JudgeName VARCHAR(100) NOT NULL,
        Court VARCHAR(100)
    );
CREATE TABLE CourtRooms (
    CourtRoomID INT IDENTITY(1, 1) PRIMARY KEY,
    RoomName VARCHAR(50),
    Location VARCHAR(100)
);
CREATE TABLE Cases (
    CaseID INT IDENTITY(1, 1) PRIMARY KEY,
    CaseNumber VARCHAR(30) UNIQUE,
    CaseType VARCHAR(50),
    FilingDate DATE,
    Status VARCHAR(20),
    JudgeID INT,
    CourtRoomID INT,
    FOREIGN KEY (JudgeID) REFERENCES Judges(JudgeID),
    FOREIGN KEY (CourtRoomID) REFERENCES CourtRooms(CourtRoomID)
);
CREATE TABLE Litigants (
    LitigantID INT IDENTITY(1, 1) PRIMARY KEY,
    FullName VARCHAR(100),
    Role VARCHAR(30),
    CaseID INT,
    FOREIGN KEY (CaseID) REFERENCES Cases(CaseID)
);
CREATE TABLE Hearings (
    HearingID INT IDENTITY(1, 1) PRIMARY KEY,
    CaseID INT,
    HearingDate DATE,
    Outcome VARCHAR(100),
    FOREIGN KEY (CaseID) REFERENCES Cases(CaseID)
);
INSERT INTO Judges (JudgeName, Court)
VALUES ('Justice Mwangi', 'High Court'),
    ('Justice Wanjiru', 'Environment Court');
INSERT INTO CourtRooms (RoomName, Location)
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
SELECT *
FROM Judges;
SELECT *
FROM CourtRooms;
SELECT *
FROM Cases;
SELECT *
FROM Litigants;
SELECT *
FROM Hearings;