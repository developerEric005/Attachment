CREATE TABLE Judges (
    JudgeID SERIAL PRIMARY KEY,
    JudgeName VARCHAR(100) NOT NULL,
    CourtStation VARCHAR(100)
);
CREATE TABLE CourtRooms (
    CourtRoomID SERIAL PRIMARY KEY,
    RoomName VARCHAR(50)
);
CREATE TABLE Cases (
    CaseID SERIAL PRIMARY KEY,
    CaseNumber VARCHAR(30) UNIQUE,
    CaseType VARCHAR(30),
    FilingDate DATE,
    Status VARCHAR(20),
    JudgeID INT,
    CourtRoomID INT,
    FOREIGN KEY (JudgeID) REFERENCES Judges(JudgeID),
    FOREIGN KEY (CourtRoomID) REFERENCES CourtRooms(CourtRoomID)
);
CREATE TABLE Litigants (
    LitigantID SERIAL PRIMARY KEY,
    FullName VARCHAR(100),
    Phone VARCHAR(20),
    CaseID INT,
    FOREIGN KEY (CaseID) REFERENCES Cases(CaseID)
);
CREATE TABLE Hearings (
    HearingID SERIAL PRIMARY KEY,
    CaseID INT,
    HearingDate DATE,
    Outcome VARCHAR(100),
    FOREIGN KEY (CaseID) REFERENCES Cases(CaseID)
);