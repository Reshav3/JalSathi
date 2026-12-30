import 'package:jal_sathi/pages/splash_page.dart';
import 'package:jal_sathi/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class JalSathiApp extends StatelessWidget {
  const JalSathiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JalSathi',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const SplashPage(),
    );
  }
}
