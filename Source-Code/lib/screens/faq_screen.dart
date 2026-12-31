import 'package:material_ui/material_ui.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  static const _faqs = [
    (
      question: 'How do I report online harassment or cybercrime?',
      answer:
          'Save screenshots of messages, URLs, and profiles. Block the sender immediately, then call the Cyber Crime Helpline (1930) or submit a report at https://cybercrime.gov.in.',
    ),
    (
      question: 'What should I do if I feel unsafe on campus?',
      answer:
          'Move to a well-lit public area, contact campus security or call 112/181, and share your location with a trusted friend or family member.',
    ),
    (
      question: 'How do I file an academic or fee-related grievance?',
      answer:
          'Keep copies of receipts, emails, and grading criteria. Submit a written complaint through your institution’s Grievance Redressal Cell and request a written acknowledgment.',
    ),
    (
      question: 'Where can I get free legal advice?',
      answer:
          'Contact the National Legal Services Authority (NALSA) by calling 15100 or visiting https://nalsa.gov.in for eligible free legal aid and guidance.',
    ),
    (
      question: 'Are my academic records kept private?',
      answer:
          'Yes. Schools and universities must protect student personal and academic data from unauthorized disclosure without consent.',
    ),
    (
      question: 'Does Learna work without an internet connection?',
      answer:
          'Yes. Core rights sections, glossary, flashcards, quizzes, and any guides saved in Offline Learning Materials work completely offline.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('FAQ & Reporting Guide'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
          children: [
            Text(
              'Step-by-step answers for common rights, safety, and reporting questions.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            for (final faq in _faqs)
              Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  title: Text(
                    faq.question,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        faq.answer,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                          height: 1.45,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
