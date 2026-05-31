SELECT 
    p.player_name,
    SUM(b.runs_off_bat + CASE WHEN b.extra_type IN ('wide', 'noball') THEN b.extras_runs ELSE 0 END) AS runs_conceded,
    SUM(CASE WHEN b.extra_type NOT IN ('wide', 'noball') THEN 1 ELSE 0 END) AS legal_deliveries,
    
    -- Only count wickets credited to the bowler
    SUM(CASE WHEN b.is_wicket = TRUE AND b.wicket_type IN ('caught', 'bowled', 'lbw', 'stumped', 'caught and bowled', 'hit wicket') THEN 1 ELSE 0 END) AS wickets,
    
    -- Dot balls are legal deliveries with 0 runs off the bat
    SUM(CASE WHEN b.runs_off_bat = 0 AND b.extra_type NOT IN ('wide', 'noball') THEN 1 ELSE 0 END) AS dot_balls,
    
    -- Economy Rate: Runs / Overs (Legal Deliveries / 6)
    ROUND(SUM(b.runs_off_bat + CASE WHEN b.extra_type IN ('wide', 'noball') THEN b.extras_runs ELSE 0 END) / 
         (SUM(CASE WHEN b.extra_type NOT IN ('wide', 'noball') THEN 1 ELSE 0 END) / 6.0), 2) AS economy_rate,
         
    -- Bowling Average: Runs / Wickets
    ROUND((SUM(b.runs_off_bat + CASE WHEN b.extra_type IN ('wide', 'noball') THEN b.extras_runs ELSE 0 END) * 1.0) / 
          NULLIF(SUM(CASE WHEN b.is_wicket = TRUE AND b.wicket_type IN ('caught', 'bowled', 'lbw', 'stumped', 'caught and bowled', 'hit wicket') THEN 1 ELSE 0 END), 0), 2) AS bowling_average,
          
    -- Dot Ball Percentage
    ROUND((SUM(CASE WHEN b.runs_off_bat = 0 AND b.extra_type NOT IN ('wide', 'noball') THEN 1 ELSE 0 END) * 100.0) / 
          NULLIF(SUM(CASE WHEN b.extra_type NOT IN ('wide', 'noball') THEN 1 ELSE 0 END), 0), 2) AS dot_ball_percentage

FROM ball_by_ball b
JOIN players p ON b.bowler_id = p.player_id
GROUP BY p.player_name
HAVING legal_deliveries > 0
ORDER BY wickets DESC, economy_rate ASC;