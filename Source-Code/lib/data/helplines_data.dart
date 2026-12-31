import 'package:material_ui/material_ui.dart';

class HelplineEntry {
  const HelplineEntry({
    required this.name,
    required this.number,
    required this.description,
    required this.icon,
  });

  final String name;
  final String number;
  final String description;
  final IconData icon;
}

const kEmergencyHelplines = <HelplineEntry>[
  HelplineEntry(
    name: 'National Emergency Services',
    number: '112',
    description: 'Immediate police, medical, or fire assistance available 24/7.',
    icon: Icons.emergency_outlined,
  ),
  HelplineEntry(
    name: 'Women Helpline (All India)',
    number: '181',
    description: '24/7 toll-free support for women facing distress or violence.',
    icon: Icons.support_agent_outlined,
  ),
  HelplineEntry(
    name: 'Women Police Helpline',
    number: '1091',
    description: 'Direct police helpline for women safety emergencies.',
    icon: Icons.local_police_outlined,
  ),
  HelplineEntry(
    name: 'Cyber Crime Helpline',
    number: '1930',
    description: 'Report online fraud, harassment, cyberbullying, and blackmail.',
    icon: Icons.security_outlined,
  ),
  HelplineEntry(
    name: 'Childline India',
    number: '1098',
    description: '24/7 emergency helpline for children in need of care and protection.',
    icon: Icons.child_care_outlined,
  ),
  HelplineEntry(
    name: 'NALSA Free Legal Aid',
    number: '15100',
    description: 'National Legal Services Authority helpline for free legal guidance.',
    icon: Icons.gavel_outlined,
  ),
];
