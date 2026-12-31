class FaqEntry {
  const FaqEntry({
    required this.question,
    required this.answer,
  });

  final String question;
  final String answer;
}

const kLearnaFaqs = <FaqEntry>[
  FaqEntry(
    question: 'How do I report online harassment or cybercrime?',
    answer:
        'Save screenshots of messages, URLs, and profiles. Block the sender immediately, then call the Cyber Crime Helpline (1930) or submit a report at https://cybercrime.gov.in.',
  ),
  FaqEntry(
    question: 'What should I do if I feel unsafe on campus?',
    answer:
        'Move to a well-lit public area, contact campus security or call 112/181, and share your location with a trusted friend or family member.',
  ),
  FaqEntry(
    question: 'How do I file an academic or fee-related grievance?',
    answer:
        'Keep copies of receipts, emails, and grading criteria. Submit a written complaint through your institution’s Grievance Redressal Cell and request a written acknowledgment.',
  ),
  FaqEntry(
    question: 'Where can I get free legal advice?',
    answer:
        'Contact the National Legal Services Authority (NALSA) by calling 15100 or visiting https://nalsa.gov.in for eligible free legal aid and guidance.',
  ),
  FaqEntry(
    question: 'Are my academic records kept private?',
    answer:
        'Yes. Schools and universities must protect student personal and academic data from unauthorized disclosure without consent.',
  ),
  FaqEntry(
    question: 'Does Learna work without an internet connection?',
    answer:
        'Yes. Core rights sections, glossary, flashcards, quizzes, and any guides saved in Offline Learning Materials work completely offline.',
  ),
];
