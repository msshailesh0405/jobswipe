import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/profile_provider.dart';
import '../home/home_screen.dart';
import '../profile/profile_setup_screen.dart';
// Later we'll replace this with HomeScreen.
//import '../profile/profile_setup_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;

      final profileProvider =
      context.read<ProfileProvider>();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => profileProvider.isProfileCreated
              ? const HomeScreen() // HomeScreen later
              : const ProfileSetupScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          "InternLoom",
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}