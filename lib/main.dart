
import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/login_screen.dart';
import 'screens/otp_screen.dart';
import 'screens/signup_user.dart';
import 'screens/signup_agent.dart';
import 'screens/verification_screen.dart';
import 'screens/home_user.dart';
import 'screens/home_agent.dart';
import 'screens/deposit_services.dart';
import 'screens/profile_screen.dart';
import 'screens/payment_collection_agent.dart';
import 'screens/final_approval_screen.dart';

void main() {
  runApp(const BankApp());
}

class BankApp extends StatelessWidget {
  const BankApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bank App Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/login': (context) => const LoginScreen(),
        '/otp': (context) => const OtpScreen(),
        '/signup_user': (context) => const SignupUserScreen(),
        '/signup_agent': (context) => const SignupAgentScreen(),
        '/verification': (context) => const VerificationScreen(),
        '/home_user': (context) => const HomeUserScreen(),
        '/home_agent': (context) => const HomeAgentScreen(),
        '/deposit_services': (context) => const DepositServicesScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/payment_collection': (context) => const PaymentCollectionScreen(),
        '/final_approval': (context) => const FinalApprovalScreen(),
      },
    );
  }
}
