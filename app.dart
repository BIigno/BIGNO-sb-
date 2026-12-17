import 'package:flutter/material.dart';
import 'package:bigno/core/config/brand_config.dart';
import 'package:bigno/core/theme/app_theme.dart';
import 'package:bigno/features/splash/presentation/splash_page.dart';

class BignoApp extends StatelessWidget {
  const BignoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: BrandConfig.brandName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const SplashPage(),
    );
  }
}
