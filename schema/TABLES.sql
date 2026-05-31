
use ipl_score_table_2025;

CREATE TABLE seasons (
    season_id INT PRIMARY KEY AUTO_INCREMENT,
    season_year YEAR UNIQUE
);

CREATE TABLE teams (
    team_id INT PRIMARY KEY AUTO_INCREMENT,
    team_name VARCHAR(100) UNIQUE,
    short_name VARCHAR(10),
    captain VARCHAR(100),
    coach VARCHAR(100),
    home_ground VARCHAR(100)
);

CREATE TABLE players (
    player_id INT PRIMARY KEY AUTO_INCREMENT,
    player_name VARCHAR(100) UNIQUE,
    nationality VARCHAR(50),
    batting_style VARCHAR(50),
    bowling_style VARCHAR(50),
    role VARCHAR(30)
);

CREATE TABLE player_team_season (
    pts_id INT PRIMARY KEY AUTO_INCREMENT,
    player_id INT,
    team_id INT,
    season_id INT,
    jersey_number INT,
    role VARCHAR(50),
    FOREIGN KEY (player_id)
    REFERENCES players(player_id),
    FOREIGN KEY (team_id)
    REFERENCES teams(team_id),
    FOREIGN KEY (season_id)
    REFERENCES seasons(season_id)
);

CREATE TABLE venues (
    venue_id INT PRIMARY KEY AUTO_INCREMENT,
    venue_name VARCHAR(150),
    city VARCHAR(100),
    country VARCHAR(100)
);

CREATE TABLE matches (
    match_id INT PRIMARY KEY,
    season_id INT,
    venue_id INT,
    match_date DATE,
    match_number INT,
    team1_id INT,
    team2_id INT,
    toss_winner_id INT,
    toss_decision VARCHAR(20),
    winner_team_id INT,
    result_type VARCHAR(30),
    result_margin INT,
    player_of_match_id INT,
    method VARCHAR(20),
    umpire1 VARCHAR(100),
    umpire2 VARCHAR(100),
    FOREIGN KEY (season_id)
    REFERENCES seasons(season_id),
    FOREIGN KEY (venue_id)
    REFERENCES venues(venue_id)
);

CREATE TABLE innings (
    innings_id INT PRIMARY KEY AUTO_INCREMENT,
    match_id INT,
    innings_number INT,
    batting_team_id INT,
    bowling_team_id INT,
    total_runs INT,
    wickets INT,
    overs DECIMAL(4,1),
    FOREIGN KEY (match_id)
    REFERENCES matches(match_id)
);

CREATE TABLE ball_by_ball (
    ball_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    season_id INT,                  
    match_date DATE,
    match_id INT,
    innings_id INT,
    over_number DECIMAL(4,1),
    ball_number INT,
    batting_team_id INT,
    bowling_team_id INT,
    striker_id INT,
    bowler_id INT,
    runs_off_bat INT DEFAULT 0,
    extras_runs INT DEFAULT 0,
    total_runs INT DEFAULT 0,
    extra_type VARCHAR(20) DEFAULT 'None',
    is_wicket BOOLEAN DEFAULT FALSE,
    wicket_type VARCHAR(50) DEFAULT 'None',
    player_out_id INT,
    fielder_id INT,
    commentary TEXT,
    FOREIGN KEY (match_id) REFERENCES matches(match_id),
    FOREIGN KEY (innings_id) REFERENCES innings(innings_id),
    FOREIGN KEY (striker_id) REFERENCES players(player_id),
    FOREIGN KEY (bowler_id) REFERENCES players(player_id)
);

drop table ball_by_ball;

CREATE TABLE points_table (
    points_id INT PRIMARY KEY AUTO_INCREMENT,
    season_id INT,
    team_id INT,
    matches_played INT,
    wins INT,
    losses INT,
    no_result INT,
    points INT,
    net_run_rate DECIMAL(6,3)
);

CREATE TABLE awards (
    award_id INT PRIMARY KEY AUTO_INCREMENT,
    season_id INT,
    player_id INT,
    award_name VARCHAR(100),
    award_value VARCHAR(50)
);



