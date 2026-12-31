import 'package:material_ui/material_ui.dart';

import '../models/awareness_topic.dart';

abstract final class RightsData {
  static const List<AwarenessTopic> topics = [
    AwarenessTopic(
      id: 'basic-rights',
      title: 'Basic Legal Rights of Online Shoppers',
      subtitle: 'Six core protections every e-commerce buyer has',
      category: 'Core Rights',
      icon: Icons.balance_rounded,
      summary:
          'When you buy online, you have the same legal protections as in a physical store—plus extra rules for distance selling. Sellers and marketplaces must give honest product details, clear pricing, and a working way to resolve complaints.',
      keyPoints: [
        'Right to accurate information: total price, taxes, delivery fees, seller name, and return window must be shown before checkout.',
        'Right to safety: products must not be hazardous, expired, or counterfeit.',
        'Right to choose: platforms cannot force hidden add-ons or pre-checked paid extras into your cart.',
        'Right to be heard: every marketplace must list a Grievance Officer and acknowledge complaints promptly.',
        'Right to seek redressal: you can claim a repair, replacement, or refund when goods fail to match what was promised.',
      ],
      actionSteps: [
        'Check the seller name, address, and return policy on the product page before paying.',
        'Take a screenshot of the product listing and price breakdown at checkout.',
        'Use the platform’s official in-app support first so your complaint has a ticket number.',
      ],
      legalNote:
          'Under the Consumer Protection Act, 2019 & E-Commerce Rules, 2020, e-commerce entities cannot impose unfair cancellation charges or manipulate search results without disclosure.',
    ),
    AwarenessTopic(
      id: 'right-to-info',
      title: 'Right to Clear Pricing & Seller Identity',
      subtitle: 'No hidden charges or anonymous sellers',
      category: 'Core Rights',
      icon: Icons.storefront_outlined,
      summary:
          'Online platforms must display the full cost upfront—including shipping, packaging, and taxes—along with the legal name and contact details of the third-party seller.',
      keyPoints: [
        'MRP, selling price, and any mandatory fees must be clearly itemized before you tap Pay.',
        'Country of origin and expiry/best-before dates (for food, cosmetics, and medicines) should be visible.',
        'Warranty or guarantee terms must state who provides service and for how long.',
      ],
      actionSteps: [
        'Compare the checkout total with the product page price to spot surprise convenience fees.',
        'Avoid sellers with no verifiable business name, return address, or customer care email.',
      ],
      legalNote:
          'Drip pricing (revealing mandatory fees only at the final payment step) is treated as an unfair trade practice.',
    ),
  ];
}
