import 'package:firebase_core/firebase_core.dart';
import 'package:flow_talk/Services/authentication_service.dart';
import 'package:flow_talk/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

import 'features/auth/presentation/pages/sign_in_page.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightThemeMode,
      home: SignInPage(),
    );
  }
}
// AuthenticationService().checkLogin(context)