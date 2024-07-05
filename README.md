
# Design Document

queryFoot

By Vardan Manukyan



Video overview: [Demo](https://youtu.be/oaGPCxW1oHo)



## Scope



I am Vardan Manukyan and I am proud to present my database on the 23/24 season of the English Premier League. The purpose of my database is for people to be able to retrieve information about what happened during the 23/24  English Premier League Season. I have also designed the database in a way that would be efficient and simple to add more seasons that happened prior or seasons that will happen. In the database, you could query for the teams, coaches and players that were registered during the 23/24 season in the English Premier League. You could also query for the games with their results that took place during the 23/24 season.

I have retrieved all the information from "[football-api.com"](https://www.api-football.com/)  which is a football related API containing all of the information present in my database. The database includes a schema of tables and 23/24 season data  which includes statistics for players and the games that took place with the dates, rounds and results.

My database project.db includes the following tables:



* leagues, representing basic information about the English Premier League

* teams, representing basic information about teams that were registered in the English Premier League during the 23/24 season.

* players, representing all the football/soccer players that were registered in the English Premier League during the 23/24 season.

* coaches, representing all the coaches that were registered in the English Premier League during the 23/24 season.

* fixtures, representing all the games that took place with their results in the English Premier League during the 23/24 season.



Out of scope  elements are :

 - player number
 - multiple seasons
 - multiple leagues.

## Functional Requirements


A user would be able to retrieve data and information about the Premier League 23/24 season and could use this information to create a well designed webpage displaying the information in a satisfying manner that would capture the user's attention. A user could query for various data such as player statistics, team statistics, matchday statistics and etc.

## Representation



### Entities
#### Leagues


The `leagues` table includes:



*  `id`, which specifies the unique ID for the league as an `INTEGER`. This column has the `PRIMARY KEY` constraint applied.

*  `name`, which specifies the league's name as `TEXT` .

*  `country`, which country the league represents. `TEXT`

*  `CEO`, which specifies the CEO of the league.  `TEXT`

*  `division`, which specifies the tier of the league. `INTEGER` is used to keep track of `division`.

  All columns in the `leagues` table are required and have the `NOT NULL` constraint applied except for the Primary Key and Foreign Key fields because they already have that constraint by default.

#### Teams



The `teams` table includes:



*  `id`, which specifies the unique ID for the team as an `INTEGER`. This column has the `PRIMARY KEY` constraint applied.
*  `league_id`, which is the ID of the league where the team plays as an `INTEGER`. This column has the `FOREIGN KEY` constraint applied that references the `id` column in the `leagues` table.

*  `name`, which is the team's name as `TEXT`.

*  `founding_year`, which specifies the year when the team was founded as `INTEGER`.
* `stadium`, which is stadium's  name where the team plays `TEXT`.
* `city`, which is the city that the team is from `TEXT`.
* `stadium_capacity`, which is the capacity of the amount of people that could attend a team's match. This column's datatype is `INTEGER`.
* `points`, which is the amount of points each team received during 23/24 season `INTEGER`. If a team wins, they receive three points. If a team draws, they receive one points, but they do not receive any points if they lose.



  All columns in the `teams` table are required and have the `NOT NULL` constraint applied except for the Primary Key and Foreign Key fields because they already have that constraint by default.


#### Players



The `players` table includes:



*  `id`, which specifies the unique ID for the player as an `INTEGER`. This column has the `PRIMARY KEY` constraint applied.
* `team_id`, which is the ID of the team where the player plays as an `INTEGER`.  This column has the `FOREIGN KEY` constraint applied that references the `id` column in the `teams` table.
*  `league_id`, which is the ID of the league where the player plays as an `INTEGER`. This column has the `FOREIGN KEY` constraint applied that references the `id` column in the `leagues` table.

*  `first_name`, which is the first name for a given player `TEXT`. The `NOT NULL` constraint is applied.
* `last_name`, which is the last name for a given player `TEXT.` The `NOT NULL` constraint is applied.
* `nationality`, which is the country that the player represents `TEXT`. The `NOT NULL` constraint is applied.
* `age`, which represents the age of a given player `INTEGER`.
* `appearences`, which is the amount of games a player has played`INTEGER`
* `rating`, which is the rating given to a player depending on how well they play throughout the season `REAL`.
* `goals`, which is the amount of goals a player scored. `INTEGER`
* `assists`, which is the amount of assists a player assisted. `INTEGER`
* `position`, which is the position of  a player plays for example Defender, Midfielder and etc. `TEXT`



#### Fixtures



The `fixtures` table includes:




*  `id`, which specifies the unique ID for the fixture  as an `INTEGER`. This column has the `PRIMARY KEY` constraint applied.
*  `league_id`, which is the ID of the league where the fixture occurred as an `INTEGER`. This column has the `FOREIGN KEY` constraint applied that references the `id` column in the `leagues` table.

*  `home_id`, which is the ID of the home team that is playing in the game as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied that references the `id` column in the `teams` table.

*  `home`, which is the name of the home team. `TEXT`
* `home_goals`, which is the amount of goals that the home team scored. `INTEGER`
* `away_goals`, which is the amount of goals that the away team scored. `INTEGER`
* `away`, which is the name of the away team. `TEXT`
* `away_id`, which is the ID of the away team that is playing in the game as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied that references the `id` column in the `teams` table.
* `round`, which specifies the round when a game is played. There are total of 38 rounds in a season. `INTEGER`
* `season`, which is the season when the games took place in  a YYYY format. `INTEGER`
* `referee`, which is the referee that officiated during a given game. `TEXT`
* `date`, which is the date when the game occurred. `NUMERIC`

    All columns in the `fixtures` table are required and have the `NOT NULL` constraint applied except for the Primary Key and Foreign Key fields because they already have that constraint by default.





#### Coaches



The `coaches` table includes:



*  `id`, which specifies the unique ID for the coach as an `INTEGER`. This column has the `PRIMARY KEY` constraint applied.
* `team_id`, which is the ID of the team where the coach coaches as an `INTEGER`.  This column has the `FOREIGN KEY` constraint applied that references the `id` column in the `teams` table.
*  `league_id`, which is the ID of the league where the coach coaches as an `INTEGER`. This column has the `FOREIGN KEY` constraint applied that references the `id` column in the `leagues` table.

*  `first_name`, which is the first name of the coach. `TEXT`

*  `last_name`, which is the last name of the coach. `TEXT`
* `age`, which is the age of the coach. `INTEGER`
* `nationality`, which is the country where the coach is from. `TEXT`



    All columns in the `coaches` table are required and have the `NOT NULL` constraint applied except for the Primary Key and Foreign Key fields because they already have that constraint by default.


### Relationships

  ![ER Diagram](diagram.jpg)
* One league is capable of having 0 to many fixtures. 0, if they have yet to have any matches played, and many if they have games played throughout the season. One league is capable of having more than one coach. One league is capable of having more than one player. One league is capable of having more than one team.

* A team is associated with more than one player. One team is capable of having 0 to many fixtures. 0, if they have yet to have any matches played, and many if they have played more than one game throughout the season which will happen. One team can only have one  and only one coach. A team can be only associated with one league.

* A player can only be associated with one team. A player can be only associated with one league.

* A coach can only be associated with one team. A coach can be only associated with one league.
* A fixture can only be associated with two teams, one home and away. A fixture can be only associated with one league.


## Optimizations



In this database, I have created two indexes to efficiently retrieve the information and to speed up the process of retrieving the information because The information is stored in a file and not a server. Indexes help a lot because they  speed up the process of retrieving the data. The tables "players" and "fixtures" contain a lot more information compared to the other tables and for that reason I decided to use indexes to speed up the process of retrieving the information.

CREATE INDEX "player_names_index" ON "players" ("first_name", "last_name");
CREATE INDEX "fixture_teams_index" ON "fixtures" ("home", "away");




## Limitations



 - In general, the main limitations are the sqlite3 limitations.
 - There is 4GB limitation in the sqlite3 for storing data.
 - The current data is limited to only the 23/24 season of the English Premier League. It will be  The limitations of the databases are the table size.
 - If we add multiple leagues and multiple seasons that have happened, it will most likely reach the limit of the sqlite3 database for storing data.

Due to the limitations of storing data, it would be better to migrate the data to a MYSql database or PostGresSql Database.
