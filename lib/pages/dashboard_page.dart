import 'package:material_ui/material_ui.dart';

import 'package:bikerhub/app_theme.dart';

enum DashboardRole { user, mechanic, admin }

extension DashboardRoleLabel on DashboardRole {
  String get label => switch (this) {
        DashboardRole.user => 'User',
        DashboardRole.mechanic => 'Mechanic',
        DashboardRole.admin => 'Admin',
      };
}

class DashboardPage extends StatelessWidget {
  final DashboardRole role;

  const DashboardPage({super.key, required this.role});

  @override
  Widget build(BuildContext context) => switch (role) {
        DashboardRole.user => const UserDashboardPage(),
        DashboardRole.mechanic => const MechanicDashboardPage(),
        DashboardRole.admin => const AdminDashboardPage(),
      };
}

class UserDashboardPage extends StatelessWidget {
  const UserDashboardPage({super.key});
  @override
  Widget build(BuildContext context) => const _EmptyDashboard(title: 'User Dashboard');
}

class MechanicDashboardPage extends StatelessWidget {
  const MechanicDashboardPage({super.key});
  @override
  Widget build(BuildContext context) => const _EmptyDashboard(title: 'Mechanic Dashboard');
}

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});
  @override
  Widget build(BuildContext context) => const _EmptyDashboard(title: 'Admin Dashboard');
}

class _EmptyDashboard extends StatelessWidget {
  final String title;
  const _EmptyDashboard({required this.title});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: bikeHubPale,
        appBar: AppBar(
          backgroundColor: Colors.white,
          foregroundColor: bikeHubInk,
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        ),
        body: const SizedBox.expand(),
      );
}
