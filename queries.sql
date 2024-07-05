-- In this SQL file, write (and comment!) the typical SQL queries users will run on your database

-- Find all the players that played for Manchester United during the 23/24 season.
SELECT *
FROM "players"
WHERE "team_id" IN (
    SELECT "id"
    FROM "teams"
    WHERE "name" = 'Manchester United'
);

-- Find the top 10 goal scorers during the 23/24 Premier League season. If they have the same amount of goals, their order will be  defined by the amount of assists they have.
SELECT *
FROM "players"
ORDER BY "goals" DESC,
"assists" DESC
LIMIT 10;

-- Find the coach for a given team
SELECT *
FROM "coaches"
WHERE "team_id" IN (
    SELECT "id"
    FROM "teams"
    WHERE "name" = 'Liverpool'
);

-- Find all the teams that are from London
SELECT *
FROM "teams"
WHERE "city" = 'London';

-- Find all the games that took place before 2024 during the 23/24 season.
SELECT *
FROM "fixtures"
WHERE "date" < '2024-01-01T00:00:00+00:00';

-- Find all the leagues
SELECT * FROM "leagues";

-- Add a new fixture
INSERT INTO "fixtures" ("id", "home_id", "home", "home_goals", "away_goals", "away", "away_id", "round", "season", "referee", "stadium", "date")
VALUES (1035542, 48, "West Ham", 3, 1, 'Luton', 1359, "Regular Season - 37", 2023, "M. Oliver", "London Stadium", '2024-05-11T14:00:00+00:00');

-- Add a new player
INSERT INTO "players" ("team_id", "league_id", "first_name", "last_name", "nationality", "age", "appearences", "rating", "goals", "assists", "position")
VALUES (33, 1, 'Vardan', 'Manukyan', 'Canada', null, 0, 0, 0, 0, 'Attacker');

-- Add a new team
INSERT INTO "teams" ("league_id", "name", "founding_year", "stadium", "city", "stadium_capacity", "points")
VALUES (1, 'Toronto FC', 2005, 'BMO Field', 'Markham', 28000, 0);

-- Update a team name
UPDATE "teams" SET "city" = 'Toronto' WHERE "name" = 'Toronto FC';

-- Delete a team
DELETE FROM "teams" WHERE "name" = 'Toronto FC';
