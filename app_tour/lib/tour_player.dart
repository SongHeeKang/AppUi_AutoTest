import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'brand.dart';
import 'tour_data.dart';

/// 실제 앱 화면 위에 강조 영역을 비추고, 옆 말풍선으로 한 단계씩 안내하는 투어.
///
/// 이전 · 다음 버튼, 화면 누르기, 키보드 ← → 로 넘깁니다.
/// Widgetbook 오른쪽 패널의 '단계' 값을 바꾸면 그 단계로 바로 갑니다.
class TourPlayer extends StatefulWidget {
  const TourPlayer({
    super.key,
    required this.chapter,
    required this.tour,
    this.initialStep = 0,
    this.showSpotlight = true,
    this.autoPlay = false,
    this.onNextTour,
    this.nextTourName,
  });

  final Chapter chapter;
  final Tour tour;
  final int initialStep;
  final bool showSpotlight;
  final bool autoPlay;
  final VoidCallback? onNextTour;
  final String? nextTourName;

  @override
  State<TourPlayer> createState() => _TourPlayerState();
}

class _TourPlayerState extends State<TourPlayer> {
  late int _index = _clamp(widget.initialStep);
  Timer? _timer;
  final _focus = FocusNode();

  List<TourStep> get _steps => widget.tour.steps;
  TourStep get _step => _steps[_index];
  bool get _isLast => _index == _steps.length - 1;

  int _clamp(int i) => i.clamp(0, widget.tour.steps.length - 1);

  @override
  void initState() {
    super.initState();
    _syncTimer();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    for (final s in _steps) {
      precacheImage(AssetImage(s.asset), context);
    }
  }

  @override
  void didUpdateWidget(TourPlayer old) {
    super.didUpdateWidget(old);
    if (old.tour != widget.tour) {
      _index = _clamp(widget.initialStep);
    } else if (old.initialStep != widget.initialStep) {
      _index = _clamp(widget.initialStep);
    }
    if (old.autoPlay != widget.autoPlay) _syncTimer();
  }

  void _syncTimer() {
    _timer?.cancel();
    _timer = null;
    if (widget.autoPlay) {
      _timer = Timer.periodic(const Duration(milliseconds: 3200), (_) {
        setState(() => _index = (_index + 1) % _steps.length);
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _focus.dispose();
    super.dispose();
  }

  void _go(int delta) {
    final next = _index + delta;
    if (next < 0 || next >= _steps.length) return;
    setState(() => _index = next);
  }

  KeyEventResult _onKey(FocusNode _, KeyEvent e) {
    if (e is! KeyDownEvent) return KeyEventResult.ignored;
    if (e.logicalKey == LogicalKeyboardKey.arrowRight) {
      _go(1);
      return KeyEventResult.handled;
    }
    if (e.logicalKey == LogicalKeyboardKey.arrowLeft) {
      _go(-1);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: _focus,
      autofocus: true,
      onKeyEvent: _onKey,
      child: ColoredBox(
        color: Brand.canvas,
        child: LayoutBuilder(
          builder: (context, c) {
            final wide = c.maxWidth >= 620;
            var phoneH = wide
                ? (c.maxHeight - 48).clamp(320.0, 760.0)
                : (c.maxHeight * 0.58).clamp(280.0, 640.0);
            // 옆 설명 카드(최소 280)가 들어갈 자리를 남기도록 폰 크기를 줄입니다.
            if (wide) {
              final maxPhoneW = c.maxWidth - 280 - 72;
              phoneH = phoneH.clamp(0.0, maxPhoneW / screenAspect);
            }
            final cardW = wide
                ? (c.maxWidth - phoneH * screenAspect - 72).clamp(280.0, 360.0)
                : 0.0;
            final phone = GestureDetector(
              onTap: () => _isLast ? null : _go(1),
              child: PhoneShot(
                step: _step,
                number: _index + 1,
                height: phoneH,
                showSpotlight: widget.showSpotlight,
              ),
            );
            final card = _StepCard(
              chapter: widget.chapter,
              tour: widget.tour,
              index: _index,
              onPrev: _index > 0 ? () => _go(-1) : null,
              onNext: _isLast ? null : () => _go(1),
              onRestart: () => setState(() => _index = 0),
              onNextTour: widget.onNextTour,
              nextTourName: widget.nextTourName,
            );
            if (wide) {
              return Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    phone,
                    const SizedBox(width: 32),
                    SizedBox(width: cardW, child: card),
                  ],
                ),
              );
            }
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Column(
                children: [
                  phone,
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 420),
                      child: card,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

/// 휴대폰 모양 틀 안의 실제 앱 화면 + 강조 영역.
class PhoneShot extends StatelessWidget {
  const PhoneShot({
    super.key,
    required this.step,
    required this.height,
    this.number,
    this.showSpotlight = true,
    this.animate = true,
  });

  final TourStep step;
  final double height;
  final int? number;
  final bool showSpotlight;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    final bezel = height * 0.018;
    final w = (height - bezel * 2) * screenAspect + bezel * 2;
    final radius = height * 0.055;
    final spot = showSpotlight ? step.spot : null;
    final duration = animate
        ? const Duration(milliseconds: 420)
        : Duration.zero;

    return Container(
      width: w,
      height: height,
      padding: EdgeInsets.all(bezel),
      decoration: BoxDecoration(
        color: const Color(0xFF1B1D22),
        borderRadius: BorderRadius.circular(radius),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 30,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius - bezel),
        child: Stack(
          fit: StackFit.expand,
          children: [
            AnimatedSwitcher(
              duration: duration,
              child: Image.asset(
                step.asset,
                key: ValueKey(step.screen),
                fit: BoxFit.cover,
                filterQuality: FilterQuality.medium,
              ),
            ),
            TweenAnimationBuilder<Rect?>(
              tween: RectTween(end: spot ?? const Rect.fromLTWH(0, 0, 1, 1)),
              duration: duration,
              curve: Curves.easeInOutCubic,
              builder: (context, rect, _) => TweenAnimationBuilder<double>(
                tween: Tween(end: spot == null ? 0 : 1),
                duration: duration,
                builder: (context, t, _) => CustomPaint(
                  painter: _SpotlightPainter(
                    rect: rect!,
                    strength: t,
                    number: number,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SpotlightPainter extends CustomPainter {
  _SpotlightPainter({required this.rect, required this.strength, this.number});

  final Rect rect;
  final double strength;
  final int? number;

  @override
  void paint(Canvas canvas, Size size) {
    if (strength <= 0.001) return;
    final pad = size.width * 0.012;
    final hole = Rect.fromLTRB(
      rect.left * size.width - pad,
      rect.top * size.height - pad,
      rect.right * size.width + pad,
      rect.bottom * size.height + pad,
    );
    final rr = RRect.fromRectAndRadius(
      hole,
      Radius.circular(size.width * 0.03),
    );

    final mask = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(Offset.zero & size)
      ..addRRect(rr);
    canvas.drawPath(
      mask,
      Paint()..color = Colors.black.withValues(alpha: 0.55 * strength),
    );

    canvas.drawRRect(
      rr.inflate(2),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..color = Brand.spot.withValues(alpha: 0.35 * strength)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );
    canvas.drawRRect(
      rr,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..color = Brand.spot.withValues(alpha: strength),
    );

    if (number != null) {
      final r = size.width * 0.045;
      var c = Offset(hole.left + r * 0.4, hole.top - r * 0.2);
      c = Offset(
        c.dx.clamp(r + 2, size.width - r - 2),
        c.dy.clamp(r + 2, size.height - r - 2),
      );
      canvas.drawCircle(
        c,
        r,
        Paint()..color = Brand.spot.withValues(alpha: strength),
      );
      final tp = TextPainter(
        text: TextSpan(
          text: '$number',
          style: TextStyle(
            color: Colors.white.withValues(alpha: strength),
            fontSize: r * 1.1,
            fontWeight: FontWeight.w700,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, c - Offset(tp.width / 2, tp.height / 2));
    }
  }

  @override
  bool shouldRepaint(_SpotlightPainter old) =>
      old.rect != rect || old.strength != strength || old.number != number;
}

class _StepCard extends StatelessWidget {
  const _StepCard({
    required this.chapter,
    required this.tour,
    required this.index,
    required this.onPrev,
    required this.onNext,
    required this.onRestart,
    this.onNextTour,
    this.nextTourName,
  });

  final Chapter chapter;
  final Tour tour;
  final int index;
  final VoidCallback? onPrev;
  final VoidCallback? onNext;
  final VoidCallback onRestart;
  final VoidCallback? onNextTour;
  final String? nextTourName;

  @override
  Widget build(BuildContext context) {
    final step = tour.steps[index];
    final total = tour.steps.length;
    final isLast = index == total - 1;
    final t = Theme.of(context).textTheme;

    return Material(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: Brand.line),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 22, 24, 20),
        child: AnimatedSize(
          duration: const Duration(milliseconds: 200),
          alignment: Alignment.topCenter,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      step.section ?? '${chapter.name} · ${tour.name}',
                      style: t.labelLarge?.copyWith(color: Brand.muted),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${index + 1} / $total',
                    style: t.labelLarge?.copyWith(
                      color: Brand.accent,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(end: (index + 1) / total),
                  duration: const Duration(milliseconds: 300),
                  builder: (_, v, _) => LinearProgressIndicator(
                    value: v,
                    minHeight: 5,
                    color: Brand.accent,
                    backgroundColor: Brand.line,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                step.title,
                style: t.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: Brand.ink,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                step.body,
                style: t.bodyLarge?.copyWith(height: 1.55, color: Brand.ink),
              ),
              if (step.tip != null) ...[
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Brand.tipBg,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.lightbulb_outline,
                        size: 18,
                        color: Brand.coral,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          step.tip!,
                          style: t.bodyMedium?.copyWith(
                            height: 1.45,
                            color: Brand.ink,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 22),
              Row(
                children: [
                  OutlinedButton.icon(
                    onPressed: onPrev,
                    icon: const Icon(Icons.chevron_left),
                    label: const Text('이전'),
                  ),
                  const Spacer(),
                  if (!isLast)
                    FilledButton.icon(
                      onPressed: onNext,
                      icon: const Icon(Icons.chevron_right),
                      label: const Text('다음'),
                      iconAlignment: IconAlignment.end,
                    )
                  else if (onNextTour != null)
                    FilledButton.icon(
                      onPressed: onNextTour,
                      icon: const Icon(Icons.arrow_forward),
                      iconAlignment: IconAlignment.end,
                      label: Text('다음: ${nextTourName ?? ''}'),
                    )
                  else
                    FilledButton.icon(
                      onPressed: onRestart,
                      icon: const Icon(Icons.replay),
                      label: const Text('처음부터'),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                '화면을 눌러도, 키보드 ← → 로도 넘길 수 있어요.',
                style: t.bodySmall?.copyWith(color: Brand.muted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
