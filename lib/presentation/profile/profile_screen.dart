import 'package:debt_manager_app/app/utils/app_colors.dart';
import 'package:debt_manager_app/presentation/analytics/analytics_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatelessWidget {
  static const String routeName = "/profile";

  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
          onPressed: () => context.pop()
        ),
        title: Text(
          "Profil",
          style: GoogleFonts.plusJakartaSans(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      backgroundColor: const Color(0xFFF0F2F5),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 20),
              // 1. Profil Header (Yorqin va zamonaviy)
              _buildModernHeader(),

              const SizedBox(height: 24),

              // 2. Bento Grid (Asosiy funksiyalar bloklarda)
              Row(
                children: [
                  _buildBentoBox(
                    "Statistika",
                    Icons.bar_chart_rounded,
                    Colors.blueAccent,
                    2,
                    onTap: () {
                      context.push(AnalyticsScreen.routeName);
                    },
                  ),
                  const SizedBox(width: 12),
                  _buildBentoBox(
                    "Xavfsizlik",
                    Icons.lock_person_rounded,
                    Colors.orangeAccent,
                    1,
                    onTap: () {},
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _buildBentoBox(
                    "Valyuta",
                    Icons.currency_exchange_rounded,
                    Colors.purpleAccent,
                    1,
                    onTap: () {},
                  ),
                  const SizedBox(width: 12),
                  _buildBentoBox(
                    "PDF Hisobot",
                    Icons.file_download_rounded,
                    Colors.redAccent,
                    2,
                    onTap: () {},
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // 3. Shaffof (Glass) sozlamalar listi
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _buildListTile(
                      Icons.notifications_active_outlined,
                      "Bildirishnomalar",
                      "Yoqilgan",
                    ),
                    _buildDivider(),
                    _buildListTile(
                      Icons.language_rounded,
                      "Ilova tili",
                      "O'zbekcha",
                    ),
                    _buildDivider(),
                    _buildListTile(
                      Icons.help_outline_rounded,
                      "Yordam markazi",
                      "",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Chiqish tugmasi (Neon effekt bilan)
              _buildNeonExitButton(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModernHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.black, Colors.grey[800]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryGreen,
            ),
            child: const CircleAvatar(
              radius: 35,
              backgroundImage: NetworkImage("https://i.pravatar.cc/150?u=asad"),
            ),
          ),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Asadbek",
                style: GoogleFonts.plusJakartaSans(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                "Premium foydalanuvchi",
                style: GoogleFonts.plusJakartaSans(
                  color: Colors.white70,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBentoBox(
    String title,
    IconData icon,
    Color color,
    int flex, {
    required VoidCallback onTap,
  }) {
    return Expanded(
      flex: flex,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 120,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: Colors.white),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: color, size: 28),
              Text(
                title,
                style: GoogleFonts.plusJakartaSans(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildListTile(IconData icon, String title, String trailing) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      leading: Icon(icon, color: Colors.black87),
      title: Text(
        title,
        style: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w600,
          fontSize: 15,
        ),
      ),
      trailing: Text(
        trailing,
        style: GoogleFonts.plusJakartaSans(
          color: Colors.grey,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildDivider() => Divider(
    height: 1,
    indent: 60,
    endIndent: 20,
    color: Colors.grey.withOpacity(0.1),
  );

  Widget _buildNeonExitButton() {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.errorRed.withOpacity(0.3)),
      ),
      child: Center(
        child: Text(
          "Ilovadan chiqish",
          style: GoogleFonts.plusJakartaSans(
            color: AppColors.errorRed,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
