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
  final _formKey = GlobalKey<FormState>();
  DashboardRole _role = DashboardRole.user;
  bool _showPassword = false;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: bikeHubPale,
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(22, 24, 22, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _brand(),
                const SizedBox(height: 34),
                const Text(
                  'Welcome back',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: bikeHubInk,
                    letterSpacing: -.6,
                  ),
                ),
                const SizedBox(height: 7),
                const Text(
                  'Sign in to keep your journey moving.',
                  style: TextStyle(color: bikeHubMuted, fontSize: 14),
                ),
                const SizedBox(height: 24),
                _card(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                      Row(
                        children: [
                          Expanded(child: _tab('Log in', true)),
                          Expanded(child: _tab('Sign up', false)),
                        ],
                      ),
                      const SizedBox(height: 21),
                      const Text(
                        'Account type',
                        style: TextStyle(
                          color: bikeHubInk,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 9),
                      _rolePicker(),
                      const SizedBox(height: 19),
                      _label('Mobile number or email'),
                      TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) =>
                            value == null || value.trim().isEmpty
                            ? 'Enter your mobile number or email'
                            : null,
                        decoration: InputDecoration(
                          hintText: '+977 9841-234567',
                          prefixIcon: Icon(
                            Icons.alternate_email_rounded,
                            size: 19,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Password',
                              style: TextStyle(
                                color: bikeHubInk,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text(
                              'Forgot password?',
                              style: TextStyle(
                                color: bikeHubRed,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      TextFormField(
                        obscureText: !_showPassword,
                        validator: (value) =>
                            value == null || value.isEmpty
                            ? 'Enter your password'
                            : null,
                        decoration: InputDecoration(
                          hintText: 'Enter your password',
                          prefixIcon: const Icon(
                            Icons.lock_outline_rounded,
                            size: 19,
                          ),
                          suffixIcon: IconButton(
                            onPressed: () =>
                                setState(() => _showPassword = !_showPassword),
                            icon: Icon(
                              _showPassword
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      FilledButton(
                        style: bikeHubButtonStyle(),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DashboardPage(role: _role),
                              ),
                            );
                          }
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Continue as ${_role.label}'),
                            const SizedBox(width: 9),
                            const Icon(Icons.arrow_forward_rounded, size: 19),
                          ],
                        ),
                      ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Center(
                  child: Text(
                    'By continuing, you agree to our Terms and Privacy Policy.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: bikeHubMuted, fontSize: 11),
                  ),
                ),
                const SizedBox(height: 16),
                const Center(
                  child: Text(
                    'Kathmandu, Nepal',
                    style: TextStyle(
                      color: bikeHubMuted,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );

  Widget _brand() => Row(
    children: [
      Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          color: bikeHubRed,
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Icon(
          Icons.two_wheeler_rounded,
          color: Colors.white,
          size: 27,
        ),
      ),
      const SizedBox(width: 11),
      const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'BIKE HUB',
            style: TextStyle(
              color: bikeHubInk,
              fontSize: 17,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.2,
            ),
          ),
          Text(
            'Ride. Repair. Repeat.',
            style: TextStyle(color: bikeHubMuted, fontSize: 11),
          ),
        ],
      ),
    ],
  );
  Widget _card({required Widget child}) => Container(
    padding: const EdgeInsets.all(19),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(21),
      border: Border.all(color: bikeHubLine),
      boxShadow: const [
        BoxShadow(
          color: Color(0x08000000),
          blurRadius: 18,
          offset: Offset(0, 7),
        ),
      ],
    ),
    child: child,
  );
  Widget _label(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text,
      style: const TextStyle(
        color: bikeHubInk,
        fontSize: 13,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
  Widget _tab(String text, bool active) => InkWell(
    onTap: active
        ? null
        : () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const SignupPage()),
          ),
    child: Container(
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: active ? bikeHubRed : bikeHubLine,
            width: active ? 2 : 1,
          ),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: active ? bikeHubRed : bikeHubMuted,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
  Widget _rolePicker() => Row(
    children: [
      _roleOption(DashboardRole.user, Icons.person_outline_rounded),
      const SizedBox(width: 7),
      _roleOption(DashboardRole.mechanic, Icons.handyman_outlined),
      const SizedBox(width: 7),
      _roleOption(DashboardRole.admin, Icons.admin_panel_settings_outlined),
    ],
  );

  Widget _roleOption(DashboardRole role, IconData icon) {
    final selected = role == _role;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _role = role),
        child: Container(
          height: 45,
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFFFF0EF) : Colors.white,
            border: Border.all(color: selected ? bikeHubRed : bikeHubLine),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: selected ? bikeHubRed : bikeHubMuted, size: 17),
              const SizedBox(width: 4),
              Text(
                role.label,
                style: TextStyle(
                  color: selected ? bikeHubRed : bikeHubMuted,
                  fontWeight: FontWeight.w700,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
