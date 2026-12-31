# Buywise — Online Shopping Legal Awareness & Consumer Protection

Buywise is an offline-first Flutter mobile application designed to help online shoppers understand their legal rights, avoid scams, document purchases and evidence, track shopping issues, and prepare formal consumer complaints.

## Core Modules

- **Home Dashboard (`lib/screens/home_dashboard_screen.dart`):** Live local summary stats (purchases, issues, lessons), quick tools, smart shopper tips, and shortcuts to Dispute Guide, Complaint Draft & Prep, and Data & Privacy.
- **Consumer Rights (`lib/screens/rights_hub_screen.dart`):** Simple-language guides on basic legal rights, clear pricing, refunds/returns/replacements/cancellations, defective/damaged goods, and understanding Terms & Conditions.
- **Online Shopping Safety (`lib/screens/safety_hub_screen.dart`):** Awareness guides on misleading ads, fake websites, personal/payment security, payment fraud recovery, invoice importance, plus a persistent 7-point pre-purchase risk checklist.
- **Purchase & Evidence Records (`lib/screens/records_hub_screen.dart`):** Offline `SharedPreferences` storage for purchase history, evidence organization (invoices, screenshots, UTRs, unboxing proof), shopping issue tracking, and one-tap formatted clipboard copy.
- **Dispute Resolution (`lib/screens/dispute_guide_screen.dart`):** Escalation ladder, seller/Grievance Officer steps, official authorities (NCH 1915, Cyber Crime 1930, E-Daakhil), and copyable helpline contacts.
- **Learning Centre (`lib/screens/learning_hub_screen.dart`):** 5 structured lessons with persistent progress tracking, a 5-question assessment quiz with best-score saving, and a searchable legal glossary.
- **Complaint Draft & Prep (`lib/screens/complaint_prep_screen.dart`):** 5 complaint templates, live formatted letter preview, supporting documents checklist, and local draft saving.
- **Global Search (`lib/screens/global_search_screen.dart`):** Search across all legal guides, safety topics, dispute guides, and glossary terms.

## Running & Testing

```powershell
cd Source-Code
flutter analyze
flutter test
flutter build apk --release
```
