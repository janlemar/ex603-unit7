-- Report A: Helps PostgreSQL quickly find a specific user's plays within a selected date range.
CREATE INDEX IF NOT EXISTS idx_plays_user_played_track
ON plays (user_id, played_at)
INCLUDE (track_id);

-- Report B: Helps PostgreSQL filter plays by date, especially when looking at a specific month or year.
CREATE INDEX IF NOT EXISTS idx_plays_played_at
ON plays (played_at);