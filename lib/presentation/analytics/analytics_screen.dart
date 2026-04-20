import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:debt_manager_app/app/utils/app_colors.dart';

class AnalyticsScreen extends StatefulWidget {
  static const  String routeName ="/analytic";
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          "Statistika",
          style: GoogleFonts.inter(color: Colors.black, fontWeight: FontWeight.w800),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // 1. Grafik qismi (Custom Bar Chart)
            _buildChartSection(),

            const SizedBox(height: 32),

            // 2. Umumiy ma'lumotlar (Summary)
            Text(
              "UMUMIY HISOBOT",
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
                color: AppColors.textGrey,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildSummaryCard("Berilgan", "45,000,000", AppColors.primaryGreen),
                const SizedBox(width: 12),
                _buildSummaryCard("Olingan", "12,800,000", AppColors.errorRed),
              ],
            ),

            const SizedBox(height: 32),

            // 3. Eng ko'p qarz berilganlar
            Text(
              "TOP QARZDORLAR",
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
                color: AppColors.textGrey,
              ),
            ),
            const SizedBox(height: 16),
            _buildTopDebtor("Asadbek", "12,000,000 UZS", 0.8),
            _buildTopDebtor("Javohir", "8,500,000 UZS", 0.6),
            _buildTopDebtor("Sardor", "4,200,000 UZS", 0.4),
          ],
        ),
      ),
    );
  }

  Widget _buildChartSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F7),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Haftalik oqim",
                style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 16),
              ),
              const Icon(Icons.calendar_month_rounded, size: 20, color: AppColors.textGrey),
            ],
          ),
          const SizedBox(height: 24),
          // Oddiy Bar Chart simulyatsiyasi
          SizedBox(
            height: 150,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildBar(40, "Du"),
                _buildBar(70, "Se"),
                _buildBar(100, "Ch"),
                _buildBar(60, "Pa"),
                _buildBar(85, "Ju"),
                _buildBar(45, "Sh"),
                _buildBar(30, "Ya"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBar(double height, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          height: height,
          width: 14,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: GoogleFonts.inter(fontSize: 10, color: AppColors.textGrey, fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildSummaryCard(String title, String amount, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFF0F0F0)),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: GoogleFonts.inter(color: AppColors.textGrey, fontSize: 13, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text(
              amount,
              style: GoogleFonts.inter(color: color, fontSize: 16, fontWeight: FontWeight.w900),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopDebtor(String name, String amount, double progress) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name, style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 15)),
              Text(amount, style: GoogleFonts.inter(fontWeight: FontWeight.w800, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: const Color(0xFFF0F0F0),
            color: Colors.black,
            minHeight: 6,
            borderRadius: BorderRadius.circular(10),
          ),
        ],
      ),
    );
  }
}