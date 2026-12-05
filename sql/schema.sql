CREATE TABLE observations (
    control TEXT NOT NULL,
    owner TEXT NOT NULL,
    tested INTEGER NOT NULL,
    exceptions INTEGER NOT NULL,
    age_days INTEGER NOT NULL,
    evidence TEXT NOT NULL
) STRICT;
