import 'package:material_ui/material_ui.dart';

import 'package:bikerhub/app_theme.dart';
import 'package:bikerhub/pages/dashboard_page.dart';
import 'package:bikerhub/pages/login_page.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  DashboardRole _role = DashboardRole.user;

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [Container(width: 48, height: 48, decoration: BoxDecoration(color: const Color(0xFFF5DADA), borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.motorcycle, color: bikeHubInk, size: 30)), const SizedBox(width: 12), const Text('Bike Hub Nepal', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: bikeHubInk))]),
                    const SizedBox(height: 22),
                    const Text('Create your account', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: bikeHubInk)),
                    const SizedBox(height: 26),
                    Row(children: [Expanded(child: _tab(context, 'Log In', false)), Expanded(child: _tab(context, 'Sign Up', true))]),
                    const SizedBox(height: 22),
                    const Text('Select account type', style: TextStyle(color: bikeHubMuted, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 9),
                    Row(children: [_roleButton(DashboardRole.user, Icons.person_outline), const SizedBox(width: 8), _roleButton(DashboardRole.mechanic, Icons.build_outlined), const SizedBox(width: 8), _roleButton(DashboardRole.admin, Icons.admin_panel_settings_outlined)]),
                    const SizedBox(height: 17),
                    _label('Full name'),
                    _field('Your full name'),
                    const SizedBox(height: 15),
                    _label('Mobile number or email'),
                    _field('+977 9841-234567'),
                    const SizedBox(height: 15),
                    _label('Password'),
                    _field('Create a password', obscure: true),
                    const SizedBox(height: 15),
                    _label('Confirm password'),
                    _field('Re-enter password', obscure: true),
                    const SizedBox(height: 21),
                    FilledButton(style: bikeHubButtonStyle(), onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => DashboardPage(role: _role))), child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('Create ${_role.label} Account'), const SizedBox(width: 10), const Icon(Icons.arrow_forward)])),
                    const Spacer(),
                    const Divider(color: bikeHubLine),
                    const SizedBox(height: 12),
                    const Center(child: Text('Kathmandu', style: TextStyle(color: bikeHubMuted, fontSize: 16))),
                  ],
                ),
              ),
            ),
          ),
        ),
      );

  Widget _tab(BuildContext context, String title, bool selected) => InkWell(
        onTap: selected ? null : () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage())),
        child: Container(height: 46, alignment: Alignment.center, decoration: BoxDecoration(border: Border(bottom: BorderSide(color: selected ? bikeHubRed : bikeHubLine, width: selected ? 2.5 : 1))), child: Text(title, style: TextStyle(color: selected ? bikeHubRed : bikeHubMuted, fontSize: 17, fontWeight: FontWeight.w700))),
      );

  Widget _roleButton(DashboardRole role, IconData icon) {
    final selected = _role == role;
    return Expanded(child: InkWell(onTap: () => setState(() => _role = role), child: Container(height: 48, decoration: BoxDecoration(color: selected ? const Color(0xFFFFF1EF) : Colors.white, border: Border.all(color: selected ? bikeHubRed : bikeHubLine), borderRadius: BorderRadius.circular(14)), child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, size: 18, color: selected ? bikeHubRed : bikeHubMuted), const SizedBox(width: 5), Text(role.label, style: TextStyle(color: selected ? bikeHubRed : bikeHubMuted, fontWeight: FontWeight.w600, fontSize: 12))]))));
  }

  Widget _label(String value) => Padding(padding: const EdgeInsets.only(bottom: 7), child: Text(value, style: const TextStyle(color: bikeHubInk, fontWeight: FontWeight.w600)));
  Widget _field(String hint, {bool obscure = false}) => TextField(obscureText: obscure, decoration: InputDecoration(hintText: hint, contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15), enabledBorder: OutlineInputBorder(borderSide: const BorderSide(color: bikeHubLine), borderRadius: BorderRadius.circular(15)), focusedBorder: OutlineInputBorder(borderSide: const BorderSide(color: bikeHubRed, width: 1.5), borderRadius: BorderRadius.circular(15))));
}
