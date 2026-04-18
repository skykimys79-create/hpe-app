// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'HPE';

  @override
  String get language => '言語';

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
  String get headNeck => '頭と首';

  @override
  String get pelvisLeg => '骨盤と脚';

  @override
  String get scoliosis => '背骨のバランス';

  @override
  String get movement => '動作';

  @override
  String get advice => 'アドバイス';

  @override
  String get webTitle => 'AIによる姿勢・体型分析';

  @override
  String get webSubtitle =>
      'ML Kitを活用して、スマホ首（ストレートネック）、背骨のバランス、歩行パターンを精密に分析し、パーソナライズされた運動の推奨を受けられます。';

  @override
  String get downloadOnAndroid => 'Google Playで手に入れよう';

  @override
  String get downloadOnIOS => 'App Storeからダウンロード';

  @override
  String get featureGait => '歩行分析';

  @override
  String get featureGolf => 'ゴルフスイング分析';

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
  String get unknown => '不明';

  @override
  String errorUnsupportedAnalysisType(String type) {
    return '\'$type\' タイプの結果画面を開けません。';
  }

  @override
  String get saveToDevice => '端末に保存';

  @override
  String pdfSaved(String path) {
    return 'PDFを保存しました:\n$path';
  }

  @override
  String pdfSaveFailed(String error) {
    return 'PDF保存失敗: $error';
  }

  @override
  String get labelName => '名前';

  @override
  String get labelGender => '性別';

  @override
  String get labelAnalysisType => '分析項目';

  @override
  String get labelDate => '日付';

  @override
  String get golfAnalysisTitle => 'ゴルフ分析';

  @override
  String get postureAnalysisTitle => '姿勢分析';

  @override
  String get genderMale => '男性';

  @override
  String get genderFemale => '女性';

  @override
  String get postureAnalysis => '姿勢分析';

  @override
  String get headAndNeck => '頭と首';

  @override
  String get pelvisAndLegs => '骨盤と脚の分析';

  @override
  String get scoliosisAnalysis => '背骨のバランス分析';

  @override
  String get overheadSquat => 'オーバーヘッドスクワット';

  @override
  String get slrTest => '下肢挙上テスト (SLR)';

  @override
  String get slsAnalysis => '片足立ち分析 (SLS)';

  @override
  String get movementAnalysis => '動作分析';

  @override
  String get gaitAnalysis => '歩行分析';

  @override
  String get analysisHipleg => '股関節と脚の分析';

  @override
  String get analysisPosture => '姿勢分析';

  @override
  String get analysisHeadNeck => '頭と首の分析';

  @override
  String get analysisSpine => '背骨と骨盤の分析';

  @override
  String get analysisScoliosis => '背骨のバランス分析';

  @override
  String get analysisOverheadSquat => 'オーバーヘッドスクワット分析';

  @override
  String get analysisMovement => '動作分析';

  @override
  String get analysisGait => '歩行分析';

  @override
  String get analysisGolf => 'ゴルフ分析';

  @override
  String get exercise => '運動';

  @override
  String get exerciseAdvice => 'おすすめルーティン';

  @override
  String get home => 'ホーム';

  @override
  String get restcount => '休憩回数';

  @override
  String get exercisecount => '運動回数';

  @override
  String get title => 'タイトル';

  @override
  String get report => '結果レポート';

  @override
  String get counseling => '相談';

  @override
  String get settings => '設定';

  @override
  String get update => 'アップデート';

  @override
  String get reportScreenTitle => '結果レポート';

  @override
  String get counselingScreenTitle => '相談を送る';

  @override
  String get settingsScreenTitle => '設定';

  @override
  String get updateScreenTitle => 'アップデート';

  @override
  String get deviceSettings => '端末設定';

  @override
  String get measurementManual => '測定マニュアル';

  @override
  String get appInformation => '注意事項・アプリ情報';

  @override
  String get deleteReport => 'レポート削除';

  @override
  String get cancel => 'キャンセル';

  @override
  String get deleteSelectedItems => '選択項目を削除';

  @override
  String get deleteConfirmation => '削除の確認';

  @override
  String deleteConfirmationMessage(int count) {
    return '$count件のレポートを削除してもよろしいですか？';
  }

  @override
  String get delete => '削除';

  @override
  String reportsDeleted(int count) {
    return '$count件のレポートが削除されました。';
  }

  @override
  String get noSavedReports => '保存されたレポートはありません。';

  @override
  String errorOccurred(String error) {
    return 'エラーが発生しました: $error';
  }

  @override
  String pdfOpenError(String message) {
    return '結果ビューアを開けません: $message';
  }

  @override
  String get pdfNotFoundError => '結果ファイルが見つかりません。削除された可能性があります。';

  @override
  String get enterInquiryTitle => 'お問い合わせの件名を入力してください。';

  @override
  String get content => '内容';

  @override
  String get enterInquiryContent => 'お問い合わせの内容を入力してください。';

  @override
  String get send => '送信';

  @override
  String get fillAllFields => '件名と内容の両方を入力してください。';

  @override
  String get emailAppError => 'メールアプリを開けません。端末にメールアプリがインストールされているか確認してください。';

  @override
  String get latestVersion => '最新バージョンを使用中です';

  @override
  String currentVersion(String version) {
    return '現在のバージョン: $version';
  }

  @override
  String get whatsNew => '新機能';

  @override
  String get releaseDate => 'v1.0.0 (2026/01/23)';

  @override
  String get releaseNotes =>
      '- 正式サービスが開始されました。\n- 次回のアップデートでは、肘、手、足の姿勢改善運動が追加される予定です。';

  @override
  String get selectVideo => '動画を選択';

  @override
  String get takeVideoWithCamera => 'カメラで動画を撮影';

  @override
  String get selectVideoFromGallery => 'ギャラリーから動画を選択';

  @override
  String get videoAnalysisFailed => '動画内の姿勢を分析できませんでした。';

  @override
  String videoAnalysisError(String error) {
    return '動画分析エラー: $error';
  }

  @override
  String get pleaseAnalyzeAtLeastOneVideo => '少なくとも1つの動画を分析してください。';

  @override
  String get reportInfoInputTitle => 'レポート情報';

  @override
  String get nameLabel => '名前';

  @override
  String get pleaseEnterName => '名前を入力してください。';

  @override
  String get sexLabel => '性別';

  @override
  String get male => '男性';

  @override
  String get female => '女性';

  @override
  String get createPdf => '結果を作成';

  @override
  String pdfCreationError(String error) {
    return '結果作成失敗: $error';
  }

  @override
  String get touchToSelectVideo => '画面をタッチして動画を選択';

  @override
  String get touchToSelectGaitVideo => '画面をタッチして歩行動画を選択';

  @override
  String get editAndAnalyzeImage => '画像編集・分析';

  @override
  String get complete => '完了';

  @override
  String get cropImage => '切り抜き';

  @override
  String get faceNotFound => '顔が見つかりません。';

  @override
  String get poseNotFound => '姿勢を認識できませんでした。';

  @override
  String get analysisDiagnosisResult => '分析診断結果';

  @override
  String get allAnglesNormal => 'すべての身体角度が正常範囲内です。';

  @override
  String get confirm => '確認';

  @override
  String get crop => '切り抜き';

  @override
  String get removeBackground => '背景削除';

  @override
  String get blurFace => '顔ぼかし';

  @override
  String get startAnalysis => '分析開始';

  @override
  String pdfViewerError(String message) {
    return '結果ビューアを開けません: $message';
  }

  @override
  String cameraErrorPhoto(String error) {
    return '写真撮影失敗: $error';
  }

  @override
  String cameraErrorVideoStart(String error) {
    return '動画録画開始失敗: $error';
  }

  @override
  String cameraErrorVideoStop(String error) {
    return '動画保存失敗: $error';
  }

  @override
  String get levelCorrect => '水平です';

  @override
  String get recording => '録画中';

  @override
  String get pleaseCompleteAllAnalyses => 'すべての姿勢分析を完了してください。';

  @override
  String get selectImage => '画像を選択';

  @override
  String get takePhotoWithCamera => 'カメラで写真を撮る';

  @override
  String get selectFromGallery => 'ギャラリーから選択';

  @override
  String get touchToStart => '画面をタッチ';

  @override
  String get recommendedExercises => '推奨運動';

  @override
  String get completeAnalysisForRecommendations =>
      '先に姿勢分析を完了してください。\n結果に基づいてカスタマイズされた運動が推奨されます。';

  @override
  String get cfsLabel => '頭部前方突出 (スマホ首)';

  @override
  String get cesLabel => 'ストレートネック';

  @override
  String get crsLabel => '首の回旋';

  @override
  String get tfsLabel => '猫背';

  @override
  String get tesLabel => '平背 (上部)';

  @override
  String get lfsLabel => '平背 (下部)';

  @override
  String get lesLabel => '反り腰';

  @override
  String get lumbarDisc => '腰の違和感';

  @override
  String get patLabel => '骨盤前傾';

  @override
  String get pptLabel => '骨盤後傾';

  @override
  String get kvalLabel => 'X脚';

  @override
  String get kvarLabel => 'O脚';

  @override
  String get kneepain => '膝の痛み';

  @override
  String get psLabel => '扁平足 (回内)';

  @override
  String get ssLabel => 'ハイアーチ (回外)';

  @override
  String get idsLabel => '足首の硬さ';

  @override
  String get habdsLabel => '股関節外転';

  @override
  String get haddsLabel => '股関節内転';

  @override
  String get sisLabel => 'つまり感 (インピンジメント)';

  @override
  String get mypage => 'マイページ';

  @override
  String get mypageExerciseTitle => 'マイエクササイズ';

  @override
  String get addExercisePrompt => '運動を追加してください。';

  @override
  String get searchExerciseHint => '運動を検索...';

  @override
  String get exerciseAlreadyAdded => '既に追加された運動です。';

  @override
  String get appSettingsTitle => 'アプリ設定';

  @override
  String get autoNavigateSettingTitle => '完了時に次の運動へ自動移行';

  @override
  String get autoNavigateEnabledSubtitle => '完了すると自動的に次の運動へ進みます。';

  @override
  String get autoNavigateDisabledSubtitle => '完了後「次のステップ」ボタンを押して手動で進みます。';

  @override
  String get nextStageButton => '次のステップ';

  @override
  String get allExercisesCompleted => 'すべての運動が完了しました！';

  @override
  String get stopExercise => '中止';

  @override
  String get consultation => '相談';

  @override
  String get analyzingMessage => '分析中です... 約1分ほどかかります';

  @override
  String get instructionTitle => '「HPE」アプリ利用ガイド';

  @override
  String get instructionIntro =>
      'Human Position Evaluationアプリをご利用いただきありがとうございます。\n\n当アプリは最新の人工知能(AI)技術を活用して、あなたの姿勢を精密に分析し、健康的な身体バランスを取り戻すお手伝いをするスマート姿勢分析ソリューションです。複雑な機器なしでスマートフォンの写真1枚から始まる手軽な分析を通じて、自分の身体の不均衡を直感的に把握し、個人に合わせた運動アドバイスまで受け取ってください。';

  @override
  String get instructionFeaturesTitle => '主な機能紹介';

  @override
  String get instructionFeaturesIntro => '当アプリはユーザーの多様なニーズに合わせた精密分析機能を提供します。';

  @override
  String get instructionFeaturePosture =>
      '* 姿勢分析: 正面、側面、背面など頭から足先まで全身のバランスを総合的に分析します。';

  @override
  String get instructionFeatureHeadNeck =>
      '* 頭と首の分析: 現代人に多いスマホ首、ストレートネックなど首の整列問題を重点的に分析します。';

  @override
  String get instructionFeaturePelvisLegs =>
      '* 骨盤と脚の分析: 骨盤の傾き、脚のライン（O脚/X脚）など下半身の不均衡を分析します。';

  @override
  String get instructionFeatureScoliosis =>
      '* 背骨のバランス分析: 簡単な動作を通じて背骨の左右バランスとゆがみの可能性を確認するスクリーニング検査を提供します。';

  @override
  String get instructionFeatureReport =>
      '* 結果レポート: すべての分析結果は詳細な説明と数値が含まれた結果ファイルとして提供され、いつでも確認して変化を追跡できます。';

  @override
  String get instructionFeatureAdvice =>
      '* 運動アドバイス: 分析結果に基づき、ユーザーに今必要なカスタマイズされた運動ガイドを推奨します。';

  @override
  String get instructionHowToUseTitle => 'アプリの使い方（ステップガイド）';

  @override
  String get instructionStep1Title => '1. 分析メニュー選択';

  @override
  String get instructionStep1Desc => 'ホーム画面から分析したい部位（例：「姿勢分析」）を選択します。';

  @override
  String get instructionStep2Title => '2. 撮影準備 & 写真選択';

  @override
  String get instructionStep2Desc =>
      '画面中央のカメラアイコンをタッチして`カメラで写真を撮る`または`ギャラリーから選択`を行います。正確な分析のために、下の「注意事項」ページの撮影ガイドを参考にしてください。';

  @override
  String get instructionStep3Title => '3. 画像編集（オプション）';

  @override
  String get instructionStep3Desc =>
      '撮影された写真が画面に表示されたら、右側のツールバーを使って画像を編集できます。`切り抜き`ツールで全身が入るように調整し、必要に応じて`背景削除`、`顔ぼかし`機能を活用してください。';

  @override
  String get instructionStep4Title => '4. 分析実行 & 結果確認';

  @override
  String get instructionStep4Desc =>
      '`分析`（魔法の杖アイコン）ボタンを押すとAIが姿勢を分析します。分析が完了すると診断結果がポップアップで表示されます。';

  @override
  String get instructionStep5Title => '5. 結果レポート作成';

  @override
  String get instructionStep5Desc =>
      '該当する分析メニューのすべての撮影（例：正面、背面、側面）を完了すると、下部の`結果ロゴ`ボタンが有効になります。ボタンを押してすべての測定値と診断結果が含まれた詳細レポートを確認・保存してください。';

  @override
  String get instructionPrecautionsTitle => '正確な分析のための注意事項';

  @override
  String get instructionPrecautionsIntro =>
      'AI分析の精度は写真の品質に大きく影響されます。最良の結果を得るために以下のガイドに従ってください。';

  @override
  String get instructionPrecautionsClothing =>
      '1. 服装: 身体のラインがよく見えるフィットした服を着用してください。ゆったりした服は関節の位置を隠し、分析精度を低下させる可能性があります。';

  @override
  String get instructionPrecautionsBackground =>
      '2. 背景: 物や模様のない、すっきりとした明るい色の壁を背景に撮影するのが最適です。';

  @override
  String get instructionPrecautionsLighting =>
      '3. 照明: 影が全身を覆わないよう、明るく均一な照明環境で撮影してください。';

  @override
  String get instructionPrecautionsPose =>
      '4. 姿勢: 無理に良い姿勢をとろうとせず、普段通り最も楽で自然な状態で立ってください。';

  @override
  String get instructionPrecautionsAngle =>
      '5. 角度: カメラは身体の中央の高さに合わせてください。正/背面撮影時は体がねじれないように、側面撮影時はカメラと体が正確に90度になるようにしてください。';

  @override
  String get instructionPrecautionsFullBody =>
      '6. 全身撮影: 頭の先から足先まで、身体全体が写真フレーム内に収まっている必要があります。';

  @override
  String get instructionDisclaimerTitle => '重要な注意事項および免責事項';

  @override
  String get instructionDisclaimerMedicalTitle => '1. 医学的限界';

  @override
  String get instructionDisclaimerMedical1 =>
      '* 本アプリは健康管理のための**補助的なウェルネスツール**であり、医療機器ではありません。';

  @override
  String get instructionDisclaimerMedical2 =>
      '* アプリが提供する分析結果および情報は参考用であり、専門的な医学的診断に代わるものではありません。';

  @override
  String get instructionDisclaimerMedical3 => '• より詳細な評価が必要な場合は、専門家にご相談ください。';

  @override
  String get instructionDisclaimerTechnicalTitle => '2. 技術的限界';

  @override
  String get instructionDisclaimerTechnical1 =>
      '* 分析結果はAI姿勢推定技術に基づいており、撮影環境（照明、背景、服装）、カメラ角度などによって精度が異なる場合があります。';

  @override
  String get instructionDisclaimerTechnical2 => '* 計算された角度には若干の誤差が生じる場合があります。';

  @override
  String get instructionDisclaimerExerciseTitle => '3. 運動時の注意事項';

  @override
  String get instructionDisclaimerExercise1 =>
      '* 推奨される運動は一般的なガイドであり、個人の身体状態によって効果が異なる場合があります。';

  @override
  String get instructionDisclaimerExercise2 =>
      '* 運動中に痛みや不快感を感じた場合は直ちに中止し、専門家のアドバイスを求めてください。';

  @override
  String get instructionDisclaimerSupportTitle => '4. お問い合わせとサポート';

  @override
  String get instructionDisclaimerSupportDesc =>
      'アプリ使用中にご質問がある場合や専門的なアドバイスが必要な場合は、下部メニューの**`相談`**機能を利用してお問い合わせ内容をお送りください。';

  @override
  String get instructionOutro =>
      'Human Position Evaluationアプリと共に、健康的な姿勢を取り戻せることを願っています。';

  @override
  String get measurementManualContent =>
      '## 1. 静的姿勢分析 (身体の整列)\n\n<水平バランス>\n- 口元のバランス (NMA) : 顔の左右対称性と傾きをチェック\n- 目の高さ : 両目の水平バランス (首の傾きチェック)\n- 耳の高さ : 両耳の高さチェック (首の整列)\n- 肩の高さ : 左右の肩の高さの違いをチェック\n- 腰の高さ : 骨盤バランスチェック (脚長差/骨盤の傾き)\n- 膝の高さ : 膝中心の水平整列\n- 足首の高さ : 足首の水平整列\n\n<垂直整列>\n- 踵の角度 (AHA) : 踵の垂直整列 (回内/回外チェック)\n- 頭部の傾き (HNA) : 中心線に対する頭の整列\n\n<関節角度と整列>\n- 運搬角 (WESA) : 肘における腕の自然な角度\n- 肩-腰整列 (ESHA) : 上半身の姿勢ライン\n- 胴体の傾き (SHKA) : 側面から見た上半身の傾き\n- 脚の整列 (KVA) : 膝の整列チェック (O脚/X脚パターン)\n- Q角 : 骨盤-膝-すねの角度 (膝の安定性指標)\n- 足首角度 (KAFA) : 膝に対する足の整列\n\n<側面プロファイル (背骨のカーブ)>\n- 頭部前方突出 (CVA) : 「スマホ首」チェック (肩に対する頭の位置)\n- 首のカーブ (C-Curve) : 首の自然なカーブ (ストレートネックチェック)\n- 上背部のカーブ (胸椎) : 背中上部の丸まり (猫背チェック)\n- 下背部のカーブ (腰椎) : 腰のカーブ (反り腰/平背)\n- 骨盤傾斜 (PTA) : 骨盤の前傾 (前) または後傾 (後)\n\n<背骨のバランス・スクリーニング>\n- 背骨のバランス : 左右の身体角度を比較して推定\n\n---\n\n## 2. 歩行分析 (歩き方のパターン)\n\n<主要歩行フェーズ>\n- 踵着地 (Heel Contact) : 踵がどう着地するか (衝撃吸収)\n- 立脚中期 (Mid Stance) : 片足バランス時の安定性\n- 蹴り出し (Push Off) : つま先を使って前に進む力\n- 遊脚期 (Leg Swing) : 空中での脚の動き\n\n<パフォーマンス指標>\n- 足の向き (FPA) : 内股 (In-toeing) または ガニ股 (Out-toeing)\n- 歩幅 (Step Length) : 片足の一歩の距離\n- ストライド長 (Stride Length) : 1歩行サイクルの距離 (右+左)\n- 歩行速度 : 歩くペース (m/s)\n\n---\n\n## 3. ゴルフスイング分析\n\n<スイングフェーズ>\n- アドレス : 構えの姿勢\n- トップ : バックスイングの頂点\n- インパクト : ボールを打つ瞬間\n- フィニッシュ : フォロースルーとバランス\n\n<パフォーマンス指標>\n- Xファクター : 肩と腰の捻転差 (コアパワー)\n- スウェイ (Sway) : バックスイング中の過度な腰の横移動\n- スライド (Slide) : ダウンスイング中の過度な腰の横滑り\n- リバーススパインアングル : トップでの背骨の危険な逆反り\n- ポスチャーリテンション : スイングを通じた背骨角度の維持\n\n---\n\n## 4. 下肢挙上柔軟性テスト (SLR)\n\n<テスト概要>\n- 仰向けになり、脚を持ち上げてハムストリングの柔軟性と腰の健康を評価\n\n<可動域ガイド>\n- 0° ~ 30° : 股関節可動域制限 (股関節の硬さの可能性)\n- 30° ~ 70° : 神経緊張 (神経過敏または椎間板圧迫の可能性)\n- 70°+ : 良好な柔軟性 (ただしハムストリングの硬さは残る場合あり)';

  @override
  String get autoStartExerciseTitle => '運動自動スタート';

  @override
  String get autoStartExerciseSubtitle => '開始時および次のステップへ移動時に設定時間分休憩します。';

  @override
  String get workoutTimeOptionsTitle => 'ワークアウト時間オプション設定';

  @override
  String get workoutTimeOptionsSubtitle => '運動画面に表示する時間オプションを選択してください。';

  @override
  String get workoutRepsOptionsTitle => 'ワークアウト回数/セットオプション設定';

  @override
  String get workoutRepsOptionsSubtitle => '運動画面に表示する回数/セットオプションを選択してください。';

  @override
  String get restDurationTitle => '休憩時間設定 (最大20秒)';

  @override
  String restDurationSubtitle(int duration) {
    return '開始/次へ進む前の休憩: $duration秒';
  }

  @override
  String get repIntervalTitle => '反復間隔設定 (1-3秒)';

  @override
  String repIntervalSubtitle(int interval) {
    return '音声ガイド間隔: $interval秒';
  }

  @override
  String get autoStartWorkoutTitle => '基本ワークアウト自動スタート';

  @override
  String get autoStartWorkoutHint => 'オプションを選択';

  @override
  String get appSettingsAutoFullScreenTitle => '運動開始時に自動全画面表示';

  @override
  String get appSettingsAutoFullScreenSubtitle => '「運動開始」ガイドの後、GIFを全画面で表示します。';

  @override
  String get golfAnalysisSettings => 'ゴルフ分析設定';

  @override
  String get proModeTitle => 'プロ基準適用';

  @override
  String get proModeDesc => 'PGAツアー平均に基づく厳格な分析。';

  @override
  String get amateurModeDesc => 'アマチュアゴルファーに適した現実的な分析。';

  @override
  String get unitSets => 'セット';

  @override
  String get unitReps => '回';

  @override
  String get unitSeconds => '秒';

  @override
  String get resumeExercise => '再開';

  @override
  String get quitExercise => '終了';

  @override
  String get exerciseStart => '運動開始';

  @override
  String get rest => '休憩';

  @override
  String get restStart => '休憩開始';

  @override
  String get nextStage => '次の運動';

  @override
  String autoStartMessage(int duration) {
    return '$duration秒後に運動が始まります';
  }

  @override
  String get staticInspection => '静的検査';

  @override
  String get movementInspection => '動作検査';

  @override
  String get diseaseExercise => 'カスタマイズ・ルーティン';

  @override
  String get sportsExercise => 'スポーツ運動';

  @override
  String get neck => '首';

  @override
  String get shoulder => '肩';

  @override
  String get back => '背中';

  @override
  String get lumbar => '腰';

  @override
  String get pelvis => '骨盤';

  @override
  String get knee => '膝';

  @override
  String get ankleFoot => '足首/足';

  @override
  String get elbow => '肘';

  @override
  String get wristHand => '手首/手';

  @override
  String get golfExercise => 'ゴルフ運動';

  @override
  String get contentPreparing => 'コンテンツ準備中です。';

  @override
  String get antalgicGaitTitle => '疼痛性歩行 (足を引きずる)';

  @override
  String antalgicGaitDesc(String normalSpeed) {
    return '• 歩行速度低下: 痛みのためにゆっくり歩く傾向。(正常 約 $normalSpeed m/s)';
  }

  @override
  String get spasticGaitTitle => 'こわばり歩行';

  @override
  String get spasticGaitDesc => '• 歩幅時間増加 & 速度低下: 脚を引きずったり、非効率的な動きのパターンに類似。';

  @override
  String get ataxicGaitTitle => 'ふらつき歩行';

  @override
  String ataxicGaitDesc(String normalWidth) {
    return '• 歩隔拡大: バランスをとるために足を広く開く傾向。(正常 約 $normalWidth cm)';
  }

  @override
  String get parkinsonianGaitTitle => '小刻み歩行';

  @override
  String get parkinsonianGaitDesc => '• 歩幅減少 & 回転数増加: 小刻みに足をすりながら速く歩くのに類似。';

  @override
  String get steppageGaitTitle => '鶏歩 (足を高く上げる)';

  @override
  String get steppageGaitDesc => '• 歩幅時間増加 & 速度低下: つま先が引っかからないよう足を高く持ち上げる代償動作。';

  @override
  String get myopathicGaitTitle => '動揺歩行 (アヒル歩き)';

  @override
  String get myopathicGaitDesc => '• 歩隔拡大 & 回転数減少: 安定性を保つために体を左右に揺らしながら歩くのに類似。';

  @override
  String get earLevel => '耳の高さ';

  @override
  String get shoulderLevel => '肩の高さ';

  @override
  String get hipLevel => '腰の高さ';

  @override
  String get kneeLevel => '膝の高さ';

  @override
  String get ankleLevel => '足首の高さ';

  @override
  String get footLevel => '足の高さ';

  @override
  String get elbowLevel => '肘の高さ';

  @override
  String get wristLevel => '手首の高さ';

  @override
  String get elbowAngle => '肘の角度';

  @override
  String get shoulderAngle => '肩の角度';

  @override
  String get hipAngle => '股関節角度';

  @override
  String get hipAddAbd => '股関節 内/外転';

  @override
  String get kneeAngle => '膝の角度';

  @override
  String get ankleAngle => '足首の角度';

  @override
  String get headLevel => '頭の高さ';

  @override
  String get lumbarLordosis => '反り腰';

  @override
  String get pelvicTilt => '骨盤の傾き';

  @override
  String get spineForwardTilt => '背骨の前傾';

  @override
  String get kneeFlex => '膝の屈曲';

  @override
  String get shoulderTurn => '肩の回転';

  @override
  String get hipTurn => '腰の回転';

  @override
  String get shoulderTilt => '肩の傾き';

  @override
  String get hipTilt => '腰の傾き';

  @override
  String get hipLateralShift => '腰の横移動';

  @override
  String get kneeAlignment => '膝の整列';

  @override
  String get footProgression => '足の進行角度';

  @override
  String get heelAlignment => '踵の整列';

  @override
  String get eyeLevel => '目の高さ';

  @override
  String get mouthLevel => '口の高さ';

  @override
  String get lumbarLevel => '腰椎の高さ';

  @override
  String get hipAdduction => '股関節 内転/外転';

  @override
  String get kneeValgusAngle => '膝の外反角 (X脚)';

  @override
  String get qAngle => 'Q角';

  @override
  String get ankleAngleAA => '足首角度';

  @override
  String get ankleHeelAngle => '足首-踵角度';

  @override
  String get footDirection => '足の向き';

  @override
  String get femurRotation => '大腿骨回旋';

  @override
  String get kneePosition => '膝の位置';

  @override
  String get pelvicTiltPosterior => '骨盤の傾き';

  @override
  String get heelRise => '踵の上がり';

  @override
  String get cvaName => '頚椎垂直角';

  @override
  String get cmaName => '頭蓋水平角';

  @override
  String get claName => '頚椎角度';

  @override
  String get tkaName => '胸椎角度';

  @override
  String get llaName => '腰椎角度';

  @override
  String get ptaName => '骨盤傾斜角';

  @override
  String get nmaName => '鼻-口角度';

  @override
  String get asaName => '肩峰傾斜角';

  @override
  String get hnaName => '頭-首角度';

  @override
  String get haaName => '頭-腕角度';

  @override
  String get noseEarAngle => '鼻-耳角度';

  @override
  String get normalState => '正常';

  @override
  String get abnormalState => '要注意';

  @override
  String get cautionState => '注意';

  @override
  String get leftSide => '左';

  @override
  String get rightSide => '右';

  @override
  String get outside => '外側';

  @override
  String get inside => '内側';

  @override
  String get neutral => 'ニュートラル';

  @override
  String get inward => '内向き';

  @override
  String get outward => '外向き';

  @override
  String get pat => '前傾';

  @override
  String get ppt => '後傾';

  @override
  String get diagnosisResult => '結果';

  @override
  String get analyzedViews => '分析された視点';

  @override
  String get measurementValue => '測定値';

  @override
  String get overactiveMuscles => '使いすぎの筋肉';

  @override
  String get underactiveMuscles => '使えていない筋肉';

  @override
  String get gaitAnalysisReport => '歩行分析レポート';

  @override
  String get gaitSummaryTitle => '歩行サマリー';

  @override
  String get abnormalGaitDiagnosisTitle => '歩行パターンチェック';

  @override
  String get normalGait => '正常歩行';

  @override
  String get normalGaitMessage => '正常な歩行です';

  @override
  String get keyFramesTitle => 'キーフレーム';

  @override
  String get cycleGraphsTitle => 'サイクルグラフ';

  @override
  String get hipAngleGraph => '股関節角度';

  @override
  String get kneeAngleGraph => '膝角度';

  @override
  String get ankleAngleGraph => '足首角度';

  @override
  String get footAngleGraph => '足部角度';

  @override
  String get shareResult => '結果を共有';

  @override
  String get pdfGeneratingMessage => 'PDF作成中...';

  @override
  String get analysisDate => '分析日';

  @override
  String get totalStrides => '総ストライド数:';

  @override
  String get totalSteps => '総歩数:';

  @override
  String get avgStrideLength => '平均ストライド長:';

  @override
  String get avgStepLength => '平均歩幅:';

  @override
  String get avgStepWidth => '平均歩隔:';

  @override
  String get avgCadence => '平均リズム (歩/分):';

  @override
  String get avgStrideTime => '平均ストライド時間:';

  @override
  String get avgStepTime => '平均ステップ時間:';

  @override
  String get avgWalkingSpeed => '平均歩行速度:';

  @override
  String get heelStrike => '踵着地';

  @override
  String get midStance => '立脚中期';

  @override
  String get toeOff => '蹴り出し';

  @override
  String get midSwing => '遊脚中期';

  @override
  String get cycleEnd => 'サイクル終了';

  @override
  String get left => '左';

  @override
  String get right => '右';

  @override
  String get sideRight => '右側';

  @override
  String get sideLeft => '左側';

  @override
  String get summaryTab => 'サマリー';

  @override
  String get diagnosisTab => '分析';

  @override
  String get keyFramesTab => 'キーフレーム';

  @override
  String get graphsTab => 'グラフ';

  @override
  String get noGaitCyclesFound => '歩行サイクルが見つかりませんでした。';

  @override
  String get noGaitPhasesFound => '歩行フェーズが見つかりませんでした。';

  @override
  String get dataNotFound => 'データが見つかりません。';

  @override
  String get imageLoadFailed => '画像読み込み失敗';

  @override
  String get noImage => '画像なし';

  @override
  String get majorAngleMeasurements => '主要角度測定';

  @override
  String get measurementItem => '項目';

  @override
  String get measuredAngle => '測定角度';

  @override
  String get noGaitCyclesForGraph => 'グラフ用の歩行サイクルがありません。';

  @override
  String get pdfShareError => 'PDF共有失敗';

  @override
  String get diySettingTitle => 'ワークアウト設定';

  @override
  String get autoStartWorkoutSettingTitle => '基本ワークアウト自動スタート設定';

  @override
  String get repsType => '回数';

  @override
  String get timeType => '時間';

  @override
  String get setsLabel => 'セット';

  @override
  String get repsLabel => '回';

  @override
  String get timeLabel => '時間 (秒)';

  @override
  String get apply => '適用';

  @override
  String get save => '保存';

  @override
  String get restartExercise => '最初から';

  @override
  String get trimVideoTitle => '動画トリミング';

  @override
  String get trimSave => '保存して分析';

  @override
  String get trimLoading => '動画読み込み中...';

  @override
  String get trimError => '動画読み込み失敗';

  @override
  String get trimSaveSuccess => '動画を保存しました';

  @override
  String get slrResultUnder35 =>
      '35°未満: 股関節の可動域制限や臀部の硬さが原因と考えられます。梨状筋ストレッチや股関節可動域運動をお勧めします。';

  @override
  String get slrResult35to70 =>
      '35° ~ 70° : ハムストリングスの強い張りや腰の硬さの兆候です。鋭い痛みやしびれがある場合は**中止して専門家にご相談ください**。';

  @override
  String get slrResultOver70 => '70°以上: 良好な柔軟性です。突っ張り感がある場合は、通常の筋肉の硬さによるものです。';

  @override
  String get diagnosisNormalMessage => '素晴らしいアライメントです！健康的な範囲内です。';

  @override
  String get diagnosisNoLogic => 'この分析タイプにはロジックがありません。';

  @override
  String get rightLeg => '[右脚]';

  @override
  String get leftLeg => '[左脚]';

  @override
  String get slrNoData => 'SLRテストの測定データがありません。';

  @override
  String get slrAbnormalUnder35 => 'SLRテスト 要注意 (< 35°)';

  @override
  String get slrPositive35to70 => 'SLRテスト 制限あり (35°~70°)';

  @override
  String get slrNegativeOver70 => 'SLRテスト 柔軟 (> 70°)';

  @override
  String get cfsName => '頭部前方突出 (スマホ首)';

  @override
  String get cesName => 'ストレートネック';

  @override
  String get crsName => '首の回旋パターン';

  @override
  String get wesaVarusName => '肘が内側';

  @override
  String get wesaValgusName => '肘が外側';

  @override
  String get tfsName => '猫背パターン';

  @override
  String get tesName => '平背パターン (胸椎)';

  @override
  String get lesName => '反り腰パターン';

  @override
  String get lfsName => '平背パターン (腰椎)';

  @override
  String get lrsName => '腰の回旋パターン';

  @override
  String get patName => '骨盤前傾';

  @override
  String get pptName => '骨盤後傾';

  @override
  String get kvarName => 'O脚';

  @override
  String get kvalName => 'X脚';

  @override
  String get haddsName => '股関節内転パターン';

  @override
  String get habdsName => '股関節外転パターン';

  @override
  String get psName => '扁平足パターン';

  @override
  String get ssName => 'ハイアーチパターン';

  @override
  String get idsName => '足首背屈制限';

  @override
  String get intoeingName => '内股';

  @override
  String get outtoeingName => 'ガニ股';

  @override
  String get squatFeetTurnOut => '足先が外を向く';

  @override
  String get squatFeetFlatten => '土踏まずが潰れる';

  @override
  String get squatKneesInward => '膝が内側に入る (ニーイン)';

  @override
  String get squatKneesOutward => '膝が外側に開く (ニーアウト)';

  @override
  String get squatExcessiveLean => '過度に前傾する';

  @override
  String get squatLowBackArches => '腰が反る';

  @override
  String get squatLowBackRounds => '腰が丸まる';

  @override
  String get squatArmsFallForward => '腕が前に落ちる';

  @override
  String get squatHeelsRise => '踵が浮く';

  @override
  String get squatAsymmetricShift => '左右非対称に体重移動';

  @override
  String get descCFS =>
      '観察されたパターン: 頭部前方突出 (スマホ首) \n\n[推奨ルーティン]\n1. チンタック (顎引き)\n2. 胸椎伸展\n3. 壁立ち\n4. 僧帽筋リリース・ストレッチ';

  @override
  String get descCES =>
      '観察されたパターン: ストレートネック \n\n[推奨ルーティン]\n1. 深層頸屈筋の強化\n2. 後頭下筋群のマッサージ\n3. キャット＆カウ\n4. シュラッグ (肩すくめ)';

  @override
  String get descCRS =>
      '観察されたパターン: 首の回旋不均衡 \n\n[推奨ルーティン]\n1. 首の回旋ストレッチ\n2. 肩甲挙筋ストレッチ\n3. 胸椎回旋 (オープンブック)\n4. 首のアイソメトリック運動';

  @override
  String get descTFS =>
      '観察されたパターン: 猫背 \n\n[推奨ルーティン]\n1. フォームローラー胸椎伸展\n2. コブラのポーズ\n3. バンドプルアパート\n4. ウォールエンジェル';

  @override
  String get descTES =>
      '観察されたパターン: 平背 (胸椎) \n\n[推奨ルーティン]\n1. 猫のポーズ (背中を丸める)\n2. 胸椎回旋\n3. 前鋸筋強化 (プッシュアップ・プラス)\n4. 胸郭拡張呼吸';

  @override
  String get descLES =>
      '観察されたパターン: 反り腰 (腰椎過伸展) \n\n[推奨ルーティン]\n1. 腹筋強化 (デッドバグ)\n2. 股関節屈筋ストレッチ (ランジ)\n3. ハムストリング強化 (ブリッジ)\n4. プランク';

  @override
  String get descLFS =>
      '観察されたパターン: 平背 (腰椎フラットバック) \n\n[推奨ルーティン]\n1. マッケンジー伸展 (コブラ)\n2. ハムストリングストレッチ\n3. 股関節屈筋の強化\n4. スーパーマン (背筋)';

  @override
  String get descLRS =>
      '観察されたパターン: 腰の回旋不均衡 \n\n[推奨ルーティン]\n1. 体幹回旋ストレッチ\n2. サイドプランク\n3. ジムボール回旋\n4. バードドッグ';

  @override
  String get descPAT =>
      '観察されたパターン: 骨盤前傾 \n\n[推奨ルーティン]\n1. 骨盤後傾ドリル\n2. コア強化\n3. 臀筋強化 (ヒップスラスト)\n4. 太もも前ストレッチ';

  @override
  String get descPPT =>
      '観察されたパターン: 骨盤後傾 \n\n[推奨ルーティン]\n1. 骨盤前傾ドリル\n2. ハムストリングストレッチ\n3. 背筋強化 (ラットプルダウン)\n4. 股関節屈筋運動';

  @override
  String get descKVAL =>
      '観察されたパターン: X脚 \n\n[推奨ルーティン]\n1. 中殿筋強化 (クラムシェル)\n2. バンドスクワット\n3. 片足立ちバランス\n4. 足アーチサポート運動';

  @override
  String get descKVAR =>
      '観察されたパターン: O脚 \n\n[推奨ルーティン]\n1. 内転筋強化 (ボールスクイーズ)\n2. ハムストリングストレッチ\n3. 足首の可動性運動\n4. ランジ (整列維持)';

  @override
  String get descHADDS =>
      '観察されたパターン: 股関節内転 \n\n[推奨ルーティン]\n1. 臀筋強化 (サイドレッグレイズ)\n2. フォームローラー ITバンドマッサージ\n3. モンスターウォーク\n4. 梨状筋ストレッチ';

  @override
  String get descHABDS =>
      '観察されたパターン: 股関節外転 \n\n[推奨ルーティン]\n1. 内転筋強化 (コペンハーゲンプランク)\n2. 脚内転運動\n3. 骨盤水平化ドリル\n4. コアバランス運動';

  @override
  String get descPS =>
      '観察されたパターン: 扁平足 (アーチ低下) \n\n[推奨ルーティン]\n1. ショートフット運動\n2. カーフレイズ (踵上げ)\n3. タオルギャザー\n4. 後脛骨筋バンド運動';

  @override
  String get descSS =>
      '観察されたパターン: ハイアーチ (甲高) \n\n[推奨ルーティン]\n1. 足底マッサージ (ボールロール)\n2. ふくらはぎストレッチ\n3. 腓骨筋強化\n4. クッション上でバランス';

  @override
  String get descIDS =>
      '観察されたパターン: 足首の硬さ \n\n[推奨ルーティン]\n1. 壁押しふくらはぎストレッチ\n2. バンド足首背屈\n3. 深いスクワット練習\n4. 足首回し';

  @override
  String get descWesaIncrease =>
      '観察されたパターン: 肘が外向き \n\n[推奨ルーティン]\n1. 手首屈筋の強化\n2. 前腕ストレッチ\n3. 握力強化\n4. 上腕三頭筋強化';

  @override
  String get descWesaDecrease =>
      '観察されたパターン: 肘が内向き \n\n[推奨ルーティン]\n1. 上腕三頭筋ストレッチ\n2. 肩の外旋運動\n3. 肩甲骨安定化\n4. 腕の伸展可動性';

  @override
  String get descNoDetail => '追加の推奨運動はありません。基本的なストレッチをお勧めします。';

  @override
  String get wesaIncreaseName => '過度な運搬角';

  @override
  String get wesaDecreaseName => '減少した運搬角';

  @override
  String get golfExcessiveForwardBend => '前傾しすぎ';

  @override
  String get golfExcessiveForwardBendDesc => '前傾しすぎると重心が移動し、回転を妨げます。';

  @override
  String get golfInsufficientForwardBend => '棒立ち気味';

  @override
  String get golfInsufficientForwardBendDesc => 'スイング軌道が平らになり、トップやダフリの原因になります。';

  @override
  String get golfAddressForwardBendUnit => '(前傾)';

  @override
  String get golfExcessiveKneeFlex => '膝曲げすぎ';

  @override
  String get golfExcessiveKneeFlexDesc => 'スイング中の上下動が大きくなり、正確なインパクトが難しくなります。';

  @override
  String get golfInsufficientKneeFlex => '膝が伸びすぎ';

  @override
  String get golfInsufficientKneeFlexDesc => '下半身が硬くなり、スムーズな胴体の回転を妨げます。';

  @override
  String get golfAddressKneeFlexUnit => '(屈曲)';

  @override
  String get golfInsufficientShoulderTurn => '肩の回転不足';

  @override
  String get golfInsufficientShoulderTurnDesc => '身体の捻転不足により飛距離が落ちます。';

  @override
  String golfTargetDegreeOver(String degree) {
    return '約 $degree° 以上';
  }

  @override
  String get golfInsufficientXFactor => 'Xファクター不足';

  @override
  String get golfInsufficientXFactorDesc => '肩と腰が一緒に回ってしまい、パワーが生まれません。';

  @override
  String get golfSway => 'スウェイ (Sway)';

  @override
  String get golfSwayDesc => 'バックスイング中に腰が横に流れすぎています。回転軸が崩れます。';

  @override
  String get golfShiftUnit => '% 移動';

  @override
  String get golfShiftWithinUnit => '% 以内';

  @override
  String get golfInsufficientPelvicRotation => '腰の回転不足';

  @override
  String get golfInsufficientPelvicRotationDesc => 'クラブの通り道がなくなり、手打ちスイングになります。';

  @override
  String get golfSlide => 'スライド (Slide)';

  @override
  String get golfSlideDesc => 'インパクト時に腰が目標方向に流れすぎています。回転より横移動が強すぎます。';

  @override
  String get hipRotationAxis => '腰の回転 (軸)';

  @override
  String get shoulderRotationAxis => '肩の回転 (軸)';

  @override
  String get viewRecommendedExercise => '推奨運動を見る';

  @override
  String get golfAnalysis => 'ゴルフ分析';

  @override
  String get swingGraphsTitle => 'スインググラフ';

  @override
  String get summaryDiagnosis => 'サマリーと分析';

  @override
  String get phase => 'フェーズ';

  @override
  String get golfAnalysisReport => 'ゴルフ分析レポート';

  @override
  String get diagnosis => '分析';

  @override
  String get normalRange => '正常範囲';

  @override
  String get description => '説明';

  @override
  String get movementAnalysisReport => '動作分析レポート';

  @override
  String get angleRangeSummary => '角度範囲サマリー';

  @override
  String get minAngle => '最小角度';

  @override
  String get maxAngle => '最大角度';

  @override
  String get averageCycleGraphs => '平均サイクルグラフ';

  @override
  String get average => '平均';

  @override
  String get rangeOfMotion => '可動域 (ROM)';

  @override
  String get noKeyFramesFound => '表示するキーフレームがありません。';

  @override
  String get noMovementCyclesFound => 'グラフ作成用の反復データがありません。';

  @override
  String get desc_default => 'この運動の詳細説明はまだありません。';

  @override
  String get desc_tfl_st =>
      '仰向けになり、膝を立てて足を肩幅に開きます。伸ばしたい方の足を反対側の膝に乗せます。足を乗せた側に体をひねり、膝を床の方へ押します。太ももの外側が伸びるのを感じながら15秒キープします。';

  @override
  String get desc_tflroll_rel =>
      '横向きになり、太ももの外側（大腿筋膜張筋）の下にフォームローラーを置きます。肘で上体を支え、上の足を前に出してバランスをとります。ゆっくりと上下に転がしてほぐします。';

  @override
  String get desc_cheststretchlunge_ex =>
      '壁の横に立ちます。壁側の肘を90度に曲げて壁につけます。同じ側の足を前に出してランジの姿勢をとります。前の膝を曲げながら上体を前に押し出し、胸の前を伸ばします。15秒キープします。';

  @override
  String get desc_cheststretchwall_ex =>
      '部屋の隅に向かって立ちます。肘を90度に曲げて肩の高さで両側の壁につけます。片足を前に出し、上体をゆっくり隅の方へ傾けます。胸が伸びるのを感じて15秒キープします。';

  @override
  String get desc_cheststretcharmlunge_ex =>
      '立った状態から片足を前に出しランジの姿勢をとります。肘を90度に曲げて腕を壁につけます。胸を壁の方へ押し出しながら肩を開きます。15秒キープします。';

  @override
  String get desc_scapularmoquadbackward_ex =>
      '四つん這いになります。肘を伸ばしたまま、手のひらで床を強く押して肩甲骨を左右に広げます。肩甲骨の動きに集中して繰り返します。';

  @override
  String get desc_levaterscapular_st =>
      '椅子に座り、片手で椅子の座面を持って肩を固定します。頭を反対側に傾け、顎を脇の下の方へ引きます。首の後ろから横にかけて伸びるのを感じてキープします。';

  @override
  String get desc_scapularstability90t_ex =>
      'まっすぐ立ち、両腕を横に広げて「T」の字を作ります（親指は上）。肩をすくめないように後ろに回し下げ、肩甲骨を背骨の方へ寄せます。胸を開いたままキープします。';

  @override
  String get desc_scapularstability90w_ex =>
      'まっすぐ立ち、肘を曲げて腕で「W」の字を作ります。肩をすくめないように後ろに回し下げ、肩甲骨を背骨の方へ寄せます。背中の筋肉を意識してキープします。';

  @override
  String get desc_scapularstabilityutinhibition_ex =>
      'まっすぐ立ちます。肩を耳の方へ軽くすくめ、息を吐きながら肩を床の方へ深く下ろします。首の横（僧帽筋上部）の力を抜き、背中の筋肉を締めます。';

  @override
  String get desc_scapularstabilityutactivation_ex =>
      'まっすぐ立ちます。肩を耳の方へできるだけ高くすくめます。少し止めて収縮を感じたら、ゆっくりと力を抜いて元に戻します。';

  @override
  String get desc_proneii_ex =>
      'うつ伏せになり、両腕を頭の上に伸ばして「11」の字を作ります。おでこは床につけます。息を吐きながら両腕を持ち上げます。肩をすくめないように肩甲骨を下げたまま行います。';

  @override
  String get desc_pronet_ex =>
      'うつ伏せになり、両腕を横に広げて「T」の字を作ります。息を吐きながら両腕を持ち上げます。肩をすくめず、肩甲骨を背骨に寄せるようにします。';

  @override
  String get desc_pronew_ex =>
      'うつ伏せになり、肘を曲げて「W」の字を作ります。息を吐きながら両腕を持ち上げます。肩甲骨を背骨の下の方へ引き寄せます。';

  @override
  String get desc_proney_ex =>
      'うつ伏せになり、両腕を斜め上に広げて「Y」の字を作ります。息を吐きながら両腕を持ち上げます。肩が上がらないように肩甲骨を下げて行います。';

  @override
  String get desc_foamhipflexkneeflex_ex =>
      'お尻の下にフォームローラーを置いて仰向けになります。両膝を抱えます。息を吐きながら片足を床に下ろし、もう片方の膝は胸に引き寄せたままにします。股関節の前が伸びるのを感じます。';

  @override
  String get desc_foam_hipflexkneeext_ex =>
      'お尻の下にフォームローラーを置いて仰向けになります。両足を天井に向けます。片膝を胸に抱え、もう片方の足をまっすぐ床の方へ下ろします。下ろした足の付け根が伸びるのを感じます。';

  @override
  String get desc_hipflexor_st =>
      '片膝立ちになります。上体をまっすぐ保ち、前の膝を曲げて骨盤を前に押し出します。お腹に力を入れ、少し上体を後ろに反らします。後ろ足の付け根が伸びるのを感じます。';

  @override
  String get desc_foam_hipflexstre_ex =>
      '仙骨（お尻の真ん中）の下にフォームローラーを置いて仰向けになります。片膝を両手で抱えます。もう片方の足をまっすぐ伸ばして床の方へリラックスさせます。伸ばした足の付け根のストレッチを感じます。';

  @override
  String get desc_foam_hiprfstre_ex =>
      '片膝立ちになります（膝の下にクッションを敷くと良いです）。上体を立てて骨盤を前に押し出します。後ろ足の甲を持ち、お尻の方へ引き寄せます。太ももの前が強く伸びるのを感じます。';

  @override
  String get desc_hipadductorbridgeball_ex =>
      '仰向けになり膝を立て、膝の間にボールを挟みます。内ももでボールを強く潰しながらお尻を持ち上げます。お腹と内ももに力を入れたままキープします。';

  @override
  String get desc_hipadductorsideplanklv1_ex =>
      '横向きになり、上の足の足首をベンチや台に乗せます。肘で体を支え、上の足の力で腰を持ち上げ、体を一直線にします。下の足は床につけたままにします。';

  @override
  String get desc_hipadductorsideplanklv2_ex =>
      '横向きになり、上の足の足首をベンチに乗せます。肘で体を支え、腰を持ち上げます。同時に下の足を床から浮かせ、上の足に近づけます。内ももに強い負荷を感じます。';

  @override
  String get desc_hipadductorsidelegraise_ex =>
      '横向きになります。上の膝を曲げて足を床に置きます。下の足をまっすぐ伸ばし、天井に向かって持ち上げます。内ももの筋肉を使います。';

  @override
  String get desc_foam_hipcircle_ex =>
      'お尻の下にフォームローラーを置いて仰向けになり、両足を天井に向けます。つま先を伸ばし、両足で大きく円を描くように回します。骨盤が動かないようお腹に力を入れます。';

  @override
  String get desc_foam_hiprela =>
      'お尻の下にフォームローラーを置いて仰向けになります。膝を曲げ、脚を左右にゆらゆらと揺らします。股関節周りの力を抜いてリラックスします。';

  @override
  String get desc_pelvicanteriortilt_ex =>
      '仰向けになり膝を立てます。息を吸いながら腰を床から浮かせ、アーチを作ります（骨盤前傾）。お尻の骨は床につけたままにします。';

  @override
  String get desc_foam_hiponecircle_ex =>
      'お尻の下にフォームローラーを置いて仰向けになります。片足を床に伸ばし、もう片方の足を天井に向けて空中で円を描きます。骨盤が揺れないように体幹を安定させます。';

  @override
  String get desc_pelvicposteiortilt_ex =>
      '仰向けになり膝を立てます。息を吐きながらおへそを床に押し付けるようにして腰を床に密着させます（骨盤後傾）。';

  @override
  String get desc_adductfrogleg_st =>
      '四つん這いになり、膝をできるだけ広く開きます。足首と膝を一直線にするか、つま先を合わせます。肘をついて、お尻をかかとの方へ引きます。内ももが伸びるのを感じます。';

  @override
  String get desc_adductbackward_st =>
      '四つん這いになり、片足を横にまっすぐ伸ばします。手で床を押し、お尻をかかとの方へ引きます。伸ばした足の内ももが伸びるのを感じます。';

  @override
  String get desc_foam_hipadduct_ex =>
      'お尻の下にフォームローラーを置いて仰向けになります。両足を開いて脱力し、息を吐きながらゆっくりと内ももの力を使って足を閉じます。';

  @override
  String get desc_latstretchquadruped_ex =>
      '四つん這いになります。お尻をかかとの方へ下ろしながら、両手を前に伸ばします。胸と脇の下を床に近づけるように押し下げ、背中の横が伸びるのを感じます。';

  @override
  String get desc_scapularretraction_ex =>
      'まっすぐ立ち、肘を曲げて胸の高さに上げます。肘を後ろに引いて肩甲骨を強く寄せます。肩が上がらないように注意し、胸を開きます。';

  @override
  String get desc_quadrupedchin_ex =>
      '四つん這いになり床を見ます。顎を喉の方へ引いて「二重あご」を作ります。頭が落ちたり上がったりしないよう、首の後ろをまっすぐにします。';

  @override
  String get desc_quadbackward_ex =>
      '四つん這いになります。手で床を押し、背中をまっすぐ保ったままお尻をかかとの方へ引きます。腰が丸まったり反ったりしないように注意します。';

  @override
  String get desc_quadrupedheadrot_ex =>
      '四つん這いになります。背骨をまっすぐに保ちます。頭の位置を変えずに、首だけを回して自分の肩越しに後ろを見ようとします。';

  @override
  String get desc_catcamel_ex =>
      '四つん這いになります。手で床を押し、おへそを覗き込むように背中を丸めます（猫）。次に、おへそを床に近づけ、顔を上げて背中を反らせます（牛）。';

  @override
  String get desc_quadforward_ex =>
      '四つん這いになります。手で体を支え、ゆっくりと体重を前に移動させます。肩が手首より前に出るくらいまで進み、戻ります。体幹を使って姿勢を保ちます。';

  @override
  String get desc_supineelechinrot_ex =>
      '仰向けになります。顎を引いて二重あごを作り、その状態を保ったまま頭を左右にゆっくり回します。首の後ろが伸びているのを感じます。';

  @override
  String get desc_supinechinele_ex =>
      '仰向けになります。天井を見て、顎を引いて二重あごを作ります。頭の後ろは床につけたまま、首の後ろを床に押し付けるようにします。';

  @override
  String get desc_supine_headrot_ex =>
      '仰向けになります。顎を軽く引き、頭を左右にゆっくり回します。顎が上がらないように注意し、深層の首の筋肉を使います。';

  @override
  String get desc_supinechin_ex =>
      '仰向けになります。天井を見て、顎を喉の方へ引いて首の骨を整列させます。頭が浮かないように注意します。';

  @override
  String get desc_supine_headelechin_ex =>
      '仰向けになり、頭を床から1-2cmだけ浮かせます。自分の膝を見るように顎を引き、その状態をキープします。首の前側の筋肉を使います。';

  @override
  String get desc_rhomboidstretchquadruped_ex =>
      '四つん這いになります。片手を反対側の脇の下に通し、遠くへ伸ばします。手のひらは上に向けます。背中の上部（肩甲骨の間）が伸びるのを感じます。';

  @override
  String get desc_gluteusmaxfroglift_ex =>
      '仰向けになり、足の裏同士を合わせて膝を開きます（カエルの足）。足の外側で床を押し、お尻を天井に向かって持ち上げます。お尻の穴を締めるように力を入れます。';

  @override
  String get desc_gluteusmaxdfkneflexleglift_ex =>
      'うつ伏せになり、手におでこを乗せます。片膝を90度に曲げ、つま先をすねの方へ引きます。足の裏で天井を押すように太ももを持ち上げます。お尻に力を入れます。';

  @override
  String get desc_gluteusmaxdfkneextleglift_ex =>
      'うつ伏せになります。膝を伸ばし、つま先をすねの方へ引きます。お尻の力を使って足をまっすぐ持ち上げます。腰が反らないようにお腹に力を入れます。';

  @override
  String get desc_gluteusmaxpfkneflexleglift_ex =>
      'うつ伏せになります。片膝を90度に曲げ、つま先を天井に向けます（ポイント）。お尻の力を使って太ももを持ち上げます。';

  @override
  String get desc_gluteusmaxopfkneextleglift_ex =>
      'うつ伏せになります。膝を伸ばし、つま先を遠くへ伸ばします（ポイント）。お尻の力を使って足をまっすぐ持ち上げます。';

  @override
  String get desc_gluteusmaxstandleglift_ex =>
      '壁に向かって立ち、手をついてバランスをとります。片膝を90度に曲げ、お尻の力を使って足を後ろに持ち上げます。上体が動かないように注意します。';

  @override
  String get desc_sitkneeupdown_ex =>
      '椅子に座り、片足をまっすぐ伸ばします。太ももの前側に力を入れたまま、足を小さく上下させます。膝が曲がらないようにします。';

  @override
  String get desc_sitkneeextband_ex =>
      '椅子に座り、足首にバンドをかけ、椅子の後ろ脚などに固定します。太ももの前側の力を使って膝をゆっくり伸ばします。';

  @override
  String get desc_bridgekneeext_ex =>
      '仰向けになり、片膝を立て、もう片方は床に伸ばします。伸ばした足を天井に向けて持ち上げ、ゆっくり下ろします。膝が曲がらないように注意します。';

  @override
  String get desc_bridgekneeext_exhold =>
      '仰向けになり、片膝を立てます。もう片方の足をまっすぐ伸ばし、お尻を少しだけ床から浮かせます。その状態でキープします。';

  @override
  String get desc_bridgekneeextcircle_ex =>
      '仰向けになり、片膝を立てます。もう片方の足をまっすぐ伸ばし、お尻を持ち上げます。伸ばした足のつま先で空中に小さな円を描きます。';

  @override
  String get desc_towelkneeext_exhold =>
      '床に座り足を伸ばします。丸めたタオルを膝の下に入れます。太ももに力を入れて膝の裏でタオルを押し潰し、かかとを浮かせます。その状態でキープします。';

  @override
  String get desc_foamkneeext_exhold =>
      '床に座り、膝の下にフォームローラーを置きます。つま先を自分の方へ引き、太ももに力を入れて膝をピンと伸ばし、かかとを浮かせます。キープします。';

  @override
  String get desc_deadliftwallsingleleg_ex =>
      '壁の横に立ち、手をついてバランスをとります。軸足の膝を軽く曲げます。背中をまっすぐに保ち、上体を前に倒しながら、もう片方の足を後ろに一直線に伸ばします。';

  @override
  String get desc_deadliftsingleleg_ex =>
      'まっすぐ立ち、片足に体重を乗せます。背中をまっすぐに保ち、股関節から折るように上体を前に倒しながら、反対の足を後ろに伸ばします。太もも裏とお尻の張りを感じて戻ります。';

  @override
  String get desc_deadliftsinglelegfixed_ex =>
      'まっすぐ立ち、片足を後ろの椅子などに乗せてバランスをとります。前の足に体重を乗せ、背中をまっすぐにしたまま上体を前に倒します。前足の太もも裏とお尻を使います。';

  @override
  String get desc_deadbug_ex =>
      '仰向けになり、両手両足を天井に向けます（膝は90度）。腰を床に押し付けたまま、対角線上の手と足を同時に床の方へ伸ばし、戻します。';

  @override
  String get desc_balldeadbug_ex =>
      '仰向けになり、両手と両膝でバランスボールを支えます。腰を床につけたまま、対角線上の手と足を伸ばし、残った手足でボールを支え続けます。';

  @override
  String get desc_deadbugcore_ex =>
      '仰向けになり膝を立てます。息を吐ききり、骨盤を後傾させて腰を床に押し付けます。お腹を固めたまま、足を上げ、手を前に伸ばしてキープします。呼吸は止めないでください。';

  @override
  String get desc_ecalfraiseev_ex =>
      'まっすぐ立ちます。足の外側（小指側）に体重をかけながらかかとを持ち上げます。足首が内側に倒れないように注意します。';

  @override
  String get desc_incalfraise_ex =>
      'まっすぐ立ちます。足の内側（親指側）に体重をかけながらかかとを持ち上げます。足の裏同士が向き合うようなイメージです。';

  @override
  String get desc_calrasie_ex =>
      'まっすぐ立ちます。つま先で地面を押し、かかとを高く持ち上げます。ふくらはぎの収縮を感じてゆっくり下ろします。';

  @override
  String get desc_kneeflecalfraise_ex =>
      '立って膝を軽く曲げます。膝の角度を保ったまま、かかとを持ち上げます。ふくらはぎの深層にあるヒラメ筋を鍛えます。';

  @override
  String get desc_heelraiseball_ex =>
      'かかとの間にボールを挟んで立ちます。ボールを落とさないように強く挟んだまま、かかとを持ち上げます。';

  @override
  String get desc_obliquelunge_ex =>
      'まっすぐ立ちます。片足を斜め後ろに引いてクロスさせ、膝を曲げて沈み込みます（カーテシーランジ）。骨盤は正面に向けたままにします。';

  @override
  String get desc_reverselunge_ex =>
      'まっすぐ立ちます。片足を大きく後ろに引き、両膝が90度になるまで腰を下ろします。前の膝が内側に入らないように注意し、前の足のかかとで地面を押して戻ります。';

  @override
  String get desc_minilunge_ex =>
      '足を前後に少し開いて立ちます。膝を軽く曲げて腰を少し落とします（30〜45度程度）。深いランジの代わりに、膝への負担を減らして太ももを鍛えます。';

  @override
  String get desc_sidelunge_ex =>
      'まっすぐ立ちます。片足を大きく横に出し、その足に体重を乗せて腰を落とします。反対の足は伸ばしたままにします。内ももの伸びとお尻の力を感じて戻ります。';

  @override
  String get desc_forwardlunge_ex =>
      'まっすぐ立ちます。片足を前に踏み出し、両膝が90度になるまで腰を下ろします。上体はまっすぐに保ち、前の足のかかとで地面を蹴って戻ります。';

  @override
  String get desc_lungetwistbackward_ex =>
      '後ろに足を出してランジの姿勢になります。腰を落とした状態で、上体を前の足の方へねじります。バランスを保ちながら行います。';

  @override
  String get desc_lungetwistforward_ex =>
      '前に足を出してランジの姿勢になります。腰を落とした状態で、上体を前の足の方へねじります。わき腹を使います。';

  @override
  String get desc_neckstretcharmopen_ex =>
      '座るか立ちます。片手を横に伸ばします。頭を反対側に倒し、首の横を伸ばします。指先を遠くへ伸ばすとより効果的です。';

  @override
  String get desc_necktractionocciput_ex =>
      '頭の後ろで手を組みます。顎を少し引きながら、手で頭を優しく上へ引っ張り上げ、首の後ろを伸ばします。';

  @override
  String get desc_neckisometriclateral_ex =>
      '手のひらをこめかみに当てます。手と頭で押し合い、頭が動かないように力を入れます。首の横の筋肉を使います。';

  @override
  String get desc_neckisometricextension_ex =>
      '頭の後ろで手を組みます。頭で手を後ろに押し、手で抵抗して頭が動かないようにします。首の後ろの筋肉を使います。';

  @override
  String get desc_neckisometricrotation_ex =>
      'こめかみに手を当てます。頭を横に回そうと力を入れますが、手で止めて動かないようにします。';

  @override
  String get desc_necktractionchin_ex =>
      '両手で拳を作り、顎の下に当てます。拳で顎を優しく上へ押し上げ、首の前側を伸ばします。';

  @override
  String get desc_neckextensionrange_ex =>
      '両手を胸に当てて固定します。ゆっくりと頭を後ろに倒し、天井を見ます。痛みがない範囲で行い、ゆっくり戻します。';

  @override
  String get desc_neckrotationrange_ex =>
      '両手を胸に当てて固定します。ゆっくりと頭を左右に回し、肩越しに後ろを見るようにします。体ごと回らないように注意します。';

  @override
  String get desc_monsterwalkside_ex =>
      '膝を少し曲げてスクワットの姿勢をとります（バンド使用推奨）。姿勢を保ったまま横に歩きます。膝が内側に入らないようにします。';

  @override
  String get desc_monsterwalkforward_ex =>
      '膝を少し曲げてスクワットの姿勢をとります。足を斜め前に出しながら前進します。常にバンドの張力を保ちます。';

  @override
  String get desc_monsterwalkstationaryforward_ex =>
      'スクワットの姿勢をとります。片足を前に踏み出し、すぐに元の位置に戻します。これを繰り返します。軸足の膝がブレないようにします。';

  @override
  String get desc_ankleeversionseatedband_ex =>
      '足を伸ばして座り、足にバンドをかけます。手でバンドを内側に引っ張ります。足の力でバンドに抵抗し、つま先を外側に向けます。';

  @override
  String get desc_ankleinversionseatedband_ex =>
      '足を伸ばして座り、足にバンドをかけます。手でバンドを外側に引っ張ります。足の力でバンドに抵抗し、足の裏を内側に向けます。';

  @override
  String get desc_anklemobilitywriting_ex =>
      '足を浮かせて座ります。足の親指をペンに見立てて、空中でアルファベットや数字を書きます。足首を大きく動かします。';

  @override
  String get desc_anklemobilitybandlunge_ex =>
      '足首にバンドをかけ、後ろから引っ張られるように固定します。その足を段差に乗せ、膝を前に出して足首を深く曲げます。';

  @override
  String get desc_anklemobilityplantarflexionband_ex =>
      '足を伸ばして座り、足の甲にバンドをかけます。手でバンドを引っ張りながら、つま先を遠くへ伸ばすように足首を伸ばします。';

  @override
  String get desc_anklemobilitystandingdorsiflexionband_ex =>
      'バンドを前から引っ張られるように足首にかけます。ランジの姿勢で膝を前に出し、足首を曲げる動きを助けます。';

  @override
  String get desc_anklemobilityseateddorsiflexionband_ex =>
      '足を伸ばして座り、足の甲にバンドをかけ、前に固定したものに繋ぎます。かかとをつけたまま、つま先を自分の方へ強く引きます。';

  @override
  String get desc_footmuscle_rel =>
      '足の裏でボールや棒を踏み、体重をかけて転がします。痛気持ちいい場所を重点的にほぐします。';

  @override
  String get desc_seatbandrow_ex =>
      '座って（または立って）、バンドを両手で持ちます。背中をまっすぐにし、肘を後ろに引いて肩甲骨を寄せます。';

  @override
  String get desc_bandhight_ex =>
      '頭の上でバンドを持ちます。肘を少し曲げたまま、バンドを左右に引っ張って広げます。肩甲骨を寄せます。';

  @override
  String get desc_bandpullquadruped_ex =>
      '四つん這いになります。片手でバンドを持ち、肘を脇腹に沿って後ろに引きます。体がねじれないように注意します。';

  @override
  String get desc_bandpulltrunkextension_ex =>
      'バンドを前に固定し、両手で持ちます。お辞儀をした状態から、背中の力を使って上体を起こします。';

  @override
  String get desc_bandpulltrunkrotation_ex =>
      'バンドを横の低い位置に固定し、両手で持ちます。体をねじりながらバンドを斜め上に引き上げます。腕ではなく体幹で引きます。';

  @override
  String get desc_bandpullapart_ex =>
      '胸の前でバンドを持ちます。両手を左右に広げ、バンドを胸に当てるように引っ張ります。肩甲骨を寄せます。';

  @override
  String get desc_bandpullstandingrow1_ex =>
      'バンドをドアなどに固定します。膝を曲げて前傾し、肘を後ろに引いてバンドを引っ張ります。';

  @override
  String get desc_bandpullstandingrow2_ex =>
      'バンドを前に固定し、立って持ちます。脇を締めて肘を後ろに引き、背中を収縮させます。';

  @override
  String get desc_bandpullfacepull_ex =>
      'バンドを目の高さに固定し、両手で持ちます。肘を高く保ち、バンドを顔の方へ引きます。肩の後ろと背中上部を使います。';

  @override
  String get desc_briddog_ex =>
      '四つん這いになります。右手と左足を同時に床と平行になるように伸ばします。背中が反らないようにお腹に力を入れ、バランスを保ちます。反対側も行います。';

  @override
  String get desc_wallarmelev_ex =>
      '壁に背中をつけて立ちます。肘を90度に曲げて壁につけます。腕が壁から離れないようにしながら、バンザイするように腕を上げ下げします。';

  @override
  String get desc_wallarmelevheadrot_ex =>
      '壁に背中をつけて立ちます。片腕を上げながら、顔を上げた手の方向に向けます。目線と腕の動きを連動させます。';

  @override
  String get desc_wallarmelevchinin_ex =>
      '壁に背中をつけて立ち、顎を引きます。顎を引いたまま、腕を上げ下げします。首の後ろが壁から離れないように意識します。';

  @override
  String get desc_wallfacingpushheadrot_ex =>
      '壁に向かって立ち、両手を壁につきます。手で壁を軽く押しながら、頭を左右に回します。肩甲骨を安定させたまま行います。';

  @override
  String get desc_wallsilde_ex =>
      '壁に向かって立ち、小指側の側面を壁につけます。腕を「Y」の字にスライドさせながら上げ、肩をすくめないようにします。';

  @override
  String get desc_bridgewband_ex =>
      '仰向けになり膝を立て、骨盤の上にバンドを乗せて手で床に固定します。バンドの抵抗に逆らってお尻を持ち上げます（ブリッジ）。';

  @override
  String get desc_bridgewball_ex =>
      '仰向けになり、膝の間にボールを挟んでブリッジを行います。内ももとお尻を同時に鍛えます。';

  @override
  String get desc_bridgeoneleglift_ex =>
      '仰向けになり膝を立てます。片足を持ち上げ、もう片方の足で床を押してお尻を持ち上げます。骨盤が傾かないように注意します。';

  @override
  String get desc_bridge_ex =>
      '仰向けになり膝を立てます。足の裏で床を押し、お尻を天井に向けて持ち上げます。膝から肩まで一直線になるようにします。';

  @override
  String get desc_antscalene_st =>
      '鎖骨の下に手を置き、皮膚を下に引きます。顔を反対側の斜め上に向け、顎を突き出します。首の前側が伸びるのを感じます。';

  @override
  String get desc_midscalene_st =>
      '鎖骨の上に手を置き、押さえます。顔を正面に向けたまま、頭を反対側に倒します。首の真横が伸びるのを感じます。';

  @override
  String get desc_postscalene_st =>
      '鎖骨の上に手を置き、押さえます。顔を同側の脇の下に向けるように倒します。首の後ろ寄りの側面が伸びるのを感じます。';

  @override
  String get desc_sideplank_ex =>
      '横向きになり、肘をついて体を支えます。頭からかかとまで一直線になるように腰を浮かせ、その姿勢をキープします。';

  @override
  String get desc_sideplankkneebenthalf_ex =>
      '横向きになり、肘をつき、膝を90度に曲げます。膝を支点にして腰を浮かせ、一直線を保ちます。';

  @override
  String get desc_sideplankkneeextendedhalf_ex =>
      '横向きになり、肘をつき、足を伸ばします。腰を浮かせ、上の手や足を上げて負荷を高めることもできます。';

  @override
  String get desc_sideplankkneeextendedarmextended_ex =>
      'サイドプランクの姿勢から、上の腕を天井に向けて伸ばします。バランスを保ちます。';

  @override
  String get desc_flexuppertrapezius_st =>
      '椅子に座り、片手で座面を掴んで肩を固定します。頭を反対側に倒し、さらに手で軽く頭を引いてストレッチを深めます。';

  @override
  String get desc_sideuppertrapezius_st =>
      '椅子に座り、片手で座面を掴みます。顔を正面に向けたまま、頭を真横に倒して首の筋を伸ばします。';

  @override
  String get desc_superman_ex =>
      'うつ伏せになり、両手両足を伸ばします。背中とお尻の力を使って、手と足を同時に床から浮かせます。スーパーマンのように飛びます。';

  @override
  String get desc_supermanoneleglift_ex =>
      'うつ伏せになり、対角線上の手と足（例：右手と左足）を同時に持ち上げます。腰が反りすぎないようお腹に力を入れます。';

  @override
  String get desc_ballwsquat_ex =>
      '壁と背中の間にバランスボールを挟んで立ちます。ボールに寄りかかりながらスクワットを行います。';

  @override
  String get desc_squat_ex =>
      '足を肩幅に開き、お尻を後ろに引くようにしゃがみます。膝がつま先より前に出過ぎないようにし、背中をまっすぐに保ちます。';

  @override
  String get desc_widesquat_ex =>
      '足を肩幅より広く開き、つま先を外に向けます。背筋を伸ばしたまま腰を下ろします。内ももとお尻に効かせます。';

  @override
  String get desc_minisquat_ex =>
      '浅めのスクワットです。膝を少し曲げて腰を落とし、太ももに力を入れて戻ります。膝への負担が少ない運動です。';

  @override
  String get desc_smosquat_ex => 'ワイドスクワットと同様ですが、より深く腰を落とし、相撲の四股のような姿勢をとります。';

  @override
  String get desc_dumbellsquat_ex => 'ダンベルを胸の前やお尻の横で持ってスクワットを行います。負荷を高めます。';

  @override
  String get desc_squatonelegfixedquadriceps_ex =>
      '後ろの椅子に片足の甲を乗せます（ブルガリアンスクワット）。上体を立てたまま前の膝を曲げ、太ももの前を鍛えます。';

  @override
  String get desc_squatonelegfixedglute_ex =>
      '後ろの椅子に片足の甲を乗せます。上体を少し前に倒しながら前の膝を曲げ、お尻を突き出すようにして、お尻の筋肉を鍛えます。';

  @override
  String get desc_achillesstretchwall_ex =>
      '壁に向かって立ち、足を前後に開きます。後ろ足の膝を伸ばしたままかかとを床につけ、壁に体重をかけてふくらはぎを伸ばします。';

  @override
  String get desc_serratusanteriorpushpluselbow_ex =>
      '膝つきのプランク姿勢（肘つき）になります。背中を丸めるように床を強く押し、肩甲骨を開きます。';

  @override
  String get desc_serratusanteriorpushplus_ex =>
      '腕立て伏せの姿勢になります。肘を伸ばしたまま、床を強く押して背中を持ち上げ、肩甲骨を開きます（プッシュアップ・プラス）。';

  @override
  String get desc_serratusanteriorsupinepushplusband_ex =>
      '仰向けになり、背中にバンドを通し両手で持ちます。天井に向かってパンチするように腕を突き出し、肩甲骨を床から浮かせます。';

  @override
  String get desc_serratusanteriorsupinepushplus_ex =>
      '仰向けになり、「前へならえ」をします。天井に指先を届かせるように肩を持ち上げ、肩甲骨を開きます。';

  @override
  String get desc_serratusanteriorstandingpushplusband_ex =>
      '立って背中にバンドを通し、前に向かってパンチするように腕を突き出します。肩甲骨を広げます。';

  @override
  String get desc_shouldermoflexion_ex =>
      '立って、親指を上に向けたまま腕を前から頭の上まで上げます。腰が反らないように注意します。';

  @override
  String get desc_shouldermoabduction_ex =>
      '立って、親指を上に向けたまま腕を横から頭の上まで上げます。肩をすくめないようにします。';

  @override
  String get desc_shouldermoir_ex => 'タオルを背中で縦に持ち、上下に洗うように動かして肩の回旋可動域を広げます。';

  @override
  String get desc_shouldermoext_ex =>
      '壁を背にして立ち、手を後ろについてスクワットのように腰を落とします。肩の前側が伸びるのを感じます。';

  @override
  String get desc_chinsidelying_ex =>
      '横向きに寝ます。頭と背骨を一直線にし、顎を喉元へ引きます。首の位置を整える運動です。';

  @override
  String get desc_piriformis_st =>
      '仰向けになり、片足をもう片方の膝に乗せます（4の字）。下の足の裏を持って胸に引き寄せ、お尻の奥の筋肉を伸ばします。';

  @override
  String get desc_iliopsoasstandingbandpull_ex =>
      '立って足にミニバンドをかけます。片膝をへその高さまで引き上げ、バンドの抵抗に逆らいます。姿勢を崩さないようにします。';

  @override
  String get desc_iliopsoaskettlebelllift_ex =>
      '立って、足の甲にケトルベルを引っかけ、膝を引き上げます。股関節屈筋（腸腰筋）を鍛えます。';

  @override
  String get desc_iliopsoassupinelegraise_ex =>
      '仰向けになり、腰が反らないように注意しながら、両足をまっすぐ上げた状態からゆっくり下ろします。';

  @override
  String get desc_iliopsoasseatedbandpull_ex =>
      '長座で座り、足にバンドをかけます。片膝を胸に引き寄せます。背中が丸まらないようにします。';

  @override
  String get desc_iliopsoasseatedabdbandpull_ex =>
      '長座で座り、バンドをかけたまま膝を引き寄せつつ、外側に開きます。';

  @override
  String get desc_jumpwsoft_ex => '軽くジャンプし、着地音を立てないように膝と股関節を柔らかく使って着地します。';

  @override
  String get desc_calfstretchstairs_ex => '階段の縁につま先で立ち、かかとをゆっくり下げてふくらはぎを伸ばします。';

  @override
  String get desc_calfstretchkneeflexion_st =>
      '壁に向かって足を前後に開きます。後ろ足の膝を曲げながら体重をかけ、アキレス腱に近い部分（ヒラメ筋）を伸ばします。';

  @override
  String get desc_calfstretchbandpull_ex =>
      '足を伸ばして座り、足の裏にバンドやタオルをかけ、手前に引っ張ってふくらはぎを伸ばします。';

  @override
  String get desc_calfstretchwall_ex =>
      '壁に向かって足を前後に開きます。後ろ足の膝を伸ばしたままかかとを床につけ、前の膝を曲げてふくらはぎを伸ばします。';

  @override
  String get desc_calfstretchtowel_st => '足を伸ばして座り、タオルを足にかけて手前に引きます。';

  @override
  String get desc_gmedkneeflexlegup_ex =>
      '横向きに寝て膝を90度に曲げます。上の足をそのままの形で真上に持ち上げます。骨盤が開かないように注意します。';

  @override
  String get desc_gmedkneeextlegup_ex =>
      '横向きに寝て、下の足は曲げ、上の足は伸ばします。上の足を真上に持ち上げます。つま先が上を向かないようにします。';

  @override
  String get desc_gmedbandflexlegup_ex => '膝上にバンドを巻いて、横向きで膝を曲げた脚上げを行います。';

  @override
  String get desc_gmedbandextlegup_ex => '膝上にバンドを巻いて、横向きで伸ばした脚上げを行います。';

  @override
  String get desc_gmedwall_ex => '壁の横に立ち、壁側の足を上げて膝を壁に押し付けます。軸足の中殿筋を使って支えます。';

  @override
  String get desc_gmedbridge_ex =>
      '膝上にバンドを巻いてブリッジを行います。膝が内側に入らないようにバンドを押し広げながらお尻を上げます。';

  @override
  String get desc_gmedbandstand_ex =>
      '膝上にバンドを巻いて立ち、中腰になります。膝を外側に開くように力を入れ続けます（カニ歩きの姿勢）。';

  @override
  String get desc_kettleswing_ex =>
      '両手でケトルベルを持ち、股関節を折り曲げてから、お尻の爆発力でケトルベルを胸の高さまで振り上げます。';

  @override
  String get desc_kettlesquat_ex => '胸の前でケトルベルを持ってスクワットを行います（ゴブレットスクワット）。';

  @override
  String get desc_clamshell_ex =>
      '横向きに寝て膝を曲げます。かかとをつけたまま、上の膝を貝殻のように開きます。お尻の横の筋肉を使います。';

  @override
  String get desc_clamshellband_ex => '膝上にバンドを巻いてクラムシェルを行います。';

  @override
  String get desc_chintuckseated_ex => '座った状態で顎を水平に後ろへ引きます。二重あごを作る動きです。';

  @override
  String get desc_chintuckplank_ex => 'プランクの姿勢で、頭が落ちないように顎を引き、後頭部を天井へ押し上げます。';

  @override
  String get desc_shortfoot_ex =>
      '足の指を曲げずに、親指の付け根とかかとを近づけるように力を入れ、土踏まず（アーチ）を高くします。';

  @override
  String get desc_footsciss_ex => '足の指でチョキを作ります（親指を上げて他を下げる、逆にする）。';

  @override
  String get desc_flatfootexercisebandgrab_ex => '足の指でバンドを手繰り寄せたり掴んだりします。';

  @override
  String get desc_flatfootexercisebandrockpaperscissors_ex =>
      'バンドの抵抗に逆らって足の指を動かします。';

  @override
  String get desc_flatfootexercisetowelgrab_ex =>
      '床に置いたタオルを足の指で手繰り寄せます（タオルギャザー）。';

  @override
  String get desc_onelegflatfootshortfoot_ex => '片足立ちでショートフット（アーチを作る運動）を行います。';

  @override
  String get desc_plank_ex => '肘とつま先を床につき、頭からかかとまで板のようにまっすぐに保ちます。';

  @override
  String get desc_plankhalf_ex => '膝をついて行うプランクです。';

  @override
  String get desc_plankhalfkneebent_ex => '膝をつき、足を持ち上げて行うプランクです。';

  @override
  String get desc_hamstringstretchfigure4_st =>
      '仰向けになり、片足を4の字に組みます。組んだ足の間から手を通し、太ももを胸に引き寄せます。';

  @override
  String get desc_hamstringstretchtowel_st =>
      '仰向けになり、片足の裏にタオルをかけて天井へ伸ばし、タオルを引いて太もも裏を伸ばします。';

  @override
  String get desc_hamstringstandingkneeflexion_ex =>
      '立って、バンドを足首にかけ、かかとをお尻に近づけるように膝を曲げます（レッグカール）。';

  @override
  String get desc_hamstringpronekneeflexion_ex =>
      'うつ伏せになり、バンドの抵抗を感じながらかかとをお尻に近づけます。';

  @override
  String get desc_supinelumbarkneepull_ex => '仰向けになり、両膝を抱えて胸に引き寄せ、腰を丸めて伸ばします。';

  @override
  String get desc_lumbarextensionhandwalk_ex =>
      'うつ伏せになり、手で床を押して上体を起こします。腰が痛くない範囲で行います。';

  @override
  String get desc_lumbarextensionsphinx_ex =>
      'うつ伏せから肘をついて上体を起こします（スフィンクスのポーズ）。';

  @override
  String get desc_lumbarextensionchin_ex =>
      'うつ伏せになり、顎の下で手を組み、リラックスして腰のカーブを作ります。';

  @override
  String get desc_lumbarextensionelbowextension_ex =>
      'うつ伏せから肘を伸ばして上体を高く起こします（コブラのポーズ）。';

  @override
  String get desc_rotatorcuff90abductionexternalrotation_ex =>
      '腕を横に上げ肘を90度に曲げます。肘の位置を変えずに手を上（後ろ）に向けます（バンド使用）。';

  @override
  String get desc_rotatorcuff90abductioninternalrotation_ex =>
      '腕を横に上げ肘を90度に曲げます。肘の位置を変えずに手を下（前）に向けます（バンド使用）。';

  @override
  String get desc_rotatorcuffexternalrotation_ex =>
      '脇を締め、肘を90度に曲げます。前腕を外側に開きます（外旋）。';

  @override
  String get desc_rotatorcuffinternalrotation_ex =>
      '脇を締め、肘を90度に曲げます。前腕をお腹の方へ閉じます（内旋）。';

  @override
  String get desc_rotatorcuffserratusinfraspinatus_ex =>
      'バンドを持ち、前腕を平行に保ったまま壁を登るように動かします。';

  @override
  String get desc_suboccipitalreleasefinger_rel => '後頭部のくぼみ（首の付け根）を指で押してほぐします。';

  @override
  String get desc_suboccipitalreleasefoamroller_rel =>
      '首の枕のようにフォームローラーを当て、首を左右に小さく振って後頭下筋群をほぐします。';

  @override
  String get desc_scm_st => '鎖骨を押さえ、顔を反対側の斜め上に向け、首の前横の筋肉（胸鎖乳突筋）を伸ばします。';

  @override
  String get desc_thoracicmobilityflexion_ex => '椅子に座り、手を前で組み、背中を丸めて肩甲骨を開きます。';

  @override
  String get desc_thoracicmobilityelbowflexionextension_ex =>
      '頭の後ろで手を組み、胸を開いて反らし、次に肘を閉じて丸まります。';

  @override
  String get desc_thoracicmobilityarmextensionextension_ex =>
      '椅子に座り、腕を大きく広げて胸を反らせます。';

  @override
  String get desc_foamthoracicext_ex =>
      '背中の上部（肩甲骨あたり）にフォームローラーを当て、仰向けになって胸を開きます。';

  @override
  String get desc_thoracicrotationquadruped_ex =>
      '四つん這いで片手を頭の後ろに置き、肘を天井に向けるように体をねじります。';

  @override
  String get desc_thoracicmoseatopen_ex => '椅子に座り、片手を後ろに大きく回して胸を開きます。';

  @override
  String get desc_thoracicmoseatarmopen_ex =>
      '椅子に座り、両腕を前に伸ばした状態から、弓を引くように片腕を後ろに引いて体をねじります。';

  @override
  String get desc_thoracicmoseated_ex => '椅子に座り頭の後ろで手を組み、上半身だけを左右に回旋させます。';

  @override
  String get desc_thoracicrotarmopenquadruped_ex =>
      '四つん這いで片腕を天井に向けて伸ばし、体を大きくねじります。';

  @override
  String get desc_thoracicrotationfoamroller_ex =>
      '横向きに寝て上の膝をローラーに乗せ（骨盤固定）、腕と胸を開いて後ろにねじります。';

  @override
  String get desc_hiphingeballpushup_ex => 'バランスボールに座り、背筋を伸ばしたまま股関節から前傾します。';

  @override
  String get desc_hiphingefoamroller_ex =>
      '立って太ももの付け根にローラー等を当て、背筋を伸ばしたままお辞儀をします（ヒップヒンジ）。';

  @override
  String get desc_golflungetrunkrotation_ex => 'ランジの姿勢で上体を回旋させます。';

  @override
  String get desc_golfbandtrunkrotation_ex =>
      'バンドを持ってゴルフのアドレス姿勢をとり、テークバックのように体をねじります。';

  @override
  String get desc_golfholdingbandtrunkrotation_ex =>
      'バンドを両手で持ち、下半身を固定したまま上体を左右に回します。';

  @override
  String get desc_golfswing_ex => 'バンドやクラブを持って、ゆっくりとスイング動作を行います。';

  @override
  String get desc_golfforwardmoveswing_ex => 'ステップを踏んで体重移動をしながらスイングを行います。';

  @override
  String get desc_golfsidemovetrunkrotation_ex => '横にステップし、踏み込んでから体を回します。';

  @override
  String get desc_golfstatictrunkrotation_ex =>
      '下半身を完全に止めた状態で、胸郭（胸周り）だけを回旋させます。';

  @override
  String get desc_golftrunkrotationstabilization_ex =>
      'バランスボールの上で仰向けになり（ブリッジ）、腕を左右に振って体幹を安定させます。';

  @override
  String get desc_golftrunkstabilization_ex => 'バランスボールの上でブリッジをし、姿勢をキープします。';

  @override
  String get desc_golffoamrollertrunkrotation_ex =>
      'ランジ姿勢でフォームローラーを持ち、体をねじります。';

  @override
  String get desc_lungejack_ex => 'ジャンプしてランジの姿勢になり、またジャンプして戻ります。';

  @override
  String get desc_mountainclimber_ex => 'プランクの姿勢から、走るように交互に膝を胸に引き寄せます。';

  @override
  String get desc_torsotwist_ex => '立って、リズミカルに体を左右にねじります。';

  @override
  String get desc_bicyclecrunch_ex => '仰向けで自転車を漕ぐように足を動かしながら、対角の肘と膝を近づけます。';

  @override
  String get desc_skaterhops_ex => 'スケート選手のように左右にジャンプして片足で着地します。';

  @override
  String get desc_stancejack_ex => '足を閉じた状態からジャンプしてスクワットし、片手で床をタッチします。';

  @override
  String get desc_slowburpee_ex => 'ゆっくりとした動作で、手をつき、足を後ろに伸ばし、戻って立ち上がります。';

  @override
  String get desc_sidelegraise_ex => '立って片足を真横に持ち上げます。';

  @override
  String get desc_jumpingjack_ex => 'ジャンプして手足を開き、またジャンプして閉じます。';

  @override
  String get desc_walkinginplace_ex => 'その場で大きく腕を振って足踏みします。';

  @override
  String get desc_jumpinplace_ex => 'その場で軽く連続ジャンプします（縄跳びのように）。';

  @override
  String get desc_jumpfrontarm_ex => '腕を前に出しながらジャンプして足を開閉します。';

  @override
  String get desc_fastfeet_ex => '足を肩幅に開き、その場でできるだけ速く細かく足踏みします。';

  @override
  String get desc_flyjack_ex => '腕を横に広げながらジャンプして足を開閉します。';

  @override
  String get desc_plankleglift_ex => 'プランクの姿勢から、片足をまっすぐ持ち上げます。';

  @override
  String get desc_highkneejack_ex => '膝を高く上げながらジャンプし、太ももの下で手を叩きます。';

  @override
  String get desc_restcardiorunning_ex => '休憩中に軽くその場でジョギングをして心拍数を維持します。';

  @override
  String get desc_crossovertoetouch_ex => '立って足をクロスさせ、前屈してつま先をタッチします。';

  @override
  String get desc_trunkkick_ex => '立ったまま足を高く蹴り上げ、反対の手でつま先をタッチします。';

  @override
  String get desc_trunkflex_ex => '立って体を真横に倒し、脇腹を伸ばします。';

  @override
  String get cat_core => '体幹安定性 (コア)';

  @override
  String get cat_chin_tuck => 'チンタック (顎引き)';

  @override
  String get cat_neck => '首の運動';

  @override
  String get cat_chest_stretch => '胸のストレッチ';

  @override
  String get cat_thoracic_mobility => '胸椎の可動性';

  @override
  String get cat_shoulder_stability => '肩の安定性';

  @override
  String get cat_band_pull => 'バンドプル';

  @override
  String get cat_lumbar_flexion => '腰椎屈曲 (丸める)';

  @override
  String get cat_lumbar_extension => '腰椎伸展 (反らす)';

  @override
  String get cat_lower_body_stretch => '下半身ストレッチ';

  @override
  String get cat_hip_flexion => '股関節屈曲';

  @override
  String get cat_hip_adduction => '股関節内転';

  @override
  String get cat_quadriceps => '大腿四頭筋 (前もも)';

  @override
  String get cat_iliopsoas => '腸腰筋';

  @override
  String get cat_gluteus_maximus => '大殿筋 (お尻)';

  @override
  String get cat_gluteus_medius => '中殿筋 (横のお尻)';

  @override
  String get cat_ankle_foot => '足首/足';

  @override
  String get cat_flat_foot => '扁平足ケア';

  @override
  String get cat_quadruped => '四つん這い運動';

  @override
  String get cat_bridge => 'ブリッジ';

  @override
  String get cat_clamshell => 'クラムシェル';

  @override
  String get cat_plank => 'プランク';

  @override
  String get cat_lunge => 'ランジ';

  @override
  String get cat_squat => 'スクワット';

  @override
  String get cat_deadlift => 'デッドリフト';

  @override
  String get cat_hip_hinge => 'ヒップヒンジ (股関節の折り曲げ)';

  @override
  String get cat_monster_walk => 'モンスターウォーク';

  @override
  String get cat_kettlebell => 'ケトルベル';

  @override
  String get cat_wall_exercise => '壁を使った運動';

  @override
  String get cat_diet_short_term => '短期集中ダイエット';

  @override
  String get ex_hip_hinge_foamroller => 'ヒップヒンジ (フォームローラー)';

  @override
  String get ex_hip_hinge_ball_pushup => 'ヒップヒンジ (ボールプッシュアップ)';

  @override
  String get ex_kettlebell_swing => 'ケトルベル・スイング';

  @override
  String get ex_deadlift_single_leg => 'シングルレッグ・デッドリフト';

  @override
  String get ex_deadlift_wall_single_leg => 'シングルレッグ・デッドリフト (壁)';

  @override
  String get ex_deadlift_single_leg_fixed => 'シングルレッグ・デッドリフト (固定)';

  @override
  String get ex_thoracic_rot_quadruped => '胸椎回旋 (四つん這い)';

  @override
  String get ex_thoracic_rot_arm_open_quad => '胸椎回旋アームオープン (四つん這い)';

  @override
  String get ex_thoracic_rot_foamroller => '胸椎回旋 (フォームローラー)';

  @override
  String get ex_thoracic_rot_seated => '胸椎回旋 (座位)';

  @override
  String get ex_thoracic_rot_seat_open => '胸椎回旋 (座位オープン)';

  @override
  String get ex_thoracic_rot_seat_arm_open => '胸椎回旋 (座位アームオープン)';

  @override
  String get ex_foam_thoracic_ext => '胸椎伸展 (フォームローラー)';

  @override
  String get ex_thoracic_mobility_flex => '胸椎可動性 (屈曲)';

  @override
  String get ex_thoracic_mobility_elbow_flex_ext => '胸椎可動性 (肘屈伸)';

  @override
  String get ex_thoracic_mobility_arm_ext_ext => '胸椎可動性 (腕伸展)';

  @override
  String get ex_band_pull_trunk_ext => 'バンドプル (体幹伸展)';

  @override
  String get ex_cat_camel => 'キャット・キャメル (猫と牛)';

  @override
  String get ex_supine_lumbar_knee_pull => '腰椎屈曲 (ニー・プル)';

  @override
  String get ex_pelvic_posterior_tilt => '骨盤後傾運動';

  @override
  String get ex_trunk_flex => '体幹側屈';

  @override
  String get ex_crossover_toe_touch => 'クロスオーバー・トゥ・タッチ';

  @override
  String get ex_foot_muscle_massage => '足裏マッサージ';

  @override
  String get ex_short_foot => 'ショートフット運動';

  @override
  String get ex_one_leg_short_foot => '片足ショートフット';

  @override
  String get ex_ankle_inversion_seated_band => '足首内返し (座位バンド)';

  @override
  String get ex_towel_grab => 'タオルギャザー';

  @override
  String get ex_band_grab => 'バンドギャザー';

  @override
  String get ex_foot_rock_paper_scissors => '足じゃんけん';

  @override
  String get ex_band_foot_rock_paper_scissors => 'バンド足じゃんけん';

  @override
  String get ex_clamshell => 'クラムシェル';

  @override
  String get ex_clamshell_band => 'クラムシェル (バンド)';

  @override
  String get ex_gmed_knee_flex_leg_up => '中殿筋レッグアップ (膝曲げ)';

  @override
  String get ex_gmed_band_flex_leg_up => 'バンド中殿筋レッグアップ';

  @override
  String get ex_kettlebell_squat => 'ケトルベル・スクワット';

  @override
  String get ex_iliopsoas_standing_band_pull => '腸腰筋バンドプル (立位)';

  @override
  String get ex_iliopsoas_kettlebell_lift => '腸腰筋ケトルベルリフト';

  @override
  String get ex_iliopsoas_supine_leg_raise => '腸腰筋レッグレイズ (仰向け)';

  @override
  String get ex_iliopsoas_seated_band_pull => '腸腰筋バンドプル (座位)';

  @override
  String get ex_iliopsoas_seated_abd_band_pull => '腸腰筋外転バンドプル (座位)';

  @override
  String get ex_foam_hip_flex_knee_flex => 'フォームローラー股関節屈曲 (膝曲げ)';

  @override
  String get ex_foam_hip_flex_knee_ext => 'フォームローラー股関節屈曲 (膝伸ばし)';

  @override
  String get ex_squat => 'スクワット';

  @override
  String get ex_wide_squat => 'ワイドスクワット';

  @override
  String get ex_mini_squat => 'ミニスクワット';

  @override
  String get ex_sumo_squat => 'スモウスクワット';

  @override
  String get ex_dumbbell_squat => 'ダンベルスクワット';

  @override
  String get ex_ball_squat => 'ボールスクワット';

  @override
  String get ex_squat_one_leg_fixed_quad => '片足スクワット (前もも)';

  @override
  String get ex_squat_one_leg_fixed_glute => '片足スクワット (お尻)';

  @override
  String get ex_lumbar_ext_sphinx => '腰椎伸展 (スフィンクス)';

  @override
  String get ex_lumbar_ext_elbow_ext => '腰椎伸展 (肘伸ばし)';

  @override
  String get ex_lumbar_ext_hand_walk => '腰椎伸展 (ハンドウォーク)';

  @override
  String get ex_lumbar_ext_chin => '腰椎伸展 (顎乗せ)';

  @override
  String get ex_superman => 'スーパーマン';

  @override
  String get ex_superman_one_leg => 'スーパーマン (片足)';

  @override
  String get ex_bird_dog => 'バードドッグ';

  @override
  String get ex_pelvic_anterior_tilt => '骨盤前傾運動';

  @override
  String get ex_plank => 'プランク';

  @override
  String get ex_plank_half => 'ハーフプランク';

  @override
  String get ex_plank_half_knee_bent => 'ハーフプランク (膝曲げ)';

  @override
  String get ex_side_plank => 'サイドプランク';

  @override
  String get ex_side_plank_knee_bent_half => 'サイドプランク (膝曲げ)';

  @override
  String get ex_side_plank_knee_ext_half => 'サイドプランク (脚伸ばし)';

  @override
  String get ex_side_plank_knee_ext_arm_ext => 'サイドプランク (腕伸ばし)';

  @override
  String get ex_bridge => 'ブリッジ';

  @override
  String get ex_bridge_one_leg => '片足ブリッジ';

  @override
  String get ex_bridge_band => 'ブリッジ (バンド)';

  @override
  String get ex_bridge_ball => 'ブリッジ (ボール)';

  @override
  String get ex_hip_adductor_bridge_ball => '内転筋ブリッジ (ボール)';

  @override
  String get ex_gmed_bridge => '中殿筋ブリッジ';

  @override
  String get ex_bridge_knee_ext => 'ブリッジ (膝伸展)';

  @override
  String get ex_bridge_knee_ext_hold => 'ブリッジ (膝伸展キープ)';

  @override
  String get ex_bridge_knee_ext_circle => 'ブリッジ (膝サークル)';

  @override
  String get ex_wall_slide => 'ウォールスライド';

  @override
  String get ex_wall_arm_elev => '壁で腕上げ';

  @override
  String get ex_wall_arm_elev_chin_in => '壁で腕上げ (顎引き)';

  @override
  String get ex_wall_arm_elev_head_rot => '壁で腕上げ (首回旋)';

  @override
  String get ex_wall_head_rot => '壁で首回旋';

  @override
  String get ex_gmed_wall => '中殿筋運動 (壁)';

  @override
  String get ex_calf_stretch_wall => 'ふくらはぎストレッチ (壁)';

  @override
  String get ex_achilles_stretch_wall => 'アキレス腱ストレッチ (壁)';

  @override
  String get ex_chest_stretch_wall => '胸のストレッチ (壁)';

  @override
  String get ex_band_pull_apart => 'バンド・プルアパート';

  @override
  String get ex_band_pull_standing_row_1 => 'バンド・ロウイング (立位1)';

  @override
  String get ex_band_pull_standing_row_2 => 'バンド・ロウイング (立位2)';

  @override
  String get ex_band_face_pull => 'フェイスプル';

  @override
  String get ex_band_pull_trunk_rot => 'バンドプル体幹回旋';

  @override
  String get ex_band_pull_quadruped => 'バンドプル (四つん這い)';

  @override
  String get ex_ankle_eversion_seated_band => '足首外返し (座位バンド)';

  @override
  String get ex_ankle_mobility_writing => '足首文字書き運動';

  @override
  String get ex_ankle_mobility_band_lunge => '足首可動域 (バンドランジ)';

  @override
  String get ex_ankle_mobility_standing_dorsi_band => '立位背屈 (バンド)';

  @override
  String get ex_ankle_mobility_plantar_band => '底屈運動 (バンド)';

  @override
  String get ex_in_calf_raise => '内側カーフレイズ';

  @override
  String get ex_e_calf_raise_ev => '外側カーフレイズ';

  @override
  String get ex_calf_stretch_knee_flex => 'ふくらはぎストレッチ (膝曲げ)';

  @override
  String get ex_calf_raise => 'カーフレイズ';

  @override
  String get ex_heel_raise_ball => 'ヒールレイズ (ボール)';

  @override
  String get ex_knee_flex_calf_raise => '膝曲げカーフレイズ';

  @override
  String get ex_monster_walk_side => 'モンスターウォーク (横)';

  @override
  String get ex_monster_walk_forward => 'モンスターウォーク (前)';

  @override
  String get ex_monster_walk_stationary_forward => 'モンスターウォーク (その場)';

  @override
  String get ex_neck_iso_lateral => '首アイソメトリック (横)';

  @override
  String get ex_neck_iso_extension => '首アイソメトリック (後)';

  @override
  String get ex_neck_iso_rotation => '首アイソメトリック (回旋)';

  @override
  String get ex_neck_ext_range => '首伸展可動域';

  @override
  String get ex_neck_rot_range => '首回旋可動域';

  @override
  String get ex_suboccipital_rel_finger => '後頭下筋リリース (指)';

  @override
  String get ex_suboccipital_rel_foamroller => '後頭下筋リリース (ローラー)';

  @override
  String get ex_scm_stretch => '胸鎖乳突筋ストレッチ';

  @override
  String get ex_levator_scap_stretch => '肩甲挙筋ストレッチ';

  @override
  String get ex_upper_trap_stretch_front => '僧帽筋ストレッチ (前)';

  @override
  String get ex_upper_trap_stretch_side => '僧帽筋ストレッチ (横)';

  @override
  String get ex_mid_scalene_stretch => '中斜角筋ストレッチ';

  @override
  String get ex_post_scalene_stretch => '後斜角筋ストレッチ';

  @override
  String get ex_ant_scalene_stretch => '前斜角筋ストレッチ';

  @override
  String get ex_neck_stretch_arm_open => '首ストレッチ (腕開き)';

  @override
  String get ex_neck_traction_occiput => '首の牽引 (後頭部)';

  @override
  String get ex_neck_traction_chin => '首の牽引 (顎)';

  @override
  String get ex_mini_lunge => 'ミニランジ';

  @override
  String get ex_forward_lunge => 'フォワードランジ';

  @override
  String get ex_reverse_lunge => 'リバースランジ';

  @override
  String get ex_side_lunge => 'サイドランジ';

  @override
  String get ex_oblique_lunge => 'オブリークランジ';

  @override
  String get ex_lunge_twist_forward => 'ランジ・ツイスト (前)';

  @override
  String get ex_lunge_twist_backward => 'ランジ・ツイスト (後)';

  @override
  String get ex_chest_stretch_lunge => '胸ストレッチ (ランジ)';

  @override
  String get ex_glute_max_frog_lift => 'カエル足ヒップリフト';

  @override
  String get ex_prone_leg_raise => 'うつ伏せレッグレイズ';

  @override
  String get ex_glute_max_df_knee_flex_lift => '大殿筋リフト (背屈/膝曲げ)';

  @override
  String get ex_glute_max_df_knee_ext_lift => '大殿筋リフト (背屈/膝伸展)';

  @override
  String get ex_glute_max_pf_knee_flex_lift => '大殿筋リフト (底屈/膝曲げ)';

  @override
  String get ex_glute_max_pf_knee_ext_lift => '大殿筋リフト (底屈/膝伸展)';

  @override
  String get ex_glute_max_stand_lift => '立位大殿筋リフト';

  @override
  String get ex_quad_forward => '四つん這い前進';

  @override
  String get ex_quad_backward => '四つん這い後退';

  @override
  String get ex_scap_mo_quad_backward => '四つん這い肩甲骨運動';

  @override
  String get ex_quadruped_chin => '四つん這いチンタック';

  @override
  String get ex_quadruped_head_rot => '四つん這いヘッドローテーション';

  @override
  String get ex_lat_stretch_quad => '広背筋ストレッチ (四つん這い)';

  @override
  String get ex_rhomboid_stretch_quad => '菱形筋ストレッチ (四つん這い)';

  @override
  String get ex_cervical_retraction => '頚椎リトラクション';

  @override
  String get ex_supine_chin => '仰向けチンタック';

  @override
  String get ex_chin_tuck_seated => '座位チンタック';

  @override
  String get ex_chin_side_lying => '横向きチンタック';

  @override
  String get ex_chin_tuck_plank => 'プランク・チンタック';

  @override
  String get ex_supine_chin_elev => '仰向け顎上げ';

  @override
  String get ex_supine_head_elev_chin => '仰向け頭上げ';

  @override
  String get ex_deadbug_core => 'デッドバグ (コア集中)';

  @override
  String get ex_ball_deadbug => 'ボール・デッドバグ';

  @override
  String get ex_deadbug => 'デッドバグ';

  @override
  String get ex_bicycle_crunch => 'バイシクルクランチ';

  @override
  String get ex_adductor_frog_stretch => '内転筋フロッグストレッチ';

  @override
  String get ex_adductor_backward_stretch => '内転筋バックワードストレッチ';

  @override
  String get ex_hip_adductor_side_plank_1 => '内転筋サイドプランク 1';

  @override
  String get ex_hip_adductor_side_plank_2 => '内転筋サイドプランク 2';

  @override
  String get ex_hip_adductor_side_leg_raise => '内転筋サイドレッグレイズ';

  @override
  String get ex_foam_hip_adduct_frog => 'フォームローラー内転筋フロッグ';

  @override
  String get ex_hip_flexor_stretch => '股関節屈筋ストレッチ';

  @override
  String get ex_foam_hip_flex_stretch => 'フォームローラー股関節ストレッチ';

  @override
  String get ex_foam_hip_rf_stretch => 'フォームローラー大腿直筋ストレッチ';

  @override
  String get ex_chest_stretch_arm_lunge => '胸ストレッチ (腕ランジ)';

  @override
  String get ex_piriformis_stretch => '梨状筋ストレッチ';

  @override
  String get ex_foam_hip_relax => '股関節リラックス (ローラー)';

  @override
  String get ex_hamstring_stretch_figure4 => 'ハムストリング4の字ストレッチ';

  @override
  String get ex_hamstring_stretch_towel => 'ハムストリングタオルストレッチ';

  @override
  String get ex_tfl_stretch => '大腿筋膜張筋ストレッチ';

  @override
  String get ex_tfl_roll_release => '大腿筋膜張筋リリース';

  @override
  String get ex_calf_stretch_towel => 'ふくらはぎタオルストレッチ';

  @override
  String get ex_calf_stretch_stairs => 'ふくらはぎ階段ストレッチ';

  @override
  String get ex_towel_knee_ext_hold => 'タオル膝伸展キープ';

  @override
  String get ex_foam_knee_ext_hold => 'ローラー膝伸展キープ';

  @override
  String get ex_sit_knee_up_down => '座位膝上下運動';

  @override
  String get ex_sit_knee_ext => '座位膝伸展';

  @override
  String get ex_sit_knee_ext_band => '座位膝伸展 (バンド)';

  @override
  String get ex_side_leg_raise => 'サイドレッグレイズ';

  @override
  String get ex_gmed_knee_ext_leg_up => '中殿筋レッグアップ (膝伸展)';

  @override
  String get ex_gmed_band_ext_leg_up => 'バンド中殿筋レッグアップ (伸展)';

  @override
  String get ex_gmed_band_stand => '立位中殿筋バンド';

  @override
  String get ex_rotator_ext_rot => 'ローテーターカフ外旋';

  @override
  String get ex_rotator_int_rot => 'ローテーターカフ内旋';

  @override
  String get ex_rotator_90abd_ext_rot => '90度外転外旋';

  @override
  String get ex_rotator_90abd_int_rot => '90度外転内旋';

  @override
  String get ex_rotator_serratus_infra => '前鋸筋/棘下筋運動';

  @override
  String get ex_scap_stabil_90t => '肩甲骨安定化 90T';

  @override
  String get ex_scap_stabil_90w => '肩甲骨安定化 90W';

  @override
  String get ex_scap_stabil_ut_inhibit => '肩甲骨安定化 (僧帽筋抑制)';

  @override
  String get ex_scap_stabil_ut_active => '肩甲骨安定化 (僧帽筋活性)';

  @override
  String get ex_scap_retraction => '肩甲骨リトラクション (寄せ)';

  @override
  String get ex_serratus_push_plus_elbow => 'プッシュアップ・プラス (肘)';

  @override
  String get ex_serratus_push_plus => 'プッシュアップ・プラス';

  @override
  String get ex_serratus_supine_push_plus_band => '仰向けプッシュプラス (バンド)';

  @override
  String get ex_serratus_supine_push_plus => '仰向けプッシュプラス';

  @override
  String get ex_serratus_stand_push_plus_band => '立位プッシュプラス (バンド)';

  @override
  String get ex_prone_ii => 'うつ伏せ II';

  @override
  String get ex_prone_t => 'うつ伏せ T';

  @override
  String get ex_prone_w => 'うつ伏せ W';

  @override
  String get ex_prone_y => 'うつ伏せ Y';

  @override
  String get ex_shoulder_mo_flex => '肩可動域 (屈曲)';

  @override
  String get ex_shoulder_mo_abd => '肩可動域 (外転)';

  @override
  String get ex_shoulder_mo_ir => '肩可動域 (内旋)';

  @override
  String get ex_shoulder_mo_ext => '肩可動域 (伸展)';

  @override
  String get ex_walking_in_place => 'その場で足踏み';

  @override
  String get ex_jump_in_place => 'その場でジャンプ';

  @override
  String get ex_jump_front_arm => 'フロントアームジャンプ';

  @override
  String get ex_slow_burpee => 'スローバーピー';

  @override
  String get ex_fly_jack => 'フライジャック';

  @override
  String get ex_mountain_climber => 'マウンテンクライマー';

  @override
  String get ex_high_knee_jack => 'ハイニージャック';

  @override
  String get ex_fast_feet => 'ファストフィート';

  @override
  String get ex_jumping_jack => 'ジャンピングジャック';

  @override
  String get ex_plank_leg_lift => 'プランクレッグリフト';

  @override
  String get ex_plank_full => 'フルプランク';

  @override
  String get ex_lunge_jack => 'ランジジャック';

  @override
  String get ex_skater_hops => 'スケーターホップ';

  @override
  String get ex_trunk_kick => 'トランクキック';

  @override
  String get ex_stance_jack => 'スタンスジャック';

  @override
  String get ex_torso_twist => 'トルソツイスト';

  @override
  String get ex_torso_stretch => '胴体ストレッチ';

  @override
  String get ex_hip_stretch => '股関節ストレッチ';

  @override
  String get ex_hamstring_stretch => 'ハムストリングストレッチ';

  @override
  String get ex_neck_stretch => '首ストレッチ';

  @override
  String get ex_golf_lunge_trunk_rot => 'ゴルフランジ体幹回旋';

  @override
  String get ex_golf_band_trunk_rot => 'ゴルフバンド体幹回旋';

  @override
  String get ex_golf_holding_band_trunk_rot => 'ゴルフバンド保持回旋';

  @override
  String get ex_golf_swing => 'ゴルフスイング練習';

  @override
  String get ex_golf_fwd_move_trunk_rot => '前方移動体幹回旋';

  @override
  String get ex_golf_fwd_move_swing => '前方移動スイング';

  @override
  String get ex_golf_side_move_trunk_rot => '横移動体幹回旋';

  @override
  String get ex_golf_static_trunk_rot => '静的体幹回旋';

  @override
  String get ex_golf_trunk_rot_stabil => '体幹回旋安定化';

  @override
  String get ex_golf_trunk_stabil => '体幹安定化';

  @override
  String get ex_golf_foam_trunk_rot => 'フォームローラー体幹回旋';

  @override
  String get ex_supine_head_rot => '仰向け頭部回旋';

  @override
  String get ex_supine_ele_chin_rot => '仰向け挙上顎回旋';

  @override
  String get ex_vmo_strengthen => '内側広筋強化';

  @override
  String get ex_ankle_mobility_seated_dorsi_band => '座位背屈 (バンド)';

  @override
  String get ex_foam_hip_circle => 'ヒップサークル (ローラー)';

  @override
  String get ex_foam_hip_one_circle => 'ワンレッグ・ヒップサークル';

  @override
  String get ex_heel_goblet_squat => 'ヒール・ゴブレットスクワット';

  @override
  String get ex_calf_stretch_band_pull => 'ふくらはぎストレッチ (バンド)';

  @override
  String get ex_band_foot_rock_paper_scissors_alt => 'バンド足じゃんけん (交互)';

  @override
  String get ex_hamstring_stand_knee_flex => '立位ハムストリングカール';

  @override
  String get ex_hamstring_prone_knee_flex => 'うつ伏せハムストリングカール';

  @override
  String get ex_rest_cardio_running => '休憩有酸素 (ランニング)';

  @override
  String get ex_jump_soft_landing => 'ソフトランディング・ジャンプ';

  @override
  String get ex_ces => 'ストレートネック推奨運動';

  @override
  String get ex_cfs => '頭部前方突出 (スマホ首) 推奨運動';

  @override
  String get ex_tes => '平背推奨運動';

  @override
  String get ex_tfs => '猫背推奨運動';

  @override
  String get ex_les => '反り腰 (腰椎前弯) 推奨運動';

  @override
  String get ex_lfs => '腰椎後弯推奨運動';

  @override
  String get ex_pat => '骨盤前傾推奨運動';

  @override
  String get ex_ppt => '骨盤後傾推奨運動';

  @override
  String get ex_hadds => '股関節内転推奨運動';

  @override
  String get ex_habds => '股関節外転推奨運動';

  @override
  String get ex_kval => 'X脚推奨運動';

  @override
  String get ex_kvar => 'O脚推奨運動';

  @override
  String get ex_ps => '扁平足推奨運動';

  @override
  String get ex_ss => 'ハイアーチ推奨運動';

  @override
  String get dateLabel => '日付';

  @override
  String get value => '値';

  @override
  String get diagnosisName => '分析名';

  @override
  String get pdfGenerating => 'PDFレポート作成中...';

  @override
  String get viewCustomExercise => '推奨運動を見る';

  @override
  String get m_biceps_femoris_short => '大腿二頭筋 (短頭)';

  @override
  String get m_tfl => '大腿筋膜張筋 (TFL)';

  @override
  String get m_lat_gastrocnemius => '腓腹筋外側頭';

  @override
  String get m_soleus => 'ヒラメ筋';

  @override
  String get m_gluteus_med_max => '中殿筋/大殿筋';

  @override
  String get m_medial_hamstring => '内側ハムストリングス';

  @override
  String get m_gracilis => '薄筋';

  @override
  String get m_sartorius => '縫工筋';

  @override
  String get m_popliteus => '膝窩筋';

  @override
  String get m_biceps_femoris => '大腿二頭筋';

  @override
  String get m_peroneal => '腓骨筋群';

  @override
  String get m_gluteus_medius => '中殿筋';

  @override
  String get m_tibialis_ant_post => '前脛骨筋/後脛骨筋';

  @override
  String get m_adductor => '内転筋群';

  @override
  String get m_vastus_lateralis => '外側広筋';

  @override
  String get m_gluteus_maximus => '大殿筋';

  @override
  String get m_vmo => '内側広筋斜頭 (VMO)';

  @override
  String get m_gluteus_minimus => '小殿筋';

  @override
  String get m_piriformis => '梨状筋';

  @override
  String get m_rectus_abdominis => '腹直筋';

  @override
  String get m_ext_oblique => '外腹斜筋';

  @override
  String get m_hip_flexor => '股関節屈筋群';

  @override
  String get m_gastrocnemius => '腓腹筋';

  @override
  String get m_core_stabilizers => '深層コア安定筋';

  @override
  String get m_erector_spinae => '脊柱起立筋';

  @override
  String get m_hamstrings => 'ハムストリングス';

  @override
  String get m_latissimus_dorsi => '広背筋';

  @override
  String get m_teres_major => '大円筋';

  @override
  String get m_pectoralis => '大胸筋/小胸筋';

  @override
  String get m_mid_low_trapezius => '僧帽筋 中部/下部';

  @override
  String get m_rhomboids => '菱形筋';

  @override
  String get m_rotator_cuff => 'ローテーターカフ (回旋筋腱板)';

  @override
  String get m_ant_tibialis => '前脛骨筋';

  @override
  String get ex_golf_xfactor => 'Xファクター改善運動';

  @override
  String get ex_golf_thoracic => '胸椎可動性 (捻転) 運動';

  @override
  String get ex_golf_pelvic => '骨盤回旋運動';

  @override
  String get ex_golf_sway => 'スウェイ/スライド矯正';

  @override
  String get ex_golf_spine => '背骨角度維持運動';

  @override
  String get ex_golf_head => '頭部/頚椎安定化運動';

  @override
  String get ex_golf_lower => '下半身/膝安定化運動';

  @override
  String get golfExcellentSwing => '素晴らしいスイングです！';

  @override
  String get golfPhaseFollowThroughShort => 'フォロー\nスルー';

  @override
  String get golfPhaseTakeawayShort => 'テーク\nバック';

  @override
  String get golfPhaseBackswingShort => 'バック\nスイング';

  @override
  String get golfPhaseDownswingShort => 'ダウン\nスイング';

  @override
  String get premiumRequired => 'プレミアム会員限定';

  @override
  String get premiumContentDesc => 'この機能を使用するには登録が必要です。';

  @override
  String get subscribeNow => '登録して全機能を解除';

  @override
  String get restorePurchase => '購入を復元';

  @override
  String get subscriptionActive => 'あなたはプレミアム会員です。';

  @override
  String get lockedFeature => 'ロックされています';

  @override
  String get diyExerciseCreationTitle => 'DIY運動作成';

  @override
  String get exerciseTitleLabel => '運動タイトル';

  @override
  String get exerciseTitleHint => 'タイトルを入力してください';

  @override
  String get exerciseDescriptionLabel => '説明 (音声ガイド)';

  @override
  String get exerciseDescriptionHint =>
      '運動中に読み上げられるテキストを入力してください。\n例: 背筋を伸ばしてゆっくり下がります。';

  @override
  String get editExerciseTitle => '運動編集';

  @override
  String get youtubeLinkLabel => 'YouTubeリンク (オプション)';

  @override
  String get loadButton => '読み込み';

  @override
  String get sttUnavailable => '音声認識を利用できません。';

  @override
  String get sttPermissionError => '音声認識が利用できないか、権限がありません。';

  @override
  String get voiceInputTooltip => '音声入力';

  @override
  String get invalidYoutubeUrl => '無効なYouTubeリンクです。';

  @override
  String get diyInputError => 'タイトルを入力し、動画を選択してください。';

  @override
  String get diyDefaultDescription => 'カスタム運動の説明';

  @override
  String get selectVideoPrompt => '画面をタッチして動画を選択';

  @override
  String get checkResult => '結果を見る';

  @override
  String get retake => '撮り直す';

  @override
  String get photocomplete => '完了';

  @override
  String get levelAligned => '水平です';

  @override
  String get levelNotAligned => '水平ではありません';

  @override
  String get heightLabel => '身長';

  @override
  String get editLandmarks => 'ポイント修正';

  @override
  String get landmarkEditInstructions => '点/文字をドラッグして調整。\nパッドで移動、ボタンで拡大。';

  @override
  String get selectAnalysisMode => '分析モード選択';

  @override
  String get analysisModeDesc => 'ポイント修正か高速分析かを選択してください。';

  @override
  String get quickAnalysis => '高速分析';

  @override
  String get redDotCorrection => '赤点修正 (精密)';

  @override
  String get noPoseDetected => '姿勢が検出されませんでした。';

  @override
  String get videoCameraAnalysisError => '動画分析エラー';

  @override
  String get filterEye => '目';

  @override
  String get filterNose => '鼻';

  @override
  String get filterMouth => '口';

  @override
  String get filterEar => '耳';

  @override
  String get filterFinger => '指';

  @override
  String get filterUpperBody => '上半身';

  @override
  String get filterLowerBody => '下半身';

  @override
  String get filterLeft => '左';

  @override
  String get filterRight => '右';

  @override
  String get asymmetry => '非対称';

  @override
  String get isHigher => 'が高い';

  @override
  String get savedToGallery => 'ギャラリーに保存しました';

  @override
  String get descMildCFS => '頭が少し前に出ており、首への負担が始まっています。良い姿勢習慣とストレッチが必要です。';

  @override
  String get mild => '軽度';

  @override
  String get levelNotAlignedGallerySkip => '水平ではないため画像は保存されませんでした。';

  @override
  String get psisDescription => 'PSIS (上後腸骨棘 - 腰の後ろの出っ張り)';

  @override
  String get asisDescription => 'ASIS (上前腸骨棘 - 腰の前の出っ張り)';

  @override
  String get addPelvisPoint => '骨盤ポイント追加';

  @override
  String touchLocationMessage(Object point) {
    return '$pointの位置をタッチしてください。';
  }

  @override
  String pointSetMessage(Object point) {
    return '$pointを設定しました。';
  }

  @override
  String touchScreenMessage(Object point) {
    return '画面上の$pointの位置をタッチしてください。';
  }

  @override
  String get officialYoutube => 'HPE 公式YouTube';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get termsConditions => '利用規約';

  @override
  String get instructionPrecaution7 =>
      '7. 注意: ポイント調整中は切り抜きボタンを押さないでください。位置がずれる可能性があります。';

  @override
  String get actionConfirmStart => '確認して開始';

  @override
  String get actionDoNotShowAgain => '今後表示しない';

  @override
  String get postureTypeTitle => '全身姿勢タイプ (側面)';

  @override
  String get typeSwayBack => 'スウェイバック (背中後傾)';

  @override
  String get typeFlatBack => 'フラットバック (平背)';

  @override
  String get typeKyphosisLordosis => '猫背・反り腰タイプ';

  @override
  String get typeMilitary => 'ミリタリータイプ (軍人姿勢)';

  @override
  String get typeNormal => '正常な側面整列';

  @override
  String get descSwayBack => '骨盤が足より前に出ており、腰は平らで背中上部が丸まっています。';

  @override
  String get descFlatBack => '腰の自然なカーブが失われています (平らな腰)。衝撃吸収力が低下します。';

  @override
  String get descKyphosisLordosis => '背中上部 (猫背) と腰部 (反り腰) のカーブが両方とも強くなっています。';

  @override
  String get descMilitary => '胸を張りすぎ、腰が過剰に反っています。腰の筋肉が常に緊張しています。';

  @override
  String get upperBack => '背中上部';

  @override
  String get waist => '腰';

  @override
  String get analysisStandards => '分析基準';

  @override
  String get staticAnalysis => '静的姿勢';

  @override
  String get squatAnalysis => 'オーバーヘッドスクワット';

  @override
  String get specialAnalysis => '特別分析';

  @override
  String get standardItem => '項目';

  @override
  String get standardCriteria => '基準';

  @override
  String get standardCondition => '状態/結果';

  @override
  String get swayRatio => '動揺率 (Sway Ratio)';

  @override
  String get newVersionAvailable => '新しいバージョンがあります';

  @override
  String get updateRequiredMessage => 'より良いサービスのため、\n最新バージョンにアップデートしてください。';

  @override
  String get goToStore => 'Google Playストアへ';

  @override
  String get tkaNormalTitle => '猫背 (胸椎)';

  @override
  String get llaNormalTitle => '反り腰 (腰椎)';

  @override
  String get ptaNormalTitle => '骨盤の傾き';

  @override
  String get kneeAlignmentTitle => '膝の整列';

  @override
  String get ohsaHipFlexionDepth => 'スクワットの深さ';

  @override
  String get ohsaDepthInsufficient => '深さ不足';

  @override
  String get ohsaDorsiflexionLeft => '左足首の背屈';

  @override
  String get ohsaDorsiflexionRight => '右足首の背屈';

  @override
  String get ohsaDorsiflexionNormal => '15°以上';

  @override
  String get ohsaMobilityLacking => '可動域制限';

  @override
  String get ohsaKneeAlignmentLeft => '左膝のアライメント (正面)';

  @override
  String get ohsaKneeAlignmentRight => '右膝のアライメント (正面)';

  @override
  String get ohsaTorsoTibiaDiff => '胴体と脛骨の平行差';

  @override
  String get ohsaTorsoExcessiveLean => '過度な前傾';

  @override
  String get ohsaWeightShift => '非対称な体重移動';

  @override
  String get ohsaWeightShiftLeft => '左へシフト';

  @override
  String get ohsaWeightShiftRight => '右へシフト';

  @override
  String get ohsaShoulderFlexion => '肩の屈曲角度';

  @override
  String get ohsaArmsFallForward => '腕が前に落ちる';

  @override
  String get under10Degrees => '5°未満';

  @override
  String get ohsaDetailedMetrics => '詳細指標 (OHSA)';

  @override
  String get statusNotMeasurable => 'N/A';

  @override
  String get desktopServerConnected => 'サーバー接続済み';

  @override
  String get desktopServerDisconnected => 'サーバー未接続';

  @override
  String get desktopServerOn => 'サーバーON';

  @override
  String get desktopServerOff => 'サーバーOFF';

  @override
  String get desktopServerGuide =>
      '実行: cd server && uvicorn main:app --host 127.0.0.1 --port 8001';

  @override
  String get desktopLoadFileHint => '右パネルのボタンをクリックしてファイルを読み込んでください';

  @override
  String get desktopAnalyzing => '分析中...';

  @override
  String get desktopAngleMeasurements => '角度測定';

  @override
  String get desktopViewType => 'ビュータイプ';

  @override
  String get desktopFront => '正面';

  @override
  String get desktopAngle => '角度';

  @override
  String get desktopValue => '値';

  @override
  String get desktopHowToUse => '使い方';

  @override
  String get desktopHowToUseStep1 => '1. 画像ファイルを選択（右パネル）';

  @override
  String get desktopHowToUseStep2 => '2. 「分析開始」をクリックしてポーズを検出';

  @override
  String get desktopHowToUseStep3 => '3. ランドマークをドラッグして位置を補正';

  @override
  String get desktopHowToUseStep4 => '4. 角度がリアルタイムで再計算されます';

  @override
  String get ok => 'OK';

  @override
  String get keyframeGenerationFailed => 'Keyframe Generation Warning';

  @override
  String get keyframeGenerationFailedMessage =>
      'Some keyframe images could not be generated properly.';

  @override
  String get licenseLoginButton => 'ログイン';

  @override
  String get licenseSignupButton => '会員登録';

  @override
  String get licenseName => '名前';

  @override
  String get licenseEmail => 'メール';

  @override
  String get licensePassword => 'パスワード';

  @override
  String get licenseConfirmPassword => 'パスワード確認';

  @override
  String get licenseNameRequired => '名前を入力してください。';

  @override
  String get licenseEmailRequired => 'メールを入力してください。';

  @override
  String get licenseEmailInvalid => '有効なメールを入力してください。';

  @override
  String get licensePasswordRequired => 'パスワードを入力してください。';

  @override
  String get licensePasswordTooShort => 'パスワードは6文字以上必要です。';

  @override
  String get licensePasswordMismatch => 'パスワードが一致しません。';

  @override
  String get licenseNoAccount => 'アカウントをお持ちでないですか？';

  @override
  String get licenseHasAccount => '既にアカウントをお持ちですか？';

  @override
  String get licenseForgotPassword => 'パスワードをお忘れですか？';

  @override
  String get licenseResetDescription => '登録メールを入力すると、パスワードリセットリンクをお送りします。';

  @override
  String get licenseResetButton => 'リセットリンクを送信';

  @override
  String get licenseResetSent => 'パスワードリセットメールが送信されました。';

  @override
  String get licenseInvalidCredentials => 'メールまたはパスワードが正しくありません。';

  @override
  String get licenseEmailExists => '既に登録されたメールです。';

  @override
  String get licenseNetworkError => 'ネットワーク接続を確認してください。';

  @override
  String get licenseAccountDisabled => '無効なアカウントです。管理者にお問い合わせください。';

  @override
  String get licenseServerError => 'サーバーエラーが発生しました。しばらくしてから再試行してください。';

  @override
  String get licenseUnknownError => '不明なエラーが発生しました。';

  @override
  String get licenseTrialActive => '無料トライアル中';

  @override
  String get licenseActive => 'ライセンス有効';

  @override
  String get licenseDaysLeft => '日残り';

  @override
  String get licensePlan => 'プラン';

  @override
  String get licenseManage => 'サブスクリプション管理';

  @override
  String get licenseLogout => 'ログアウト';

  @override
  String get licenseLogoutConfirm => 'ログアウトしますか？再度ログインが必要になります。';
}
