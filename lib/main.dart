import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/authentication/authgate_screen.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  //
  FirebaseFirestore.instance.settings = const Settings(
    persistenceEnabled: true,
  );
  //
  await FirebaseMessaging.instance.requestPermission();

  FirebaseMessaging.onMessage.listen((msg) {
    print("Notification: ${msg.notification?.title}");
  });

  //

  await Hive.initFlutter();
  await Hive.openBox("recently_viewed");

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: AuthGateScreen(),
    );
  }
}
