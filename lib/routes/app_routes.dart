import 'package:debt_manager_app/presentation/add_debt/add_debt_screen.dart';
import 'package:debt_manager_app/presentation/analytics/analytics_screen.dart';
import 'package:debt_manager_app/presentation/auth/auth_profile_screen.dart';
import 'package:debt_manager_app/presentation/auth/login/login_screen.dart';
import 'package:debt_manager_app/presentation/home/bloc/bloc/home_bloc.dart';
import 'package:debt_manager_app/presentation/home/home_screen.dart';
import 'package:debt_manager_app/presentation/profile/profile_screen.dart';
import 'package:debt_manager_app/presentation/reminders/reminders_screen.dart';
import 'package:debt_manager_app/presentation/today_debit/today_debt_screen.dart';
import 'package:debt_manager_app/presentation/user_detail/user_detail_screen.dart';
import 'package:debt_manager_app/presentation/verification/bloc/bloc/verification_bloc.dart';
import 'package:debt_manager_app/presentation/verification/verification_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../presentation/splash/splash_screen.dart';

final router = GoRouter(
  initialLocation: HomeScreen.routeName,
  routes: [
    GoRoute(
      path: SplashScreen.routeName,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: LoginScreen.routeName,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: VerificationScreen.routeName,
      builder: (context, state) {
        final phoneNumber = state.extra as String;
        return BlocProvider(
          create: (_) => VerificationBloc(),
          child: VerificationScreen(phoneNumber: phoneNumber),
        );
      },
    ),
    GoRoute(
      path: AuthProfileScreen.routeName,
      builder: (context, state) => const AuthProfileScreen(),
    ),
    GoRoute(
      path: HomeScreen.routeName,
      builder: (context, state) {
        return BlocProvider(
          create: (_) => HomeBloc()..add(LoadUserData()),
          child: const HomeScreen(),
        );
      },
    ),
    GoRoute(
      path: AddDebtScreen.routeName,
      builder: (context, state) => const AddDebtScreen(),
    ),
    GoRoute(
      path: UserDetailScreen.routeName,
      builder: (context, state) => const UserDetailScreen(),
    ),
    GoRoute(
      path: AnalyticsScreen.routeName,
      builder: (context, state) => const AnalyticsScreen(),
    ),
    GoRoute(
      path: RemindersScreen.routeName,
      builder: (context, state) => const RemindersScreen(),
    ),
    GoRoute(
      path: ProfileScreen.routeName,
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: TodayDebtScreen.routeName,
      builder: (context, state) => const TodayDebtScreen(),
    ),
  ],
);
