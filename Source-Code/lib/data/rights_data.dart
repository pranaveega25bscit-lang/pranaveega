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
    AwarenessTopic(
      id: 'refunds-returns',
      title: 'Refunds, Returns, Replacements & Cancellations',
      subtitle: 'Timelines, refund modes, and cancellation rules',
      category: 'Refunds & Returns',
      icon: Icons.currency_exchange_rounded,
      summary:
          'Every legitimate online store must clearly state its return, replacement, and cancellation window before you buy. Sellers cannot refuse a genuine refund when an item fails to meet the promised description or arrives late.',
      keyPoints: [
        'Return vs. Replacement: some items allow a free replacement first and a refund only if replacement stock is unavailable.',
        'Refund mode: you are generally entitled to a refund to your original payment method—not just store credit—unless you explicitly choose wallet credit.',
        'Order cancellation: sellers cannot charge arbitrary cancellation penalties if they themselves fail to ship on time or cancel your order.',
        'Non-returnable items (perishables, hygiene goods, custom-made products) must still be refunded if delivered damaged, expired, or wrong.',
      ],
      actionSteps: [
        'Read the exact return window (e.g., 7 days or 10 days from delivery) before placing the order.',
        'Submit return or cancellation requests inside the app before the window expires so the timestamp is logged.',
        'Keep the original tags, box, and accessories intact until you confirm the item works properly.',
      ],
      legalNote:
          'Under E-Commerce Rules, marketplaces must not impose cancellation charges on consumers unless similar charges are also borne by the e-commerce entity if it cancels the order.',
    ),
    AwarenessTopic(
      id: 'defective-damaged',
      title: 'Defective, Damaged & Incorrect Products',
      subtitle: 'Your protection when deliveries go wrong',
      category: 'Defective Goods',
      icon: Icons.broken_image_outlined,
      summary:
          'If a product arrives broken, stops working shortly after delivery, or is completely different from what you ordered, the seller and platform are legally responsible for fixing it.',
      keyPoints: [
        'Wrong or missing items: you do not have to accept a substitute you did not order.',
        'Defective goods: manufacturing faults discovered after delivery qualify for repair, replacement, or full refund.',
        'Transit damage: damaged outer packaging or broken seals should be documented immediately.',
        'No "Final Sale" excuse: "no return" labels cannot shield a seller from liability for defective or counterfeit products.',
      ],
      actionSteps: [
        'Record a continuous unboxing video showing the shipping label and seal before opening.',
        'Take clear, well-lit photos of the defect, serial number, and outer package.',
        'Report the issue within 24–48 hours of delivery with your photos attached.',
      ],
      legalNote:
          'Product liability rules hold manufacturers, sellers, and service providers accountable for harm or loss caused by defective products.',
    ),
    AwarenessTopic(
      id: 'terms-conditions',
      title: 'Understanding Online Shopping Terms & Conditions',
      subtitle: 'Spot hidden clauses before you tap Buy Now',
      category: 'Terms & Policies',
      icon: Icons.description_outlined,
      summary:
          'Terms and Conditions (T&Cs) are a binding contract. Knowing which clauses to scan takes 30 seconds and protects you from surprise restocking fees, strict return limits, or warranty gaps.',
      keyPoints: [
        'Check whether returns are free or deduct reverse-shipping/restocking fees.',
        'Verify warranty coverage: brand-authorized service vs. seller-only warranty.',
        'Watch for auto-renewal clauses on subscriptions, memberships, or trial offers.',
        'Check dispute jurisdiction and grievance officer email addresses.',
      ],
      actionSteps: [
        'Always open the Return Policy and Warranty tabs on the product listing.',
        'Screenshot promotional offer T&Cs (cashback, bank discounts, minimum spend).',
        'Uncheck pre-selected extended warranties or paid protection plans if you do not want them.',
      ],
      legalNote:
          'Unfair contract terms that impose disproportionate penalties or waive statutory consumer rights can be challenged as void.',
    ),
  ];
}
