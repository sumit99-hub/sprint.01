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
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  DashboardRole _role = DashboardRole.user;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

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
                const SizedBox(height: 30),
                const Text(
                  'Join Bike Hub',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: bikeHubInk,
                    letterSpacing: -.6,
                  ),
                ),
                const SizedBox(height: 7),
                const Text(
                  'Create an account and get moving.',
                  style: TextStyle(color: bikeHubMuted, fontSize: 14),
                ),
                const SizedBox(height: 22),
                Container(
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
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                      Row(
                        children: [
                          Expanded(child: _tab(context, 'Log in', false)),
                          Expanded(child: _tab(context, 'Sign up', true)),
                        ],
                      ),
                      const SizedBox(height: 20),
                      _label('Account type'),
                      _rolePicker(),
                      const SizedBox(height: 17),
                      _label('Full name'),
                      TextFormField(
                        textCapitalization: TextCapitalization.words,
                        validator: (value) =>
                            value == null || value.trim().isEmpty
                            ? 'Enter your full name'
                            : null,
                        decoration: InputDecoration(
                          hintText: 'Your full name',
                          prefixIcon: Icon(
                            Icons.person_outline_rounded,
                            size: 19,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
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
                      const SizedBox(height: 14),
                      _label('Password'),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: true,
                        validator: (value) =>
                            value == null || value.length < 8
                            ? 'Use at least 8 characters'
                            : null,
                        decoration: InputDecoration(
                          hintText: 'Create a password',
                          prefixIcon: Icon(
                            Icons.lock_outline_rounded,
                            size: 19,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      _label('Confirm password'),
                      TextFormField(
                        controller: _confirmPasswordController,
                        obscureText: true,
                        validator: (value) =>
                            value != _passwordController.text
                            ? 'Passwords do not match'
                            : null,
                        decoration: InputDecoration(
                          hintText: 'Re-enter your password',
                          prefixIcon: Icon(
                            Icons.lock_outline_rounded,
                            size: 19,
                          ),
                        ),
                      ),
                      const SizedBox(height: 21),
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
                            Text('Create ${_role.label} account'),
                            const SizedBox(width: 9),
                            const Icon(Icons.arrow_forward_rounded, size: 19),
                          ],
                        ),
                      ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Center(
                  child: Text(
                    'By creating an account, you agree to our Terms and Privacy Policy.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: bikeHubMuted, fontSize: 11),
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
  Widget _label(String value) => Padding(
    padding: const EdgeInsets.only(bottom: 7),
    child: Text(
      value,
      style: const TextStyle(
        color: bikeHubInk,
        fontSize: 13,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
  Widget _tab(BuildContext context, String value, bool active) => InkWell(
    onTap: active
        ? null
        : () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const LoginPage()),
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
        value,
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
