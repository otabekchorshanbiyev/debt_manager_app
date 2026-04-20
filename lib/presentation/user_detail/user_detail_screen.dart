import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:debt_manager_app/app/utils/app_colors.dart';
import 'package:url_launcher/url_launcher.dart';

class UserDetailScreen extends StatefulWidget {
  static const String routeName = "/user-detail";

  // Parametrlarni ixtiyoriy (nullable) qilamiz va default qiymat beramiz
  final String? userName;
  final String? totalAmount;
  final bool? isHeDebtor;

  const UserDetailScreen({
    super.key,
    this.userName,
    this.totalAmount,
    this.isHeDebtor,
  });

  @override
  State<UserDetailScreen> createState() => _UserDetailScreenState();
}

class _UserDetailScreenState extends State<UserDetailScreen> {
  // Sahifa ichidagi holatlar uchun o'zgaruvchilar
  late String currentUserName;
  late String currentAmount;
  late bool currentStatus;

  @override
  void initState() {
    super.initState();
    // Agar ma'lumot kelmasa, default qiymatlarni o'rnatamiz
    currentUserName = widget.userName ?? "Noma'lum foydalanuvchi";
    currentAmount = widget.totalAmount ?? "0";
    currentStatus = widget.isHeDebtor ?? true;
  }

  // SMS yuborish funksiyasi
  Future<void> _sendReminderSMS() async {
    final String message = "Salom $currentUserName, qarzni eslatib qo'ymoqchi edim: $currentAmount UZS. Ilovadan tekshirib olishingiz mumkin.";
    final Uri smsUri = Uri.parse('sms:?body=$message');

    try {
      if (await canLaunchUrl(smsUri)) {
        await launchUrl(smsUri);
      }
    } catch (e) {
      debugPrint("SMS yuborib bo'lmadi: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          currentUserName,
          style: GoogleFonts.inter(color: Colors.black, fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // 1. Umumiy Balans Kartasi
          Container(
            margin: const EdgeInsets.all(24),
            padding: const EdgeInsets.all(24),
            width: double.infinity,
            decoration: BoxDecoration(
              color: currentStatus ? AppColors.bgLightGreen : const Color(0xFFFFFBFA),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: currentStatus
                    ? AppColors.primaryGreen.withOpacity(0.1)
                    : AppColors.errorRed.withOpacity(0.1),
              ),
            ),
            child: Column(
              children: [
                Text(
                  currentStatus ? "ULARDAN OLISHINGIZ" : "ULARGA BERISHINGIZ",
                  style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2,
                      color: AppColors.textGrey
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "$currentAmount UZS",
                  style: GoogleFonts.inter(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: currentStatus ? AppColors.primaryGreen : AppColors.errorRed,
                  ),
                ),

                if (currentStatus) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.errorRed.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      "Muddati o'tgan: 3 kun",
                      style: GoogleFonts.inter(
                        color: AppColors.errorRed,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ]
              ],
            ),
          ),

          // 2. Tezkor tugmalar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                _buildActionButton(Icons.add_rounded, "Berish", Colors.black, () {
                }),
                const SizedBox(width: 12),
                _buildActionButton(Icons.remove_rounded, "Olish", Colors.black, () {
                }),
                const SizedBox(width: 12),
                _buildActionButton(Icons.sms_rounded, "SMS", AppColors.primaryGreen, () {
                  _sendReminderSMS();
                }, isCircle: true),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // 3. Tarix (History)
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              decoration: const BoxDecoration(
                color: Color(0xFFF5F5F7), // Tahoe Background Grey
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32)
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Tarix", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w800)),
                      const Icon(Icons.tune_rounded, size: 20, color: AppColors.textGrey),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: ListView.builder(
                      itemCount: 8,
                      physics: const BouncingScrollPhysics(),
                      itemBuilder: (context, index) => _buildHistoryItem(index),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label, Color color, VoidCallback onTap, {bool isCircle = false}) {
    return isCircle
        ? GestureDetector(
      onTap: onTap,
      child: Container(
        height: 56,
        width: 56,
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)),
        child: Icon(icon, color: Colors.white),
      ),
    )
        : Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 56,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)),
          child: Center(
            child: Text(
                label,
                style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w700)
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHistoryItem(int index) {
    bool isCredit = index % 2 == 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 8), // Tahoe uslubida masofalar zichroq bo'ladi
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20), // Yana ham yumshoqroq burchaklar
        border: Border.all(
          color: Colors.black.withOpacity(0.04), // Soya o'rniga o'ta nozik chegara
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // 1. Holat ikonasi (Yumshoq fonda)
          Container(
            height: 44,
            width: 44,
            decoration: BoxDecoration(
              color: isCredit
                  ? const Color(0xFFE7F9EF) // O'ta och yashil
                  : const Color(0xFFFFF2F0), // O'ta och qizil
              shape: BoxShape.circle, // Tahoe ko'proq doiralarni yaxshi ko'radi
            ),
            child: Icon(
              isCredit ? Icons.south_west_rounded : Icons.north_east_rounded,
              color: isCredit ? AppColors.primaryGreen : AppColors.errorRed,
              size: 18,
            ),
          ),
          const SizedBox(width: 14),

          // 2. Matnlar qismi
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isCredit ? "Qarz qaytarildi" : "Qarz berildi",
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w700, // Qalinroq
                    fontSize: 15,
                    color: Colors.black,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "Bugun, 20:45", // Aniq vaqt Tahoe uslubida muhim
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textGrey.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),

          // 3. Miqdor
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                isCredit ? "+200,000" : "-150,000",
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w800, // Eng asosiy urg'u miqdorda
                  color: isCredit ? AppColors.primaryGreen : Colors.black,
                  letterSpacing: -0.5,
                ),
              ),
              Text(
                "UZS",
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textGrey.withOpacity(0.6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}