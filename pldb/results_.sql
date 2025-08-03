--
-- File generated with SQLiteStudio v3.4.4 on Sun Nov 12 22:19:29 2023
--
-- Text encoding used: System
--
PRAGMA foreign_keys = off;
BEGIN TRANSACTION;

-- Table: results_
DROP TABLE IF EXISTS results_;

CREATE TABLE IF NOT EXISTS results_ (
    [Result Date] TEXT,
    [Home Team]   TEXT,
    [Home Score]  INTEGER,
    [Away Score]  INTEGER,
    [Away Team]   TEXT,
    Pld           BIGINT,
    W             INTEGER,
    D             INTEGER,
    L             INTEGER,
    Pts           INTEGER
);

INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 27 Aug', 'Burnley', 1, 3, 'Aston Villa', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 27 Aug', 'Sheffield United', 1, 2, 'Manchester City', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 27 Aug', 'Newcastle United', 1, 2, 'Liverpool', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 26 Aug', 'AFC Bournemouth', 0, 2, 'Tottenham Hotspur', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 26 Aug', 'Arsenal', 2, 2, 'Fulham', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 26 Aug', 'Brentford', 1, 1, 'Crystal Palace', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 26 Aug', 'Everton', 0, 1, 'Wolverhampton Wanderers', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 26 Aug', 'Manchester United', 3, 2, 'Nottingham Forest', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 26 Aug', 'Brighton & Hove Albion', 1, 3, 'West Ham United', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Wed 25 Aug', 'Chelsea', 3, 0, 'Luton Town', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Sat 21 Aug', 'Crystal Palace', 0, 1, 'Arsenal', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 20 Aug', 'Aston Villa', 4, 0, 'Everton', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 20 Aug', 'West Ham United', 3, 1, 'Chelsea', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 19 Aug', 'Fulham', 0, 3, 'Brentford', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 19 Aug', 'Liverpool', 3, 1, 'AFC Bournemouth', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 19 Aug', 'Wolverhampton Wanderers', 1, 4, 'Brighton & Hove Albion', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 19 Aug', 'Tottenham Hotspur', 2, 0, 'Manchester United', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 19 Aug', 'Manchester City', 1, 0, 'Newcastle United', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Wed 18 Aug', 'Nottingham Forest', 2, 1, 'Sheffield United', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Sat 14 Aug', 'Manchester United', 1, 0, 'Wolverhampton Wanderers', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 13 Aug', 'Brentford', 2, 2, 'Tottenham Hotspur', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 13 Aug', 'Chelsea', 1, 1, 'Liverpool', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 12 Aug', 'Arsenal', 2, 1, 'Nottingham Forest', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 12 Aug', 'AFC Bournemouth', 1, 1, 'West Ham United', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 12 Aug', 'Brighton & Hove Albion', 4, 1, 'Luton Town', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 12 Aug', 'Everton', 0, 1, 'Fulham', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 12 Aug', 'Sheffield United', 0, 1, 'Crystal Palace', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 12 Aug', 'Newcastle United', 5, 1, 'Aston Villa', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Wed 11 Aug', 'Burnley', 0, 3, 'Manchester City', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 27 Aug', 'Aston Villa', 6, 1, 'Brighton & Hove Albion', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 27 Aug', 'AFC Bournemouth', 0, 4, 'Arsenal', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 27 Aug', 'Everton', 1, 2, 'Luton Town', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 26 Aug', 'Manchester United', 0, 1, 'Crystal Palace', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 26 Aug', 'Newcastle United', 2, 0, 'Burnley', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 26 Aug', 'West Ham United', 2, 0, 'Sheffield United', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 26 Aug', 'Wolverhampton Wanderers', 2, 1, 'Manchester City', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 26 Aug', 'Tottenham Hotspur', 2, 1, 'Liverpool', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 26 Aug', 'Arsenal', 2, 2, 'Tottenham Hotspur', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Wed 25 Aug', 'Brighton & Hove Albion', 3, 1, 'AFC Bournemouth', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Sat 21 Aug', 'Chelsea', 0, 1, 'Aston Villa', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 20 Aug', 'Liverpool', 3, 1, 'West Ham United', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 20 Aug', 'Sheffield United', 0, 8, 'Newcastle United', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 19 Aug', 'Crystal Palace', 0, 0, 'Fulham', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 19 Aug', 'Luton Town', 1, 1, 'Wolverhampton Wanderers', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 19 Aug', 'Manchester City', 2, 0, 'Nottingham Forest', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 19 Aug', 'Brentford', 1, 3, 'Everton', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 19 Aug', 'Burnley', 0, 1, 'Manchester United', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Wed 18 Aug', 'Nottingham Forest', 1, 1, 'Burnley', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Sat 14 Aug', 'AFC Bournemouth', 0, 0, 'Chelsea', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 13 Aug', 'Everton', 0, 1, 'Arsenal', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 13 Aug', 'Wolverhampton Wanderers', 1, 3, 'Liverpool', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 12 Aug', 'Aston Villa', 3, 1, 'Crystal Palace', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 12 Aug', 'Fulham', 1, 0, 'Luton Town', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 12 Aug', 'Manchester United', 1, 3, 'Brighton & Hove Albion', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 12 Aug', 'Tottenham Hotspur', 2, 1, 'Sheffield United', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 12 Aug', 'West Ham United', 1, 3, 'Manchester City', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 12 Aug', 'Newcastle United', 1, 0, 'Brentford', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Wed 11 Aug', 'Crystal Palace', 3, 2, 'Wolverhampton Wanderers', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 03 Sep', 'Liverpool', 3, 0, 'Aston Villa', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 03 Sep', 'Arsenal', 3, 1, 'Manchester United', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 02 Sep', 'Sheffield United', 2, 2, 'Everton', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 02 Sep', 'Brentford', 2, 2, 'AFC Bournemouth', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 02 Sep', 'Burnley', 2, 5, 'Tottenham Hotspur', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 02 Sep', 'Chelsea', 0, 1, 'Nottingham Forest', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 02 Sep', 'Manchester City', 5, 1, 'Fulham', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 02 Sep', 'Brighton & Hove Albion', 3, 1, 'Newcastle United', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Wed 01 Sep', 'Luton Town', 1, 2, 'West Ham United', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 27 Aug', 'West Ham United', 0, 1, 'Everton', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 27 Aug', 'Aston Villa', 3, 1, 'Luton Town', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 27 Aug', 'Brighton & Hove Albion', 1, 1, 'Fulham', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 26 Aug', 'Liverpool', 3, 0, 'Nottingham Forest', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 26 Aug', 'Manchester United', 0, 3, 'Manchester City', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 26 Aug', 'Chelsea', 0, 2, 'Brentford', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 26 Aug', 'Arsenal', 5, 0, 'Sheffield United', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 26 Aug', 'AFC Bournemouth', 2, 1, 'Burnley', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 26 Aug', 'Wolverhampton Wanderers', 2, 2, 'Newcastle United', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Wed 25 Aug', 'Crystal Palace', 1, 2, 'Tottenham Hotspur', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Sat 21 Aug', 'Tottenham Hotspur', 2, 0, 'Fulham', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 20 Aug', 'Aston Villa', 4, 1, 'West Ham United', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 20 Aug', 'Liverpool', 2, 0, 'Everton', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 19 Aug', 'AFC Bournemouth', 1, 2, 'Wolverhampton Wanderers', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 19 Aug', 'Brentford', 3, 0, 'Burnley', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 19 Aug', 'Manchester City', 2, 1, 'Brighton & Hove Albion', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 19 Aug', 'Newcastle United', 4, 0, 'Crystal Palace', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 19 Aug', 'Nottingham Forest', 2, 2, 'Luton Town', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Wed 18 Aug', 'Chelsea', 2, 2, 'Arsenal', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Sat 14 Aug', 'Sheffield United', 1, 2, 'Manchester United', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 13 Aug', 'Brighton & Hove Albion', 2, 2, 'Liverpool', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 13 Aug', 'West Ham United', 2, 2, 'Newcastle United', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 12 Aug', 'Wolverhampton Wanderers', 1, 1, 'Aston Villa', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 12 Aug', 'Arsenal', 1, 0, 'Manchester City', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 12 Aug', 'Luton Town', 0, 1, 'Tottenham Hotspur', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 12 Aug', 'Burnley', 1, 4, 'Chelsea', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 12 Aug', 'Everton', 3, 0, 'AFC Bournemouth', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 12 Aug', 'Fulham', 3, 1, 'Sheffield United', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Wed 11 Aug', 'Manchester United', 2, 1, 'Brentford', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 03 Sep', 'Crystal Palace', 0, 0, 'Nottingham Forest', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Fri 03 Sep', 'Luton Town', 1, 2, 'Burnley', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 02 Sep', 'Fulham', 0, 2, 'Chelsea', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Thu 02 Sep', 'Nottingham Forest', 1, 1, 'Brentford', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Sat 04 Nov', 'Fulham', 0, 1, 'Manchester United', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Sat 04 Nov', 'Brentford', 3, 2, 'West Ham United', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Sat 04 Nov', 'Burnley', 0, 2, 'Crystal Palace', 1, 1, 0, 0, 3);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Sat 04 Nov', 'Everton', 1, 1, 'Brighton & Hove Albion', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Sat 04 Nov', 'Manchester City', 6, 1, 'AFC Bournemouth', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Sat 04 Nov', 'Sheffield United', 2, 1, 'Wolverhampton Wanderers', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Sat 04 Nov', 'Newcastle United', 1, 0, 'Arsenal', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Sun 05 Nov', 'Nottingham Forest', 2, 0, 'Aston Villa', 1, 0, 0, 1, 0);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Sun 05 Nov', 'Luton Town', 1, 1, 'Liverpool', 1, 0, 1, 0, 1);
INSERT INTO results_ ("Result Date", "Home Team", "Home Score", "Away Score", "Away Team", Pld, W, D, L, Pts) VALUES ('Mon 06 Nov', 'Tottenham Hotspur', 1, 4, 'Chelsea', 1, 1, 0, 0, 3);

COMMIT TRANSACTION;
PRAGMA foreign_keys = on;
