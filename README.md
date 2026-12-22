# WTA Tennis ETL Pipeline: Python → PostgreSQL → Metabase

In this project I built an ETL pipeline for WTA tennis data. I collected match results, player rankings and point-by-point statistics from three public sources, cleaned them and linked them with one `player_id`. Then I loaded everything into a PostgreSQL database and built an opponent report in Metabase.

**Tools:** Python (pandas, Selenium/BeautifulSoup), Jupyter Notebook, PostgreSQL, DBeaver, Metabase

**Period:** WTA tour, 2016–2026

---

## 1. Objective

Before a match, a coach usually wants to know a few things about the opponent:

- How does the player serve and return? 
- How does the player play under pressure? 
- How does the player win and lose points?
- Do these numbers change by season and surface?

The data to answer these questions is available, but it is spread across different sources. The files have different formats and there is no common player ID. The goal of this project was to put all the data into one database, so that every metric can be filtered by player, date and surface on a dashboard.

## 2. Tasks

1. **Collect match results** for the WTA tour from 2016 to 2026 (one file per season).
2. **Collect player information** (ranking, country, date of birth) from Tennis Abstract.
3. **Collect point-by-point statistics** for women's matches from the Match Charting Project (10 datasets: serve, return, key points, rallies, net play, shot types and shot direction).
4. **Create `player_id`** for all tables, so that results, rankings and charting stats are linked to the same player.
5. **Clean the data:** fix dates, names, tournament names and rounds, remove columns that are mostly empty.
6. **Load** all tables into PostgreSQL and connect them through `player_id`.
7. **Build an opponent report** in Metabase with serve, return, key points and rally metrics, plus short conclusions for the coach.

---

## 3. ETL process

### Extract

| Source | How I got the data | 
| --- | --- | 
| [WTA match files (TennisMyLife)](https://stats.tennismylife.org/tennis-match-database) | Import 11 CSV files from a local folder, one per season (2016–2026) |
| [WTA Rankings (Tennis Abstract)](https://tennisabstract.com/reports/wtaRankings.html) | Web scraping with Selenium and BeautifulSoup | 
| [Match Charting Project](https://github.com/JeffSackmann/tennis_MatchChartingProject) | Import 10 files from the raw GitHub links | 

### Transform

**Matches** 
- Combined 11 season files into one table with 28,401 rows. There were no duplicates.
- Removed columns with too many missing values: `indoor`, `winner_seed`, `winner_entry`, `loser_seed`, `loser_entr`.
- Created the **`player_ids`** table from the winner and loser columns (1,184 unique players).

**Players** 
- Kept the top 200 players and renamed the columns to `rank`, `player`, `ioc`, `birthdate`.
- At first, not a single name matched the `player_ids` table. The reason was that Tennis Abstract uses non-breaking spaces (`\xa0`) in names. I wrote a function that cleans the names (spaces, apostrophes, dashes). After that, 197 of 200 players matched.
- The other 3 players have no matches in the dataset, so I gave them new IDs and added them to `player_ids`. The table has 1,187 players.

**Match Charting Project** 
- Split `match_id` into `tourney_date`, `tourney_name` and `round`. 
- Kept only matches from 1 January 2016, so that the period is the same as in the match results.
- Added `player_id` to every table by joining on the player's name.

### Load

- Saved the clean data to CSV files and imported them into PostgreSQL with the **DBeaver** tool. All 13 tables are in the `wta_tour` schema: `matches`, `players`, `player_ids` and 10 charting tables.
- Set the data types and keys in DBeaver. 
- Connected Metabase (running in Docker) to the database and built the dashboard.

![ER diagram](images/postgres_wta_tour.png)

---

## 4. Dashboard: Opponent Report (Metabase)

The final result is a scouting report that a coach can read before a match. I built it in Metabase with SQL questions on the `wta_tour` schema. Below is an example report on **Anastasia Potapova** (full version: [`Opponent_Report_Potapova.pdf`](Opponent_Report_Potapova.pdf)).

| Block | Metrics | 
| --- | --- | 
| **Player card** | Rank, country, age, height; wins, losses and win % overall and by surface (hard/clay/grass) | 
| **Serve** | 1st serve in %, 1st and 2nd serve points won %; ace and double fault rate; serve direction (wide/body/T) on the deuce and ad side; points won on break points, deuce and game points | 
| **Return** | Return points won % overall, against the 1st and against the 2nd serve; return depth (inside the service line/behind it/near the baseline); key return points (break point, deuce, game point) | 
| **Point-by-Point** | Points won, winners, forced and unforced errors by rally length (1–3, 4–6, 7–9, 10+ shots); winners and unforced errors on the forehand and backhand; net points and net points won; shot direction (crosscourt/down the middle/down the line) | 


![SQL Question – Serve Percentage](images/sql_question_serve_percentage.png)

![SQL Question – Return Points](images/sql_question_return_points.png)

![SQL Question – Rally](images/sql_question_rally.png)

![Opponent Report](images/opponent_report.png)

---

## Data and licence

The rankings and charting data come from **Jeff Sackmann/Tennis Abstract** and the volunteers of the Match Charting Project. The data is shared under the [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) licence. This is a non-commercial portfolio project.
