// Widgetbook은 아직 package:flutter/material.dart 를 쓰므로 같은 라이브러리를 씁니다.
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

import 'brand.dart';
import 'flow_map.dart';
import 'intro_home.dart';
import 'tour_data.dart';
import 'tour_overview.dart';
import 'tour_player.dart';

void main() => runApp(const AppTourBook());

const _playName = '가이드 투어';
const _overviewName = '한눈에 보기';
const _mapName = '흐름 지도';

/// Widgetbook 안에서 투어 하나의 주소 (왼쪽 목록의 경로와 같은 규칙).
String tourPath(Chapter c, Tour t, [String useCase = _playName]) =>
    [c.name, t.name, useCase].join('/').replaceAll(' ', '-').toLowerCase();

/// 투어 순서대로 펼친 목록 (마지막 단계에서 '다음 투어'로 이어 가기용).
final _ordered = [
  for (final c in chapters)
    for (final t in c.tours) (chapter: c, tour: t),
];

void openTour(
  BuildContext context,
  Chapter c,
  Tour t, [
  String useCase = _playName,
]) {
  // 왼쪽 목록을 누른 것과 같은 동작입니다.
  // ignore: invalid_use_of_internal_member
  WidgetbookState.of(context).updatePath(tourPath(c, t, useCase));
}

class AppTourBook extends StatelessWidget {
  const AppTourBook({super.key});

  @override
  Widget build(BuildContext context) {
    return Widgetbook.material(
      lightTheme: Brand.theme(),
      themeMode: ThemeMode.light,
      home: Builder(
        builder: (context) => IntroHome(
          onOpenTour: (c, t) => openTour(context, c, t),
          onOpenFullFlow: () => openTour(context, fullChapter, fullFlow),
          onOpenMap: () => openTour(context, fullChapter, fullFlow, _mapName),
        ),
      ),
      addons: [ZoomAddon()],
      directories: [
        WidgetbookFolder(
          name: fullChapter.name,
          isInitiallyExpanded: true,
          children: [
            WidgetbookComponent(
              name: fullFlow.name,
              isInitiallyExpanded: true,
              useCases: [
                WidgetbookUseCase(
                  name: _playName,
                  builder: (context) => _play(context, fullChapter, fullFlow),
                ),
                WidgetbookUseCase(
                  name: _mapName,
                  builder: (context) => Theme(
                    data: Brand.theme(),
                    child: FlowMap(
                      onOpenTour: (c, t) => openTour(context, c, t),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        for (final c in chapters)
          WidgetbookFolder(
            name: c.name,
            isInitiallyExpanded: true,
            children: [
              for (final t in c.tours)
                WidgetbookComponent(
                  name: t.name,
                  isInitiallyExpanded: true,
                  useCases: [
                    WidgetbookUseCase(
                      name: _playName,
                      builder: (context) => _play(context, c, t),
                    ),
                    WidgetbookUseCase(
                      name: _overviewName,
                      builder: (context) => TourOverview(
                        tour: t,
                        showSpotlight: context.knobs.boolean(
                          label: '강조 표시',
                          initialValue: true,
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
      ],
    );
  }

  Widget _play(BuildContext context, Chapter c, Tour t) {
    final step = context.knobs.int.slider(
      label: '단계',
      description: '이 단계로 바로 가요',
      initialValue: 1,
      min: 1,
      max: t.steps.length,
      divisions: t.steps.length > 1 ? t.steps.length - 1 : null,
    );
    final spotlight = context.knobs.boolean(
      label: '강조 표시',
      description: '설명하는 곳을 노란 테두리로 비춰요',
      initialValue: true,
    );
    final auto = context.knobs.boolean(
      label: '자동 넘기기',
      description: '3초마다 다음 단계로 넘어가요',
    );

    final i = _ordered.indexWhere((e) => e.tour == t);
    // 전체 플로우는 목록에 없으므로(i == -1) 이어 갈 투어가 없습니다.
    final next = i >= 0 && i + 1 < _ordered.length ? _ordered[i + 1] : null;

    return Theme(
      data: Brand.theme(),
      child: TourPlayer(
        key: ValueKey(t.name),
        chapter: c,
        tour: t,
        initialStep: step - 1,
        showSpotlight: spotlight,
        autoPlay: auto,
        nextTourName: next?.tour.name,
        onNextTour: next == null
            ? null
            : () => openTour(context, next.chapter, next.tour),
      ),
    );
  }
}
