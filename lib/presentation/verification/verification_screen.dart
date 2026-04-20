import 'package:debt_manager_app/app/enum/ui_state.dart';
import 'package:debt_manager_app/presentation/home/home_screen.dart';
import 'package:debt_manager_app/presentation/verification/bloc/bloc/verification_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:debt_manager_app/app/utils/app_colors.dart';

class VerificationScreen extends StatefulWidget {
  final String phoneNumber;
  static const String routeName = '/verification';
  const VerificationScreen({super.key, required this.phoneNumber});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final TextEditingController _otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: BlocConsumer<VerificationBloc, VerificationState>(
        listener: (context, state) {
          if (state.uiState == UIState.success) {
            context.push(HomeScreen.routeName);
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),

                  // Sarlavha
                  Text(
                    "Tasdiqlash",
                    style: GoogleFonts.inter(
                      fontSize: 40,
                      fontWeight: FontWeight.w900,
                      color: Colors.black,
                      letterSpacing: -2.0,
                    ),
                  ),

                  const SizedBox(height: 16),

                  RichText(
                    text: TextSpan(
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        color: Colors.grey.shade500,
                      ),
                      children: [
                        const TextSpan(text: "Biz kodni "),
                        TextSpan(
                          text: "+998 ${widget.phoneNumber}",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const TextSpan(text: " raqamiga yubordik."),
                      ],
                    ),
                  ),

                  const SizedBox(height: 50),

                  // OTP Input Field
                  Center(
                    child: TextField(
                      controller: _otpController,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      maxLength: 6,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      style: GoogleFonts.inter(
                        fontSize: 42,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 25.0, // Raqamlar orasidagi masofa
                        color: AppColors
                            .primaryGreen, // Raqamlar yashil rangda urg'u beradi
                      ),
                      decoration: InputDecoration(
                        counterText: "", // Pastdagi raqam sanagichni yashirish
                        hintText: "0000",
                        hintStyle: TextStyle(
                          color: Colors.grey.shade200,
                          letterSpacing: 25.0,
                        ),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.grey.shade100,
                            width: 2,
                          ),
                        ),
                        focusedBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.black, width: 2),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Qayta yuborish taymeri
                  Center(
                    child: Column(
                      children: [
                        Text(
                          "Kodni olmadingizmi?",
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            color: Colors.grey.shade500,
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: Text(
                            "Qayta yuborish (00:59)",
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  SizedBox(
                    width: double.infinity,
                    height: 64,
                    child: ElevatedButton(
                      onPressed: () {
                        context.go(HomeScreen.routeName);
                        context.read<VerificationBloc>().add(
                          VerifyOTPEvent(
                            phoneNumber: widget.phoneNumber,
                            otp: _otpController.text,
                          ),
                        );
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
                        "Tasdiqlash",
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
          );
        },
      ),
    );
  }
}
