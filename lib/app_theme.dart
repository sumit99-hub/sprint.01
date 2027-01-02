import 'package:material_ui/material_ui.dart';

const bikeHubRed = Color(0xFFB42332);
const bikeHubInk = Color(0xFF202124);
const bikeHubMuted = Color(0xFF74777F);
const bikeHubLine = Color(0xFFE8E8EB);
const bikeHubPale = Color(0xFFF7F7F8);
const bikeHubGreen = Color(0xFF18845B);

final bikeHubTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: bikeHubRed,
    primary: bikeHubRed,
    surface: Colors.white,
  ),
  scaffoldBackgroundColor: Colors.white,
  fontFamily: 'OpenSans',
  textTheme: const TextTheme(
    headlineLarge: TextStyle(
      fontSize: 30,
      height: 1.15,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.7,
      color: bikeHubInk,
    ),
    headlineMedium: TextStyle(
      fontSize: 24,
      height: 1.2,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.4,
      color: bikeHubInk,
    ),
    titleLarge: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      color: bikeHubInk,
    ),
    titleMedium: TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w700,
      color: bikeHubInk,
    ),
    bodyLarge: TextStyle(fontSize: 15, height: 1.5, color: bikeHubInk),
    bodyMedium: TextStyle(fontSize: 14, height: 1.45, color: bikeHubMuted),
    labelLarge: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: bikeHubPale,
    hintStyle: const TextStyle(color: bikeHubMuted, fontSize: 14),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: bikeHubLine),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: bikeHubRed, width: 1.5),
    ),
  ),
);

ButtonStyle bikeHubButtonStyle({
  Color background = bikeHubRed,
  Color foreground = Colors.white,
}) => FilledButton.styleFrom(
  backgroundColor: background,
  foregroundColor: foreground,
  minimumSize: const Size(double.infinity, 54),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
  textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
);
