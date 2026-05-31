SELECT 
    p.player_name,
    SUM(b.runs_off_bat) AS total_runs,
    -- Wides do not count as balls faced
    SUM(CASE WHEN b.extra_type != 'wide' THEN 1 ELSE 0 END) AS balls_faced,
    SUM(CASE WHEN b.runs_off_bat = 4 THEN 1 ELSE 0 END) AS fours,
    SUM(CASE WHEN b.runs_off_bat = 6 THEN 1 ELSE 0 END) AS sixes,
    SUM(CASE WHEN b.player_out_id = p.player_id THEN 1 ELSE 0 END) AS dismissals,
    
    -- Strike Rate: (Runs / Balls) * 100
    ROUND((SUM(b.runs_off_bat) * 100.0) / NULLIF(SUM(CASE WHEN b.extra_type != 'wide' THEN 1 ELSE 0 END), 0), 2) AS strike_rate,
    
    -- Batting Average: Runs / Dismissals
    ROUND(SUM(b.runs_off_bat) * 1.0 / NULLIF(SUM(CASE WHEN b.player_out_id = p.player_id THEN 1 ELSE 0 END), 0), 2) AS batting_average,
    
    -- Boundary Percentage: ((Fours + Sixes) / Balls) * 100
    ROUND((SUM(CASE WHEN b.runs_off_bat IN (4, 6) THEN 1 ELSE 0 END) * 100.0) / 
          NULLIF(SUM(CASE WHEN b.extra_type != 'wide' THEN 1 ELSE 0 END), 0), 2) AS boundary_percentage

FROM ball_by_ball b
JOIN players p ON b.striker_id = p.player_id
GROUP BY p.player_name
HAVING balls_faced > 0
ORDER BY total_runs DESC;