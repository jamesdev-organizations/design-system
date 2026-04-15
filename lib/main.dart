import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'catalog/design_catalog.dart';
import 'design_system.dart';

void main() {
  runApp(const BizDesignSystemApp());
}

class BizDesignSystemApp extends StatelessWidget {
  const BizDesignSystemApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Design base size: 390×844 (iPhone 14 / modern standard)
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) => MaterialApp(
        title:     'BIZ Design System',
        debugShowCheckedModeBanner: false,
        theme:     AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.system,
        // Catalog screen — designers verify visual output here
        home: const DesignCatalog(),
      ),
    );
  }
}
