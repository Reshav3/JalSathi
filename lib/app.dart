import 'package:flutter/material.dart';

import 'pages/splash_page.dart';

class JalSathiApp extends StatelessWidget {
  const JalSathiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'JalSathi',
      debugShowCheckedModeBanner: false,
      home: SplashPage(),
    );
  }
}
