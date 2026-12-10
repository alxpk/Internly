import 'package:material_ui/material_ui.dart';
import '../theme/internly_theme.dart';
import 'journal_calendar_screen.dart';
import 'journal_detail_screen.dart';
import 'profile_screen.dart';
import 'progress_screen.dart';
import 'quick_diary_screen.dart';
import 'today_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({
    super.key,
    this.initialIndex = 0,
  });

  final int initialIndex;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  late int _currentIndex;
  bool _showOotdOnToday = true;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  void _selectTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  String get _mobileHeaderTitle {
    return switch (_currentIndex) {
      0 => 'Good morning, Aleff 👋',
      1 => 'Internly',
      2 => 'Good morning, Aleff 👋',
      3 => 'Your Internship',
      4 => 'Profile',
      _ => 'Internly',
    };
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 900;

    final pages = <Widget>[
      TodayScreen(
        showOotd: _showOotdOnToday,
        onAddDiaryTap: () => _selectTab(2),
      ),
      const JournalCalendarScreen(),
      QuickDiaryScreen(
        onSaved: () => _selectTab(1),
      ),
      const ProgressScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: InternlyColors.backgroundLevel0,
      drawer: _buildDrawer(),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(isDesktop ? 72 : 56),
        child: isDesktop ? _buildDesktopTopNav() : _buildMobileAppBar(),
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: isDesktop ? null : _buildMobileBottomNav(),
    );
  }

  Widget _buildMobileAppBar() {
    final isProfile = _currentIndex == 4;
    final isJournal = _currentIndex == 1;

    return Container(
      decoration: BoxDecoration(
        color: InternlyColors.background,
        boxShadow: isJournal ? InternlyTheme.level1Shadow : null,
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (!isProfile)
                IconButton(
                  onPressed: () => _scaffoldKey.currentState?.openDrawer(),
                  tooltip: 'Menu',
                  icon: const Icon(Icons.menu, color: InternlyColors.primary),
                ),
              Expanded(
                child: Text(
                  _mobileHeaderTitle,
                  textAlign: isProfile ? TextAlign.left : TextAlign.center,
                  style: isJournal
                      ? InternlyTextStyles.displayMobile.copyWith(
                          color: InternlyColors.primary,
                        )
                      : InternlyTextStyles.headlineMd.copyWith(
                          color: isProfile
                              ? InternlyColors.primary
                              : InternlyColors.onBackground,
                          fontWeight: FontWeight.w700,
                        ),
                ),
              ),
              IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'All caught up! Remember to log today\'s entry.',
                      ),
                    ),
                  );
                },
                tooltip: isProfile ? 'Settings' : 'Notifications',
                icon: Icon(
                  isProfile
                      ? Icons.settings_outlined
                      : Icons.notifications_none,
                  color: InternlyColors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopTopNav() {
    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 40),
      decoration: const BoxDecoration(
        color: InternlyColors.surfaceContainerLowest,
        border: Border(
          bottom: BorderSide(color: InternlyColors.surfaceVariant),
        ),
        boxShadow: InternlyTheme.level1Shadow,
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => _scaffoldKey.currentState?.openDrawer(),
                      tooltip: 'Menu',
                      icon: const Icon(
                        Icons.menu,
                        color: InternlyColors.primary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Internly',
                      style: InternlyTextStyles.display.copyWith(
                        color: InternlyColors.primary,
                      ),
                    ),
                    const SizedBox(width: 24),
                    _DesktopNavButton(
                      icon: Icons.today,
                      label: 'Today',
                      isSelected: _currentIndex == 0,
                      onTap: () => _selectTab(0),
                    ),
                    const SizedBox(width: 8),
                    _DesktopNavButton(
                      icon: Icons.auto_stories,
                      label: 'Diary',
                      isSelected: _currentIndex == 1,
                      onTap: () => _selectTab(1),
                    ),
                    const SizedBox(width: 8),
                    _DesktopNavButton(
                      icon: Icons.leaderboard,
                      label: 'Progress',
                      isSelected: _currentIndex == 3,
                      onTap: () => _selectTab(3),
                    ),
                    const SizedBox(width: 8),
                    _DesktopNavButton(
                      icon: Icons.person,
                      label: 'Profile',
                      isSelected: _currentIndex == 4,
                      onTap: () => _selectTab(4),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Row(
              children: [
                FilledButton.icon(
                  onPressed: () => _selectTab(2),
                  style: FilledButton.styleFrom(
                    backgroundColor: InternlyColors.primary,
                    foregroundColor: InternlyColors.onPrimary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    textStyle: InternlyTextStyles.labelMd.copyWith(
                      color: InternlyColors.onPrimary,
                    ),
                  ),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('New Entry'),
                ),
                const SizedBox(width: 12),
                IconButton(
                  onPressed: () {},
                  tooltip: 'Notifications',
                  icon: const Icon(
                    Icons.notifications_none,
                    color: InternlyColors.primary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileBottomNav() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: const BoxDecoration(
        color: InternlyColors.surfaceContainerLowest,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
        boxShadow: InternlyTheme.bottomNavShadow,
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 56,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _BottomNavItem(
                icon: Icons.today,
                label: 'Today',
                isSelected: _currentIndex == 0,
                onTap: () => _selectTab(0),
              ),
              _BottomNavItem(
                icon: Icons.auto_stories,
                label: 'Diary',
                isSelected: _currentIndex == 1,
                onTap: () => _selectTab(1),
              ),
              _BottomNavItem(
                icon: Icons.add_circle,
                label: 'Add',
                isCenterAction: true,
                isSelected: _currentIndex == 2,
                onTap: () => _selectTab(2),
              ),
              _BottomNavItem(
                icon: Icons.leaderboard,
                label: 'Progress',
                isSelected: _currentIndex == 3,
                onTap: () => _selectTab(3),
              ),
              _BottomNavItem(
                icon: Icons.person,
                label: 'Profile',
                isSelected: _currentIndex == 4,
                onTap: () => _selectTab(4),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: InternlyColors.surface,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Internly',
              style: InternlyTextStyles.displayMobile.copyWith(
                color: InternlyColors.primary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Document Your Journey',
              style: InternlyTextStyles.bodyMd.copyWith(
                color: InternlyColors.secondary,
              ),
            ),
            const SizedBox(height: 24),
            ListTile(
              leading: const Icon(Icons.today, color: InternlyColors.primary),
              title: const Text('Today (with OOTD)'),
              selected: _currentIndex == 0 && _showOotdOnToday,
              onTap: () {
                Navigator.of(context).pop();
                setState(() {
                  _showOotdOnToday = true;
                  _currentIndex = 0;
                });
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.today_outlined,
                color: InternlyColors.primary,
              ),
              title: const Text('Today (Standard)'),
              selected: _currentIndex == 0 && !_showOotdOnToday,
              onTap: () {
                Navigator.of(context).pop();
                setState(() {
                  _showOotdOnToday = false;
                  _currentIndex = 0;
                });
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.auto_stories,
                color: InternlyColors.primary,
              ),
              title: const Text('Journal Calendar'),
              selected: _currentIndex == 1,
              onTap: () {
                Navigator.of(context).pop();
                _selectTab(1);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.article_outlined,
                color: InternlyColors.primary,
              ),
              title: const Text('Journal Log Detail'),
              onTap: () {
                Navigator.of(context).pop();
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => const JournalDetailScreen(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.add_circle_outline,
                color: InternlyColors.primary,
              ),
              title: const Text("Today's Diary (Quick Entry)"),
              selected: _currentIndex == 2,
              onTap: () {
                Navigator.of(context).pop();
                _selectTab(2);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.leaderboard_outlined,
                color: InternlyColors.primary,
              ),
              title: const Text('Progress & Analytics'),
              selected: _currentIndex == 3,
              onTap: () {
                Navigator.of(context).pop();
                _selectTab(3);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.person_outline,
                color: InternlyColors.primary,
              ),
              title: const Text('Profile'),
              selected: _currentIndex == 4,
              onTap: () {
                Navigator.of(context).pop();
                _selectTab(4);
              },
            ),
            const Divider(height: 32),
            ListTile(
              leading: const Icon(
                Icons.logout,
                color: InternlyColors.secondary,
              ),
              title: const Text('Back to Landing Page'),
              onTap: () {
                Navigator.of(context).pop();
                Navigator.of(
                  context,
                ).pushNamedAndRemoveUntil('/', (route) => false);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DesktopNavButton extends StatelessWidget {
  const _DesktopNavButton({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? InternlyColors.surfaceContainerLow
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected
                  ? InternlyColors.primary
                  : InternlyColors.secondary,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: InternlyTextStyles.labelMd.copyWith(
                color: isSelected
                    ? InternlyColors.primary
                    : InternlyColors.secondary,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  const _BottomNavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.isCenterAction = false,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isCenterAction;

  @override
  Widget build(BuildContext context) {
    final color = isSelected
        ? InternlyColors.primary
        : InternlyColors.secondary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: SizedBox(
        width: 56,
        height: 56,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: isCenterAction ? 26 : 22,
              color: color,
            ),
            if (!isCenterAction && isSelected) ...[
              const SizedBox(height: 2),
              Text(
                label,
                style: InternlyTextStyles.labelMd.copyWith(
                  color: color,
                  fontSize: 11,
                  height: 1.1,
                ),
              ),
            ] else if (isCenterAction && isSelected) ...[
              const SizedBox(height: 2),
              Container(
                width: 4,
                height: 4,
                decoration: const BoxDecoration(
                  color: InternlyColors.primary,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
