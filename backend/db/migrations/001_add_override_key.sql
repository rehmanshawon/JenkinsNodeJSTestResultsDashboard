-- Migration: add override_key column to test_runs
ALTER TABLE test_runs
  ADD COLUMN override_key VARCHAR(128) NULL;

-- Optionally index for faster lookups
CREATE INDEX IF NOT EXISTS idx_test_runs_override_key ON test_runs(override_key);
