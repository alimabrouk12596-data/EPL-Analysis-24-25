select *
from epl_player_stats_24_25;

USE epl_players;

ALTER TABLE epl_player_stats_24_25 
RENAME COLUMN `Yellow Cards` TO Yellow_Cards,
RENAME COLUMN `Red Cards` TO Red_Cards;
ALTER TABLE epl_player_stats_24_25 
RENAME COLUMN `Shots On Target` TO Shots_On_Target;
ALTER TABLE epl_player_stats_24_25 
RENAME COLUMN `Through Balls` TO Through_Balls;
ALTER TABLE epl_player_stats_24_25 
RENAME COLUMN `Successful Crosses` TO Successful_Crosses;
ALTER TABLE epl_player_stats_24_25 
RENAME COLUMN `Carries Ended with Shot` TO Carries_Ended_with_Shot;



SELECT player_name, club, COUNT(*) AS count
FROM epl_player_stats_24_25
GROUP BY player_name, club
HAVING COUNT(*) > 1;

SELECT
    COUNT(*)                                        AS total_players,
    COUNT(DISTINCT club)                            AS total_clubs,
    COUNT(DISTINCT position)                        AS total_positions,
    COUNT(DISTINCT nationality)                     AS total_nationalities,
    SUM(CASE WHEN player_name IS NULL THEN 1 END)  AS null_names,
    SUM(CASE WHEN goals IS NULL THEN 1 END)        AS null_goals
FROM epl_player_stats_24_25;
SELECT DISTINCT
    position
FROM
    epl_player_stats_24_25
ORDER BY position;
SELECT player_name, club, position, appearances, minutes
FROM epl_player_stats_24_25
WHERE appearances = 0 OR minutes = 0
ORDER BY club;

-- (players with many goals but very few shots)
SELECT player_name, club, goals, shots,
       ROUND(goals / NULLIF(shots, 0) * 100, 1) AS calc_conversion_pct
FROM epl_player_stats_24_25
WHERE goals > 5 AND shots < 20
ORDER BY calc_conversion_pct DESC;
SELECT
    COUNT(*)                    AS total_players,
    COUNT(DISTINCT club)        AS total_clubs,
    COUNT(DISTINCT nationality) AS nationalities,
    SUM(goals)                  AS total_goals_scored,
    SUM(assists)                AS total_assists,
    SUM(yellow_cards)           AS total_yellow_cards,
    SUM(red_cards)              AS total_red_cards,
    ROUND(AVG(goals), 2)        AS avg_goals_per_player,
    ROUND(AVG(`Passes%`), 2)   AS avg_pass_accuracy
FROM epl_player_stats_24_25;

select *
from epl_player_stats_24_25 ;


SELECT 
    Player_Name,
    Club,
    Goals,
    Assists,
    Goals + Assists AS goal_contributions
FROM
    epl_player_stats_24_25
ORDER BY Goals DESC
LIMIT 15;
SELECT Club,
       COUNT(*) AS squad_size,
       SUM(Goals) AS total_goals,
       SUM(Assists) AS total_assists,
       SUM(Goals) + SUM(Assists) AS total_contributions
FROM epl_player_stats_24_25
GROUP BY Club
ORDER BY total_goals DESC;
SELECT Position,
       COUNT(*) AS player_count,
       ROUND(AVG(Goals), 2) AS avg_goals,
       ROUND(AVG(Assists), 2) AS avg_assists,
       ROUND(AVG(Tackles), 2) AS avg_tackles
FROM epl_player_stats_24_25
GROUP BY Position;
SELECT Player_Name, Club, Assists, Goals,
       Goals + Assists AS contributions
FROM epl_player_stats_24_25
ORDER BY Assists DESC
LIMIT 15;

SELECT
    player_name,
    club,
    nationality,
    position,
    appearances,
    goals,
    assists,
    goals + assists                                     AS goal_contributions,
    shots,
    shots_on_target,
    ROUND(goals / NULLIF(shots, 0) * 100, 1)           AS conversion_pct,
    ROUND(goals / NULLIF(appearances, 0), 2)           AS goals_per_game
FROM epl_player_stats_24_25
WHERE goals > 0
ORDER BY goals DESC
LIMIT 15;
SELECT
    player_name,
    club,
    position,
    appearances,
    assists,
    through_balls,
    successful_crosses,
    Carries_Ended_with_Shot,
    ROUND(assists / NULLIF(appearances, 0), 2)  AS assists_per_game
FROM epl_player_stats_24_25
WHERE assists > 0
ORDER BY assists DESC
LIMIT 15;

SELECT 
    player_name,
    club,
    position,
    appearances,
    goals,
    assists,
    goals + assists AS total_contributions,
    ROUND((goals + assists) / NULLIF(appearances, 0),
            2) AS contributions_per_game
FROM
    epl_player_stats_24_25
WHERE
    appearances >= 10
ORDER BY total_contributions DESC
LIMIT 20;
SELECT
    club,
    COUNT(*)                                    AS squad_size,
    SUM(goals)                                  AS total_goals,
    SUM(assists)                                AS total_assists,
    SUM(goals) + SUM(assists)                   AS total_contributions,
    ROUND(AVG(goals), 2)                        AS avg_goals_per_player,
    MAX(goals)                                  AS top_scorer_goals,
    SUM(yellow_cards)                           AS total_yellows,
    SUM(red_cards)                              AS total_reds,
    SUM(clean_sheets)                           AS total_clean_sheets
FROM epl_player_stats_24_25
GROUP BY club
ORDER BY total_goals DESC;

SELECT
    position,
    COUNT(*)                                    AS player_count,
    ROUND(AVG(goals), 2)                        AS avg_goals,
    ROUND(AVG(assists), 2)                      AS avg_assists,
    ROUND(AVG(shots), 2)                        AS avg_shots,
    ROUND(AVG(tackles), 2)                      AS avg_tackles,
    ROUND(AVG(interceptions), 2)               AS avg_interceptions,
    ROUND(AVG(clearances), 2)                  AS avg_clearances,
    ROUND(AVG(appearances), 2)                 AS avg_appearances
FROM epl_player_stats_24_25
GROUP BY position
ORDER BY FIELD(position, 'FWD', 'MID', 'DEF', 'GKP');
SELECT
    nationality,
    COUNT(*)            AS player_count,
    SUM(goals)          AS total_goals,
    SUM(assists)        AS total_assists,
    MAX(goals)          AS best_scorer_goals
FROM epl_player_stats_24_25
GROUP BY nationality
ORDER BY player_count DESC
LIMIT 15;
select player_name,
    club,
    position,
    appearances,
    tackles,
    interceptions,
    clearances,
    blocks,
    aDuels_Won,
    clean_sheets,
    tackles + interceptions + clearances            AS defensive_actions,
    ROUND((tackles + interceptions) /
          NULLIF(appearances, 0), 2)               AS defensive_actions_per_game
FROM epl_player_stats_24_25
WHERE position IN ('DEF', 'MID')
  AND appearances >= 10
ORDER BY defensive_actions DESC
LIMIT 15;

SELECT
    player_name,
    club,
    appearances,
    saves,
    goals_conceded,
    clean_sheets,
    penalties_saved,
    goals_prevented,
    ROUND(saves / NULLIF(appearances, 0), 1)         AS saves_per_game,
    ROUND(goals_prevented / NULLIF(appearances, 0), 2) AS goals_prevented_per_game
FROM epl_player_stats_24_25
WHERE position = 'GKP'
  AND appearances >= 5
ORDER BY saves DESC
LIMIT 10;
SELECT
    player_name,
    club,
    position,
    appearances,
    fouls,
    yellow_cards,
    red_cards,
    yellow_cards + (red_cards * 3)                 AS discipline_score,
    ROUND(fouls / NULLIF(appearances, 0), 2)       AS fouls_per_game
FROM epl_player_stats_24_25
WHERE yellow_cards > 0 OR red_cards > 0
ORDER BY discipline_score DESC
LIMIT 15;

SELECT
    player_name,
    club,
    position,
    goals,
    minutes,
    ROUND(minutes / NULLIF(goals, 0), 0)            AS mins_per_goal,
    ROUND(minutes / NULLIF(appearances, 0), 0)      AS avg_mins_per_game
FROM epl_player_stats_24_25
WHERE goals >= 5
ORDER BY mins_per_goal ASC
LIMIT 15;
SELECT
    player_name,
    club,
    position,
    appearances,
    passes,
    successful_passes,
    Passespct,
    through_balls,
    progressive_carries,
    ROUND(passes / NULLIF(appearances, 0), 0)       AS passes_per_game
FROM epl_player_stats_24_25
WHERE appearances >= 15
  AND position IN ('MID', 'DEF')
ORDER BY passes DESC
LIMIT 15;
WITH PlayerRanks AS (
    SELECT
        player_name,
        club,
        position,
        goals,
        assists,
        goals + assists AS contributions,
        appearances,
        DENSE_RANK() OVER (
            PARTITION BY position
            ORDER BY goals + assists DESC
        ) AS rank_in_position
    FROM epl_player_stats_24_25
    WHERE appearances >= 10
)
SELECT *
FROM PlayerRanks
WHERE rank_in_position <= 5
ORDER BY position, rank_in_position;
 
WITH ClubContribs AS (
    SELECT
        club,
        player_name,
        goals + assists AS contributions,
        SUM(goals + assists) OVER (PARTITION BY club) AS club_total,
        ROUND(
            (goals + assists) * 100.0 /
            NULLIF(SUM(goals + assists) OVER (PARTITION BY club), 0), 1
        ) AS pct_of_club_total
    FROM epl_player_stats_24_25
)
SELECT *
FROM ClubContribs
WHERE contributions > 0
ORDER BY club, contributions DESC;
 
SELECT
    player_name,
    club,
    position,
    appearances,
    goals,
    assists,
    tackles,
    interceptions,
    passespct,
    ROUND(
        (goals * 10) +
        (assists * 7) +
        (tackles * 1.5) +
        (interceptions * 1.5) +
        (clean_sheets * 5) +
        (saves * 2)
    , 1) AS overall_rating_score
FROM epl_player_stats_24_25
WHERE appearances >= 10
ORDER BY overall_rating_score DESC
LIMIT 20;




























