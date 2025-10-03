// lib/main.dart
import 'package:badi/screens/property_detail_screen.dart';
import 'package:badi/screens/property_listing_screen.dart';
import 'package:badi/screens/property_search_screen.dart';
import 'package:badi/screens/saved_screen.dart';
import 'package:badi/screens/signup_screen.dart';
import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const BadiRealEstateApp());
}

class BadiRealEstateApp extends StatelessWidget {
  const BadiRealEstateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Badi Real Estate',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        primaryColor: Color(0xFF1E88E5),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Poppins',
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/home': (context) => const HomeScreen(),
        '/property-search': (context) => const PropertySearchScreen(),
        '/property-listing': (context) => const PropertyListingScreen(),
        '/property-detail': (context) => const PropertyDetailScreen(),
        '/saved': (context) => const SavedScreen(),
      },
    );
  }
}
