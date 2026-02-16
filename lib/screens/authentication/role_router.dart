import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/admin/admin_dash.dart';
import 'package:flutter_application_1/screens/seller/seller_dash.dart';
import 'package:flutter_application_1/screens/views/bottomnav_screen.dart';

class RoleRouterScreen extends StatelessWidget {
  const RoleRouterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return FutureBuilder(
      future: FirebaseFirestore.instance.collection("users").doc(uid).get(),
      builder: (_, snap) {
        if (!snap.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final role = snap.data!["role"];

        if (role == "admin") {
          return AdminDashboardScreen();
        }

        if (role == "seller") {
          return SellerDashboardScreen();
        }

        return MainNavScreen(); // customer
      },
    );
  }
}

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_application_1/screens/admin/admin_dash.dart';
// import 'package:flutter_application_1/screens/home_screen.dart';
// import 'package:flutter_application_1/screens/seller/seller_dash.dart';

// class RoleRouter extends StatelessWidget {
//   const RoleRouter({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final uid = FirebaseAuth.instance.currentUser!.uid;

//     return FutureBuilder(
//       future: FirebaseFirestore.instance.collection("users").doc(uid).get(),
//       builder: (_, snap) {
//         if (!snap.hasData) {
//           return Scaffold(body: Center(child: CircularProgressIndicator()));
//         }

//         final role = snap.data!["role"];

//         if (role == "admin") return AdminDashboardScreen();
//         if (role == "seller") return SellerDashboardScreen();
//         return HomeScreen();
//       },
//     );
//   }
// }
