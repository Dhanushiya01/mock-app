class LegalFlashcard {
  const LegalFlashcard({
    required this.term,
    required this.category,
    required this.definition,
  });

  final String term;
  final String category;
  final String definition;
}

const kLegalFlashcards = <LegalFlashcard>[
  LegalFlashcard(
    term: 'Academic Integrity',
    category: 'Student Rights',
    definition:
        'Honest and responsible behavior in learning, including submitting original work and properly citing sources.',
  ),
  LegalFlashcard(
    term: 'Right to Education (RTE)',
    category: 'Education Rights',
    definition:
        'A legal guarantee of free, compulsory, and non-discriminatory access to foundational education.',
  ),
  LegalFlashcard(
    term: 'Title IX',
    category: "Women's Rights",
    definition:
        'Prohibits sex-based discrimination and harassment in educational programs and activities.',
  ),
  LegalFlashcard(
    term: 'Phishing',
    category: 'Cybercrime & Safety',
    definition:
        'A scam using fake messages or links to trick people into revealing passwords, OTPs, or personal data.',
  ),
  LegalFlashcard(
    term: 'FERPA',
    category: 'Education Rights',
    definition:
        'A student privacy law that protects the confidentiality of academic records and restricts unauthorized sharing.',
  ),
  LegalFlashcard(
    term: 'Grievance Redressal',
    category: 'Student Rights',
    definition:
        'A formal, transparent process for students or parents to report concerns and seek a fair resolution.',
  ),
  LegalFlashcard(
    term: 'Cyberbullying',
    category: 'Cybercrime & Safety',
    definition:
        'Using digital platforms, messages, or social media to harass, threaten, or humiliate another person.',
  ),
  LegalFlashcard(
    term: 'Two-Factor Authentication (2FA)',
    category: 'Cybercrime & Safety',
    definition:
        'An extra security step requiring both a password and a second verification method (such as a code) to log in.',
  ),
];
