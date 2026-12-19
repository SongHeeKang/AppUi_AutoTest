import 'dart:ui' show Rect;

/// 투어의 한 단계: 실제 앱 화면 한 장 + 강조할 영역 + 설명.
///
/// [spot]은 화면 크기에 대한 비율(0~1)로 적습니다. 스크린샷 해상도가 바뀌어도
/// 그대로 맞도록 픽셀 대신 비율을 씁니다. null이면 화면 전체를 보여 줍니다.
class TourStep {
  const TourStep(
    this.screen,
    this.title,
    this.body, {
    this.spot,
    this.tip,
    this.section,
  });

  /// docs/flow/screens/ 의 파일 이름 (확장자 제외).
  final String screen;
  final String title;
  final String body;
  final Rect? spot;
  final String? tip;

  /// 전체 플로우에서 이 단계가 속한 장 · 투어 (예: '② 홈 · 홈 둘러보기').
  final String? section;

  TourStep inSection(String s) =>
      TourStep(screen, title, body, spot: spot, tip: tip, section: s);

  String get asset => 'assets/screens/$screen.png';
}

class Tour {
  const Tour(this.name, this.summary, this.steps);

  final String name;
  final String summary;
  final List<TourStep> steps;
}

class Chapter {
  const Chapter(this.name, this.summary, this.tours);

  final String name;
  final String summary;
  final List<Tour> tours;
}

/// 비율 좌표로 사각형 만들기 (x, y, 너비, 높이).
Rect _r(double x, double y, double w, double h) => Rect.fromLTWH(x, y, w, h);

// 화면 비율: 스크린샷은 443 x 960 (세로 화면).
const double screenAspect = 443 / 960;

final List<Chapter> chapters = [
  Chapter('① 처음 실행', '설치 후 한 번: 가이드 → 백업 묻기 → 알림 권한 → 홈', [
    Tour('첫 실행 흐름', '처음 설치한 사람이 보는 화면을 순서대로', [
      const TourStep(
        '01_guide_1',
        '주고받은 마음, 잊지 않게',
        '처음 실행하면 4장짜리 가이드가 앱이 하는 일을 짧게 소개해요.',
        tip: '[건너뛰기]로 바로 시작할 수도 있어요.',
      ),
      const TourStep(
        '01_guide_2',
        '연필 버튼 하나면 돼요',
        '보냈어요 · 일정 추가 · 행사 장부 작성, 모든 기록은 연필 버튼 하나에서 시작해요.',
      ),
      const TourStep(
        '01_guide_3',
        '내 행사도, 다른 사람 행사도',
        '이름을 적고 금액 버튼을 한 번 누르면 바로 저장돼요.',
      ),
      const TourStep(
        '01_guide_4',
        '기록은 내 폰에만',
        '회원가입도 서버도 없어요. 모든 기록은 휴대폰 안에만 저장돼요.',
      ),
      const TourStep(
        '02_restore_prompt',
        '이전 백업 불러오기',
        '다운로드 폴더에 자동 백업 파일이 있으면, 새 폰에서도 바로 불러올지 물어봐요.',
        tip: '[백업 파일 고르기] 또는 [새로 시작]',
      ),
      const TourStep(
        '03_notification_ask',
        '알림 허용 안내',
        '일정 알림을 보내려면 권한이 필요해서, 안드로이드 권한 창을 띄우기 전에 이유를 먼저 설명해요.',
      ),
      const TourStep(
        '04_home_coach',
        '화면별 도움말',
        '화면마다 처음 한 번, 꼭 알아야 할 부분만 짚어 줘요.',
        tip: '연필 버튼 > 도움말에서 언제든 다시 볼 수 있어요.',
      ),
    ]),
  ]),
  Chapter('② 홈', '올해 주고받은 마음과 다가오는 일정을 한눈에', [
    Tour('홈 둘러보기', '앱을 열면 가장 먼저 보는 화면', [
      TourStep(
        '10_home',
        '기간 고르기',
        '요약 카드에 보여 줄 기간을 고르세요. 전체 또는 연도별로 볼 수 있어요.',
        spot: _r(0.03, 0.12, 0.5, 0.045),
      ),
      TourStep(
        '10_home',
        '보낸 마음 · 받은 마음',
        '고른 기간에 보낸 돈(코랄)과 받은 돈(파랑)의 합계와 건수예요.',
        spot: _r(0.03, 0.16, 0.94, 0.105),
      ),
      TourStep(
        '10_home',
        '일정 달력',
        '이번 주 띠 달력에 보냄 · 받음 · 일정이 점으로 표시돼요.',
        spot: _r(0.02, 0.325, 0.96, 0.2),
        tip: '[월 달력]을 누르면 한 달 전체로 바뀌고, 그 설정이 저장돼요.',
      ),
      TourStep(
        '10_home',
        '다가오는 일정',
        '받은 청첩장 · 부고와 내 행사가 D-day 순서로 보여요.',
        spot: _r(0.02, 0.54, 0.96, 0.2),
      ),
      TourStep(
        '10_home',
        '연필 버튼',
        '모든 기록은 여기서 시작해요. 어느 탭에서든 같은 자리에 있어요.',
        spot: _r(0.785, 0.79, 0.16, 0.075),
      ),
      TourStep(
        '10_home',
        '하단 탭',
        '홈 · 사람 · 행사 · 통계 네 곳으로 이동해요.',
        spot: _r(0.0, 0.895, 1.0, 0.07),
      ),
      TourStep(
        '10_home',
        '공유 · 내려받기 · 설정',
        '기록을 엑셀이나 텍스트로 내보내고, 톱니바퀴에서 백업과 알림을 설정해요.',
        spot: _r(0.6, 0.05, 0.38, 0.055),
      ),
      TourStep(
        '15_home_scrolled',
        '최근 6개월 그래프',
        '아래로 내리면 달마다 보낸 돈과 받은 돈을 막대로 비교할 수 있어요.',
        spot: _r(0.03, 0.43, 0.94, 0.27),
        tip: '섹션 제목 옆 화살표로 접고 펼 수 있어요.',
      ),
      TourStep(
        '15_home_scrolled',
        '최근 기록',
        '가장 최근에 적은 내역이에요. 누르면 그 사람의 상세 화면으로 가요.',
        spot: _r(0.02, 0.76, 0.96, 0.11),
      ),
      TourStep(
        '16_share_sheet',
        '공유하기',
        '주고받은 내역을 엑셀 파일(.xlsx) 또는 카톡 · 문자에 붙일 텍스트로 보낼 수 있어요. 무료예요.',
        spot: _r(0.02, 0.71, 0.96, 0.25),
      ),
    ]),
  ]),
  Chapter('③ 기록하기', '연필 버튼 하나에서 시작하는 세 가지 기록', [
    Tour('보냈어요', '축의금 · 부의금을 낸 기록 남기기', [
      TourStep(
        '10_home',
        '연필 버튼 누르기',
        '어느 화면에서든 오른쪽 아래 연필 버튼을 눌러요.',
        spot: _r(0.785, 0.79, 0.16, 0.075),
      ),
      TourStep(
        '20_record_menu',
        '보냈어요',
        '카드 네 장이 펼쳐져요. 돈을 냈다면 [보냈어요]를 골라요.',
        spot: _r(0.25, 0.47, 0.7, 0.08),
      ),
      TourStep(
        '21_person_picker',
        '사람 찾기',
        '이름으로 검색해서 고르면 돼요.',
        spot: _r(0.05, 0.335, 0.9, 0.065),
      ),
      TourStep(
        '21_person_picker',
        '처음 보는 사람이면',
        '[새 사람 추가]로 이름 · 관계 · 전화번호를 적어요. 연락처에서 가져올 수도 있어요.',
        spot: _r(0.03, 0.41, 0.5, 0.05),
      ),
      TourStep(
        '23_record_form',
        '보냄 / 받음',
        '내가 낸 돈인지, 받은 돈인지 먼저 골라요.',
        spot: _r(0.05, 0.158, 0.9, 0.056),
      ),
      TourStep(
        '23_record_form',
        '금액',
        '자주 쓰는 금액은 버튼 한 번, 다른 금액은 직접 입력해요.',
        spot: _r(0.05, 0.26, 0.9, 0.145),
      ),
      TourStep(
        '23_record_form',
        '행사 종류',
        '결혼 · 장례 · 돌 · 생일 · 개업 · 기타 중에서 골라요.',
        spot: _r(0.05, 0.425, 0.9, 0.135),
      ),
      TourStep(
        '23_record_form',
        '날짜와 방법',
        '날짜와 현금 · 계좌 · 선물 중 방법을 골라요.',
        spot: _r(0.05, 0.595, 0.9, 0.18),
      ),
      TourStep(
        '23_record_form',
        '저장',
        '저장하면 홈 요약 · 사람 탭 · 통계에 바로 반영돼요.',
        spot: _r(0.05, 0.888, 0.9, 0.066),
      ),
    ]),
    Tour('일정 추가', '받은 청첩장 · 부고를 일정으로', [
      TourStep(
        '20_record_menu',
        '일정 추가',
        '연필 버튼 메뉴에서 [일정 추가]를 골라요.',
        spot: _r(0.25, 0.55, 0.7, 0.078),
      ),
      TourStep(
        '30_schedule_form',
        '누구의 행사인지',
        '행사 주인의 이름을 적어요.',
        spot: _r(0.03, 0.112, 0.94, 0.074),
      ),
      TourStep(
        '30_schedule_form',
        '관계와 종류',
        '관계와 행사 종류를 칩으로 골라요.',
        spot: _r(0.03, 0.195, 0.94, 0.255),
      ),
      TourStep(
        '30_schedule_form',
        '날짜',
        '행사 날짜를 골라요. 홈의 달력과 다가오는 일정에 표시돼요.',
        spot: _r(0.03, 0.465, 0.94, 0.074),
      ),
      TourStep(
        '30_schedule_form',
        '알림',
        '없음 · 2일 전 · 1일 전 · 당일 중에서 고르고 시간도 정할 수 있어요.',
        spot: _r(0.03, 0.625, 0.94, 0.115),
      ),
      TourStep(
        '30_schedule_form',
        '저장',
        '정한 날짜와 시간에 휴대폰 알림이 와요.',
        spot: _r(0.03, 0.84, 0.94, 0.066),
      ),
    ]),
    Tour('행사 장부 작성', '내 행사에서 받은 돈, 다른 사람 행사 접수 대행', [
      TourStep(
        '20_record_menu',
        '행사 장부 작성',
        '연필 버튼 메뉴에서 [행사 장부 작성]을 골라요.',
        spot: _r(0.25, 0.625, 0.7, 0.082),
      ),
      TourStep(
        '42_pick_event',
        '어느 행사에 적을까요?',
        '이미 만든 행사를 고르거나,',
        spot: _r(0.02, 0.16, 0.96, 0.2),
      ),
      TourStep(
        '42_pick_event',
        '새 행사 만들기',
        '처음이라면 새 행사를 만들어요.',
        spot: _r(0.02, 0.375, 0.45, 0.05),
      ),
      TourStep(
        '43_event_create_form',
        '누구 행사예요?',
        '내 행사면 받은 돈이 사람 탭 · 통계에 들어가고, 다른 사람 행사(가족 · 친구 대신 접수)면 따로 모아요.',
        spot: _r(0.05, 0.133, 0.9, 0.08),
        tip: '저장한 뒤에는 바꿀 수 없어요.',
      ),
      TourStep(
        '43_event_create_form',
        '구분과 식권',
        '신랑측 · 신부측처럼 구분을 나누고, 식권을 몇 장 줬는지도 함께 적을 수 있어요.',
        spot: _r(0.05, 0.65, 0.9, 0.31),
      ),
      TourStep(
        '44_receive_money_mine',
        '이름 → 금액 버튼',
        '손님 이름을 적고 금액 버튼을 한 번 누르면 바로 저장돼요. 행사장에서 빠르게 쓸 수 있게 만들었어요.',
        spot: _r(0.05, 0.84, 0.9, 0.13),
      ),
      TourStep(
        '44_receive_money_mine',
        '받은 명단',
        '적은 순서대로 쌓이고, 잘못 적었으면 [되돌리기]로 바로 취소해요.',
        spot: _r(0.03, 0.205, 0.94, 0.355),
      ),
      TourStep(
        '46_receive_summary',
        '받기 끝내기 요약',
        '구분별 인원 · 금액 · 식권 합계를 한 번에 보여 줘요.',
        spot: _r(0.03, 0.1, 0.94, 0.245),
      ),
      TourStep(
        '46_receive_summary',
        '혼주에게 전달',
        '[공유하기]로 장부를 엑셀이나 텍스트로 보내요.',
        spot: _r(0.05, 0.36, 0.9, 0.215),
      ),
    ]),
  ]),
  Chapter('④ 사람 · 행사', '사람별, 행사별로 다시 보기', [
    Tour('사람 탭', '이 사람과 얼마를 주고받았는지', [
      TourStep(
        '50_people',
        '검색',
        '이름 · 전화번호 · 메모로 찾을 수 있어요.',
        spot: _r(0.05, 0.105, 0.9, 0.068),
      ),
      TourStep(
        '50_people',
        '관계별 보기',
        '가족 · 친구 · 회사 · 지인 칩으로 좁혀 봐요.',
        spot: _r(0.04, 0.175, 0.94, 0.055),
      ),
      TourStep(
        '50_people',
        '무료 50명',
        '무료로는 50명까지 등록할 수 있고, 막대로 남은 자리를 보여 줘요.',
        spot: _r(0.04, 0.245, 0.94, 0.058),
      ),
      TourStep(
        '50_people',
        '사람 목록',
        '사람마다 보낸 돈 · 받은 돈이 함께 보여요.',
        spot: _r(0.02, 0.305, 0.96, 0.52),
      ),
      TourStep(
        '51_person_detail',
        '사람 상세',
        '이 사람에게 보낸 마음과 받은 마음을 비교하고, 서로 같으면 알려 줘요.',
        spot: _r(0.03, 0.13, 0.94, 0.13),
      ),
      TourStep(
        '51_person_detail',
        '주고받은 내역',
        '언제, 어떤 행사에서 얼마를 주고받았는지 순서대로 보여요.',
        spot: _r(0.03, 0.305, 0.94, 0.185),
      ),
      TourStep(
        '51_person_detail',
        '이 사람 기록 추가',
        '여기서 연필 버튼을 누르면 이 사람이 미리 골라진 채로 기록해요.',
        spot: _r(0.785, 0.875, 0.165, 0.085),
      ),
    ]),
    Tour('행사 탭', '내 행사 · 다른 사람 행사 장부', [
      TourStep(
        '60_events',
        '내 행사',
        '내 결혼식 · 돌잔치처럼 내가 받은 행사예요. 무료로 1개 만들 수 있어요.',
        spot: _r(0.02, 0.13, 0.96, 0.115),
      ),
      TourStep(
        '60_events',
        '다른 사람 행사',
        '가족 · 친구 행사에서 접수를 대신 본 장부예요.',
        spot: _r(0.02, 0.288, 0.96, 0.115),
      ),
      TourStep(
        '61_my_event_detail',
        '총 인원 · 받은 총액',
        '행사 하나의 손님 수와 받은 돈 합계예요.',
        spot: _r(0.03, 0.195, 0.94, 0.08),
      ),
      TourStep(
        '61_my_event_detail',
        '장부 이어서 작성',
        '행사가 끝난 뒤에 받은 돈도 이어서 적을 수 있어요.',
        spot: _r(0.05, 0.28, 0.9, 0.07),
      ),
      TourStep(
        '61_my_event_detail',
        '받은 명단',
        '누가 얼마를 냈는지 목록으로 보여요.',
        spot: _r(0.03, 0.4, 0.94, 0.245),
      ),
      TourStep(
        '61_my_event_detail',
        '공유 · 내려받기',
        '이 행사의 명단만 엑셀이나 텍스트로 보낼 수 있어요.',
        spot: _r(0.74, 0.05, 0.24, 0.055),
      ),
    ]),
  ]),
  Chapter('⑤ 통계 · 설정', '한 해를 돌아보고, 기록을 지키기', [
    Tour('통계와 프로', '연도별 · 월별로 돌아보기', [
      TourStep(
        '70_stats',
        '연도 고르기',
        '화살표로 연도를 바꿔요.',
        spot: _r(0.28, 0.11, 0.44, 0.05),
      ),
      TourStep(
        '70_stats',
        '보낸 돈 · 받은 돈',
        '그해 보낸 돈과 받은 돈의 합계예요.',
        spot: _r(0.03, 0.16, 0.94, 0.085),
      ),
      TourStep(
        '70_stats',
        '월별 그래프',
        '달마다 보낸 돈과 받은 돈을 비교해요.',
        spot: _r(0.03, 0.29, 0.94, 0.305),
      ),
      TourStep(
        '70_stats',
        '관계별 통계 (프로)',
        '가족 · 친구 · 회사별로 얼마나 주고받았는지는 프로에서 볼 수 있어요.',
        spot: _r(0.03, 0.645, 0.94, 0.225),
      ),
      TourStep(
        '71_paywall',
        '프로로 열리는 기능',
        '사람 무제한, 내 행사 여러 개, 관계별 · 연도별 상세 통계.',
        spot: _r(0.03, 0.205, 0.94, 0.235),
      ),
      TourStep(
        '71_paywall',
        '한 번 결제로 평생',
        '구독이 아니라 4,900원 한 번 결제예요. 광고도 없어요.',
        spot: _r(0.05, 0.485, 0.9, 0.195),
      ),
    ]),
    Tour('설정 · 백업', '휴대폰을 바꿔도 기록은 그대로', [
      TourStep(
        '80_settings',
        '백업 · 복원',
        '백업 파일을 만들어 카톡 "나에게 보내기" 등으로 보관하고, 새 폰에서 불러와요.',
        spot: _r(0.03, 0.135, 0.94, 0.325),
        tip: '자동 백업을 켜면 다운로드 폴더에 최근 7개를 보관해요.',
      ),
      TourStep(
        '80_settings',
        '프로',
        '프로 구매와 구매 복원(폰을 바꿨을 때)이 여기 있어요.',
        spot: _r(0.03, 0.5, 0.94, 0.19),
      ),
      TourStep(
        '80_settings',
        '알림 · 사용 방법',
        '알림 설정을 열고, 처음 가이드와 화면별 도움말을 다시 볼 수 있어요.',
        spot: _r(0.03, 0.745, 0.94, 0.2),
      ),
      const TourStep(
        '81_help',
        '사용 방법',
        '처음 가이드와 화면마다 나오는 도움말을 언제든 다시 볼 수 있어요.',
      ),
    ]),
  ]),
];

/// 화면 이름 (화면 흐름도 docs/flow/index.html 과 같은 이름).
const Map<String, String> screenNames = {
  '01_guide_1': '첫 실행 가이드 1',
  '01_guide_2': '가이드 2',
  '01_guide_3': '가이드 3',
  '01_guide_4': '가이드 4',
  '02_restore_prompt': '이전 백업 묻기',
  '03_notification_ask': '알림 허용 안내',
  '04_home_coach': '홈 도움말',
  '10_home': '홈',
  '11_home_period_sheet': '기간 선택',
  '12_home_month_calendar': '월 달력',
  '13_all_schedules': '일정 전체',
  '14_all_records': '전체 기록',
  '15_home_scrolled': '홈 (아래)',
  '16_share_sheet': '공유하기',
  '20_record_menu': '기록하기 메뉴',
  '21_person_picker': '누구에게 보냈나요?',
  '22_person_form': '사람 추가',
  '23_record_form': '내역 추가',
  '30_schedule_form': '일정 추가',
  '42_pick_event': '어느 행사에 적을까요?',
  '43_event_create_form': '행사 만들기',
  '44_receive_money_mine': '행사 장부 작성 (내 행사)',
  '45_receive_money_other': '행사 장부 작성 (다른 사람 행사)',
  '46_receive_summary': '받기 끝내기 요약',
  '47_ledger_send': '장부 공유하기',
  '50_people': '사람 탭',
  '51_person_detail': '사람 상세',
  '60_events': '행사 탭',
  '61_my_event_detail': '내 행사 상세',
  '62_other_event_detail': '다른 사람 행사 상세',
  '70_stats': '통계 탭',
  '71_paywall': '프로 결제',
  '80_settings': '설정',
  '81_help': '사용 방법',
};

/// 모든 투어를 처음부터 끝까지 이은 전체 플로우.
final Tour fullFlow = Tour('처음부터 끝까지', '설치부터 설정까지, 모든 투어를 한 번에 이어서', [
  for (final c in chapters)
    for (final t in c.tours)
      for (final s in t.steps) s.inSection('${c.name} · ${t.name}'),
]);

final Chapter fullChapter = Chapter('⓪ 전체 플로우', '앱 전체를 한 흐름으로', [fullFlow]);

/// 한 번이라도 쓰는 스크린샷 파일 (미리 불러오기용).
Iterable<String> get allScreens => {
  for (final c in chapters)
    for (final t in c.tours)
      for (final s in t.steps) s.asset,
};
