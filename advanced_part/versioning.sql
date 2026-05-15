-- Версионность подразумевается в идее моего проекта, 
-- так как нужно хранить в каких командах играл игрок,
-- и в какой команде он сейчас.


-- Что сделано для удобства версионности:
    -- отношение team_memberships,
    -- триггер close_previous_team_membership.

-- Примеры запросов которые демонстрируют наличие версионности:

-- 1. Текущий состав каждой команды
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


-- 2. Запрос для проверки истории команд конкретного игрока:
SELECT
    tm.membership_id,
    p.nickname AS player_nickname,
    t.name AS team_name,
    tm.role_in_team,
    tm.start_date,
    tm.end_date
FROM team_memberships tm
JOIN players p
    ON tm.player_id = p.player_id
JOIN teams t
    ON tm.team_id = t.team_id
WHERE tm.player_id = 2
ORDER BY tm.start_date;