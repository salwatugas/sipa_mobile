class ContentItem {
  final String id;
  final String title;
  final String description;
  final String subject; // 'Biologi', 'Fisika', 'Kimia'
  final String grade;   // 'Kelas X', 'Kelas XI', 'Kelas XII'
  final String contentType; // 'Materi', 'Video Pembelajaran', 'Simulasi Lab', 'Kuis'
  final String urlImage;
  final String urlKarya;

  ContentItem({
    required this.id,
    required this.title,
    required this.description,
    required this.subject,
    required this.grade,
    required this.contentType,
    required this.urlImage,
    required this.urlKarya,
  });
}

// Data Dummy untuk kebutuhan demonstrasi Frontend 30%
final List<ContentItem> dummyContents = [
  ContentItem(
    id: 'C001',
    title: 'Uji Aktivitas Enzim Katalase',
    description: 'Praktikum virtual mengamati pembentukan gelembung O2 pada ekstrak hati.',
    subject: 'Biologi',
    grade: 'Kelas XI',
    contentType: 'Simulasi Lab',
    urlImage: 'https://via.placeholder.com/150',
    urlKarya: 'https://example.com/simulasi-katalase',
  ),
  ContentItem(
    id: 'C002',
    title: 'Hukum II Newton & Gerak Lurus',
    description: 'Materi ringkas konsep percepatan, gaya, dan massa benda.',
    subject: 'Fisika',
    grade: 'Kelas X',
    contentType: 'Materi',
    urlImage: 'https://via.placeholder.com/150',
    urlKarya: 'https://example.com/materi-newton',
  ),
  ContentItem(
    id: 'C003',
    title: 'Video Reaksi Redoks & Elektrokimia',
    description: 'Visualisasi penyetaraan reaksi redoks metode setengah reaksi.',
    subject: 'Kimia',
    grade: 'Kelas XII',
    contentType: 'Video Pembelajaran',
    urlImage: 'https://via.placeholder.com/150',
    urlKarya: 'https://example.com/video-redoks',
  ),
  ContentItem(
    id: 'C004',
    title: 'Kuis Latihan Struktur Sel',
    description: 'Uji pemahaman mandiri mengenai organel sel tumbuhan dan hewan.',
    subject: 'Biologi',
    grade: 'Kelas XI',
    contentType: 'Kuis',
    urlImage: 'https://via.placeholder.com/150',
    urlKarya: 'https://example.com/kuis-sel',
  ),
];