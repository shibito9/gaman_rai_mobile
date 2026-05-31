import 'package:flutter/material.dart';

import 'core/constants/app_routes.dart';
import 'core/constants/app_strings.dart';
import 'core/theme/app_theme.dart';
import 'presentation/views/login/login_screen.dart';
import 'presentation/views/home/home_screen.dart';
import 'presentation/views/import_excel/import_excel_screen.dart';
import 'presentation/views/daily_rai/daily_rai_screen.dart';
import 'presentation/views/monthly_rai/monthly_rai_screen.dart';
import 'presentation/views/preview_rai/preview_rai_screen.dart';
import 'presentation/views/history/history_screen.dart';
import 'presentation/views/settings/settings_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const GamanRaiMobileApp());
}

class GamanRaiMobileApp extends StatelessWidget {
  const GamanRaiMobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      initialRoute: AppRoutes.login,
      routes: {
        AppRoutes.login: (context) => const LoginScreen(),
        AppRoutes.home: (context) => const HomeScreen(),
        AppRoutes.importExcel: (context) => const ImportExcelScreen(),
        AppRoutes.dailyRai: (context) => const DailyRaiScreen(),
        AppRoutes.monthlyRai: (context) => const MonthlyRaiScreen(),
        AppRoutes.previewRai: (context) => const PreviewRaiScreen(),
        AppRoutes.history: (context) => const HistoryScreen(),
        AppRoutes.settings: (context) => const SettingsScreen(),
      },
    );
  }
}
