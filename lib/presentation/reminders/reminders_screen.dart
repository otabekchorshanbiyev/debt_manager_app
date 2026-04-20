import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:debt_manager_app/app/utils/app_colors.dart';

class RemindersScreen extends StatelessWidget {
  static const String routeName ="/reminder";
  const RemindersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text("Eslatmalar",
            style: GoogleFonts.inter(color: Colors.black, fontWeight: FontWeight.w800)),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Gorizontal Kalendar (Tahoe Style)
          _buildHorizontalCalendar(),

          const SizedBox(height: 24),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text("BUGUNGI TO'LOVLAR",
                style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.textGrey, letterSpacing: 1.2)),
          ),

          const SizedBox(height: 16),

          // 2. To'lovlar ro'yxati
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _buildReminderCard("Ali Valiyev", "2,500,000 UZS", "14:00", true),
                _buildReminderCard("Olim Toshov", "500,000 UZS", "18:30", false),

                const SizedBox(height: 24),
                Text("MUDDATI O'TGANLAR",
                    style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.errorRed, letterSpacing: 1.2)),
                const SizedBox(height: 16),

                _buildReminderCard("Sardor", "1,200,000 UZS", "3 kun oldin", true, isOverdue: true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHorizontalCalendar() {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 7,
        itemBuilder: (context, index) {
          bool isSelected = index == 0; // Test uchun bugun tanlangan
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 60,
            margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? Colors.black : const Color(0xFFF5F5F7),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Du", style: GoogleFonts.inter(color: isSelected ? Colors.white70 : AppColors.textGrey, fontSize: 12)),
                const SizedBox(height: 4),
                Text("${19 + index}", style: GoogleFonts.inter(color: isSelected ? Colors.white : Colors.black, fontWeight: FontWeight.w800, fontSize: 18)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildReminderCard(String name, String amount, String time, bool isIncoming, {bool isOverdue = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isOverdue ? const Color(0xFFFFF2F0) : const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: isOverdue ? AppColors.errorRed.withOpacity(0.1) : Colors.transparent),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: isOverdue ? AppColors.errorRed : (isIncoming ? AppColors.primaryGreen : Colors.black),
            child: Icon(isIncoming ? Icons.call_received : Icons.call_made, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 16)),
                Text(time, style: GoogleFonts.inter(fontSize: 13, color: AppColors.textGrey)),
              ],
            ),
          ),
          Text(amount, style: GoogleFonts.inter(fontWeight: FontWeight.w800, color: isOverdue ? AppColors.errorRed : Colors.black)),
        ],
      ),
    );
  }
}