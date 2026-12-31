import 'package:material_ui/material_ui.dart';

import '../models/awareness_topic.dart';

class SafetyCheckItem {
  const SafetyCheckItem({
    required this.id,
    required this.title,
    required this.reason,
  });

  final String id;
  final String title;
  final String reason;
}

abstract final class SafetyData {
  static const List<AwarenessTopic> topics = [
    AwarenessTopic(
      id: 'misleading-ads',
      title: 'Misleading Ads & False Product Descriptions',
      subtitle: 'Recognize dark patterns, bait-and-switch & fake urgency',
      category: 'Ad Awareness',
      icon: Icons.campaign_outlined,
      summary:
          'Misleading advertisements exaggerate product performance, hide key conditions in tiny print, or use fake countdown timers to rush your decision.',
      keyPoints: [
        'Bait-and-switch: advertising a branded item at a huge discount, then shipping a low-grade lookalike.',
        'False urgency: "Only 1 left!" or resetting countdown timers designed to stop you from comparing prices.',
        'Edited photos & fake reviews: generic 5-star reviews posted on the same day often signal manipulation.',
        'Hidden exclusions: "Up to 80% off" where only one unpopular accessory is discounted.',
      ],
      actionSteps: [
        'Read 1-star and 3-star reviews with real buyer photos before trusting the overall rating.',
        'Verify technical specs (dimensions, material, model number) on the manufacturer’s official site.',
        'Screenshot the product description and advertised claims before checkout.',
      ],
      legalNote:
          'Misleading advertisements and dark patterns are prohibited unfair trade practices under consumer protection law.',
    ),
    AwarenessTopic(
      id: 'fake-websites',
      title: 'Fake Shopping Websites & Fraudulent Sellers',
      subtitle: 'Spot lookalike domains, social media scams & suspicious offers',
      category: 'Scam Prevention',
      icon: Icons.phishing_outlined,
      summary:
          'Fraudulent stores copy the logos of popular brands or run flashy social-media ads offering expensive electronics and clothing at 70–90% off.',
      keyPoints: [
        'Lookalike URLs: misspelled domains (e.g., extra hyphens or unusual extensions) imitating trusted stores.',
        'Too-good-to-be-true prices: flagship phones or branded shoes sold far below market value.',
        'No verifiable contact: missing physical address, landline, GST/business ID, or working customer care.',
        'Advance-only payment pressure: demanding direct UPI transfers to personal numbers or gift cards.',
      ],
      actionSteps: [
        'Inspect the exact domain name and HTTPS padlock before entering any details.',
        'Search "<website name> scam OR review" independently before placing an order.',
        'Prefer Cash on Delivery or credit/UPI via an established marketplace for unknown sellers.',
      ],
      legalNote:
          'Never share OTPs, UPI PINs, or remote-access app codes to "claim" a prize or "receive" a refund.',
    ),
    AwarenessTopic(
      id: 'personal-payment-privacy',
      title: 'Protecting Personal & Payment Details',
      subtitle: 'Keep your card, UPI, and personal identity safe online',
      category: 'Data Security',
      icon: Icons.lock_outline_rounded,
      summary:
          'Sharing only what is necessary and securing your payment methods dramatically lowers the risk of identity theft and unauthorized charges.',
      keyPoints: [
        'Use strong, unique passwords and enable two-factor authentication (2FA) on shopping accounts.',
        'Avoid saving card details on unfamiliar websites; use tokenized cards or virtual cards with spending limits.',
        'Never complete payments over public or unsecured Wi-Fi networks.',
        'Do not share Aadhaar, PAN, or bank passwords with a seller—legitimate stores never need them for standard retail orders.',
      ],
      actionSteps: [
        'Turn on instant SMS/app alerts for every bank card and UPI transaction.',
        'Review app permissions and disable unnecessary location or contact access.',
        'Log out of shared devices and clear saved payment methods you no longer use.',
      ],
      legalNote:
          'Platforms must protect sensitive personal data under reasonable security practices and cannot sell your payment credentials.',
    ),
    AwarenessTopic(
      id: 'payment-fraud-steps',
      title: 'Online Payment Fraud & Recovery Steps',
      subtitle: 'What to do immediately if money is debited fraudulently',
      category: 'Fraud Response',
      icon: Icons.credit_card_off_outlined,
      summary:
          'Speed matters in payment fraud. Reporting an unauthorized transaction within the first few hours gives your bank the best chance to freeze funds or reverse the charge.',
      keyPoints: [
        'Unauthorized card/UPI debit: contact your bank’s 24x7 fraud helpline immediately to block the card or account.',
        'Failed transaction debited: banks must auto-reverse failed UPI/card debits within standard settlement timelines, or pay compensation for delays.',
        'Phishing or scam transfer: report to the National Cyber Crime Helpline (1930) and cybercrime.gov.in as soon as possible.',
        'Chargeback request: credit and debit card networks allow formal chargeback disputes for non-delivery or unauthorized charges.',
      ],
      actionSteps: [
        'Block or freeze the compromised card/UPI ID in your banking app right away.',
        'Save the transaction reference number (UTR / RRN), timestamp, and merchant name.',
        'File a written dispute with your bank and obtain a complaint/service request number.',
      ],
      legalNote:
          'Zero-liability rules protect customers who report unauthorized electronic banking transactions promptly without sharing their PIN/OTP.',
    ),
    AwarenessTopic(
      id: 'invoices-receipts',
      title: 'Importance of Invoices, Receipts & Order Records',
      subtitle: 'Why every confirmation email and tax bill matters',
      category: 'Record Keeping',
      icon: Icons.receipt_long_outlined,
      summary:
          'An invoice is your legal proof of purchase. Without an order confirmation, tax invoice, or payment receipt, enforcing a warranty, refund, or consumer complaint becomes much harder.',
      keyPoints: [
        'Proves ownership, purchase date, price paid, and the exact seller entity.',
        'Required by brand service centers to honor manufacturer warranties.',
        'Shows tax (GST) breakup and serial/IMEI numbers for electronics.',
        'Payment receipts (UTR/bank statement) prove money left your account even if a seller denies the order.',
      ],
      actionSteps: [
        'Download the PDF tax invoice as soon as the order is marked delivered.',
        'Keep order confirmation emails and chat transcripts in one organized folder or in Buywise Records.',
        'Verify that the product name and serial number on the invoice match the item you received.',
      ],
      legalNote:
          'Refusing to issue a proper bill or cash memo for a purchase is an unfair trade practice.',
    ),
  ];

  static const List<SafetyCheckItem> checklistItems = [
    SafetyCheckItem(
      id: 'chk_url',
      title: 'Verified the exact website URL & HTTPS padlock',
      reason: 'Prevents falling for lookalike phishing domains.',
    ),
    SafetyCheckItem(
      id: 'chk_seller',
      title: 'Checked seller name, address & genuine buyer reviews',
      reason: 'Confirms a real, accountable business is behind the listing.',
    ),
    SafetyCheckItem(
      id: 'chk_price',
      title: 'Compared price against market value (not unrealistically cheap)',
      reason: 'Extreme discounts are the #1 sign of counterfeit or non-delivery scams.',
    ),
    SafetyCheckItem(
      id: 'chk_return',
      title: 'Read the return, refund & cancellation window',
      reason: 'Ensures you know your options if the item arrives damaged or wrong.',
    ),
    SafetyCheckItem(
      id: 'chk_total',
      title: 'Checked final checkout total for hidden fees or pre-checked add-ons',
      reason: 'Avoids drip pricing and unwanted paid subscriptions.',
    ),
    SafetyCheckItem(
      id: 'chk_payment',
      title: 'Using a secure payment method (no direct personal transfers)',
      reason: 'Cards and official payment gateways offer dispute & chargeback protection.',
    ),
    SafetyCheckItem(
      id: 'chk_proof',
      title: 'Saved a screenshot of the listing & offer terms',
      reason: 'Provides clear evidence if the seller later changes the description.',
    ),
  ];
}
