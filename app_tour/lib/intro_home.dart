import 'package:flutter/material.dart';

import 'brand.dart';
import 'tour_data.dart';
import 'tour_player.dart';

/// Widgetbook 첫 화면: 앱 소개와 투어 목록.
class IntroHome extends StatelessWidget {
  const IntroHome({super.key, required this.onOpenTour});

  /// 투어 카드를 누르면 그 투어를 엽니다.
  final void Function(Chapter chapter, Tour tour) onOpenTour;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Theme(
      data: Brand.theme(),
      child: ColoredBox(
        color: Brand.canvas,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(32, 36, 32, 48),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1040),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Hero(textTheme: t),
                  const SizedBox(height: 36),
                  Text('어디부터 볼까요?',
                      style: t.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800, color: Brand.ink)),
                  const SizedBox(height: 4),
                  Text('투어를 누르면 실제 앱 화면 위에서 한 단계씩 안내해요. 왼쪽 목록에서 골라도 돼요.',
                      style: t.bodyMedium?.copyWith(color: Brand.muted)),
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: [
                      for (final c in chapters)
                        for (final tour in c.tours)
                          _TourCard(
                            chapter: c,
                            tour: tour,
                            onTap: () => onOpenTour(c, tour),
                          ),
                    ],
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

class _Hero extends StatelessWidget {
  const _Hero({required this.textTheme});

  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    final t = textTheme;
    final home = chapters[1].tours.first.steps.first;
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('앱 둘러보기',
            style: t.labelLarge?.copyWith(
                color: Brand.accent, fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Text('경조사 장부',
            style: t.displaySmall?.copyWith(
                fontWeight: FontWeight.w800, color: Brand.ink)),
        const SizedBox(height: 12),
        Text(
          '결혼식 · 장례식 · 돌잔치에서 주고받은 돈을\n사람별 · 행사별로 기록하는 Android 앱이에요.',
          style: t.titleMedium?.copyWith(height: 1.55, color: Brand.ink),
        ),
        const SizedBox(height: 18),
        const Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _Pill(Icons.phone_android, 'Flutter · Android'),
            _Pill(Icons.lock_outline, '회원가입 없음 · 기록은 내 폰에만'),
            _Pill(Icons.edit_outlined, '연필 버튼 하나로 기록'),
            _Pill(Icons.workspace_premium_outlined, '프로 4,900원 한 번 결제'),
          ],
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Brand.line),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('보는 방법',
                  style: t.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              for (final line in const [
                '1. 아래 카드나 왼쪽 목록에서 투어를 골라요.',
                '2. 노란 테두리가 지금 설명하는 곳이에요. [다음] · 화면 누르기 · ← → 키로 넘겨요.',
                '3. 오른쪽 패널의 \'단계\'로 원하는 단계에 바로 가고, \'자동 넘기기\'로 저절로 넘길 수 있어요.',
                '4. \'한눈에 보기\'는 투어의 모든 단계를 한 장에 펼쳐 보여 줘요.',
              ])
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(line,
                      style: t.bodyMedium
                          ?.copyWith(height: 1.5, color: Brand.ink)),
                ),
            ],
          ),
        ),
      ],
    );

    return LayoutBuilder(builder: (context, c) {
      if (c.maxWidth < 720) return text;
      return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(child: text),
          const SizedBox(width: 48),
          PhoneShot(step: home, height: 520, showSpotlight: false),
        ],
      );
    });
  }
}

class _Pill extends StatelessWidget {
  const _Pill(this.icon, this.label);

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Brand.line),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Brand.accent),
          const SizedBox(width: 6),
          Text(label,
              style: Theme.of(context)
                  .textTheme
                  .labelLarge
                  ?.copyWith(color: Brand.ink)),
        ],
      ),
    );
  }
}

class _TourCard extends StatelessWidget {
  const _TourCard(
      {required this.chapter, required this.tour, required this.onTap});

  final Chapter chapter;
  final Tour tour;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cover = tour.steps.length > 1 ? tour.steps[1] : tour.steps.first;
    return SizedBox(
      width: 322,
      child: Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Brand.line),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                PhoneShot(step: cover, height: 132, animate: false),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(chapter.name,
                          style: t.labelMedium?.copyWith(color: Brand.muted)),
                      const SizedBox(height: 2),
                      Text(tour.name,
                          style: t.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800, color: Brand.ink)),
                      const SizedBox(height: 4),
                      Text(tour.summary,
                          style: t.bodySmall
                              ?.copyWith(color: Brand.muted, height: 1.4)),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Text('${tour.steps.length}단계',
                              style: t.labelMedium?.copyWith(
                                  color: Brand.accent,
                                  fontWeight: FontWeight.w700)),
                          const Spacer(),
                          const Icon(Icons.play_circle_fill,
                              color: Brand.accent, size: 22),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
