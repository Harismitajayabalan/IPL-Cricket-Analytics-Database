SELECT 
    t.team_name,
    -- 1. Powerplay (Overs 0-5)
    -- 2. Middle Overs (Overs 6-14)
    -- 3. Death Overs (Overs 15-19)
    CASE 
        WHEN FLOOR(b.over_number) BETWEEN 0 AND 5 THEN 'Powerplay'
        WHEN FLOOR(b.over_number) BETWEEN 6 AND 14 THEN 'Middle Overs'
        WHEN FLOOR(b.over_number) BETWEEN 15 AND 19 THEN 'Death Overs'
    END AS match_phase,
    SUM(b.total_runs) AS total_runs_scored,
    SUM(CASE WHEN b.is_wicket = TRUE THEN 1 ELSE 0 END) AS wickets_lost,
    ROUND(SUM(b.total_runs) / COUNT(DISTINCT b.match_id), 2) AS avg_runs_per_phase_per_match
FROM ball_by_ball b
JOIN teams t ON b.batting_team_id = t.team_id
GROUP BY 
    t.team_name, 
    match_phase
ORDER BY 
    t.team_name, 
    match_phase;