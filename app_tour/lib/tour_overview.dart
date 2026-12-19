import 'package:flutter/material.dart';

import 'brand.dart';
import 'tour_data.dart';
import 'tour_player.dart';

/// 투어의 모든 단계를 한 장에 펼쳐 보는 화면 (인쇄 · 캡처용).
class TourOverview extends StatelessWidget {
  const TourOverview({
    super.key,
    required this.tour,
    this.showSpotlight = true,
  });

  final Tour tour;
  final bool showSpotlight;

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
              tour.name,
              style: t.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
                color: Brand.ink,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              tour.summary,
              style: t.bodyLarge?.copyWith(color: Brand.muted),
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 24,
              runSpacing: 28,
              children: [
                for (var i = 0; i < tour.steps.length; i++)
                  SizedBox(
                    width: 200,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        PhoneShot(
                          step: tour.steps[i],
                          number: i + 1,
                          height: 400,
                          showSpotlight: showSpotlight,
                          animate: false,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          '${i + 1}. ${tour.steps[i].title}',
                          style: t.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: Brand.ink,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          tour.steps[i].body,
                          style: t.bodySmall?.copyWith(
                            color: Brand.muted,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
