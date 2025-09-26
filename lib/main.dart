import 'package:flutter/material.dart';
import 'screens/phone_screen.dart';
import 'screens/code_verification_screen.dart';
import 'screens/personal_data_screen.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Auth Demo',
      home: const PhoneScreen(),
      routes: {
        '/code': (context) {
          final phoneNumber = ModalRoute.of(context)!.settings.arguments as String;
          return CodeVerificationScreen(phoneNumber: phoneNumber);
        },
        '/personal': (context) => const PersonalDataScreen(),
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}