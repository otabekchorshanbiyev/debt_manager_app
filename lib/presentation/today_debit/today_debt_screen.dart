import 'package:debt_manager_app/app/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TodayDebtScreen extends StatefulWidget {
  static const String routeName = '/today-debt';

  const TodayDebtScreen({super.key});

  @override
  State<TodayDebtScreen> createState() => _TodayDebtScreenState();
}

class _TodayDebtScreenState extends State<TodayDebtScreen> {
  bool showToday = true; // Toggle: Bugun / Barchasi

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(
          "Qarzlar",
          style: GoogleFonts.inter(fontWeight: FontWeight.w700),
        ),
        backgroundColor: AppColors.bgWhite,
        elevation: 0,
        actions: [
          IconButton(icon: Icon(Icons.filter_alt_rounded), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // 🔹 Bugungi summary cards
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: _buildSummaryCard(
                    title: "Bugun berishi kerak",
                    amount: "+500,000 UZS",
                    count: 2,
                    gradientColors: [Color(0xFFB8F2E6), Color(0xFF5AC8FA)],
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: _buildSummaryCard(
                    title: "Bugun olishi kerak",
                    amount: "+300,000 UZS",
                    count: 1,
                    gradientColors: [Color(0xFFFFD6A5), Color(0xFFFFAB91)],
                  ),
                ),
              ],
            ),
          ),

          // 🔹 Toggle Bugun / Barchasi
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
            child: Row(
              children: [
                _buildToggleButton("Bugun", true),
                SizedBox(width: 12),
                _buildToggleButton("Barchasi", false),
              ],
            ),
          ),

          // 🔹 Debt List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: 5,
              itemBuilder: (context, index) {
                return _buildDebtItem(
                  name: "Ali Valiyev",
                  date: showToday ? "Bugun" : "3 kun oldin",
                  amount: showToday ? "200,000" : "500,000",
                  isReceived: false,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Summary Card
  Widget _buildSummaryCard({
    required String title,
    required String amount,
    required int count,
    required List<Color> gradientColors,
  }) {
    return GestureDetector(
      onTap: () {
        // Card ustiga bosilsa – barcha qarzlarni ko‘rsatish sahifasi
      },
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 15,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 12,
                color: Colors.grey[800],
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 8),
            Text(
              amount,
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 4),
            Text(
              "$count odam",
              style: GoogleFonts.inter(fontSize: 12, color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Toggle Button
  Widget _buildToggleButton(String label, bool activeButton) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            showToday = label == "Bugun";
          });
        },
        child: AnimatedContainer(
          duration: Duration(milliseconds: 300),
          height: 48,
          decoration: BoxDecoration(
            color: showToday == activeButton
                ? AppColors.primaryGreen
                : Colors.grey[200],
            borderRadius: BorderRadius.circular(18),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: GoogleFonts.inter(
              color: showToday == activeButton ? Colors.white : Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  // 🔹 Debt Item
  Widget _buildDebtItem({
    required String name,
    required String date,
    required String amount,
    required bool isReceived,
  }) {
    return GestureDetector(
      onTap: () {
        // Tafsilot sahifasiga o‘tish
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 16),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon circle
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isReceived
                    ? AppColors.primaryGreen.withOpacity(0.1)
                    : Colors.red.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.person_outline_rounded,
                color: isReceived ? AppColors.primaryGreen : Colors.red,
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    date,
                    style: GoogleFonts.inter(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              " ${isReceived ? "+" : "-"}${amount} UZS",
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w800,
                fontSize: 16,
                color: isReceived ? AppColors.primaryGreen : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
