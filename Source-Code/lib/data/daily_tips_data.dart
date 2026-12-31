class DailyTipEntry {
  const DailyTipEntry({
    required this.category,
    required this.tip,
  });

  final String category;
  final String tip;
}

const kDailyLegalTips = <DailyTipEntry>[
  DailyTipEntry(
    category: 'Student Rights',
    tip: 'Always ask for clear grading criteria before major assignments and review feedback to track your progress.',
  ),
  DailyTipEntry(
    category: "Women's Rights",
    tip: 'Every student and employee has the right to a safe, harassment-free environment and confidential reporting.',
  ),
  DailyTipEntry(
    category: 'Cybercrime & Safety',
    tip: 'Never share OTPs or passwords over phone or chat. Report online scams or harassment to helpline 1930.',
  ),
  DailyTipEntry(
    category: 'Education Rights',
    tip: 'Check if you qualify for scholarships, fee waivers, or reasonable academic accommodations at your institution.',
  ),
  DailyTipEntry(
    category: 'Personal Safety',
    tip: 'Keep emergency numbers (112, 181) on speed dial and share your route with a trusted contact when traveling late.',
  ),
  DailyTipEntry(
    category: 'Privacy',
    tip: 'Your academic records are confidential. Review app and social media privacy settings regularly.',
  ),
  DailyTipEntry(
    category: 'Grievance Support',
    tip: 'If you face unfair treatment or harassment, document dates and screenshots before filing a formal complaint.',
  ),
];
