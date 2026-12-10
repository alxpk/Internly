import 'package:material_ui/material_ui.dart';
import '../theme/internly_theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    this.onSignOut,
  });

  final VoidCallback? onSignOut;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _darkMode = false;
  bool _weeklyReport = true;

  static const String _avatarUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuDUTKag__i6qbnXZcEL51NOghIaREImYr6fj5WMe4iLNHtY9L0DsIfy_7SfRruwp5dpu_w3RzBqt9maBNOklOwZuh4ARLj0NBH-8mV1LTy_81wNMWiT3cwSgbvFVrhO2ldrrlwwzdvMXiHTcapO5ySUx-B_xBPlkgqn_PB-WT7agw-KYfzpj9KXzMWqMB3i7heKP2XemH-2FMvAgouT_x8b1Om2DbGOB1rVD1AKyyShijIbKJZQsQ1K';

  void _handleSignOut() {
    if (widget.onSignOut != null) {
      widget.onSignOut!();
      return;
    }
    Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 900;
    final horizontalMargin = isDesktop ? 40.0 : 20.0;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        horizontalMargin,
        24,
        horizontalMargin,
        isDesktop ? 40 : 104,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Profile Header Card
              _buildProfileHeaderCard(isDesktop),
              const SizedBox(height: 24),

              // Responsive Grid (8 cols left / 4 cols right on desktop)
              if (isDesktop)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 8,
                      child: _buildInternshipDetailsCard(isDesktop),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      flex: 4,
                      child: _buildRightColumn(isDesktop),
                    ),
                  ],
                )
              else ...[
                _buildInternshipDetailsCard(isDesktop),
                const SizedBox(height: 24),
                _buildRightColumn(isDesktop),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeaderCard(bool isDesktop) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: InternlyColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(24),
        boxShadow: InternlyTheme.level1Shadow,
      ),
      child: Flex(
        direction: isDesktop ? Axis.horizontal : Axis.vertical,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Avatar
          Container(
            width: 128,
            height: 128,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: InternlyColors.surfaceContainerLow,
                width: 4,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: ClipOval(
              child: Image.network(
                _avatarUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: InternlyColors.primaryFixed,
                    alignment: Alignment.center,
                    child: Text(
                      'A',
                      style: InternlyTextStyles.display.copyWith(
                        color: InternlyColors.onPrimaryFixedVariant,
                        fontSize: 44,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(width: isDesktop ? 24 : 0, height: isDesktop ? 0 : 24),

          // Name, Role & Badges
          if (isDesktop)
            Expanded(child: _buildProfileHeaderInfo(isDesktop))
          else
            _buildProfileHeaderInfo(isDesktop),

          // Desktop Edit Profile Button
          if (isDesktop)
            FilledButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Edit Profile')),
                );
              },
              style: FilledButton.styleFrom(
                backgroundColor: InternlyColors.primaryButton,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: InternlyTextStyles.labelMd.copyWith(
                  color: Colors.white,
                ),
              ),
              icon: const Icon(Icons.edit_outlined, size: 16),
              label: const Text('Edit Profile'),
            ),
        ],
      ),
    );
  }

  Widget _buildProfileHeaderInfo(bool isDesktop) {
    return Column(
      crossAxisAlignment: isDesktop
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        Text(
          'Aleff',
          style: isDesktop
              ? InternlyTextStyles.display
              : InternlyTextStyles.displayMobile,
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.work_outline,
              size: 16,
              color: InternlyColors.secondary,
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                'IT Support Intern at TechCorp',
                style: InternlyTextStyles.bodyLg.copyWith(
                  color: InternlyColors.secondary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: isDesktop ? WrapAlignment.start : WrapAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: InternlyColors.primaryFixed,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                'Active Internship',
                style: InternlyTextStyles.labelMd.copyWith(
                  color: InternlyColors.onPrimaryFixedVariant,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: InternlyColors.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                'Remote',
                style: InternlyTextStyles.labelMd.copyWith(
                  color: InternlyColors.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInternshipDetailsCard(bool isDesktop) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: InternlyColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(24),
        boxShadow: InternlyTheme.level1Shadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.assignment_outlined,
                color: InternlyColors.primary,
                size: 22,
              ),
              SizedBox(width: 8),
              Text('Internship Details', style: InternlyTextStyles.headlineMd),
            ],
          ),
          const SizedBox(height: 24),
          if (isDesktop) ...[
            const Row(
              children: [
                Expanded(
                  child: _DetailBox(
                    label: 'Start Date',
                    value: 'September 1, 2023',
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: _DetailBox(
                    label: 'Expected End Date',
                    value: 'May 31, 2024',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Row(
              children: [
                Expanded(
                  child: _DetailBox(
                    label: 'Supervisor',
                    value: 'Jane Doe',
                    icon: Icons.person_outline,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: _DetailBox(
                    label: 'Department',
                    value: 'Information Technology',
                    icon: Icons.lan_outlined,
                  ),
                ),
              ],
            ),
          ] else ...[
            const _DetailBox(label: 'Start Date', value: 'September 1, 2023'),
            const SizedBox(height: 16),
            const _DetailBox(
              label: 'Expected End Date',
              value: 'May 31, 2024',
            ),
            const SizedBox(height: 16),
            const _DetailBox(
              label: 'Supervisor',
              value: 'Jane Doe',
              icon: Icons.person_outline,
            ),
            const SizedBox(height: 16),
            const _DetailBox(
              label: 'Department',
              value: 'Information Technology',
              icon: Icons.lan_outlined,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRightColumn(bool isDesktop) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Account Settings Card
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: InternlyColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(24),
            boxShadow: InternlyTheme.level1Shadow,
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Account', style: InternlyTextStyles.headlineMd),
              SizedBox(height: 16),
              _AccountItemRow(
                icon: Icons.mail_outline,
                label: 'Email & Password',
              ),
              SizedBox(height: 8),
              _AccountItemRow(
                icon: Icons.notifications_none,
                label: 'Notifications',
              ),
              SizedBox(height: 8),
              _AccountItemRow(
                icon: Icons.lock_outline,
                label: 'Privacy & Security',
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Preferences Card
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: InternlyColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(24),
            boxShadow: InternlyTheme.level1Shadow,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Preferences', style: InternlyTextStyles.headlineMd),
              const SizedBox(height: 16),
              _PreferenceToggleRow(
                title: 'Dark Mode',
                subtitle: 'System default',
                value: _darkMode,
                onChanged: (value) => setState(() => _darkMode = value),
              ),
              const SizedBox(height: 16),
              _PreferenceToggleRow(
                title: 'Weekly Report',
                subtitle: 'Receive email summaries',
                value: _weeklyReport,
                onChanged: (value) => setState(() => _weeklyReport = value),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Mobile Edit Profile Button
        if (!isDesktop) ...[
          FilledButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Edit Profile')),
              );
            },
            style: FilledButton.styleFrom(
              backgroundColor: InternlyColors.primaryButton,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              textStyle: InternlyTextStyles.labelMd.copyWith(
                color: Colors.white,
              ),
            ),
            icon: const Icon(Icons.edit_outlined, size: 16),
            label: const Text('Edit Profile'),
          ),
          const SizedBox(height: 16),
        ],

        // Sign Out Button
        Align(
          alignment: isDesktop ? Alignment.center : Alignment.center,
          child: SizedBox(
            width: isDesktop ? null : double.infinity,
            child: OutlinedButton(
              onPressed: _handleSignOut,
              style: OutlinedButton.styleFrom(
                foregroundColor: InternlyColors.primaryButton,
                side: const BorderSide(color: InternlyColors.primaryButton),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: InternlyTextStyles.labelMd.copyWith(
                  color: InternlyColors.primaryButton,
                ),
              ),
              child: const Text('Sign Out'),
            ),
          ),
        ),
      ],
    );
  }
}

class _DetailBox extends StatelessWidget {
  const _DetailBox({
    required this.label,
    required this.value,
    this.icon,
  });

  final String label;
  final String value;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: InternlyColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: InternlyColors.surfaceVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: InternlyTextStyles.labelMd.copyWith(
              color: InternlyColors.secondary,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: 16, color: InternlyColors.secondary),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  value,
                  style: InternlyTextStyles.bodyLg.copyWith(
                    color: InternlyColors.onSurface,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AccountItemRow extends StatelessWidget {
  const _AccountItemRow({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Icon(icon, size: 20, color: InternlyColors.secondary),
            const SizedBox(width: 12),
            Expanded(
              child: Text(label, style: InternlyTextStyles.bodyMd),
            ),
            const Icon(
              Icons.chevron_right,
              size: 18,
              color: InternlyColors.secondary,
            ),
          ],
        ),
      ),
    );
  }
}

class _PreferenceToggleRow extends StatelessWidget {
  const _PreferenceToggleRow({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: InternlyTextStyles.bodyMd.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: InternlyTextStyles.labelMd.copyWith(
                  color: InternlyColors.secondary,
                ),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () => onChanged(!value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 48,
            height: 24,
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: value
                  ? InternlyColors.primary
                  : InternlyColors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(999),
            ),
            alignment: value ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              width: 20,
              height: 20,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
