import 'package:material_ui/material_ui.dart';

import 'package:bikerhub/app_theme.dart';
import 'package:bikerhub/pages/dashboard_page.dart';
import 'package:bikerhub/pages/signup_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  DashboardRole _role = DashboardRole.user;
  bool _showPassword = false;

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
                    _brand(),
                    const SizedBox(height: 22),
                    const Text('Welcome back', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: bikeHubInk)),
                    const SizedBox(height: 26),
                    Row(children: [Expanded(child: _tab('Log In', true)), Expanded(child: _tab('Sign Up', false))]),
                    const SizedBox(height: 22),
                    const Text('Select account type', style: TextStyle(color: bikeHubMuted, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 9),
                    _rolePicker(),
                    const SizedBox(height: 19),
                    const Text('Mobile number or email', style: TextStyle(color: bikeHubInk, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 7),
                    _input('+977 9841-234567'),
                    const SizedBox(height: 17),
                    Row(children: [const Text('Password', style: TextStyle(color: bikeHubInk, fontWeight: FontWeight.w600)), const Spacer(), TextButton(onPressed: () => setState(() => _showPassword = !_showPassword), child: Text(_showPassword ? 'Hide' : 'Show', style: const TextStyle(color: Color(0xFF315BC5))))]),
                    _input('bikehub123', obscure: !_showPassword),
                    const SizedBox(height: 22),
                    FilledButton(style: bikeHubButtonStyle(), onPressed: () => _openDashboard(context), child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('Continue as ${_role.label}'), const SizedBox(width: 10), const Icon(Icons.arrow_forward)])),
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

  Widget _brand() => Row(children: [Container(width: 48, height: 48, decoration: BoxDecoration(color: const Color(0xFFF5DADA), borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.motorcycle, color: bikeHubInk, size: 30)), const SizedBox(width: 12), const Text('Bike Hub Nepal', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: bikeHubInk))]);

  Widget _tab(String title, bool selected) => InkWell(
        onTap: selected ? null : () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const SignupPage())),
        child: Container(height: 46, alignment: Alignment.center, decoration: BoxDecoration(border: Border(bottom: BorderSide(color: selected ? bikeHubRed : bikeHubLine, width: selected ? 2.5 : 1))), child: Text(title, style: TextStyle(color: selected ? bikeHubRed : bikeHubMuted, fontSize: 17, fontWeight: FontWeight.w700))),
      );

  Widget _rolePicker() => Row(children: [
        _roleButton(DashboardRole.user, Icons.person_outline),
        const SizedBox(width: 8),
        _roleButton(DashboardRole.mechanic, Icons.build_outlined),
        const SizedBox(width: 8),
        _roleButton(DashboardRole.admin, Icons.admin_panel_settings_outlined),
      ]);

  Widget _roleButton(DashboardRole role, IconData icon) {
    final selected = _role == role;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _role = role),
        child: Container(height: 48, decoration: BoxDecoration(color: selected ? const Color(0xFFFFF1EF) : Colors.white, border: Border.all(color: selected ? bikeHubRed : bikeHubLine), borderRadius: BorderRadius.circular(14)), child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, size: 18, color: selected ? bikeHubRed : bikeHubMuted), const SizedBox(width: 5), Text(role.label, style: TextStyle(color: selected ? bikeHubRed : bikeHubMuted, fontWeight: FontWeight.w600, fontSize: 12))])),
      ),
    );
  }

  Widget _input(String hint, {bool obscure = false}) => TextField(obscureText: obscure, decoration: InputDecoration(hintText: hint, contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15), enabledBorder: OutlineInputBorder(borderSide: const BorderSide(color: bikeHubLine), borderRadius: BorderRadius.circular(15)), focusedBorder: OutlineInputBorder(borderSide: const BorderSide(color: bikeHubRed, width: 1.5), borderRadius: BorderRadius.circular(15))));

  void _openDashboard(BuildContext context) => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => DashboardPage(role: _role)));
}
