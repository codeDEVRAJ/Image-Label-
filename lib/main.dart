import 'package:flutter/material.dart';
import 'package:imagelable/Route/RouteName.dart';
import 'package:get/get.dart';
import 'package:imagelable/Theme/AppPallete.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:imagelable/Theme/AppTheme.dart';
void main()async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Image Label',
      theme: AppTheme.lightThemeMode,
      initialRoute: RouteName.HomePage,
      getPages: RouteName.routes,
    );
  }
}
