import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/content_model.dart';
import 'sipa_widgets.dart';

// ---------- Info per jenis fitur ----------
// Key = featureType yang dikirim dari HomePage (sama dengan contentType di data).
// Mau tambah halaman baru? Cukup tambah satu entri di sini.
class _FeatureInfo {
  final int navIndex; // posisi di bottom nav
  final VectorType icon;
  final String title;
  final String subtitle;
  final String searchHint;
  final String openLabel;
  const _FeatureInfo({
    required this.navIndex,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.searchHint,
    required this.openLabel,
  });
}

const Map<String, _FeatureInfo> _featureInfo = {
  'Simulasi Lab': _FeatureInfo(
    navIndex: 1,
    icon: VectorType.lab,
    title: 'Simulasi Lab',
    subtitle:
        'Jelajahi konsep IPA lewat praktikum virtual. Pilih simulasi, lakukan eksperimen, dan temukan jawabannya sendiri.',
    searchHint: 'Cari simulasi lab...',
    openLabel: 'Buka Lab',
  ),
  'Materi': _FeatureInfo(
    navIndex: 2,
    icon: VectorType.materi,
    title: 'Materi',
    subtitle:
        'Pahami konsep IPA lewat penjelasan yang mudah dipelajari, kapan saja kamu mau.',
    searchHint: 'Cari materi...',
    openLabel: 'Buka Materi',
  ),
  'Video Pembelajaran': _FeatureInfo(
    navIndex: 3,
    icon: VectorType.video,
    title: 'Video',
    subtitle:
        'Tonton penjelasan konsep IPA dengan visual yang menarik untuk memperdalam pemahamanmu.',
    searchHint: 'Cari video...',
    openLabel: 'Buka Video',
  ),
  'Kuis': _FeatureInfo(
    navIndex: 4,
    icon: VectorType.quiz,
    title: 'Quiz',
    subtitle:
        'Uji pemahamanmu dengan latihan soal pilihan ganda dan lihat sejauh mana kamu menguasai konsepnya.',
    searchHint: 'Cari quiz...',
    openLabel: 'Buka Quiz',
  ),
};

// featureType untuk tiap tab bottom nav (index 0 = Beranda)
const List<String?> _navFeatureTypes = [
  null,
  'Simulasi Lab',
  'Materi',
  'Video Pembelajaran',
  'Kuis',
];

class FeaturePage extends StatefulWidget {
  final String featureType;

  const FeaturePage({super.key, required this.featureType});

  @override
  State<FeaturePage> createState() => _FeaturePageState();
}

class _FeaturePageState extends State<FeaturePage> {
  static const subjects = ['Semua', 'Biologi', 'Fisika', 'Kimia'];

  String selectedSubject = 'Semua';
  String sortBy = 'Terbaru';
  String query = '';

  _FeatureInfo get info =>
      _featureInfo[widget.featureType] ??
      _FeatureInfo(
        navIndex: 0,
        icon: VectorType.home,
        title: widget.featureType,
        subtitle: 'Jelajahi konten ${widget.featureType} untuk belajar IPA.',
        searchHint: 'Cari ${widget.featureType}...',
        openLabel: 'Buka Konten',
      );

  IconData _subjectIcon(String s) {
    switch (s) {
      case 'Biologi':
        return Icons.eco_outlined;
      case 'Fisika':
        return Icons.bolt_outlined;
      case 'Kimia':
        return Icons.science_outlined;
      default:
        return Icons.apps;
    }
  }

  void _onNavTap(int index) {
    if (index == info.navIndex) return;
    if (index == 0) {
      Navigator.of(context).popUntil((route) => route.isFirst);
      return;
    }
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => FeaturePage(featureType: _navFeatureTypes[index]!),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final byType =
        dummyContents.where((i) => i.contentType == widget.featureType).toList();

    int countOf(String s) => s == 'Semua'
        ? byType.length
        : byType.where((i) => i.subject == s).length;

    final filteredList = byType.where((item) {
      final matchSubject =
          selectedSubject == 'Semua' || item.subject == selectedSubject;
      final matchQuery = item.title.toLowerCase().contains(query.toLowerCase());
      return matchSubject && matchQuery;
    }).toList();

    // "Terlama" = urutan data asli, "Terbaru" = dibalik
    // (data paling akhir dianggap paling baru)
    if (sortBy == 'Terbaru') {
      final reversed = filteredList.reversed.toList();
      filteredList
        ..clear()
        ..addAll(reversed);
    }

    return Scaffold(
      backgroundColor: kBg,
      body: SafeArea(
        child: Column(
          children: [
            const SipaTopBar(),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildHeader(),
                  _buildSearchAndFilter(countOf),
                  _buildListSection(filteredList),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SipaBottomNav(
        currentIndex: info.navIndex,
        onTap: _onNavTap,
      ),
    );
  }

  // ---------- Header gradient + maskot ----------
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 24, 16, 28),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
          colors: [Color(0xFF184E43), Color(0xFF2CB58A)],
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
                VectorIcon(type: info.icon, color: Colors.white, size: 28),
                const SizedBox(height: 12),
                Text(
                  info.title,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  info.subtitle,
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
            width: 96,
            height: 100,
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
    );
  }

  // ---------- Search + filter chip ----------
  Widget _buildSearchAndFilter(int Function(String) countOf) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 24),
      child: Column(
        children: [
          Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: kBorder),
            ),
            child: Row(
              children: [
                const Icon(Icons.search, size: 18, color: kMuted),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    onChanged: (v) => setState(() => query = v),
                    style: GoogleFonts.nunito(fontSize: 13, color: kDark),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      isDense: true,
                      hintText: info.searchHint,
                      hintStyle:
                          GoogleFonts.nunito(fontSize: 13, color: kMuted),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: subjects.map((s) {
              final selected = selectedSubject == s;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: s == subjects.last ? 0 : 6),
                  child: GestureDetector(
                    onTap: () => setState(() => selectedSubject = s),
                    child: Container(
                      height: 36,
                      decoration: BoxDecoration(
                        color: selected ? kGreen : Colors.white,
                        borderRadius: BorderRadius.circular(100),
                        border: selected ? null : Border.all(color: kBorder),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(_subjectIcon(s),
                              size: 12, color: selected ? Colors.white : kDark),
                          const SizedBox(width: 5),
                          Text(
                            '$s ${countOf(s)}',
                            style: GoogleFonts.nunito(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: selected ? Colors.white : kDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // ---------- Judul list + sort + cards ----------
  Widget _buildListSection(List<dynamic> items) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  'Semua ${info.title}',
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: kDark,
                  ),
                ),
              ),
              _buildSortButton(),
            ],
          ),
          const SizedBox(height: 18),
          if (items.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Center(
                child: Text(
                  'Konten belum tersedia.',
                  style: GoogleFonts.nunito(fontSize: 16, color: Colors.grey),
                ),
              ),
            )
          else
            ...items.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 18),
                  child: _buildCard(item),
                )),
        ],
      ),
    );
  }

  Widget _buildSortButton() {
    return PopupMenuButton<String>(
      onSelected: (v) => setState(() => sortBy = v),
      color: Colors.white,
      elevation: 6,
      shadowColor: const Color(0x30174D43),
      surfaceTintColor: Colors.transparent,
      offset: const Offset(0, 40),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: kBorder, width: 1.5),
      ),
      itemBuilder: (_) => ['Terbaru', 'Terlama'].map((option) {
        final selected = sortBy == option;
        return PopupMenuItem<String>(
          value: option,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: BoxDecoration(
              color: selected ? const Color(0xFFEAF5F2) : Colors.transparent,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              option,
              style: GoogleFonts.nunito(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: kDark,
              ),
            ),
          ),
        );
      }).toList(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: kBorder),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(sortBy,
                style: GoogleFonts.nunito(color: kDark, fontSize: 11)),
            const SizedBox(width: 8),
            const Icon(Icons.keyboard_arrow_down, size: 13, color: kDark),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(dynamic item) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: kBorder),
        boxShadow: const [
          BoxShadow(
            color: Color(0x10174D43),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height: 175,
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFE7FAF3), Color(0xFFBDE8D8)],
                  ),
                ),
                alignment: Alignment.center,
                child: VectorIcon(
                    type: info.icon, color: kGreen.withAlpha(150), size: 64),
              ),
              Positioned(
                left: 16,
                top: 16,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    item.subject,
                    style: GoogleFonts.nunito(
                      color: const Color(0xFF1C4E43),
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SMA · ${item.grade}',
                  style: GoogleFonts.nunito(color: kMuted, fontSize: 11),
                ),
                const SizedBox(height: 14),
                Text(
                  item.title,
                  style: GoogleFonts.plusJakartaSans(
                    color: kDark,
                    fontSize: 23,
                    fontWeight: FontWeight.w700,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  item.description,
                  style: GoogleFonts.nunito(
                      color: kMuted, fontSize: 13, height: 1.6),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kDark,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                              'Membuka Tautan Eksternal: ${item.urlKarya}'),
                        ),
                      );
                    },
                    child: Text(
                      info.openLabel,
                      style: GoogleFonts.nunito(
                          fontSize: 14, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}