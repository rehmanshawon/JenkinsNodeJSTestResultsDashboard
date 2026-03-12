ALTER TABLE test_runs
ADD COLUMN wps_version VARCHAR(64) NULL;

CREATE INDEX idx_test_runs_wps_lookup
ON test_runs(component, run_type, version, wps_version, vm_name, superseded);
