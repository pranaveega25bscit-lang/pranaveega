import 'package:material_ui/material_ui.dart';

import '../models/awareness_topic.dart';

abstract final class DisputeData {
  static const List<AwarenessTopic> topics = [
    AwarenessTopic(
      id: 'topic-specific-disputes',
      title: 'Topic-Specific Legal Guidance for Disputes',
      subtitle: 'Tailored steps for non-delivery, wrong items & refund delays',
      category: 'Dispute Resolution',
      icon: Icons.gavel_outlined,
      summary:
          'Different shopping problems call for different escalation paths. Following the right sequence of steps saves time and builds a clear paper trail.',
      keyPoints: [
        'Non-delivery or stuck shipment: demand a firm delivery date or full refund after the promised window passes.',
        'Wrong or damaged item: submit unboxing photos/videos within the return window and insist on pickup + refund or replacement.',
        'Refund approved but not credited: collect the ARN/UTR reference from the seller and verify with your bank.',
        'Unauthorized or failed payment: file a bank chargeback or cybercrime report (1930) alongside your merchant ticket.',
      ],
      actionSteps: [
        'Identify your exact dispute category and gather the matching invoice, order #, and screenshots.',
        'Send a clear, polite written request stating the remedy you want (refund, replacement, or cancellation).',
        'Set a reasonable deadline (48–72 hours) before escalating to the Grievance Officer or consumer portal.',
      ],
      legalNote:
          'Keeping all communication in writing (email or in-app chat) creates dated proof if you later file a formal consumer complaint.',
    ),
    AwarenessTopic(
      id: 'approaching-sellers-platforms',
      title: 'Approaching Sellers & Shopping Platforms',
      subtitle: 'From customer support tickets to the Grievance Officer',
      category: 'Escalation Path',
      icon: Icons.support_agent_outlined,
      summary:
          'When a third-party seller ignores your request or closes a ticket unfairly, you can escalate directly to the marketplace’s Grievance Officer.',
      keyPoints: [
        'Level 1 — Seller / In-App Support: always open an official ticket first so the platform logs the issue.',
        'Level 2 — Grievance Officer: every e-commerce platform must publish a Grievance Officer’s name and email for unresolved complaints.',
        'Level 3 — Written Legal Notice / Formal Demand: a concise summary of facts, order details, and expected resolution.',
        'Keep tone factual: include order number, purchase date, issue summary, and attached proof.',
      ],
      actionSteps: [
        'Reference your earlier ticket number when emailing the Grievance Officer.',
        'Attach your invoice, payment receipt, and product defect photos in a single clear email.',
        'Ask for a written acknowledgment—platforms are required to acknowledge within 48 hours and resolve within 1 month.',
      ],
      legalNote:
          'Under E-Commerce Rules, 2020, marketplaces must appoint a Grievance Officer and provide a ticket-tracking mechanism.',
    ),
    AwarenessTopic(
      id: 'official-authorities',
      title: 'Consumer Complaint Procedures & Authorities',
      subtitle: 'National Consumer Helpline (NCH) & Consumer Commissions',
      category: 'Official Authorities',
      icon: Icons.account_balance_outlined,
      summary:
          'If a seller or platform fails to resolve your issue, official consumer protection authorities provide free or low-cost legal redressal.',
      keyPoints: [
        'National Consumer Helpline (NCH — 1915 / consumerhelpline.gov.in): pre-litigation mediation with companies.',
        'E-Daakhil / E-Jagriti Portal: file formal complaints online before the District Consumer Disputes Redressal Commission.',
        'Central Consumer Protection Authority (CCPA): handles class-level unfair trade practices and misleading ads.',
        'RBI Ombudsman / Cyber Crime (1930): handles unresolved digital payment and banking fraud disputes.',
      ],
      actionSteps: [
        'Register on the National Consumer Helpline with your docket/order number and seller details.',
        'Upload your compiled evidence (invoice, screenshots, and Grievance Officer email thread).',
        'If mediation fails, use Buywise Complaint Prep to organize your chronological summary for Consumer Commission filing.',
      ],
      legalNote:
          'Consumers can file complaints where they reside or work—making online e-commerce disputes accessible without traveling to the seller’s city.',
    ),
  ];
}
