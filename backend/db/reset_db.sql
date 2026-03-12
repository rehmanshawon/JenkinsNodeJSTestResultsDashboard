-- Reset database to empty state for Test Results Dashboard
SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE ingestion_audit_log;
TRUNCATE TABLE manual_metadata;
TRUNCATE TABLE manual_runs;
TRUNCATE TABLE test_cases;
TRUNCATE TABLE test_runs;
TRUNCATE TABLE version_map;

-- Reset AUTO_INCREMENT where applicable (MySQL/MariaDB)
ALTER TABLE ingestion_audit_log AUTO_INCREMENT = 1;
ALTER TABLE manual_metadata AUTO_INCREMENT = 1;
ALTER TABLE manual_runs AUTO_INCREMENT = 1;
ALTER TABLE test_cases AUTO_INCREMENT = 1;
ALTER TABLE test_runs AUTO_INCREMENT = 1;
ALTER TABLE version_map AUTO_INCREMENT = 1;

SET FOREIGN_KEY_CHECKS = 1;

-- Note: This file deletes all runtime data. Use with caution.
