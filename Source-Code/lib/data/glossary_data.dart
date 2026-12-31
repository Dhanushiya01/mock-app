class GlossaryTerm {
  const GlossaryTerm({
    required this.term,
    required this.category,
    required this.definition,
  });

  final String term;
  final String category;
  final String definition;
}

const kGlossaryTerms = <GlossaryTerm>[
  GlossaryTerm(
    term: 'Academic Integrity',
    category: 'Student Rights',
    definition:
        'Honest and responsible behavior in learning, including submitting original work and properly citing sources.',
  ),
  GlossaryTerm(
    term: 'Accommodation',
    category: 'Education Rights',
    definition:
        'A reasonable adjustment or support provided to ensure students with disabilities have equal access to learning.',
  ),
  GlossaryTerm(
    term: 'Cyberbullying',
    category: 'Cybercrime & Safety',
    definition:
        'Using digital platforms, messages, or social media to harass, threaten, or humiliate another person.',
  ),
  GlossaryTerm(
    term: 'Discrimination',
    category: 'General Legal',
    definition:
        'Unfair or unequal treatment of a person based on gender, background, disability, income, or other protected traits.',
  ),
  GlossaryTerm(
    term: 'FERPA',
    category: 'Education Rights',
    definition:
        'A student privacy law that protects the confidentiality of academic records and restricts unauthorized sharing.',
  ),
  GlossaryTerm(
    term: 'Grievance Redressal',
    category: 'Student Rights',
    definition:
        'A formal, transparent process for students or parents to report concerns and seek a fair resolution.',
  ),
  GlossaryTerm(
    term: 'Harassment',
    category: "Women's Rights",
    definition:
        'Unwanted conduct that creates an intimidating, hostile, or unsafe environment in person or online.',
  ),
  GlossaryTerm(
    term: 'Phishing',
    category: 'Cybercrime & Safety',
    definition:
        'A scam using fake emails, messages, or links to trick people into revealing passwords, OTPs, or personal data.',
  ),
  GlossaryTerm(
    term: 'Right to Education (RTE)',
    category: 'Education Rights',
    definition:
        'A legal guarantee of free, compulsory, and non-discriminatory access to foundational education.',
  ),
  GlossaryTerm(
    term: 'Title IX',
    category: "Women's Rights",
    definition:
        'A protection prohibiting sex-based discrimination and harassment in educational programs and activities.',
  ),
  GlossaryTerm(
    term: 'Two-Factor Authentication (2FA)',
    category: 'Cybercrime & Safety',
    definition:
        'An extra security step requiring both a password and a second verification method (such as a code) to log in.',
  ),
];
