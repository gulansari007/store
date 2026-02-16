import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/authentication/guest_screen.dart';
import 'package:flutter_application_1/screens/authentication/role_router.dart';

class AuthGateScreen extends StatelessWidget {
  const AuthGateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (_, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        /// logged in → role router
        if (snap.hasData) {
          return RoleRouterScreen();
        }

        /// not logged in → guest entry
        return GuestLandingScreen();
      },
    );
  }
}
