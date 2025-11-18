import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:hubcare_service_provider/Screens/LoginScreen.dart';
import 'package:hubcare_service_provider/Constants/SharedPreference.dart';
import 'package:hubcare_service_provider/Constants/AppConstants.dart';
import 'package:hubcare_service_provider/Screens/HomeScreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase (ignore errors if config file is missing)
  try {
    await Firebase.initializeApp();
  } catch (e) {
    // Firebase config file (google-services.json) is missing
    // App will continue without Firebase features
    debugPrint('Firebase initialization skipped: $e');
  }

  // Initialize Easy Localization
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en', 'US')],
      path: 'lib/lang',
      fallbackLocale: const Locale('en', 'US'),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'HubCare Service Provider',
      debugShowCheckedModeBanner: false,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: _getInitialScreen(),
    );
  }

  Widget _getInitialScreen() {
    // Check if user is already logged in (async call)
    return FutureBuilder<bool?>(
      future: SharedPreference.getBool(AppConstants.isLogin),
      builder: (context, snapshot) {
        // Show loading indicator while checking login status
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        // Get login status, default to false if null
        bool isLoggedIn = snapshot.data ?? false;

        if (isLoggedIn) {
          return const HomeScreen();
        } else {
          return const LoginScreen();
        }
      },
    );
  }
}
