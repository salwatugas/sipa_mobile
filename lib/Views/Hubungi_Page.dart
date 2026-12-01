import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'feature_page.dart';
import 'sipa_widgets.dart';

class _SocialChannel {
  final String handle;
  final IconData icon;

  const _SocialChannel({
    required this.handle,
    required this.icon,
  });
}

class ContactUsPage extends StatelessWidget {
  const ContactUsPage({super.key});

  static const String _phoneNumber = '+62 123 4567 8910';
  static const String _emailAddress = 'timsIPA@gmail.com';

  static const List<_SocialChannel> _socials = [
    _SocialChannel(
      handle: '@TimsIPA',
      icon: Icons.camera_alt_outlined,
    ),
    _SocialChannel(
      handle: '@TimsIPA',
      icon: Icons.music_note_outlined,
    ),
    _SocialChannel(
      handle: '@TimsIPA',
      icon: Icons.smart_display_outlined,
    ),
    _SocialChannel(
      handle: '@TimsIPA',
      icon: Icons.facebook_outlined,
    ),
  ];

  void _onNavTap(BuildContext context, int index) {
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
              Color(0xFFEFF9F5),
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
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
                  children: [
                    _buildIntroSection(),
                    const SizedBox(height: 16),
                    _buildCustomerSupportCard(),
                    const SizedBox(height: 16),
                    _buildSocialMediaCard(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SipaBottomNav(
        currentIndex: 0,
        onTap: (index) => _onNavTap(context, index),
      ),
    );
  }

  Widget _buildBackHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 20, 8),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(
              Icons.chevron_left_rounded,
              size: 28,
              color: Color(0xFF0A383E),
            ),
            tooltip: 'Kembali',
          ),
          const SizedBox(width: 4),
          Text(
            'Hubungi Kami',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF0A383E),
              letterSpacing: -0.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIntroSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tim Bantuan dan Masukan',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF0A383E),
            letterSpacing: -0.5,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Punya kendala teknis saat praktikum virtual atau ingin memberikan kritik serta saran untuk modul biologi? Hubungi tim pendukung kami melalui saluran resmi di bawah ini.',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF62817B),
            height: 1.63,
          ),
        ),
      ],
    );
  }

  Widget _buildCustomerSupportCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0x99D8EFE8), width: 1),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F174C3C),
            blurRadius: 24,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: const Color(0xFFE6F8F3),
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.support_agent_outlined,
                  size: 16,
                  color: Color(0xFF1F7A63),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Customer Support',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1F7A63),
                  letterSpacing: -0.4,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildContactTile(
            icon: Icons.phone_outlined,
            label: 'TELEPON & WHATSAPP',
            value: _phoneNumber,
          ),
          const SizedBox(height: 12),
          _buildContactTile(
            icon: Icons.email_outlined,
            label: 'EMAIL RESMI',
            value: _emailAddress,
          ),
        ],
      ),
    );
  }

  Widget _buildContactTile({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FCFA),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEAF5F1), width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0C000000),
                  blurRadius: 2,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Icon(
              icon,
              size: 18,
              color: const Color(0xFF1F7A63),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF62817B),
                    letterSpacing: 0.55,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF0A383E),
                    letterSpacing: 0.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialMediaCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0x99D8EFE8), width: 1),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F174C3C),
            blurRadius: 24,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: const Color(0xFFE6F8F3),
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.share_outlined,
                  size: 16,
                  color: Color(0xFF1F7A63),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Social Media',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1F7A63),
                  letterSpacing: -0.4,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...List.generate(
            _socials.length,
            (index) => Padding(
              padding: EdgeInsets.only(
                bottom: index == _socials.length - 1 ? 0 : 8,
              ),
              child: _buildSocialRow(_socials[index]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialRow(_SocialChannel channel) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: const Color(0xFFE6F8F3),
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: Icon(
              channel.icon,
              size: 16,
              color: const Color(0xFF1F7A63),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              channel.handle,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF0A383E),
              ),
            ),
          ),
        ],
      ),
    );
  }
}