CREATE TABLE wta_tour.player_ids (
    player VARCHAR(255), 
    player_id INT not NULL
);

ALTER TABLE wta_tour.player_ids ADD PRIMARY KEY (player_id);

CREATE TABLE wta_tour.players (
    player_id INT not NULL,
    player VARCHAR(255),
    rank INT not NULL,
    ioc VARCHAR(255),
    birthdate DATE
);

ALTER TABLE wta_tour.players
    ADD CONSTRAINT fk_players
    FOREIGN KEY (player_id) REFERENCES wta_tour.player_ids (player_id);

CREATE TABLE wta_tour.matches (
    tourney_id VARCHAR(255),
	tourney_name VARCHAR(300),
	surface VARCHAR(255),
	draw_size FLOAT8,
	tourney_level VARCHAR(255),
	tourney_date DATE,
	match_num INT not NULL,
	winner_id INT not NULL,
	winner_name VARCHAR(255),
	winner_hand VARCHAR(255),
	winner_ht FLOAT8,
	winner_ioc VARCHAR(255),
	winner_age FLOAT8,
	winner_rank FLOAT8,
	winner_rank_points FLOAT8,
	loser_id INT not NULL,
	loser_name VARCHAR(255),
	loser_hand VARCHAR(255),
	loser_ht FLOAT8,
	loser_ioc VARCHAR(255),
	loser_age FLOAT8,
	loser_rank FLOAT8,
	loser_rank_points FLOAT8,
	score VARCHAR(255),
	best_of INT NOT NULL,
	round VARCHAR(255),
	minutes FLOAT8,
	w_ace FLOAT8,
	w_df FLOAT8,
	w_svpt FLOAT8,
	w_1stin FLOAT8, 
	w_1stwon FLOAT8,
	w_2ndwon FLOAT8,
	w_svgms FLOAT8,
	w_bpsaved FLOAT8,
	w_bpfaced FLOAT8,
	l_ace FLOAT8,
	l_df FLOAT8,
	l_svpt FLOAT8,
	l_1stin FLOAT8,
	l_1stwon FLOAT8,
	l_2ndwon FLOAT8,
	l_svgms FLOAT8 ,
	l_bpsaved FLOAT8,
	l_bpfaced FLOAT8,
	season_year INT not NULL
);

ALTER TABLE wta_tour.matches
    ADD CONSTRAINT fk_matches_winner
    FOREIGN KEY (winner_id) REFERENCES wta_tour.player_ids (player_id);

ALTER TABLE wta_tour.matches
    ADD CONSTRAINT fk_matches_loser
    FOREIGN KEY (loser_id) REFERENCES wta_tour.player_ids (player_id);

CREATE TABLE wta_tour.w_key_points_serve (
    match_id VARCHAR(255),
	player VARCHAR(255),
	row VARCHAR(255),
	pts INT not NULL,
	pts_won INT not NULL,
	first_in INT not NULL,
	aces INT not NULL,
	svc_winners INT not NULL,
	rally_winners INT not NULL,
	rally_forced INT not NULL,
	unforced INT not NULL,
	dfs INT not NULL,
	tourney_date DATE, 
	tourney_name VARCHAR(255),
	round VARCHAR(255),
	player_id INT
);

CREATE TABLE wta_tour.w_key_points_return (
    match_id VARCHAR(255),
	player VARCHAR(255),
	row VARCHAR(255),
	pts INT not NULL,
	pts_won INT not NULL,
	rally_winners INT not NULL,
	rally_forced INT not NULL,
	unforced INT not NULL,
	tourney_date DATE, 
	tourney_name VARCHAR(255),
	round VARCHAR(255),
	player_id INT
);

CREATE TABLE wta_tour.w_netpoints (
    match_id VARCHAR(255),
	player VARCHAR(255),
	row VARCHAR(255),
	net_pts INT not NULL,
	pts_won INT not NULL,
	net_winner INT not NULL,
	induced_forced INT not NULL,
	net_unforced INT not NULL,
	passed_at_net INT not NULL,
	passing_shot_induced_forced INT not NULL,
	total_shots INT not NULL,
	tourney_date DATE, 
	tourney_name VARCHAR(255),
	round VARCHAR(255),
	player_id INT
);

CREATE TABLE wta_tour.w_rally (
    match_id VARCHAR(255),
	server VARCHAR(255),
	returner VARCHAR(255),
	row VARCHAR(255),
	pts INT not NULL,
	pl1_won INT not NULL,
	pl1_winners INT not NULL,
	pl1_forced INT not NULL,
	pl1_unforced INT not NULL,
	pl2_won INT not NULL,
	pl2_winners INT not NULL,
	pl2_forced INT not NULL,
	pl2_unforced INT not NULL,
	tourney_date DATE, 
	tourney_name VARCHAR(255),
	round VARCHAR(255),
	player_id_server INT,
	player_id_returner INT
);

CREATE TABLE wta_tour.w_returndepth (
    match_id VARCHAR(255),
	player VARCHAR(255),
	row VARCHAR(255),
	returnable INT not NULL,
	shallow INT not NULL,
	deep INT not NULL,
	very_deep INT not NULL,
	unforced INT not NULL,
	err_net INT not NULL,
	err_deep INT not NULL,
	err_wide INT not NULL,
	err_wide_deep INT not NULL,
	tourney_date DATE, 
	tourney_name VARCHAR(255),
	round VARCHAR(255),
	player_id INT
);

CREATE TABLE wta_tour.w_servebasics (
    match_id VARCHAR(255),
	player VARCHAR(255),
	row VARCHAR(255),
	pts INT not NULL,
	pts_won INT not NULL,
	aces INT not NULL,
	unret INT not NULL,
	forced_err INT not NULL,
	pts_won_lte_3_shots INT not NULL,
	wide INT not NULL,
	body INT not NULL,
	t INT not NULL,
	tourney_date DATE, 
	tourney_name VARCHAR(255),
	round VARCHAR(255),
	player_id INT
);

CREATE TABLE wta_tour.w_servedirection (
    match_id VARCHAR(255),
	player VARCHAR(255),
	row VARCHAR(255),
	deuce_wide INT not NULL,
	deuce_middle INT not NULL,
	deuce_t INT not NULL,
	ad_wide INT not NULL,
	ad_middle INT not NULL,
	ad_t INT not NULL,
	err_net INT not NULL,
	err_wide INT not NULL,
	err_deep INT not NULL,
	err_wide_deep INT not NULL,
	err_foot INT not NULL,
	err_unknown INT not NULL,
	tourney_date DATE, 
	tourney_name VARCHAR(255),
	round VARCHAR(255),
	player_id INT
);

CREATE TABLE wta_tour.w_shotdirection (
    match_id VARCHAR(255),
	player VARCHAR(255),
	row VARCHAR(255),
	crosscourt INT not NULL,
	down_middle INT not NULL,
	down_the_line INT not NULL,
	inside_out INT not NULL,
	inside_in INT not NULL,
	tourney_date DATE, 
	tourney_name VARCHAR(255),
	round VARCHAR(255),
	player_id INT
);

CREATE TABLE wta_tour.w_shottypes (
    match_id VARCHAR(255),
	player VARCHAR(255),
	row VARCHAR(255),
	shots INT not NULL,
	pt_ending INT not NULL,
	winners INT not NULL,
	induced_forced INT not NULL,
	unforced INT not NULL,
	serve_return INT not NULL,
	shots_in_pts_won INT not NULL,
	shots_in_pts_lost INT not NULL,
	tourney_date DATE, 
	tourney_name VARCHAR(255),
	round VARCHAR(255),
	player_id INT
);

CREATE TABLE wta_tour.w_snv (
    match_id VARCHAR(255),
	player VARCHAR(255),
	row VARCHAR(255),
	snv_pts INT not NULL,
	pts_won INT not NULL,
	aces INT not NULL,
	unret INT not NULL,
	return_forced INT not NULL,
	net_winner INT not NULL,
	induced_forced INT not NULL,
	net_unforced INT not NULL,
	passed_at_net INT not NULL,
	passing_shot_induced_forced INT not NULL,
	total_shots INT not NULL,
	tourney_date DATE, 
	tourney_name VARCHAR(255),
	round VARCHAR(255),
	player_id INT
);


