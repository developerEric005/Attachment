CREATE TABLE Judges (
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