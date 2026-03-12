-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 03, 2026 at 10:42 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `test_results_dashboard`
--

-- --------------------------------------------------------

--
-- Table structure for table `ingestion_audit_log`
--

CREATE TABLE `ingestion_audit_log` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `source` enum('jenkins','ui') NOT NULL,
  `payload_hash` char(64) NOT NULL,
  `status` enum('SUCCESS','FAILED') NOT NULL,
  `error_message` text DEFAULT NULL,
  `received_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `manual_metadata`
--

CREATE TABLE `manual_metadata` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `test_run_id` bigint(20) UNSIGNED NOT NULL,
  `entered_by` varchar(100) DEFAULT NULL,
  `comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `manual_metadata`
--

INSERT INTO `manual_metadata` (`id`, `test_run_id`, `entered_by`, `comment`, `created_at`) VALUES
(1, 7, NULL, 'Verified manually by QA', '2025-12-23 12:20:15'),
(2, 8, NULL, 'Verified manually by QA', '2025-12-23 12:21:38'),
(3, 9, NULL, 'Verified manually by QA', '2025-12-24 03:08:53'),
(4, 10, NULL, 'Verified manually by QA', '2025-12-24 03:09:50'),
(5, 11, NULL, 'Unit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT', '2025-12-24 03:34:26'),
(6, 21, NULL, 'Unit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT', '2025-12-24 05:18:38'),
(7, 25, NULL, 'Unit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT', '2025-12-31 05:03:36'),
(8, 26, NULL, 'Unit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT', '2025-12-31 05:10:43'),
(9, 27, NULL, 'Unit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT', '2025-12-31 05:26:05'),
(10, 28, NULL, 'Unit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT', '2025-12-31 05:32:44'),
(11, 29, NULL, 'Unit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT', '2025-12-31 05:33:25'),
(12, 30, NULL, 'Unit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT\nUnit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT\nUnit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT\nUnit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT\nUnit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT', '2025-12-31 05:39:09'),
(13, 33, NULL, 'Unit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT\nUnit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT\nUnit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT\nUnit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT\nUnit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT', '2025-12-31 10:06:00'),
(14, 34, NULL, 'Unit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT\nUnit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT\nUnit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT\nUnit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT\nUnit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT', '2025-12-31 11:38:09'),
(15, 35, NULL, 'Unit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT\nUnit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT\nUnit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT\nUnit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT\nUnit Tests: All unit test cases executed successfully.\nFunctional Tests: Core product functionality validated.\nInstall / Uninstall Test: Installation and clean uninstallation verified.\nTest using Neo CLS for various types of detections (Neo Samples): Detected all known Neo samples accurately.\nNeo Tests with App Verifier (CLS + Product binaries): No major memory or handle leaks found.\nSystem with 3rd party software installed using Neo CLS: Compatible with major 3rd party applications.\nNeo Performance Tests - TPX - Threat Protection X - Confluence: Performance within expected thresholds.\nPre-Integration Test: Product Replacement of Neo binaries and detection test: Verified integration readiness.\nPost-Integration Test: (Non-Test Mode): Stable in production-like environment.\nProduct Update: Update succeeded without regression.\nDAT update: DAT applied and validated successfully.\nSample Detections: All test samples detected as expected.\nOAS: Real-time protection functioning properly.\nODS: Full and custom completed successfully.\nRun: completed without crash or timeout.\nProduct uninstall: Uninstallation left no residual files.\nExploratory Tests: No unexpected behavior observed.\n.Net Sample Detection: Done using Neo SDK with Config - Enabled for .Net\nSDK: Neo Auto Recovery: CLS continues after recovery\nWPS: Neo Auto Recovery: Max 5 Recovery. Usage of thrid party tools to suspend/kill resulting into running two instances of Neo\nLVT Tests: Neo CLS LVT', '2025-12-31 11:38:53');

-- --------------------------------------------------------

--
-- Table structure for table `manual_runs`
--

CREATE TABLE `manual_runs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `source` enum('excel','ui') NOT NULL,
  `uploaded_by` varchar(128) DEFAULT NULL,
  `upload_timestamp` datetime NOT NULL DEFAULT current_timestamp(),
  `linked_test_run_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `test_cases`
--

CREATE TABLE `test_cases` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `test_run_id` bigint(20) UNSIGNED NOT NULL,
  `test_name` varchar(512) NOT NULL,
  `test_result` enum('PASS','FAIL','SKIP') NOT NULL,
  `duration` varchar(64) DEFAULT NULL,
  `source` varchar(64) DEFAULT NULL,
  `comments` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `test_cases`
--

INSERT INTO `test_cases` (`id`, `test_run_id`, `test_name`, `test_result`, `duration`, `source`, `comments`, `created_at`) VALUES
(1, 2, 'LoginTest', 'PASS', '5s', 'automation', NULL, '2025-12-23 13:18:27'),
(2, 2, 'UpgradeTest', 'PASS', '12s', 'automation', NULL, '2025-12-23 13:18:27'),
(3, 3, 'LoginTest', 'PASS', '5s', 'automation', NULL, '2025-12-23 13:18:53'),
(4, 3, 'UpgradeTest', 'PASS', '12s', 'automation', NULL, '2025-12-23 13:18:53'),
(5, 4, 'LoginTest', 'PASS', '5s', 'automation', NULL, '2025-12-23 13:24:20'),
(6, 4, 'UpgradeTest', 'PASS', '12s', 'automation', NULL, '2025-12-23 13:24:20'),
(7, 5, 'LoginTest', 'PASS', '5s', 'automation', NULL, '2025-12-23 17:41:58'),
(8, 5, 'UpgradeTest', 'PASS', '12s', 'automation', NULL, '2025-12-23 17:41:58'),
(9, 6, 'LoginTest', 'PASS', '5s', 'automation', NULL, '2025-12-23 17:42:05'),
(10, 6, 'UpgradeTest', 'PASS', '12s', 'automation', NULL, '2025-12-23 17:42:05'),
(11, 7, 'ManualInstallTest', 'PASS', NULL, 'manual', NULL, '2025-12-23 18:20:15'),
(12, 8, 'ManualInstallTest', 'PASS', NULL, 'manual', NULL, '2025-12-23 18:21:38'),
(13, 9, 'ManualInstallTest', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:08:53'),
(14, 10, 'ManualInstallTest', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:09:50'),
(15, 11, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:34:26'),
(16, 11, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:34:26'),
(17, 11, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:34:26'),
(18, 11, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:34:26'),
(19, 11, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:34:26'),
(20, 11, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:34:26'),
(21, 11, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:34:26'),
(22, 11, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:34:26'),
(23, 11, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:34:26'),
(24, 11, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:34:26'),
(25, 11, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:34:26'),
(26, 11, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:34:26'),
(27, 11, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:34:26'),
(28, 11, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:34:26'),
(29, 11, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:34:26'),
(30, 11, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:34:26'),
(31, 11, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:34:26'),
(32, 11, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:34:26'),
(33, 11, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:34:26'),
(34, 11, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:34:26'),
(35, 11, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-24 09:34:26'),
(36, 12, 'LoginTest', 'PASS', NULL, 'automation', NULL, '2025-12-24 10:12:15'),
(37, 13, 'WpsInstallTest', 'PASS', NULL, 'automation', NULL, '2025-12-24 10:15:29'),
(38, 13, 'WpsUpgradeTest', 'FAIL', NULL, 'automation', NULL, '2025-12-24 10:15:29'),
(39, 14, 'WpsArmInstallTest', 'PASS', NULL, 'automation', NULL, '2025-12-24 10:19:17'),
(42, 17, 'GoldWpsTest3', 'PASS', NULL, 'automation', NULL, '2025-12-24 10:23:51'),
(43, 18, 'LoginTest', 'PASS', NULL, 'automation', NULL, '2025-12-24 11:09:51'),
(44, 19, 'WpsInstallTest', 'PASS', NULL, 'automation', NULL, '2025-12-24 11:14:56'),
(45, 19, 'WpsUpgradeTest', 'FAIL', NULL, 'automation', NULL, '2025-12-24 11:14:56'),
(46, 20, 'GoldWpsTest3', 'PASS', NULL, 'automation', NULL, '2025-12-24 11:15:23'),
(47, 21, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-24 11:18:38'),
(48, 21, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-24 11:18:38'),
(49, 21, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-24 11:18:38'),
(50, 21, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-24 11:18:38'),
(51, 21, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-24 11:18:38'),
(52, 21, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-24 11:18:38'),
(53, 21, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-24 11:18:38'),
(54, 21, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-24 11:18:38'),
(55, 21, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-24 11:18:38'),
(56, 21, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-24 11:18:38'),
(57, 21, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-24 11:18:38'),
(58, 21, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-24 11:18:38'),
(59, 21, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-24 11:18:38'),
(60, 21, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-24 11:18:38'),
(61, 21, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-24 11:18:38'),
(62, 21, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-24 11:18:38'),
(63, 21, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-24 11:18:38'),
(64, 21, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-24 11:18:38'),
(65, 21, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-24 11:18:38'),
(66, 21, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-24 11:18:38'),
(67, 21, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-24 11:18:38'),
(80, 25, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:03:36'),
(81, 25, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:03:36'),
(82, 25, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:03:36'),
(83, 25, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:03:36'),
(84, 25, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:03:36'),
(85, 25, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:03:36'),
(86, 25, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:03:36'),
(87, 25, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:03:36'),
(88, 25, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:03:36'),
(89, 25, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:03:36'),
(90, 25, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:03:36'),
(91, 25, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:03:36'),
(92, 25, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:03:36'),
(93, 25, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:03:36'),
(94, 25, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:03:36'),
(95, 25, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:03:36'),
(96, 25, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:03:36'),
(97, 25, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:03:36'),
(98, 25, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:03:36'),
(99, 25, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:03:36'),
(100, 25, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:03:36'),
(101, 26, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:10:43'),
(102, 26, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:10:43'),
(103, 26, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:10:43'),
(104, 26, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:10:43'),
(105, 26, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:10:43'),
(106, 26, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:10:43'),
(107, 26, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:10:43'),
(108, 26, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:10:43'),
(109, 26, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:10:43'),
(110, 26, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:10:43'),
(111, 26, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:10:43'),
(112, 26, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:10:43'),
(113, 26, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:10:43'),
(114, 26, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:10:43'),
(115, 26, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:10:43'),
(116, 26, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:10:43'),
(117, 26, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:10:43'),
(118, 26, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:10:43'),
(119, 26, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:10:43'),
(120, 26, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:10:43'),
(121, 26, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:10:43'),
(122, 27, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:26:05'),
(123, 27, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:26:05'),
(124, 27, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:26:05'),
(125, 27, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:26:05'),
(126, 27, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:26:05'),
(127, 27, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:26:05'),
(128, 27, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:26:05'),
(129, 27, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:26:05'),
(130, 27, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:26:05'),
(131, 27, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:26:05'),
(132, 27, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:26:05'),
(133, 27, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:26:05'),
(134, 27, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:26:05'),
(135, 27, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:26:05'),
(136, 27, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:26:05'),
(137, 27, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:26:05'),
(138, 27, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:26:05'),
(139, 27, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:26:05'),
(140, 27, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:26:05'),
(141, 27, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:26:05'),
(142, 27, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:26:05'),
(143, 28, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:32:44'),
(144, 28, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:32:44'),
(145, 28, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:32:44'),
(146, 28, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:32:44'),
(147, 28, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:32:44'),
(148, 28, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:32:44'),
(149, 28, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:32:44'),
(150, 28, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:32:44'),
(151, 28, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:32:44'),
(152, 28, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:32:44'),
(153, 28, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:32:44'),
(154, 28, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:32:44'),
(155, 28, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:32:44'),
(156, 28, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:32:44'),
(157, 28, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:32:44'),
(158, 28, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:32:44'),
(159, 28, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:32:44'),
(160, 28, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:32:44'),
(161, 28, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:32:44'),
(162, 28, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:32:44'),
(163, 28, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:32:44'),
(164, 29, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:33:25'),
(165, 29, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:33:25'),
(166, 29, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:33:25'),
(167, 29, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:33:25'),
(168, 29, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:33:25'),
(169, 29, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:33:25'),
(170, 29, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:33:25'),
(171, 29, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:33:25'),
(172, 29, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:33:25'),
(173, 29, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:33:25'),
(174, 29, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:33:25'),
(175, 29, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:33:25'),
(176, 29, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:33:25'),
(177, 29, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:33:25'),
(178, 29, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:33:25'),
(179, 29, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:33:25'),
(180, 29, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:33:25'),
(181, 29, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:33:25'),
(182, 29, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:33:25'),
(183, 29, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:33:25'),
(184, 29, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:33:25'),
(185, 30, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(186, 30, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(187, 30, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(188, 30, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(189, 30, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(190, 30, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(191, 30, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(192, 30, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(193, 30, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(194, 30, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(195, 30, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(196, 30, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(197, 30, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(198, 30, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(199, 30, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(200, 30, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(201, 30, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(202, 30, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(203, 30, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(204, 30, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(205, 30, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(206, 30, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(207, 30, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(208, 30, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(209, 30, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(210, 30, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(211, 30, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(212, 30, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(213, 30, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(214, 30, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(215, 30, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(216, 30, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(217, 30, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(218, 30, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(219, 30, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(220, 30, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(221, 30, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(222, 30, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(223, 30, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(224, 30, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(225, 30, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(226, 30, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(227, 30, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(228, 30, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(229, 30, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(230, 30, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(231, 30, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(232, 30, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(233, 30, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(234, 30, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(235, 30, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(236, 30, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(237, 30, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(238, 30, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(239, 30, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(240, 30, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(241, 30, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(242, 30, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(243, 30, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(244, 30, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(245, 30, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(246, 30, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(247, 30, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(248, 30, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(249, 30, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(250, 30, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(251, 30, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(252, 30, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(253, 30, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(254, 30, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(255, 30, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(256, 30, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(257, 30, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(258, 30, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(259, 30, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(260, 30, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(261, 30, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(262, 30, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(263, 30, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(264, 30, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(265, 30, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(266, 30, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(267, 30, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(268, 30, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(269, 30, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(270, 30, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(271, 30, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(272, 30, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(273, 30, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(274, 30, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(275, 30, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(276, 30, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(277, 30, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(278, 30, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(279, 30, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(280, 30, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(281, 30, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(282, 30, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(283, 30, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(284, 30, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(285, 30, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(286, 30, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(287, 30, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(288, 30, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(289, 30, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 11:39:09'),
(300, 33, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(301, 33, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(302, 33, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(303, 33, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(304, 33, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(305, 33, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(306, 33, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(307, 33, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(308, 33, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(309, 33, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(310, 33, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(311, 33, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(312, 33, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(313, 33, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(314, 33, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(315, 33, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(316, 33, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(317, 33, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(318, 33, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(319, 33, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(320, 33, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(321, 33, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(322, 33, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(323, 33, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(324, 33, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(325, 33, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(326, 33, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(327, 33, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(328, 33, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(329, 33, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(330, 33, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(331, 33, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(332, 33, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(333, 33, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(334, 33, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(335, 33, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(336, 33, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(337, 33, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(338, 33, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(339, 33, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(340, 33, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(341, 33, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(342, 33, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(343, 33, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(344, 33, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(345, 33, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(346, 33, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(347, 33, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(348, 33, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(349, 33, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(350, 33, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(351, 33, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(352, 33, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(353, 33, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(354, 33, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(355, 33, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(356, 33, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(357, 33, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(358, 33, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(359, 33, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(360, 33, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(361, 33, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(362, 33, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(363, 33, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(364, 33, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(365, 33, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(366, 33, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(367, 33, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(368, 33, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(369, 33, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(370, 33, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(371, 33, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(372, 33, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(373, 33, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(374, 33, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(375, 33, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(376, 33, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(377, 33, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(378, 33, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(379, 33, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(380, 33, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(381, 33, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(382, 33, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(383, 33, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(384, 33, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(385, 33, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(386, 33, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(387, 33, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(388, 33, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(389, 33, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(390, 33, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(391, 33, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(392, 33, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(393, 33, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(394, 33, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(395, 33, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(396, 33, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(397, 33, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(398, 33, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(399, 33, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(400, 33, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(401, 33, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(402, 33, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(403, 33, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(404, 33, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 16:06:00'),
(405, 34, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(406, 34, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(407, 34, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(408, 34, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(409, 34, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(410, 34, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(411, 34, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(412, 34, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(413, 34, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(414, 34, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(415, 34, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(416, 34, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(417, 34, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(418, 34, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(419, 34, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(420, 34, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(421, 34, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(422, 34, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(423, 34, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(424, 34, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(425, 34, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(426, 34, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(427, 34, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(428, 34, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(429, 34, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(430, 34, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(431, 34, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(432, 34, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(433, 34, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(434, 34, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(435, 34, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(436, 34, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(437, 34, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(438, 34, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(439, 34, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(440, 34, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(441, 34, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(442, 34, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(443, 34, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(444, 34, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(445, 34, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(446, 34, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(447, 34, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(448, 34, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(449, 34, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(450, 34, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(451, 34, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(452, 34, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(453, 34, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(454, 34, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(455, 34, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(456, 34, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(457, 34, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(458, 34, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(459, 34, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(460, 34, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(461, 34, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(462, 34, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(463, 34, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(464, 34, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(465, 34, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(466, 34, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(467, 34, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(468, 34, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(469, 34, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(470, 34, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(471, 34, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(472, 34, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(473, 34, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(474, 34, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(475, 34, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(476, 34, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(477, 34, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(478, 34, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(479, 34, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(480, 34, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(481, 34, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(482, 34, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(483, 34, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(484, 34, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(485, 34, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(486, 34, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(487, 34, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(488, 34, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(489, 34, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(490, 34, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(491, 34, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(492, 34, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(493, 34, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(494, 34, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(495, 34, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(496, 34, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(497, 34, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(498, 34, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(499, 34, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(500, 34, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(501, 34, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(502, 34, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(503, 34, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(504, 34, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(505, 34, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(506, 34, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(507, 34, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(508, 34, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(509, 34, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:09'),
(510, 35, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(511, 35, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(512, 35, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(513, 35, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(514, 35, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(515, 35, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(516, 35, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(517, 35, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(518, 35, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(519, 35, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(520, 35, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(521, 35, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(522, 35, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(523, 35, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(524, 35, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(525, 35, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(526, 35, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(527, 35, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(528, 35, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(529, 35, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(530, 35, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(531, 35, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(532, 35, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(533, 35, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(534, 35, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(535, 35, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(536, 35, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(537, 35, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(538, 35, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(539, 35, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(540, 35, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(541, 35, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(542, 35, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(543, 35, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(544, 35, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(545, 35, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(546, 35, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(547, 35, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(548, 35, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(549, 35, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(550, 35, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(551, 35, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(552, 35, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(553, 35, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(554, 35, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(555, 35, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(556, 35, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(557, 35, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(558, 35, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(559, 35, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(560, 35, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(561, 35, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(562, 35, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(563, 35, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(564, 35, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(565, 35, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(566, 35, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(567, 35, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53');
INSERT INTO `test_cases` (`id`, `test_run_id`, `test_name`, `test_result`, `duration`, `source`, `comments`, `created_at`) VALUES
(568, 35, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(569, 35, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(570, 35, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(571, 35, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(572, 35, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(573, 35, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(574, 35, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(575, 35, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(576, 35, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(577, 35, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(578, 35, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(579, 35, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(580, 35, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(581, 35, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(582, 35, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(583, 35, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(584, 35, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(585, 35, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(586, 35, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(587, 35, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(588, 35, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(589, 35, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(590, 35, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(591, 35, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(592, 35, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(593, 35, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(594, 35, 'Unit Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(595, 35, 'Functional Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(596, 35, 'Install / Uninstall Test', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(597, 35, 'Test using Neo CLS for various types of detections (Neo Samples)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(598, 35, 'Neo Tests with App Verifier (CLS + Product binaries)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(599, 35, 'System with 3rd party software installed using Neo CLS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(600, 35, 'Neo Performance Tests - TPX - Threat Protection X - Confluence', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(601, 35, 'Pre-Integration Test: Product Replacement of Neo binaries and detection test', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(602, 35, 'Post-Integration Test: (Non-Test Mode)', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(603, 35, 'Product Update', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(604, 35, 'DAT update', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(605, 35, 'Sample Detections', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(606, 35, 'OAS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(607, 35, 'ODS', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(608, 35, 'Run', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(609, 35, 'Product uninstall', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(610, 35, 'Exploratory Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(611, 35, '.Net Sample Detection', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(612, 35, 'SDK: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(613, 35, 'WPS: Neo Auto Recovery', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(614, 35, 'LVT Tests', 'PASS', NULL, 'manual', NULL, '2025-12-31 17:38:53'),
(618, 36, 'Gold SDK Install Test', 'PASS', NULL, 'automation', NULL, '2026-01-03 12:34:56'),
(619, 36, 'Gold SDK Scan Test', 'PASS', NULL, 'automation', NULL, '2026-01-03 12:34:56'),
(620, 36, 'Gold SDK Update Test', 'PASS', NULL, 'automation', NULL, '2026-01-03 12:34:56');

-- --------------------------------------------------------

--
-- Table structure for table `test_runs`
--

CREATE TABLE `test_runs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `component` enum('neo','gold') NOT NULL,
  `run_type` enum('sdk','wps','wps_arm','wpsgold','manual') NOT NULL,
  `version` varchar(64) NOT NULL,
  `wps_arch` enum('x64','arm') DEFAULT NULL,
  `vm_name` varchar(128) NOT NULL,
  `build_number` varchar(64) DEFAULT NULL,
  `pipeline_name` varchar(256) DEFAULT NULL,
  `branch` varchar(128) DEFAULT NULL,
  `overall_result` enum('PASS','FAIL') NOT NULL,
  `run_timestamp` datetime NOT NULL,
  `is_superseded` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `superseded` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `test_runs`
--

INSERT INTO `test_runs` (`id`, `component`, `run_type`, `version`, `wps_arch`, `vm_name`, `build_number`, `pipeline_name`, `branch`, `overall_result`, `run_timestamp`, `is_superseded`, `created_at`, `updated_at`, `superseded`) VALUES
(2, 'neo', 'sdk', '26.1.0.315', NULL, 'Win11x64-25H2', '1234', 'neo-sdk-pipeline', NULL, 'PASS', '2025-12-23 12:00:00', 0, '2025-12-23 13:18:27', '2025-12-23 13:18:53', 1),
(3, 'neo', 'sdk', '26.1.0.315', NULL, 'Win11x64-25H2', '1234', 'neo-sdk-pipeline', NULL, 'PASS', '2025-12-23 12:00:00', 0, '2025-12-23 13:18:53', '2025-12-23 13:24:20', 1),
(4, 'neo', 'sdk', '26.1.0.315', NULL, 'Win11x64-25H2', '1234', 'neo-sdk-pipeline', NULL, 'PASS', '2025-12-23 12:00:00', 0, '2025-12-23 13:24:20', '2025-12-23 17:41:58', 1),
(5, 'neo', 'sdk', '26.1.0.315', NULL, 'Win11x64-25H2', '1234', 'neo-sdk-pipeline', NULL, 'PASS', '2025-12-23 12:00:00', 0, '2025-12-23 17:41:58', '2025-12-23 17:42:05', 1),
(6, 'neo', 'sdk', '26.1.0.315', NULL, 'Win11x64-25H2', '1234', 'neo-sdk-pipeline', NULL, 'PASS', '2025-12-23 12:00:00', 0, '2025-12-23 17:42:05', '2025-12-24 10:12:15', 1),
(7, 'neo', 'manual', '26.1.0.315', NULL, 'Win11ARM-25H2', NULL, NULL, NULL, 'PASS', '2025-12-23 13:30:00', 0, '2025-12-23 18:20:15', '2025-12-23 18:21:38', 1),
(8, 'neo', 'manual', '26.1.0.315', NULL, 'Win11ARM-25H2', NULL, NULL, NULL, 'PASS', '2025-12-23 13:30:00', 0, '2025-12-23 18:21:38', '2025-12-24 09:08:53', 1),
(9, 'neo', 'manual', '26.1.0.315', NULL, 'Win11ARM-25H2', NULL, NULL, NULL, 'PASS', '2025-12-23 13:30:00', 0, '2025-12-24 09:08:53', '2025-12-24 09:09:50', 1),
(10, 'neo', 'manual', '26.1.0.315', NULL, 'Win11ARM-25H2', NULL, NULL, NULL, 'PASS', '2025-12-23 13:30:00', 0, '2025-12-24 09:09:50', '2025-12-24 09:09:50', 0),
(11, 'neo', 'manual', '26.1.0.315', NULL, 'Win11x64-25H2', NULL, NULL, NULL, 'PASS', '2025-12-24 09:34:26', 0, '2025-12-24 09:34:26', '2025-12-24 11:18:38', 1),
(12, 'neo', 'sdk', '26.1.0.315', NULL, 'Win11x64-25H2', NULL, 'neo-sdk', NULL, 'PASS', '2025-12-23 15:00:00', 0, '2025-12-24 10:12:15', '2025-12-24 11:09:51', 1),
(13, 'neo', 'wps', '136', NULL, 'Win11x64-25H2', NULL, 'neo-wps', NULL, 'FAIL', '2025-12-23 15:00:00', 0, '2025-12-24 10:15:29', '2025-12-24 11:14:56', 1),
(14, 'neo', 'wps_arm', '136', NULL, 'Win11ARM-25H2', NULL, 'neo-wps-arm', NULL, 'PASS', '2025-12-23 15:10:00', 0, '2025-12-24 10:19:17', '2025-12-24 10:19:17', 0),
(15, 'gold', 'wpsgold', '200', NULL, 'Win11x64-GOLD', NULL, 'wpsgold', NULL, 'PASS', '2025-12-23 15:20:00', 0, '2025-12-24 10:21:26', '2025-12-24 10:23:51', 1),
(16, 'gold', 'wpsgold', '201', NULL, 'Win11x64-GOLD', NULL, 'wpsgold', NULL, 'PASS', '2025-12-23 15:30:00', 0, '2025-12-24 10:21:51', '2025-12-24 10:23:51', 1),
(17, 'gold', 'wpsgold', '202', NULL, 'Win11x64-GOLD', NULL, 'wpsgold', NULL, 'PASS', '2025-12-23 15:40:00', 0, '2025-12-24 10:23:51', '2025-12-24 11:15:23', 1),
(18, 'neo', 'sdk', '26.1.0.315', NULL, 'Win11x64-25H2', NULL, 'neo-sdk', NULL, 'PASS', '2025-12-23 14:10:00', 0, '2025-12-24 11:09:51', '2025-12-24 11:09:51', 0),
(19, 'neo', 'wps', '136', NULL, 'Win11x64-25H2', NULL, 'neo-wps', NULL, 'FAIL', '2025-12-23 15:00:00', 0, '2025-12-24 11:14:56', '2025-12-24 11:14:56', 0),
(20, 'gold', 'wpsgold', '202', NULL, 'Win11x64-GOLD', NULL, 'wpsgold', NULL, 'PASS', '2025-12-23 15:40:00', 0, '2025-12-24 11:15:23', '2025-12-24 11:15:23', 0),
(21, 'neo', 'manual', '26.1.0.315', NULL, 'Win11x64-25H2', NULL, NULL, NULL, 'PASS', '2025-12-24 11:18:38', 0, '2025-12-24 11:18:38', '2025-12-31 11:03:36', 1),
(25, 'neo', 'manual', '26.1.0.315', NULL, 'Win11x64-25H2', NULL, NULL, NULL, 'PASS', '2025-12-31 11:03:36', 0, '2025-12-31 11:03:36', '2025-12-31 11:10:43', 1),
(26, 'neo', 'manual', '26.1.0.315', NULL, 'Win11x64-25H2', NULL, NULL, NULL, 'PASS', '2025-12-31 11:10:43', 0, '2025-12-31 11:10:43', '2025-12-31 11:10:43', 0),
(27, 'neo', 'manual', '26.1.0.315', NULL, 'Winn 11 64', NULL, NULL, NULL, 'PASS', '2025-12-31 11:26:05', 0, '2025-12-31 11:26:05', '2025-12-31 11:26:05', 0),
(28, 'neo', 'manual', 'hjghjg', NULL, 'yhjgjg', NULL, NULL, NULL, 'PASS', '2025-12-31 11:32:44', 0, '2025-12-31 11:32:44', '2025-12-31 11:32:44', 0),
(29, 'neo', 'manual', '26.1.0.315', NULL, 'Windowsdflkjsd', NULL, NULL, NULL, 'PASS', '2025-12-31 11:33:25', 0, '2025-12-31 11:33:25', '2025-12-31 11:33:25', 0),
(30, 'neo', 'manual', '26.1.0.315', NULL, 'new thing', NULL, NULL, NULL, 'PASS', '2025-12-31 11:39:09', 0, '2025-12-31 11:39:09', '2025-12-31 11:39:09', 0),
(33, 'gold', 'manual', '26.1.0.105', NULL, 'new gold VM', NULL, NULL, NULL, 'PASS', '2025-12-31 16:06:00', 0, '2025-12-31 16:06:00', '2025-12-31 16:06:00', 0),
(34, 'neo', 'manual', '26.1.0.315', NULL, 'fdsfsd fsdf sd fsd', NULL, NULL, NULL, 'PASS', '2025-12-31 17:38:09', 0, '2025-12-31 17:38:09', '2025-12-31 17:38:09', 0),
(35, 'neo', 'manual', '26.1.0.315', NULL, 'new thisng', NULL, NULL, NULL, 'PASS', '2025-12-31 17:38:53', 0, '2025-12-31 17:38:53', '2025-12-31 17:38:53', 0),
(36, 'gold', 'sdk', '26.1.0.105', NULL, 'Win11x64-25H2', NULL, NULL, NULL, 'PASS', '2026-01-03 12:34:12', 0, '2026-01-03 12:34:12', '2026-01-03 12:34:12', 0);

-- --------------------------------------------------------

--
-- Table structure for table `version_map`
--

CREATE TABLE `version_map` (
  `id` bigint(20) NOT NULL,
  `component` enum('neo','gold') NOT NULL,
  `sdk_version` varchar(50) NOT NULL,
  `branch_name` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `ingestion_audit_log`
--
ALTER TABLE `ingestion_audit_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_audit_time` (`received_at`),
  ADD KEY `idx_audit_hash` (`payload_hash`);

--
-- Indexes for table `manual_metadata`
--
ALTER TABLE `manual_metadata`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_manual_metadata_test_runs` (`test_run_id`);

--
-- Indexes for table `manual_runs`
--
ALTER TABLE `manual_runs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_manual_link` (`linked_test_run_id`);

--
-- Indexes for table `test_cases`
--
ALTER TABLE `test_cases`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_cases_run` (`test_run_id`);

--
-- Indexes for table `test_runs`
--
ALTER TABLE `test_runs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_runs_main` (`component`,`run_type`,`version`),
  ADD KEY `idx_runs_time` (`run_timestamp`),
  ADD KEY `idx_runs_lookup` (`component`,`run_type`,`version`,`wps_arch`,`vm_name`,`is_superseded`);

--
-- Indexes for table `version_map`
--
ALTER TABLE `version_map`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_map` (`component`,`sdk_version`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `ingestion_audit_log`
--
ALTER TABLE `ingestion_audit_log`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `manual_metadata`
--
ALTER TABLE `manual_metadata`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `manual_runs`
--
ALTER TABLE `manual_runs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `test_cases`
--
ALTER TABLE `test_cases`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=621;

--
-- AUTO_INCREMENT for table `test_runs`
--
ALTER TABLE `test_runs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `version_map`
--
ALTER TABLE `version_map`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `manual_metadata`
--
ALTER TABLE `manual_metadata`
  ADD CONSTRAINT `fk_manual_metadata_test_runs` FOREIGN KEY (`test_run_id`) REFERENCES `test_runs` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `manual_runs`
--
ALTER TABLE `manual_runs`
  ADD CONSTRAINT `fk_manual_run` FOREIGN KEY (`linked_test_run_id`) REFERENCES `test_runs` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `test_cases`
--
ALTER TABLE `test_cases`
  ADD CONSTRAINT `fk_cases_run` FOREIGN KEY (`test_run_id`) REFERENCES `test_runs` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
