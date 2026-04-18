// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'HPE';

  @override
  String get language => '언어';

  @override
  String get korean => '한국어';

  @override
  String get english => 'English';

  @override
  String get chinese => '中文';

  @override
  String get japanese => '日本語';

  @override
  String get french => 'Français';

  @override
  String get italian => 'italiano';

  @override
  String get arabic => 'العربية';

  @override
  String get hindi => 'हिन्दी';

  @override
  String get german => 'das Deutsche';

  @override
  String get spanish => 'el español';

  @override
  String get headNeck => '머리 & 목';

  @override
  String get pelvisLeg => '골반 & 다리';

  @override
  String get scoliosis => '척추 균형';

  @override
  String get movement => '동적 움직임';

  @override
  String get advice => '운동 가이드';

  @override
  String get webTitle => 'AI 기반 자세 및 신체 균형 분석';

  @override
  String get webSubtitle =>
      'ML Kit를 통해 거북목 패턴, 척추 균형, 걷는 습관을 정밀하게 분석하고 나에게 꼭 맞는 맞춤형 운동 루틴을 제안받으세요.';

  @override
  String get downloadOnAndroid => 'Google Play에서 다운로드';

  @override
  String get downloadOnIOS => 'App Store에서 다운로드';

  @override
  String get featureGait => '걷기 패턴 분석';

  @override
  String get featureGolf => '골프 스윙 분석';

  @override
  String get footerCopyright => '© 2025 AxisCompany. All rights reserved.';

  @override
  String reportListTitleFormat(
      String name, String gender, String analysisType, String date) {
    return '$name($gender) $analysisType, $date';
  }

  @override
  String reportListItemTitle(String name, String gender) {
    return '$name ($gender)';
  }

  @override
  String reportListItemSubtitle(String analysisType, String date) {
    return '$analysisType | $date';
  }

  @override
  String get unknown => '확인 불가';

  @override
  String errorUnsupportedAnalysisType(String type) {
    return '\'$type\' 유형의 결과 화면을 열 수 없습니다.';
  }

  @override
  String get saveToDevice => '기기에 저장';

  @override
  String pdfSaved(String path) {
    return '리포트가 저장되었습니다:\n$path';
  }

  @override
  String pdfSaveFailed(String error) {
    return '리포트 저장 실패: $error';
  }

  @override
  String get labelName => '이름';

  @override
  String get labelGender => '성별';

  @override
  String get labelAnalysisType => '분석 항목';

  @override
  String get labelDate => '측정일';

  @override
  String get golfAnalysisTitle => '골프 분석';

  @override
  String get postureAnalysisTitle => '자세 분석';

  @override
  String get genderMale => '남성';

  @override
  String get genderFemale => '여성';

  @override
  String get postureAnalysis => '자세 분석';

  @override
  String get headAndNeck => '머리 & 목 분석';

  @override
  String get pelvisAndLegs => '골반 & 다리 분석';

  @override
  String get scoliosisAnalysis => '신체 균형 분석';

  @override
  String get overheadSquat => '오버헤드 스쿼트 분석';

  @override
  String get slrTest => '다리 올리기 유연성 분석';

  @override
  String get slsAnalysis => '한다리 서기 분석 (SLS)';

  @override
  String get movementAnalysis => '움직임 분석';

  @override
  String get gaitAnalysis => '걷기 분석';

  @override
  String get analysisHipleg => '골반 & 다리 분석';

  @override
  String get analysisPosture => '자세 분석';

  @override
  String get analysisHeadNeck => '머리 & 목 분석';

  @override
  String get analysisSpine => '척추 & 골반 분석';

  @override
  String get analysisScoliosis => '척추 균형 분석';

  @override
  String get analysisOverheadSquat => '오버헤드 스쿼트 분석';

  @override
  String get analysisMovement => '움직임 분석';

  @override
  String get analysisGait => '걷기 분석';

  @override
  String get analysisGolf => '골프 분석';

  @override
  String get exercise => '운동';

  @override
  String get exerciseAdvice => '맞춤형 루틴';

  @override
  String get home => '홈';

  @override
  String get restcount => '휴식 횟수';

  @override
  String get exercisecount => '운동 횟수';

  @override
  String get title => '제목';

  @override
  String get report => '분석 리포트';

  @override
  String get counseling => '전문가 상담';

  @override
  String get settings => '설정';

  @override
  String get update => '업데이트';

  @override
  String get reportScreenTitle => '분석 리포트';

  @override
  String get counselingScreenTitle => '문의하기';

  @override
  String get settingsScreenTitle => '설정';

  @override
  String get updateScreenTitle => '업데이트';

  @override
  String get deviceSettings => '기기 설정';

  @override
  String get measurementManual => '측정 매뉴얼';

  @override
  String get appInformation => '주의사항 및 앱 정보';

  @override
  String get deleteReport => '리포트 삭제';

  @override
  String get cancel => '취소';

  @override
  String get deleteSelectedItems => '선택 삭제';

  @override
  String get deleteConfirmation => '삭제 확인';

  @override
  String deleteConfirmationMessage(int count) {
    return '선택한 $count개의 리포트를 삭제하시겠습니까?';
  }

  @override
  String get delete => '삭제';

  @override
  String reportsDeleted(int count) {
    return '$count개의 리포트가 삭제되었습니다.';
  }

  @override
  String get noSavedReports => '저장된 리포트가 없습니다.';

  @override
  String errorOccurred(String error) {
    return '오류 발생: $error';
  }

  @override
  String pdfOpenError(String message) {
    return '뷰어를 열 수 없습니다: $message';
  }

  @override
  String get pdfNotFoundError => '파일을 찾을 수 없습니다. 삭제되었을 수 있습니다.';

  @override
  String get enterInquiryTitle => '문의 제목을 입력하세요.';

  @override
  String get content => '내용';

  @override
  String get enterInquiryContent => '문의 내용을 입력하세요.';

  @override
  String get send => '보내기';

  @override
  String get fillAllFields => '제목과 내용을 모두 입력해주세요.';

  @override
  String get emailAppError => '메일 앱을 열 수 없습니다. 기기에 메일 앱이 설치되어 있는지 확인해주세요.';

  @override
  String get latestVersion => '최신 버전을 사용 중입니다';

  @override
  String currentVersion(String version) {
    return '현재 버전: $version';
  }

  @override
  String get whatsNew => '새로운 기능';

  @override
  String get releaseDate => 'v1.0.0 (2026/01/23)';

  @override
  String get releaseNotes =>
      '- 정식 서비스가 출시되었습니다.\n- 다음 업데이트에서 손목, 발목 강화 운동이 추가될 예정입니다.';

  @override
  String get selectVideo => '동영상 선택';

  @override
  String get takeVideoWithCamera => '동영상 촬영';

  @override
  String get selectVideoFromGallery => '갤러리에서 선택';

  @override
  String get videoAnalysisFailed => '영상에서 자세를 분석할 수 없습니다.';

  @override
  String videoAnalysisError(String error) {
    return '영상 분석 오류: $error';
  }

  @override
  String get pleaseAnalyzeAtLeastOneVideo => '최소 하나 이상의 영상을 분석해주세요.';

  @override
  String get reportInfoInputTitle => '리포트 정보 입력';

  @override
  String get nameLabel => '이름';

  @override
  String get pleaseEnterName => '이름을 입력해주세요.';

  @override
  String get sexLabel => '성별';

  @override
  String get male => '남성';

  @override
  String get female => '여성';

  @override
  String get createPdf => '리포트 생성';

  @override
  String pdfCreationError(String error) {
    return '리포트 생성 실패: $error';
  }

  @override
  String get touchToSelectVideo => '화면을 터치하여 동영상을 선택하세요';

  @override
  String get touchToSelectGaitVideo => '화면을 터치하여 걷기 영상을 선택하세요';

  @override
  String get editAndAnalyzeImage => '이미지 편집 및 분석';

  @override
  String get complete => '완료';

  @override
  String get cropImage => '이미지 자르기';

  @override
  String get faceNotFound => '얼굴을 찾을 수 없습니다.';

  @override
  String get poseNotFound => '포즈를 인식할 수 없습니다.';

  @override
  String get analysisDiagnosisResult => '분석 결과';

  @override
  String get allAnglesNormal => '모든 신체 각도가 정상 범위 내에 있습니다.';

  @override
  String get confirm => '확인';

  @override
  String get crop => '자르기';

  @override
  String get removeBackground => '배경 제거';

  @override
  String get blurFace => '얼굴 보호';

  @override
  String get startAnalysis => '분석 시작';

  @override
  String pdfViewerError(String message) {
    return '뷰어를 열 수 없습니다: $message';
  }

  @override
  String cameraErrorPhoto(String error) {
    return '사진 촬영 실패: $error';
  }

  @override
  String cameraErrorVideoStart(String error) {
    return '녹화 시작 실패: $error';
  }

  @override
  String cameraErrorVideoStop(String error) {
    return '영상 저장 실패: $error';
  }

  @override
  String get levelCorrect => '수평이 맞습니다';

  @override
  String get recording => '녹화중';

  @override
  String get pleaseCompleteAllAnalyses => '모든 측면의 자세 분석을 완료해주세요.';

  @override
  String get selectImage => '이미지 선택';

  @override
  String get takePhotoWithCamera => '사진 촬영';

  @override
  String get selectFromGallery => '갤러리에서 선택';

  @override
  String get touchToStart => '화면을 터치하세요';

  @override
  String get recommendedExercises => '운동 루틴';

  @override
  String get completeAnalysisForRecommendations =>
      '자세 분석을 먼저 진행해주세요.\n분석 결과에 따른 맞춤형 운동을 추천해 드립니다.';

  @override
  String get cfsLabel => '머리 전방 기울기';

  @override
  String get cesLabel => '편평한 목';

  @override
  String get crsLabel => '경추 회전';

  @override
  String get tfsLabel => '굽은 등';

  @override
  String get tesLabel => '편평한 등(흉추)';

  @override
  String get lfsLabel => '편평한 등(요추)';

  @override
  String get lesLabel => '과도한 허리 아치';

  @override
  String get lumbarDisc => '허리 민감도 케어';

  @override
  String get patLabel => '골반 전방 경사';

  @override
  String get pptLabel => '골반 후방 경사';

  @override
  String get kvalLabel => '무릎 안쪽 쏠림';

  @override
  String get kvarLabel => '무릎 바깥 벌어짐';

  @override
  String get kneepain => '무릎 컨디션 케어';

  @override
  String get psLabel => '발 내측 쏠림';

  @override
  String get ssLabel => '발 외측 쏠림';

  @override
  String get idsLabel => '발목 가동성';

  @override
  String get habdsLabel => '고관절 외전 패턴';

  @override
  String get haddsLabel => '고관절 내전 패턴';

  @override
  String get sisLabel => '어깨 집힘 완화';

  @override
  String get mypage => '마이페이지';

  @override
  String get mypageExerciseTitle => '나의 루틴 운동';

  @override
  String get addExercisePrompt => '운동을 추가해보세요.';

  @override
  String get searchExerciseHint => '운동 검색...';

  @override
  String get exerciseAlreadyAdded => '이미 추가된 운동입니다.';

  @override
  String get appSettingsTitle => '앱 설정';

  @override
  String get autoNavigateSettingTitle => '완료 시 다음 운동으로 자동 이동';

  @override
  String get autoNavigateEnabledSubtitle => '세트 완료 시 다음 운동으로 자동으로 넘어갑니다.';

  @override
  String get autoNavigateDisabledSubtitle => '완료 후 \'다음 단계\' 버튼을 눌러 직접 이동합니다.';

  @override
  String get nextStageButton => '다음 단계';

  @override
  String get allExercisesCompleted => '오늘의 운동 완료!';

  @override
  String get stopExercise => '중단';

  @override
  String get consultation => '상담하기';

  @override
  String get analyzingMessage => '분석 중입니다... 약 1분 정도 소요될 수 있습니다.';

  @override
  String get instructionTitle => '\"Human Position Evaluation\" 앱 사용 가이드';

  @override
  String get instructionIntro =>
      'Human Position Evaluation 앱을 이용해 주셔서 감사합니다.\n\n본 서비스는 최신 인공지능(AI) 기술을 활용하여 사용자의 자세를 정밀하게 분석하고, 건강한 신체 균형을 되찾을 수 있도록 돕는 스마트 솔루션입니다. 복잡한 장비 없이 스마트폰 사진 한 장으로 체형의 불균형을 확인하고, 나에게 꼭 맞는 맞춤형 운동 가이드를 받아보세요.';

  @override
  String get instructionFeaturesTitle => '주요 기능 소개';

  @override
  String get instructionFeaturesIntro => '사용자의 필요에 맞춘 체계적인 분석 기능을 제공합니다.';

  @override
  String get instructionFeaturePosture =>
      '* 자세 균형 분석: 정면, 측면, 후면의 모습을 통해 머리부터 발끝까지 전신 밸런스를 종합적으로 분석합니다.';

  @override
  String get instructionFeatureHeadNeck =>
      '* 머리와 목 분석: 거북목 패턴이나 일자목 정렬 등 현대인의 주요 경추 문제를 집중적으로 분석합니다.';

  @override
  String get instructionFeaturePelvisLegs =>
      '* 골반과 다리 분석: 골반 기울기와 다리 정렬 상태(O다리/X다리 경향)를 체크합니다.';

  @override
  String get instructionFeatureScoliosis =>
      '* 척추 균형 분석: 간단한 동작으로 척추의 좌우 대칭과 정렬 상태를 스크리닝합니다.';

  @override
  String get instructionFeatureReport =>
      '* 분석 리포트: 모든 분석 결과는 상세한 수치와 설명이 담긴 리포트로 저장되어 변화를 추적할 수 있습니다.';

  @override
  String get instructionFeatureAdvice =>
      '* 운동 조언: 분석 결과를 바탕으로 개인에게 꼭 필요한 맞춤형 운동 루틴을 추천합니다.';

  @override
  String get instructionHowToUseTitle => '앱 사용 방법 (단계별 가이드)';

  @override
  String get instructionStep1Title => '1. 분석 메뉴 선택';

  @override
  String get instructionStep1Desc =>
      '홈 화면에서 분석하고 싶은 항목(예: \'자세 균형 분석\')을 선택합니다.';

  @override
  String get instructionStep2Title => '2. 촬영 준비 및 사진 선택';

  @override
  String get instructionStep2Desc =>
      '카메라 아이콘을 터치하여 직접 촬영하거나 갤러리에서 사진을 불러오세요. 정확한 분석을 위해 아래 \'주의사항\' 섹션을 참고해 주세요.';

  @override
  String get instructionStep3Title => '3. 이미지 편집 (선택 사항)';

  @override
  String get instructionStep3Desc =>
      '사진이 나타나면 \'자르기\' 도구를 사용하여 전신이 꽉 차게 조절하세요. 배경 제거 및 얼굴 보호 기능을 사용할 수 있습니다.';

  @override
  String get instructionStep4Title => '4. 분석 실행 및 결과 확인';

  @override
  String get instructionStep4Desc =>
      '\'분석 시작\' 버튼을 누르면 AI가 정렬 상태를 분석합니다. 잠시만 기다리시면 분석 결과가 팝업으로 표시됩니다.';

  @override
  String get instructionStep5Title => '5. 분석 리포트 생성';

  @override
  String get instructionStep5Desc =>
      '모든 방향의 촬영을 완료하면 하단의 버튼이 활성화됩니다. 상세 수치가 담긴 전체 보고서를 확인하고 저장하세요.';

  @override
  String get instructionPrecautionsTitle => '정확한 분석을 위한 필수 사항';

  @override
  String get instructionPrecautionsIntro =>
      'AI 분석의 정확도는 사진 품질에 큰 영향을 받습니다. 다음 가이드를 준수해 주세요.';

  @override
  String get instructionPrecautionsClothing =>
      '1. 복장: 신체 라인이 잘 보이는 타이트한 운동복을 권장합니다. 헐렁한 옷은 관절 위치 인식을 방해합니다.';

  @override
  String get instructionPrecautionsBackground =>
      '2. 배경: 무늬나 복잡한 물건이 없는 단순하고 밝은 벽에서 촬영하는 것이 가장 좋습니다.';

  @override
  String get instructionPrecautionsLighting =>
      '3. 조명: 그림자가 몸을 가리지 않도록 밝고 고른 조명 아래에서 촬영해 주세요.';

  @override
  String get instructionPrecautionsPose =>
      '4. 자세: 의식적으로 바르게 서려 하기보다, 평소처럼 가장 편안하고 자연스러운 상태로 서 주세요.';

  @override
  String get instructionPrecautionsAngle =>
      '5. 각도: 카메라를 신체 중앙(배꼽 높이)에 수평으로 맞추고 몸과 정면 혹은 수직이 되게 촬영해 주세요.';

  @override
  String get instructionPrecautionsFullBody =>
      '6. 전신 촬영: 머리끝부터 발끝까지 잘리지 않게 한 화면에 담아야 합니다.';

  @override
  String get instructionDisclaimerTitle => '이용 전 주의사항 및 면책 조항';

  @override
  String get instructionDisclaimerMedicalTitle => '1. 서비스의 한계';

  @override
  String get instructionDisclaimerMedical1 =>
      '* 본 앱은 신체 관리를 돕는 **보조적인 웰니스 도구**이며, 의료 기기가 아닙니다.';

  @override
  String get instructionDisclaimerMedical2 =>
      '* 분석 결과와 정보는 참고용이며, 전문적인 의료 조언을 대체할 수 없습니다.';

  @override
  String get instructionDisclaimerMedical3 =>
      '* 더 상세한 평가는 전문가와 상담하시는 것을 권장드립니다.';

  @override
  String get instructionDisclaimerTechnicalTitle => '2. 기술적 한계';

  @override
  String get instructionDisclaimerTechnical1 =>
      '* 분석 결과는 AI 기술을 기반으로 하며, 촬영 환경(조명, 배경, 복장 등)에 따라 오차가 발생할 수 있습니다.';

  @override
  String get instructionDisclaimerTechnical2 =>
      '* 계산된 수치는 약간의 오차 범위를 포함할 수 있습니다.';

  @override
  String get instructionDisclaimerExerciseTitle => '3. 운동 시 주의사항';

  @override
  String get instructionDisclaimerExercise1 =>
      '* 추천 운동은 일반적인 가이드라인이며 효과는 개인마다 다를 수 있습니다.';

  @override
  String get instructionDisclaimerExercise2 =>
      '* 운동 중 통증이나 불편함이 느껴지면 즉시 중단하고 전문가의 조언을 받으세요.';

  @override
  String get instructionDisclaimerSupportTitle => '4. 문의 및 지원';

  @override
  String get instructionDisclaimerSupportDesc =>
      '이용 중 궁금한 점이 있다면 하단 메뉴의 **`전문가 상담`** 기능을 통해 문의해 주세요.';

  @override
  String get instructionOutro => 'HPE와 함께 건강한 자세와 신체 균형을 찾아가시길 바랍니다.';

  @override
  String get measurementManualContent =>
      '## 1. 정적 자세 분석 (신체 정렬)\n\n<수평 밸런스>\n- 입술 수평 (NMA) : 얼굴의 대칭 및 기울기 확인\n- 눈 높이 : 시선과 머리의 수평 균형 체크\n- 귀 높이 : 양쪽 귀의 높이 차이 확인 (목 정렬)\n- 어깨 수평 : 양쪽 어깨의 높낮이 차이 확인\n- 골반 수평 : 골반의 좌우 균형 및 다리 길이 차이 추정\n- 무릎 수평 : 무릎 위치의 수평 정렬 확인\n- 발목 수평 : 발목 정렬의 대칭 확인\n\n<수직 정렬>\n- 뒤꿈치 정렬 (AHA) : 뒤꿈치 선을 통한 발목 안팎 쏠림 체크\n- 머리 기울기 (HNA) : 몸 중앙선 대비 머리의 위치 확인\n\n<관절 각도 및 정렬>\n- 팔꿈치 정렬 (WESA) : 팔꿈치에서의 팔의 자연스러운 각도\n- 상체 정렬 (ESHA) : 상체 전반의 자세 라인\n- 몸통 기울기 (SHKA) : 측면에서 본 상체의 기울기 정도\n- 다리 정렬 (KVA) : 무릎 정렬 확인 (O다리/X다리 경향)\n- Q각 : 무릎 안정성 및 정렬 상태 지표\n- 발목 각도 (KAFA) : 무릎 대비 발의 정렬 관계\n\n<측면 프로필 (척추 곡선)>\n- 거북목 각도 (CVA) : 어깨 대비 머리가 앞으로 나간 정도\n- 목 곡선 (C-Curve) : 목의 자연스러운 커브 상태 확인\n- 등 곡선 (Thoracic) : 등 상부의 굽음 정도 확인\n- 허리 곡선 (Lumbar) : 허리의 아치 상태 확인\n- 골반 경사 (PTA) : 골반의 앞/뒤 기울기 상태\n\n<척추 대칭 스크리닝>\n- 좌우 대칭성 : 양측면 각도 비교를 통한 신체 균형 추정\n\n---\n\n## 2. 걷기 패턴 분석 (걷기 습관)\n\n<걷기 주요 단계>\n- 발꿈치 닿기 : 발꿈치가 지면에 닿는 순간 (충격 흡수)\n- 중간 디딤기 : 한 발로 체중을 지탱하는 안정성 단계\n- 발가락 떼기 : 추진력을 얻어 발을 떼는 단계\n- 다리 흔들기 : 발이 공중에서 이동하는 단계\n\n<주요 지표>\n- 발 진행 각도 (FPA) : 걷는 방향 대비 발의 안팎 각도\n- 보폭 : 한 발짝의 거리\n- 활보장 : 한 주기(두 발짝)의 거리\n- 걷기 속도 : 걷는 빠르기 (m/s)\n\n---\n\n## 3. 골프 스윙 분석\n\n<스윙 단계>\n- 어드레스 : 준비 자세\n- 탑 : 백스윙의 정점\n- 임팩트 : 타격 순간\n- 피니시 : 마무리 및 균형\n\n<성과 지표>\n- X-팩터 : 어깨와 골반의 회전 차이 (코어 에너지)\n- 스웨이 : 백스윙 시 골반이 타겟 반대로 밀리는 현상\n- 슬라이드 : 다운스윙 시 골반이 타겟 쪽으로 밀리는 현상\n- 척추 역각 : 탑에서 척추가 타겟 방향으로 꺾이는 현상\n- 자세 유지 : 스윙 전 과정에서의 척추 각도 유지 능력\n\n---\n\n## 4. 다리 올리기 유연성 테스트\n\n<개요>\n- 누운 상태에서 다리를 들어 올려 하체 유연성과 허리 컨디션을 확인\n\n<참고 가이드>\n- 0° ~ 30° : 가동 범위 제한 (뻣뻣함이 강한 상태)\n- 30° ~ 70° : 타이트함 감지 (유연성 관리 필요)\n- 70°+ : 양호한 유연성 (건강한 상태)';

  @override
  String get autoStartExerciseTitle => '운동 자동 시작 ';

  @override
  String get autoStartExerciseSubtitle =>
      '시작 및 다음 단계 이동 시 설정된 시간만큼 휴식 후 시작합니다.';

  @override
  String get workoutTimeOptionsTitle => '운동 시간 옵션 설정';

  @override
  String get workoutTimeOptionsSubtitle => '운동 화면에 표시할 시간 단위를 선택하세요.';

  @override
  String get workoutRepsOptionsTitle => '세트/횟수 옵션 설정';

  @override
  String get workoutRepsOptionsSubtitle => '운동 화면에 표시할 횟수 단위를 선택하세요.';

  @override
  String get restDurationTitle => '준비 휴식 설정 (최대 20초)';

  @override
  String restDurationSubtitle(int duration) {
    return '다음 단계 전 대기 시간: $duration초';
  }

  @override
  String get repIntervalTitle => '반복 간격 설정 (1-3초)';

  @override
  String repIntervalSubtitle(int interval) {
    return '신호음 간격: $interval초';
  }

  @override
  String get autoStartWorkoutTitle => '기본 운동 자동 시작';

  @override
  String get autoStartWorkoutHint => '옵션 선택';

  @override
  String get appSettingsAutoFullScreenTitle => '운동 시작 시 자동 전체 화면';

  @override
  String get appSettingsAutoFullScreenSubtitle =>
      '\'시작\' 신호 후 운동 가이드를 화면에 가득 채웁니다.';

  @override
  String get golfAnalysisSettings => '골프 분석 설정';

  @override
  String get proModeTitle => '프로 기준 적용';

  @override
  String get proModeDesc => 'PGA 투어 평균 기반의 정밀 분석';

  @override
  String get amateurModeDesc => '일반 골퍼를 위한 현실적인 분석';

  @override
  String get unitSets => '세트';

  @override
  String get unitReps => '회';

  @override
  String get unitSeconds => '초';

  @override
  String get resumeExercise => '다시 시작';

  @override
  String get quitExercise => '그만하기';

  @override
  String get exerciseStart => '시작!';

  @override
  String get rest => '휴식';

  @override
  String get restStart => '휴식 시작';

  @override
  String get nextStage => '다음 운동';

  @override
  String autoStartMessage(int duration) {
    return '$duration초 후 시작합니다';
  }

  @override
  String get staticInspection => '정적 균형 체크';

  @override
  String get movementInspection => '동적 움직임 체크';

  @override
  String get diseaseExercise => '맞춤형 루틴';

  @override
  String get sportsExercise => '스포츠 보조 운동';

  @override
  String get neck => '목';

  @override
  String get shoulder => '어깨';

  @override
  String get back => '등';

  @override
  String get lumbar => '허리';

  @override
  String get pelvis => '골반';

  @override
  String get knee => '무릎';

  @override
  String get ankleFoot => '발목/발';

  @override
  String get elbow => '팔꿈치';

  @override
  String get wristHand => '손목/손';

  @override
  String get golfExercise => '골프 운동';

  @override
  String get contentPreparing => '콘텐츠 준비 중입니다.';

  @override
  String get antalgicGaitTitle => '보상 걸음 패턴';

  @override
  String antalgicGaitDesc(String normalSpeed) {
    return '• 걷기 속도 저하: 불편함으로 인해 천천히 걷는 경향입니다. (정상 약 $normalSpeed m/s)';
  }

  @override
  String get spasticGaitTitle => '뻣뻣한 패턴';

  @override
  String get spasticGaitDesc => '• 부자연스러운 움직임: 다리를 끌거나 뻣뻣하게 걷는 경향입니다.';

  @override
  String get ataxicGaitTitle => '불안정한 패턴';

  @override
  String ataxicGaitDesc(String normalWidth) {
    return '• 넓은 보폭: 균형을 잡기 위해 발을 넓게 벌리는 경향입니다. (정상 약 $normalWidth cm)';
  }

  @override
  String get parkinsonianGaitTitle => '좁은 보폭 패턴';

  @override
  String get parkinsonianGaitDesc => '• 짧고 빠른 걸음: 보폭이 줄고 발을 끄는 듯한 빠른 걸음입니다.';

  @override
  String get steppageGaitTitle => '높은 발걸음 패턴';

  @override
  String get steppageGaitDesc =>
      '• 높은 무릎 들기: 발끝이 걸리지 않도록 발을 높게 들어 올리는 보상 작용입니다.';

  @override
  String get myopathicGaitTitle => '흔들리는 걷기';

  @override
  String get myopathicGaitDesc => '• 좌우 흔들림: 안정성을 유지하기 위해 뒤뚱거리며 걷는 경향입니다.';

  @override
  String get earLevel => '귀 수평';

  @override
  String get shoulderLevel => '어깨 수평';

  @override
  String get hipLevel => '골반 수평';

  @override
  String get kneeLevel => '무릎 수평';

  @override
  String get ankleLevel => '발목 수평';

  @override
  String get footLevel => '발끝 수평';

  @override
  String get elbowLevel => '팔꿈치 수평';

  @override
  String get wristLevel => '손목 수평';

  @override
  String get elbowAngle => '팔꿈치 각도';

  @override
  String get shoulderAngle => '어깨 각도';

  @override
  String get hipAngle => '고관절 각도';

  @override
  String get hipAddAbd => '고관절 내/외전';

  @override
  String get kneeAngle => '무릎 각도';

  @override
  String get ankleAngle => '발목 각도';

  @override
  String get headLevel => '머리 수평';

  @override
  String get lumbarLordosis => '과도한 허리 아치';

  @override
  String get pelvicTilt => '골반 기울기';

  @override
  String get spineForwardTilt => '척추 전방 기울기';

  @override
  String get kneeFlex => '무릎 굽힘';

  @override
  String get shoulderTurn => '어깨 회전';

  @override
  String get hipTurn => '골반 회전';

  @override
  String get shoulderTilt => '어깨 기울기';

  @override
  String get hipTilt => '골반 기울기';

  @override
  String get hipLateralShift => '골반 측면 이동';

  @override
  String get kneeAlignment => '무릎 정렬';

  @override
  String get footProgression => '발 진행 각도';

  @override
  String get heelAlignment => '뒤꿈치 정렬';

  @override
  String get eyeLevel => '눈 수평';

  @override
  String get mouthLevel => '입술 수평';

  @override
  String get lumbarLevel => '요추 수평';

  @override
  String get hipAdduction => '고관절 내전/외전';

  @override
  String get kneeValgusAngle => '무릎 안쪽 각도';

  @override
  String get qAngle => 'Q각';

  @override
  String get ankleAngleAA => '발목 정렬 각도';

  @override
  String get ankleHeelAngle => '발목-뒤꿈치 각도';

  @override
  String get footDirection => '발 방향';

  @override
  String get femurRotation => '허벅지 회전';

  @override
  String get kneePosition => '무릎 위치';

  @override
  String get pelvicTiltPosterior => '골반 기울기';

  @override
  String get heelRise => '뒤꿈치 들림';

  @override
  String get cvaName => '머리 전방 정렬';

  @override
  String get cmaName => '두개 정렬 각도';

  @override
  String get claName => '목 곡선 각도';

  @override
  String get tkaName => '등 곡선 각도';

  @override
  String get llaName => '허리 곡선 각도';

  @override
  String get ptaName => '골반 기울기 각도';

  @override
  String get nmaName => '입술 수평 각도';

  @override
  String get asaName => '어깨 기울기 각도';

  @override
  String get hnaName => '머리-목 각도';

  @override
  String get haaName => '머리-팔 각도';

  @override
  String get noseEarAngle => '코-귀 정렬';

  @override
  String get normalState => '정상';

  @override
  String get abnormalState => '관리 필요';

  @override
  String get cautionState => '주의';

  @override
  String get leftSide => '좌';

  @override
  String get rightSide => '우';

  @override
  String get outside => '바깥쪽';

  @override
  String get inside => '안쪽';

  @override
  String get neutral => '중립';

  @override
  String get inward => '안으로';

  @override
  String get outward => '밖으로';

  @override
  String get pat => '전방경사';

  @override
  String get ppt => '후방경사';

  @override
  String get diagnosisResult => '결과';

  @override
  String get analyzedViews => '분석된 방향';

  @override
  String get measurementValue => '측정값';

  @override
  String get overactiveMuscles => '활성도가 높은 근육';

  @override
  String get underactiveMuscles => '활성도가 낮은 근육';

  @override
  String get gaitAnalysisReport => '걷기 분석 리포트';

  @override
  String get gaitSummaryTitle => '걷기 분석 요약';

  @override
  String get abnormalGaitDiagnosisTitle => '걷기 패턴 체크';

  @override
  String get normalGait => '안정적인 걷기';

  @override
  String get normalGaitMessage => '안정적인 걷기 패턴입니다.';

  @override
  String get keyFramesTitle => '주요 장면';

  @override
  String get cycleGraphsTitle => '걷기 주기 그래프';

  @override
  String get hipAngleGraph => '고관절 각도';

  @override
  String get kneeAngleGraph => '무릎 각도';

  @override
  String get ankleAngleGraph => '발목 각도';

  @override
  String get footAngleGraph => '발 각도';

  @override
  String get shareResult => '결과 공유하기';

  @override
  String get pdfGeneratingMessage => '리포트를 생성 중입니다...';

  @override
  String get analysisDate => '분석 날짜';

  @override
  String get totalStrides => '총 걸음(Stride):';

  @override
  String get totalSteps => '총 발짝(Step):';

  @override
  String get avgStrideLength => '평균 한걸음 길이:';

  @override
  String get avgStepLength => '평균 보폭:';

  @override
  String get avgStepWidth => '평균 보폭 너비:';

  @override
  String get avgCadence => '평균 분당 걸음 수:';

  @override
  String get avgStrideTime => '평균 한걸음 시간:';

  @override
  String get avgStepTime => '평균 보폭 시간:';

  @override
  String get avgWalkingSpeed => '평균 걷기 속도:';

  @override
  String get heelStrike => '발꿈치 닿기';

  @override
  String get midStance => '중간 디딤기';

  @override
  String get toeOff => '발가락 떼기';

  @override
  String get midSwing => '중간 흔들기';

  @override
  String get cycleEnd => '주기 완료';

  @override
  String get left => '좌';

  @override
  String get right => '우';

  @override
  String get sideRight => '오른쪽';

  @override
  String get sideLeft => '왼쪽';

  @override
  String get summaryTab => '요약';

  @override
  String get diagnosisTab => '패턴 분석';

  @override
  String get keyFramesTab => '주요 장면';

  @override
  String get graphsTab => '데이터 그래프';

  @override
  String get noGaitCyclesFound => '걷기 주기를 찾을 수 없습니다.';

  @override
  String get noGaitPhasesFound => '걷기 단계를 찾을 수 없습니다.';

  @override
  String get dataNotFound => '데이터를 찾을 수 없습니다.';

  @override
  String get imageLoadFailed => '이미지 로드 실패';

  @override
  String get noImage => '이미지 없음';

  @override
  String get majorAngleMeasurements => '주요 각도 측정치';

  @override
  String get measurementItem => '측정 항목';

  @override
  String get measuredAngle => '측정 각도';

  @override
  String get noGaitCyclesForGraph => '그래프 데이터가 부족합니다.';

  @override
  String get pdfShareError => 'PDF 공유 실패';

  @override
  String get diySettingTitle => '운동 설정';

  @override
  String get autoStartWorkoutSettingTitle => '자동 시작 설정';

  @override
  String get repsType => '횟수형';

  @override
  String get timeType => '시간형';

  @override
  String get setsLabel => '세트';

  @override
  String get repsLabel => '회';

  @override
  String get timeLabel => '시간(초)';

  @override
  String get apply => '적용';

  @override
  String get save => '저장';

  @override
  String get restartExercise => '다시 시작';

  @override
  String get trimVideoTitle => '영상 편집';

  @override
  String get trimSave => '저장 및 분석';

  @override
  String get trimLoading => '영상을 불러오는 중입니다...';

  @override
  String get trimError => '영상 로드 실패';

  @override
  String get trimSaveSuccess => '영상이 저장되었습니다';

  @override
  String get slrResultUnder35 =>
      '35° 미만: 고관절 가동성 제한이나 둔근 긴장일 가능성이 높습니다. 유연성 운동을 권장합니다.';

  @override
  String get slrResult35to70 =>
      '35° ~ 70° : 햄스트링이나 허리의 상당한 뻣뻣함이 감지되었습니다. 날카로운 통증이나 저림이 발생하면 **중단하고 전문가의 조언을 구하세요**.';

  @override
  String get slrResultOver70 =>
      '70° 이상: 양호한 유연성 범위입니다. 당김은 근육의 일시적인 긴장 때문일 수 있습니다.';

  @override
  String get diagnosisNormalMessage => '좋은 정렬입니다! 건강한 범위 내에 있습니다.';

  @override
  String get diagnosisNoLogic => '해당 항목의 분석 로직이 없습니다.';

  @override
  String get rightLeg => '[오른쪽 다리]';

  @override
  String get leftLeg => '[왼쪽 다리]';

  @override
  String get slrNoData => '유연성 테스트 데이터가 없습니다.';

  @override
  String get slrAbnormalUnder35 => '유연성 테스트 관리 필요 (< 35°)';

  @override
  String get slrPositive35to70 => '유연성 테스트 가동성 제한 (35°~70°)';

  @override
  String get slrNegativeOver70 => '유연성 테스트 양호 (> 70°)';

  @override
  String get cfsName => '머리 전방 기울기 패턴';

  @override
  String get cesName => '편평한 목 패턴';

  @override
  String get crsName => '목 회전 불균형 패턴';

  @override
  String get wesaVarusName => '팔꿈치 안쪽 휘어짐';

  @override
  String get wesaValgusName => '팔꿈치 바깥 휘어짐';

  @override
  String get tfsName => '굽은 등 패턴';

  @override
  String get tesName => '편평한 등 패턴';

  @override
  String get lesName => '과도한 허리 아치 패턴';

  @override
  String get lfsName => '편평한 허리 패턴';

  @override
  String get lrsName => '허리 회전 불균형 패턴';

  @override
  String get patName => '골반 전방 경사';

  @override
  String get pptName => '골반 후방 경사';

  @override
  String get kvarName => '내반슬 (O다리)';

  @override
  String get kvalName => '외반슬 (X다리)';

  @override
  String get haddsName => '고관절 내전 패턴';

  @override
  String get habdsName => '고관절 외전 패턴';

  @override
  String get psName => '내측 쏠림 패턴 (평발 성향)';

  @override
  String get ssName => '외측 쏠림 패턴 (고족궁 성향)';

  @override
  String get idsName => '발목 가동성 제한 패턴';

  @override
  String get intoeingName => '안짱다리';

  @override
  String get outtoeingName => '팔자다리';

  @override
  String get squatFeetTurnOut => '발끝 벌어짐';

  @override
  String get squatFeetFlatten => '발 아치 가라앉음';

  @override
  String get squatKneesInward => '무릎 모임';

  @override
  String get squatKneesOutward => '무릎 벌어짐';

  @override
  String get squatExcessiveLean => '상체 과도한 숙임';

  @override
  String get squatLowBackArches => '허리 과도한 꺾임';

  @override
  String get squatLowBackRounds => '허리 둥글게 말림';

  @override
  String get squatArmsFallForward => '팔이 앞으로 떨어짐';

  @override
  String get squatHeelsRise => '뒤꿈치 들림';

  @override
  String get squatAsymmetricShift => '중심 한쪽 쏠림';

  @override
  String get descCFS =>
      '확인된 패턴: 머리 전방 기울기 자세 \n\n[추천 루틴]\n1. 턱 당기기\n2. 등 상부 신전\n3. 벽에 대고 서기\n4. 승모근 이완 스트레칭';

  @override
  String get descCES =>
      '확인된 패턴: 편평한 목 / 과도한 젖힘 \n\n[추천 루틴]\n1. 심부 경추 굴곡근 강화\n2. 후두하근 이완 마사지\n3. 캣-카우 스트레칭\n4. 어깨 으쓱하기';

  @override
  String get descCRS =>
      '확인된 패턴: 목 회전 불균형 \n\n[추천 루틴]\n1. 목 회전 스트레칭\n2. 견갑거근 스트레칭\n3. 흉추 회전 (오픈 북)\n4. 목 등척성 버티기';

  @override
  String get descTFS =>
      '확인된 패턴: 굽은 등 \n\n[추천 루틴]\n1. 폼롤러 등 신전\n2. 코브라 자세\n3. 밴드 당기기\n4. 월 엔젤';

  @override
  String get descTES =>
      '확인된 패턴: 편평한 등 \n\n[추천 루틴]\n1. 고양이 자세 (등 둥글게)\n2. 흉추 회전\n3. 전거근 강화\n4. 흉곽 확장 호흡';

  @override
  String get descLES =>
      '확인된 패턴: 과도한 허리 아치 \n\n[추천 루틴]\n1. 복부 강화 (데드버그)\n2. 고관절 앞쪽 스트레칭\n3. 햄스트링 강화 (브릿지)\n4. 플랭크';

  @override
  String get descLFS =>
      '확인된 패턴: 편평한 허리 \n\n[추천 루틴]\n1. 맥켄지 익스텐션\n2. 햄스트링 스트레칭\n3. 고관절 굴곡근 강화\n4. 슈퍼맨 자세';

  @override
  String get descLRS =>
      '확인된 패턴: 허리 회전 불균형 \n\n[추천 루틴]\n1. 몸통 회전 스트레칭\n2. 사이드 플랭크\n3. 짐볼 회전\n4. 버드독';

  @override
  String get descPAT =>
      '확인된 패턴: 골반 전방 경사 \n\n[추천 루틴]\n1. 골반 후방 경사 연습\n2. 코어 강화\n3. 둔근 강화 (힙 쓰러스트)\n4. 대퇴사두근 스트레칭';

  @override
  String get descPPT =>
      '확인된 패턴: 골반 후방 경사 \n\n[추천 루틴]\n1. 골반 전방 경사 연습\n2. 햄스트링 스트레칭\n3. 등 하부 강화\n4. 고관절 굴곡 운동';

  @override
  String get descKVAL =>
      '확인된 패턴: 무릎 안쪽 모임 \n\n[추천 루틴]\n1. 중둔근 강화 (클램쉘)\n2. 밴드 스쿼트\n3. 한 발 균형 잡기\n4. 발 아치 운동';

  @override
  String get descKVAR =>
      '확인된 패턴: 무릎 바깥 벌어짐 \n\n[추천 루틴]\n1. 허벅지 안쪽 강화\n2. 햄스트링 스트레칭\n3. 발목 가동성 운동\n4. 런지 (정렬 유지)';

  @override
  String get descHADDS =>
      '확인된 패턴: 고관절 안쪽 모임 \n\n[추천 루틴]\n1. 둔근 강화 (사이드 레그 레이즈)\n2. 바깥 허벅지 폼롤러 마사지\n3. 몬스터 워크\n4. 이상근 스트레칭';

  @override
  String get descHABDS =>
      '확인된 패턴: 고관절 바깥 벌어짐 \n\n[추천 루틴]\n1. 내전근 강화 (코펜하겐 플랭크)\n2. 다리 모으기 운동\n3. 골반 수평 맞추기\n4. 코어 밸런스 운동';

  @override
  String get descPS =>
      '확인된 패턴: 낮은 아치 (내측 쏠림) \n\n[추천 루틴]\n1. 숏 풋 운동\n2. 뒤꿈치 들기\n3. 발가락 수건 당기기\n4. 발 안쪽 강화 운동';

  @override
  String get descSS =>
      '확인된 패턴: 높은 아치 (외측 쏠림) \n\n[추천 루틴]\n1. 발바닥 마사지 (공 굴리기)\n2. 종아리 스트레칭\n3. 발 바깥쪽 근육 강화\n4. 쿠션 위 중심 잡기';

  @override
  String get descIDS =>
      '확인된 패턴: 발목 유연성 부족 \n\n[추천 루틴]\n1. 벽 대고 종아리 스트레칭\n2. 밴드 발목 당기기\n3. 깊은 스쿼트 연습\n4. 발목 회전 운동';

  @override
  String get descWesaIncrease =>
      '확인된 패턴: 팔꿈치 벌어짐 \n\n[추천 루틴]\n1. 손목 강화\n2. 전완근 스트레칭\n3. 악력 강화\n4. 삼두근 강화';

  @override
  String get descWesaDecrease =>
      '확인된 패턴: 팔꿈치 좁아짐 \n\n[추천 루틴]\n1. 삼두근 스트레칭\n2. 어깨 외회전\n3. 견갑골 안정화\n4. 팔 폄 가동성 훈련';

  @override
  String get descNoDetail => '추가 추천 운동이 없습니다. 기본 스트레칭을 권장합니다.';

  @override
  String get wesaIncreaseName => '과도한 팔꿈치 각도';

  @override
  String get wesaDecreaseName => '좁아진 팔꿈치 각도';

  @override
  String get golfExcessiveForwardBend => '상체 과도한 숙임';

  @override
  String get golfExcessiveForwardBendDesc =>
      '상체를 너무 많이 숙이면 회전 축이 흔들려 일정한 타격이 어렵습니다.';

  @override
  String get golfInsufficientForwardBend => '뻣뻣하게 선 자세';

  @override
  String get golfInsufficientForwardBendDesc =>
      '스윙 궤도가 너무 완만해져 정확한 임팩트가 방해받을 수 있습니다.';

  @override
  String get golfAddressForwardBendUnit => '(숙임)';

  @override
  String get golfExcessiveKneeFlex => '무릎 과도한 굽힘';

  @override
  String get golfExcessiveKneeFlexDesc => '하체의 불필요한 움직임이 커져 정교한 힘 전달이 어렵습니다.';

  @override
  String get golfInsufficientKneeFlex => '무릎 경직';

  @override
  String get golfInsufficientKneeFlexDesc => '하체가 경직되면 부드러운 몸통 회전을 방해합니다.';

  @override
  String get golfAddressKneeFlexUnit => '(굽힘)';

  @override
  String get golfInsufficientShoulderTurn => '어깨 회전 부족';

  @override
  String get golfInsufficientShoulderTurnDesc => '충분한 꼬임이 부족하여 비거리 손실이 발생합니다.';

  @override
  String golfTargetDegreeOver(String degree) {
    return '약 $degree° 이상 권장';
  }

  @override
  String get golfInsufficientXFactor => '꼬임 에너지 부족';

  @override
  String get golfInsufficientXFactorDesc => '어깨와 골반이 같이 돌아 충분한 힘을 응축하지 못합니다.';

  @override
  String get golfSway => '스웨이 (옆 밀림)';

  @override
  String get golfSwayDesc => '백스윙 시 골반이 오른쪽으로 과하게 밀려 회전축이 무너집니다.';

  @override
  String get golfShiftUnit => '% 이동';

  @override
  String get golfShiftWithinUnit => '% 이내';

  @override
  String get golfInsufficientPelvicRotation => '골반 회전 부족';

  @override
  String get golfInsufficientPelvicRotationDesc =>
      '공간이 부족하여 팔로만 스윙하게 되는 경향입니다.';

  @override
  String get golfSlide => '슬라이드 (옆 밀림)';

  @override
  String get golfSlideDesc => '다운스윙 시 골반이 타겟 쪽으로 과하게 밀려 안정감이 떨어집니다.';

  @override
  String get hipRotationAxis => '골반 회전 (축)';

  @override
  String get shoulderRotationAxis => '어깨 회전 (축)';

  @override
  String get viewRecommendedExercise => '추천 운동 루틴 보기';

  @override
  String get golfAnalysis => '골프 분석';

  @override
  String get swingGraphsTitle => '스윙 데이터 그래프';

  @override
  String get summaryDiagnosis => '분석 요약';

  @override
  String get phase => '단계';

  @override
  String get golfAnalysisReport => '골프 스윙 리포트';

  @override
  String get diagnosis => '분석';

  @override
  String get normalRange => '정상 범위';

  @override
  String get description => '설명';

  @override
  String get movementAnalysisReport => '움직임 분석 리포트';

  @override
  String get angleRangeSummary => '각도 범위 요약';

  @override
  String get minAngle => '최소 각도';

  @override
  String get maxAngle => '최대 각도';

  @override
  String get averageCycleGraphs => '평균 주기 그래프';

  @override
  String get average => '평균';

  @override
  String get rangeOfMotion => '가동 범위 (ROM)';

  @override
  String get noKeyFramesFound => '표시할 장면이 없습니다.';

  @override
  String get noMovementCyclesFound => '그래프를 생성할 반복 데이터가 없습니다.';

  @override
  String get desc_default => '이 운동에 대한 상세 설명이 준비되지 않았습니다.';

  @override
  String get desc_tfl_st =>
      '등을 대고 편안하게 눕습니다. 양발을 어깨너비로 벌리고 무릎을 세웁니다. 스트레칭할쪽 발을 다른쪽 다리의 무릎에 올립니다. 몸톰을 틀어 올린 다리의 발쪽으로 옆으로 기울입니다. 보라색 화살표 방향으로 무릎을 아래 방향으로 누릅니다. 허벅지 앞과 바깥쪽이 시원하게 늘어나는 것을 느끼며 15초간 유지하세요.';

  @override
  String get desc_tflroll_rel =>
      '옆으로 누워 폼롤러를 골반 옆쪽(대퇴근막장근) 아래에 둡니다. 아래쪽 팔꿈치로 상체를 지지하고, 위쪽 다리는 무릎을 세워 몸 앞쪽 바닥을 짚어 균형을 잡습니다. 체중을 실어 위아래로 천천히 굴리며 뭉친 부위를 부드럽게 풀어줍니다.';

  @override
  String get desc_cheststretchlunge_ex =>
      '벽을 측면에 두고 섭니다. 벽 쪽 팔의 팔꿈치를 90도로 굽혀 벽에 고정하고, 스트레칭할 같은 쪽 다리를 앞으로 뻗어 런지 자세를 만듭니다. 앞쪽 무릎을 구부리며 몸통을 앞으로 지긋이 밀어줍니다. 가슴 앞쪽 근육이 시원하게 늘어나는 것을 느끼며 15초간 유지하세요.';

  @override
  String get desc_cheststretchwall_ex =>
      '벽 모서리를 마주 보고 섭니다. 양팔을 어깨 높이로 들어 팔꿈치를 90도로 굽히고 양쪽 벽에 댑니다. 한 발을 앞으로 살짝 내딛고, 체중을 실어 가슴을 벽 쪽으로 지긋이 밀어줍니다. 가슴 앞쪽 근육이 시원하게 늘어나는 것을 느끼며 15초간 유지하세요.';

  @override
  String get desc_cheststretcharmlunge_ex =>
      '바르게 선 자세에서 시작합니다. 한쪽 발을 앞으로 내딛으며 무릎을 굽혀 런지 자세를 취합니다. 팔꿈치를 90도 구부려 스트레칭할 어깨를 벽쪽으로 벌립니다. 빨간 화살표 방향으로 어깨를 옆으로 벌리면서 가슴을 벽쪽으로 누릅니다. 가슴 근육이 시원하게 늘어나는 것을 느끼며, 15초간 유지하세요.';

  @override
  String get desc_scapularmoquadbackward_ex =>
      '네발기기 자세로 엎드립니다. 양손은 어깨 너비로 벌리고, 팔꿈치를 곧게 폅니다. 팔꿈치가 굽혀지지 않도록 주의하며 손바닥으로 바닥을 강하게 밀어내어 날개뼈 사이를 넓게 벌려줍니다. 견갑골의 움직임에 집중하여 동작을 반복하세요.';

  @override
  String get desc_levaterscapular_st =>
      '의자에 바르게 앉아 한 손으로 의자 시트를 잡아 어깨를 아래로 고정합니다. 고개를 반대쪽으로 기울이고, 시선을 겨드랑이 쪽으로 향하게 하여 대각선 아래로 숙여줍니다. 목 옆과 뒤쪽이 시원하게 늘어나는 것을 느끼며 자세를 유지하세요.';

  @override
  String get desc_scapularstability90t_ex =>
      '바르게 선 자세에서 양팔을 옆으로 벌려 90도 각도로 들어 올려 \'T\'자 모양을 만듭니다. 어깨를 뒤로 둥글게 말리며 어깨가 으쓱하지 않게하고 내린 상태에서, 날개뼈를 척추 쪽으로 모아준다는 느낌으로 등 근육을 조여줍니다. 가슴을 펴고 견갑골의 움직임에 집중하며 유지합니다.';

  @override
  String get desc_scapularstability90w_ex =>
      '바르게 선 자세에서 팔꿈치를 구부려 양팔이 \'W\'자 모양이 되도록 합니다. 어깨를 뒤로 둥글게 말리며 어깨가 으쓱하지 않게하고 내린 상태에서, 날개뼈를 척추 쪽으로 모아준다는 느낌으로 등 근육을 조여줍니다. 등 하부 근육의 자극을 느끼며 가슴을 활짝 펴고 자세를 유지하세요.';

  @override
  String get desc_scapularstabilityutinhibition_ex =>
      '바르게 선 자세에서 어깨를 귀 쪽으로 가볍게 으쓱 올렸다가, 호흡을 내쉬며 어깨를 바닥 쪽으로 깊게 끌어내립니다. 솟아있는 승모근의 긴장을 풀고 날개뼈를 척추 쪽으로 모아준다는 느낌으로 등 근육을 조여줍니다.';

  @override
  String get desc_scapularstabilityutactivation_ex =>
      '바르게 선 자세에서 손등으로 정면을 향하게 하고, 어깨를 귀 쪽으로 최대한 으쓱 끌어올립니다. 상부 승모근의 수축을 느끼며 잠시 멈추었다가, 천천히 힘을 빼며 제자리로 돌아옵니다.';

  @override
  String get desc_proneii_ex =>
      '엎드려 양팔을 머리 위로 뻗어 \'11\'자 모양을 만듭니다. 이마는 바닥에 가볍게 댑니다. 호흡을 내쉬며 양팔을 바닥에서 들어 올립니다. 이때 어깨가 으쓱하지 않도록 날개뼈를 엉덩이 쪽으로 끌어내리며 등 하부의 자극을 느낍니다.';

  @override
  String get desc_pronet_ex =>
      '엎드려 양팔을 옆으로 벌려 \'T\'자 모양을 만듭니다. 호흡을 내쉬며 양팔을 바닥에서 들어 올립니다. 날개뼈를 척추 쪽으로 모아준다는 느낌으로 등 가운데 근육을 조여주며, 어깨가 으쓱하지 않도록 주의하세요.';

  @override
  String get desc_pronew_ex =>
      '엎드려 팔꿈치를 구부려 양팔이 \'W\'자 모양이 되도록 합니다. 호흡을 내쉬며 양팔을 바닥에서 들어 올립니다. 이때 어깨가 으쓱하지 않도록 날개뼈를 척추 아래쪽으로 끌어당기며 등 근육을 조여줍니다.';

  @override
  String get desc_proney_ex =>
      '엎드려 양팔을 대각선 위로 뻗어 \'Y\'자 모양을 만듭니다. 호흡을 내쉬며 양팔을 바닥에서 들어 올립니다. 이때 어깨가 으쓱하지 않도록 날개뼈를 척추 아래쪽으로 끌어내리며 등 하부의 자극을 느낍니다.';

  @override
  String get desc_foamhipflexkneeflex_ex =>
      '폼롤러를 엉덩이 아래에 받치고 눕습니다. 양쪽 무릎을 구부린 채 숨을 들이마시세요. 숨을 내쉬며 한쪽 발은 바닥에 살짝 내리고, 반대쪽 무릎은 가슴 쪽으로 당겨주세요. 복근의 자극과 앞쪽 장요근의 활성화를 느끼며 호흡을 유지합니다.';

  @override
  String get desc_foam_hipflexkneeext_ex =>
      '폼롤러를 엉덩이 아래에 받치고 눕습니다. 양발을 천장으로 뻗은 상태에서 숨을 들이마시고, 다리를 내리고 올릴 때 내쉬세요. 한쪽 무릎은 구부려 가슴 쪽으로 당겨 안고, 반대쪽 다리는 무릎을 펴서 바닥 쪽으로 길게 뻗어 내립니다. 복근의 수축과 고관절 굽힘근의 이완을 느끼며 호흡하세요.';

  @override
  String get desc_hipflexor_st =>
      '한쪽 무릎을 꿇고 앉아 런지 자세를 취합니다. 무릎이 안쪽으로 모이지 않게 주의하며, 상체를 세운 상태에서 앞쪽 무릎을 굽혀 골반을 앞으로 밀어주세요. 배에 힘을 준 채 상체를 살짝 뒤로 젖힙니다. 뒤쪽 다리의 고관절 앞쪽이 시원하게 늘어나는 것을 느끼며, 허리가 과도하게 꺾이지 않도록 복부의 긴장을 유지하세요.';

  @override
  String get desc_foam_hipflexstre_ex =>
      '폼롤러를 엉덩이 아래에 받치고 편안하게 눕습니다. 한쪽 무릎을 양손으로 잡아 가슴 쪽으로 당겨 안고, 반대쪽 다리는 무릎을 펴서 바닥 쪽으로 투욱 떨어뜨리듯 내려놓습니다. 뻗은 다리의 고관절 앞쪽(장요근)이 이완되는 느낌에 집중하며 자연스럽게 호흡하세요.';

  @override
  String get desc_foam_hiprfstre_ex =>
      '한쪽 무릎을 바닥에 대고 런지 자세를 취합니다. 무릎 아래에 쿠션이나 패드를 받쳐 보호해 주세요. 상체를 곧게 세운 상태에서 골반을 앞으로 지그시 밀어줍니다. 뒷다리의 발을 잡고 엉덩이 쪽으로 당기며, 허벅지 앞쪽과 고관절 부위가 깊게 늘어나는 것을 느끼며 호흡을 유지하세요.';

  @override
  String get desc_hipadductorbridgeball_ex =>
      '등을 대고 누워 무릎을 세우고, 무릎 사이에 볼을 끼웁니다. 허벅지 안쪽 힘으로 볼을 강하게 조이면서 엉덩이를 들어 올립니다. 이때 복부에 힘을 주어 몸통을 일직선으로 만들고, 허벅지 안쪽과 엉덩이 근육에 집중하세요.';

  @override
  String get desc_hipadductorsideplanklv1_ex =>
      '옆으로 누워 위쪽 다리의 발목을 벤치나 박스 위에 올리고, 팔꿈치로 상체를 지지합니다. 위쪽 다리의 허벅지 안쪽 힘으로 엉덩이를 들어 올려 머리부터 발끝까지 일직선을 만듭니다. 이때 아래쪽 다리는 바닥에 두고 내전근의 힘을 유지하세요.';

  @override
  String get desc_hipadductorsideplanklv2_ex =>
      '옆으로 누워 위쪽 발목을 벤치 위에 올리고, 팔꿈치로 상체를 지지합니다. 위쪽 다리의 힘으로 엉덩이를 들어 올리며, 아래쪽 다리는 무릎을 구부린 채 바닥에서 띄워 위쪽 다리 쪽으로 당겨 올립니다. 몸통을 일직선으로 유지하며 허벅지 안쪽 내전근의 강한 자극을 느껴보세요.';

  @override
  String get desc_hipadductorsidelegraise_ex =>
      '옆으로 눕습니다. 위쪽 다리는 무릎을 세워 발을 바닥에 딛고 몸을 지지합니다. 아래쪽 다리는 무릎을 펴고 발끝을 몸 쪽으로 당긴 상태에서, 허벅지 안쪽 힘을 이용해 천장 방향으로 들어 올립니다. 골반이 흔들리지 않게 고정하고 동작을 반복하세요.';

  @override
  String get desc_foam_hipcircle_ex =>
      '폼롤러를 엉덩이 아래에 받치고 누워 두 다리를 천장으로 곧게 뻗어 올립니다. 발끝을 길게 늘린 상태에서 양쪽 다리로 동시에 바깥쪽으로 큰 원을 그립니다. 고관절이 부드럽게 회전하는 것을 느끼며, 허리가 꺾이지 않도록 복부에 힘을 주고 동작을 수행하세요.';

  @override
  String get desc_foam_hiprela =>
      '폼롤러를 엉덩이 아래에 두고 천장을 보고 편안하게 눕습니다. 양쪽 무릎을 세운 상태에서 다리를 좌우로 천천히 흔들어 줍니다. 고관절과 엉덩이 주변 근육이 이완되는 편안함을 느끼며 깊게 호흡하세요.';

  @override
  String get desc_pelvicanteriortilt_ex =>
      '등을 대고 편안하게 눕습니다. 무릎을 세우고 발은 바닥에 둡니다. 호흡을 들이마시며 허리를 바닥에서 띄워 아치 모양을 만듭니다. 이때 꼬리뼈는 바닥에 붙인 채 골반을 앞쪽으로 굴려준다는 느낌에 집중하세요.';

  @override
  String get desc_foam_hiponecircle_ex =>
      '폼롤러를 엉덩이 아래에 받치고 천장을 보며 눕습니다. 양쪽 다리를 바닥에 곧게 뻗은 뒤, 한쪽 다리를 천장으로 들어 올려 발끝으로 공중에 원을 그립니다. 이때 골반이 좌우로 흔들리지 않도록 복부에 힘을 주어 몸통을 고정하고, 고관절의 부드러운 움직임에 집중하세요.';

  @override
  String get desc_pelvicposteiortilt_ex =>
      '등을 대고 편안하게 눕습니다. 무릎을 세우고 발은 바닥에 둡니다. 숨을 내쉬며 아랫배에 힘을 주어, 배꼽을 바닥 쪽으로 당겨 허리를 바닥에 밀착시킵니다. 꼬리뼈를 살짝 말아 올린다는 느낌으로 골반을 뒤쪽으로 기울여주세요.';

  @override
  String get desc_adductfrogleg_st =>
      '네발기기 자세에서 시작하여 무릎을 최대한 양옆으로 넓게 벌립니다. 발목과 무릎이 일직선이 되도록 하거나 발끝을 모아줍니다. 손바닥을 바닥에 대고 상체를 낮춘 상태에서, 엉덩이를 뒤꿈치 쪽으로 지긋이 밀어줍니다. 허벅지 안쪽 깊은 곳이 이완되는 것을 느끼며 호흡을 유지하세요.';

  @override
  String get desc_adductbackward_st =>
      '네발기기 자세에서 무릎을 어깨너비보다 넓게 벌립니다. 스트레칭할 쪽 다리의 무릎을 옆으로 펴고, 손바닥으로 바닥을 밀어내며 엉덩이를 뒤꿈치 쪽으로 지긋이 눌러 앉으세요. 허벅지 안쪽이 깊게 이완되는 것을 느끼며 편안하게 호흡합니다.';

  @override
  String get desc_foam_hipadduct_ex =>
      '폼롤러를 엉덩이 아래에 받치고 천장을 보고 눕습니다. 다리에 힘을 빼고 무릎을 양옆으로 벌려 준비 자세를 취합니다. 호흡을 내쉬며 허벅지 안쪽 근육(내전근)의 힘을 사용하여 무릎을 천천히 모아줍니다. 골반이 흔들리지 않도록 주의하며 동작을 반복합니다.';

  @override
  String get desc_latstretchquadruped_ex =>
      '네발기기 자세에서 시작합니다. 엉덩이를 뒤꿈치 쪽으로 천천히 내리며 양팔을 앞으로 길게 뻗어줍니다. 가슴과 겨드랑이를 바닥 쪽으로 지긋이 눌러주며, 등 옆쪽 광배근이 시원하게 늘어나는 것을 느끼며 호흡하세요.';

  @override
  String get desc_scapularretraction_ex =>
      '바르게 선 자세에서 양팔을 구부려 가슴 높이로 듭니다. 팔꿈치를 뒤로 보내며 양쪽 날개뼈를 척추 쪽으로 강하게 모아줍니다. 가슴을 활짝 펴고 등 근육이 수축되는 것을 느끼며, 어깨가 위로 솟지 않도록 주의하세요.';

  @override
  String get desc_quadrupedchin_ex =>
      '네발기기 자세에서 시선은 바닥을 향합니다. 턱을 목 쪽으로 가볍게 당겨 \'이중턱\'을 만든다는 느낌으로 경추를 정렬합니다. 머리가 바닥으로 떨어지거나 고개가 들리지 않도록 주의하며 뒷목이 길어지는 느낌을 유지하세요.';

  @override
  String get desc_quadbackward_ex =>
      '네발기기 자세를 취합니다. 손바닥으로 바닥을 지긋이 밀어내며 엉덩이의 힘을 빼고 뒤꿈치 쪽으로 천천히 이동시킵니다. 이때 허리가 말리거나 꺾이지 않도록 척추 중립을 유지하며, 고관절의 움직임에 집중하여 동작을 반복합니다.';

  @override
  String get desc_quadrupedheadrot_ex =>
      '네발기기 자세에서 손은 어깨 아래, 무릎은 엉덩이 아래에 둡니다. 척추를 바르게 펴고 시선은 바닥을 향합니다. 몸통이 흔들리지 않도록 고정한 상태에서 머리가 들리거나 아래로 떨어지지 않도록 주의합니다. 척추를 축으로 고개를 천천히 돌려 시선이 어깨 너머를 향하도록 회전합니다. 목의 움직임에 집중하며 제자리로 돌아옵니다.';

  @override
  String get desc_catcamel_ex =>
      '네발기기 자세에서 손바닥으로 바닥을 밀어내며 등을 둥글게 말아 올립니다. 시선은 배꼽을 향하고, 날개뼈 사이가 멀어지는 느낌으로 척추를 천장 쪽으로 들어 올립니다. 반대로 배꼽을 바닥 쪽으로 내리며 시선은 정면을 바라봅니다.';

  @override
  String get desc_quadforward_ex =>
      '네발기기 자세를 취합니다. 손바닥 전체로 바닥을 지지하며, 체중을 천천히 앞쪽으로 이동시킵니다. 이때 척추가 흔들리지 않도록 복부에 힘을 주어 중립을 유지합니다. 어깨가 손목 선을 넘어가는 지점까지 갔다가, 다시 시작 자세로 돌아옵니다.';

  @override
  String get desc_supineelechinrot_ex =>
      '등을 대고 누워 양팔을 머리 위로 편안하게 올립니다. 턱을 목 쪽으로 가볍게 당겨 \'이중턱\'을 만들며 경추를 정렬합니다. 턱을 당긴 상태를 유지하며 천천히 고개를 좌우로 회전시킵니다. 뒷목이 길어지는 느낌에 집중하며 호흡하세요.';

  @override
  String get desc_supinechinele_ex =>
      '등을 대고 누워 양손을 배 위에 편안하게 올려둡니다. 시선은 천장을 향하고, 턱을 목 쪽으로 가볍게 당겨 \'이중턱\'을 만든다는 느낌으로 경추를 정렬합니다. 이때 머리가 바닥에서 들리지 않도록 주의하며, 뒷목이 바닥에 가까워지며 길게 늘어나는 자극을 느껴보세요.';

  @override
  String get desc_supine_headrot_ex =>
      '등을 대고 편안하게 눕습니다. 턱을 목 쪽으로 가볍게 당겨 뒷목을 길게 늘려 정렬합니다. 턱을 당긴 상태를 유지하며 천천히 고개를 좌우로 회전시킵니다. 이때 턱이 들리지 않도록 주의하며 목 안쪽 근육의 움직임을 느껴보세요.';

  @override
  String get desc_supinechin_ex =>
      '등을 대고 편안하게 눕습니다. 시선은 천장을 향하고, 턱을 목 쪽으로 지긋이 당겨 \'이중턱\'을 만든다는 느낌으로 경추를 정렬합니다. 이때 뒤통수가 바닥에서 떨어지지 않도록 주의하며, 목 뒷면이 길어지는 자극을 느껴보세요.';

  @override
  String get desc_supine_headelechin_ex =>
      '등을 대고 누워 머리를 바닥에서 약 1~2cm 들어 올립니다. 시선은 무릎을 향하며, 턱을 쇄골 쪽으로 당겨 목 앞쪽 깊은 근육을 수축합니다. 손끝을 발 쪽으로 뻗어 어깨가 으쓱하지 않도록 주의하며 자세를 유지합니다.';

  @override
  String get desc_rhomboidstretchquadruped_ex =>
      '네발기기 자세를 취합니다. 스트레칭할 팔의 손바닥이 천장을 향하게 하여 반대편 겨드랑이 아래로 깊숙이 뻗습니다. 등 안쪽이 늘어나는 자극을 느끼며 호흡을 유지합니다.';

  @override
  String get desc_gluteusmaxfroglift_ex =>
      '등을 대고 누워 발바닥을 서로 맞대고 무릎을 바깥쪽으로 벌려 개구리 자세를 만듭니다. 발날로 바닥을 지지하며 엉덩이를 천장 쪽으로 들어 올립니다. 이때 허리가 꺾이지 않도록 복부에 힘을 주고, 엉덩이 근육을 강하게 수축하는 느낌에 집중하세요.';

  @override
  String get desc_gluteusmaxdfkneflexleglift_ex =>
      '배를 대고 엎드려 양손 위에 이마를 둡니다. 한쪽 무릎을 90도로 구부리고 발끝을 정강이 쪽으로 당긴 상태를 유지합니다. 엉덩이 근육의 힘으로 발바닥을 천장 쪽으로 밀어 올리듯 허벅지를 들어 올립니다. 이때 허리가 과도하게 꺾이지 않도록 복부에 힘을 주고 동작을 수행하세요.';

  @override
  String get desc_gluteusmaxdfkneextleglift_ex =>
      '배를 대고 엎드려 양손 위에 이마를 둡니다. 무릎을 곧게 펴고 발끝을 정강이 쪽으로 당긴 상태를 유지합니다. 엉덩이 근육의 힘을 이용하여 다리를 천장 방향으로 들어 올립니다. 이때 허리가 과도하게 꺾이지 않도록 복부에 힘을 주어 골반을 고정하고 동작을 수행하세요.';

  @override
  String get desc_gluteusmaxpfkneflexleglift_ex =>
      '배를 대고 엎드려 양손 위에 이마를 둡니다. 한쪽 무릎을 90도로 구부리고 발끝을 천장 향해 길게 뻗은 상태를 유지합니다. 엉덩이 근육의 힘으로 허벅지를 바닥에서 들어 올립니다. 이때 허리가 꺾이지 않도록 복부에 힘을 주고 엉덩이 수축에 집중하세요.';

  @override
  String get desc_gluteusmaxopfkneextleglift_ex =>
      '배를 대고 엎드려 양손 위에 이마를 둡니다. 무릎을 곧게 펴고 발끝을 천장 향해 길게 뻗은 상태를 유지합니다. 엉덩이 근육의 힘을 사용하여 다리를 천장 방향으로 들어 올립니다. 이때 허리가 과도하게 꺾이지 않도록 복부에 힘을 주어 골반을 고정하고 동작을 수행하세요.';

  @override
  String get desc_gluteusmaxstandleglift_ex =>
      '벽을 마주 보고 바르게 섭니다. 양손으로 벽을 짚어 중심을 잡습니다. 한쪽 무릎을 90도로 구부린 상태에서, 엉덩이 근육의 힘을 이용하여 다리를 뒤쪽으로 들어 올립니다. 이때 허리가 과도하게 꺾이지 않도록 복부에 힘을 주고, 상체가 흔들리지 않게 주의하며 동작을 반복하세요.';

  @override
  String get desc_sitkneeupdown_ex =>
      '의자에 바르게 앉아 한쪽 무릎을 곧게 펴줍니다. 허벅지 앞쪽과 안쪽 근육에 힘을 준 상태를 유지하며, 다리를 위아래로 짧게 올렸다 내리는 동작을 반복합니다. 이때 무릎이 구부러지지 않도록 주의하며 허벅지 근육의 자극에 집중하세요.';

  @override
  String get desc_sitkneeextband_ex =>
      '의자에 바르게 앉아 밴드를 발목에 걸고 의자 다리 뒤쪽에 고정합니다. 허벅지 앞쪽 근육의 힘을 이용하여 무릎을 천천히 펴 다리를 일직선으로 만듭니다. 이때 허리가 꺾이지 않도록 복부에 힘을 주어 상체를 고정하고, 허벅지 안쪽까지 꽉 짜주는 느낌에 집중하세요.';

  @override
  String get desc_bridgekneeext_ex =>
      '등을 대고 누워 한쪽 무릎은 세우고, 반대쪽 다리는 무릎을 곧게 펴서 바닥에 둡니다. 발끝을 몸 쪽으로 당긴 상태에서 허벅지 앞쪽 근육의 힘으로 다리를 천장 방향으로 들어 올렸다가 천천히 내립니다. 이때 무릎이 구부러지지 않도록 꽉 펴는 것에 집중하세요.';

  @override
  String get desc_bridgekneeext_exhold =>
      '등을 대고 누워 한쪽 무릎은 세우고, 반대쪽 다리는 무릎을 곧게 펴 엉덩이를 바닥에서 살짝 들어 올립니다. 허벅지 앞쪽 근육에 힘을 주어 무릎을 완전히 펴고, 다리가 바닥에 닿지 않게 자세를 유지합니다. 이때 허리가 꺾이지 않도록 복부에 힘을 줍니다.';

  @override
  String get desc_bridgekneeextcircle_ex =>
      '등을 대고 누워 한쪽 무릎은 세우고, 반대쪽 다리는 무릎을 곧게 펴 엉덩이를 바닥에서 들어 올립니다. 허벅지 앞쪽 근육에 힘을 주어 무릎을 고정한 상태로, 발끝으로 허공에 작은 원을 그립니다. 이때 골반이 흔들리지 않도록 복부에 힘을 주어 몸통을 고정합니다.';

  @override
  String get desc_towelkneeext_exhold =>
      '바닥에 앉아 다리를 펴고, 운동할 쪽 무릎 아래에 말아 둔 수건을 받칩니다. 허벅지 앞쪽 근육에 힘을 주어 무릎 뒤쪽으로 수건을 바닥 향해 지긋이 눌러줍니다. 무릎이 완전히 펴지는 것을 느끼며 힘을 준 상태를 유지하세요.';

  @override
  String get desc_foamkneeext_exhold =>
      '바닥에 앉아 운동할 쪽 무릎 아래에 폼롤러를 받칩니다. 반대쪽 무릎은 세우고, 양손은 엉덩이 뒤를 짚어 상체를 지지합니다. 발끝을 몸쪽으로 당기고 허벅지 앞쪽 근육에 힘을 주어 무릎을 곧게 폅니다. 이때 발뒤꿈치가 바닥에서 들리도록 하며, 무릎이 완전히 펴진 상태를 유지합니다.';

  @override
  String get desc_deadliftwallsingleleg_ex =>
      '벽을 옆에 두고 서서 손으로 벽을 가볍게 짚어 균형을 잡습니다. 지지하는 다리의 무릎을 살짝 구부린 상태에서, 고관절을 접어 상체를 앞으로 숙임과 동시에 반대쪽 다리를 뒤로 길게 뻗어줍니다. 머리부터 발끝까지 일직선을 유지하며 허벅지 뒷면과 엉덩이의 자극을 느껴보세요.';

  @override
  String get desc_deadliftsingleleg_ex =>
      '바르게 서서 한쪽 다리에 체중을 싣고 중심을 잡습니다. 지지하는 다리의 무릎을 살짝 구부린 채, 고관절을 접어 상체를 숙임과 동시에 반대쪽 다리를 뒤로 길게 뻗어줍니다. 머리부터 발끝까지 일직선을 유지하며 햄스트링과 둔근의 자극을 느끼고 제자리로 돌아옵니다.';

  @override
  String get desc_deadliftsinglelegfixed_ex =>
      '바르게 서서 한쪽 발을 뒤로 보내 의자나 벤치 등에 올려놓고 균형을 잡습니다. 체중을 앞쪽 다리에 싣고, 척추를 곧게 편 상태에서 고관절을 접어 상체를 숙입니다. 지지하는 다리의 허벅지 뒤쪽과 엉덩이 근육의 자극을 느끼며 원래 자세로 돌아옵니다.';

  @override
  String get desc_deadbug_ex =>
      '매트에 등을 대고 누워 양팔은 천장으로 뻗고, 무릎은 90도로 구부려 들어 올립니다. 복부에 강하게 힘을 주어 허리가 바닥에서 뜨지 않도록 바닥에 밀착시킵니다. 호흡을 내쉬며 서로 교차하는 팔과 다리를 바닥 쪽으로 천천히 뻗었다가, 허리가 뜨지 않는 범위 내에서 제자리로 돌아옵니다.';

  @override
  String get desc_balldeadbug_ex =>
      '바닥에 등을 대고 누워 양손과 무릎 사이에 짐볼을 끼워 고정합니다. 복부에 힘을 주어 허리가 뜨지 않도록 유지하며, 서로 교차하는 팔과 다리를 바닥 쪽으로 뻗어줍니다. 이때 남은 손과 무릎으로 짐볼을 단단히 누르며 버티고, 천천히 제자리로 돌아옵니다.';

  @override
  String get desc_deadbugcore_ex =>
      '매트에 등을 대고 누워 무릎을 세우고 발바닥을 바닥에 둡니다. 숨을 최대한 들이마시고 15초간 유지합니다. 2. 숨을 최대한 내쉬며 골반을 후방으로 기울이고 배꼽을 척추 쪽으로 당깁니다. 3. 괄약근(항문)을 조이고 복부 긴장을 유지한 채 옆구리에 힘을 줍니다. 무릎을 펴 다리를 천장으로 뻗고, 팔도 앞으로 나란히 뻗습니다. 4. 턱을 당긴 자세를 유지하며 흉곽으로 숨을 들이마시고 내쉬는 호흡을 이어갑니다. 마지막으로 팔다리를 움직이지 않고 이 \'코어 잠금\' 상태를 20초간 유지하는 데 집중합니다.';

  @override
  String get desc_ecalfraiseev_ex =>
      '바르게 서서 양발을 어깨너비로 벌립니다. 뒤꿈치를 들어 올릴 때 발목이 안쪽으로 꺾이지 않도록 주의하며, 발바닥 바깥쪽(새끼발가락 쪽)을 들어 올린다는 느낌으로 종아리 바깥쪽 근육에 자극을 집중하세요.';

  @override
  String get desc_incalfraise_ex =>
      '바르게 서서 양발을 어깨너비로 벌립니다. 뒤꿈치를 들어 올릴 때 체중을 발 바깥쪽(새끼발가락 라인)에 실어주며, 발바닥이 서로 마주 보는 듯한 느낌으로 올라갑니다. 발목이 불안정하게 꺾이지 않도록 주의하며 종아리 안쪽 근육에 집중하세요.';

  @override
  String get desc_calrasie_ex =>
      '바르게 서서 양발을 골반 너비로 벌립니다. 발가락 전체로 지면을 밀어내듯 뒤꿈치를 높이 들어 올립니다. 이때 발목이 흔들리지 않도록 발가락 쪽에 체중을 고루 싣고, 종아리 근육이 수축되는 것을 느끼며 천천히 시작 자세로 돌아옵니다.';

  @override
  String get desc_kneeflecalfraise_ex =>
      '바르게 서서 무릎을 살짝 구부려(약 30~45도) 자세를 낮춥니다. 무릎의 굽힘 정도를 그대로 유지한 채, 뒤꿈치를 최대한 높이 들어 올렸다가 천천히 내립니다. 이 동작은 종아리 깊은 곳에 있는 가자미근을 집중적으로 강화해 줍니다.';

  @override
  String get desc_heelraiseball_ex =>
      '바르게 서서 양쪽 뒤꿈치 사이에 테니스 공이나 작은 볼을 끼웁니다. 볼이 떨어지지 않도록 뒤꿈치로 꽉 조이는 힘을 유지하며 천천히 뒤꿈치를 들어 올립니다. 이때 발목이 바깥으로 벌어지지 않도록 주의하며 종아리 안쪽까지 자극을 느껴보세요.';

  @override
  String get desc_obliquelunge_ex =>
      '바르게 서서 한쪽 발을 뒤쪽 대각선 방향으로 보내며 무릎을 구부립니다(마치 반대쪽 뒤로 인사하듯). 이때 골반이 틀어지지 않고 정면을 향하도록 복부에 힘을 주고, 천천히 앉았다 일어납니다.';

  @override
  String get desc_reverselunge_ex =>
      '바르게 서서 양발을 모으고 준비합니다. 한쪽 발을 뒤로 길게 내딛으며 두 무릎이 90도가 되도록 앉습니다. 또한 두 무릎이 안쪽으로 모이지 않게 합니다. 이때 상체가 앞으로 쏠리지 않도록 꼿꼿이 세우고, 앞쪽 다리의 발뒤꿈치로 바닥을 강하게 밀어내며 제자리로 돌아옵니다.';

  @override
  String get desc_minilunge_ex =>
      '바르게 서서 양손을 가슴 앞에 모으고 준비합니다. 다리를 앞뒤로 벌린 상태(또는 작게 내딛으며)에서 무릎을 살짝만 구부려(약 30~45도) 엉덩이를 내립니다. 깊게 앉지 않고 짧은 구간만 부드럽게 움직이며 허벅지 근육을 자극하고 무릎 관절의 부담을 줄여줍니다.';

  @override
  String get desc_sidelunge_ex =>
      '바르게 서서 한쪽 발을 옆으로 넓게 내딛습니다. 내디딘 쪽 다리의 고관절을 접어 엉덩이를 뒤로 빼며 앉고, 반대쪽 다리는 무릎을 굽혀줍니다. 내디딘 쪽 다리의 허벅지 안쪽이 시원하게 늘어나는 느낌과 엉덩이 근육의 힘을 느끼며, 발바닥으로 지면을 밀어내듯 제자리로 돌아옵니다.';

  @override
  String get desc_forwardlunge_ex =>
      '바르게 서서 한쪽 발을 앞으로 내디디며 양쪽 무릎이 90도가 되도록 앉습니다. 또한 앞쪽 무릎이 안쪽으로 모이지 않게 합니다. 상체는 곧게 세우고, 앞쪽 다리의 발뒤꿈치로 바닥을 강하게 밀어내며 시작 자세로 돌아옵니다. 무릎이 발끝보다 앞으로 나가지 않도록 주의하며 허벅지와 엉덩이의 자극을 느껴보세요.';

  @override
  String get desc_lungetwistbackward_ex =>
      '바르게 서서 한쪽 발을 뒤로 보내 런지 자세를 취합니다. 무릎이 안쪽으로 모이지 않게 굽혀 앉으면서 상체를 앞쪽 다리 방향으로 회전(트위스트)시킵니다. 이때 복부에 힘을 주어 중심을 잡고, 시선은 회전하는 방향을 따라가며 옆구리와 척추의 회전력을 느껴보세요.';

  @override
  String get desc_lungetwistforward_ex =>
      '바르게 서서 한쪽 발을 앞으로 내디디며 런지 자세를 취합니다. 무릎이 안쪽으로 모이지 않게 굽혀 앉음과 동시에 상체를 앞쪽 다리 방향으로 회전(트위스트)시킵니다. 이때 복부에 힘을 주어 중심을 잃지 않도록 하고, 시선은 회전하는 방향을 따라가며 옆구리의 자극을 느껴보세요.';

  @override
  String get desc_neckstretcharmopen_ex =>
      '바르게 앉거나 서서 한쪽 팔을 옆으로 뻗고 손바닥은 바닥을 향하게 합니다. 고개를 팔을 뻗은 반대쪽으로 지그시 기울여 목 옆선을 늘려줍니다. 이때 어깨가 따라 올라가지 않도록 낮추고, 손끝을 멀리 뻗어 자극을 느껴보세요.';

  @override
  String get desc_necktractionocciput_ex =>
      '바르게 앉아 양손을 머리 뒤로 깍지 껴 뒤통수를 감쌉니다. 턱을 가볍게 당긴 상태에서 손으로 머리를 지그시 위쪽으로 당겨 목 뒤쪽을 늘려줍니다. 이때 어깨가 으쓱하지 않도록 긴장을 풀고, 목뼈 사이가 늘어나는 시원한 자극을 느껴보세요.';

  @override
  String get desc_neckisometriclateral_ex =>
      '바르게 앉아 한 손바닥을 머리 옆면에 댑니다. 손과 머리가 서로 밀어내는 힘을 주어 고개가 움직이지 않도록 꼿꼿하게 버팁니다. 이때 고개가 기울어지거나 어깨가 올라가지 않도록 주의하며, 목 옆쪽 근육에 들어가는 묵직한 힘을 느껴보세요.';

  @override
  String get desc_neckisometricextension_ex =>
      '바르게 앉아 손을 깍지 껴 머리 뒤(뒤통수)에 댑니다. 머리는 뒤쪽으로, 손은 앞쪽으로 서로 밀어내는 힘을 주어 고개가 움직이지 않도록 팽팽하게 버팁니다. 이때 턱이 들리지 않도록 주의하며 목 뒤쪽 근육에 들어가는 힘을 느껴보세요.';

  @override
  String get desc_neckisometricrotation_ex =>
      '바르게 앉아 한 손을 이마 옆(관자놀이)에 댑니다. 고개를 손 방향으로 회전시키려는 힘을 주되, 손으로 지그시 눌러 고개가 실제로는 움직이지 않도록 버팁니다. 몸통이 따라 돌아가지 않도록 고정하고 목 근육의 힘을 느껴보세요.';

  @override
  String get desc_necktractionchin_ex =>
      '바르게 앉아 주먹을 쥐고 턱 밑에 받칩니다. 주먹으로 턱을 지그시 위쪽으로 밀어 올리며 목 앞쪽을 늘려줍니다. 이때 고개를 뒤로 과도하게 젖히기보다는 목을 위로 길게 뽑아낸다는 느낌으로 스트레칭하며, 어깨가 따라 올라가지 않도록 주의하세요.';

  @override
  String get desc_neckextensionrange_ex =>
      '바르게 앉아 허리를 곧게 펴고 준비합니다. 양손을 가슴 앞으로 고정하고 천천히 고개를 뒤로 젖혀 시선이 천장을 향하게 합니다. 이때 입이 벌어지지 않도록 가볍게 다물고, 목 앞쪽이 시원하게 늘어나는 자극을 느껴보세요. 통증이 없는 범위까지만 움직였다가 천천히 제자리로 돌아옵니다.';

  @override
  String get desc_neckrotationrange_ex =>
      '바르게 앉아 허리를 곧게 펴고 준비합니다. 양손을 가슴 앞으로 고정하고 천천히 고개를 한쪽으로 돌려 턱이 어깨와 가까워지도록 합니다. 이때 몸통이 따라 회전하지 않도록 주의하고, 시선은 가는 방향을 자연스럽게 따라갑니다. 통증이 없는 범위까지만 움직였다가 제자리로 돌아와 반대쪽도 동일하게 실시합니다.';

  @override
  String get desc_monsterwalkside_ex =>
      '바르게 서서 무릎을 살짝 굽힌 스쿼트 자세를 취합니다. 한쪽 발을 옆으로 넓게 내디디며 이동하고, 반대쪽 발은 힘을 빼고 따라오되 밴드의 저항이 풀리지 않도록 다리 간격을 일정하게 유지합니다. 이때 무릎이 안쪽으로 모이지 않게 주의하며 엉덩이 바깥쪽 근육의 자극을 느껴보세요.';

  @override
  String get desc_monsterwalkforward_ex =>
      '바르게 서서 무릎을 살짝 굽힌 스쿼트 자세를 취합니다. 한쪽 발을 대각선 앞으로 넓게 내디디며 전진합니다. 이때 밴드의 저항이 풀리지 않도록 다리 간격을 계속 유지하고, 무릎이 안쪽으로 모이지 않게 주의하며 엉덩이와 허벅지 근육의 자극을 느껴보세요.';

  @override
  String get desc_monsterwalkstationaryforward_ex =>
      '바르게 서서 무릎을 살짝 굽힌 스쿼트 자세를 취합니다. 자세를 유지하며 한쪽 발을 앞으로 내디뎠다가 다시 제자리로 돌아옵니다. 이때 밴드의 저항이 풀리지 않도록 텐션을 계속 유지하고, 지지하는 다리의 무릎이 안쪽으로 모이지 않게 주의하며 엉덩이와 허벅지의 자극을 느껴보세요.';

  @override
  String get desc_ankleeversionseatedband_ex =>
      '다리를 펴고 앉아 밴드를 발등에 걸고, 반대쪽 손으로 밴드를 잡아 안쪽 방향으로 텐션을 줍니다. 발뒤꿈치를 바닥에 고정한 상태에서 발끝을 바깥쪽으로 밀어냅니다. 이때 무릎이나 엉덩이가 따라 돌아가지 않도록 다리를 고정하고 종아리 바깥쪽의 자극을 느껴보세요.';

  @override
  String get desc_ankleinversionseatedband_ex =>
      '다리를 펴고 앉아 밴드를 발등에 걸고, 밴드를 잡아 바깥쪽 방향으로 당겨 텐션을 줍니다. 발뒤꿈치를 바닥에 고정한 상태에서 발바닥이 안쪽을 향하도록 당겨옵니다. 이때 무릎이 돌아가지 않도록 다리를 고정하고 발목과 종아리 안쪽의 힘을 느껴보세요.';

  @override
  String get desc_anklemobilitywriting_ex =>
      '다리를 펴고 앉아 폼롤러나 베개 위에 발목을 올려 발이 바닥에 닿지 않게 합니다. 발끝을 펜이라고 생각하고 허공에 크게 글씨(자음, 모음, 알파벳 등)를 씁니다. 이때 무릎이나 다리가 같이 돌아가지 않도록 고정하고, 발목 관절을 최대한 크고 부드럽게 움직이며 굳은 관절을 풀어주세요.';

  @override
  String get desc_anklemobilitybandlunge_ex =>
      '스텝박스나 의자 위에 발을 올리고 발목(복사뼈 아래)에 밴드를 걸어 고정합니다. 발뒤꿈치가 뜨지 않도록 꾹 누른 상태에서, 체중을 실어 무릎을 발끝보다 앞으로 지그시 밀어냅니다. 이때 발목 앞쪽이 찝히지 않는 범위 내에서 움직이며 발목 관절의 유연성을 늘려줍니다.';

  @override
  String get desc_anklemobilityplantarflexionband_ex =>
      '다리를 펴고 앉아 폼롤러나 베개 위에 발목을 올려둡니다. 밴드를 발바닥 앞쪽(발볼)에 걸고 양손으로 잡아당겨 텐션을 유지합니다. 발끝을 앞쪽으로 길게 밀어내며 종아리 근육을 수축시킵니다. 돌아올 때는 밴드의 저항을 버티며 천천히 제자리로 돌아오세요.';

  @override
  String get desc_anklemobilitystandingdorsiflexionband_ex =>
      '밴드를 뒤쪽에 고정하고 런지 자세로 서서 앞쪽 다리 발목(복사뼈 아래)에 밴드를 겁니다. 발뒤꿈치가 바닥에서 뜨지 않도록 꾹 누른 상태에서 무릎을 발끝보다 앞으로 지그시 밀어냅니다. 밴드가 발목뼈를 뒤로 당겨주는 힘을 느끼며 발목 관절의 움직임을 부드럽게 늘려줍니다.';

  @override
  String get desc_anklemobilityseateddorsiflexionband_ex =>
      '다리를 펴고 앉아 폼롤러나 베개 위에 발목을 올려둡니다. 밴드를 발등(발볼)에 걸고 밴드가 앞쪽에서 당겨지도록 하여 저항을 만듭니다. 발뒤꿈치를 고정한 상태에서 발끝을 몸 쪽으로 힘껏 당겨 올립니다. 이때 무릎이 굽혀지지 않도록 주의하며 정강이 앞쪽 근육의 자극을 느껴보세요.';

  @override
  String get desc_footmuscle_rel =>
      '바르게 서서 마사지 도구(막대 등) 위에 한쪽 발을 올려둡니다. 체중을 살짝 실어 발바닥 전체를 앞뒤로 천천히 굴려줍니다. 뭉치거나 통증이 있는 부위는 지그시 누르고 발가락을 올리고 내리며 발바닥 근육의 긴장을 부드럽게 이완시켜 보세요.';

  @override
  String get desc_seatbandrow_ex =>
      '선 자세에서 밴드를 양손으로 잡습니다. 허리를 곧게 세우고 가슴을 편 상태에서, 팔꿈치를 몸통 뒤로 보낸다는 느낌으로 밴드를 당깁니다. 이때 어깨가 으쓱 올라가지 않도록 낮추고, 날개뼈를 척추 쪽으로 모아준다는 느낌으로 등 근육을 강하게 수축시켜 보세요.';

  @override
  String get desc_bandhight_ex =>
      '바르게 서서 밴드를 양손으로 잡고 머리 위로 들어 올립니다. 팔꿈치를 살짝 굽힌 채 양팔을 옆으로 벌려 밴드를 당깁니다. 이때 어깨가 으쓱 올라가지 않도록 낮추고, 날개뼈를 척추 쪽으로 모아주며 등 상부의 힘을 느껴보세요.';

  @override
  String get desc_bandpullquadruped_ex =>
      '벤치나 긴 의자 위에 무릎과 손을 대고 네발기기 자세를 취합니다. 한 손으로 밴드를 잡고 팔꿈치를 옆구리 스치듯 뒤로 당겨 올립니다. 이때 몸통이 회전하거나 골반이 틀어지지 않도록 코어에 힘을 주어 버티며, 등 근육의 자극을 느껴보세요.';

  @override
  String get desc_bandpulltrunkextension_ex =>
      '밴드를 고정하고 양손으로 밴드를 잡은 뒤, 선 자세에서 준비합니다. 복부에 힘을 주고 엉덩이와 허리의 힘을 이용하여 상체를 곧게 펴며 일어납니다. 이때 척추가 구부러지지 않게 곧게 유지하며 몸통 뒤쪽 근육의 자극을 느껴보세요.';

  @override
  String get desc_bandpulltrunkrotation_ex =>
      '밴드를 낮은 곳에 고정하고 옆으로 서서 손으로 밴드를 잡습니다. 팔을 곧게 펴고 대각선 위 방향으로 당기며 상체를 회전시킵니다. 이때 팔의 힘보다는 복부와 옆구리의 힘으로 몸통을 비틀어주며, 골반과 하체가 따라 돌아가지 않도록 단단히 고정하세요.';

  @override
  String get desc_bandpullapart_ex =>
      '바르게 서서 밴드를 양손으로 잡고 가슴 앞으로 뻗어 준비합니다. 팔을 양옆으로 벌려 밴드를 당깁니다. 또한 팔을 위아래 대각선 방향으로 벌려 밴드를 당깁니다. 이때 어깨가 으쓱 올라가지 않도록 낮추고, 날개뼈를 척추 쪽으로 모아준다는 느낌으로 등 근육의 자극을 느껴보세요.';

  @override
  String get desc_bandpullstandingrow1_ex =>
      '밴드를 문틀에 고정하고 무릎을 굽혀 상체를 앞으로 숙입니다. 허리를 앞으로 숙이고 곧게 편 상태에서 팔꿈치를 옆구리 스치듯 뒤로 당겨 올립니다. 이때 등이 굽거나 어깨가 말리지 않도록 주의하며, 날개뼈를 모아주는 느낌으로 등 근육의 자극을 느껴보세요.';

  @override
  String get desc_bandpullstandingrow2_ex =>
      '밴드를 앞쪽에 고정하고 양손으로 밴드를 잡고 섭니다. 무릎을 살짝 굽혀 안정적인 자세를 취한 뒤, 팔꿈치를 옆구리 스치듯 뒤로 당겨줍니다. 이때 상체가 앞뒤로 흔들리지 않도록 코어에 힘을 주고, 날개뼈를 모아주는 느낌으로 등 근육의 자극을 느껴보세요.';

  @override
  String get desc_bandpullfacepull_ex =>
      '바르게 서서 밴드를 양손으로 잡고 준비합니다. 팔꿈치를 어깨 높이 정도로 든 상태에서 밴드를 얼굴(이마나 귀) 쪽으로 당겨옵니다. 이때 어깨가 으쓱 올라가지 않도록 낮추고, 날개뼈를 척추 쪽으로 강하게 모아준다는 느낌으로 등 상부와 어깨 뒤쪽의 자극을 느껴보세요.';

  @override
  String get desc_briddog_ex =>
      '바닥에 손과 무릎을 대고 네발기기 자세를 취합니다. 복부에 힘을 주어 허리가 꺾이지 않도록 평평하게 유지한 상태에서, 한쪽 팔과 반대쪽 다리를 동시에 들어 올립니다. 이때 몸통이 좌우로 흔들리지 않게 균형을 잡으며 팔과 다리를 앞뒤로 길게 뻗어주세요.';

  @override
  String get desc_wallarmelev_ex =>
      '벽에 등과 엉덩이를 대고 서서 발을 한 걸음 앞으로 내딛습니다. 팔꿈치를 90도로 굽혀 어깨 높이로 들고, 손가락이 벽에 닿도록 뒤로 회전시킵니다. 허리가 벽에서 뜨지 않도록 복부에 힘을 준 상태를 유지하며, 팔을 머리 위로 천천히 쓸어 올렸다가 제자리로 돌아옵니다.';

  @override
  String get desc_wallarmelevheadrot_ex =>
      '벽에 등과 엉덩이를 대고 서서 턱을 가볍게 당겨 정렬을 맞춥니다. 한쪽 팔을 천천히 머리 위로 들어 올리며, 시선은 손끝을 따라 자연스럽게 고개를 회전시킵니다. 이때 허리가 벽에서 뜨지 않도록 코어에 힘을 유지하고, 목과 어깨가 부드럽게 협응하여 움직이도록 집중하세요.';

  @override
  String get desc_wallarmelevchinin_ex =>
      '벽에 등과 엉덩이를 대고 서서 턱을 가볍게 당겨 뒷목을 길게 늘려줍니다. 한쪽 팔을 천천히 머리 위로 들어 올리며 어깨의 움직임에 집중합니다. 이때 턱이 들리거나 허리가 벽에서 뜨지 않도록 코어에 힘을 유지하며 동작을 수행하세요.';

  @override
  String get desc_wallfacingpushheadrot_ex =>
      '벽을 마주 보고 서서 양손을 어깨 높이로 짚고 준비합니다. 손날로 벽을 지그시 밀어내서 손을 머리보다 위로 올리며 날개뼈가 등 뒤에서 평평해지도록 고정합니다. 미는 힘을 유지한 상태에서 천천히 고개를 좌우로 회전시킵니다. 이때 어깨가 으쓱하거나 몸통이 따라 돌아가지 않도록 주의하며 목 관절의 움직임을 느껴보세요.';

  @override
  String get desc_wallsilde_ex =>
      '벽을 마주 보고 서서 손날을 벽에 대고 준비합니다. 손날로 벽을 지그시 밀어내는 힘을 유지하며 천천히 팔을 머리 위로 쓸어 올립니다. 이때 어깨가 으쓱 올라가지 않도록 겨드랑이 아래쪽에 힘을 주고, 허리가 과도하게 꺾이지 않도록 코어 힘을 유지하며 제자리로 돌아옵니다.';

  @override
  String get desc_bridgewband_ex =>
      '바닥에 등을 대고 누워 무릎을 세우고, 밴드를 골반 위에 걸쳐 양손으로 바닥에 고정합니다. 발뒤꿈치로 지면을 밀어내며 엉덩이를 천장 쪽으로 들어 올리고, 등허리가 곧게 되도록 합니다. 이때 밴드의 저항을 이겨내며 엉덩이 근육을 강하게 수축시키고, 허리가 과도하게 꺾이지 않도록 주의하세요.';

  @override
  String get desc_bridgewball_ex =>
      '바닥에 등을 대고 누워 무릎을 세우고, 무릎 사이에 공을 끼워 조입니다. 공이 떨어지지 않도록 허벅지 안쪽으로 힘을 주며 발뒤꿈치로 지면을 밀어 엉덩이를 들어 올립니다. 이때 허벅지 안쪽과 엉덩이 근육의 자극을 동시에 느끼며, 허리가 과도하게 꺾이지 않도록 주의하세요.';

  @override
  String get desc_bridgeoneleglift_ex =>
      '바닥에 등을 대고 누워 무릎을 세웁니다. 한쪽 다리를 굽혀서 반대쪽 무릎과 높이를 맞춘 상태로 준비합니다. 지지하는 발뒤꿈치로 바닥을 밀어 엉덩이를 들어 올립니다. 이때 골반이 한쪽으로 기울어지지 않도록 코어에 힘을 주고, 지지하는 쪽 엉덩이 근육의 강한 수축을 느껴보세요.';

  @override
  String get desc_bridge_ex =>
      '바닥에 등을 대고 누워 무릎을 세우고, 발은 골반 너비로 벌립니다. 발뒤꿈치로 지면을 지그시 밀어내며 엉덩이를 들어 올립니다. 이때 허리가 과도하게 꺾이지 않도록 복부에 힘을 주고, 엉덩이 근육의 수축을 느껴보세요.';

  @override
  String get desc_antscalene_st =>
      '바르게 서거나 앉아 양손을 쇄골 아래에 포개어 얹고 지그시 누릅니다. 손으로 가슴을 고정한 상태에서 천천히 고개를 돌리고, 시선을 반대쪽 대각선으로 향하게 하여 목 앞쪽 근육을 늘려줍니다. 이때 턱을 천장 쪽으로 밀어 올린다는 느낌으로 사각근의 이완을 느껴보세요.';

  @override
  String get desc_midscalene_st =>
      '바르게 서거나 앉아 양손을 쇄골 아래에 포개어 얹고 지그시 누릅니다. 손으로 상체를 고정한 상태에서 시선은 정면을 보고, 고개를 옆으로 기울여 귀와 어깨가 가까워지도록 합니다. 이때 어깨가 따라 올라가지 않도록 주의하며 목 옆쪽 근육의 이완을 느껴보세요.';

  @override
  String get desc_postscalene_st =>
      '바르게 서거나 앉아 양손을 쇄골 아래에 포개어 얹고 지그시 누릅니다. 손으로 상체를 고정한 상태에서 고개를 같은 쪽으로 회전시킨 후, 시선을 겨드랑이 쪽을 바라봅니다. 이때 뒤통수를 고정한 손 반대쪽 어깨 쪽으로 당긴다는 느낌으로 목 앞면의 깊은 이완 자극을 느껴보세요.';

  @override
  String get desc_sideplank_ex =>
      '바닥에 팔꿈치를 대고 옆으로 누워 준비합니다. 이때 팔꿈치는 어깨 바로 아래에 위치하도록 합니다. 복부와 엉덩이에 힘을 주어 골반을 들어 올리고, 머리부터 발끝까지 일직선이 되도록 유지하며 버팁니다. 엉덩이가 뒤로 빠지거나 아래로 처지지 않도록 주의하세요.';

  @override
  String get desc_sideplankkneebenthalf_ex =>
      '바닥에 팔꿈치를 대고 옆으로 누워 무릎을 90도로 굽히고 준비합니다. 팔꿈치는 어깨 바로 아래에 위치하도록 합니다. 복부와 엉덩이에 힘을 주어 골반을 바닥에서 들어 올리고, 머리부터 무릎까지 일직선이 되도록 유지하며 버팁니다. 이때 어깨에 기대거나 엉덩이가 뒤로 빠지지 않도록 주의하세요.';

  @override
  String get desc_sideplankkneeextendedhalf_ex =>
      '바닥에 팔꿈치를 대고 옆으로 누워, 양쪽 무릎을 펴고 다리를 일직선으로 쭉 뻗어 준비합니다. 팔꿈치는 어깨 바로 아래에 위치하도록 합니다. 복부와 엉덩이에 힘을 주어 양쪽 다리를 들어 올리고, 뻗은 발끝까지 일직선이 되도록 유지하며 버팁니다.';

  @override
  String get desc_sideplankkneeextendedarmextended_ex =>
      '바닥에 팔꿈치를 대고 옆으로 누워 다리를 일직선으로 펴고 준비합니다. 복부와 엉덩이에 힘을 주어 골반을 들어 올리며, 동시에 위쪽 팔을 천장 방향으로 곧게 뻗어줍니다. 팔과 다리를 일직선으로 유지하고, 몸통이 앞뒤로 흔들리지 않도록 균형을 잡으며 버팁니다.';

  @override
  String get desc_flexuppertrapezius_st =>
      '바른 자세로 의자에 앉아 한 손으로 의자 밑을 잡고 고정하여 어깨를 낮춥니다. 고개를 고정한 손 방향으로 돌리고, 고정한 손 방향의 머리 옆을 잡고 반대쪽 쇄골 쪽으로 당겨줍니다. 이때 어깨가 으쓱 올라가지 않도록 의자를 잡은 손에 힘을 주어 버티며, 목 뒤쪽과 어깨 상부의 묵직한 자극을 느껴보세요.';

  @override
  String get desc_sideuppertrapezius_st =>
      '바른 자세로 의자에 앉아 한 손으로 의자 밑을 잡고 어깨를 낮춰 고정합니다. 시선은 정면을 유지한 채 고정한 손 방향의 머리 옆을 잡고, 반대쪽 어깨 방향으로 지그시 기울여줍니다. 이때 고정한 어깨가 딸려 올라가지 않도록 의자를 잡은 손에 힘을 주어 버티며, 목 옆선과 어깨 상부의 근육이 늘어나는 것을 느껴보세요.';

  @override
  String get desc_superman_ex =>
      '바닥에 배를 대고 엎드려 양손을 얼굴 옆에 두고 준비합니다. 복부와 엉덩이에 힘을 주어 상체와 양다리를 동시에 바닥에서 들어 올립니다. 이때 고개를 과도하게 젖히지 말고 시선은 바닥을 유지하며, 등 전체와 엉덩이 근육의 수축을 느껴보세요.';

  @override
  String get desc_supermanoneleglift_ex =>
      '바닥에 배를 대고 엎드려 팔과 다리를 위아래로 쭉 뻗어 준비합니다. 복부에 힘을 주어 허리를 보호한 상태에서, 한쪽 다리와 반대쪽 손을 천천히 들어 올립니다. 이때 골반이 바닥에서 뜨거나 몸통이 회전하지 않도록 주의하며, 무릎과 팔꿈치를 곧게 펴 엉덩이와 등허리의 자극을 느껴보세요.';

  @override
  String get desc_ballwsquat_ex =>
      '바르게 서서 양 무릎 사이에 공을 끼우고 준비합니다. 허벅지 안쪽 힘으로 공을 강하게 조이며, 엉덩이를 뒤로 빼고 무릎을 굽혀 앉습니다. 이때 허리가 구부러지지 않도록 코어에 힘을 주고, 공을 계속 조이는 힘을 유지하며 일어납니다.';

  @override
  String get desc_squat_ex =>
      '바르게 서서 발을 어깨너비로 벌리고 양손을 가슴 앞에 모아 준비합니다. 엉덩이를 뒤로 빼며 투명의자에 앉듯 무릎을 굽혀 내려갑니다. 이때 무릎이 안쪽으로 모이거나 발끝보다 과도하게 나가지 않도록 주의하고, 허리를 곧게 유지한 상태로 허벅지와 엉덩이의 힘으로 일어납니다.';

  @override
  String get desc_widesquat_ex =>
      '다리를 어깨너비보다 넓게 벌리고 발끝은 45도 정도 바깥을 향하게 섭니다. 허리를 곧게 세운 상태에서 무릎이 발끝을 향하도록 벌리며 앉습니다. 이때 허벅지 안쪽과 엉덩이의 자극을 충분히 느끼며, 무릎이 안으로 쏠리지 않도록 주의하세요.';

  @override
  String get desc_minisquat_ex =>
      '바르게 서서 발을 어깨너비로 벌리고 양손을 가슴 앞에 모아 준비합니다. 엉덩이를 살짝 뒤로 빼며 무릎을 45도 정도만 굽혀 내려갑니다. 이때 복부에 힘을 주어 허리가 과도하게 꺾이지 않도록 유지하고, 허벅지 앞쪽의 텐션을 느끼며 제자리로 돌아옵니다.';

  @override
  String get desc_smosquat_ex =>
      '다리를 어깨너비보다 넓게 벌리고 발끝은 45도 정도 바깥쪽을 향하게 섭니다. 상체를 곧게 세운 상태에서 무릎이 발끝을 향하도록 열어주며 깊게 앉습니다. 이때 허벅지 안쪽과 엉덩이의 깊은 자극을 느끼며, 일어날 때 엉덩이를 강하게 조여주는 느낌으로 동작을 수행하세요.';

  @override
  String get desc_dumbellsquat_ex =>
      '다리를 어깨너비로 벌리고 서서 아령(또는 케틀벨)을 가슴 앞에 양손으로 잡고 준비합니다. 허리를 곧게 세우고 복부에 힘을 준 상태에서 엉덩이를 뒤로 빼며 앉습니다. 이때 무게가 몸에서 멀어지거나 상체가 앞으로 쏟아지지 않도록 주의하며, 발바닥 전체로 지면을 밀어 일어납니다.';

  @override
  String get desc_squatonelegfixedquadriceps_ex =>
      '벤치나 의자에 한쪽 발등을 올려 뒤로 고정하고, 반대쪽 다리로 서서 균형을 잡습니다. 상체를 곧게 세운 상태에서 앞쪽 다리의 무릎을 굽혀 천천히 앉습니다. 이때 무릎이 안으로 쏠리지 않도록 주의하며, 허벅지 앞쪽 근육에 체중을 실어 강하게 밀어내며 일어납니다.';

  @override
  String get desc_squatonelegfixedglute_ex =>
      '벤치나 의자에 한쪽 발등을 올려 뒤로 고정하고, 상체를 약간 앞으로 숙여 엉덩이 쪽으로 무게 중심을 둡니다. 엉덩이를 뒤로 빼는 느낌으로 앞쪽 무릎을 굽혀 깊게 앉습니다. 이때 앞쪽 발뒤꿈치에 체중을 싣고 엉덩이 근육이 힘을 주고 머리를 대각선 방향으로 밀어 올라옵니다.';

  @override
  String get desc_achillesstretchwall_ex =>
      '벽을 마주 보고 서서 양손을 어깨 높이로 벽에 댑니다. 한쪽 다리를 뒤로 길게 뻗어 무릎을 펴고, 앞쪽 무릎을 굽혀 벽 쪽으로 몸을 기울입니다. 이때 뒤꿈치가 바닥에서 뜨지 않도록 바닥을 꾹 눌러주며, 종아리와 아킬레스건이 시원하게 늘어나는 것을 느껴보세요.';

  @override
  String get desc_serratusanteriorpushpluselbow_ex =>
      '네발기기 자세를 취합니다. 팔꿈치를 굽혔다가, 팔꿈치로 바닥을 강하게 밀어내며 날개뼈 사이가 멀어지도록 등을 둥글게 밀어 올립니다. 이때 허리가 꺾이지 않도록 복부에 힘을 유지하며, 겨드랑이 아래쪽 근육의 수축(전거근)을 느껴보세요.';

  @override
  String get desc_serratusanteriorpushplus_ex =>
      '바닥에 손과 무릎을 대고 네발기기 자세를 취합니다. 팔꿈치를 곧게 편 상태를 유지하며, 손바닥으로 바닥을 강하게 밀어내어 날개뼈 사이가 멀어지도록 등을 천장 쪽으로 밀어 올립니다. 이후 천천히 힘을 빼며 날개뼈를 모아주듯 가슴을 바닥 쪽으로 내립니다. 팔꿈치가 굽혀지지 않도록 주의하며 겨드랑이 안쪽 근육의 자극을 느껴보세요.';

  @override
  String get desc_serratusanteriorsupinepushplusband_ex =>
      '바닥에 등을 대고 누워 무릎을 세우고, 밴드를 등 뒤(날개뼈 위치)에 두른 후 양손으로 끝을 잡아 천장 쪽으로 팔을 쭉 뻗습니다. 팔꿈치가 굽혀지지 않도록 고정한 상태에서, 주먹으로 천장을 찌르듯 강하게 밀어 올려 날개뼈(아래각)를 바닥에서 띄워줍니다. 이후 저항을 느끼며 천천히 어깨를 바닥에 붙이고, 겨드랑이 아래쪽 근육의 자극을 느껴보세요.';

  @override
  String get desc_serratusanteriorsupinepushplus_ex =>
      '바닥에 등을 대고 누워 무릎을 세우고 양팔을 천장 쪽으로 곧게 뻗습니다. 팔꿈치를 완전히 편 상태에서 손끝으로 천장을 찌르듯 밀어 올려 날개뼈(아래각)가 바닥에서 떨어지게 합니다. 천천히 제자리로 돌아오며 겨드랑이 안쪽 근육(전거근)의 자극을 느껴보세요.';

  @override
  String get desc_serratusanteriorstandingpushplusband_ex =>
      '바르게 서서 밴드를 등 뒤(날개뼈 위치)에 두르고 양손으로 끝을 잡아 앞으로 나란히 뻗습니다. 팔꿈치를 곧게 편 상태를 유지하며, 주먹을 앞으로 더 강하게 밀어내어 날개뼈가 등에서 멀어지도록 합니다. 이후 밴드의 저항을 버티며 천천히 제자리로 돌아오고, 겨드랑이 안쪽 근육의 움직임에 집중하세요.';

  @override
  String get desc_shouldermoflexion_ex =>
      '바른 자세로 서서 팔을 몸통 옆에 두고 준비합니다. 팔꿈치를 곧게 편 상태에서 엄지손가락이 천장을 향하도록 팔을 천천히 머리 위로 들어 올립니다. 이때 허리가 과도하게 꺾이거나 어깨가 으쓱하지 않도록 갈비뼈를 닫아주며, 어깨 관절의 통증 없는 가동 범위를 최대한 사용하여 끝까지 올렸다가 제자리로 돌아옵니다.';

  @override
  String get desc_shouldermoabduction_ex =>
      '벽을 옆에 두고 서서 팔을 몸통 옆에 두고 준비합니다. 팔꿈치를 곧게 편 상태에서 엄지손가락이 천장을 향하도록 팔을 옆으로 천천히 들어 올립니다. 이때 어깨가 으쓱 올라가지 않도록 승모근의 긴장을 풀고, 통증이 없는 범위 내에서 최대한 올렸다가 천천히 제자리로 돌아옵니다.';

  @override
  String get desc_shouldermoir_ex =>
      '바른 자세로 서서 한쪽 팔을 등 뒤로 보내 손등을 허리에 댑니다. 수건을 잡은 양손을 척추 라인을 따라 천천히 위쪽으로 쓸어 올리고 내립니다. 이때 상체가 앞으로 굽거나 어깨가 과도하게 말리지 않도록 주의하며, 통증이 없는 범위 내에서 최대한 올렸다가 제자리로 돌아옵니다.';

  @override
  String get desc_shouldermoext_ex =>
      '벽을 옆에 두고 서서, 벽 쪽 팔을 뒤로 뻗어 손바닥을 벽에 댑니다. 팔꿈치를 곧게 편 상태에서 어깨를 뒤로 젖혀 스쿼트 동작처럼 엉덩이와 무릎을 굽히고 펴는 동작을 합니다. 이때 몸통이 따라 돌아가지 않도록 정면을 유지하고, 어깨가 앞으로 말리지 않도록 주의하며 통증이 없는 범위 내에서 동작을 수행하세요.';

  @override
  String get desc_chinsidelying_ex =>
      '바닥에 옆으로 누워 척추와 머리가 일직선이 되도록 바른 자세를 취합니다. 턱을 목구멍 쪽으로 지그시 당겨 이중턱을 만들고, 다시 머리를 뒤로 젖힙니다. 이때 머리가 회전하지 않도록 주의합니다.';

  @override
  String get desc_piriformis_st =>
      '바닥에 등을 대고 누워 무릎을 세웁니다. 한쪽 발목을 반대쪽 무릎 위에 올려 숫자 4 모양을 만듭니다. 다리 사이로 양손을 넣어 아래쪽 다리의 허벅지 뒤나 정강이를 잡고 가슴 쪽으로 지그시 당겨줍니다. 이때 꼬리뼈가 바닥에서 과도하게 뜨지 않도록 주의하며, 올려진 다리 쪽 엉덩이 깊은 곳의 자극을 느껴보세요.';

  @override
  String get desc_iliopsoasstandingbandpull_ex =>
      '바르게 서서 미니 밴드를 양발 발등에 걸고 준비합니다. 자세를 곧게 유지한 상태에서 한쪽 무릎을 배꼽 높이까지 힘차게 들어 올립니다. 이때 상체가 뒤로 젖혀지거나 흔들리지 않도록 복부에 힘을 주고, 고관절 앞쪽(장요근)의 수축을 느끼며 천천히 제자리로 돌아옵니다.';

  @override
  String get desc_iliopsoaskettlebelllift_ex =>
      '벽을 옆에 두고 서서 한 손으로 벽을 짚어 균형을 잡습니다. 케틀벨 손잡이에 한쪽 발등을 걸고 준비합니다. 상체를 곧게 유지한 채, 고관절(장요근)의 힘으로 무릎을 배꼽 높이까지 들어 올립니다. 이때 허리가 꺾이거나 몸이 흔들리지 않도록 복부에 힘을 주고 천천히 제자리로 돌아옵니다.';

  @override
  String get desc_iliopsoassupinelegraise_ex =>
      '바닥에 등을 대고 누워 양손을 엉덩이 아래에 넣어 허리를 보호합니다. 복부에 힘을 주어 허리를 바닥에 밀착시킨 상태에서, 다리를 곧게 펴 천천히 들어 올립니다. 다리를 내릴 때 허리가 뜨지 않는 지점까지만 내리며, 장요근과 하복부의 텐션을 지속적으로 유지하세요.';

  @override
  String get desc_iliopsoasseatedbandpull_ex =>
      '바닥에 다리를 펴고 앉아 미니 밴드를 양발에 걸고, 양손은 엉덩이 뒤쪽 바닥을 짚어 상체를 지지합니다. 복부에 힘을 주어 자세를 유지한 상태에서, 한쪽 무릎을 가슴 쪽으로 당겨 올립니다. 이때 고관절 앞쪽 깊은 곳(장요근)의 수축을 느끼며 천천히 제자리로 돌아옵니다.';

  @override
  String get desc_iliopsoasseatedabdbandpull_ex =>
      '바닥에 다리를 펴고 앉아 미니 밴드를 양발에 걸고, 양손은 엉덩이 뒤쪽 바닥을 짚어 상체를 지지합니다. 복부에 힘을 주어 자세를 유지한 상태에서, 한쪽 무릎을 가슴 쪽으로 당기며 동시에 다리를 바깥쪽으로 벌려줍니다. 이때 고관절 앞쪽과 바깥쪽 근육의 자극을 함께 느끼며 천천히 제자리로 돌아옵니다.';

  @override
  String get desc_jumpwsoft_ex =>
      '바르게 서서 발을 어깨너비로 벌리고 준비합니다. 무릎을 살짝 굽히고 팔을 뒤로 보내 반동을 이용해 가볍게 점프합니다. 착지 시에는 발 앞꿈치부터 닿게 하여 무릎과 고관절을 부드럽게 굽혀 충격을 흡수하며, 소리가 나지 않도록 \'사뿐히\' 내려옵니다.';

  @override
  String get desc_calfstretchstairs_ex =>
      '계단이나 스텝박스 가장자리에 발 앞꿈치만 딛고 서서, 벽이나 난간을 잡아 균형을 유지합니다. 무릎을 곧게 편 상태에서 뒤꿈치를 계단면보다 아래쪽으로 지그시 눌러 내립니다. 체중을 이용하여 종아리 뒤쪽 근육이 시원하게 늘어나는 것을 충분히 느껴보세요.';

  @override
  String get desc_calfstretchkneeflexion_st =>
      '벽을 마주 보고 서서 양손으로 벽을 짚어 균형을 잡습니다. 한쪽 발을 반 걸음 정도 뒤로 보내고, 양쪽 무릎을 모두 살짝 굽혀 앉듯이 자세를 낮춥니다. 이때 뒤쪽 발뒤꿈치가 바닥에서 뜨지 않도록 꾹 눌러주며, 종아리 하부(가자미근)와 아킬레스건이 깊게 늘어나는 것을 느껴보세요.';

  @override
  String get desc_calfstretchbandpull_ex =>
      '바닥에 다리를 펴고 앉아 밴드(또는 수건)를 한쪽 발바닥 앞부분에 걸고 준비합니다. 무릎을 곧게 편 상태를 유지하며, 양손으로 밴드를 몸 쪽으로 지그시 당겨줍니다. 이때 허리가 구부러지지 않도록 세우고, 발끝이 몸 쪽으로 당겨지며 종아리 뒤쪽이 시원하게 늘어나는 것을 느껴보세요.';

  @override
  String get desc_calfstretchwall_ex =>
      '벽을 마주 보고 서서 양손으로 벽을 짚어 지지합니다. 한쪽 발을 뒤로 뻗어 무릎을 곧게 펴고, 앞쪽 다리의 무릎을 굽혀 몸을 벽 쪽으로 기울입니다. 이때 앞쪽 다리의 무릎을 더 굽혀서 뒤쪽 발뒤꿈치가 바닥에서 떨어지지 않도록 꾹 눌러주며, 뒤쪽 다리의 종아리 전체가 시원하게 늘어나는 것을 느껴보세요.';

  @override
  String get desc_calfstretchtowel_st =>
      '바닥에 다리를 펴고 앉아 수건을 한쪽 발바닥 앞부분에 걸고 양손으로 끝을 잡습니다. 무릎을 곧게 편 상태를 유지하며, 수건을 몸 쪽으로 지그시 당겨 발끝이 몸 쪽으로 오게 합니다. 이때 허리가 과도하게 굽지 않도록 주의하며, 종아리 뒤쪽 근육이 시원하게 늘어나는 것을 느껴보세요.';

  @override
  String get desc_gmedkneeflexlegup_ex =>
      '옆으로 누워 한쪽 팔로 머리를 받치고, 무릎을 90도 정도 굽혀 포개어 줍니다. 위쪽 다리는 발끝은 종아리 쪽으로 당기고, 무릎 각도를 유지한 채 다리 전체를 천장 방향으로 들어 올립니다. 이때 허리와 골반이 뒤로 넘어가지 않도록 수직을 유지하며, 엉덩이 옆쪽(중둔근)의 자극을 느끼며 천천히 내려옵니다.';

  @override
  String get desc_gmedkneeextlegup_ex =>
      '옆으로 누워 아래쪽 다리는 무릎을 굽혀 중심을 잡고, 위쪽 다리는 발끝을 종아리 쪽으로 당기고 무릎을 곧게 펴서 준비합니다. 허리와 골반이 뒤로 넘어가지 않도록 바닥과 수직을 유지한 상태에서, 다리를 옆으로 들어 올립니다. 이때 들어올린 발이 몸통 앞으로 이동하지 않도록 주의하고, 발끝이 천장을 향해 돌아가지 않도록 정면을 유지하며 엉덩이 옆쪽(중둔근)의 자극을 느껴보세요.';

  @override
  String get desc_gmedbandflexlegup_ex =>
      '허벅지에 밴드를 착용하고 옆으로 누워 무릎을 90도 정도 굽힙니다. 위쪽 다리는 발끝을 종아리 쪽으로 당기고, 무릎 각도를 유지한 채 밴드의 저항을 밀어내듯 다리를 천장 쪽으로 들어 올립니다. 이때 허리와 골반이 뒤로 넘어가지 않도록 수직을 유지하고, 엉덩이 옆쪽(중둔근)의 묵직한 자극을 느끼며 천천히 내려옵니다.';

  @override
  String get desc_gmedbandextlegup_ex =>
      '허벅지에 밴드를 착용하고 옆으로 누워 아래쪽 다리는 무릎을 굽혀 중심을 잡고, 위쪽 다리는 발끝을 종아리 쪽으로 당기고 무릎을 곧게 펴서 준비합니다. 허리와 골반이 뒤로 넘어가지 않도록 수직을 유지한 채, 밴드의 저항을 밀어내듯 다리를 들어 올립니다. 이때 들어올린 발이 몸통 앞으로 이동하지 않도록 주의하고, 발끝이 천장을 향해 돌아가지 않도록 정면을 유지하며 엉덩이 옆쪽(중둔근)의 자극을 느껴보세요.';

  @override
  String get desc_gmedwall_ex =>
      '벽을 옆에 두고 런지 자세를 취한 후, 벽 쪽 다리의 무릎 바깥쪽에 폼롤러(또는 볼)를 끼워 고정합니다. 다른 손은 폼롤러(또는 막대기)를 잡고 균형을 잡습니다. 무릎으로 도구를 벽 쪽으로 강하게 밀어내며 버티거나 위아래로 움직입니다. 이때 골반이 틀어지지 않도록 복부에 힘을 주고, 밀어내는 다리의 엉덩이 옆쪽 근육(중둔근) 자극을 유지하세요.';

  @override
  String get desc_gmedbridge_ex =>
      '바닥에 등을 대고 누워 무릎을 세우고, 허벅지(무릎 위쪽)에 밴드를 착용합니다. 엉덩이를 들어 올리는 동시에 양쪽 무릎을 바깥쪽으로 벌려 밴드의 저항을 밀어냅니다. 이때 허리가 과도하게 꺾이지 않도록 복부와 엉덩이에 힘을 주고, 엉덩이 뒤쪽과 옆쪽(중둔근)의 자극을 동시에 느끼며 천천히 내려옵니다.';

  @override
  String get desc_gmedbandstand_ex =>
      '허벅지에 밴드를 착용하고 서서, 폼롤러(또는 의자)를 앞에 두고 양손을 올려 중심을 잡습니다. 무릎을 살짝 굽힌 상태(미니 스쿼트)를 유지하며, 양쪽 무릎을 바깥쪽으로 벌려 밴드의 장력을 팽팽하게 만듭니다. 이때 벌린 다리의 발끝을 종아리 쪽으로 당기고, 발날이 들리지 않도록 발바닥 전체를 지지하고, 무릎이 안으로 모이지 않도록 버티며 엉덩이 옆쪽(중둔근)의 자극을 지속적으로 느껴보세요.';

  @override
  String get desc_kettleswing_ex =>
      '발을 어깨너비보다 넓게 벌리고 서서 양손으로 케틀벨을 잡습니다. 엉덩이를 뒤로 빼며 상체를 숙였다가, 엉덩이 근육의 힘을 통해 골반을 앞으로 이동하며 그 반동으로 케틀벨을 가슴 높이까지 띄웁니다. 이때 팔 힘으로 들어 올리지 않도록 주의하며, 허리가 굽어지지 않도록 복부에 힘을 유지한 채 리듬감 있게 동작을 수행하세요.';

  @override
  String get desc_kettlesquat_ex =>
      '발을 어깨너비로 벌리고 서서 케틀벨을 가슴 앞쪽으로 들어 양손으로 잡습니다. 복부에 힘을 주어 상체를 곧게 유지한 채, 엉덩이를 뒤로 빼며 투명의자에 앉듯 깊숙이 앉습니다. 일어날 때는 발뒤꿈치로 바닥을 강하게 밀어내고 엉덩이 근육의 힘을 통해 골반을 앞으로 이동하며 제자리로 돌아옵니다.';

  @override
  String get desc_clamshell_ex =>
      '옆으로 누워 한쪽 팔로 머리를 받치고, 무릎을 90도 정도 굽혀 포개어 줍니다. 양발의 뒤꿈치를 붙인 상태를 유지하며, 위쪽 다리의 발끝을 종아리 쪽으로 당기고 무릎을 조개가 입을 벌리듯 천장 쪽으로 들어 올립니다. 이때 허리와 골반이 뒤로 넘어가지 않도록 바닥과 수직을 유지하고, 엉덩이 옆쪽과 뒤쪽의 자극을 느끼며 천천히 내려옵니다.';

  @override
  String get desc_clamshellband_ex =>
      '허벅지에 밴드를 착용하고 옆으로 누워 한쪽 팔로 머리를 받치고, 무릎을 90도 정도 굽혀 포개어 줍니다. 양발의 뒤꿈치를 붙인 상태를 유지하며, 위쪽 다리의 발끝을 종아리 쪽으로 당기고 밴드의 저항을 밀어내듯 무릎을 천장 쪽으로 들어 올립니다. 이때 허리와 골반이 뒤로 넘어가지 않도록 바닥과 수직을 유지하고, 엉덩이 옆쪽과 뒤쪽의 자극을 느끼며 천천히 내려옵니다.';

  @override
  String get desc_chintuckseated_ex =>
      '의자에 바르게 앉아 척추를 곧게 세웁니다. 시선은 정면을 유지한 채, 턱을 목구멍 쪽으로 수평으로 당겨 이중턱을 만듭니다. 이때 고개가 숙여지거나 젖혀지지 않도록 주의하며, 목 뒤쪽이 길어지는 느낌으로 잠시 유지했다가 돌아옵니다.';

  @override
  String get desc_chintuckplank_ex =>
      '바닥을 최대한 밀어 팔꿈치와 무릎을 대고 엎드려 머리부터 등까지 일직선이 되도록 자세를 잡습니다. 시선은 바닥을 유지한 채, 턱을 목구멍 쪽으로 지그시 당겨 이중턱으로 만들고 뒤통수를 천장 방향으로 밀어 올립니다. 이때 고개가 과도하게 젖혀지거나 숙여지지 않도록 주의하며, 뒷목이 길어지는 느낌을 유지하세요.';

  @override
  String get desc_shortfoot_ex =>
      '의자에 앉거나 서서 발을 11자로 둡니다. 발가락을 오므려 굽히지 않도록 주의하며, 발볼(엄지발가락 뿌리)과 뒤꿈치를 서로 가까이 당긴다는 느낌으로 발바닥 안쪽 아치를 들어 올립니다. 발의 길이가 전체적으로 짧아지는 텐션을 유지하며 버텼다가 천천히 힘을 풉니다.';

  @override
  String get desc_footsciss_ex =>
      '의자에 앉거나 서서 발가락으로 동작을 수행합니다. 엄지발가락만 들고 나머지는 내리거나, 반대로 엄지만 내리고 나머지 발가락을 들어 올리는 동작을 번갈아 가며 진행합니다. 발바닥 근육의 섬세한 컨트롤을 느껴보세요.';

  @override
  String get desc_flatfootexercisebandgrab_ex =>
      '한 다리로 서서 늘어뜨린 밴드 끝을 엄지발가락으로 움켜잡을 준비를 합니다. 엄지발가락의 힘을 이용해 밴드를 꽉 쥐어 당깁니다. 이때 단순히 발가락만 구부리는 것이 아니라, 발바닥 안쪽 아치가 솟아오르는 자극을 느끼며 밴드를 놓치지 않도록 힘을 유지하세요.';

  @override
  String get desc_flatfootexercisebandrockpaperscissors_ex =>
      '밴드를 발등에 걸고 손으로 당겨 반대쪽 발에 걸쳐서 저항을 만듭니다. 그 상태에서 밴드의 탄성을 이겨내며 발가락 끝을 올리고, 볼(엄지발가락 뿌리)과 뒤꿈치를 서로 가까이 당긴다는 느낌으로 발바닥 안쪽 아치를 들어 올립니다. 저항을 버티며 움직이는 과정에서 발바닥 근육이 강하게 수축되는 것을 느껴보세요.';

  @override
  String get desc_flatfootexercisetowelgrab_ex =>
      '의자에 앉거나 서서 발 아래에 수건을 깔고 준비합니다. 발뒤꿈치를 바닥에 고정한 채, 발가락을 오므려 수건을 꽉 쥐고 몸 쪽으로 끌어당깁니다. 발가락의 힘으로 수건을 끝까지 당겨오며 발바닥 안쪽 근육(내재근)이 강화되는 것을 느껴보세요.';

  @override
  String get desc_onelegflatfootshortfoot_ex =>
      '바르게 서서 한쪽 다리를 들어 올리고, 반대쪽 발로만 중심을 잡습니다. 지지하고 있는 발의 발가락이 굽어지지 않도록 곧게 편 상태에서, 발볼(엄지 뿌리)과 뒤꿈치를 서로 당기듯 힘을 주어 아치를 높게 들어 올립니다. 발의 길이가 짧아지는 듯한 긴장감을 유지하며 흔들리지 않게 버텨보세요.';

  @override
  String get desc_plank_ex =>
      '양쪽 팔꿈치를 어깨 바로 아래에 두고 엎드린 후, 무릎을 떼고 몸을 들어 올립니다. 머리부터 발뒤꿈치까지 일직선이 되도록 자세를 잡고, 복부와 엉덩이에 강하게 힘을 줍니다. 허리가 아래로 처지거나 엉덩이가 과도하게 솟지 않도록 주의하며 버티세요.';

  @override
  String get desc_plankhalf_ex =>
      '팔꿈치를 어깨 바로 아래에 두고, 무릎과 종아리를 바닥에 댄 상태로 엎드립니다. 머리부터 엉덩이까지 일직선이 되도록 엉덩이를 들어 자세를 잡습니다. 이때 허리가 꺾이거나 엉덩이가 뒤로 빠지지 않도록 복부에 힘을 유지하며 버티세요.';

  @override
  String get desc_plankhalfkneebent_ex =>
      '팔꿈치를 어깨 바로 아래에 두고 무릎을 바닥에 댄 상태로 엎드립니다. 무릎을 90도 정도 굽혀 발을 천장 쪽으로 들어 올립니다. 머리부터 엉덩이까지 일직선이 되도록 엉덩이를 들어 자세를 잡고, 허리가 꺾이지 않도록 복부에 힘을 유지하며 버티세요.';

  @override
  String get desc_hamstringstretchfigure4_st =>
      '천장을 보고 누워 양쪽 무릎을 세웁니다. 한쪽 발목을 반대쪽 무릎 위에 올려 숫자 4 모양을 만듭니다. 허벅지 사이로 손을 넣어 허벅지 뒤를 잡고 가슴 쪽으로 지그시 당깁니다. 그리고 잡은 허벅지의 무릎을 굽혔다가 최대한 펴줍니다. 이때 꼬리뼈가 바닥에서 너무 뜨지 않도록 주의하며, 허벅지 뒤쪽의 시원한 자극을 느껴보세요.';

  @override
  String get desc_hamstringstretchtowel_st =>
      '천장을 보고 누워 한쪽 무릎을 세웁니다. 반대쪽 다리를 들어 발바닥에 수건을 걸고 양손으로 잡습니다. 무릎을 곧게 펴서 발바닥이 천장을 향하도록 유지한 채, 수건을 당겨 다리를 몸통 쪽으로 지그시 당겨줍니다. 이때 꼬리뼈가 바닥에서 뜨지 않도록 주의하며 허벅지 뒤쪽(햄스트링)의 시원한 자극을 느껴보세요.';

  @override
  String get desc_hamstringstandingkneeflexion_ex =>
      '밴드를 한쪽 발로 밟아 고정하고, 반대쪽 발목에 걸어 바르게 섭니다. 지지하는 다리로 중심을 잡고, 무릎을 굽혀 발뒤꿈치를 엉덩이 쪽으로 강하게 당겨 올립니다. 이때 무릎이 앞으로 나가지 않도록 양쪽 허벅지 라인을 나란히 유지하고, 상체가 흔들리지 않게 주의하며 허벅지 뒤쪽(햄스트링)의 수축을 느껴보세요.';

  @override
  String get desc_hamstringpronekneeflexion_ex =>
      '배를 대고 엎드린 상태에서 밴드를 발목에 걸어 고정합니다. 골반이 바닥에서 뜨지 않도록 복부에 힘을 주어 상체를 고정합니다. 한쪽 무릎을 굽혀 뒤꿈치를 엉덩이 쪽으로 강하게 당겨 올립니다. 이때 엉덩이가 솟거나 허리가 과도하게 꺾이지 않도록 주의하며, 허벅지 뒤쪽(햄스트링)의 수축을 느껴보세요.';

  @override
  String get desc_supinelumbarkneepull_ex =>
      '천장을 보고 누워 다리를 펴고, 허리 아래에 공간이 생기지 않도록 복부에 힘을 주어 바닥을 지그시 누릅니다. 안정된 자세에서 양쪽 무릎을 굽혀 가슴 쪽으로 가져와 양손으로 감싸 안고 당겨줍니다. 이때 허리 뒤쪽이 시원하게 늘어나는 느낌을 받아보세요.';

  @override
  String get desc_lumbarextensionhandwalk_ex =>
      '배를 대고 엎드려 양손으로 바닥을 짚습니다. 손바닥으로 바닥을 누르며 상체를 세웁니다. 골반은 바닥에 붙어 있어야 하며, 시선은 손의 움직임에 따라 움직입니다. 이때 등과 허리에 자극을 느끼며 그림과 같이 번호에 따라 손을 움직입니다.';

  @override
  String get desc_lumbarextensionsphinx_ex =>
      '배를 대고 엎드려 팔꿈치를 어깨 너비로 벌리고 바닥을 짚어 상체를 세웁니다. 팔꿈치로 바닥을 지그시 누르며 가슴을 정면으로 보여준다는 느낌으로 척추를 길게 늘려줍니다. 이때 골반이 바닥에서 뜨거나 어깨가 으쓱하지 않도록 주의하며, 허리에 통증이 없는 시원한 범위 내에서 자세를 유지하세요.';

  @override
  String get desc_lumbarextensionchin_ex =>
      '배를 대고 편안하게 엎드린 후, 양손을 포개어 턱 아래에 받칩니다. 온몸의 힘을 빼고 엉덩이와 허리의 긴장을 완전히 풀어줍니다. 자연스러운 호흡을 유지하며 척추의 커브가 부드럽게 만들어지도록 휴식을 취하는 자세입니다.';

  @override
  String get desc_lumbarextensionelbowextension_ex =>
      '배를 대고 엎드려 양손을 어깨 높이(또는 가슴 옆) 바닥에 짚습니다. 팔꿈치를 천천히 펴면서 바닥을 밀어내 상체를 일으켜 세웁니다. 이때 골반이 바닥에서 뜨지 않도록 꾹 눌러주고, 어깨가 으쓱하지 않게 귀와 멀리 유지합니다. 허리에 통증이 없는 범위 내에서 팔을 곧게 펴 척추를 시원하게 늘려주세요.';

  @override
  String get desc_rotatorcuff90abductionexternalrotation_ex =>
      '밴드를 앞쪽에 고정하고 한 손으로 잡은 뒤, 팔꿈치를 어깨 높이까지 들어 90도로 굽힙니다. 팔꿈치가 움직이지 않도록 벽에 고정한 상태에서, 어깨를 회전시켜 주먹을 천장 방향으로 뒤로 넘겨줍니다. 이때 팔꿈치가 어깨 아래로 떨어지거나 상체가 뒤로 젖혀지지 않도록 주의하며, 어깨 후면 깊숙한 곳의 자극을 느껴보세요.';

  @override
  String get desc_rotatorcuff90abductioninternalrotation_ex =>
      '밴드를 몸 뒤쪽에 고정하고 한 손으로 잡은 뒤, 팔꿈치를 어깨 높이까지 들어 90도로 굽힙니다. 팔꿈치가 위아래로 흔들리지 않도록 벽에 고정한 상태에서, 어깨를 안쪽으로 회전시켜 주먹을 바닥 방향으로 천천히 내립니다. 이때 어깨가 앞으로 말리거나 몸통이 따라 돌아가지 않도록 주의하며, 어깨 앞쪽 깊은 곳의 자극을 느껴보세요.';

  @override
  String get desc_rotatorcuffexternalrotation_ex =>
      '밴드를 반대쪽 손이나 기둥에 고정하고, 운동하려는 팔로 밴드를 잡고 섭니다. 팔꿈치를 90도로 굽혀 옆구리에 붙이거나 겨드랑이에 수건을 끼우고, 팔꿈치가 몸에서 떨어지지 않도록 주의하며 주먹을 몸 바깥쪽으로 회전시킵니다. 이때 팔꿈치를 고정하고, 어깨 뒤쪽 근육의 힘으로 밴드를 당겨주세요.';

  @override
  String get desc_rotatorcuffinternalrotation_ex =>
      '밴드를 옆쪽 기둥에 고정하고, 운동하려는 팔로 밴드를 잡고 섭니다. 팔꿈치를 90도로 굽혀 옆구리에 붙이거나 겨드랑이에 수건을 끼우고, 팔꿈치가 몸에서 떨어지지 않도록 주의하며 주먹을 몸 안쪽(배 쪽)으로 회전시킵니다. 이때 팔꿈치를 고정하고, 어깨가 앞으로 말리지 않도록 주의하며 밴드를 당겨주세요.';

  @override
  String get desc_rotatorcuffserratusinfraspinatus_ex =>
      '바르게 서서 밴드를 손으로 잡고 팔꿈치를 90도로 굽혀 몸통 옆에 둡니다. 몸통을 곧은 자세로 버티면서 손을 앞으로 최대한 뻗고, 다시 당겨서 팔꿈치 90도로 굽혀 몸통 옆에 두고 팔꿈치가 몸에서 떨어지지 않도록 주의하며 주먹을 몸 바깥쪽으로 회전시킵니다. 겨드랑이 아래쪽(전거근)으로 버티는 힘과 어깨 뒤쪽(극하근)으로 당기는 힘을 동시에 느끼세요.';

  @override
  String get desc_suboccipitalreleasefinger_rel =>
      '양손을 머리 뒤로 보내 손가락 끝을 머리뼈와 목이 만나는 옴폭 들어간 부위(후두하근)에 댑니다. 손가락으로 머리뼈 밑부분을 위쪽으로 받쳐 올리듯 지그시 눌러줍니다. 이때 턱을 뒤로 당겨, 깊은 곳의 뭉친 근육을 압박하여 시원하게 풀리는 것을 느낄 수 있습니다.';

  @override
  String get desc_suboccipitalreleasefoamroller_rel =>
      '천장을 보고 누워 폼롤러를 목이 아닌 머리뼈와 목이 만나는 뒤통수 아래쪽에 위치시킵니다. 온몸의 힘을 빼고 머리의 무게를 이용해 폼롤러를 지그시 눌러줍니다. 고개를 천천히 좌우로 도리도리하듯 움직이며 후두하근의 뭉친 근육을 부드럽게 마사지해주세요.';

  @override
  String get desc_scm_st =>
      '바르게 앉거나 선 자세에서 어깨 힘을 빼고 정면을 봅니다. 양손으로 몸쪽의 쇄골을 고정하고 고개를 옆으로 천천히 돌린 후, 턱을 대각선 천장 방향으로 들어 올립니다. 그리고 고정한 손의 반대측 귀 방향으로 측면을 기울입니다. 귀 뒤쪽부터 쇄골 앞쪽까지 이어지는 근육(흉쇄유돌근)이 시원하게 늘어나는 것을 느끼며 호흡을 유지하세요.';

  @override
  String get desc_thoracicmobilityflexion_ex =>
      '의자에 바르게 앉아 양손을 무릎 위에 편안하게 둡니다. 팔꿈치를 펴서 양손을 앞으로 뻗어, 숨을 천천히 내쉬며 턱을 당겨 시선은 배꼽을 향하고, 등을 둥글게 말아 뒤로 밀어냅니다. 이때 날개뼈가 서로 멀어진다는 느낌으로 등 뒤쪽 근육을 이완시켜 흉추의 유연성을 높여주세요.';

  @override
  String get desc_thoracicmobilityelbowflexionextension_ex =>
      '의자에 바르게 앉아 양손을 머리 뒤로 가져가 깍지를 낍니다. 가슴을 천장 쪽으로 들어 올린다는 느낌으로 등뼈를 뒤로 젖혀줍니다. 반대로 턱을 당겨 시선은 배꼽을 향하고, 등을 둥글게 말아 뒤로 밀어냅니다. 추가로 몸통을 회전하여 등뼈를 뒤로 젖히고 등을 둥글게 말아 뒤로 밀어냅니다. 이때 허리가 과도하게 꺾이지 않도록 복부에 힘을 주고, 등 윗부분과 가슴 앞쪽이 시원하게 펴지는 것을 느껴보세요.';

  @override
  String get desc_thoracicmobilityarmextensionextension_ex =>
      '의자에 바르게 앉아 양팔을 어깨 높이로 앞으로 나란히 뻗습니다. 팔을 양옆으로 활짝 벌리며 가슴을 천장 쪽으로 내밀어 등뼈(흉추)를 뒤로 젖혀줍니다. 이때 날개뼈를 등 뒤로 모아준다는 느낌으로 하고, 다시 팔을 앞으로 나란히 뻗는 동작을 반복합니다.';

  @override
  String get desc_foamthoracicext_ex =>
      '무릎을 세우고 누워 폼롤러를 날개뼈 아랫부분(등뼈)에 위치시킵니다. 양손으로 머리를 감싸 받치고, 엉덩이가 과도하게 뜨지 않도록 주의하며 상체를 뒤로 부드럽게 젖혀줍니다. 가슴을 천장 쪽으로 열어준다는 느낌으로 등뼈를 신전시키며, 시원한 자극을 느껴보세요.';

  @override
  String get desc_thoracicrotationquadruped_ex =>
      '네발기기 자세(손은 어깨 아래, 무릎은 골반 아래)를 취합니다. 한 손을 머리 뒤에 가볍게 얹고, 팔꿈치를 반대쪽 팔 쪽으로 당겨 등을 살짝 말아줍니다. 숨을 내쉬며 몸통을 회전시켜 팔꿈치가 천장을 향하도록 활짝 열어줍니다. 이때 시선은 팔꿈치를 따라가며, 골반이 좌우로 흔들리지 않도록 고정한 채 등뼈의 회전을 느껴보세요.';

  @override
  String get desc_thoracicmoseatopen_ex =>
      '의자에 바르게 앉아 양손을 마주 잡고 앞으로 나란히 뻗습니다. 골반과 무릎이 움직이지 않도록 하체를 단단히 고정한 채, 숨을 내쉬며 한쪽 팔을 뒤로 활짝 열어 몸통을 회전시킵니다. 이때 시선은 움직이는 손끝을 따라가며, 가슴과 등뼈가 시원하게 열리는 자극을 느껴보세요.';

  @override
  String get desc_thoracicmoseatarmopen_ex =>
      '의자에 바르게 앉아 양팔을 어깨 높이로 앞으로 뻗어주세요. 골반이 따라 돌아가지 않도록 하체를 고정한 채, 숨을 내쉬며 몸통을 한쪽으로 회전시킵니다. 이때 시선은 뒤로 가는 손끝을 따라가며, 양쪽 팔이 일직선을 유지한다는 느낌으로 가슴과 등뼈(흉추)를 시원하게 열어주세요.';

  @override
  String get desc_thoracicmoseated_ex =>
      '의자에 바르게 앉아 양손을 머리 뒤로 가져가 깍지를 낍니다. 골반과 무릎이 움직이지 않도록 하체를 단단히 고정한 채, 숨을 내쉬며 상체를 한쪽으로 회전시킵니다. 이때 시선은 돌아가는 방향을 따라가며, 척추가 위로 길어진다는 느낌을 유지한 채 등뼈(흉추)를 부드럽게 돌려주세요.';

  @override
  String get desc_thoracicrotarmopenquadruped_ex =>
      '네발기기 자세(손은 어깨 아래, 무릎은 골반 아래)를 취합니다. 한쪽 팔을 옆으로 길게 뻗어 천장을 향해 들어 올리며 몸통을 회전시킵니다. 이때 시선은 손끝을 따라가고, 지지하는 팔로 바닥을 강하게 밀어내며 가슴과 등뼈(흉추)를 활짝 열어줍니다. 골반이 좌우로 무너지지 않도록 주의하세요.';

  @override
  String get desc_thoracicrotationfoamroller_ex =>
      '옆으로 누워 위쪽 다리의 무릎을 90도로 굽혀 폼롤러 위에 올려 고정하고, 아래쪽 다리는 편안하게 뻗습니다. 양팔을 앞으로 뻗은 상태에서 숨을 내쉬며 위쪽 팔을 반대쪽 바닥으로 넘겨 몸통을 회전시킵니다. 이때 폼롤러 위의 무릎이 바닥에서 뜨지 않도록 꾹 누른 상태를 유지하며, 시선은 손끝을 따라가 흉추(등뼈)가 시원하게 열리는 것을 느껴보세요.';

  @override
  String get desc_hiphingeballpushup_ex =>
      '짐볼 위에 바르게 앉아 허리를 곧게 펴고, 양발은 어깨 너비로 벌려 바닥을 지지합니다. 척추가 구부러지지 않도록 코어에 힘을 준 상태에서, 고관절(팬티 라인)을 접어 상체를 앞으로 숙여줍니다. 이때 허리가 말리거나 등이 굽지 않도록 주의하며, 발바닥으로 지면을 누르는 힘을 이용해 상체를 다시 세워줍니다.';

  @override
  String get desc_hiphingefoamroller_ex =>
      '다리를 어깨 너비로 벌리고 서서 폼롤러를 허벅지 앞쪽에 댑니다. 척추를 곧게 편 상태를 유지하며, 고관절(팬티 라인)을 접어 엉덩이를 뒤로 빼면서 상체를 숙여줍니다. 이때 폼롤러가 허벅지를 타고 무릎까지 내려가도록 다리에 밀착시키며, 허벅지 뒤쪽(햄스트링)의 당김을 느끼고 다시 엉덩이 힘으로 일어납니다.';

  @override
  String get desc_golflungetrunkrotation_ex =>
      '한쪽 무릎을 바닥에 대고 런지 자세를 취한 뒤, 앞에서 무릎을 굽힌 쪽 손에 덤벨을 들고 팔꿈치를 굽혀 어깨 높이로 듭니다. 하체가 흔들리지 않도록 단단히 고정한 상태에서, 덤벨을 천장 쪽으로 들고 반대쪽 손은 바닥을 짚어 상체를 회전시킵니다. 이때 상체만 빨래를 짜듯 비틀어 등뼈의 회전력을 높여주세요.';

  @override
  String get desc_golfbandtrunkrotation_ex =>
      '한쪽 무릎을 바닥에 대고 런지 자세를 취한 뒤, 밴드를 양손으로 잡고 가슴 앞으로 나란히 뻗습니다. 골반과 하체가 흔들리지 않도록 단단히 고정한 상태에서, 호흡을 내쉬며 상체를 회전시켜 밴드를 당겨줍니다. 이때 팔의 힘이 아닌 몸통 전체가 회전한다는 느낌으로, 척추를 축으로 삼아 등뼈(흉추)를 강하게 돌려주세요.';

  @override
  String get desc_golfholdingbandtrunkrotation_ex =>
      '다리를 어깨 너비로 벌리고 서서 밴드를 양손으로 잡고 가슴 앞으로 뻗습니다. 하체를 안정적으로 고정한 채, 호흡을 내쉬며 밴드를 옆으로 당겨 몸통을 회전시킵니다. 이때 팔의 힘이 아닌 복부와 등(코어)의 회전력을 사용하며, 시선은 정면을 바라보며 골프 스윙에 필요한 회전 파워를 느껴보세요.';

  @override
  String get desc_golfswing_ex =>
      '밴드를 옆쪽에 고정하고 양손으로 그립을 잡는 것처럼, 무릎을 살짝 굽혀 골프 어드레스 자세를 취합니다. 하체를 단단히 지지한 상태에서 백스윙을 갔다가, 밴드의 탄성을 이겨내며 다운스윙과 팔로우스루를 연결합니다. 이때 팔의 힘이 아닌 엉덩이 회전과 코어의 힘으로 밴드를 당겨 실제 스윙과 같은 메커니즘을 익혀보세요.';

  @override
  String get desc_golfforwardmoveswing_ex =>
      '양손을 가슴 앞에서 깍지 끼거나 모으고, 무릎을 살짝 굽혀 어드레스 자세를 취합니다. 한 발을 목표 방향으로 내디디며(체중 이동), 동시에 엉덩이와 몸통을 회전시켜 자세를 만듭니다. 이때 팔이 아닌 몸통의 회전으로 움직임을 만들어내며, 내디딘 발에 체중을 완전히 싣고 흔들림 없이 균형을 유지하세요.';

  @override
  String get desc_golfsidemovetrunkrotation_ex =>
      '허벅지에 밴드를 착용하고 양손을 교차해 막대기나 골프채를 가슴에 고정합니다. 무릎을 살짝 굽힌 기마 자세에서 한 발을 옆으로 내디디며, 동시에 상체를 이동한 방향으로 회전시킵니다. 이때 밴드의 장력을 유지하여 무릎이 안으로 무너지지 않도록 엉덩이 근육에 힘을 주고, 하체는 버티면서 상체만 강하게 회전시켜 줍니다.';

  @override
  String get desc_golfstatictrunkrotation_ex =>
      '허벅지에 밴드를 착용하고 어깨 너비로 벌려 선 뒤, 무릎을 굽혀 골프 어드레스 자세를 취합니다. 양손을 가슴 앞에 교차시킨 상태에서 하체를 단단히 고정하고, 호흡을 내쉬며 상체만 좌우로 회전시킵니다. 이때 밴드의 텐션을 유지하여 무릎이 흔들리지 않도록 엉덩이 힘을 주고, 등뼈(흉추)의 회전에 집중하세요.';

  @override
  String get desc_golftrunkrotationstabilization_ex =>
      '짐볼 위에 머리와 등 상부를 대고 누워 엉덩이를 들어 올린 브릿지 자세를 취합니다. 양손을 마주 잡고 천장으로 곧게 뻗어줍니다. 복부와 엉덩이에 힘을 주어 골반이 흔들리지 않도록 중심을 잡은 상태에서, 숨을 내쉬며 팔과 상체를 좌우로 천천히 회전시킵니다. 이때 공 위에서 균형을 잃지 않도록 코어의 힘을 유지하며 등뼈(흉추)의 회전을 느껴보세요.';

  @override
  String get desc_golftrunkstabilization_ex =>
      '짐볼 위에 머리와 등 상부를 대고 누워 엉덩이를 들어 올린 브릿지 자세를 취합니다. 양팔을 천장으로 곧게 뻗은 상태에서 좌우 손을 찌르듯이 등뼈를 회전하고, 복부와 엉덩이에 힘을 주어 골반이 흔들리거나 처지지 않도록 중심을 잡습니다. 불안정한 공 위에서 코어의 안정성을 강화해보세요.';

  @override
  String get desc_golffoamrollertrunkrotation_ex =>
      '한쪽 무릎을 바닥에 대고 런지 자세를 취한 뒤, 폼롤러의 양쪽 끝을 잡고 가슴 앞으로 나란히 뻗습니다. 하체가 흔들리지 않도록 단단히 고정한 상태에서, 호흡을 내쉬며 상체를 무릎이 나온 쪽으로 회전시킵니다. 이때 폼롤러가 기울어지지 않도록 수평을 유지하며, 팔이 아닌 몸통 전체가 회전하는 느낌으로 등뼈(흉추)를 돌려주세요.';

  @override
  String get desc_lungejack_ex =>
      '바르게 서서 준비합니다. 다리를 앞뒤로 벌려 런지 자세를 만듦과 동시에 양손을 허벅지 아래로 내려 터치합니다. 다시 차렷 자세로 돌아온 뒤 양손을 머리 위로 올려 양손을 터치합니다. 발을 바꿔 반대쪽도 동일하게 반복합니다. 무릎 관절을 보호하기 위해 무릎을 안쪽으로 모으지 않고, 상체가 앞으로 쏠리지 않도록 코어에 힘을 주세요.';

  @override
  String get desc_mountainclimber_ex =>
      '양손을 어깨 너비로 벌려 바닥을 짚고 엎드려 뻗쳐 자세(하이 플랭크)를 취합니다. 머리부터 발끝까지 일직선을 유지한 채, 한쪽 무릎을 가슴 쪽으로 힘차게 당겨옵니다. 곧바로 다리를 교차하여 반대쪽 무릎을 당겨오며, 마치 산을 오르듯 리듬감 있게 동작을 반복합니다. 이때 엉덩이가 너무 높게 솟지 않도록 주의하고 복부에 계속 힘을 유지하세요.';

  @override
  String get desc_torsotwist_ex =>
      '다리를 어깨 너비로 벌리고 서서 양손을 마주 잡고 가슴 앞으로 들어 올립니다. 팔꿈치를 양옆으로 벌려 팔이 둥근 원 모양이 되도록 만든 후, 골반이 과도하게 돌아가지 않도록 하체를 고정한 채 상체를 좌우로 부드럽게 회전시킵니다. 시선은 손을 따라가며 척추와 허리 주변 근육이 이완되는 것을 느껴보세요.';

  @override
  String get desc_bicyclecrunch_ex =>
      '바닥에 등을 대고 누워 양손을 머리 뒤에 가볍게 둡니다. 상체를 들어 올리며 오른쪽 팔꿈치와 왼쪽 무릎이 닿을 듯이 몸통을 비틀어주고, 동시에 반대쪽 다리는 앞으로 길게 뻗어줍니다. 자전거 페달을 밟듯이 리듬감 있게 양쪽을 번갈아 반복하며, 목이 아닌 복부의 힘으로 몸통을 회전시키는 데 집중하세요.';

  @override
  String get desc_skaterhops_ex =>
      '다리를 어깨 너비로 벌리고 섭니다. 한쪽 발로 바닥을 옆으로 밀어 반대쪽으로 점프하여 착지합니다. 이때 반대쪽 다리는 뒤로 교차시켜 중심을 잡고, 상체는 살짝 숙여 스피드 스케이팅을 타듯 리듬감 있게 좌우로 움직입니다. 착지 시 무릎이 흔들리지 않도록 둔근(엉덩이)과 코어에 힘을 주어 균형을 유지하세요.';

  @override
  String get desc_stancejack_ex =>
      '바르게 서서 준비합니다. 가볍게 점프하며 양발을 어깨보다 넓게 벌리고, 동시에 엉덩이를 낮춰 스쿼트 자세를 취하며 한 손으로 바닥을 터치합니다. 다시 점프하여 발을 모으고 차렷 자세로 돌아온 후, 다시 점프하여 반대쪽 손으로 바닥을 짚는 동작을 반복합니다. 이때 무릎이 안으로 말리지 않도록 주의하고, 허리를 곧게 펴 상체가 과도하게 숙여지지 않도록 코어에 힘을 유지하세요.';

  @override
  String get desc_slowburpee_ex =>
      '바르게 서서 준비합니다. 상체를 숙여 양손으로 바닥을 짚고, 한 발씩 차례대로 뒤로 뻗어 머리부터 발끝까지 일직선인 엎드려 뻗쳐 자세를 만듭니다. 다시 한 발씩 앞으로 가져와 웅크린 자세로 돌아온 뒤, 허리를 펴고 일어서며 양팔을 머리 위로 쭉 뻗어 만세 동작을 취합니다. 반동 없이 정확한 자세로 천천히 반복하세요.';

  @override
  String get desc_sidelegraise_ex =>
      '바르게 서서 양손을 머리 뒤에 얹어 중심을 잡습니다. 지지하는 다리의 무릎을 살짝 굽혀 안정감을 주고, 숨을 내쉬며 반대쪽 다리를 옆으로 들어 올립니다. 이때 상체가 반대쪽으로 과도하게 기울어지지 않도록 코어에 힘을 주어 몸통을 곧게 세우고, 엉덩이 옆쪽(중둔근)의 자극을 느끼며 천천히 내려옵니다.';

  @override
  String get desc_jumpingjack_ex =>
      '차렷 자세에서 시작합니다. 가볍게 점프하며 양발을 어깨너비보다 넓게 벌리고, 동시에 양팔을 머리 위로 들어 올립니다. 다시 점프하여 발을 모으고 팔을 차렷 자세로 내립니다. 발목과 무릎의 충격을 줄이기 위해 뒤꿈치를 살짝 들고 사뿐히 착지하며, 일정한 리듬으로 동작을 반복하세요.';

  @override
  String get desc_walkinginplace_ex =>
      '바르게 서서 시선은 정면을 향합니다. 제자리에서 무릎을 가볍게 들어 올리며 걷듯이 다리를 교차합니다. 이때 팔은 90도로 굽혀 다리의 리듬에 맞춰 자연스럽게 앞뒤로 흔들어줍니다. 복부에 힘을 주어 허리를 곧게 펴고, 발바닥 전체로 부드럽게 지면을 딛으며 활기차게 반복하세요.';

  @override
  String get desc_jumpinplace_ex =>
      '바르게 서서 시선은 정면을 향합니다. 팔꿈치를 자연스럽게 굽히고, 발뒤꿈치를 살짝 든 상태로 가볍게 제자리에서 뜁니다. 마치 투명 줄넘기를 하듯 리듬감 있게 통통 뛰며, 발목과 무릎의 탄성을 이용하여 사뿐히 착지하세요.';

  @override
  String get desc_jumpfrontarm_ex =>
      '바르게 서서 차렷 자세를 취합니다. 가볍게 점프하며 양발을 어깨너비보다 넓게 벌리고, 동시에 양팔을 앞으로 나란히 하듯 머리 위로 쭉 들어 올립니다. 다시 점프하여 발을 모으고 팔을 내려 제자리로 돌아옵니다. 팔이 양옆이 아닌 앞으로 움직이는 것에 집중하며, 리듬감 있게 동작을 반복하세요.';

  @override
  String get desc_fastfeet_ex =>
      '다리를 어깨 너비로 벌리고 무릎을 살짝 굽혀 기마 자세(Athletic Stance)를 취합니다. 상체를 약간 숙이고 양손은 가슴 앞으로 들어 올린 상태에서, 발뒤꿈치를 들고 발 앞꿈치만 사용하여 바닥을 최대한 빠르고 가볍게 구릅니다. 뜨거운 바닥 위를 걷는 것처럼 민첩하게 움직이며 심박수를 빠르게 올려보세요.';

  @override
  String get desc_flyjack_ex =>
      '바르게 서서 준비합니다. 가볍게 점프하며 다리를 어깨너비보다 넓게 벌림과 동시에 양팔을 옆으로 활짝 벌려 가슴을 펴줍니다. 다시 점프하여 다리를 모으며 양팔을 가슴 앞으로 가져와 교차시킵니다. 가슴 근육(흉근)의 수축과 이완을 느끼며, 날갯짓을 하듯 리듬감 있게 동작을 반복하세요.';

  @override
  String get desc_plankleglift_ex =>
      '양손을 어깨 너비로 벌려 바닥을 짚고 엎드려 뻗쳐 자세(하이 플랭크)를 취합니다. 머리부터 발끝까지 일직선을 유지한 상태에서, 엉덩이 근육(둔근)에 힘을 주어 한쪽 다리를 곧게 들어 올립니다. 이때 허리가 꺾이거나 골반이 한쪽으로 기울지 않도록 코어에 강하게 힘을 주고, 천천히 다리를 내려 반대쪽도 동일하게 반복합니다.';

  @override
  String get desc_highkneejack_ex =>
      '바르게 서서 양팔을 머리 위로 뻗어 준비합니다. 한쪽 무릎을 가슴 쪽으로 높이 들어 올림과 동시에, 양팔을 내려 허벅지 아래에서 손을 마주칩니다(박수). 다시 팔을 뻗으며 제자리로 돌아온 후, 발을 바꿔 반대쪽도 동일하게 진행합니다. 리듬감 있게 반복하며 복부의 힘으로 다리를 당겨 올리는 것에 집중하세요.';

  @override
  String get desc_restcardiorunning_ex =>
      '운동 사이 휴식 시간에도 몸을 완전히 멈추지 않고 가볍게 움직여주는 \'적극적 휴식\' 동작입니다. 제자리에서 발을 살짝 구르며 심박수가 급격히 떨어지는 것을 방지하고, 호흡을 깊게 들이마시고 내쉬며 다음 운동을 준비하세요. 전신에 힘을 빼고 편안하게 리듬을 타줍니다.';

  @override
  String get desc_crossovertoetouch_ex =>
      '다리를 어깨 너비보다 넓게 벌리고 서서 양팔을 옆으로 나란히 뻗습니다. 상체를 숙이며 몸통을 비틀어 한쪽 손으로 반대쪽 발끝을 터치하고, 다시 제자리로 돌아옵니다. 반대쪽도 동일하게 반복하며, 무릎을 최대한 펴서 허벅지 뒤쪽(햄스트링)과 허리 근육을 시원하게 늘려주세요.';

  @override
  String get desc_trunkkick_ex =>
      '바르게 서서 양팔을 어깨 높이로 앞으로 나란히 뻗어 준비합니다. 호흡을 내쉬며 한쪽 무릎을 가슴 쪽으로 높이 차올립니다. 이때 상체가 뒤로 젖혀지지 않도록 복부에 강하게 힘을 주어 균형을 유지하고, 다리를 내리며 반대쪽도 동일하게 반복합니다. 마치 행진하듯 리듬감 있게 움직이며 코어의 힘으로 다리를 들어 올리는 것에 집중하세요.';

  @override
  String get desc_trunkflex_ex =>
      '다리를 어깨 너비로 벌리고 서서 양손을 머리 뒤에 가볍게 댑니다. 척추를 곧게 세운 상태에서, 숨을 내쉬며 상체를 옆으로 천천히 기울여 옆구리를 구부려줍니다. 이때 엉덩이가 반대쪽으로 빠지지 않도록 하체를 단단히 고정하고, 복부의 힘으로 버티며 제자리로 돌아와 반대쪽도 동일하게 반복합니다.';

  @override
  String get cat_core => '코어 안정성 운동';

  @override
  String get cat_chin_tuck => '턱 당기기 운동';

  @override
  String get cat_neck => '목 주변 운동';

  @override
  String get cat_chest_stretch => '가슴 스트레칭';

  @override
  String get cat_thoracic_mobility => '흉추 가동성 운동';

  @override
  String get cat_shoulder_stability => '어깨 안정성 운동';

  @override
  String get cat_band_pull => '밴드 당기기';

  @override
  String get cat_lumbar_flexion => '요추 굴곡 운동';

  @override
  String get cat_lumbar_extension => '요추 신전 운동';

  @override
  String get cat_lower_body_stretch => '하체 스트레칭';

  @override
  String get cat_hip_flexion => '고관절 굴곡 운동';

  @override
  String get cat_hip_adduction => '고관절 내전 운동';

  @override
  String get cat_quadriceps => '대퇴사두근 운동';

  @override
  String get cat_iliopsoas => '장요근 운동';

  @override
  String get cat_gluteus_maximus => '대둔근 운동';

  @override
  String get cat_gluteus_medius => '중둔근 운동';

  @override
  String get cat_ankle_foot => '발목/발 운동';

  @override
  String get cat_flat_foot => '발 아치 운동';

  @override
  String get cat_quadruped => '네발기기 자세 운동';

  @override
  String get cat_bridge => '브릿지';

  @override
  String get cat_clamshell => '클램쉘';

  @override
  String get cat_plank => '플랭크';

  @override
  String get cat_lunge => '런지';

  @override
  String get cat_squat => '스쿼트';

  @override
  String get cat_deadlift => '데드리프트';

  @override
  String get cat_hip_hinge => '힙 힌지';

  @override
  String get cat_monster_walk => '몬스터워크운동';

  @override
  String get cat_kettlebell => '케틀벨';

  @override
  String get cat_wall_exercise => '벽 보조 운동';

  @override
  String get cat_diet_short_term => '단기 체중 관리 운동';

  @override
  String get ex_hip_hinge_foamroller => '힙 힌지 (폼롤러)';

  @override
  String get ex_hip_hinge_ball_pushup => '힙 힌지 (볼 푸시업)';

  @override
  String get ex_kettlebell_swing => '케틀벨 스윙';

  @override
  String get ex_deadlift_single_leg => '싱글 레그 데드리프트';

  @override
  String get ex_deadlift_wall_single_leg => '싱글 레그 데드리프트 (벽)';

  @override
  String get ex_deadlift_single_leg_fixed => '싱글 레그 데드리프트 (고정)';

  @override
  String get ex_thoracic_rot_quadruped => '흉추 회전 (네발기기)';

  @override
  String get ex_thoracic_rot_arm_open_quad => '흉추 회전 암 오픈 (네발기기)';

  @override
  String get ex_thoracic_rot_foamroller => '흉추 회전 (폼롤러)';

  @override
  String get ex_thoracic_rot_seated => '흉추 회전 (좌식)';

  @override
  String get ex_thoracic_rot_seat_open => '흉추 회전 (좌식 오픈)';

  @override
  String get ex_thoracic_rot_seat_arm_open => '흉추 회전 (좌식 암 오픈)';

  @override
  String get ex_foam_thoracic_ext => '흉추 신전 (폼롤러)';

  @override
  String get ex_thoracic_mobility_flex => '흉추 가동성 (굴곡)';

  @override
  String get ex_thoracic_mobility_elbow_flex_ext => '흉추 가동성 (팔꿈치)';

  @override
  String get ex_thoracic_mobility_arm_ext_ext => '흉추 가동성 (팔 신전)';

  @override
  String get ex_band_pull_trunk_ext => '밴드 당기기 (상체 신전)';

  @override
  String get ex_cat_camel => '캣-카멜';

  @override
  String get ex_supine_lumbar_knee_pull => '요추 굴곡 (무릎 당기기)';

  @override
  String get ex_pelvic_posterior_tilt => '골반 후방 경사';

  @override
  String get ex_trunk_flex => '상체 굴곡';

  @override
  String get ex_crossover_toe_touch => '크로스오버 토 터치';

  @override
  String get ex_foot_muscle_massage => '발바닥 마사지';

  @override
  String get ex_short_foot => '단족 운동 (Short Foot)';

  @override
  String get ex_one_leg_short_foot => '한 발 단족 운동';

  @override
  String get ex_ankle_inversion_seated_band => '발목 내번 (좌식 밴드)';

  @override
  String get ex_towel_grab => '수건 잡기';

  @override
  String get ex_band_grab => '밴드 잡기';

  @override
  String get ex_foot_rock_paper_scissors => '발가락 가위바위보';

  @override
  String get ex_band_foot_rock_paper_scissors => '밴드 발가락 가위바위보';

  @override
  String get ex_clamshell => '클램쉘';

  @override
  String get ex_clamshell_band => '클램쉘 (밴드)';

  @override
  String get ex_gmed_knee_flex_leg_up => '무릎 굽혀 다리 들기';

  @override
  String get ex_gmed_band_flex_leg_up => '밴드 무릎 굽혀 다리 들기';

  @override
  String get ex_kettlebell_squat => '케틀벨 스쿼트';

  @override
  String get ex_iliopsoas_standing_band_pull => '장요근 서서 밴드 당기기';

  @override
  String get ex_iliopsoas_kettlebell_lift => '장요근 케틀벨 리프트';

  @override
  String get ex_iliopsoas_supine_leg_raise => '장요근 누워 다리 들기';

  @override
  String get ex_iliopsoas_seated_band_pull => '장요근 앉아 밴드 당기기';

  @override
  String get ex_iliopsoas_seated_abd_band_pull => '장요근 앉아 벌려 당기기';

  @override
  String get ex_foam_hip_flex_knee_flex => '폼롤러 고관절 굴곡 (무릎 굽힘)';

  @override
  String get ex_foam_hip_flex_knee_ext => '폼롤러 고관절 굴곡 (무릎 폄)';

  @override
  String get ex_squat => '스쿼트';

  @override
  String get ex_wide_squat => '와이드 스쿼트';

  @override
  String get ex_mini_squat => '미니 스쿼트';

  @override
  String get ex_sumo_squat => '스모 스쿼트';

  @override
  String get ex_dumbbell_squat => '덤벨 스쿼트';

  @override
  String get ex_ball_squat => '짐볼 스쿼트';

  @override
  String get ex_squat_one_leg_fixed_quad => '한 발 스쿼트 (대퇴사두근)';

  @override
  String get ex_squat_one_leg_fixed_glute => '한 발 스쿼트 (둔근 집중)';

  @override
  String get ex_lumbar_ext_sphinx => '요추 신전 (스핑크스)';

  @override
  String get ex_lumbar_ext_elbow_ext => '요추 신전 (팔꿈치 폄)';

  @override
  String get ex_lumbar_ext_hand_walk => '요추 신전 (핸드 워크)';

  @override
  String get ex_lumbar_ext_chin => '요추 신전 (턱 괴기)';

  @override
  String get ex_superman => '슈퍼맨';

  @override
  String get ex_superman_one_leg => '슈퍼맨 (한 쪽)';

  @override
  String get ex_bird_dog => '버드독';

  @override
  String get ex_pelvic_anterior_tilt => '골반 전방 경사';

  @override
  String get ex_plank => '플랭크';

  @override
  String get ex_plank_half => '하프 플랭크';

  @override
  String get ex_plank_half_knee_bent => '하프 플랭크 (무릎 굽힘)';

  @override
  String get ex_side_plank => '사이드 플랭크';

  @override
  String get ex_side_plank_knee_bent_half => '사이드 플랭크 (무릎 굽힘 하프)';

  @override
  String get ex_side_plank_knee_ext_half => '사이드 플랭크 (다리 폄 하프)';

  @override
  String get ex_side_plank_knee_ext_arm_ext => '사이드 플랭크 (팔다리 폄)';

  @override
  String get ex_bridge => '브릿지';

  @override
  String get ex_bridge_one_leg => '한 발 브릿지';

  @override
  String get ex_bridge_band => '브릿지 (밴드)';

  @override
  String get ex_bridge_ball => '브릿지 (짐볼)';

  @override
  String get ex_hip_adductor_bridge_ball => '고관절 내전 브릿지 (짐볼)';

  @override
  String get ex_gmed_bridge => '중둔근 브릿지';

  @override
  String get ex_bridge_knee_ext => '브릿지 무릎 폄';

  @override
  String get ex_bridge_knee_ext_hold => '브릿지 무릎 폄 유지';

  @override
  String get ex_bridge_knee_ext_circle => '브릿지 무릎 폄 서클';

  @override
  String get ex_wall_slide => '월 슬라이드';

  @override
  String get ex_wall_arm_elev => '벽 팔 들어올리기';

  @override
  String get ex_wall_arm_elev_chin_in => '벽 팔 들어올리기 (턱 당김)';

  @override
  String get ex_wall_arm_elev_head_rot => '벽 팔 들어올리기 (머리 회전)';

  @override
  String get ex_wall_head_rot => '벽 머리 회전';

  @override
  String get ex_gmed_wall => '중둔근 벽 운동';

  @override
  String get ex_calf_stretch_wall => '종아리 스트레칭 (벽)';

  @override
  String get ex_achilles_stretch_wall => '아킬레스 스트레칭 (벽)';

  @override
  String get ex_chest_stretch_wall => '가슴 스트레칭 (벽)';

  @override
  String get ex_band_pull_apart => '밴드 풀 어파트';

  @override
  String get ex_band_pull_standing_row_1 => '밴드 스탠딩 로우 1';

  @override
  String get ex_band_pull_standing_row_2 => '밴드 스탠딩 로우 2';

  @override
  String get ex_band_face_pull => '페이스 풀';

  @override
  String get ex_band_pull_trunk_rot => '밴드 당기기 몸통 회전';

  @override
  String get ex_band_pull_quadruped => '밴드 당기기 네발기기';

  @override
  String get ex_ankle_eversion_seated_band => '발목 외번 (좌식 밴드)';

  @override
  String get ex_ankle_mobility_writing => '발목 가동성 (글씨 쓰기)';

  @override
  String get ex_ankle_mobility_band_lunge => '발목 가동성 (밴드 런지)';

  @override
  String get ex_ankle_mobility_standing_dorsi_band => '서서 발목 당기기 (밴드)';

  @override
  String get ex_ankle_mobility_plantar_band => '발목 펴기 (밴드)';

  @override
  String get ex_in_calf_raise => '내번 카프 레이즈';

  @override
  String get ex_e_calf_raise_ev => '외번 카프 레이즈';

  @override
  String get ex_calf_stretch_knee_flex => '종아리 스트레칭 (무릎 굽힘)';

  @override
  String get ex_calf_raise => '카프 레이즈';

  @override
  String get ex_heel_raise_ball => '뒤꿈치 들기 (볼)';

  @override
  String get ex_knee_flex_calf_raise => '무릎 굽혀 카프 레이즈';

  @override
  String get ex_monster_walk_side => '몬스터 워크 (사이드)';

  @override
  String get ex_monster_walk_forward => '몬스터 워크 (전진)';

  @override
  String get ex_monster_walk_stationary_forward => '몬스터 워크 (제자리 전진)';

  @override
  String get ex_neck_iso_lateral => '목 등척성 (측면)';

  @override
  String get ex_neck_iso_extension => '목 등척성 (신전)';

  @override
  String get ex_neck_iso_rotation => '목 등척성 (회전)';

  @override
  String get ex_neck_ext_range => '목 신전 가동 범위';

  @override
  String get ex_neck_rot_range => '목 회전 가동 범위';

  @override
  String get ex_suboccipital_rel_finger => '후두하근 이완 (손가락)';

  @override
  String get ex_suboccipital_rel_foamroller => '후두하근 이완 (폼롤러)';

  @override
  String get ex_scm_stretch => '흉쇄유돌근 스트레칭';

  @override
  String get ex_levator_scap_stretch => '견갑거근 스트레칭';

  @override
  String get ex_upper_trap_stretch_front => '상부 승모근 스트레칭 (앞)';

  @override
  String get ex_upper_trap_stretch_side => '상부 승모근 스트레칭 (옆)';

  @override
  String get ex_mid_scalene_stretch => '중사각근 스트레칭';

  @override
  String get ex_post_scalene_stretch => '후사각근 스트레칭';

  @override
  String get ex_ant_scalene_stretch => '전사각근 스트레칭';

  @override
  String get ex_neck_stretch_arm_open => '목 스트레칭 (팔 벌리기)';

  @override
  String get ex_neck_traction_occiput => '목 견인 (후두부)';

  @override
  String get ex_neck_traction_chin => '목 견인 (턱)';

  @override
  String get ex_mini_lunge => '미니 런지';

  @override
  String get ex_forward_lunge => '포워드 런지';

  @override
  String get ex_reverse_lunge => '리버스 런지';

  @override
  String get ex_side_lunge => '사이드 런지';

  @override
  String get ex_oblique_lunge => '오블리크 런지';

  @override
  String get ex_lunge_twist_forward => '런지 트위스트 (앞)';

  @override
  String get ex_lunge_twist_backward => '런지 트위스트 (뒤)';

  @override
  String get ex_chest_stretch_lunge => '가슴 스트레칭 (런지)';

  @override
  String get ex_glute_max_frog_lift => '대둔근 프로그 리프트';

  @override
  String get ex_prone_leg_raise => '엎드려 다리 들기';

  @override
  String get ex_glute_max_df_knee_flex_lift => '대둔근 리프트 (DF/Flex)';

  @override
  String get ex_glute_max_df_knee_ext_lift => '대둔근 리프트 (DF/Ext)';

  @override
  String get ex_glute_max_pf_knee_flex_lift => '대둔근 리프트 (PF/Flex)';

  @override
  String get ex_glute_max_pf_knee_ext_lift => '대둔근 리프트 (PF/Ext)';

  @override
  String get ex_glute_max_stand_lift => '대둔근 스탠딩 리프트';

  @override
  String get ex_quad_forward => '네발기기 전진';

  @override
  String get ex_quad_backward => '네발기기 후진';

  @override
  String get ex_scap_mo_quad_backward => '견갑골 가동성 후진';

  @override
  String get ex_quadruped_chin => '네발기기 턱 당기기';

  @override
  String get ex_quadruped_head_rot => '네발기기 머리 회전';

  @override
  String get ex_lat_stretch_quad => '광배근 스트레칭 (네발기기)';

  @override
  String get ex_rhomboid_stretch_quad => '능형근 스트레칭 (네발기기)';

  @override
  String get ex_cervical_retraction => '경추 후퇴';

  @override
  String get ex_supine_chin => '누워 턱 당기기';

  @override
  String get ex_chin_tuck_seated => '앉아 턱 당기기';

  @override
  String get ex_chin_side_lying => '옆으로 누워 턱 당기기';

  @override
  String get ex_chin_tuck_plank => '플랭크 턱 당기기';

  @override
  String get ex_supine_chin_elev => '누워 턱 들기';

  @override
  String get ex_supine_head_elev_chin => '누워 머리 들고 턱 당기기';

  @override
  String get ex_deadbug_core => '데드버그 코어 집중';

  @override
  String get ex_ball_deadbug => '짐볼 데드버그';

  @override
  String get ex_deadbug => '데드버그';

  @override
  String get ex_bicycle_crunch => '바이시클 크런치';

  @override
  String get ex_adductor_frog_stretch => '내전근 개구리 스트레칭';

  @override
  String get ex_adductor_backward_stretch => '내전근 후진 스트레칭';

  @override
  String get ex_hip_adductor_side_plank_1 => '내전근 사이드 플랭크 1';

  @override
  String get ex_hip_adductor_side_plank_2 => '내전근 사이드 플랭크 2';

  @override
  String get ex_hip_adductor_side_leg_raise => '내전근 사이드 레그 레이즈';

  @override
  String get ex_foam_hip_adduct_frog => '폼롤러 내전근 개구리';

  @override
  String get ex_hip_flexor_stretch => '고관절 굴곡근 스트레칭';

  @override
  String get ex_foam_hip_flex_stretch => '폼롤러 고관절 굴곡근 스트레칭';

  @override
  String get ex_foam_hip_rf_stretch => '폼롤러 대퇴직근 스트레칭';

  @override
  String get ex_chest_stretch_arm_lunge => '가슴 스트레칭 암 런지';

  @override
  String get ex_piriformis_stretch => '이상근 스트레칭';

  @override
  String get ex_foam_hip_relax => '폼롤러 힙 릴렉스';

  @override
  String get ex_hamstring_stretch_figure4 => '햄스트링 스트레칭 (4자)';

  @override
  String get ex_hamstring_stretch_towel => '햄스트링 스트레칭 (수건)';

  @override
  String get ex_tfl_stretch => '대퇴근막장근 스트레칭';

  @override
  String get ex_tfl_roll_release => '대퇴근막장근 롤러 이완';

  @override
  String get ex_calf_stretch_towel => '종아리 스트레칭 (수건)';

  @override
  String get ex_calf_stretch_stairs => '종아리 스트레칭 (계단)';

  @override
  String get ex_towel_knee_ext_hold => '수건 무릎 폄 유지';

  @override
  String get ex_foam_knee_ext_hold => '폼롤러 무릎 폄 유지';

  @override
  String get ex_sit_knee_up_down => '앉아 무릎 위아래';

  @override
  String get ex_sit_knee_ext => '앉아 무릎 폄';

  @override
  String get ex_sit_knee_ext_band => '앉아 무릎 폄 (밴드)';

  @override
  String get ex_side_leg_raise => '사이드 레그 레이즈';

  @override
  String get ex_gmed_knee_ext_leg_up => '무릎 펴 다리 들기';

  @override
  String get ex_gmed_band_ext_leg_up => '밴드 무릎 펴 다리 들기';

  @override
  String get ex_gmed_band_stand => '서서 중둔근 (밴드)';

  @override
  String get ex_rotator_ext_rot => '회전근개 외회전';

  @override
  String get ex_rotator_int_rot => '회전근개 내회전';

  @override
  String get ex_rotator_90abd_ext_rot => '회전근개 90도 외회전';

  @override
  String get ex_rotator_90abd_int_rot => '회전근개 90도 내회전';

  @override
  String get ex_rotator_serratus_infra => '회전근개 전거근/극하근';

  @override
  String get ex_scap_stabil_90t => '견갑골 안정화 90T';

  @override
  String get ex_scap_stabil_90w => '견갑골 안정화 90W';

  @override
  String get ex_scap_stabil_ut_inhibit => '견갑골 안정화 승모근 억제';

  @override
  String get ex_scap_stabil_ut_active => '견갑골 안정화 승모근 활성';

  @override
  String get ex_scap_retraction => '견갑골 후퇴';

  @override
  String get ex_serratus_push_plus_elbow => '전거근 푸시 플러스 (팔꿈치)';

  @override
  String get ex_serratus_push_plus => '전거근 푸시 플러스';

  @override
  String get ex_serratus_supine_push_plus_band => '누워 푸시 플러스 (밴드)';

  @override
  String get ex_serratus_supine_push_plus => '누워 푸시 플러스';

  @override
  String get ex_serratus_stand_push_plus_band => '서서 푸시 플러스 (밴드)';

  @override
  String get ex_prone_ii => '엎드려 11자';

  @override
  String get ex_prone_t => '엎드려 T자';

  @override
  String get ex_prone_w => '엎드려 W자';

  @override
  String get ex_prone_y => '엎드려 Y자';

  @override
  String get ex_shoulder_mo_flex => '어깨 가동성 굴곡';

  @override
  String get ex_shoulder_mo_abd => '어깨 가동성 외전';

  @override
  String get ex_shoulder_mo_ir => '어깨 가동성 내회전';

  @override
  String get ex_shoulder_mo_ext => '어깨 가동성 신전';

  @override
  String get ex_walking_in_place => '제자리 걷기';

  @override
  String get ex_jump_in_place => '제자리 점프';

  @override
  String get ex_jump_front_arm => '점프 앞 팔';

  @override
  String get ex_slow_burpee => '슬로우 버피';

  @override
  String get ex_fly_jack => '플라이 잭';

  @override
  String get ex_mountain_climber => '마운틴 클라이머';

  @override
  String get ex_high_knee_jack => '하이 니 잭';

  @override
  String get ex_fast_feet => '패스트 피트';

  @override
  String get ex_jumping_jack => '점핑 잭';

  @override
  String get ex_plank_leg_lift => '플랭크 레그 리프트';

  @override
  String get ex_plank_full => '플랭크';

  @override
  String get ex_lunge_jack => '런지 잭';

  @override
  String get ex_skater_hops => '스케이터 홉';

  @override
  String get ex_trunk_kick => '트렁크 킥';

  @override
  String get ex_stance_jack => '스탠스 잭';

  @override
  String get ex_torso_twist => '토르소 트위스트';

  @override
  String get ex_torso_stretch => '토르소 스트레칭';

  @override
  String get ex_hip_stretch => '고관절 스트레칭';

  @override
  String get ex_hamstring_stretch => '햄스트링 스트레칭';

  @override
  String get ex_neck_stretch => '목 스트레칭';

  @override
  String get ex_golf_lunge_trunk_rot => '골프 런지 몸통 회전';

  @override
  String get ex_golf_band_trunk_rot => '골프 밴드 몸통 회전';

  @override
  String get ex_golf_holding_band_trunk_rot => '골프 밴드 유지 회전';

  @override
  String get ex_golf_swing => '골프 스윙';

  @override
  String get ex_golf_fwd_move_trunk_rot => '골프 전진 이동 회전';

  @override
  String get ex_golf_fwd_move_swing => '골프 전진 이동 스윙';

  @override
  String get ex_golf_side_move_trunk_rot => '골프 측면 이동 회전';

  @override
  String get ex_golf_static_trunk_rot => '골프 정적 몸통 회전';

  @override
  String get ex_golf_trunk_rot_stabil => '골프 몸통 회전 안정화';

  @override
  String get ex_golf_trunk_stabil => '골프 몸통 안정화';

  @override
  String get ex_golf_foam_trunk_rot => '골프 폼롤러 몸통 회전';

  @override
  String get ex_supine_head_rot => '누워 머리 회전';

  @override
  String get ex_supine_ele_chin_rot => '누워 턱 들고 회전';

  @override
  String get ex_vmo_strengthen => '내측광근 강화';

  @override
  String get ex_ankle_mobility_seated_dorsi_band => '앉아 발목 당기기 (밴드)';

  @override
  String get ex_foam_hip_circle => '고관절 원 그리기 (폼롤러)';

  @override
  String get ex_foam_hip_one_circle => '한 발 고관절 원 그리기 (폼롤러)';

  @override
  String get ex_heel_goblet_squat => '뒤꿈치 높인 고블릿 스쿼트';

  @override
  String get ex_calf_stretch_band_pull => '종아리 스트레칭 (밴드 당기기)';

  @override
  String get ex_band_foot_rock_paper_scissors_alt => '밴드 발가락 가위바위보 (변형)';

  @override
  String get ex_hamstring_stand_knee_flex => '서서 햄스트링 무릎 굽힘';

  @override
  String get ex_hamstring_prone_knee_flex => '엎드려 햄스트링 무릎 굽힘';

  @override
  String get ex_rest_cardio_running => '휴식 유산소 (러닝)';

  @override
  String get ex_jump_soft_landing => '점프 소프트 랜딩';

  @override
  String get ex_ces => '편평한 목(일자목) 추천 운동';

  @override
  String get ex_cfs => '머리 전방 기울기(거북목) 추천 운동';

  @override
  String get ex_tes => '편평한 등 추천 운동';

  @override
  String get ex_tfs => '굽은 등 추천 운동';

  @override
  String get ex_les => '과도한 허리 아치 추천 운동';

  @override
  String get ex_lfs => '편평한 허리 추천 운동';

  @override
  String get ex_pat => '골반 전방 경사 추천 운동';

  @override
  String get ex_ppt => '골반 후방 경사 추천 운동';

  @override
  String get ex_hadds => '고관절 내전 추천 운동';

  @override
  String get ex_habds => '고관절 외전 추천 운동';

  @override
  String get ex_kval => '무릎 안쪽 쏠림 추천 운동';

  @override
  String get ex_kvar => '무릎 바깥 벌어짐 추천 운동';

  @override
  String get ex_ps => '발 내측 쏠림 추천 운동';

  @override
  String get ex_ss => '발 외측 쏠림 추천 운동';

  @override
  String get dateLabel => '날짜';

  @override
  String get value => '값';

  @override
  String get diagnosisName => '분석 항목명';

  @override
  String get pdfGenerating => '리포트 생성 중...';

  @override
  String get viewCustomExercise => '맞춤 운동 보기';

  @override
  String get m_biceps_femoris_short => '넙다리이두근 (단두)';

  @override
  String get m_tfl => '대퇴근막장근 (TFL)';

  @override
  String get m_lat_gastrocnemius => '장딴지근 (외측)';

  @override
  String get m_soleus => '가자미근';

  @override
  String get m_gluteus_med_max => '중둔근/대둔근';

  @override
  String get m_medial_hamstring => '내측 햄스트링';

  @override
  String get m_gracilis => '두덩정강근';

  @override
  String get m_sartorius => '넙다리빗근';

  @override
  String get m_popliteus => '오금근';

  @override
  String get m_biceps_femoris => '넙다리이두근';

  @override
  String get m_peroneal => '비골근 복합체';

  @override
  String get m_gluteus_medius => '중둔근';

  @override
  String get m_tibialis_ant_post => '전/후경골근';

  @override
  String get m_adductor => '내전근 복합체';

  @override
  String get m_vastus_lateralis => '외측광근';

  @override
  String get m_gluteus_maximus => '대둔근';

  @override
  String get m_vmo => '내측광근 (VMO)';

  @override
  String get m_gluteus_minimus => '소둔근';

  @override
  String get m_piriformis => '이상근';

  @override
  String get m_rectus_abdominis => '복직근';

  @override
  String get m_ext_oblique => '외복사근';

  @override
  String get m_hip_flexor => '고관절 굴곡근 복합체';

  @override
  String get m_gastrocnemius => '장딴지근';

  @override
  String get m_core_stabilizers => '심부 코어 안정화 근육';

  @override
  String get m_erector_spinae => '척추기립근';

  @override
  String get m_hamstrings => '햄스트링';

  @override
  String get m_latissimus_dorsi => '광배근';

  @override
  String get m_teres_major => '대원근';

  @override
  String get m_pectoralis => '대/소흉근';

  @override
  String get m_mid_low_trapezius => '중/하부 승모근';

  @override
  String get m_rhomboids => '능형근';

  @override
  String get m_rotator_cuff => '회전근개';

  @override
  String get m_ant_tibialis => '전경골근';

  @override
  String get ex_golf_xfactor => 'X-팩터 개선 운동';

  @override
  String get ex_golf_thoracic => '흉추 가동성(어깨 회전) 운동';

  @override
  String get ex_golf_pelvic => '골반 회전 운동';

  @override
  String get ex_golf_sway => '스웨이/슬라이드 교정';

  @override
  String get ex_golf_spine => '척추 각도 유지 운동';

  @override
  String get ex_golf_head => '머리/경추 안정화 운동';

  @override
  String get ex_golf_lower => '하체/무릎 안정화 운동';

  @override
  String get golfExcellentSwing => '훌륭한 스윙입니다!';

  @override
  String get golfPhaseFollowThroughShort => '팔로우\n스루';

  @override
  String get golfPhaseTakeawayShort => '테이크\n어웨이';

  @override
  String get golfPhaseBackswingShort => '백\n스윙';

  @override
  String get golfPhaseDownswingShort => '다운\n스윙';

  @override
  String get premiumRequired => '프리미엄 기능';

  @override
  String get premiumContentDesc => '이 기능을 사용하려면 구독이 필요합니다.';

  @override
  String get subscribeNow => '구독하여 모든 기능 열기';

  @override
  String get restorePurchase => '구매 복원';

  @override
  String get subscriptionActive => '프리미엄 사용자입니다.';

  @override
  String get lockedFeature => '잠금';

  @override
  String get diyExerciseCreationTitle => '나만의 운동 만들기';

  @override
  String get exerciseTitleLabel => '운동 제목';

  @override
  String get exerciseTitleHint => '운동 제목을 입력하세요';

  @override
  String get exerciseDescriptionLabel => '설명 (음성 가이드)';

  @override
  String get exerciseDescriptionHint =>
      '운동 중에 읽어줄 안내 텍스트를 입력하세요.\n예: 허리를 곧게 펴고 천천히 내려가세요.';

  @override
  String get editExerciseTitle => '운동 편집';

  @override
  String get youtubeLinkLabel => 'YouTube 링크 (선택 사항)';

  @override
  String get loadButton => '불러오기';

  @override
  String get sttUnavailable => '음성 인식을 사용할 수 없습니다.';

  @override
  String get sttPermissionError => '음성 인식 권한이 없거나 지원되지 않습니다.';

  @override
  String get voiceInputTooltip => '음성 입력';

  @override
  String get invalidYoutubeUrl => '유효하지 않은 YouTube 링크입니다.';

  @override
  String get diyInputError => '제목을 입력하고 동영상을 선택해주세요.';

  @override
  String get diyDefaultDescription => '사용자 맞춤형 운동 설명';

  @override
  String get selectVideoPrompt => '화면을 터치하여 동영상을 선택하세요';

  @override
  String get checkResult => '결과 확인';

  @override
  String get retake => '재촬영';

  @override
  String get photocomplete => '완료';

  @override
  String get levelAligned => '수평 맞음';

  @override
  String get levelNotAligned => '수평 어긋남';

  @override
  String get heightLabel => '신장';

  @override
  String get editLandmarks => '측정 포인트 편집';

  @override
  String get landmarkEditInstructions =>
      '점이나 텍스트를 드래그하여 조절하세요.\n십자키로 이동, 버튼으로 확대/축소 가능합니다.';

  @override
  String get selectAnalysisMode => '분석 모드 선택';

  @override
  String get analysisModeDesc => '세부 조정 모드와 빠른 분석 모드 중 선택하세요.';

  @override
  String get quickAnalysis => '빠른 분석';

  @override
  String get redDotCorrection => '포인트 세부 조정';

  @override
  String get noPoseDetected => '포즈를 인식할 수 없습니다.';

  @override
  String get videoCameraAnalysisError => '동영상 분석 오류';

  @override
  String get filterEye => '눈';

  @override
  String get filterNose => '코';

  @override
  String get filterMouth => '입';

  @override
  String get filterEar => '귀';

  @override
  String get filterFinger => '손끝';

  @override
  String get filterUpperBody => '상체';

  @override
  String get filterLowerBody => '하체';

  @override
  String get filterLeft => '왼쪽';

  @override
  String get filterRight => '오른쪽';

  @override
  String get asymmetry => '비대칭';

  @override
  String get isHigher => '가 더 높음';

  @override
  String get savedToGallery => '갤러리에 저장되었습니다';

  @override
  String get descMildCFS =>
      '머리가 약간 앞으로 나와 있어 목 주변에 부담을 줄 수 있습니다. 바른 자세 습관과 스트레칭이 권장됩니다.';

  @override
  String get mild => '주의';

  @override
  String get levelNotAlignedGallerySkip => '수평이 맞지 않아 이미지가 갤러리에 저장되지 않았습니다.';

  @override
  String get psisDescription => 'PSIS (후상장골극)';

  @override
  String get asisDescription => 'ASIS (전상장골극)';

  @override
  String get addPelvisPoint => '골반 포인트 추가';

  @override
  String touchLocationMessage(Object point) {
    return '$point의 위치를 터치하세요.';
  }

  @override
  String pointSetMessage(Object point) {
    return '$point 설정 완료.';
  }

  @override
  String touchScreenMessage(Object point) {
    return '화면에서 $point 위치를 터치하세요.';
  }

  @override
  String get officialYoutube => 'HPE 공식 유튜브';

  @override
  String get privacyPolicy => 'HPE 개인정보 처리방침';

  @override
  String get termsConditions => '이용약관';

  @override
  String get instructionPrecaution7 =>
      '7. 주의: 포인트 조정 중에 자르기 버튼을 누르지 마세요. 좌표가 틀어질 수 있습니다.';

  @override
  String get actionConfirmStart => '확인 및 시작';

  @override
  String get actionDoNotShowAgain => '다시 보지 않기';

  @override
  String get postureTypeTitle => '전신 자세 유형 (측면)';

  @override
  String get typeSwayBack => '스웨이백 패턴 (Sway-Back)';

  @override
  String get typeFlatBack => '플랫백 패턴 (Flat-Back)';

  @override
  String get typeKyphosisLordosis => '라운드백-아치형 패턴 (Round-Arched)';

  @override
  String get typeMilitary => '밀리터리 패턴 (Military)';

  @override
  String get typeNormal => '정상적인 측면 정렬';

  @override
  String get descSwayBack => '골반이 발보다 앞으로 밀려 있고, 허리는 편평하며 등 상부는 둥근 자세입니다.';

  @override
  String get descFlatBack => '허리의 자연스러운 곡선이 소실된 상태입니다. 충격 흡수 능력이 낮아질 수 있습니다.';

  @override
  String get descKyphosisLordosis => '등 상부의 굽음과 허리의 꺾임이 모두 두드러지는 자세입니다.';

  @override
  String get descMilitary => '가슴을 과하게 펴고 허리 아치가 깊은 상태입니다. 허리 근육의 긴장도가 높습니다.';

  @override
  String get upperBack => '등 상부';

  @override
  String get waist => '허리';

  @override
  String get analysisStandards => '분석 판단 기준';

  @override
  String get staticAnalysis => '정적 자세';

  @override
  String get squatAnalysis => '오버헤드 스쿼트';

  @override
  String get specialAnalysis => '특수 평가';

  @override
  String get standardItem => '항목';

  @override
  String get standardCriteria => '기준';

  @override
  String get standardCondition => '상태 및 결과';

  @override
  String get swayRatio => '체중 이동 비율';

  @override
  String get newVersionAvailable => '새로운 버전이 있습니다';

  @override
  String get updateRequiredMessage => '더 원활한 서비스를 위해\n최신 버전으로 업데이트해 주세요.';

  @override
  String get goToStore => 'Google Play 스토어로 이동';

  @override
  String get tkaNormalTitle => '등 상부 정렬';

  @override
  String get llaNormalTitle => '허리 정렬';

  @override
  String get ptaNormalTitle => '골반 기울기';

  @override
  String get kneeAlignmentTitle => '무릎 정렬';

  @override
  String get ohsaHipFlexionDepth => '스쿼트 깊이';

  @override
  String get ohsaDepthInsufficient => '깊이 부족';

  @override
  String get ohsaDorsiflexionLeft => '좌측 발목 배측굴곡';

  @override
  String get ohsaDorsiflexionRight => '우측 발목 배측굴곡';

  @override
  String get ohsaDorsiflexionNormal => '15° 이상';

  @override
  String get ohsaMobilityLacking => '가동성 부족(들림)';

  @override
  String get ohsaKneeAlignmentLeft => '좌측 무릎 정렬(정면)';

  @override
  String get ohsaKneeAlignmentRight => '우측 무릎 정렬(정면)';

  @override
  String get ohsaTorsoTibiaDiff => '상체-정강이 평행도 차이';

  @override
  String get ohsaTorsoExcessiveLean => '상체 과도 숙여짐';

  @override
  String get ohsaWeightShift => '비대칭 체중 이동(골반)';

  @override
  String get ohsaWeightShiftLeft => '좌측 체중 쏠림';

  @override
  String get ohsaWeightShiftRight => '우측 체중 쏠림';

  @override
  String get ohsaShoulderFlexion => '어깨 굽힘각도';

  @override
  String get ohsaArmsFallForward => '팔 앞으로 떨어짐';

  @override
  String get under10Degrees => '5° 미만';

  @override
  String get ohsaDetailedMetrics => '상세 측정 지표 (OHSA 기준)';

  @override
  String get statusNotMeasurable => '측정 불가';

  @override
  String get desktopServerConnected => '서버 연결됨';

  @override
  String get desktopServerDisconnected => '서버 미연결';

  @override
  String get desktopServerOn => '서버 연결';

  @override
  String get desktopServerOff => '서버 끊김';

  @override
  String get desktopServerGuide =>
      '실행: cd server && uvicorn main:app --host 127.0.0.1 --port 8001';

  @override
  String get desktopLoadFileHint => '오른쪽 패널의 버튼을 클릭하여 파일을 로드하세요';

  @override
  String get desktopAnalyzing => '분석 중...';

  @override
  String get desktopAngleMeasurements => '각도 측정값';

  @override
  String get desktopViewType => '뷰 타입';

  @override
  String get desktopFront => '정면';

  @override
  String get desktopAngle => '각도';

  @override
  String get desktopValue => '값';

  @override
  String get desktopHowToUse => '사용 방법';

  @override
  String get desktopHowToUseStep1 => '1. 이미지 파일을 선택하세요 (오른쪽 패널)';

  @override
  String get desktopHowToUseStep2 => '2. \'분석 시작\' 버튼을 클릭하여 포즈를 감지합니다';

  @override
  String get desktopHowToUseStep3 => '3. 랜드마크를 드래그하여 위치를 보정합니다';

  @override
  String get desktopHowToUseStep4 => '4. 각도가 실시간으로 재계산됩니다';

  @override
  String get ok => '확인';

  @override
  String get keyframeGenerationFailed => '키프레임 생성 경고';

  @override
  String get keyframeGenerationFailedMessage =>
      '일부 키프레임 이미지를 정상적으로 생성하지 못했습니다.';

  @override
  String get licenseLoginButton => '로그인';

  @override
  String get licenseSignupButton => '회원가입';

  @override
  String get licenseName => '이름';

  @override
  String get licenseEmail => '이메일';

  @override
  String get licensePassword => '비밀번호';

  @override
  String get licenseConfirmPassword => '비밀번호 확인';

  @override
  String get licenseNameRequired => '이름을 입력해주세요.';

  @override
  String get licenseEmailRequired => '이메일을 입력해주세요.';

  @override
  String get licenseEmailInvalid => '유효한 이메일을 입력해주세요.';

  @override
  String get licensePasswordRequired => '비밀번호를 입력해주세요.';

  @override
  String get licensePasswordTooShort => '비밀번호는 6자 이상이어야 합니다.';

  @override
  String get licensePasswordMismatch => '비밀번호가 일치하지 않습니다.';

  @override
  String get licenseNoAccount => '계정이 없으신가요?';

  @override
  String get licenseHasAccount => '이미 계정이 있으신가요?';

  @override
  String get licenseForgotPassword => '비밀번호를 잊으셨나요?';

  @override
  String get licenseResetDescription => '가입한 이메일을 입력하면 비밀번호 재설정 링크를 보내드립니다.';

  @override
  String get licenseResetButton => '재설정 링크 보내기';

  @override
  String get licenseResetSent => '비밀번호 재설정 이메일이 발송되었습니다.';

  @override
  String get licenseInvalidCredentials => '이메일 또는 비밀번호가 올바르지 않습니다.';

  @override
  String get licenseEmailExists => '이미 가입된 이메일입니다.';

  @override
  String get licenseNetworkError => '네트워크 연결을 확인해주세요.';

  @override
  String get licenseAccountDisabled => '비활성화된 계정입니다. 관리자에게 문의하세요.';

  @override
  String get licenseServerError => '서버 오류가 발생했습니다. 잠시 후 다시 시도해주세요.';

  @override
  String get licenseUnknownError => '알 수 없는 오류가 발생했습니다.';

  @override
  String get licenseTrialActive => '무료체험 중';

  @override
  String get licenseActive => '라이선스 활성화됨';

  @override
  String get licenseDaysLeft => '일 남음';

  @override
  String get licensePlan => '플랜';

  @override
  String get licenseManage => '구독 관리';

  @override
  String get licenseLogout => '로그아웃';

  @override
  String get licenseLogoutConfirm => '로그아웃하시겠습니까? 다시 로그인해야 앱을 사용할 수 있습니다.';
}
