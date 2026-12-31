class LearningLesson {
  const LearningLesson({
    required this.id,
    required this.title,
    required this.duration,
    required this.summary,
    required this.takeaways,
  });

  final String id;
  final String title;
  final String duration;
  final String summary;
  final List<String> takeaways;
}

class QuizQuestion {
  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class GlossaryTerm {
  const GlossaryTerm({
    required this.term,
    required this.definition,
    required this.example,
  });

  final String term;
  final String definition;
  final String example;
}

abstract final class LearningData {
  static const List<LearningLesson> lessons = [
    LearningLesson(
      id: 'lesson_1',
      title: '1. What Makes an E-Commerce Listing Legally Fair',
      duration: '3 min read',
      summary:
          'Every product page must show the total price, seller identity, country of origin, and return window before you reach checkout.',
      takeaways: [
        'Hidden fees revealed only at payment ("drip pricing") are an unfair trade practice.',
        'Third-party marketplace sellers must display a verifiable business name and address.',
        'Pre-checked paid add-ons in your cart are prohibited dark patterns.',
      ],
    ),
    LearningLesson(
      id: 'lesson_2',
      title: '2. Return, Replacement & Refund Rules',
      duration: '4 min read',
      summary:
          'Even if a seller marks an item "Non-Returnable", you still have the right to a refund or replacement if the item is defective, damaged, expired, or wrong.',
      takeaways: [
        'Submit return requests inside the official app before the return window closes.',
        'Refunds for defective/wrong goods should go back to your original payment source unless you choose store credit.',
        'Keep the original box, tags, and accessories until you verify the product works.',
      ],
    ),
    LearningLesson(
      id: 'lesson_3',
      title: '3. Safe Payments & Fraud Prevention',
      duration: '3 min read',
      summary:
          'Use traceable payment methods, never share OTPs or UPI PINs to "receive" money, and verify lookalike URLs before paying.',
      takeaways: [
        'Receiving a refund never requires entering your UPI PIN or scanning a QR code.',
        'Report unauthorized bank/UPI debits immediately to your bank and helpline 1930.',
        'Avoid direct personal bank transfers to unknown social-media sellers.',
      ],
    ),
    LearningLesson(
      id: 'lesson_4',
      title: '4. Building an Unbeatable Evidence File',
      duration: '3 min read',
      summary:
          'Consumer complaints succeed when backed by dated documents: tax invoice, payment UTR, unboxing video, and support ticket history.',
      takeaways: [
        'Download the PDF tax invoice right after delivery.',
        'Record a continuous unboxing video for electronics and high-value orders.',
        'Save screenshots of the advertised product specs and return policy.',
      ],
    ),
    LearningLesson(
      id: 'lesson_5',
      title: '5. Escalating Unresolved Complaints',
      duration: '4 min read',
      summary:
          'Move systematically from seller support to the platform Grievance Officer, then National Consumer Helpline (1915), and Consumer Commission (E-Daakhil).',
      takeaways: [
        'Platforms must acknowledge Grievance Officer emails within 48 hours.',
        'You can file a consumer complaint from your own city of residence.',
        'Written communication creates a clear timeline for official authorities.',
      ],
    ),
  ];

  static const List<QuizQuestion> quizQuestions = [
    QuizQuestion(
      question: 'A seller marks an item "No Return", but delivers a broken product. What is your right?',
      options: [
        'You must keep it because it said No Return',
        'You are still entitled to a refund or replacement for defective delivery',
        'You can only resell it yourself',
      ],
      correctIndex: 1,
      explanation:
          'No-return clauses cannot shield a seller from liability when a product arrives defective, damaged, or wrong.',
    ),
    QuizQuestion(
      question: 'A buyer support caller asks you to enter your UPI PIN to receive a refund. What should you do?',
      options: [
        'Enter the PIN quickly so the refund arrives',
        'Refuse immediately—receiving money never requires a UPI PIN or OTP',
        'Share only the last 2 digits',
      ],
      correctIndex: 1,
      explanation:
          'Entering a UPI PIN or scanning a QR code always sends money out of your account, never into it.',
    ),
    QuizQuestion(
      question: 'What is "drip pricing" in online shopping?',
      options: [
        'Lowering prices during a seasonal sale',
        'Adding mandatory hidden fees only at the final checkout step',
        'Offering free shipping above a minimum order',
      ],
      correctIndex: 1,
      explanation:
          'Drip pricing hides mandatory charges until the final payment screen and is treated as an unfair trade practice.',
    ),
    QuizQuestion(
      question: 'Who should you contact on a marketplace if normal customer support closes your ticket unfairly?',
      options: [
        'The platform’s Grievance Officer',
        'The delivery driver personally',
        'A random social media page',
      ],
      correctIndex: 0,
      explanation:
          'Every e-commerce platform must publish a Grievance Officer’s contact details to handle escalated disputes.',
    ),
    QuizQuestion(
      question: 'Which document is essential proof of purchase for warranty and consumer complaints?',
      options: [
        'Only a verbal promise from the seller',
        'The tax invoice / order confirmation and payment receipt (UTR)',
        'A blank shipping box',
      ],
      correctIndex: 1,
      explanation:
          'The tax invoice and payment reference prove purchase date, amount paid, and the legal seller entity.',
    ),
  ];

  static const List<GlossaryTerm> glossary = [
    GlossaryTerm(
      term: 'Chargeback',
      definition:
          'A formal payment reversal request filed through your card-issuing bank when a merchant fails to deliver goods or charges you fraudulently.',
      example: 'Requesting a chargeback after a fake website takes card payment and never ships.',
    ),
    GlossaryTerm(
      term: 'Dark Pattern',
      definition:
          'Deceptive UI design that tricks shoppers into spending more, subscribing unknowingly, or skipping cancellations.',
      example: 'Pre-checked "Buy Protection Plan" boxes or fake countdown timers.',
    ),
    GlossaryTerm(
      term: 'Deficiency in Service',
      definition:
          'Any fault, imperfection, or shortcoming in the quality or manner of service promised by a seller or platform.',
      example: 'Failing to process an approved refund within the stated timeline.',
    ),
    GlossaryTerm(
      term: 'Drip Pricing',
      definition:
          'Showing a low base price initially and revealing mandatory fees (handling, platform, packaging) only at final checkout.',
      example: 'Adding an unavoidable "convenience fee" on the OTP screen.',
    ),
    GlossaryTerm(
      term: 'Grievance Officer',
      definition:
          'A designated official every e-commerce entity must appoint to acknowledge and resolve escalated consumer complaints.',
      example: 'Emailing the marketplace Grievance Officer with your unresolved ticket number.',
    ),
    GlossaryTerm(
      term: 'Unfair Trade Practice',
      definition:
          'Deceptive business conduct such as false product claims, counterfeit goods, or refusing to issue an invoice.',
      example: 'Advertising pure leather when the product is synthetic.',
    ),
    GlossaryTerm(
      term: 'UTR / ARN Number',
      definition:
          'Unique Transaction Reference (UPI/bank) or Acquirer Reference Number (card) used to trace payments and refunds.',
      example: 'Sharing your UTR with your bank to track a missing refund.',
    ),
  ];
}
