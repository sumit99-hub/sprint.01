import 'package:material_ui/material_ui.dart';

const bikeHubRed = Color(0xFFA50010);
const bikeHubInk = Color(0xFF2C1C1B);
const bikeHubMuted = Color(0xFF705450);
const bikeHubLine = Color(0xFFEABBB6);
const bikeHubPale = Color(0xFFFFF8F7);

final bikeHubTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(seedColor: bikeHubRed),
  scaffoldBackgroundColor: Colors.white,
);

ButtonStyle bikeHubButtonStyle({Color background = bikeHubRed, Color foreground = Colors.white}) =>
    FilledButton.styleFrom(
      backgroundColor: background,
      foregroundColor: foreground,
      minimumSize: const Size(double.infinity, 54),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
    );
