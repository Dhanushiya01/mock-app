import '../services/offline_materials_service.dart';

const kStarterOfflinePacks = <OfflineMaterial>[
  OfflineMaterial(
    id: 'student-rights-pack',
    title: 'Student Rights & Responsibilities Guide',
    category: 'Student Rights',
    content:
        'Covers equal access to learning, fair assessment, privacy (FERPA), academic integrity, and grievance redressal.',
    savedAt: 'Available offline',
  ),
  OfflineMaterial(
    id: 'womens-safety-pack',
    title: "Women's Rights & Emergency Helplines",
    category: "Women's Rights",
    content:
        'Emergency Services: 112\nWomen Helpline: 181 / 1091\nCyber Crime Helpline: 1930\nIncludes rights to equality, safety, and confidential legal aid.',
    savedAt: 'Available offline',
  ),
  OfflineMaterial(
    id: 'cybercrime-pack',
    title: 'Cybercrime Awareness & Prevention',
    category: 'Cybercrime & Safety',
    content:
        'Recognize phishing scams, enable two-factor authentication (2FA), protect social media privacy, and report incidents at cybercrime.gov.in.',
    savedAt: 'Available offline',
  ),
];
