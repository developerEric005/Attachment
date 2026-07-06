Unnormalized Data
CaseNumber Judge CourtRoom Litigant
JR001 Justice Mwangi Room 1 John
JR001 Justice Mwangi Room 1 Mary

I observed:

Duplicate judge names.
Duplicate courtroom names.
Repeated case information.
First Normal Form (1NF)

I ensured that every column contained only atomic values and that each record had a unique primary key.

Example

CaseID CaseNumber Judge CourtRoom
Second Normal Form (2NF)

I removed partial dependencies by separating Judges and CourtRooms into their own tables.

Third Normal Form (3NF)

I removed transitive dependencies by ensuring that each table stored information about only one entity.

Final tables

Cases
Judges
CourtRooms
Litigants
Hearings
