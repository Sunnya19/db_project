-- Триггер проверки что в матче играют разные команды.
CREATE OR REPLACE FUNCTION check_match_teams()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
    IF NEW.team1_id = NEW.team2_id THEN
        RAISE EXCEPTION 'Команда не может играть против самой себя';
    END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER tr_check_match_teams
BEFORE INSERT OR UPDATE
ON matches
FOR EACH ROW
EXECUTE FUNCTION check_match_teams();


-- Триггер, который закрывает членство в старой команде при переходе игрока в новую.
CREATE OR REPLACE FUNCTION close_previous_team_membership()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE team_memberships
    SET end_date = NEW.start_date
    WHERE player_id = NEW.player_id
      AND end_date IS NULL
      AND team_id <> NEW.team_id;

    RETURN NEW;
END;
$$;

CREATE TRIGGER tr_close_previous_team_membership
BEFORE INSERT
ON team_memberships
FOR EACH ROW
EXECUTE FUNCTION close_previous_team_membership();