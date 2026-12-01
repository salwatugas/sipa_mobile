import 'dart:ui'; // PointMode
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'PusatBantuan_Page.dart';
import 'Hubungi_Page.dart';

// ---------- Warna ----------
const kDark = Color(0xFF184E43);
const kGreen = Color(0xFF2CB58A);
const kMuted = Color(0xFF69827B);
const kBorder = Color(0xFFDCEBE5);
const kBg = Color(0xFFF8FCFA);
const kNavInactive = Color(0xFF8CA59E);

// ---------- Tipe ikon vector Figma ----------
enum VectorType { home, lab, materi, video, quiz }

// ---------- Painter ikon (sama persis dengan HomePage) ----------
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
        canvas.drawLine(
            Offset(w * 0.5, h * 0.3), Offset(w * 0.5, h * 0.82), paint);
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
        canvas.drawLine(
            Offset(w * 0.38, h * 0.22), Offset(w * 0.38, h * 0.16), paint);
        canvas.drawLine(
            Offset(w * 0.38, h * 0.16), Offset(w * 0.62, h * 0.16), paint);
        canvas.drawLine(
            Offset(w * 0.62, h * 0.16), Offset(w * 0.62, h * 0.22), paint);
        paint.strokeWidth = 2.0;
        canvas.drawPoints(
          PointMode.points,
          [
            Offset(w * 0.35, h * 0.4),
            Offset(w * 0.35, h * 0.55),
            Offset(w * 0.35, h * 0.7)
          ],
          paint,
        );
        paint.strokeWidth = 1.4;
        canvas.drawLine(
            Offset(w * 0.48, h * 0.4), Offset(w * 0.7, h * 0.4), paint);
        canvas.drawLine(
            Offset(w * 0.48, h * 0.55), Offset(w * 0.7, h * 0.55), paint);
        canvas.drawLine(
            Offset(w * 0.48, h * 0.7), Offset(w * 0.7, h * 0.7), paint);
        break;
    }
  }

  @override
  bool shouldRepaint(covariant VectorIconPainter old) =>
      old.type != type || old.color != color;
}

// ---------- Ikon siap pakai ----------
class VectorIcon extends StatelessWidget {
  final VectorType type;
  final Color color;
  final double size;

  const VectorIcon({
    super.key,
    required this.type,
    required this.color,
    this.size = 20,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: VectorIconPainter(type: type, color: color),
    );
  }
}

// ---------- Top bar: logo sIPA + tombol bantuan & chat ----------
class SipaTopBar extends StatelessWidget {
  const SipaTopBar({super.key});

  Widget _circleButton({
    required IconData icon,
    required VoidCallback onTap,
  }) =>
      InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Container(
          width: 36,
          height: 36,
          decoration: const BoxDecoration(
            color: Color(0xFFEBF5F3),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: kDark, size: 20),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      color: Colors.white,
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(
              'assets/LOGO SIPA 1.png',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                color: const Color(0xFF12615F),
                child: const Icon(Icons.science, color: Colors.white, size: 18),
              ),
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
          _circleButton(
            icon: Icons.help_outline_rounded,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HelpCenterPage()),
              );
            },
          ),
          const SizedBox(width: 8),
          _circleButton(
            icon: Icons.chat_bubble_outline_rounded,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ContactUsPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}

// ---------- Bottom nav: Beranda, Simulasi Lab, Materi, Video, Quiz ----------
class SipaBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const SipaBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const _types = [
    VectorType.home,
    VectorType.lab,
    VectorType.materi,
    VectorType.video,
    VectorType.quiz,
  ];
  static const _labels = ['Beranda', 'Simulasi Lab', 'Materi', 'Video', 'Quiz'];

  Widget _icon(VectorType t, bool active) => Padding(
        padding: const EdgeInsets.only(bottom: 4.0),
        child: VectorIcon(type: t, color: active ? kDark : kNavInactive),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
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
        currentIndex: currentIndex,
        onTap: onTap,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: kDark,
        unselectedItemColor: kNavInactive,
        selectedLabelStyle:
            GoogleFonts.nunito(fontSize: 11, fontWeight: FontWeight.w700),
        unselectedLabelStyle:
            GoogleFonts.nunito(fontSize: 11, fontWeight: FontWeight.w500),
        items: List.generate(
          _types.length,
          (i) => BottomNavigationBarItem(
            icon: _icon(_types[i], false),
            activeIcon: _icon(_types[i], true),
            label: _labels[i],
          ),
        ),
      ),
    );
  }
}