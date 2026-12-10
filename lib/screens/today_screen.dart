import 'package:material_ui/material_ui.dart';
import '../theme/internly_theme.dart';

class TodayTaskItem {
  TodayTaskItem({required this.title, required this.isDone});

  final String title;
  bool isDone;
}

class TodayScreen extends StatefulWidget {
  const TodayScreen({
    super.key,
    this.onAddDiaryTap,
    this.showOotd = true,
  });

  final VoidCallback? onAddDiaryTap;
  final bool showOotd;

  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {
  String _selectedMood = 'Great';
  bool _ootdUploaded = false;
  final _newTaskController = TextEditingController();
  final List<TodayTaskItem> _tasks = [
    TodayTaskItem(title: 'Check network connection', isDone: true),
    TodayTaskItem(title: 'Update documentation', isDone: true),
    TodayTaskItem(title: 'Configure new PC', isDone: false),
  ];

  @override
  void dispose() {
    _newTaskController.dispose();
    super.dispose();
  }

  void _addNewTask(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return;
    setState(() {
      _tasks.add(TodayTaskItem(title: trimmed, isDone: false));
      _newTaskController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 768;
    final horizontalMargin = isDesktop ? 40.0 : 20.0;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        horizontalMargin,
        16,
        horizontalMargin,
        104,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Status Card
              _buildStatusCard(),
              SizedBox(height: isDesktop ? 24 : 16),

              // Bento Grid for Date/Mood & Weekly View
              if (isDesktop)
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: _buildDateMoodCard()),
                      const SizedBox(width: 24),
                      Expanded(child: _buildWeeklyViewCard()),
                    ],
                  ),
                )
              else ...[
                _buildDateMoodCard(),
                const SizedBox(height: 16),
                _buildWeeklyViewCard(),
              ],
              SizedBox(height: isDesktop ? 24 : 16),

              // Today's OOTD Card
              if (widget.showOotd) ...[
                _buildOotdCard(),
                SizedBox(height: isDesktop ? 24 : 16),
              ],

              // Today's Tasks Card
              _buildTasksCard(),
              SizedBox(height: isDesktop ? 24 : 16),

              // Action Card ("Add today's diary")
              _buildActionCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: InternlyColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(24),
        boxShadow: InternlyTheme.level1Shadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Internship Day 12 of 70',
                style: InternlyTextStyles.headlineMd,
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: InternlyColors.primary.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  'Active',
                  style: InternlyTextStyles.labelMd.copyWith(
                    color: InternlyColors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: 0.17,
              minHeight: 8,
              backgroundColor: InternlyColors.surfaceContainerHigh,
              valueColor: const AlwaysStoppedAnimation<Color>(
                InternlyColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateMoodCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: InternlyColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(24),
        boxShadow: InternlyTheme.level1Shadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'TODAY',
                style: InternlyTextStyles.labelMd.copyWith(
                  color: InternlyColors.secondary,
                  letterSpacing: 1.0,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                '25 August 2026',
                style: InternlyTextStyles.headlineLg,
              ),
            ],
          ),
          const SizedBox(height: 32),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'How was your day?',
                style: InternlyTextStyles.bodyLg.copyWith(
                  color: InternlyColors.onBackground,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _MoodOptionButton(
                    emoji: '😊',
                    label: 'Great',
                    isSelected: _selectedMood == 'Great',
                    onTap: () => setState(() => _selectedMood = 'Great'),
                  ),
                  const SizedBox(width: 16),
                  _MoodOptionButton(
                    emoji: '😐',
                    label: 'Okay',
                    isSelected: _selectedMood == 'Okay',
                    onTap: () => setState(() => _selectedMood = 'Okay'),
                  ),
                  const SizedBox(width: 16),
                  _MoodOptionButton(
                    emoji: '😞',
                    label: 'Bad',
                    isSelected: _selectedMood == 'Bad',
                    onTap: () => setState(() => _selectedMood = 'Bad'),
                  ),
                ],
              ),
              if (widget.showOotd) ...[
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: InternlyColors.primary.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: InternlyColors.primary.withValues(alpha: 0.20),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: InternlyColors.primary.withValues(alpha: 0.20),
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.auto_awesome,
                          size: 16,
                          color: InternlyColors.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          "AI is analyzing your day... You're doing great!",
                          style: InternlyTextStyles.bodyMd.copyWith(
                            color: InternlyColors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyViewCard() {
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
          const Text('This Week', style: InternlyTextStyles.headlineMd),
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Mon (completed)
                _WeekDayIndicator(
                  dayLabel: 'M',
                  circle: Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      color: InternlyColors.primary,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.check,
                      size: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
                // Tue (partial/active)
                _WeekDayIndicator(
                  dayLabel: 'T',
                  circle: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: InternlyColors.primary.withValues(alpha: 0.20),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: InternlyColors.primary,
                        width: 2,
                      ),
                    ),
                  ),
                ),
                // Wed (Today)
                _WeekDayIndicator(
                  dayLabel: 'W',
                  isToday: true,
                  circle: Column(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: InternlyColors.surface,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: InternlyColors.surfaceDim,
                            width: 2,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: InternlyColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                ),
                // Thu
                _WeekDayIndicator(
                  dayLabel: 'T',
                  circle: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: InternlyColors.surface,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: InternlyColors.surfaceDim,
                        width: 2,
                      ),
                    ),
                  ),
                ),
                // Fri
                _WeekDayIndicator(
                  dayLabel: 'F',
                  circle: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: InternlyColors.surface,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: InternlyColors.surfaceDim,
                        width: 2,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOotdCard() {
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
          const Text("Today's OOTD", style: InternlyTextStyles.headlineMd),
          const SizedBox(height: 16),
          InkWell(
            onTap: () {
              setState(() {
                _ootdUploaded = !_ootdUploaded;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    _ootdUploaded
                        ? 'Work outfit photo attached for today!'
                        : 'Work outfit photo cleared.',
                  ),
                ),
              );
            },
            borderRadius: BorderRadius.circular(12),
            child: CustomPaint(
              painter: _DashedBorderPainter(
                color: InternlyColors.outlineVariant,
                radius: 12,
              ),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: InternlyColors.primary.withValues(alpha: 0.10),
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        _ootdUploaded
                            ? Icons.check_circle_outline
                            : Icons.photo_camera_outlined,
                        color: InternlyColors.primary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _ootdUploaded
                          ? 'Outfit uploaded (Tap to change)'
                          : 'Upload work outfit',
                      style: InternlyTextStyles.bodyMd.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Document your professional look.',
            style: InternlyTextStyles.bodyMd.copyWith(
              color: InternlyColors.secondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTasksCard() {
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
          const Text("Today's Tasks", style: InternlyTextStyles.headlineMd),
          const SizedBox(height: 16),
          for (final task in _tasks)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {
                  setState(() {
                    task.isDone = !task.isDone;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 20,
                        height: 20,
                        child: Checkbox(
                          value: task.isDone,
                          activeColor: InternlyColors.primary,
                          side: const BorderSide(
                            color: InternlyColors.outlineVariant,
                            width: 2,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                          onChanged: (value) {
                            setState(() {
                              task.isDone = value ?? false;
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          task.title,
                          style: InternlyTextStyles.bodyMd.copyWith(
                            color: task.isDone
                                ? InternlyColors.secondary
                                : InternlyColors.onBackground,
                            decoration: task.isDone
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          const SizedBox(height: 8),
          CustomPaint(
            painter: _DashedBorderPainter(
              color: InternlyColors.outlineVariant,
              radius: 12,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Row(
                children: [
                  const Icon(
                    Icons.add,
                    size: 20,
                    color: InternlyColors.secondary,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _newTaskController,
                      style: InternlyTextStyles.bodyMd,
                      onSubmitted: _addNewTask,
                      decoration: InputDecoration(
                        hintText: 'Add new task...',
                        hintStyle: InternlyTextStyles.bodyMd.copyWith(
                          color: InternlyColors.secondary,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 10,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard() {
    return Material(
      color: InternlyColors.primary,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: widget.onAddDiaryTap,
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: InternlyColors.onPrimary.withValues(alpha: 0.20),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.edit_document,
                  color: InternlyColors.onPrimary,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "Add today's diary",
                style: InternlyTextStyles.headlineMd.copyWith(
                  color: InternlyColors.onPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MoodOptionButton extends StatelessWidget {
  const _MoodOptionButton({
    required this.emoji,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String emoji;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? InternlyColors.primaryContainer
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 8),
            Text(
              label,
              style: InternlyTextStyles.labelMd.copyWith(
                color: isSelected
                    ? InternlyColors.onPrimaryContainer
                    : InternlyColors.secondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeekDayIndicator extends StatelessWidget {
  const _WeekDayIndicator({
    required this.dayLabel,
    required this.circle,
    this.isToday = false,
  });

  final String dayLabel;
  final Widget circle;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          dayLabel,
          style: InternlyTextStyles.labelMd.copyWith(
            color: isToday ? InternlyColors.primary : InternlyColors.secondary,
            fontWeight: isToday ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        const SizedBox(height: 12),
        circle,
      ],
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  _DashedBorderPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    final path = Path()..addRRect(rrect);

    const dashWidth = 6.0;
    const dashSpace = 4.0;
    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final next = (distance + dashWidth).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.radius != radius;
  }
}
