import 'package:material_ui/material_ui.dart';

import 'package:bikerhub/app_theme.dart';
import 'package:bikerhub/pages/splash_screen_page.dart';

void main() => runApp(const BikeHubApp());

class BikeHubApp extends StatelessWidget {
  const BikeHubApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Bike Hub Nepal',
        debugShowCheckedModeBanner: false,
        theme: bikeHubTheme,
        home: const SplashScreenPage(),
      );
}
