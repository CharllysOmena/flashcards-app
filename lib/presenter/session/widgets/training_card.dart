import 'dart:async';
import 'dart:math';

import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/presenter/shared/colors.dart';
import 'package:flashcards/presenter/shared/themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';

import 'training_card_face.dart';

class TrainingCard extends StatefulWidget {
  const TrainingCard({
    super.key,
    required this.word,
    required this.index,
    required this.remaining,
    required this.isFlipped,
    required this.lastAnswer,
    required this.onFlip,
    required this.onAnswer,
  });

  final Word word;
  final int index;
  final int remaining;
  final bool isFlipped;
  final bool? lastAnswer;
  final VoidCallback onFlip;
  final ValueChanged<bool> onAnswer;

  @override
  State<TrainingCard> createState() => _TrainingCardState();
}

class _Outgoing {
  const _Outgoing({
    required this.word,
    required this.remembered,
    required this.offset,
    required this.rotation,
    required this.tint,
  });

  final Word word;
  final bool remembered;
  final Offset offset;
  final double rotation;
  final double tint;
}

class _TrainingCardState extends State<TrainingCard>
    with TickerProviderStateMixin {
  static const _perspective = 0.0012;
  static const _maxTint = 0.32;
  static const _exitRotation = 0.244;
  static const _dragRotation = 0.35;
  static const _swipeDistance = 0.35;
  static const _swipeVelocity = 800.0;
  static const _frontResistance = 8.0;
  static const _nextEnterDelay = 60 / 380;
  static const _spring = SpringDescription(
    mass: 1,
    stiffness: 320,
    damping: 26,
  );

  late final AnimationController _enter = AnimationController(vsync: this);
  late final AnimationController _flip = AnimationController(vsync: this);
  late final AnimationController _exit = AnimationController(vsync: this);
  late final AnimationController _settle = AnimationController.unbounded(
    vsync: this,
  );

  bool _reduced = false;
  double _width = 1;
  bool _isFirstCard = true;
  bool _pastThreshold = false;
  Offset _drag = Offset.zero;
  Offset _settleFrom = Offset.zero;
  _Outgoing? _outgoing;

  @override
  void initState() {
    super.initState();
    _flip.value = widget.isFlipped ? 1 : 0;
    _exit.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() => _outgoing = null);
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduced = MediaQuery.disableAnimationsOf(context);
    _flip.duration = Duration(milliseconds: _reduced ? 180 : 500);
    _exit.duration = Duration(milliseconds: _reduced ? 150 : 280);
    if (_enter.duration == null) {
      _enter.duration = Duration(milliseconds: _reduced ? 200 : 350);
      _enter.forward();
    }
  }

  @override
  void didUpdateWidget(TrainingCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.index != oldWidget.index) {
      final answer = widget.lastAnswer;
      if (answer != null && widget.index > oldWidget.index) {
        final width = _width;
        final offset = _effectiveDrag(true);
        _outgoing = _Outgoing(
          word: oldWidget.word,
          remembered: answer,
          offset: offset,
          rotation: _reduced ? 0 : offset.dx / width * _dragRotation,
          tint: _tintFor(offset.dx, width),
        );
        _exit.forward(from: 0);
      }
      unawaited(HapticFeedback.lightImpact());
      _settle.stop();
      _drag = Offset.zero;
      _settleFrom = Offset.zero;
      _pastThreshold = false;
      _isFirstCard = false;
      _flip.value = widget.isFlipped ? 1 : 0;
      _enter.duration = Duration(milliseconds: _reduced ? 150 : 380);
      _enter.forward(from: 0);
      return;
    }
    if (widget.isFlipped != oldWidget.isFlipped) {
      unawaited(HapticFeedback.lightImpact());
      if (widget.isFlipped) {
        _flip.forward();
      } else {
        _flip.reverse();
      }
    }
  }

  @override
  void dispose() {
    _enter.dispose();
    _flip.dispose();
    _exit.dispose();
    _settle.dispose();
    super.dispose();
  }

  Offset _effectiveDrag(bool flipped) {
    final raw = _settle.isAnimating ? _settleFrom * _settle.value : _drag;
    if (flipped) {
      return raw;
    }
    return Offset(
      (raw.dx * 0.12).clamp(-_frontResistance, _frontResistance),
      0,
    );
  }

  double _tintFor(double dx, double width) =>
      (dx.abs() / (width * _swipeDistance)).clamp(0.0, 1.0) * _maxTint;

  void _onTap() {
    if (_flip.isAnimating) {
      return;
    }
    widget.onFlip();
  }

  void _onPanUpdate(DragUpdateDetails details, double width) {
    _settle.stop();
    setState(() => _drag += details.delta);
    if (!widget.isFlipped) {
      return;
    }
    final past = _drag.dx.abs() > width * _swipeDistance;
    if (past && !_pastThreshold) {
      unawaited(HapticFeedback.lightImpact());
    }
    _pastThreshold = past;
  }

  void _onPanEnd(DragEndDetails details, double width) {
    final velocity = details.velocity.pixelsPerSecond.dx;
    final flung =
        velocity.abs() > _swipeVelocity && velocity.sign == _drag.dx.sign;
    final answerable =
        widget.isFlipped && _flip.isCompleted && _outgoing == null;
    if (answerable && (_drag.dx.abs() > width * _swipeDistance || flung)) {
      widget.onAnswer(_drag.dx > 0);
      return;
    }
    _settleFrom = _drag;
    _drag = Offset.zero;
    _pastThreshold = false;
    _settle.animateWith(SpringSimulation(_spring, 1, 0, 0));
  }

  Widget _flipped(Word word) {
    final t = Curves.easeInOutCubic.transform(_flip.value);
    if (_reduced) {
      return Stack(
        fit: StackFit.expand,
        children: [
          Opacity(
            opacity: 1 - t,
            child: TrainingCardFace(word: word, isBack: false),
          ),
          Opacity(
            opacity: t,
            child: TrainingCardFace(word: word, isBack: true),
          ),
        ],
      );
    }
    final angle = t * pi;
    final lift = sin(_flip.value * pi).clamp(0.0, 1.0);
    final showFront = angle < pi / 2;
    return Transform.scale(
      scale: 1 + 0.04 * lift,
      child: Transform(
        alignment: Alignment.center,
        transform: Matrix4.identity()
          ..setEntry(3, 2, _perspective)
          ..rotateY(angle),
        child: showFront
            ? TrainingCardFace(word: word, isBack: false, lift: lift)
            : Transform(
                alignment: Alignment.center,
                transform: Matrix4.rotationY(pi),
                child: TrainingCardFace(word: word, isBack: true, lift: lift),
              ),
      ),
    );
  }

  Widget _currentCard(double width) {
    final drag = _effectiveDrag(widget.isFlipped);
    final curve = _isFirstCard || _reduced
        ? Curves.easeOutCubic
        : const Interval(_nextEnterDelay, 1, curve: Curves.easeOutCubic);
    final e = curve.transform(_enter.value.clamp(0.0, 1.0));
    var offset = drag;
    var rotation = _reduced ? 0.0 : drag.dx / width * _dragRotation;
    var scale = 1.0;
    var opacity = 1.0;
    if (_reduced) {
      opacity = e;
    } else if (_isFirstCard) {
      offset += Offset(0, 260 * (1 - e));
      scale = 0.9 + 0.1 * e;
      rotation += -0.07 * (1 - e);
      opacity = (_enter.value * 350 / 120).clamp(0.0, 1.0);
    } else {
      offset += Offset(0, 14 * (1 - e));
      scale = 0.94 + 0.06 * e;
      rotation += -0.035 * (1 - e);
    }
    Widget card = _flipped(widget.word);
    if (widget.isFlipped && drag.dx != 0) {
      card = Stack(
        fit: StackFit.expand,
        children: [
          card,
          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: (drag.dx > 0 ? AppColors.confirm : AppColors.alert)
                    .withValues(alpha: _tintFor(drag.dx, width)),
                borderRadius: BorderRadius.circular(AppRadius.trainingCard),
              ),
            ),
          ),
        ],
      );
    }
    return Opacity(
      opacity: opacity,
      child: Transform.translate(
        offset: offset,
        child: Transform.rotate(
          angle: rotation,
          child: Transform.scale(scale: scale, child: card),
        ),
      ),
    );
  }

  Widget _outgoingCard(_Outgoing outgoing, double screenWidth) {
    final t = Curves.easeInCubic.transform(_exit.value);
    final direction = outgoing.remembered ? 1.0 : -1.0;
    final color = outgoing.remembered ? AppColors.confirm : AppColors.alert;
    final tint =
        outgoing.tint +
        (_maxTint - outgoing.tint) *
            Curves.easeOut.transform((_exit.value * 280 / 120).clamp(0.0, 1.0));
    if (_reduced) {
      return Opacity(
        opacity: 1 - _exit.value,
        child: Transform.translate(
          offset: outgoing.offset,
          child: TrainingCardFace(
            word: outgoing.word,
            isBack: true,
            tintColor: color,
            tintOpacity: _maxTint,
          ),
        ),
      );
    }
    return Opacity(
      opacity: (1 - (_exit.value - 190 / 280) / (90 / 280)).clamp(0.0, 1.0),
      child: Transform.translate(
        offset: Offset.lerp(
          outgoing.offset,
          Offset(direction * 1.3 * screenWidth, -24),
          t,
        )!,
        child: Transform.rotate(
          angle:
              outgoing.rotation +
              (direction * _exitRotation - outgoing.rotation) * t,
          child: TrainingCardFace(
            word: outgoing.word,
            isBack: true,
            tintColor: color,
            tintOpacity: tint,
          ),
        ),
      ),
    );
  }

  Widget _stackCard(double width, double height, int depth) {
    final enter = Curves.easeOut.transform(_enter.value.clamp(0.0, 1.0));
    return Positioned(
      left: 12.0 * depth,
      top: 14.0 * depth,
      width: width - 24.0 * depth,
      height: height,
      child: Opacity(
        opacity: (depth == 2 ? 0.65 : 1.0) * (depth == 2 ? enter : 1.0),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.panel,
            border: Border.all(color: AppColors.line),
            borderRadius: BorderRadius.circular(AppRadius.trainingCard),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        _width = width;
        final height = min(
          (screen.height * 0.64).clamp(460.0, 560.0),
          max(constraints.maxHeight - 28, 120.0),
        );
        return Center(
          child: SizedBox(
            width: width,
            height: height + 28,
            child: AnimatedBuilder(
              animation: Listenable.merge([_enter, _flip, _exit, _settle]),
              builder: (context, _) {
                final outgoing = _outgoing;
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    if (widget.remaining >= 2) _stackCard(width, height, 2),
                    if (widget.remaining >= 1) _stackCard(width, height, 1),
                    Positioned(
                      left: 0,
                      top: 0,
                      width: width,
                      height: height,
                      child: Semantics(
                        button: true,
                        liveRegion: true,
                        label: widget.isFlipped
                            ? 'Tradução: ${widget.word.translation}. Toque duas vezes para desvirar'
                            : 'Palavra ${widget.word.term}. Toque duas vezes para ver a tradução',
                        excludeSemantics: true,
                        child: GestureDetector(
                          key: const ValueKey('training-card'),
                          behavior: HitTestBehavior.opaque,
                          onTap: _onTap,
                          onPanUpdate: (details) =>
                              _onPanUpdate(details, width),
                          onPanEnd: (details) => _onPanEnd(details, width),
                          child: _currentCard(width),
                        ),
                      ),
                    ),
                    if (outgoing != null)
                      Positioned(
                        left: 0,
                        top: 0,
                        width: width,
                        height: height,
                        child: IgnorePointer(
                          child: _outgoingCard(outgoing, screen.width),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}
