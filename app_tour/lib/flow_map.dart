import 'package:flutter/material.dart';

import 'brand.dart';
import 'tour_data.dart';
import 'tour_player.dart';

/// 앱 전체 흐름을 한 장에: 장마다 한 줄, 투어의 화면을 순서대로 화살표로 잇습니다.
/// 화면을 누르면 그 투어의 가이드 투어로 갑니다.
class FlowMap extends StatelessWidget {
  const FlowMap({super.key, required this.onOpenTour, this.thumbHeight = 230});

  final void Function(Chapter chapter, Tour tour) onOpenTour;
  final double thumbHeight;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return ColoredBox(
      color: Brand.canvas,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '전체 흐름 지도',
              style: t.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
                color: Brand.ink,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '설치 → 홈 → 기록하기 → 사람 · 행사 → 통계 · 설정. 화면을 누르면 그 부분의 가이드 투어가 열려요.',
              style: t.bodyMedium?.copyWith(color: Brand.muted),
            ),
            const SizedBox(height: 24),
            for (var ci = 0; ci < chapters.length; ci++) ...[
              _ChapterBlock(
                chapter: chapters[ci],
                thumbHeight: thumbHeight,
                onOpenTour: onOpenTour,
              ),
              if (ci < chapters.length - 1)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 6),
                  child: Icon(Icons.south, color: Brand.muted),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ChapterBlock extends StatelessWidget {
  const _ChapterBlock({
    required this.chapter,
    required this.thumbHeight,
    required this.onOpenTour,
  });

  final Chapter chapter;
  final double thumbHeight;
  final void Function(Chapter chapter, Tour tour) onOpenTour;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Brand.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            chapter.name,
            style: t.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
              color: Brand.ink,
            ),
          ),
          Text(
            chapter.summary,
            style: t.bodySmall?.copyWith(color: Brand.muted),
          ),
          for (final tour in chapter.tours) ...[
            const SizedBox(height: 14),
            Text(
              tour.name,
              style: t.labelLarge?.copyWith(
                color: Brand.accent,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              runSpacing: 14,
              children: [
                for (final (i, s) in _screens(tour).indexed) ...[
                  if (i > 0)
                    SizedBox(
                      height: thumbHeight,
                      child: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 6),
                        child: Icon(Icons.arrow_forward, color: Brand.muted),
                      ),
                    ),
                  _Thumb(
                    step: s,
                    height: thumbHeight,
                    onTap: () => onOpenTour(chapter, tour),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }

  /// 같은 화면이 이어지는 단계는 한 장으로 묶습니다.
  List<TourStep> _screens(Tour tour) {
    final out = <TourStep>[];
    for (final s in tour.steps) {
      if (out.isEmpty || out.last.screen != s.screen) out.add(s);
    }
    return out;
  }
}

class _Thumb extends StatelessWidget {
  const _Thumb({required this.step, required this.height, required this.onTap});

  final TourStep step;
  final double height;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final w = height * screenAspect * 1.02;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox(
          width: w + 10,
          child: Column(
            children: [
              PhoneShot(
                step: step,
                height: height,
                showSpotlight: false,
                animate: false,
              ),
              const SizedBox(height: 6),
              Text(
                screenNames[step.screen] ?? step.title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelMedium
                    ?.copyWith(color: Brand.ink),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
