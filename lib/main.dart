import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:kota_app/core/utils/app_router.dart';
import 'package:kota_app/firebase_options.dart';
import 'core/di/service_locator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // Setup service locator
  setupLocator();
  runApp(KotaApp());
}

class KotaApp extends StatelessWidget {
  const KotaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
    );
  }
}
