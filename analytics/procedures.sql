DELIMITER $$

CREATE PROCEDURE sp_match_scorecard(
    IN p_match_id INT
)
BEGIN
    SELECT
        p.player_name,
        SUM(b.runs_off_bat) AS runs,
        COUNT(*) AS balls,
        fn_strike_rate(
            SUM(b.runs_off_bat),
            COUNT(*)
        ) AS strike_rate,
        SUM(
            CASE
                WHEN b.runs_off_bat = 4 THEN 1
                ELSE 0
            END
        ) AS fours,
        SUM(
            CASE
                WHEN b.runs_off_bat = 6 THEN 1
                ELSE 0
            END
        ) AS sixes
    FROM ball_by_ball b
    JOIN players p
    ON b.striker_id = p.player_id
    WHERE b.match_id = p_match_id
    GROUP BY p.player_name
    ORDER BY runs DESC;
END $$
DELIMITER ;

CALL sp_match_scorecard(1);


DELIMITER $$

CREATE PROCEDURE sp_player_statistics(
    IN p_player_id INT
)
BEGIN
    SELECT
        p.player_name,
        COUNT(DISTINCT b.match_id) AS matches_played,
        SUM(b.runs_off_bat) AS total_runs,
        COUNT(*) AS balls_faced,
        fn_strike_rate(
            SUM(b.runs_off_bat),
            COUNT(*)
        ) AS strike_rate,
        SUM(
            CASE
                WHEN b.runs_off_bat = 4 THEN 1
                ELSE 0
            END
        ) AS fours,
        SUM(
            CASE
                WHEN b.runs_off_bat = 6 THEN 1
                ELSE 0
            END
        ) AS sixes
    FROM players p
    LEFT JOIN ball_by_ball b
    ON p.player_id = b.striker_id
    WHERE p.player_id = p_player_id
    GROUP BY p.player_name;
END $$
DELIMITER ;


CALL sp_player_statistics(5);


DELIMITER $$

CREATE PROCEDURE sp_team_statistics(
    IN p_team_id INT
)
BEGIN
    SELECT
        t.team_name,
        COUNT(DISTINCT m.match_id) AS matches_played,
        SUM(
            CASE
                WHEN m.winner_team_id = t.team_id THEN 1
                ELSE 0
            END
        ) AS wins,
        SUM(
            CASE
                WHEN m.winner_team_id != t.team_id
                THEN 1
                ELSE 0
            END
        ) AS losses,
        SUM(
            CASE
                WHEN m.winner_team_id = t.team_id
                THEN 2
                ELSE 0
            END
        ) AS points
    FROM teams t
    JOIN matches m
    ON t.team_id IN (m.team1_id, m.team2_id)
    WHERE t.team_id = p_team_id
    GROUP BY t.team_name;
END $$
DELIMITER ;

CALL sp_team_statistics(3);


DELIMITER $$
CREATE PROCEDURE sp_match_summary(
    IN p_match_id INT
)
BEGIN
    SELECT
        m.match_id,
        m.match_date,
        t1.team_name AS team1,
        t2.team_name AS team2,
        v.venue_name,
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
    LEFT JOIN teams wt
    ON m.winner_team_id = wt.team_id
    WHERE m.match_id = p_match_id;
END $$
DELIMITER ;

CALL sp_match_summary(1);

DELIMITER $$
