import 'package:material_ui/material_ui.dart';

import 'package:bikerhub/app_theme.dart';
import 'package:bikerhub/pages/login_page.dart';

enum DashboardRole { user, mechanic, admin }

extension DashboardRoleLabel on DashboardRole {
  String get label => switch (this) {
    DashboardRole.user => 'Rider',
    DashboardRole.mechanic => 'Mechanic',
    DashboardRole.admin => 'Admin',
  };
}

class DashboardPage extends StatefulWidget {
  final DashboardRole role;
  const DashboardPage({super.key, required this.role});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  bool _isAvailable = true;

  List<String> get _tabs => switch (widget.role) {
    DashboardRole.user => ['Home', 'Bookings', 'Inbox', 'Profile'],
    DashboardRole.mechanic => ['Overview', 'Jobs', 'Inbox', 'Profile'],
    DashboardRole.admin => ['Overview', 'People', 'Reports', 'Profile'],
  };

  @override
  Widget build(BuildContext context) {
    final title = _selectedIndex == 0 ? 'Bike Hub' : _tabs[_selectedIndex];
    return Scaffold(
      backgroundColor: bikeHubPale,
      appBar: AppBar(
        backgroundColor: bikeHubPale,
        surfaceTintColor: Colors.transparent,
        titleSpacing: 20,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: bikeHubInk,
                fontSize: 21,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              '${widget.role.label} account',
              style: const TextStyle(
                color: bikeHubMuted,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => setState(() => _selectedIndex = 2),
            icon: const Icon(Icons.notifications_none_rounded),
            style: IconButton.styleFrom(backgroundColor: Colors.white),
          ),
          const SizedBox(width: 14),
        ],
      ),
      body: SafeArea(
        top: false,
        child: IndexedStack(
          index: _selectedIndex,
          children: [
            _home(),
            _listPage(_tabs[1]),
            _listPage(_tabs[2]),
            _profile(),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFFFE9E8),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.grid_view_rounded),
            selectedIcon: const Icon(
              Icons.grid_view_rounded,
              color: bikeHubRed,
            ),
            label: _tabs[0],
          ),
          NavigationDestination(
            icon: const Icon(Icons.confirmation_number_outlined),
            selectedIcon: const Icon(
              Icons.confirmation_number_rounded,
              color: bikeHubRed,
            ),
            label: _tabs[1],
          ),
          NavigationDestination(
            icon: const Icon(Icons.chat_bubble_outline_rounded),
            selectedIcon: const Icon(
              Icons.chat_bubble_rounded,
              color: bikeHubRed,
            ),
            label: _tabs[2],
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline_rounded),
            selectedIcon: const Icon(Icons.person_rounded, color: bikeHubRed),
            label: _tabs[3],
          ),
        ],
      ),
    );
  }

  Widget _home() => ListView(
    padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
    children: [
      _welcome(),
      const SizedBox(height: 18),
      if (widget.role == DashboardRole.user) ..._riderHome(),
      if (widget.role == DashboardRole.mechanic) ..._mechanicHome(),
      if (widget.role == DashboardRole.admin) ..._adminHome(),
    ],
  );

  Widget _welcome() => Container(
    padding: const EdgeInsets.all(19),
    decoration: BoxDecoration(
      color: bikeHubRed,
      borderRadius: BorderRadius.circular(22),
    ),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.role == DashboardRole.user
                    ? 'Good morning, Samir 👋'
                    : 'Good morning 👋',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                _welcomeText(),
                style: const TextStyle(
                  color: Color(0xFFFFE7E8),
                  fontSize: 13,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: .17),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.two_wheeler_rounded,
            color: Colors.white,
            size: 27,
          ),
        ),
      ],
    ),
  );

  String _welcomeText() => switch (widget.role) {
    DashboardRole.user => 'Your next ride is just around the corner.',
    DashboardRole.mechanic => 'Here’s what’s happening at your workshop today.',
    DashboardRole.admin => 'A quick look at your Bike Hub community.',
  };

  List<Widget> _riderHome() => [
    _sectionHeading('What do you need?', 'See all'),
    Row(
      children: [
        Expanded(
          child: _actionTile(
            'Rent a bike',
            'Find your next ride',
            Icons.two_wheeler_rounded,
            const Color(0xFFFFEFEB),
          ),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: _actionTile(
            'Book service',
            'Keep it running',
            Icons.handyman_outlined,
            const Color(0xFFEAF2FF),
          ),
        ),
      ],
    ),
    const SizedBox(height: 24),
    _sectionHeading('Popular around you', 'View all'),
    _bikeCard(),
    const SizedBox(height: 22),
    _sectionHeading('Your next booking', 'Details'),
    _bookingCard(
      'Full service',
      'Dec 27 · 10:30 AM',
      'Confirmed',
      Icons.build_circle_outlined,
    ),
  ];

  List<Widget> _mechanicHome() => [
    Row(
      children: [
        Expanded(
          child: _metric('Today’s jobs', '4', Icons.assignment_outlined),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _metric('This week', 'Rs 18,500', Icons.payments_outlined),
        ),
      ],
    ),
    const SizedBox(height: 24),
    _sectionHeading('Upcoming jobs', 'All jobs'),
    _bookingCard(
      'Oil change · Honda Dio',
      'Boudha · 11:00 AM',
      'In 45 min',
      Icons.oil_barrel_outlined,
    ),
    const SizedBox(height: 10),
    _bookingCard(
      'Brake inspection · Pulsar 220F',
      'Baneshwor · 2:30 PM',
      'Accepted',
      Icons.build_outlined,
    ),
    const SizedBox(height: 22),
    _sectionHeading('Workshop status', ''),
    _statusCard(
      _isAvailable ? 'Available for new jobs' : 'Not taking new jobs',
      'Tap to ${_isAvailable ? 'pause' : 'resume'} job requests.',
      _isAvailable ? Icons.check_circle_outline_rounded : Icons.pause_circle_outline,
      _isAvailable ? bikeHubGreen : bikeHubMuted,
      onTap: () => setState(() => _isAvailable = !_isAvailable),
    ),
  ];

  List<Widget> _adminHome() => [
    Row(
      children: [
        Expanded(
          child: _metric(
            'Active riders',
            '1,284',
            Icons.people_outline_rounded,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _metric('Open bookings', '36', Icons.calendar_month_outlined),
        ),
      ],
    ),
    const SizedBox(height: 10),
    Row(
      children: [
        Expanded(
          child: _metric('Verified shops', '48', Icons.verified_outlined),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _metric('This month', 'Rs 2.4M', Icons.trending_up_rounded),
        ),
      ],
    ),
    const SizedBox(height: 24),
    _sectionHeading('Needs attention', 'Review all'),
    _bookingCard(
      'Mechanic verification',
      'Ramesh Auto Care · Submitted today',
      'Review',
      Icons.verified_user_outlined,
    ),
    const SizedBox(height: 10),
    _bookingCard(
      'Customer support request',
      'Booking #BH-2481 · 20 min ago',
      'Open',
      Icons.support_agent_rounded,
    ),
    const SizedBox(height: 22),
    _statusCard(
      'Everything is running smoothly',
      'No platform incidents reported today.',
      Icons.check_circle_outline_rounded,
      bikeHubGreen,
    ),
  ];

  Widget _sectionHeading(String title, String action) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: bikeHubInk,
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        if (action.isNotEmpty)
          TextButton(
            onPressed: () => setState(() => _selectedIndex = 1),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              minimumSize: const Size(0, 36),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              action,
              style: const TextStyle(
                color: bikeHubRed,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
      ],
    ),
  );

  Widget _actionTile(
    String title,
    String subtitle,
    IconData icon,
    Color tint,
  ) => Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: () => setState(() => _selectedIndex = 1),
      borderRadius: BorderRadius.circular(17),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(17),
          border: Border.all(color: bikeHubLine),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: tint,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(icon, color: bikeHubRed, size: 23),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                color: bikeHubInk,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              subtitle,
              style: const TextStyle(color: bikeHubMuted, fontSize: 11),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _bikeCard() => Container(
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: bikeHubLine),
    ),
    child: Row(
      children: [
        SizedBox(
          width: 120,
          height: 118,
          child: Image.asset(
            'assets/images/Isolated Yamaha MT-15 Motorcycle.jpg',
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const ColoredBox(
              color: Color(0xFFF0F0F2),
              child: Icon(Icons.two_wheeler, color: bikeHubMuted, size: 45),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(13),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Yamaha MT-15',
                  style: TextStyle(
                    color: bikeHubInk,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 5),
                const Row(
                  children: [
                    Icon(
                      Icons.star_rounded,
                      size: 16,
                      color: Color(0xFFF5A623),
                    ),
                    Text(
                      ' 4.8 · Thamel',
                      style: TextStyle(color: bikeHubMuted, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  'Rs 2,200 / day',
                  style: TextStyle(
                    color: bikeHubRed,
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(right: 12),
          child: Icon(
            Icons.arrow_forward_ios_rounded,
            size: 15,
            color: bikeHubMuted,
          ),
        ),
      ],
    ),
  );

  Widget _bookingCard(
    String title,
    String detail,
    String state,
    IconData icon,
  ) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: bikeHubLine),
    ),
    child: Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFFFFEFEB),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(icon, color: bikeHubRed),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: bikeHubInk,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                detail,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: bikeHubMuted, fontSize: 11),
              ),
            ],
          ),
        ),
        const SizedBox(width: 7),
        Text(
          state,
          style: const TextStyle(
            color: bikeHubGreen,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );

  Widget _metric(String label, String value, IconData icon) => Container(
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(17),
      border: Border.all(color: bikeHubLine),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: bikeHubRed, size: 21),
        const SizedBox(height: 12),
        Text(
          value,
          style: const TextStyle(
            color: bikeHubInk,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 3),
        Text(label, style: const TextStyle(color: bikeHubMuted, fontSize: 11)),
      ],
    ),
  );

  Widget _statusCard(
    String title,
    String detail,
    IconData icon,
    Color color, {
    VoidCallback? onTap,
  }) =>
      Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: bikeHubLine),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Row(
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: bikeHubInk,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      detail,
                      style: const TextStyle(
                        color: bikeHubMuted,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );

  Widget _listPage(String title) => ListView(
    padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
    children: [
      Text(
        title,
        style: const TextStyle(
          color: bikeHubInk,
          fontSize: 24,
          fontWeight: FontWeight.w800,
        ),
      ),
      const SizedBox(height: 7),
      Text(_listDescription(), style: const TextStyle(color: bikeHubMuted)),
      const SizedBox(height: 18),
      if (widget.role == DashboardRole.user && title == 'Bookings') ...[
        _bookingCard(
          'Full service',
          'Dec 27 · 10:30 AM',
          'Confirmed',
          Icons.build_circle_outlined,
        ),
        const SizedBox(height: 10),
        _bookingCard(
          'Yamaha MT-15 rental',
          'Jan 03 · 9:00 AM – Jan 05',
          'Upcoming',
          Icons.two_wheeler_rounded,
        ),
      ] else ...[
        _bookingCard(
          widget.role == DashboardRole.mechanic
              ? 'Oil change · Honda Dio'
              : 'New mechanic application',
          widget.role == DashboardRole.mechanic
              ? 'Boudha · Today, 11:00 AM'
              : 'Ramesh Auto Care · Today',
          widget.role == DashboardRole.mechanic ? 'In 45 min' : 'Review',
          Icons.assignment_outlined,
        ),
        const SizedBox(height: 10),
        _bookingCard(
          widget.role == DashboardRole.admin
              ? 'Service feedback'
              : 'Brake inspection · Pulsar',
          widget.role == DashboardRole.admin
              ? 'Customer request · 20 min ago'
              : 'Baneshwor · Today, 2:30 PM',
          'Open',
          Icons.chat_bubble_outline_rounded,
        ),
      ],
      const SizedBox(height: 18),
      _statusCard(
        'You’re all caught up',
        'We’ll show new updates here as they arrive.',
        Icons.task_alt_rounded,
        bikeHubGreen,
      ),
    ],
  );

  String _listDescription() => switch (widget.role) {
    DashboardRole.user => 'Your rides and service appointments in one place.',
    DashboardRole.mechanic => 'Manage your assigned work and customer updates.',
    DashboardRole.admin => 'Review the latest platform activity.',
  };

  Widget _profile() => ListView(
    padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
    children: [
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: bikeHubLine),
        ),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 34,
              backgroundColor: Color(0xFFFFE9E8),
              child: Icon(Icons.person_rounded, color: bikeHubRed, size: 35),
            ),
            const SizedBox(height: 12),
            const Text(
              'Samir Shrestha',
              style: TextStyle(
                color: bikeHubInk,
                fontWeight: FontWeight.w800,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${widget.role.label} · Kathmandu, Nepal',
              style: const TextStyle(color: bikeHubMuted, fontSize: 13),
            ),
          ],
        ),
      ),
      const SizedBox(height: 18),
      ...[
        ('Personal details', Icons.person_outline_rounded),
        ('Saved places', Icons.place_outlined),
        ('Payments', Icons.credit_card_outlined),
        ('Help & support', Icons.help_outline_rounded),
      ].map((row) => _profileRow(row.$1, row.$2)),
      const SizedBox(height: 10),
      _profileRow(
        'Log out',
        Icons.logout_rounded,
        onTap: () => Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const LoginPage()),
          (_) => false,
        ),
      ),
    ],
  );

  Widget _profileRow(String title, IconData icon, {VoidCallback? onTap}) =>
      ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        leading: Icon(icon, color: bikeHubRed),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: bikeHubInk,
          ),
        ),
        trailing: const Icon(Icons.chevron_right_rounded, color: bikeHubMuted),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        tileColor: Colors.white,
      );
}

class UserDashboardPage extends StatelessWidget {
  const UserDashboardPage({super.key});
  @override
  Widget build(BuildContext context) =>
      const DashboardPage(role: DashboardRole.user);
}

class MechanicDashboardPage extends StatelessWidget {
  const MechanicDashboardPage({super.key});
  @override
  Widget build(BuildContext context) =>
      const DashboardPage(role: DashboardRole.mechanic);
}

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});
  @override
  Widget build(BuildContext context) =>
      const DashboardPage(role: DashboardRole.admin);
}
