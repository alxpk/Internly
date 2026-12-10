import 'package:material_ui/material_ui.dart';
import '../theme/internly_theme.dart';
import 'journal_detail_screen.dart';

class JournalCalendarScreen extends StatefulWidget {
  const JournalCalendarScreen({super.key});

  @override
  State<JournalCalendarScreen> createState() => _JournalCalendarScreenState();
}

class _JournalCalendarScreenState extends State<JournalCalendarScreen> {
  int _selectedDay = 26;

  static const Set<int> _loggedDays = {24, 25, 26, 27};

  static const Map<int, JournalLogEntry> _entriesByDay = {
    26: JournalLogEntry.defaultEntry,
    25: JournalLogEntry(
      dayOfWeek: 'TUESDAY',
      dateText: 'August 25, 2026',
      title: 'Printer configuration',
      status: 'Completed',
      description:
          'Configured network printers across the 3rd floor office wing, updated print server drivers, and resolved IP conflict issues for shared department queues.',
      duration: '8 hours',
      category: 'IT Support',
      location: 'On-site',
      supervisor: 'Dr. J. Smith',
    ),
    24: JournalLogEntry(
      dayOfWeek: 'MONDAY',
      dateText: 'August 24, 2026',
      title: 'Network diagnostics & workstation setup',
      status: 'Completed',
      description:
          'Assisted senior systems engineer with VLAN port verification and prepared three new developer workstations with standard security policies.',
      duration: '8 hours',
      category: 'Infrastructure',
      location: 'On-site',
      supervisor: 'Dr. J. Smith',
    ),
    27: JournalLogEntry(
      dayOfWeek: 'THURSDAY',
      dateText: 'August 27, 2026',
      title: 'Documentation & ticket triage',
      status: 'Completed',
      description:
          'Updated internal knowledge base articles for VPN troubleshooting and closed 14 Tier-1 helpdesk tickets.',
      duration: '8 hours',
      category: 'Technical',
      location: 'Remote',
      supervisor: 'Dr. J. Smith',
    ),
  };

  void _openEntry(JournalLogEntry entry) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => JournalDetailScreen(entry: entry),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 768;

    final calendarCells = <_CalendarCellData>[
      // July overflow
      for (final day in [26, 27, 28, 29, 30, 31])
        _CalendarCellData(day: day, isCurrentMonth: false),
      // August 1..31
      for (int day = 1; day <= 31; day++)
        _CalendarCellData(
          day: day,
          isCurrentMonth: true,
          hasEntry: _loggedDays.contains(day),
        ),
      // September overflow
      for (final day in [1, 2, 3, 4, 5])
        _CalendarCellData(day: day, isCurrentMonth: false),
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        20,
        isDesktop ? 40 : 24,
        20,
        104,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 768),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Month Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'AUGUST 2026',
                    style: InternlyTextStyles.headlineLg.copyWith(
                      color: InternlyColors.primary,
                      letterSpacing: 1.2,
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        tooltip: 'Previous month',
                        icon: const Icon(
                          Icons.chevron_left,
                          color: InternlyColors.onSurface,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        tooltip: 'Next month',
                        icon: const Icon(
                          Icons.chevron_right,
                          color: InternlyColors.onSurface,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Calendar Grid Card
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: InternlyColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: InternlyTheme.level1Shadow,
                ),
                child: Column(
                  children: [
                    // Weekday Headers
                    Row(
                      children: [
                        for (final label in ['S', 'M', 'T', 'W', 'T', 'F', 'S'])
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Text(
                                label,
                                textAlign: TextAlign.center,
                                style: InternlyTextStyles.labelMd.copyWith(
                                  color: InternlyColors.secondary,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // 6 rows of 7 days
                    for (int row = 0; row < 6; row++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          children: [
                            for (int col = 0; col < 7; col++)
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                  ),
                                  child: _buildDayCell(
                                    calendarCells[row * 7 + col],
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Recent Activity
              const Text(
                'Recent Activity',
                style: InternlyTextStyles.headlineMd,
              ),
              const SizedBox(height: 16),
              _RecentActivityTile(
                dateLabel: 'Aug 26',
                title: 'Database maintenance',
                onTap: () => _openEntry(_entriesByDay[26]!),
              ),
              const SizedBox(height: 12),
              _RecentActivityTile(
                dateLabel: 'Aug 25',
                title: 'Printer configuration',
                onTap: () => _openEntry(_entriesByDay[25]!),
              ),
              const SizedBox(height: 32),

              // Export Button
              FilledButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Generating university PDF logbook report...',
                      ),
                    ),
                  );
                },
                style: FilledButton.styleFrom(
                  backgroundColor: InternlyColors.primary,
                  foregroundColor: InternlyColors.onPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.picture_as_pdf_outlined, size: 20),
                label: Text(
                  'EXPORT FOR UNIVERSITY',
                  style: InternlyTextStyles.labelMd.copyWith(
                    color: InternlyColors.onPrimary,
                    letterSpacing: 1.0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDayCell(_CalendarCellData cell) {
    final isSelected = cell.isCurrentMonth && cell.day == _selectedDay;

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: cell.isCurrentMonth
          ? () {
              setState(() {
                _selectedDay = cell.day;
              });
              final entry = _entriesByDay[cell.day];
              if (entry != null) {
                _openEntry(entry);
              }
            }
          : null,
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: isSelected ? InternlyColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${cell.day}',
              style: InternlyTextStyles.bodyMd.copyWith(
                color: !cell.isCurrentMonth
                    ? InternlyColors.secondary.withValues(alpha: 0.50)
                    : isSelected
                    ? InternlyColors.onPrimary
                    : InternlyColors.onSurface,
              ),
            ),
            if (cell.hasEntry) ...[
              const SizedBox(height: 4),
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: isSelected
                      ? InternlyColors.onPrimary
                      : InternlyColors.primaryButton,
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

class _CalendarCellData {
  const _CalendarCellData({
    required this.day,
    required this.isCurrentMonth,
    this.hasEntry = false,
  });

  final int day;
  final bool isCurrentMonth;
  final bool hasEntry;
}

class _RecentActivityTile extends StatelessWidget {
  const _RecentActivityTile({
    required this.dateLabel,
    required this.title,
    required this.onTap,
  });

  final String dateLabel;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: InternlyColors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dateLabel,
                    style: InternlyTextStyles.labelMd.copyWith(
                      color: InternlyColors.secondary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    title,
                    style: InternlyTextStyles.bodyMd.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const Icon(
                Icons.chevron_right,
                color: InternlyColors.secondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
