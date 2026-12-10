import 'package:material_ui/material_ui.dart';
import '../theme/internly_theme.dart';

class JournalLogEntry {
  const JournalLogEntry({
    required this.dayOfWeek,
    required this.dateText,
    required this.title,
    required this.status,
    required this.description,
    required this.duration,
    required this.category,
    required this.location,
    required this.supervisor,
  });

  final String dayOfWeek;
  final String dateText;
  final String title;
  final String status;
  final String description;
  final String duration;
  final String category;
  final String location;
  final String supervisor;

  static const JournalLogEntry defaultEntry = JournalLogEntry(
    dayOfWeek: 'WEDNESDAY',
    dateText: 'August 26, 2026',
    title: 'Database maintenance',
    status: 'Completed',
    description:
        'Optimized query performance and managed user permissions for the development environment. Resolved several indexing issues that were causing bottlenecks during peak load times. Documented the new access control list procedures for the incoming cohort.',
    duration: '8 hours',
    category: 'Technical',
    location: 'Remote',
    supervisor: 'Dr. J. Smith',
  );
}

class JournalDetailScreen extends StatelessWidget {
  const JournalDetailScreen({
    super.key,
    this.entry = JournalLogEntry.defaultEntry,
    this.onEditTap,
  });

  final JournalLogEntry entry;
  final VoidCallback? onEditTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: InternlyColors.backgroundLevel0,
      appBar: AppBar(
        backgroundColor: InternlyColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.arrow_back, color: InternlyColors.primary),
          tooltip: 'Go back',
        ),
        centerTitle: true,
        title: const Text(
          'Journal Entry',
          style: InternlyTextStyles.headlineMd,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 80),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 512),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Header Section
                  Column(
                    children: [
                      Text(
                        entry.dayOfWeek.toUpperCase(),
                        style: InternlyTextStyles.labelMd.copyWith(
                          color: InternlyColors.secondary,
                          letterSpacing: 1.0,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        entry.dateText,
                        textAlign: TextAlign.center,
                        style: InternlyTextStyles.displayMobile,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Main Content Card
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
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                entry.title,
                                style: InternlyTextStyles.headlineLg,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: InternlyColors.primaryFixed,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                entry.status,
                                style: InternlyTextStyles.labelMd.copyWith(
                                  color: InternlyColors.onPrimaryFixed,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          entry.description,
                          style: InternlyTextStyles.bodyLg.copyWith(
                            height: 1.6,
                            color: InternlyColors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Divider(
                          color: InternlyColors.outlineVariant.withValues(
                            alpha: 0.50,
                          ),
                          height: 1,
                        ),
                        const SizedBox(height: 16),

                        // Metadata 2x2 grid
                        Row(
                          children: [
                            Expanded(
                              child: _MetadataItem(
                                icon: Icons.schedule,
                                label: 'Duration',
                                value: entry.duration,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _MetadataItem(
                                icon: Icons.category_outlined,
                                label: 'Category',
                                value: entry.category,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: _MetadataItem(
                                icon: Icons.location_on_outlined,
                                label: 'Location',
                                value: entry.location,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _MetadataItem(
                                icon: Icons.person_outline,
                                label: 'Supervisor',
                                value: entry.supervisor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Action Buttons
                  FilledButton.icon(
                    onPressed:
                        onEditTap ??
                        () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Opening entry editor...'),
                            ),
                          );
                        },
                    style: FilledButton.styleFrom(
                      backgroundColor: InternlyColors.primaryButton,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      textStyle: InternlyTextStyles.labelMd.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    label: const Text('Edit Entry'),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Journal entry exported!'),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: InternlyColors.primaryButton,
                      side: const BorderSide(
                        color: InternlyColors.primaryButton,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      textStyle: InternlyTextStyles.labelMd.copyWith(
                        color: InternlyColors.primaryButton,
                      ),
                    ),
                    icon: const Icon(Icons.ios_share, size: 18),
                    label: const Text('Share / Export'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MetadataItem extends StatelessWidget {
  const _MetadataItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(icon, size: 20, color: InternlyColors.secondary),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: InternlyTextStyles.labelMd.copyWith(
                  color: InternlyColors.secondary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: InternlyTextStyles.bodyMd.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
