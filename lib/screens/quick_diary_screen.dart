import 'package:material_ui/material_ui.dart';
import '../theme/internly_theme.dart';

class QuickDiaryScreen extends StatefulWidget {
  const QuickDiaryScreen({
    super.key,
    this.onSaved,
  });

  final VoidCallback? onSaved;

  @override
  State<QuickDiaryScreen> createState() => _QuickDiaryScreenState();
}

class _QuickDiaryScreenState extends State<QuickDiaryScreen> {
  final _workDoneController = TextEditingController();
  final _learningsController = TextEditingController();
  final _challengesController = TextEditingController();

  int _selectedMoodIndex = 2; // 😐 selected by default
  int _rating = 4; // 4 of 5 stars selected by default
  bool _hasUploadedPhoto = false;

  static const List<String> _moodEmojis = ['😫', '😕', '😐', '🙂', '😆'];

  @override
  void dispose() {
    _workDoneController.dispose();
    _learningsController.dispose();
    _challengesController.dispose();
    super.dispose();
  }

  void _handleSave() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Today's diary entry saved!")),
    );
    widget.onSaved?.call();
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 768;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        20,
        16,
        20,
        isDesktop ? 40 : 104,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 768),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              const SizedBox(height: 8),
              const Text(
                "Today's Diary",
                style: InternlyTextStyles.displayMobile,
              ),
              const SizedBox(height: 4),
              Text(
                'Take a moment to reflect on your day.',
                style: InternlyTextStyles.bodyMd.copyWith(
                  color: InternlyColors.secondary,
                ),
              ),
              const SizedBox(height: 24),

              // Question 1
              _DiaryQuestionField(
                label: 'What did you work on?',
                hintText: 'Helped troubleshoot office Wi-Fi...',
                controller: _workDoneController,
              ),
              const SizedBox(height: 24),

              // Question 2
              _DiaryQuestionField(
                label: 'What did you learn?',
                hintText: 'Learned how to configure...',
                controller: _learningsController,
              ),
              const SizedBox(height: 24),

              // Question 3
              _DiaryQuestionField(
                label: 'Any challenges?',
                hintText: 'Had difficulty identifying...',
                controller: _challengesController,
              ),
              const SizedBox(height: 24),

              // Work Photos
              const Text('Work Photos', style: InternlyTextStyles.labelMd),
              const SizedBox(height: 8),
              InkWell(
                onTap: () {
                  setState(() {
                    _hasUploadedPhoto = !_hasUploadedPhoto;
                  });
                },
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: InternlyColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: InternlyColors.outlineVariant,
                      width: 1.5,
                    ),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        _hasUploadedPhoto
                            ? Icons.check_circle_outline
                            : Icons.add_a_photo_outlined,
                        size: 28,
                        color: InternlyColors.primary,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _hasUploadedPhoto
                            ? 'Work image attached (Tap to change)'
                            : 'Upload work image',
                        style: InternlyTextStyles.labelMd.copyWith(
                          color: InternlyColors.secondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Showcase your progress or daily achievements.',
                style: InternlyTextStyles.labelMd.copyWith(
                  color: InternlyColors.secondary,
                ),
              ),
              const SizedBox(height: 24),

              // Mood Picker & Rating
              if (isDesktop)
                Row(
                  children: [
                    Expanded(child: _buildMoodPickerCard()),
                    const SizedBox(width: 24),
                    Expanded(child: _buildRatingCard()),
                  ],
                )
              else ...[
                _buildMoodPickerCard(),
                const SizedBox(height: 16),
                _buildRatingCard(),
              ],
              const SizedBox(height: 24),

              // Action Area
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: FilledButton(
                        onPressed: _handleSave,
                        style: FilledButton.styleFrom(
                          backgroundColor: InternlyColors.primary,
                          foregroundColor: InternlyColors.onPrimary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          textStyle: InternlyTextStyles.labelMd.copyWith(
                            color: InternlyColors.onPrimary,
                          ),
                        ),
                        child: const Text('Save Entry'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  SizedBox(
                    width: 48,
                    height: 48,
                    child: OutlinedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Voice-to-text dictation ready...'),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        foregroundColor: InternlyColors.primary,
                        side: const BorderSide(color: InternlyColors.primary),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Icon(Icons.mic_none_outlined),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMoodPickerCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: InternlyColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: InternlyColors.surfaceContainer),
        boxShadow: InternlyTheme.level1Shadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('How are you feeling?', style: InternlyTextStyles.labelMd),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (int i = 0; i < _moodEmojis.length; i++)
                InkWell(
                  onTap: () => setState(() => _selectedMoodIndex = i),
                  customBorder: const CircleBorder(),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: _selectedMoodIndex == i
                          ? InternlyColors.surfaceVariant
                          : Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Opacity(
                      opacity: _selectedMoodIndex == i ? 1.0 : 0.5,
                      child: Text(
                        _moodEmojis[i],
                        style: const TextStyle(fontSize: 22),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRatingCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: InternlyColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: InternlyColors.surfaceContainer),
        boxShadow: InternlyTheme.level1Shadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Rate your day', style: InternlyTextStyles.labelMd),
          const SizedBox(height: 12),
          SizedBox(
            height: 40,
            child: Row(
              children: [
                for (int star = 1; star <= 5; star++)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: InkWell(
                      onTap: () => setState(() => _rating = star),
                      customBorder: const CircleBorder(),
                      child: Icon(
                        star <= _rating ? Icons.star : Icons.star_border,
                        size: 26,
                        color: star <= _rating
                            ? InternlyColors.primary
                            : InternlyColors.secondaryFixedDim,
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
}

class _DiaryQuestionField extends StatefulWidget {
  const _DiaryQuestionField({
    required this.label,
    required this.hintText,
    required this.controller,
  });

  final String label;
  final String hintText;
  final TextEditingController controller;

  @override
  State<_DiaryQuestionField> createState() => _DiaryQuestionFieldState();
}

class _DiaryQuestionFieldState extends State<_DiaryQuestionField> {
  final _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    if (mounted) {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: InternlyTextStyles.labelMd),
        const SizedBox(height: 8),
        TextField(
          controller: widget.controller,
          focusNode: _focusNode,
          maxLines: 3,
          style: InternlyTextStyles.bodyMd,
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: InternlyTextStyles.bodyMd.copyWith(
              color: InternlyColors.secondaryFixedDim,
            ),
            filled: true,
            fillColor: _isFocused
                ? InternlyColors.surfaceContainerLowest
                : InternlyColors.surfaceContainerLow,
            contentPadding: const EdgeInsets.all(16),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: InternlyColors.primary,
                width: 2,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
