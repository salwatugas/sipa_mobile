import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'feature_page.dart';
import 'sipa_widgets.dart';

class _FaqItem {
  final String question;
  final String answer;
  final IconData icon;

  const _FaqItem({
    required this.question,
    required this.answer,
    required this.icon,
  });
}

class HelpCenterPage extends StatefulWidget {
  const HelpCenterPage({super.key});

  @override
  State<HelpCenterPage> createState() => _HelpCenterPageState();
}

class _HelpCenterPageState extends State<HelpCenterPage> {
  final List<_FaqItem> _faqs = const [
    _FaqItem(
      question: 'Apa itu sIPA ?',
      answer:
          'sIPA adalah ruang belajar IPA untuk siswa SMA. Jelajahi materi dan aktivitas belajar untuk memahami konsep sains.',
      icon: Icons.bolt_outlined,
    ),
    _FaqItem(
      question: 'Apa Saja Konten di sIPA ?',
      answer:
          'Di sIPA, kamu dapat menjelajahi Simulasi Lab, Materi, Video, dan Quiz untuk membantu memahami pelajaran IPA.',
      icon: Icons.description_outlined,
    ),
    _FaqItem(
      question: 'Bagaimana memulai belajar ?',
      answer:
          'Pilih konten melalui menu di bawah, lalu buka topik yang ingin kamu pelajari. Mulailah dari materi, kemudian coba aktivitas belajar lainnya.',
      icon: Icons.play_circle_outline,
    ),
  ];

  // Menyimpan status terbuka/tertutup tiap item FAQ
  final Set<int> _expandedIndices = {};

  void _toggleFaq(int index) {
    setState(() {
      if (_expandedIndices.contains(index)) {
        _expandedIndices.remove(index);
      } else {
        _expandedIndices.add(index);
      }
    });
  }

  void _onNavTap(int index) {
    if (index == 0) {
      Navigator.of(context).popUntil((route) => route.isFirst);
      return;
    }

    const navFeatureTypes = [
      null,
      'Simulasi Lab',
      'Materi',
      'Video Pembelajaran',
      'Kuis',
    ];

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => FeaturePage(featureType: navFeatureTypes[index]!),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF0FAF5),
              Color(0xFFF5FBF8),
              Color(0xFFEDF7F2),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildBackHeader(context),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                  children: [
                    _buildFaqSectionHeader(),
                    const SizedBox(height: 14),
                    ...List.generate(
                      _faqs.length,
                      (index) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _buildFaqCard(index, _faqs[index]),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SipaBottomNav(
        currentIndex: 0,
        onTap: _onNavTap,
      ),
    );
  }

  Widget _buildBackHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 20, 12),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(
              Icons.chevron_left_rounded,
              size: 28,
              color: Color(0xFF0B3B3C),
            ),
            tooltip: 'Kembali',
          ),
          const SizedBox(width: 4),
          Text(
            'Bantuan',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF0B3B3C),
              letterSpacing: -0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFaqSectionHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Flexible(
          child: Text(
            'FAQ (Pertanyaan Umum)',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF0B3B3C),
              letterSpacing: -0.4,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
          decoration: BoxDecoration(
            color: const Color(0xCCD1FAE5),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            '${_faqs.length} Topik',
            style: GoogleFonts.nunito(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF2EAF7D),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFaqCard(int index, _FaqItem item) {
    final isExpanded = _expandedIndices.contains(index);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isExpanded ? const Color(0xFF2CB58A) : const Color(0xFFD2EDE1),
          width: 1,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0C000000),
            blurRadius: 4,
            offset: Offset(0, 1),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () => _toggleFaq(index),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F7F0),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      item.icon,
                      size: 18,
                      color: const Color(0xFF2EAF7D),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      item.question,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF0B3B3C),
                        height: 1.4,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  AnimatedRotation(
                    turns: isExpanded ? 0.5 : 0.0,
                    duration: const Duration(milliseconds: 200),
                    child: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 20,
                      color: Color(0xFF69827B),
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(
                    height: 16,
                    thickness: 1,
                    color: Color(0xFFE7F4EE),
                  ),
                  Text(
                    item.answer,
                    style: GoogleFonts.nunito(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF4A665F),
                      height: 1.55,
                    ),
                  ),
                ],
              ),
            ),
            crossFadeState: isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 200),
          ),
        ],
      ),
    );
  }
}