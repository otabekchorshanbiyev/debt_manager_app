import 'package:debt_manager_app/app/local_storage/token_storage.dart';
import 'package:debt_manager_app/app/utils/app_colors.dart';
import 'package:debt_manager_app/presentation/auth/login/login_screen.dart';
import 'package:flutter/cupertino.dart'; // Faqat Cupertino ishlatsa ham bo'ladi
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = '/splash';

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final TokenStorage _tokenStorage = TokenStorage();
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () async {
      final hasTokens = await _tokenStorage.getAccessToken();

      if (hasTokens != null && hasTokens.isNotEmpty) {
        context.go('/home');
      } else {
        context.go(LoginScreen.routeName);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.bgWhite,
      child: Stack(
        children: [
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () {
                    context.go(LoginScreen.routeName);
                  },
                  child: Text(
                    "DebtFree",
                    style: GoogleFonts.roboto(
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textDark,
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
