import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../theme/internly_theme.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 104),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 768),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Main Progress Ring Card
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Color.alphaBlend(
                    InternlyColors.primary.withValues(alpha: 0.05),
                    InternlyColors.surfaceContainerLowest,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: InternlyTheme.level1Shadow,
                ),
                child: Column(
                  children: [
                    SizedBox(
                      width: 192,
                      height: 192,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          CustomPaint(
                            size: const Size(192, 192),
                            painter: _ProgressRingPainter(
                              progress: 0.42,
                              trackColor: InternlyColors.surfaceContainerLow,
                              progressColor: InternlyColors.primary,
                              strokeWidth: 12,
                            ),
                          ),
                          Text(
                            '42%',
                            style: InternlyTextStyles.display.copyWith(
                              color: InternlyColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Day 29 / 70',
                      style: InternlyTextStyles.headlineMd,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Almost halfway there!',
                      style: InternlyTextStyles.bodyMd.copyWith(
                        color: InternlyColors.secondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Metric Grid (2x2)
              const Row(
                children: [
                  Expanded(
                    child: _MetricCard(
                      icon: Icons.school_outlined,
                      value: '12',
                      label: 'Skills learned',
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: _MetricCard(
                      icon: Icons.edit_note,
                      value: '25',
                      label: 'Entries recorded',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Row(
                children: [
                  Expanded(
                    child: _MetricCard(
                      icon: Icons.task_alt,
                      value: '47',
                      label: 'Tasks completed',
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: _MetricCard(
                      icon: Icons.local_fire_department_outlined,
                      value: '8',
                      unit: ' days',
                      label: 'Current streak',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Skill Development Card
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
                    Text(
                      'Skill Development',
                      style: InternlyTextStyles.headlineMd,
                    ),
                    SizedBox(height: 24),
                    _SkillProgressRow(
                      label: 'Technical',
                      percentageText: '80%',
                      progress: 0.80,
                    ),
                    SizedBox(height: 16),
                    _SkillProgressRow(
                      label: 'Communication',
                      percentageText: '60%',
                      progress: 0.60,
                    ),
                    SizedBox(height: 16),
                    _SkillProgressRow(
                      label: 'Teamwork',
                      percentageText: '70%',
                      progress: 0.70,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Ask InternAI Button
              Center(
                child: OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'InternAI: You are on a great 8-day streak! Keep logging your technical milestones.',
                        ),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: InternlyColors.primary,
                    side: const BorderSide(color: InternlyColors.primary),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    shape: const StadiumBorder(),
                    textStyle: InternlyTextStyles.labelMd.copyWith(
                      color: InternlyColors.primary,
                    ),
                  ),
                  icon: const Icon(Icons.auto_awesome, size: 18),
                  label: const Text('Ask InternAI'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.value,
    required this.label,
    this.unit,
  });

  final IconData icon;
  final String value;
  final String? unit;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: InternlyColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
        boxShadow: InternlyTheme.level1Shadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: InternlyColors.primary, size: 24),
          const SizedBox(height: 8),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: value,
                  style: InternlyTextStyles.headlineLg.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (unit != null)
                  TextSpan(
                    text: unit,
                    style: InternlyTextStyles.bodyMd.copyWith(
                      color: InternlyColors.secondary,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: InternlyTextStyles.labelMd.copyWith(
              color: InternlyColors.secondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _SkillProgressRow extends StatelessWidget {
  const _SkillProgressRow({
    required this.label,
    required this.percentageText,
    required this.progress,
  });

  final String label;
  final String percentageText;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: InternlyTextStyles.labelMd.copyWith(
                color: InternlyColors.onSurface,
              ),
            ),
            Text(
              percentageText,
              style: InternlyTextStyles.labelMd.copyWith(
                color: InternlyColors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: InternlyColors.surfaceContainerHigh,
            valueColor: const AlwaysStoppedAnimation<Color>(
              InternlyColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}

class _ProgressRingPainter extends CustomPainter {
  _ProgressRingPainter({
    required this.progress,
    required this.trackColor,
    required this.progressColor,
    required this.strokeWidth,
  });

  final double progress;
  final Color trackColor;
  final Color progressColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final progressPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);

    final sweepAngle = 2 * math.pi * progress;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ProgressRingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.progressColor != progressColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
