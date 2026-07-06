Entity Relationship Diagram

The Court Case Management System consists of five related tables.

- Judges
- Cases
- CourtRooms
- Litigants
- Hearings

Relationships

- One Judge can preside over many Cases.
- One CourtRoom can host many Cases.
- One Case can have many Hearings.
- One Case can have many Litigants.

The relationships are enforced using foreign keys to maintain referential integrity.
