-- 1. Команды с неполным текущим составом
SELECT
    t.team_id,
    t.name AS team_name,
    COUNT(tm.player_id) AS current_players
FROM teams t
LEFT JOIN team_memberships tm
    ON tm.team_id = t.team_id
   AND tm.end_date IS NULL
WHERE t.disbanded_at IS NULL
GROUP BY t.team_id, t.name
HAVING COUNT(tm.player_id) < 5
ORDER BY current_players ASC, t.name;

-- 2. Текущий состав каждой команды
SELECT
    t.team_id,
    t.name AS team_name,
    STRING_AGG(
        CASE
            WHEN tm.is_captain THEN p.nickname || ' (captain)'
            ELSE p.nickname
        END,
        ', '
        ORDER BY p.nickname
    ) AS current_roster
FROM teams t
JOIN team_memberships tm
    ON tm.team_id = t.team_id
   AND tm.end_date IS NULL
JOIN players p
    ON p.player_id = tm.player_id
GROUP BY t.team_id, t.name
ORDER BY t.name;

-- 3. Игроки, которые играли больше чем за одну команду
SELECT
    p.player_id,
    p.nickname,
    COUNT(DISTINCT tm.team_id) AS teams_played_for
FROM players p
JOIN team_memberships tm
    ON tm.player_id = p.player_id
GROUP BY p.player_id, p.nickname
HAVING COUNT(DISTINCT tm.team_id) > 1
ORDER BY teams_played_for DESC, p.nickname;

-- 4. Команды с наибольшим числом участий в турнирах
SELECT
    t.team_id,
    t.name AS team_name,
    COUNT(r.registration_id) AS tournament_participations
FROM teams t
JOIN team_tournament_registrations r
    ON r.team_id = t.team_id
GROUP BY t.team_id, t.name
ORDER BY tournament_participations DESC, t.name;

-- 5. Турниры: сколько в них команд и матчей
SELECT
    tr.tournament_id,
    tr.title AS tournament_title,
    COUNT(DISTINCT r.team_id) AS teams_count,
    COUNT(DISTINCT m.match_id) AS matches_count
FROM tournaments tr
LEFT JOIN team_tournament_registrations r
    ON r.tournament_id = tr.tournament_id
LEFT JOIN tournament_stages s
    ON s.tournament_id = tr.tournament_id
LEFT JOIN matches m
    ON m.stage_id = s.stage_id
GROUP BY tr.tournament_id, tr.title
ORDER BY teams_count DESC, matches_count DESC, tr.title;

-- 6. Победы и поражения команд в завершённых матчах
SELECT
    t.team_id,
    t.name AS team_name,
    COUNT(m.match_id) AS matches_played,
    COUNT(CASE WHEN m.winner_team_id = t.team_id THEN 1 END) AS wins,
    COUNT(CASE
        WHEN m.winner_team_id IS NOT NULL
         AND m.winner_team_id <> t.team_id THEN 1
    END) AS losses
FROM teams t
JOIN matches m
    ON t.team_id = m.team1_id
    OR t.team_id = m.team2_id
WHERE m.status = 'completed'
GROUP BY t.team_id, t.name
ORDER BY wins DESC, matches_played DESC, t.name;

-- 7. Топ игроков по среднему рейтингу
-- Только игроки минимум с 3 завершёнными матчами
SELECT
    p.player_id,
    p.nickname,
    COUNT(ps.match_id) AS matches_count,
    ROUND(AVG(ps.rating), 2) AS avg_rating
FROM players p
JOIN player_match_stats ps
    ON ps.player_id = p.player_id
JOIN matches m
    ON m.match_id = ps.match_id
WHERE m.status = 'completed'
GROUP BY p.player_id, p.nickname
HAVING COUNT(ps.match_id) >= 3
ORDER BY avg_rating DESC, matches_count DESC, p.nickname;

-- 8. Статистика команд по картам
SELECT
    t.name AS team_name,
    mp.name AS map_name,
    COUNT(mmr.match_map_result_id) AS maps_played
FROM teams t
JOIN matches m
    ON t.team_id = m.team1_id
    OR t.team_id = m.team2_id
JOIN match_map_results mmr
    ON mmr.match_id = m.match_id
JOIN maps mp
    ON mp.map_id = mmr.map_id
GROUP BY t.name, mp.name
HAVING COUNT(mmr.match_map_result_id) >= 2
ORDER BY t.name, maps_played DESC, mp.name;

-- 9. Организации и количество их команд
SELECT
    o.organization_id,
    o.name AS organization_name,
    COUNT(t.team_id) AS teams_count,
    COUNT(CASE WHEN t.disbanded_at IS NULL THEN 1 END) AS active_teams_count
FROM organizations o
LEFT JOIN teams t
    ON t.organization_id = o.organization_id
GROUP BY o.organization_id, o.name
ORDER BY teams_count DESC, active_teams_count DESC, o.name;

-- 10. Команды с наибольшим числом бывших игроков
SELECT
    t.team_id,
    t.name AS team_name,
    COUNT(tm.membership_id) AS ex_players_count
FROM teams t
JOIN team_memberships tm
    ON tm.team_id = t.team_id
WHERE tm.end_date IS NOT NULL
GROUP BY t.team_id, t.name
ORDER BY ex_players_count DESC, t.name;