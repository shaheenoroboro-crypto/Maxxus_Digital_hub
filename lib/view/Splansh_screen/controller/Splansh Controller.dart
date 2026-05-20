import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shopping_app/view/Home/Home.dart';
import 'package:shopping_app/view/Login_Screen/Login_Screen.dart';
import 'package:shopping_app/view/Login_Screen/Controller/Login_contoller.dart';

class SplashController {

  Future<void> initializeApp(BuildContext context) async {
    // Allow the splash animation to play
    await Future.delayed(const Duration(seconds: 3));

    if (!context.mounted) return;

    // Check if the user is already logged in via SharedPreferences
    final bool loggedIn = await LoginController.isLoggedIn();

    if (!context.mounted) return;

    if (loggedIn) {
      // Session found → go directly to Home, skip Login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Home_Screen()),
      );
    } else {
      // No session → show Login screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }
}