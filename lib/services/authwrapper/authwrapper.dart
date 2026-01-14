import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../view/dashboardscreen/dashboardscreen.dart';
import '../../view/loginscreen/loginscreen.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // While checking login state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // User is logged in
        if (snapshot.hasData) {
          return const DashboardScreen();
        }

        // User is NOT logged in
        return const LoginScreen();
      },
    );
  }
}
