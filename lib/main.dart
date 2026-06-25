import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:urbanclap/dash_board/dashboard_page.dart';
import 'package:urbanclap/firebase_options.dart';
import 'package:urbanclap/login_signup/login_page.dart';
import 'package:urbanclap/theme.dart';
import 'package:google_fonts/google_fonts.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        textTheme: GoogleFonts.josefinSansTextTheme(),
        colorScheme: ColorScheme.fromSeed(seedColor: MyTheme.logoColorTheme),
        useMaterial3: true,
      ),
      home:
          //  FirebaseAuth.instance.currentUser == null
          //     ? const LoginPage()
          //     :
          const DashboardPage(),
    );
  }
}
