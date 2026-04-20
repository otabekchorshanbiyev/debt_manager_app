
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:debt_manager_app/app/utils/app_colors.dart';

class AuthProfileScreen extends StatefulWidget {
  static const String routeName = '/auth-profile';
  const AuthProfileScreen({super.key});

  @override
  State<AuthProfileScreen> createState() => _AuthProfileScreenState();
}

class _AuthProfileScreenState extends State<AuthProfileScreen> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // Sarlavha
              Text(
                "Profilni\nyaratish",
                style: GoogleFonts.inter(
                  fontSize: 40,
                  fontWeight: FontWeight.w900,
                  color: Colors.black,
                  height: 1.1,
                  letterSpacing: -2.0,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                "Qarz va bergilaringizni hisobga olish uchun ismingizni kiriting.",
                style: GoogleFonts.inter(
                  fontSize: 16,
                  color: Colors.grey.shade500,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 48),

              // Ism Input
              _buildTahoeInput(
                label: "ISM",
                hint: "Ismingizni kiriting",
                controller: _firstNameController,
              ),

              const SizedBox(height: 24),

              // Familiya Input
              _buildTahoeInput(
                label: "FAMILIYA",
                hint: "Familiyangizni kiriting",
                controller: _lastNameController,
              ),

              const Spacer(),

              // Tayyor Tugmasi
              SizedBox(
                width: double.infinity,
                height: 64,
                child: ElevatedButton(
                  onPressed: () {
                    // Asosiy Home ekranga o'tish
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    "Tayyor",
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Tahoe uslubidagi Custom Input Builder
  Widget _buildTahoeInput({
    required String label,
    required String hint,
    required TextEditingController controller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w800,
            color: Colors.black,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F7), // Apple Off-white
            borderRadius: BorderRadius.circular(16),

          ),
          child: TextField(
            controller: controller,
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: Colors.grey.shade400, fontWeight: FontWeight.w500),
              border: InputBorder.none,
            ),
          ),
        ),
      ],
    );
  }
}