import 'package:material_ui/material_ui.dart';

import 'package:bikerhub/app_theme.dart';
import 'package:bikerhub/pages/login_page.dart';

class OnboardingScreenPage extends StatefulWidget {
  const OnboardingScreenPage({super.key});

  @override
  State<OnboardingScreenPage> createState() => _OnboardingScreenPageState();
}

class _OnboardingScreenPageState extends State<OnboardingScreenPage> {
  final _controller = PageController();

  static const _pages = [
    _OnboardingContent(
      asset: 'assets/images/Isolated Yamaha MT-15 Motorcycle.jpg',
      icon: Icons.motorcycle,
      tag: 'Bike & Scooter Rentals',
      title: 'Rent bikes & scooters in minutes',
      description: 'Pick from Honda Dio, Pulsar 220F, or Yamaha MT-15 starting at Rs. 1800/day with a free helmet and clear pickup hubs.',
      firstIcon: Icons.payments_outlined,
      firstFeature: 'From Rs. 1800/day',
      secondIcon: Icons.sports_motorsports,
      secondFeature: 'Helmet Included',
      next: 'Bike Servicing',
    ),
    _OnboardingContent(
      asset: 'assets/images/BikeHub Motorcycle Service Center 11.23.36.jpg',
      icon: Icons.build_circle_outlined,
      tag: 'Transparent Servicing',
      title: 'Book servicing with upfront pricing',
      description: 'Choose Basic Tune-Up or Full Overhaul with genuine new or tested used spare parts and optional doorstep pickup.',
      firstIcon: Icons.inventory_2_outlined,
      firstFeature: 'Genuine Parts',
      secondIcon: Icons.local_shipping_outlined,
      secondFeature: 'Doorstep Pickup',
      next: 'Verified Mechanics',
    ),
    _OnboardingContent(
      asset: 'assets/images/Mechanic 11.23.41.jpg',
      icon: Icons.verified_user_outlined,
      tag: 'Citizenship-Verified',
      title: 'Hire trusted mechanics on demand',
      description: 'Need roadside help or a home visit? Book citizenship-verified mechanics across Kathmandu, Nepal.',
      firstIcon: Icons.sos_outlined,
      firstFeature: 'Roadside Help',
      secondIcon: Icons.home_repair_service_outlined,
      secondFeature: 'Home Visits',
      next: '',
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goTo(int index) => _controller.animateToPage(
    index,
    duration: const Duration(milliseconds: 250),
    curve: Curves.easeOut,
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: bikeHubPale,
    body: SafeArea(
      child: PageView.builder(
        controller: _controller,
        itemCount: _pages.length,
        itemBuilder: (context, index) =>
            _buildPage(context, _pages[index], index),
      ),
    ),
  );

  Widget _buildPage(
    BuildContext context,
    _OnboardingContent content,
    int index,
  ) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 46,
          child: Row(
            children: [
              if (index == 0) ...[
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: bikeHubRed,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.motorcycle, color: Colors.white),
                ),
                const SizedBox(width: 10),
                const Text(
                  'Bike Hub',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: bikeHubInk,
                  ),
                ),
              ] else
                TextButton.icon(
                  onPressed: () => _goTo(index - 1),
                  icon: const Icon(
                    Icons.arrow_back,
                    size: 19,
                    color: bikeHubMuted,
                  ),
                  label: const Text(
                    'Back',
                    style: TextStyle(color: bikeHubMuted),
                  ),
                ),
              const Spacer(),
              if (index < 2)
                TextButton(
                  onPressed: () => _goTo(2),
                  child: const Text(
                    'Skip',
                    style: TextStyle(color: bikeHubMuted),
                  ),
                ),
            ],
          ),
        ),
        const Spacer(),
        ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Container(
            height: 250,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: bikeHubLine),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Image.asset(
              content.asset,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const Center(
                child: Icon(
                  Icons.image_not_supported_outlined,
                  size: 64,
                  color: bikeHubMuted,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 25),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFDDE4FF),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(content.icon, color: const Color(0xFF103A86), size: 18),
              const SizedBox(width: 7),
              Text(
                content.tag,
                style: const TextStyle(
                  color: Color(0xFF103A86),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          content.title,
          style: const TextStyle(
            fontSize: 29,
            height: 1.2,
            color: bikeHubInk,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          content.description,
          style: const TextStyle(
            fontSize: 16,
            height: 1.5,
            color: bikeHubMuted,
          ),
        ),
        const SizedBox(height: 25),
        Row(
          children: [
            Expanded(child: _feature(content.firstIcon, content.firstFeature)),
            const SizedBox(width: 10),
            Expanded(
              child: _feature(content.secondIcon, content.secondFeature),
            ),
          ],
        ),
        const Spacer(),
        Row(
          children: [
            Row(
              children: List.generate(
                3,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  margin: const EdgeInsets.only(right: 5),
                  width: i == index ? 24 : 10,
                  height: 9,
                  decoration: BoxDecoration(
                    color: i == index ? bikeHubRed : bikeHubLine,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            const Spacer(),
            Text(
              '${index + 1} / 3',
              style: const TextStyle(color: bikeHubMuted, fontSize: 15),
            ),
          ],
        ),
        const SizedBox(height: 16),
        FilledButton(
          style: bikeHubButtonStyle(),
          onPressed: () {
            if (index < 2) {
              _goTo(index + 1);
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            }
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(index < 2 ? 'Next: ${content.next}' : 'Continue to Log In'),
              const SizedBox(width: 10),
              const Icon(Icons.arrow_forward),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _feature(IconData icon, String text) => Container(
    height: 54,
    padding: const EdgeInsets.symmetric(horizontal: 12),
    decoration: BoxDecoration(
      color: bikeHubPale,
      border: Border.all(color: bikeHubLine),
      borderRadius: BorderRadius.circular(13),
    ),
    child: Row(
      children: [
        Icon(icon, color: bikeHubRed, size: 20),
        const SizedBox(width: 9),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: bikeHubInk,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ),
      ],
    ),
  );
}

class _OnboardingContent {
  final String asset;
  final IconData icon;
  final String tag;
  final String title;
  final String description;
  final IconData firstIcon;
  final String firstFeature;
  final IconData secondIcon;
  final String secondFeature;
  final String next;

  const _OnboardingContent({
    required this.asset,
    required this.icon,
    required this.tag,
    required this.title,
    required this.description,
    required this.firstIcon,
    required this.firstFeature,
    required this.secondIcon,
    required this.secondFeature,
    required this.next,
  });
}
