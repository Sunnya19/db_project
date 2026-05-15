-- Индекс для получения всех матчей стадии
CREATE INDEX idx_matches_stage_match_date
ON matches(stage_id, scheduled_at);


-- Индекс для получения текущего состава команды
CREATE INDEX idx_team_memberships_current_team
ON team_memberships(team_id, player_id)
WHERE end_date IS NULL;


-- Индекс для получения истории команд для игрока
CREATE INDEX idx_team_memberships_player_dates
ON team_memberships(player_id, start_date, end_date);


-- Индекс для получения всех турниров для команды
CREATE INDEX idx_team_tournament_registrations_team_tournament
ON team_tournament_registrations(team_id, tournament_id);