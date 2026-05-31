SELECT 
    b.innings_id,
    t.team_name,
    FLOOR(b.over_number) + 1 AS over_number_display, 
    SUM(b.total_runs) AS runs_in_over,
    SUM(CASE WHEN b.is_wicket = TRUE THEN 1 ELSE 0 END) AS wickets_in_over
FROM ball_by_ball b
JOIN teams t ON b.batting_team_id = t.team_id
WHERE b.match_id = 3
GROUP BY 
    b.innings_id, 
    t.team_name, 
    over_number_display
ORDER BY 
    b.innings_id, 
    over_number_display;