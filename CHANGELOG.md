# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [89cad62] - 2026-12-31 15:36:52 IST

- **Progression**: `9300d92` --> `89cad62`
- **Old Commit Hash**: `9300d92`
- **New Commit Hash**: `89cad62`
- **Timestamp (IST)**: `2026-12-31 15:36:52 IST`
- **Commit Message**: `chore(keylogger): add Windows session keylogger logs`

### Progression Summary
Committed the 3 Windows keylogger session .log files in setup/keylogger/Windows/logs/ as explicitly requested by the user.

### Keylogger Report
Three .log files exist in setup/keylogger/Windows/logs/ (2026-12-31__10-41-46.log, 2026-12-31__11-00-32.log, 2026-12-31__12-18-14.log).
Per repository rules, keylogger log contents were not read.

---
## [6722d01] - 2026-12-31 15:00:21 IST

- **Progression**: `d600f6d` --> `6722d01`
- **Old Commit Hash**: `d600f6d`
- **New Commit Hash**: `6722d01`
- **Timestamp (IST)**: `2026-12-31 15:00:21 IST`
- **Commit Message**: `docs(readme): document Buywise architecture, modules, and build commands`

### Progression Summary
Updated Source-Code/README.md with Buywise's complete module overview, offline-first architecture, and analyze/test/APK build commands.

### Keylogger Report
Keylogger log files in setup/keylogger/Windows/logs/ remain untracked and unmodified.
Progression recorded for Buywise documentation update.

---
## [2b223c7] - 2026-12-31 15:00:20 IST

- **Progression**: `feb1fa2` --> `2b223c7`
- **Old Commit Hash**: `feb1fa2`
- **New Commit Hash**: `2b223c7`
- **Timestamp (IST)**: `2026-12-31 15:00:20 IST`
- **Commit Message**: `test(screens): add widget tests for GlobalSearchScreen, ComplaintPrepScreen, and PrivacyInfoScreen`

### Progression Summary
Added 	est/screens_test.dart verifying global search filtering, local complaint draft saving, and privacy info screen rendering (all 11 tests passing).

### Keylogger Report
Keylogger log files in setup/keylogger/Windows/logs/ remain untracked and unmodified.
Progression recorded for screen interaction widget tests.

---
## [6215b65] - 2026-12-31 14:59:14 IST

- **Progression**: `dcd8ce5` --> `6215b65`
- **Old Commit Hash**: `dcd8ce5`
- **New Commit Hash**: `6215b65`
- **Timestamp (IST)**: `2026-12-31 14:59:14 IST`
- **Commit Message**: `feat(search): add GlobalSearchScreen and AppBar search action across all guides and glossary`

### Progression Summary
Added GlobalSearchScreen searching across RightsData, SafetyData, DisputeData, and LearningData.glossary.
Wired a search button into the main AppBar in lib/app.dart, verified with lutter analyze and 8 passing tests.

### Keylogger Report
Keylogger log files in setup/keylogger/Windows/logs/ remain untracked and unmodified.
Progression recorded for global search across legal guides and glossary.

---
## [55346b1] - 2026-12-31 14:58:34 IST

- **Progression**: `95f55d6` --> `55346b1`
- **Old Commit Hash**: `95f55d6`
- **New Commit Hash**: `55346b1`
- **Timestamp (IST)**: `2026-12-31 14:58:34 IST`
- **Commit Message**: `feat(records): add RecordFormatter and one-tap copy for purchases and issues`

### Progression Summary
Added RecordFormatter utility to format PurchaseRecord and ShoppingIssue entries into clean shareable summaries.
Added one-tap clipboard copy buttons to PurchaseHistoryScreen and IssuesTrackerScreen, verified with lutter analyze and 8 passing tests.

### Keylogger Report
Keylogger log files in setup/keylogger/Windows/logs/ remain untracked and unmodified.
Progression recorded for record formatting and clipboard export.

---
## [32428b6] - 2026-12-31 14:58:01 IST

- **Progression**: `9249f20` --> `32428b6`
- **Old Commit Hash**: `9249f20`
- **New Commit Hash**: `32428b6`
- **Timestamp (IST)**: `2026-12-31 14:58:01 IST`
- **Commit Message**: `feat(home): add live purchase, issue, and lesson summary stats to HomeDashboardScreen`

### Progression Summary
Updated HomeDashboardScreen to load live local counts of saved purchases, logged issues, and completed lessons from StorageService.
Added interactive _StatPill cards that navigate directly to Records or Learning Centre, verified with lutter analyze and 8 passing tests.

### Keylogger Report
Keylogger log files in setup/keylogger/Windows/logs/ remain untracked and unmodified.
Progression recorded for live dashboard summary stats.

---
## [fe580cd] - 2026-12-31 14:57:15 IST

- **Progression**: `1c6f83f` --> `fe580cd`
- **Old Commit Hash**: `1c6f83f`
- **New Commit Hash**: `fe580cd`
- **Timestamp (IST)**: `2026-12-31 14:57:15 IST`
- **Commit Message**: `feat(disputes): add HelplineCard widget with official consumer helpline copy actions`

### Progression Summary
Added HelplineCard widget displaying National Consumer Helpline (1915), Cyber Crime Helpline (1930), and E-Daakhil portal details with one-tap copy actions.
Wired HelplineCard into DisputeGuideScreen, verified with lutter analyze and 8 passing tests.

### Keylogger Report
Keylogger log files in setup/keylogger/Windows/logs/ remain untracked and unmodified.
Progression recorded for official helpline quick-reference widget.

---
## [23c8823] - 2026-12-31 14:56:21 IST

- **Progression**: `2859be4` --> `23c8823`
- **Old Commit Hash**: `2859be4`
- **New Commit Hash**: `23c8823`
- **Timestamp (IST)**: `2026-12-31 14:56:21 IST`
- **Commit Message**: `test(data): add educational content integrity tests for rights, safety, disputes, and learning`

### Progression Summary
Added 	est/data_integrity_test.dart validating non-empty topics, key points, action steps, checklist items, quiz answer indices, and glossary entries across all data modules.

### Keylogger Report
Keylogger log files in setup/keylogger/Windows/logs/ remain untracked and unmodified.
Progression recorded for educational data integrity tests.

---
## [17c826b] - 2026-12-31 14:56:21 IST

- **Progression**: `3a6a66e` --> `17c826b`
- **Old Commit Hash**: `3a6a66e`
- **New Commit Hash**: `17c826b`
- **Timestamp (IST)**: `2026-12-31 14:56:21 IST`
- **Commit Message**: `test(storage): add StorageService local persistence and clear-all unit tests`

### Progression Summary
Added 	est/storage_service_test.dart verifying SharedPreferences persistence and clearAllLocalData() across safety checks, purchases, evidence, issues, drafts, lessons, and quiz scores.

### Keylogger Report
Keylogger log files in setup/keylogger/Windows/logs/ remain untracked and unmodified.
Progression recorded for offline storage unit tests.

---
## [0865217] - 2026-12-31 14:55:33 IST

- **Progression**: `3cbffa6` --> `0865217`
- **Old Commit Hash**: `3cbffa6`
- **New Commit Hash**: `0865217`
- **Timestamp (IST)**: `2026-12-31 14:55:33 IST`
- **Commit Message**: `test(models): add JSON round-trip unit tests for PurchaseRecord, EvidenceItem, and ShoppingIssue`

### Progression Summary
Added 	est/models_test.dart covering JSON serialization and deserialization for PurchaseRecord, EvidenceItem, and ShoppingIssue (3 passing unit tests).

### Keylogger Report
Keylogger log files in setup/keylogger/Windows/logs/ remain untracked and unmodified.
Progression recorded for data model unit tests.

---
## [18c2302] - 2026-12-31 14:44:30 IST

- **Progression**: `72b3441` --> `18c2302`
- **Old Commit Hash**: `72b3441`
- **New Commit Hash**: `18c2302`
- **Timestamp (IST)**: `2026-12-31 14:44:30 IST`
- **Commit Message**: `feat(complaint): add complaint draft templates, live preview, local draft saving, and updated APK`

### Progression Summary
Added 5 ready-to-use complaint templates (Refund Delay, Defective/Damaged Item, Wrong/Missing Product, Non-Delivery, Unauthorized/Fraud Charge) to ComplaintPrepScreen.
Added a live formatted complaint draft preview, local draft saving/copying/deleting via StorageService, and updated 	est/widget_test.dart (lutter analyze and lutter test passing).
Rebuilt and updated pk/buywise-1.0.0.apk (48.9 MB) for direct localhost and GitHub download.

### Keylogger Report
Keylogger log files in setup/keylogger/Windows/logs/ remain untracked and unmodified.
Progression recorded for complaint draft enhancement and APK rebuild.

---
## [bdc1409] - 2026-12-31 14:28:19 IST

- **Progression**: `9c896fc` --> `bdc1409`
- **Old Commit Hash**: `9c896fc`
- **New Commit Hash**: `bdc1409`
- **Timestamp (IST)**: `2026-12-31 14:28:19 IST`
- **Commit Message**: `chore(release): add Buywise v1.0.0 release APK`

### Progression Summary
Added the compiled pk/buywise-1.0.0.apk (48.88 MiB) release build to the repository so it can be downloaded directly from GitHub or served via localhost.

### Keylogger Report
Keylogger log files in setup/keylogger/Windows/logs/ remain untracked and unmodified.
Progression recorded for adding the release APK artifact.

---
## [5875605] - 2026-12-31 13:33:24 IST

- **Progression**: `5f64c89` --> `5875605`
- **Old Commit Hash**: `5f64c89`
- **New Commit Hash**: `5875605`
- **Timestamp (IST)**: `2026-12-31 13:33:24 IST`
- **Commit Message**: `feat(complaint,privacy): add ComplaintPrepScreen, PrivacyInfoScreen, and local APK server`

### Progression Summary
Built ComplaintPrepScreen with structured complaint fields, supporting documents checklist, and one-tap clipboard export.
Built PrivacyInfoScreen explaining offline-first SharedPreferences storage and providing a local data reset option.
Added pk/serve_apk.js and double-clickable pk/Run-Buywise-APK-Server.bat for direct localhost and LAN mobile APK downloads, with lutter analyze and lutter test passing.

### Keylogger Report
Keylogger log files in setup/keylogger/Windows/logs/ remain untracked and unmodified.
Progression recorded for complaint preparation, privacy information, and local APK server.

---
## [2fb1c0c] - 2026-12-31 13:28:05 IST

- **Progression**: `f042d6d` --> `2fb1c0c`
- **Old Commit Hash**: `f042d6d`
- **New Commit Hash**: `2fb1c0c`
- **Timestamp (IST)**: `2026-12-31 13:28:05 IST`
- **Commit Message**: `feat(learn): add LearningHubScreen with lessons, progress tracker, quiz, and glossary`

### Progression Summary
Added LearningData containing 5 consumer awareness lessons, a 5-question assessment quiz, and a searchable consumer legal glossary.
Built LearningHubScreen with persistent lesson completion tracking and best quiz score storage in SharedPreferences.
Wired LearningHubScreen into the Learn tab and removed the unused placeholder widget, with lutter analyze and lutter test passing.

### Keylogger Report
Keylogger log files in setup/keylogger/Windows/logs/ remain untracked and unmodified.
Progression recorded for learning centre, progress tracking, quiz, and legal glossary.

---
## [0bed994] - 2026-12-31 13:26:47 IST

- **Progression**: `8e1b2d4` --> `0bed994`
- **Old Commit Hash**: `8e1b2d4`
- **New Commit Hash**: `0bed994`
- **Timestamp (IST)**: `2026-12-31 13:26:47 IST`
- **Commit Message**: `feat(disputes): add DisputeGuideScreen and official consumer authority guides`

### Progression Summary
Added DisputeData with topic-specific dispute resolution steps, seller/platform escalation paths, and official consumer protection authorities.
Built DisputeGuideScreen with a 4-step escalation ladder and detail navigation.
Wired the Home Dashboard Dispute Guide action to DisputeGuideScreen and verified with lutter analyze and lutter test.

### Keylogger Report
Keylogger log files in setup/keylogger/Windows/logs/ remain untracked and unmodified.
Progression recorded for dispute resolution and consumer authority guidance.

---
## [5af39f0] - 2026-12-31 13:24:57 IST

- **Progression**: `c6bf1e0` --> `5af39f0`
- **Old Commit Hash**: `c6bf1e0`
- **New Commit Hash**: `5af39f0`
- **Timestamp (IST)**: `2026-12-31 13:24:57 IST`
- **Commit Message**: `feat(records): add EvidenceVaultScreen and IssuesTrackerScreen with persistence`

### Progression Summary
Added EvidenceItem and ShoppingIssue models with JSON serialization in SharedPreferences.
Built EvidenceVaultScreen to organize screenshots, invoices, payment receipts, unboxing videos, and chat logs by category.
Built IssuesTrackerScreen to record complaints, issue categories, and resolution status, and wired both into RecordsHubScreen.

### Keylogger Report
Keylogger log files in setup/keylogger/Windows/logs/ remain untracked and unmodified.
Progression recorded for evidence organization and shopping issues tracking.

---
## [2b928bd] - 2026-12-31 13:23:19 IST

- **Progression**: `b60b166` --> `2b928bd`
- **Old Commit Hash**: `b60b166`
- **New Commit Hash**: `2b928bd`
- **Timestamp (IST)**: `2026-12-31 13:23:19 IST`
- **Commit Message**: `feat(records): add PurchaseRecord model, PurchaseHistoryScreen, and RecordsHubScreen`

### Progression Summary
Added PurchaseRecord model to store product name, seller details, order number, purchase date, payment info, amount, and notes.
Built PurchaseHistoryScreen with search, add/edit dialog, delete, and local SharedPreferences persistence.
Built RecordsHubScreen and wired it into the Records tab with lutter analyze and lutter test passing.

### Keylogger Report
Keylogger log files in setup/keylogger/Windows/logs/ remain untracked and unmodified.
Progression recorded for purchase documentation and history management.

---
## [d3ba85f] - 2026-12-31 12:05:00 IST

- **Progression**: `03ab332` --> `d3ba85f`
- **Old Commit Hash**: `03ab332`
- **New Commit Hash**: `d3ba85f`
- **Timestamp (IST)**: `2026-12-31 12:05:00 IST`
- **Commit Message**: `feat(safety): add personal/payment security, fraud recovery, and invoice guides`

### Progression Summary
Expanded SafetyData with practical guidance on protecting personal and payment information during online shopping.
Added step-by-step online payment fraud response and chargeback/cybercrime reporting guidance.
Added an educational section explaining the importance of invoices, receipts, and order confirmation records, verified with lutter analyze and lutter test.

### Keylogger Report
Keylogger log files in setup/keylogger/Windows/logs/ remain untracked and unmodified.
Progression recorded for data security, payment fraud, and invoice awareness sections.

---
## [c4fd3d7] - 2026-12-31 12:03:51 IST

- **Progression**: `c81671b` --> `c4fd3d7`
- **Old Commit Hash**: `c81671b`
- **New Commit Hash**: `c4fd3d7`
- **Timestamp (IST)**: `2026-12-31 12:03:51 IST`
- **Commit Message**: `feat(safety): add SafetyHubScreen, scam/ad awareness, and persistent risk checklist`

### Progression Summary
Added StorageService using SharedPreferences for offline-first persistence across safety checks and user records.
Added SafetyData covering misleading advertisements, fake shopping websites, and a 7-point pre-purchase safety checklist.
Built SafetyHubScreen and wired it into the Safety tab with lutter analyze and lutter test passing.

### Keylogger Report
Keylogger log files in setup/keylogger/Windows/logs/ remain untracked and unmodified.
Progression recorded for online shopping safety guides and interactive checklist.

---
## [d53e3d2] - 2026-12-31 12:02:44 IST

- **Progression**: `ec4570f` --> `d53e3d2`
- **Old Commit Hash**: `ec4570f`
- **New Commit Hash**: `d53e3d2`
- **Timestamp (IST)**: `2026-12-31 12:02:44 IST`
- **Commit Message**: `feat(rights): add refunds, defective products, and terms & conditions guides`

### Progression Summary
Expanded RightsData with detailed educational topics for refunds, returns, replacements, and order cancellations.
Added consumer protection guidance for defective, damaged, and incorrect products, plus a guide on reading online shopping Terms & Conditions.
Updated 	est/widget_test.dart to verify category filtering on RightsHubScreen with lutter analyze and lutter test passing.

### Keylogger Report
Keylogger log files in setup/keylogger/Windows/logs/ remain untracked and unmodified.
Progression recorded for refunds, defective products, and terms awareness sections.

---
## [4f3284c] - 2026-12-31 12:00:44 IST

- **Progression**: `5507295` --> `4f3284c`
- **Old Commit Hash**: `5507295`
- **New Commit Hash**: `4f3284c`
- **Timestamp (IST)**: `2026-12-31 12:00:44 IST`
- **Commit Message**: `feat(home,rights): add HomeDashboardScreen and Consumer Rights hub`

### Progression Summary
Added AwarenessTopic model and RightsData covering core online shopper legal rights and clear pricing protections.
Built HomeDashboardScreen with an awareness hero banner, quick-tool grid, shopper tip, and featured rights cards.
Built RightsHubScreen and TopicDetailScreen with search and category filtering, verified with lutter analyze and lutter test.

### Keylogger Report
Keylogger log files in setup/keylogger/Windows/logs/ remain untracked and unmodified.
Progression recorded for Home Dashboard and Consumer Rights implementation.

---
## [3710b86] - 2026-12-31 11:57:16 IST

- **Progression**: `a95a8d8` --> `3710b86`
- **Old Commit Hash**: `a95a8d8`
- **New Commit Hash**: `3710b86`
- **Timestamp (IST)**: `2026-12-31 11:57:16 IST`
- **Commit Message**: `feat(app): initialize Buywise Material 3 theme and 5-tab navigation shell`

### Progression Summary
Renamed the Flutter package and Android/Web identifiers from the template to Buywise (com.example.buywise).
Added Material 3 light and dark themes in lib/theme/app_theme.dart and a responsive 5-tab navigation shell in lib/app.dart.
Removed the old RainWater template screens and updated 	est/widget_test.dart to verify all 5 Buywise tabs.

### Keylogger Report
Keylogger log files in setup/keylogger/Windows/logs/ are present on disk and untracked.
Contents were not modified; this commit records the initial Buywise shell setup.

---
## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
