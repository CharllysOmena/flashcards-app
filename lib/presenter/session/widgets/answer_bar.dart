import 'package:flashcards/presenter/shared/colors.dart';
import 'package:flashcards/presenter/shared/themes.dart';
import 'package:flashcards/presenter/shared/widgets/app_buttons.dart';
import 'package:flutter/material.dart';

class AnswerBar extends StatefulWidget {
  const AnswerBar({
    super.key,
    required this.isFlipped,
    required this.index,
    required this.onFlip,
    required this.onAnswer,
  });

  final bool isFlipped;
  final int index;
  final VoidCallback onFlip;
  final ValueChanged<bool> onAnswer;

  @override
  State<AnswerBar> createState() => _AnswerBarState();
}

class _AnswerBarState extends State<AnswerBar>
    with SingleTickerProviderStateMixin {
  static const _revealOut = Interval(0, 0.24, curve: Curves.easeOut);
  static const _answersIn = Interval(0.64, 1, curve: Curves.easeOut);

  late final AnimationController _controller = AnimationController(
    vsync: this,
    value: widget.isFlipped ? 1 : 0,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduced = MediaQuery.disableAnimationsOf(context);
    _controller
      ..duration = Duration(milliseconds: reduced ? 180 : 500)
      ..reverseDuration = Duration(milliseconds: reduced ? 180 : 380);
  }

  @override
  void didUpdateWidget(AnswerBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isFlipped == oldWidget.isFlipped) {
      return;
    }
    if (widget.isFlipped) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final reveal = 1 - _revealOut.transform(_controller.value);
        final answers = _answersIn.transform(_controller.value);
        final answersEnabled = widget.isFlipped && _controller.isCompleted;
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 28,
              child: Opacity(
                opacity: answers,
                child: ExcludeSemantics(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '← Não lembrei',
                          style: AppText.sans(
                            12,
                            weight: FontWeight.w600,
                            color: AppColors.alert,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Text(
                          'arraste',
                          style: AppText.sans(
                            12,
                            weight: FontWeight.w600,
                            color: AppColors.placeholder,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Text(
                          'Lembrei →',
                          style: AppText.sans(
                            12,
                            weight: FontWeight.w600,
                            color: AppColors.confirmText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 56,
              child: Stack(
                children: [
                  if (answers > 0)
                    Opacity(
                      opacity: answers,
                      child: Transform.translate(
                        offset: Offset(0, 8 * (1 - answers)),
                        child: Row(
                          children: [
                            Expanded(
                              child: PrimaryButton(
                                label: 'Não lembrei',
                                icon: Icons.close_rounded,
                                backgroundColor: AppColors.alertBackground,
                                foregroundColor: AppColors.alert,
                                borderColor: AppColors.alert,
                                onPressed: () {
                                  if (answersEnabled) {
                                    widget.onAnswer(false);
                                  }
                                },
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: PrimaryButton(
                                label: 'Lembrei',
                                icon: Icons.check_rounded,
                                backgroundColor: AppColors.confirm,
                                onPressed: () {
                                  if (answersEnabled) {
                                    widget.onAnswer(true);
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (reveal > 0)
                    Opacity(
                      opacity: reveal,
                      child: PrimaryButton(
                        label: 'Ver tradução',
                        onPressed: widget.isFlipped ? () {} : widget.onFlip,
                      ),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
