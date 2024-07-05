-- In this SQL file, write (and comment!) the schema of your database, including the CREATE TABLE, CREATE INDEX, CREATE VIEW, etc. statements that compose it

-- Represents basic information about the English Premier League
CREATE TABLE "leagues" (
    "id" INTEGER,
    "name" TEXT NOT NULL,
    "country" TEXT NOT NULL,
    "CEO" TEXT NOT NULL,
    "division" INTEGER NOT NULL,
    PRIMARY KEY ("id")
);

-- Represents all the teams that were registered in the English Premier League during the 23/24 season.
CREATE TABLE "teams" (
    "id" INTEGER,
    "league_id" INTEGER,
    "name" TEXT NOT NULL,
    "founding_year" INTEGER NOT NULL,
    "stadium" TEXT NOT NULL,
    "city" TEXT NOT NULL,
    "stadium_capacity" INTEGER NOT NULL,
    "points" NOT NULL,
    PRIMARY KEY ("id"),
    FOREIGN KEY ("league_id") REFERENCES "leagues"("id")
);

-- Represents all the football/soccer players that were registered in the English Premier League during the 23/24 season.

CREATE TABLE "players" (
    "id" INTEGER,
    "team_id" INTEGER,
    "league_id" INTEGER,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "nationality" TEXT NOT NULL,
    "age" INTEGER,
    "appearences" INTEGER,
    "rating" REAL,
    "goals" INTEGER,
    "assists" INTEGER,
    "position" TEXT,
    PRIMARY KEY ("id"),
    FOREIGN KEY ("league_id") REFERENCES "leagues"("id"),
    FOREIGN KEY ("team_id") REFERENCES "teams"("id")
);


-- Represents all the games that took place with their results in the English Premier League during the 23/24 season
CREATE TABLE "fixtures" (
    "id" INTEGER,
    "league_id" INTEGER,
    "home_id" INTEGER,
    "home" TEXT NOT NULL,
    "home_goals" INTEGER NOT NULL,
    "away_goals" INTEGER NOT NULL,
    "away" TEXT NOT NULL,
    "away_id" INTEGER,
    "round" TEXT NOT NULL,
    "season" INTEGER NOT NULL,
    "referee" TEXT NOT NULL,
    "stadium" TEXT NOT NULL,
    "date" NUMERIC NOT NULL,
    PRIMARY KEY ("id"),
    FOREIGN KEY ("league_id") REFERENCES "leagues"("id"),
    FOREIGN KEY ("home_id") REFERENCES "teams"("id"),
    FOREIGN KEY ("away_id") REFERENCES "teams"("id")
);



-- Represents all the coaches that were registered in the English Premier League during the 23/24 season.
CREATE TABLE "coaches" (
    "id" INTEGER,
    "team_id" INTEGER,
    "league_id" INTEGER,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "age" INTEGER NOT NULL,
    "nationality" TEXT NOT NULL,
    PRIMARY KEY ("id"),
    FOREIGN KEY ("league_id") REFERENCES "leagues"("id"),
    FOREIGN KEY ("team_id") REFERENCES "teams"("id")
);

-- create indexes to efficiently retrieve the information
CREATE INDEX "player_names_index" ON "players" ("first_name", "last_name");
CREATE INDEX "fixture_teams_index" ON "fixtures" ("home", "away");

