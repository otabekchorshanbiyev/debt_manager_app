import 'package:debt_manager_app/app/utils/app_colors.dart';
import 'package:debt_manager_app/presentation/add_debt/widgets/build_tahoe_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_contacts/models/contact/contact.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../app/service/contact_service/contact_service.dart';

// Qarz turini belgilash uchun enum
enum DebtType { giving, taking }

class AddDebtScreen extends StatefulWidget {
  static const String routeName = '/add-debt';

  const AddDebtScreen({super.key});

  @override
  State<AddDebtScreen> createState() => _AddDebtScreenState();
}

class _AddDebtScreenState extends State<AddDebtScreen> {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();

  DebtType _selectedType = DebtType.giving;

  void _saveDebt() {
    final String amount = _amountController.text;
    final String name = _nameController.text;
    final String note = _noteController.text;
    final String type = _selectedType == DebtType.giving ? "Berildi" : "Olindi";

    if (amount.isEmpty || name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Iltimos, miqdor va ismni kiriting!")),
      );
      return;
    }

    // Bu yerda Backend yoki Database ga yuborish logikasi bo'ladi
    print("Saqlanmoqda: $name ga $amount UZS $type");
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    // Tanlangan turga qarab rangni belgilash
    Color themeColor = _selectedType == DebtType.giving
        ? AppColors.primaryGreen
        : AppColors.errorRed;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: Colors.black, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Yangi amal",
          style: GoogleFonts.inter(
            color: Colors.black,
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // 1. Segmented Control (Status switcher)
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F7),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  _buildSegment("Berish", DebtType.giving),
                  _buildSegment("Olish", DebtType.taking),
                ],
              ),
            ),

            const SizedBox(height: 40),

            Column(
              children: [
                Text(
                  "MIQDOR",
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.5,
                    color: AppColors.textGrey,
                  ),
                ),
                const SizedBox(height: 8),
                IntrinsicWidth(
                  child: TextField(
                    controller: _amountController,
                    autofocus: true,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 48,
                      fontWeight: FontWeight.w900,
                      color: themeColor, // Turga qarab rang o'zgaradi
                      letterSpacing: -1,
                    ),
                    decoration: const InputDecoration(
                      hintText: "0",
                      suffixText: " UZS",
                      suffixStyle: TextStyle(
                        fontSize: 18,
                        color: AppColors.textGrey,
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),

            // 3. Inputlar
            buildTahoeInput(
              onTap: () async {
                var list = await fetchContacts();
                showContactPicker(context, list);
              },
              label: _selectedType == DebtType.giving
                  ? "KIMGA BERILDI"
                  : "KIMDAN OLINDI",
              hint: "Ismni kiriting...",
              controller: _nameController,
              icon: Icons.person_outline_rounded,
            ),

            const SizedBox(height: 20),

            buildTahoeInput(
              label: "IZOH",
              hint: "Masalan: Bozorlik uchun",
              controller: _noteController,
              icon: Icons.notes_rounded,
            ),

            const SizedBox(height: 60),

            // 4. Saqlash tugmasi
            SizedBox(
              width: double.infinity,
              height: 64,
              child: ElevatedButton(
                onPressed: _saveDebt,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  "Saqlash",
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Segmented control qismlari uchun builder
  Widget _buildSegment(String title, DebtType type) {
    bool isSelected = _selectedType == type;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedType = type),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : [],
          ),
          child: Center(
            child: Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? Colors.black : Colors.grey,
              ),
            ),
          ),
        ),
      ),
    );
  }

  void showContactPicker(BuildContext context, List<Contact> list) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      // Allows sheet to expand
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        // Opens at 70% height
        minChildSize: 0.4,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollController) {
          return Column(
            children: [
              // 2. The Tahoe Handle
              Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  height: 5,
                  width: 40,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: Text(
                  "Select Contact",
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Colors.black,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  // Vital for smooth scrolling
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    final contact = list[index];
                    return _buildModernContactTile(contact, context);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildModernContactTile(Contact contact, BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F7), // Matches your input theme
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: CircleAvatar(
          backgroundColor: Colors.black12,
          child: Text(
            contact.displayName?.substring(0, 1) ?? "?",
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          contact.displayName ?? "No Name",
          style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 15),
        ),
        subtitle: Text(
          contact.phones.isNotEmpty ? contact.phones.first.number : "No Phone",
          style: GoogleFonts.inter(color: Colors.black54, fontSize: 13),
        ),
        trailing: const Icon(Icons.chevron_right, color: Colors.black26),
        onTap: () {
          _nameController.text = contact.displayName ?? "";
          // If you have a phone controller, you'd set it here too
          Navigator.pop(context);
        },
      ),
    );
  }
}
