-- 1. Текущие составы команд
CREATE OR REPLACE VIEW v_current_team_rosters AS
SELECT
    t.name AS team_name,
    p.nickname AS player_nickname,
    tm.role_in_team,
    tm.start_date
FROM team_memberships tm
JOIN teams t
    ON tm.team_id = t.team_id
JOIN players p
    ON tm.player_id = p.player_id
WHERE tm.end_date IS NULL;


-- 2. Матчи турниров
CREATE OR REPLACE VIEW v_tournament_matches AS
SELECT
    tr.title AS tournament_title,
    s.stage_name AS stage_name,
    m.scheduled_at,
    team1.name AS team_1_name,
    team2.name AS team_2_name,
    m.status
FROM matches m
JOIN tournament_stages s
    ON m.stage_id = s.stage_id
JOIN tournaments tr
    ON s.tournament_id = tr.tournament_id
JOIN teams team1
    ON m.team1_id = team1.team_id
JOIN teams team2
    ON m.team2_id = team2.team_id;