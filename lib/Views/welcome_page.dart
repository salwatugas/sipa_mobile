import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_page.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Mengambil ukuran layar dinamis HP
          final double screenWidth = constraints.maxWidth;
          final double screenHeight = constraints.maxHeight;

          // Skala rasio berdasarkan lebar acuan Figma (412px) & tinggi (917px)
          final double scaleW = screenWidth / 412;
          final double scaleH = screenHeight / 917;

          return Container(
            width: screenWidth,
            height: screenHeight,
            clipBehavior: Clip.antiAlias,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment(0.50, 0.00),
                end: Alignment(0.50, 1.00),
                colors: [
                  Color(0xFF02535C), // Warna atas Figma
                  Color(0xFF2EAF7D), // Warna bawah Figma
                ],
              ),
            ),
            child: Stack(
              children: [
                // 1. Gambar Logo (Top: 189px, Left: 136px, Size: 139x139)
                Positioned(
                  left: (screenWidth - (139 * scaleW)) / 2, // Otomatis Rata Tengah Sempurna
                  top: 189 * scaleH,
                  child: Container(
                    width: 139 * scaleW,
                    height: 139 * scaleH,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20), // Rounded halus
                      image: DecorationImage(
                        image: const AssetImage('assets/LOGO SIPA 1.png'),
                        fit: BoxFit.cover,
                        onError: (exception, stackTrace) {},
                      ),
                    ),
                    // Jika gambar gagal/belum di-load, tampilkan kotak fallback
                    child: Image.asset(
                      'assets/LOGO SIPA 1.png',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.white10,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(
                            Icons.science,
                            size: 70,
                            color: Color(0xFFB6EAC6),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                // 2. Judul "sIPA" (Top: 414px, FontSize: 40px, Merriweather Sans)
                Positioned(
                  left: 0,
                  right: 0,
                  top: 414 * scaleH,
                  child: SizedBox(
                    width: screenWidth,
                    height: 117 * scaleH,
                    child: Text(
                      'sIPA',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.merriweatherSans(
                        color: const Color(0xFFB6EAC6),
                        fontSize: 40 * scaleW,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),

                // 3. Slogan "Eksplorasi - Praktik - Pahami" (Top: 531px, FontSize: 15px, Quicksand)
                Positioned(
                  left: 0,
                  right: 0,
                  top: 531 * scaleH,
                  child: SizedBox(
                    width: screenWidth,
                    height: 24 * scaleH,
                    child: Text(
                      'Eksplorasi - Praktik - Pahami',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.quicksand(
                        color: Colors.white,
                        fontSize: 15 * scaleW,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),

                // 4. Tombol "Mulai" (Top: 784px, Size: 278x40, Color: #E8F7F3, Text: #1A4A3F)
                Positioned(
                  left: (screenWidth - (278 * scaleW)) / 2, // Rata Tengah Sempurna
                  top: 784 * scaleH,
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HomePage(),
                          ),
                        );
                      },
                      child: Container(
                        width: 278 * scaleW,
                        height: 40 * scaleH,
                        decoration: ShapeDecoration(
                          color: const Color(0xFFE8F7F3),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'Mulai',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.quicksand(
                            color: const Color(0xFF1A4A3F),
                            fontSize: 16 * scaleW,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}