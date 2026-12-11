import 'package:material_ui/material_ui.dart';

import 'package:bikerhub/app_theme.dart';
import 'package:bikerhub/pages/login_page.dart';
import 'package:bikerhub/pages/onboarding_screen_page.dart';

class SplashScreenPage extends StatelessWidget {
  const SplashScreenPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: bikeHubRed,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Spacer(),
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25)),
                  child: const Icon(Icons.motorcycle, size: 54, color: bikeHubRed),
                ),
                const SizedBox(height: 28),
                const Text('Bike Hub Nepal', style: TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w800)),
                const SizedBox(height: 12),
                const Text('Rentals, servicing & verified mechanics in one simple place.', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFFFFE5E3), fontSize: 18, height: 1.5)),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                  decoration: BoxDecoration(color: const Color(0xFFBE1E2D), borderRadius: BorderRadius.circular(30)),
                  child: const Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.location_on_outlined, color: Colors.white, size: 18), SizedBox(width: 7), Text('Kathmandu, Nepal', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600))]),
                ),
                const Spacer(flex: 2),
                FilledButton(
                  style: bikeHubButtonStyle(background: Colors.white, foreground: bikeHubRed),
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const OnboardingScreenPage())),
                  child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('Get Started'), SizedBox(width: 10), Icon(Icons.arrow_forward)]),
                ),
                TextButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginPage())),
                  child: const Text('Already have an account? Log In', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),
        ),
      );
}
