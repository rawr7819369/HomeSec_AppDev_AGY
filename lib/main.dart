import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'constants/app_theme.dart';
import 'utils/router.dart';

void main() {
  // Allow runtime font fetching for development
  GoogleFonts.config.allowRuntimeFetching = true;
  runApp(const HomesecApp());
}

class HomesecApp extends StatelessWidget {
  const HomesecApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HomeSec',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRouter.splash,
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}