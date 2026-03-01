//lib/screens/analysis_standards_screen.dart
import 'package:flutter/material.dart';
import 'package:hpe/l10n/app_localizations.dart';

class AnalysisStandardsScreen extends StatelessWidget {
  const AnalysisStandardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.analysisStandards),
          centerTitle: true,
          bottom: TabBar(
            isScrollable: true,
            labelColor: Colors.deepPurple,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.deepPurple,
            tabs: [
              Tab(text: l10n.staticAnalysis),
              Tab(text: l10n.squatAnalysis),
              Tab(text: l10n.golfAnalysis),
              Tab(text: l10n.specialAnalysis),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _StaticAnalysisTab(l10n: l10n),
            _SquatAnalysisTab(l10n: l10n),
            _GolfAnalysisTab(l10n: l10n),
            _SpecialAnalysisTab(l10n: l10n),
          ],
        ),
      ),
    );
  }
}

/// 공통으로 사용할 정보 카드 위젯
class InfoCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<Map<String, String>> details;
  final AppLocalizations l10n;

  const InfoCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.details,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style:
                const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            if (subtitle.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(subtitle,
                    style: TextStyle(fontSize: 14, color: Colors.grey[600])),
              ),
            const SizedBox(height: 12),
            Table(
              columnWidths: const {
                0: FlexColumnWidth(1.2), // 기준
                1: FlexColumnWidth(1), // 결과
              },
              border: TableBorder(
                  horizontalInside: BorderSide(color: Colors.grey[300]!)),
              children: [
                TableRow(
                  decoration: BoxDecoration(color: Colors.grey[100]),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(l10n.standardCriteria,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(l10n.standardCondition,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                ...details.map((item) => TableRow(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(item['criteria'] ?? ''),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(item['result'] ?? '',
                          style:
                          const TextStyle(fontWeight: FontWeight.w500)),
                    ),
                  ],
                )),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// 1. 정적 자세 분석 탭 (Custom 항목 추가됨)
class _StaticAnalysisTab extends StatelessWidget {
  final AppLocalizations l10n;
  const _StaticAnalysisTab({required this.l10n});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 16),
      children: [
        InfoCard(
          l10n: l10n,
          title: "CVA (Cervical - Basic)",
          subtitle: "두개척추각 (일반 - 자동)",
          details: const [
            {'criteria': '< 40°', 'result': '심한 거북목 (Severe)'},
            {'criteria': '40° ~ 50°', 'result': '초기 거북목 (Early)'},
          ],
        ),
        // [New Added] Custom CVA 기준 추가
        InfoCard(
          l10n: l10n,
          title: "Custom CVA (Precision)",
          subtitle: "정밀 두개척추각 (귀-C7 직접 지정)",
          details: const [
            {'criteria': '< 48°', 'result': '심한 거북목 (Severe)'},
            {'criteria': '48° ~ 53°', 'result': '초기 거북목 (Early)'},
          ],
        ),

        InfoCard(
          l10n: l10n,
          title: "CLA (Cervical - Basic)",
          subtitle: "경추 전만각 (일반)",
          details: const [
            {'criteria': '< 30°', 'result': '일자목 (CES)'},
          ],
        ),
        // [New Added] Custom CLA 기준 추가
        InfoCard(
          l10n: l10n,
          title: "Custom CLA (Precision)",
          subtitle: "정밀 경추 전만각",
          details: const [
            {'criteria': '< 35°', 'result': '일자목 (CES)'},
          ],
        ),
        // [Modified] 일반 PTA와 Custom PTA 구분하여 표시
        InfoCard(
          l10n: l10n,
          title: "PTA (Pelvic Tilt Angle - Basic)",
          subtitle: "골반 기울기 (일반 기준)",
          details: const [
            {'criteria': '> 10°', 'result': '전방경사 (PAT)'},
            {'criteria': '< -5°', 'result': '후방경사 (PPT)'},
            {'criteria': '-5° ~ 10°', 'result': '정상 (Normal)'},
          ],
        ),
        // [New Added] Custom Pelvic Tilt
        InfoCard(
          l10n: l10n,
          title: "Custom Pelvic Tilt (ASIS-PSIS)",
          subtitle: "정밀 골반 경사 (ASIS-PSIS 기준)",
          details: const [
            {'criteria': '> 12°', 'result': '전방경사 (PAT)'},
            {'criteria': '< 5°', 'result': '후방경사 (PPT)'},
          ],
        ),
        InfoCard(
          l10n: l10n,
          title: "TKA (Thoracic - Basic)",
          subtitle: "흉추 후만각 (일반)",
          details: const [
            {'criteria': '< 178°', 'result': '굽은등 (TFS)'},
            {'criteria': '≥ 178°', 'result': '편평등 (TES)'},
          ],
        ),
        // [New Added] Custom TKA
        InfoCard(
          l10n: l10n,
          title: "Custom TKA (Thoracic - Precision)",
          subtitle: "정밀 흉추 분석",
          details: const [
            {'criteria': '< 140°', 'result': '굽은등 (TFS)'},
            {'criteria': '> 165°', 'result': '편평등 (TES)'},
          ],
        ),
        InfoCard(
          l10n: l10n,
          title: "LLA (Lumbar - Basic)",
          subtitle: "요추 전만각 (일반)",
          details: const [
            {'criteria': '< 175°', 'result': '전만허리 (LES)'},
            {'criteria': '≥ 178°', 'result': '후만허리 (LFS)'},
          ],
        ),
        // [New Added] Custom LLA
        InfoCard(
          l10n: l10n,
          title: "Custom LLA (Lumbar - Precision)",
          subtitle: "정밀 요추 분석",
          details: const [
            {'criteria': '< 140°', 'result': '전만허리 (LES)'},
            {'criteria': '> 170°', 'result': '후만허리 (LFS)'},
          ],
        ),
        InfoCard(
          l10n: l10n,
          title: "KVA (Knee Valgus/Varus Angle)",
          subtitle: "무릎 정렬 각도",
          details: const [
            {'criteria': '< 175°', 'result': 'O다리 (Varus)'},
            {'criteria': '> 185°', 'result': 'X다리 (Valgus)'},
          ],
        ),
        InfoCard(
          l10n: l10n,
          title: "FPA (Foot Progression Angle)",
          subtitle: "발의 진행 각도 (평발/오목발 경향)",
          details: const [
            {'criteria': '> 15°', 'result': '평발 경향 (PS)'},
            {'criteria': '< 5°', 'result': '오목발 경향 (SS)'},
          ],
        ),
        InfoCard(
          l10n: l10n,
          title: "Ankle Dorsiflexion",
          subtitle: "발목 배굴곡 각도",
          details: const [
            {'criteria': '> 95°', 'result': '배굴곡 부족 (IDS)'},
          ],
        ),
      ],
    );
  }
}

/// 2. 오버헤드 스쿼트 분석 탭
class _SquatAnalysisTab extends StatelessWidget {
  final AppLocalizations l10n;
  const _SquatAnalysisTab({required this.l10n});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 16),
      children: [
        InfoCard(
          l10n: l10n,
          title: "FA (Foot Angle)",
          subtitle: "발의 회전 각도",
          details: const [
            {'criteria': '> 20.0°', 'result': '발의 외전 (Feet Turn Out)'},
          ],
        ),
        InfoCard(
          l10n: l10n,
          title: "SHKA (Sacrum-Hip-Knee Angle)",
          subtitle: "상체 기울기",
          details: const [
            {'criteria': '< 80.0°', 'result': '과도한 상체 숙임'},
          ],
        ),
        InfoCard(
          l10n: l10n,
          title: "ESHA (Ear-Shoulder-Hip Angle)",
          subtitle: "팔의 위치",
          details: const [
            {'criteria': '> 10.0°', 'result': '팔이 앞으로 떨어짐'},
          ],
        ),
        InfoCard(
          l10n: l10n,
          title: "Heel Rise Ratio",
          subtitle: "뒤꿈치 들림 비율 (y좌표 변화량 / 키)",
          details: const [
            {'criteria': '> 0.1 (10%)', 'result': '뒤꿈치 들림'},
          ],
        ),
        InfoCard(
          l10n: l10n,
          title: "HHA (Hip Horizontal Angle)",
          subtitle: "골반 좌우 비대칭 (체중 이동)",
          details: const [
            {'criteria': '> 5.0°', 'result': '비대칭 체중 이동'},
          ],
        ),
        InfoCard(
          l10n: l10n,
          title: "Knee Position",
          subtitle: "무릎의 내/외측 쏠림",
          details: const [
            {'criteria': '< -1.0', 'result': '무릎 안쪽 쏠림 (Valgus)'},
            {'criteria': '> 1.0', 'result': '무릎 바깥쪽 쏠림 (Varus)'},
          ],
        ),
      ],
    );
  }
}

/// 3. 골프 스윙 분석 탭
class _GolfAnalysisTab extends StatelessWidget {
  final AppLocalizations l10n;
  const _GolfAnalysisTab({required this.l10n});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 16),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            "* 일반(Default) / 프로(Pro) 기준 비교",
            style: TextStyle(color: Colors.grey[600], fontStyle: FontStyle.italic),
          ),
        ),
        InfoCard(
          l10n: l10n,
          title: "Address Phase",
          subtitle: "어드레스 자세 기준",
          details: const [
            {'criteria': 'Spine Tilt', 'result': '일반: 25~50° / 프로: 30~45°'},
            {'criteria': 'Knee Flex', 'result': '일반: 15~35° / 프로: 20~30°'},
          ],
        ),
        InfoCard(
          l10n: l10n,
          title: "Top Phase",
          subtitle: "백스윙 탑 자세 기준",
          details: const [
            {'criteria': 'Shoulder Turn', 'result': '일반: >85° / 프로: >90°'},
            {'criteria': 'X-Factor', 'result': '일반: >35° / 프로: >45° (상하체 분리)'},
            {'criteria': 'Sway (Lateral)', 'result': '일반: <15% / 프로: <10%'},
          ],
        ),
        InfoCard(
          l10n: l10n,
          title: "Impact Phase",
          subtitle: "임팩트 순간 기준",
          details: const [
            {'criteria': 'Hip Rotation', 'result': '일반: >35° / 프로: >40°'},
            {'criteria': 'Slide (Lateral)', 'result': '일반: <30% / 프로: <25%'},
          ],
        ),
      ],
    );
  }
}

/// 4. 기타 특수 분석 탭
class _SpecialAnalysisTab extends StatelessWidget {
  final AppLocalizations l10n;
  const _SpecialAnalysisTab({required this.l10n});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 16),
      children: [
        InfoCard(
          l10n: l10n,
          title: "SLR (Straight Leg Raise)",
          subtitle: "하지 직거상 검사 - 햄스트링 및 신경근",
          details: const [
            {'criteria': '< 35°', 'result': '비정상 (Abnormal)'},
            {'criteria': '35° ~ 70°', 'result': '양성 (신경근 압박 의심)'},
            {'criteria': '> 70°', 'result': '정상 (음성)'},
          ],
        ),
        InfoCard(
          l10n: l10n,
          title: "Scoliosis (Adams Test)",
          subtitle: "척추 측만 선별",
          details: const [
            {'criteria': '좌우 각도차 > 1.5°', 'result': '비대칭 (불균형 감지)'},
          ],
        ),
        InfoCard(
          l10n: l10n,
          title: "Kendall 체형 분류",
          subtitle: "PTA(골반)와 척추 각도 조합 분석",
          details: const [
            {
              'criteria': 'Sway > 0.07 & PPT',
              'result': 'Sway-back (굽은등+후방경사)'
            },
            {'criteria': 'PPT & LLA > 170°', 'result': 'Flat Back (편평등)'},
            {
              'criteria': 'PAT & TKA < 140°',
              'result': 'Kyphosis-Lordosis (굽은등+전만)'
            },
            {'criteria': 'PAT & TKA > 160°', 'result': 'Military (군인형 자세)'},
          ],
        ),
      ],
    );
  }
}