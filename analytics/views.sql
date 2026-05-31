CREATE VIEW vw_orange_cap AS
SELECT
    p.player_id,
    p.player_name,
    SUM(b.runs_off_bat) AS total_runs,
    COUNT(b.ball_id) AS balls_faced,
    ROUND((SUM(b.runs_off_bat) / COUNT(b.ball_id)) * 100,2
    ) AS strike_rate
FROM ball_by_ball b
JOIN players p
ON b.striker_id = p.player_id
GROUP BY p.player_id, p.player_name
ORDER BY total_runs DESC;

select * from vw_orange_cap;

CREATE VIEW vw_purple_cap AS
SELECT
    p.player_id,
    p.player_name,
    COUNT(b.ball_id) AS wickets
FROM ball_by_ball b
JOIN players p
ON b.bowler_id = p.player_id
WHERE b.is_wicket = TRUE
AND b.wicket_type NOT IN ('Run Out')
GROUP BY p.player_id, p.player_name
ORDER BY wickets DESC;
 
select * from vw_purple_cap;

CREATE VIEW vw_team_points AS
SELECT
    t.team_id,
    t.team_name,
    COUNT(m.match_id) AS matches_played,
    SUM(
        CASE
            WHEN m.winner_team_id = t.team_id THEN 1
            ELSE 0
        END
    ) AS wins,
    SUM(
        CASE
            WHEN m.winner_team_id != t.team_id
            AND m.winner_team_id IS NOT NULL THEN 1
            ELSE 0
        END
    ) AS losses,
    SUM(
        CASE
            WHEN m.winner_team_id = t.team_id THEN 2
            ELSE 0
        END
    ) AS points
FROM teams t
JOIN matches m
ON t.team_id IN (m.team1_id, m.team2_id)
GROUP BY t.team_id, t.team_name
ORDER BY points DESC, wins ASC;
 
drop view vw_team_points;
select * from vw_team_points;

CREATE VIEW vw_match_summary AS
SELECT
    m.match_id,
    m.match_date,
    t1.team_name AS team1,
    t2.team_name AS team2,
    v.venue_name,
    i.innings_number,
    bt.team_name AS batting_team,
    i.total_runs,
    i.wickets,
    i.overs,
    wt.team_name AS winner,
    m.result_type,
    m.result_margin
FROM matches m
JOIN teams t1
ON m.team1_id = t1.team_id
JOIN teams t2
ON m.team2_id = t2.team_id
JOIN venues v
ON m.venue_id = v.venue_id
JOIN innings i
ON m.match_id = i.match_id
JOIN teams bt
ON i.batting_team_id = bt.team_id
LEFT JOIN teams wt
ON m.winner_team_id = wt.team_id;

SELECT * FROM vw_match_summary;

CREATE VIEW vw_powerplay_stats AS
SELECT
    t.team_name,
    SUM(b.total_runs) AS powerplay_runs,
    COUNT(
        CASE
            WHEN b.is_wicket = TRUE THEN 1
        END
    ) AS wickets_lost,
    ROUND(
        SUM(b.total_runs) / 6,
        2
    ) AS run_rate
FROM ball_by_ball b
JOIN teams t
ON b.batting_team_id = t.team_id
WHERE b.over_number BETWEEN 1 AND 6
GROUP BY t.team_name
ORDER BY powerplay_runs DESC;

SELECT * from vw_powerplay_stats;