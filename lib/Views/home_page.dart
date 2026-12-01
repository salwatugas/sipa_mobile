import 'dart:ui'; // Diperlukan untuk PointMode dan CustomPainter
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'feature_page.dart';
import 'PusatBantuan_Page.dart';
import 'Hubungi_Page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FCFA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. TOP HEADER (Logo sIPA + Tombol Bantuan & Chat)
              Container(
                height: 64,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                color: Colors.white,
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Image.asset(
                        'assets/LOGO SIPA 1.png',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: const Color(0xFF12615F),
                            child: const Icon(Icons.science,
                                color: Colors.white, size: 18),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'sIPA',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF12615F),
                      ),
                    ),
                    const Spacer(),
                    _buildHeaderCircleButton(
                      icon: Icons.help_outline_rounded,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HelpCenterPage(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 8),
                    _buildHeaderCircleButton(
                      icon: Icons.chat_bubble_outline_rounded,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ContactUsPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              // 2. HERO BANNER GRADIENT TOSKA + MASKOT DI KANAN
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(24, 24, 16, 28),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                    colors: [
                      Color(0xFF184E43), // Toska Tua
                      Color(0xFF2CB58A), // Toska Cerah
                    ],
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(32),
                    bottomRight: Radius.circular(32),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'EKSPLORASI • PRAKTIK • PAHAMI',
                            style: GoogleFonts.nunito(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFFB9F1DF),
                              letterSpacing: 0.8,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Selamat datang di sIPA',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 26,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Ruang Eksplorasi Pembelajaran IPA SMA',
                            style: GoogleFonts.nunito(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFFB9F1DF),
                              height: 1.25,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Temukan cara seru memahami sains melalui simulasi, materi, video, dan quiz. Belajar mandiri, kapan saja, sesuai rasa ingin tahumu.',
                            style: GoogleFonts.nunito(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xFFE1F5EE),
                              height: 1.55,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: 108,
                      height: 112,
                      child: Image.asset(
                        'assets/maskot_1.png',
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(
                            child: Icon(
                              Icons.error_outline,
                              color: Colors.yellow,
                              size: 28,
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),

              // 3. SEKSI KONTEN TERSEDIA
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Konten Tersedia',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF184E43),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Jelajahi konten IPA untuk pengalaman belajar yang lebih interaktif.',
                      style: GoogleFonts.nunito(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF69827B),
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // GRID CARD FITUR
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.82,
                      children: [
                        _buildFeatureCard(
                          context,
                          title: 'Simulasi Lab',
                          desc:
                              'Lakukan eksperimen virtual dan temukan jawabannya sendiri.',
                          btnText: 'Buka Lab',
                          vectorType: VectorType.lab,
                          featureType: 'Simulasi Lab',
                        ),
                        _buildFeatureCard(
                          context,
                          title: 'Materi',
                          desc:
                              'Pahami konsep IPA lewat penjelasan yang mudah dipelajari.',
                          btnText: 'Buka Materi',
                          vectorType: VectorType.materi,
                          featureType: 'Materi',
                        ),
                        _buildFeatureCard(
                          context,
                          title: 'Quiz',
                          desc:
                              'Uji pemahamanmu dengan latihan soal pilihan ganda.',
                          btnText: 'Buka Quiz',
                          vectorType: VectorType.quiz,
                          featureType: 'Kuis',
                        ),
                        _buildFeatureCard(
                          context,
                          title: 'Video',
                          desc:
                              'Tonton penjelasan konsep IPA dengan visual yang menarik.',
                          btnText: 'Buka Video',
                          vectorType: VectorType.video,
                          featureType: 'Video Pembelajaran',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      // 4. BOTTOM NAVIGATION BAR
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Color(0x0C174D43),
              blurRadius: 16,
              offset: Offset(0, -4),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: 0,
          onTap: (index) async {
            if (index == 0) {
              setState(() {
                _currentIndex = 0;
              });
              return;
            }

            const featureByIndex = {
              1: 'Simulasi Lab',
              2: 'Materi',
              3: 'Video Pembelajaran',
              4: 'Kuis',
            };

            final targetFeature = featureByIndex[index];
            if (targetFeature == null) return;

            setState(() {
              _currentIndex = index;
            });

            await _navigateToFeature(context, targetFeature);

            if (mounted) {
              setState(() {
                _currentIndex = 0;
              });
            }
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF184E43),
          unselectedItemColor: const Color(0xFF8CA59E),
          selectedLabelStyle:
              GoogleFonts.nunito(fontSize: 11, fontWeight: FontWeight.w700),
          unselectedLabelStyle:
              GoogleFonts.nunito(fontSize: 11, fontWeight: FontWeight.w500),
          items: [
            BottomNavigationBarItem(
              icon: _buildNavVector(VectorType.home, false),
              activeIcon: _buildNavVector(VectorType.home, true),
              label: 'Beranda',
            ),
            BottomNavigationBarItem(
              icon: _buildNavVector(VectorType.lab, false),
              activeIcon: _buildNavVector(VectorType.lab, true),
              label: 'Simulasi Lab',
            ),
            BottomNavigationBarItem(
              icon: _buildNavVector(VectorType.materi, false),
              activeIcon: _buildNavVector(VectorType.materi, true),
              label: 'Materi',
            ),
            BottomNavigationBarItem(
              icon: _buildNavVector(VectorType.video, false),
              activeIcon: _buildNavVector(VectorType.video, true),
              label: 'Video',
            ),
            BottomNavigationBarItem(
              icon: _buildNavVector(VectorType.quiz, false),
              activeIcon: _buildNavVector(VectorType.quiz, true),
              label: 'Quiz',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCircleButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        width: 36,
        height: 36,
        decoration: const BoxDecoration(
          color: Color(0xFFEBF5F3),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: const Color(0xFF184E43), size: 20),
      ),
    );
  }

  Widget _buildFeatureCard(
    BuildContext context, {
    required String title,
    required String desc,
    required String btnText,
    required VectorType vectorType,
    required String featureType,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFDCEBE5), width: 1),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0C174D43),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFE7FAF3),
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: CustomPaint(
                  size: const Size(20, 20),
                  painter: VectorIconPainter(
                      type: vectorType, color: const Color(0xFF184E43)),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF184E43),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                desc,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.nunito(
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF69827B),
                  height: 1.4,
                ),
              ),
            ],
          ),
          InkWell(
            onTap: () => _navigateToFeature(context, featureType),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  btnText,
                  style: GoogleFonts.nunito(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF184E43),
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_rounded,
                  size: 16,
                  color: Color(0xFF184E43),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavVector(VectorType type, bool isActive) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: CustomPaint(
        size: const Size(20, 20),
        painter: VectorIconPainter(
          type: type,
          color: isActive ? const Color(0xFF184E43) : const Color(0xFF8CA59E),
        ),
      ),
    );
  }

  Future<void> _navigateToFeature(
      BuildContext context, String featureType) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FeaturePage(featureType: featureType),
      ),
    );
  }
}

// ENUM TIPE VECTOR IKON FIGMA
enum VectorType { home, lab, materi, video, quiz }

// PAINTER VECTOR PRESISI GARIS FIGMA (STROKE 1.6PX)
class VectorIconPainter extends CustomPainter {
  final VectorType type;
  final Color color;

  VectorIconPainter({required this.type, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;

    switch (type) {
      case VectorType.home:
        final path = Path()
          ..moveTo(w * 0.15, h * 0.45)
          ..lineTo(w * 0.5, h * 0.15)
          ..lineTo(w * 0.85, h * 0.45)
          ..lineTo(w * 0.85, h * 0.85)
          ..lineTo(w * 0.15, h * 0.85)
          ..close();
        final door = Path()
          ..moveTo(w * 0.4, h * 0.85)
          ..lineTo(w * 0.4, h * 0.55)
          ..lineTo(w * 0.6, h * 0.55)
          ..lineTo(w * 0.6, h * 0.85);
        canvas.drawPath(path, paint);
        canvas.drawPath(door, paint);
        break;

      case VectorType.lab:
        final path = Path()
          ..moveTo(w * 0.38, h * 0.15)
          ..lineTo(w * 0.62, h * 0.15)
          ..moveTo(w * 0.5, h * 0.15)
          ..lineTo(w * 0.5, h * 0.4)
          ..lineTo(w * 0.2, h * 0.85)
          ..quadraticBezierTo(w * 0.18, h * 0.9, w * 0.25, h * 0.9)
          ..lineTo(w * 0.75, h * 0.9)
          ..quadraticBezierTo(w * 0.82, h * 0.9, w * 0.8, h * 0.85)
          ..lineTo(w * 0.5, h * 0.4);
        canvas.drawPath(path, paint);
        break;

      case VectorType.materi:
        final leftPage = Path()
          ..moveTo(w * 0.5, h * 0.3)
          ..cubicTo(w * 0.4, h * 0.22, w * 0.2, h * 0.22, w * 0.1, h * 0.28)
          ..lineTo(w * 0.1, h * 0.8)
          ..cubicTo(w * 0.2, h * 0.74, w * 0.4, h * 0.74, w * 0.5, h * 0.82);
        final rightPage = Path()
          ..moveTo(w * 0.5, h * 0.3)
          ..cubicTo(w * 0.6, h * 0.22, w * 0.8, h * 0.22, w * 0.9, h * 0.28)
          ..lineTo(w * 0.9, h * 0.8)
          ..cubicTo(w * 0.8, h * 0.74, w * 0.6, h * 0.74, w * 0.5, h * 0.82);
        canvas.drawPath(leftPage, paint);
        canvas.drawPath(rightPage, paint);
        canvas.drawLine(Offset(w * 0.5, h * 0.3), Offset(w * 0.5, h * 0.82), paint);
        break;

      case VectorType.video:
        canvas.drawCircle(Offset(w * 0.5, h * 0.5), w * 0.4, paint);
        final play = Path()
          ..moveTo(w * 0.42, h * 0.35)
          ..lineTo(w * 0.68, h * 0.5)
          ..lineTo(w * 0.42, h * 0.65)
          ..close();
        canvas.drawPath(play, paint);
        break;

      case VectorType.quiz:
        final board = RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.2, h * 0.22, w * 0.6, h * 0.68),
          const Radius.circular(3),
        );
        canvas.drawRRect(board, paint);
        canvas.drawLine(Offset(w * 0.38, h * 0.22), Offset(w * 0.38, h * 0.16), paint);
        canvas.drawLine(Offset(w * 0.38, h * 0.16), Offset(w * 0.62, h * 0.16), paint);
        canvas.drawLine(Offset(w * 0.62, h * 0.16), Offset(w * 0.62, h * 0.22), paint);
        paint.strokeWidth = 2.0;
        canvas.drawPoints(
          PointMode.points,
          [Offset(w * 0.35, h * 0.4), Offset(w * 0.35, h * 0.55), Offset(w * 0.35, h * 0.7)],
          paint,
        );
        paint.strokeWidth = 1.4;
        canvas.drawLine(Offset(w * 0.48, h * 0.4), Offset(w * 0.7, h * 0.4), paint);
        canvas.drawLine(Offset(w * 0.48, h * 0.55), Offset(w * 0.7, h * 0.55), paint);
        canvas.drawLine(Offset(w * 0.48, h * 0.7), Offset(w * 0.7, h * 0.7), paint);
        break;
    }
  }

  @override
  bool shouldRepaint(covariant VectorIconPainter oldDelegate) => false;
}