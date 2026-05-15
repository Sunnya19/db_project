COPY games (game_id, title, genre, developer, release_year, is_active)
FROM '/home/sunnya/Study/db/semikovaleksandr-project/data/games.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY organizations (organization_id, name, country, founded_date, website, status)
FROM '/home/sunnya/Study/db/semikovaleksandr-project/data/organizations.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY teams (team_id, organization_id, game_id, name, region, created_at, disbanded_at)
FROM '/home/sunnya/Study/db/semikovaleksandr-project/data/teams.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY players (player_id, nickname, first_name, last_name, country, birth_date, main_role, current_status)
FROM '/home/sunnya/Study/db/semikovaleksandr-project/data/players.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY team_memberships (membership_id, team_id, player_id, start_date, end_date, role_in_team, is_captain)
FROM '/home/sunnya/Study/db/semikovaleksandr-project/data/team_memberships.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY tournaments (tournament_id, game_id, title, region, tier, start_date, end_date, prize_pool, status)
FROM '/home/sunnya/Study/db/semikovaleksandr-project/data/tournaments.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY tournament_stages (stage_id, tournament_id, stage_name, stage_type, sequence_number, start_date, end_date)
FROM '/home/sunnya/Study/db/semikovaleksandr-project/data/tournament_stages.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY team_tournament_registrations (registration_id, tournament_id, team_id, registration_date, seed, status, final_place)
FROM '/home/sunnya/Study/db/semikovaleksandr-project/data/team_tournament_registrations.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY matches (match_id, stage_id, team1_id, team2_id, scheduled_at, started_at, ended_at, best_of, status, winner_team_id, score_team1, score_team2)
FROM '/home/sunnya/Study/db/semikovaleksandr-project/data/matches.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY maps (map_id, game_id, name, mode, release_date, is_competitive)
FROM '/home/sunnya/Study/db/semikovaleksandr-project/data/maps.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY match_map_results (match_map_result_id, match_id, map_id, map_order, picked_by_team_id, winner_team_id, team1_score, team2_score, duration_minutes)
FROM '/home/sunnya/Study/db/semikovaleksandr-project/data/match_map_results.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY player_match_stats (stat_id, match_id, player_id, team_id, kills, deaths, assists, damage, rating, is_starter)
FROM '/home/sunnya/Study/db/semikovaleksandr-project/data/player_match_stats.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

