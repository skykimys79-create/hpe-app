// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'HPE';

  @override
  String get language => '语言';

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
  String get headNeck => '头颈';

  @override
  String get pelvisLeg => '骨盆与腿';

  @override
  String get scoliosis => '脊柱对称性';

  @override
  String get movement => '动作';

  @override
  String get advice => '建议';

  @override
  String get webTitle => 'AI驱动的姿态与体型分析';

  @override
  String get webSubtitle => '利用 ML Kit 精确分析头前伸、脊柱对称性和步态模式，并获取个性化的运动推荐。';

  @override
  String get downloadOnAndroid => 'Google Play 获取';

  @override
  String get downloadOnIOS => 'App Store 下载';

  @override
  String get featureGait => '步态分析';

  @override
  String get featureGolf => '高尔夫挥杆分析';

  @override
  String get footerCopyright => '© 2025 AxisCompany. 保留所有权利。';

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
  String get unknown => '未知';

  @override
  String errorUnsupportedAnalysisType(String type) {
    return '无法打开“$type”类型的分析结果。';
  }

  @override
  String get saveToDevice => '保存到设备';

  @override
  String pdfSaved(String path) {
    return 'PDF 已保存：\n$path';
  }

  @override
  String pdfSaveFailed(String error) {
    return 'PDF 保存失败：$error';
  }

  @override
  String get labelName => '姓名';

  @override
  String get labelGender => '性别';

  @override
  String get labelAnalysisType => '分析类型';

  @override
  String get labelDate => '日期';

  @override
  String get golfAnalysisTitle => '高尔夫分析';

  @override
  String get postureAnalysisTitle => '姿态分析';

  @override
  String get genderMale => '男';

  @override
  String get genderFemale => '女';

  @override
  String get postureAnalysis => '姿态分析';

  @override
  String get headAndNeck => '头颈';

  @override
  String get pelvisAndLegs => '骨盆与腿部分析';

  @override
  String get scoliosisAnalysis => '脊柱对称性分析';

  @override
  String get overheadSquat => '过顶深蹲';

  @override
  String get slrTest => '直腿抬高柔韧性测试';

  @override
  String get slsAnalysis => '单腿站立分析 (SLS)';

  @override
  String get movementAnalysis => '动作分析';

  @override
  String get gaitAnalysis => '步态分析';

  @override
  String get analysisHipleg => '髋腿分析';

  @override
  String get analysisPosture => '姿态分析';

  @override
  String get analysisHeadNeck => '头颈分析';

  @override
  String get analysisSpine => '脊柱与骨盆分析';

  @override
  String get analysisScoliosis => '脊柱对称性分析';

  @override
  String get analysisOverheadSquat => '过顶深蹲分析';

  @override
  String get analysisMovement => '动作分析';

  @override
  String get analysisGait => '步态分析';

  @override
  String get analysisGolf => '高尔夫分析';

  @override
  String get exercise => '运动';

  @override
  String get exerciseAdvice => '定制训练';

  @override
  String get home => '主页';

  @override
  String get restcount => '休息次数';

  @override
  String get exercisecount => '运动次数';

  @override
  String get title => '标题';

  @override
  String get report => '结果报告';

  @override
  String get counseling => '咨询';

  @override
  String get settings => '设置';

  @override
  String get update => '更新';

  @override
  String get reportScreenTitle => '结果报告';

  @override
  String get counselingScreenTitle => '发送咨询';

  @override
  String get settingsScreenTitle => '设置';

  @override
  String get updateScreenTitle => '更新';

  @override
  String get deviceSettings => '设备设置';

  @override
  String get measurementManual => '测量指南';

  @override
  String get appInformation => '注意事项与应用信息';

  @override
  String get deleteReport => '删除报告';

  @override
  String get cancel => '取消';

  @override
  String get deleteSelectedItems => '删除所选';

  @override
  String get deleteConfirmation => '确认删除';

  @override
  String deleteConfirmationMessage(int count) {
    return '确定要删除 $count 份报告吗？';
  }

  @override
  String get delete => '删除';

  @override
  String reportsDeleted(int count) {
    return '已删除 $count 份报告。';
  }

  @override
  String get noSavedReports => '没有保存的报告。';

  @override
  String errorOccurred(String error) {
    return '发生错误：$error';
  }

  @override
  String pdfOpenError(String message) {
    return '无法打开结果查看器：$message';
  }

  @override
  String get pdfNotFoundError => '未找到结果文件。可能已被删除。';

  @override
  String get enterInquiryTitle => '请输入咨询标题。';

  @override
  String get content => '内容';

  @override
  String get enterInquiryContent => '请输入您的咨询详情。';

  @override
  String get send => '发送';

  @override
  String get fillAllFields => '请填写标题和内容。';

  @override
  String get emailAppError => '无法打开邮件应用。请检查您的设备是否安装了邮件应用。';

  @override
  String get latestVersion => '您使用的是最新版本';

  @override
  String currentVersion(String version) {
    return '当前版本：$version';
  }

  @override
  String get whatsNew => '更新内容';

  @override
  String get releaseDate => 'v1.0.0 (2026/01/23)';

  @override
  String get releaseNotes => '- 正式服务已上线。\n- 下次更新将增加针对肘部、手部和脚部的姿态矫正运动。';

  @override
  String get selectVideo => '选择视频';

  @override
  String get takeVideoWithCamera => '使用相机拍摄视频';

  @override
  String get selectVideoFromGallery => '从相册选择视频';

  @override
  String get videoAnalysisFailed => '无法分析视频中的姿态。';

  @override
  String videoAnalysisError(String error) {
    return '视频分析错误：$error';
  }

  @override
  String get pleaseAnalyzeAtLeastOneVideo => '请至少分析一个视频。';

  @override
  String get reportInfoInputTitle => '报告信息';

  @override
  String get nameLabel => '姓名';

  @override
  String get pleaseEnterName => '请输入姓名。';

  @override
  String get sexLabel => '性别';

  @override
  String get male => '男';

  @override
  String get female => '女';

  @override
  String get createPdf => '生成结果';

  @override
  String pdfCreationError(String error) {
    return '结果生成失败：$error';
  }

  @override
  String get touchToSelectVideo => '点击屏幕选择视频';

  @override
  String get touchToSelectGaitVideo => '点击屏幕选择步态视频';

  @override
  String get editAndAnalyzeImage => '编辑与分析图像';

  @override
  String get complete => '完成';

  @override
  String get cropImage => '裁剪图像';

  @override
  String get faceNotFound => '未找到人脸。';

  @override
  String get poseNotFound => '无法识别姿态。';

  @override
  String get analysisDiagnosisResult => '分析诊断结果';

  @override
  String get allAnglesNormal => '所有身体角度均在正常范围内。';

  @override
  String get confirm => '确认';

  @override
  String get crop => '裁剪';

  @override
  String get removeBackground => '移除背景';

  @override
  String get blurFace => '面部打码';

  @override
  String get startAnalysis => '开始分析';

  @override
  String pdfViewerError(String message) {
    return '无法打开结果查看器：$message';
  }

  @override
  String cameraErrorPhoto(String error) {
    return '拍照失败：$error';
  }

  @override
  String cameraErrorVideoStart(String error) {
    return '开始录制视频失败：$error';
  }

  @override
  String cameraErrorVideoStop(String error) {
    return '保存视频失败：$error';
  }

  @override
  String get levelCorrect => '水平正确';

  @override
  String get recording => '录制中';

  @override
  String get pleaseCompleteAllAnalyses => '请完成所有姿态分析。';

  @override
  String get selectImage => '选择图像';

  @override
  String get takePhotoWithCamera => '使用相机拍照';

  @override
  String get selectFromGallery => '从相册选择';

  @override
  String get touchToStart => '点击屏幕';

  @override
  String get recommendedExercises => '推荐运动';

  @override
  String get completeAnalysisForRecommendations => '请先完成姿态分析。\n将根据结果推荐定制运动。';

  @override
  String get cfsLabel => '头前伸';

  @override
  String get cesLabel => '颈椎变直';

  @override
  String get crsLabel => '颈部旋转';

  @override
  String get tfsLabel => '圆背 (驼背)';

  @override
  String get tesLabel => '平背 (上背部)';

  @override
  String get lfsLabel => '平背 (下背部)';

  @override
  String get lesLabel => '塌腰 (骨盆前倾)';

  @override
  String get lumbarDisc => '腰部敏感';

  @override
  String get patLabel => '骨盆前倾';

  @override
  String get pptLabel => '骨盆后倾';

  @override
  String get kvalLabel => 'X型腿 (膝外翻)';

  @override
  String get kvarLabel => 'O型腿 (膝内翻)';

  @override
  String get kneepain => '膝盖疼痛';

  @override
  String get psLabel => '扁平足 (足内翻)';

  @override
  String get ssLabel => '高足弓 (足外翻)';

  @override
  String get idsLabel => '脚踝僵硬';

  @override
  String get habdsLabel => '髋外展';

  @override
  String get haddsLabel => '髋内收';

  @override
  String get sisLabel => '夹挤感';

  @override
  String get mypage => '我的页面';

  @override
  String get mypageExerciseTitle => '我的运动';

  @override
  String get addExercisePrompt => '请添加运动。';

  @override
  String get searchExerciseHint => '搜索运动...';

  @override
  String get exerciseAlreadyAdded => '运动已添加。';

  @override
  String get appSettingsTitle => '应用设置';

  @override
  String get autoNavigateSettingTitle => '完成后自动跳转下一项';

  @override
  String get autoNavigateEnabledSubtitle => '完成后自动进入下一个运动。';

  @override
  String get autoNavigateDisabledSubtitle => '完成后按“下一步”按钮手动跳转。';

  @override
  String get nextStageButton => '下一步';

  @override
  String get allExercisesCompleted => '所有运动已完成！';

  @override
  String get stopExercise => '停止';

  @override
  String get consultation => '咨询';

  @override
  String get analyzingMessage => '正在分析... 大约需要 1 分钟';

  @override
  String get instructionTitle => '\"HPE\" 应用用户指南';

  @override
  String get instructionIntro =>
      '感谢使用 Human Position Evaluation 应用。\n\n我们的应用是一款智能姿态分析解决方案，利用最新的人工智能 (AI) 技术精确分析您的姿态，帮助您找回健康的身体平衡。无需复杂设备，只需一张智能手机照片，即可开始简单分析，直观了解身体的不平衡，并获取个性化的运动建议。';

  @override
  String get instructionFeaturesTitle => '主要功能介绍';

  @override
  String get instructionFeaturesIntro => '我们的应用提供针对用户多样化需求的详细分析功能。';

  @override
  String get instructionFeaturePosture => '* 姿态分析：从头到脚全面分析身体平衡，包括正面、侧面和背面视图。';

  @override
  String get instructionFeatureHeadNeck =>
      '* 头颈分析：专注于分析现代人常见的颈椎排列问题，如头前伸和颈椎变直。';

  @override
  String get instructionFeaturePelvisLegs =>
      '* 骨盆与腿部分析：分析下肢不平衡，包括骨盆倾斜和腿部排列（O型腿/X型腿）。';

  @override
  String get instructionFeatureScoliosis =>
      '* 脊柱对称性分析：提供简单的筛查测试，通过简单动作检查脊柱的左右平衡和对称性。';

  @override
  String get instructionFeatureReport =>
      '* 结果报告：所有分析结果均以结果文件形式提供，包含详细解释和测量值，允许您随时查看和追踪变化。';

  @override
  String get instructionFeatureAdvice => '* 运动建议：根据分析结果，推荐用户所需的个性化运动指南。';

  @override
  String get instructionHowToUseTitle => '如何使用应用 (分步指南)';

  @override
  String get instructionStep1Title => '1. 选择分析菜单';

  @override
  String get instructionStep1Desc => '从主屏幕选择您想分析的区域（例如，“姿态分析”）。';

  @override
  String get instructionStep2Title => '2. 准备拍摄 & 选择照片';

  @override
  String get instructionStep2Desc =>
      '点击屏幕中央的相机图标，选择“使用相机拍照”或“从相册选择”。为了获得准确的分析，请参考下方“注意事项”页面的拍摄指南。';

  @override
  String get instructionStep3Title => '3. 编辑图像 (可选)';

  @override
  String get instructionStep3Desc =>
      '拍摄的照片出现在屏幕上后，您可以使用右侧的工具栏编辑图像。使用“裁剪”工具确保包含全身，并根据需要使用“移除背景”、“面部打码”功能。';

  @override
  String get instructionStep4Title => '4. 运行分析 & 查看结果';

  @override
  String get instructionStep4Desc =>
      '按下“分析”（魔术棒图标）按钮，AI 将很快分析您的姿态。分析完成后，诊断结果将显示在弹出窗口中。';

  @override
  String get instructionStep5Title => '5. 生成结果报告';

  @override
  String get instructionStep5Desc =>
      '完成分析菜单的所有拍摄（例如，正面、背面、侧面）后，底部的“结果 Logo”按钮将启用。按下按钮查看并保存包含所有测量值和诊断结果的详细报告。';

  @override
  String get instructionPrecautionsTitle => '准确分析的注意事项';

  @override
  String get instructionPrecautionsIntro =>
      'AI 分析的准确性很大程度上受照片质量的影响。请遵循以下指南以获得最佳结果。';

  @override
  String get instructionPrecautionsClothing =>
      '1. 服装：请穿着紧身衣物，清楚显示身体线条。宽松的衣物可能会遮挡关节位置，降低分析准确性。';

  @override
  String get instructionPrecautionsBackground => '2. 背景：最好在没有物体或图案的干净、浅色墙壁前拍摄。';

  @override
  String get instructionPrecautionsLighting => '3. 光线：在明亮、光线均匀的环境中拍摄，避免阴影覆盖全身。';

  @override
  String get instructionPrecautionsPose => '4. 姿态：不要刻意保持“正确”的姿态；请以最舒适、自然的站姿站立。';

  @override
  String get instructionPrecautionsAngle =>
      '5. 角度：将相机对准身体中心高度。确保正面/背面拍摄时身体没有扭转，侧面拍摄时相机与身体保持精确的 90° 角。';

  @override
  String get instructionPrecautionsFullBody => '6. 全身拍摄：从头顶到脚趾的整个身体必须包含在照片框内。';

  @override
  String get instructionDisclaimerTitle => '重要注意事项和免责声明';

  @override
  String get instructionDisclaimerMedicalTitle => '1. 医疗限制';

  @override
  String get instructionDisclaimerMedical1 => '* 本应用是用于健康管理的**辅助健康工具**，并非医疗设备。';

  @override
  String get instructionDisclaimerMedical2 => '* 应用提供的分析结果和信息仅供参考，不能替代专业医疗诊断。';

  @override
  String get instructionDisclaimerMedical3 => '• 如需更详细的评估，我们建议咨询专业人士。';

  @override
  String get instructionDisclaimerTechnicalTitle => '2. 技术限制';

  @override
  String get instructionDisclaimerTechnical1 =>
      '* 分析结果基于 AI 姿态估计技术，准确性可能受拍摄条件（光线、背景、服装）、相机角度等影响。';

  @override
  String get instructionDisclaimerTechnical2 => '* 计算出的角度可能存在微小误差。';

  @override
  String get instructionDisclaimerExerciseTitle => '3. 运动时的注意事项';

  @override
  String get instructionDisclaimerExercise1 => '* 推荐的运动是一般性指南，其效果可能因个人身体状况而异。';

  @override
  String get instructionDisclaimerExercise2 =>
      '* 如果在运动过程中感到疼痛或不适，请立即停止并寻求专业建议。';

  @override
  String get instructionDisclaimerSupportTitle => '4. 咨询与支持';

  @override
  String get instructionDisclaimerSupportDesc =>
      '如果您在使用应用时有任何问题或需要专业建议，请使用底部菜单中的 **`咨询`** 功能发送您的询问。';

  @override
  String get instructionOutro => '我们希望您通过 HPE 应用找到健康的姿态。';

  @override
  String get measurementManualContent =>
      '## 1. 静态姿态分析 (身体排列)\n\n<水平平衡>\n- 唇部平衡 (NMA) : 检查面部对称性和倾斜\n- 眼部水平 : 双眼之间的水平平衡 (检查头部倾斜)\n- 耳部水平 : 双耳之间的水平检查 (颈部排列)\n- 肩部水平 : 检查肩膀高度是否不均\n- 髋部水平 : 骨盆平衡检查 (长短腿/骨盆倾斜)\n- 膝盖水平 : 膝盖中心的水平排列\n- 脚踝水平 : 脚踝的水平排列\n\n<垂直排列>\n- 足跟角度 (AHA) : 足跟的垂直排列 (足内翻/外翻检查)\n- 头部倾斜 (HNA) : 头部相对于中心线的排列\n\n<关节角度与排列>\n- 提携角 (WESA) : 手肘处手臂的自然角度\n- 肩髋排列 (ESHA) : 上半身姿态线\n- 躯干倾斜 (SHKA) : 侧面上半身倾斜度\n- 腿部排列 (KVA) : 膝盖排列检查 (O型腿/X型腿模式)\n- Q角 : 骨盆-膝盖-胫骨角度 (膝盖稳定性指标)\n- 脚踝角度 (KAFA) : 足部相对于膝盖的排列\n\n<侧面轮廓 (脊柱曲线)>\n- 头前伸 (CVA) : “短信颈”检查 (头部相对于肩膀的位置)\n- 颈部曲线 (C-Curve) : 颈部自然曲线 (检查颈椎变直)\n- 上背部曲线 (胸椎) : 上背部圆润度 (检查圆背/驼背)\n- 下背部曲线 (腰椎) : 下背部曲线 (塌腰/平背)\n- 骨盆倾斜 (PTA) : 骨盆的前倾 (向前) 或后倾 (向后)\n\n<脊柱对称性筛查>\n- 脊柱对称性 : 通过比较左右侧身体角度进行估算\n\n---\n\n## 2. 步态分析 (行走模式)\n\n<关键行走阶段>\n- 足跟触地 : 足跟如何着地 (冲击吸收)\n- 支撑中期 : 单腿平衡时的稳定性\n- 蹬地 : 使用脚趾向前推进\n- 摆动期 : 腿部在空中的移动\n\n<性能指标>\n- 足部方向 (FPA) : 内八字或外八字\n- 步长 (Step) : 单步距离\n- 跨步长 (Stride) : 完整步态周期的距离 (左+右)\n- 行走速度 : 行走配速 (m/s)\n\n---\n\n## 3. 高尔夫挥杆分析\n\n<挥杆阶段>\n- 预备姿势 (Address) : 站位姿势\n- 顶点 (Top) : 上杆的最高点\n- 击球 (Impact) : 击球瞬间\n- 收杆 (Finish) : 送杆与平衡\n\n<性能指标>\n- X系数 (X-Factor) : 肩部与髋部的分离度 (核心力量)\n- 侧移 (Sway) : 上杆时髋部过度的横向移动\n- 滑动 (Slide) : 下杆时髋部过度的横向滑动\n- 脊柱逆转角 : 顶点时脊柱危险的反向弯曲\n- 姿态保持 : 在整个挥杆过程中保持脊柱角度\n\n---\n\n## 4. 直腿抬高柔韧性测试 (SLR)\n\n<测试概述>\n- 仰卧抬腿，评估腘绳肌灵活性和下背部健康\n\n<活动范围指南>\n- 0° ~ 30° : 髋关节活动受限 (潜在的髋部僵硬)\n- 30° ~ 70° : 神经张力 (可能的神经敏感或椎间盘压力)\n- 70°+ : 良好的灵活性 (仍可能存在腘绳肌紧张)';

  @override
  String get autoStartExerciseTitle => '运动自动开始';

  @override
  String get autoStartExerciseSubtitle => '开始和进入下一阶段时休息设定的时间。';

  @override
  String get workoutTimeOptionsTitle => '设置运动时间选项';

  @override
  String get workoutTimeOptionsSubtitle => '选择要在运动屏幕上显示的时间选项。';

  @override
  String get workoutRepsOptionsTitle => '设置运动组数/次数选项';

  @override
  String get workoutRepsOptionsSubtitle => '选择要在运动屏幕上显示的组数/次数选项。';

  @override
  String get restDurationTitle => '设置休息时长 (最大 20秒)';

  @override
  String restDurationSubtitle(int duration) {
    return '开始/下一步前的休息时间：$duration秒';
  }

  @override
  String get repIntervalTitle => '设置重复间隔 (1-3秒)';

  @override
  String repIntervalSubtitle(int interval) {
    return '语音提示间隔：$interval秒';
  }

  @override
  String get autoStartWorkoutTitle => '默认训练自动开始';

  @override
  String get autoStartWorkoutHint => '选择一个选项';

  @override
  String get appSettingsAutoFullScreenTitle => '运动开始时自动全屏';

  @override
  String get appSettingsAutoFullScreenSubtitle => '在“运动开始”提示后全屏显示 GIF。';

  @override
  String get golfAnalysisSettings => '高尔夫分析设置';

  @override
  String get proModeTitle => '应用职业标准';

  @override
  String get proModeDesc => '基于 PGA 巡回赛平均值的严格分析。';

  @override
  String get amateurModeDesc => '适合业余高尔夫球手的现实分析。';

  @override
  String get unitSets => '组';

  @override
  String get unitReps => '次';

  @override
  String get unitSeconds => '秒';

  @override
  String get resumeExercise => '继续';

  @override
  String get quitExercise => '退出';

  @override
  String get exerciseStart => '运动开始';

  @override
  String get rest => '休息';

  @override
  String get restStart => '开始休息';

  @override
  String get nextStage => '下一个运动';

  @override
  String autoStartMessage(int duration) {
    return '运动将在 $duration秒后开始';
  }

  @override
  String get staticInspection => '静态检查';

  @override
  String get movementInspection => '动作检查';

  @override
  String get diseaseExercise => '定制流程';

  @override
  String get sportsExercise => '体育运动';

  @override
  String get neck => '颈部';

  @override
  String get shoulder => '肩部';

  @override
  String get back => '背部';

  @override
  String get lumbar => '腰部';

  @override
  String get pelvis => '骨盆';

  @override
  String get knee => '膝盖';

  @override
  String get ankleFoot => '脚踝/足部';

  @override
  String get elbow => '肘部';

  @override
  String get wristHand => '手腕/手部';

  @override
  String get golfExercise => '高尔夫运动';

  @override
  String get contentPreparing => '内容准备中。';

  @override
  String get antalgicGaitTitle => '疼痛性步态 (跛行)';

  @override
  String antalgicGaitDesc(String normalSpeed) {
    return '• 行走速度降低：因疼痛而倾向于走得更慢。(正常约 $normalSpeed m/s)';
  }

  @override
  String get spasticGaitTitle => '僵硬步态';

  @override
  String get spasticGaitDesc => '• 步长时间增加 & 速度降低：类似拖着腿或低效的运动模式。';

  @override
  String get ataxicGaitTitle => '不平衡步态';

  @override
  String ataxicGaitDesc(String normalWidth) {
    return '• 步宽增加：倾向于加宽站距以保持平衡。(正常约 $normalWidth cm)';
  }

  @override
  String get parkinsonianGaitTitle => '小碎步模式';

  @override
  String get parkinsonianGaitDesc => '• 步长减小 & 步频增加：类似拖着脚的小而快的步伐。';

  @override
  String get steppageGaitTitle => '跨阈步态 (高抬腿)';

  @override
  String get steppageGaitDesc => '• 步长时间增加 & 速度降低：因足下垂导致的代偿性高抬腿，导致速度变慢。';

  @override
  String get myopathicGaitTitle => '摇摆步态 (鸭步)';

  @override
  String get myopathicGaitDesc => '• 步宽增加 & 步频降低：类似蹒跚走路以保持稳定。';

  @override
  String get earLevel => '耳部水平';

  @override
  String get shoulderLevel => '肩部水平';

  @override
  String get hipLevel => '髋部水平';

  @override
  String get kneeLevel => '膝盖水平';

  @override
  String get ankleLevel => '脚踝水平';

  @override
  String get footLevel => '足部水平';

  @override
  String get elbowLevel => '肘部水平';

  @override
  String get wristLevel => '手腕水平';

  @override
  String get elbowAngle => '肘部角度';

  @override
  String get shoulderAngle => '肩部角度';

  @override
  String get hipAngle => '髋部角度';

  @override
  String get hipAddAbd => '髋内收/外展';

  @override
  String get kneeAngle => '膝盖角度';

  @override
  String get ankleAngle => '脚踝角度';

  @override
  String get headLevel => '头部水平';

  @override
  String get lumbarLordosis => '塌腰 (腰椎前凸)';

  @override
  String get pelvicTilt => '骨盆倾斜';

  @override
  String get spineForwardTilt => '脊柱前倾';

  @override
  String get kneeFlex => '膝盖弯曲';

  @override
  String get shoulderTurn => '肩部转动';

  @override
  String get hipTurn => '髋部转动';

  @override
  String get shoulderTilt => '肩部倾斜';

  @override
  String get hipTilt => '髋部倾斜';

  @override
  String get hipLateralShift => '髋部侧移';

  @override
  String get kneeAlignment => '膝盖排列';

  @override
  String get footProgression => '足部行进角';

  @override
  String get heelAlignment => '足跟排列';

  @override
  String get eyeLevel => '眼部水平';

  @override
  String get mouthLevel => '嘴部水平';

  @override
  String get lumbarLevel => '腰部水平';

  @override
  String get hipAdduction => '髋内收/外展';

  @override
  String get kneeValgusAngle => '膝外翻角度 (X型腿)';

  @override
  String get qAngle => 'Q角';

  @override
  String get ankleAngleAA => '脚踝角度';

  @override
  String get ankleHeelAngle => '踝-跟角度';

  @override
  String get footDirection => '足部方向';

  @override
  String get femurRotation => '股骨旋转';

  @override
  String get kneePosition => '膝盖位置';

  @override
  String get pelvicTiltPosterior => '骨盆倾斜';

  @override
  String get heelRise => '足跟抬起';

  @override
  String get cvaName => '颈椎垂直角';

  @override
  String get cmaName => '颅骨水平角';

  @override
  String get claName => '颈椎角度';

  @override
  String get tkaName => '胸椎角度';

  @override
  String get llaName => '腰椎角度';

  @override
  String get ptaName => '骨盆倾斜角';

  @override
  String get nmaName => '鼻-口角度';

  @override
  String get asaName => '肩峰倾斜角';

  @override
  String get hnaName => '头-颈角度';

  @override
  String get haaName => '头-臂角度';

  @override
  String get noseEarAngle => '鼻-耳角度';

  @override
  String get normalState => '正常';

  @override
  String get abnormalState => '需关注';

  @override
  String get cautionState => '注意';

  @override
  String get leftSide => '左';

  @override
  String get rightSide => '右';

  @override
  String get outside => '外侧';

  @override
  String get inside => '内侧';

  @override
  String get neutral => '中立';

  @override
  String get inward => '向内';

  @override
  String get outward => '向外';

  @override
  String get pat => '前倾';

  @override
  String get ppt => '后倾';

  @override
  String get diagnosisResult => '结果';

  @override
  String get analyzedViews => '分析视角';

  @override
  String get measurementValue => '数值';

  @override
  String get overactiveMuscles => '过度活跃肌肉';

  @override
  String get underactiveMuscles => '欠活跃肌肉';

  @override
  String get gaitAnalysisReport => '步态分析报告';

  @override
  String get gaitSummaryTitle => '步态摘要';

  @override
  String get abnormalGaitDiagnosisTitle => '步态模式检查';

  @override
  String get normalGait => '正常步态';

  @override
  String get normalGaitMessage => '正常步态';

  @override
  String get keyFramesTitle => '关键帧';

  @override
  String get cycleGraphsTitle => '周期图表';

  @override
  String get hipAngleGraph => '髋部角度';

  @override
  String get kneeAngleGraph => '膝盖角度';

  @override
  String get ankleAngleGraph => '脚踝角度';

  @override
  String get footAngleGraph => '足部角度';

  @override
  String get shareResult => '分享结果';

  @override
  String get pdfGeneratingMessage => '正在生成 PDF...';

  @override
  String get analysisDate => '分析日期';

  @override
  String get totalStrides => '总步态周期数：';

  @override
  String get totalSteps => '总步数：';

  @override
  String get avgStrideLength => '平均跨步长：';

  @override
  String get avgStepLength => '平均步长：';

  @override
  String get avgStepWidth => '平均步宽：';

  @override
  String get avgCadence => '平均步频：';

  @override
  String get avgStrideTime => '平均跨步时间：';

  @override
  String get avgStepTime => '平均单步时间：';

  @override
  String get avgWalkingSpeed => '平均行走速度：';

  @override
  String get heelStrike => '足跟触地';

  @override
  String get midStance => '支撑中期';

  @override
  String get toeOff => '离地';

  @override
  String get midSwing => '摆动中期';

  @override
  String get cycleEnd => '周期结束';

  @override
  String get left => '左';

  @override
  String get right => '右';

  @override
  String get sideRight => '右侧';

  @override
  String get sideLeft => '左侧';

  @override
  String get summaryTab => '摘要';

  @override
  String get diagnosisTab => '分析';

  @override
  String get keyFramesTab => '关键帧';

  @override
  String get graphsTab => '图表';

  @override
  String get noGaitCyclesFound => '未找到步态周期。';

  @override
  String get noGaitPhasesFound => '未找到步态阶段。';

  @override
  String get dataNotFound => '未找到数据。';

  @override
  String get imageLoadFailed => '图片加载失败';

  @override
  String get noImage => '无图片';

  @override
  String get majorAngleMeasurements => '主要角度测量';

  @override
  String get measurementItem => '项目';

  @override
  String get measuredAngle => '测量角度';

  @override
  String get noGaitCyclesForGraph => '无可用于图表的步态周期。';

  @override
  String get pdfShareError => '分享 PDF 失败';

  @override
  String get diySettingTitle => '训练设置';

  @override
  String get autoStartWorkoutSettingTitle => '默认自动开始训练设置';

  @override
  String get repsType => '次数';

  @override
  String get timeType => '时间';

  @override
  String get setsLabel => '组数';

  @override
  String get repsLabel => '次数';

  @override
  String get timeLabel => '时间 (秒)';

  @override
  String get apply => '应用';

  @override
  String get save => '保存';

  @override
  String get restartExercise => '重新开始';

  @override
  String get trimVideoTitle => '裁剪视频';

  @override
  String get trimSave => '保存并分析';

  @override
  String get trimLoading => '正在加载视频...';

  @override
  String get trimError => '加载视频失败';

  @override
  String get trimSaveSuccess => '视频保存成功';

  @override
  String get slrResultUnder35 => '低于 35°：可能由于髋关节活动度受限或臀肌紧张。建议进行梨状肌拉伸和髋关节灵活性练习。';

  @override
  String get slrResult35to70 =>
      '35° ~ 70°：腘绳肌（大腿后侧）紧张或下背部僵硬的迹象。如果出现刺痛或麻木，**请停止并寻求专业建议**。';

  @override
  String get slrResultOver70 => '超过 70°：良好的柔韧性范围。任何紧绷感可能仅源于正常的肌肉紧张。';

  @override
  String get diagnosisNormalMessage => '极佳的排列！在健康范围内。';

  @override
  String get diagnosisNoLogic => '此分析类型无可用逻辑。';

  @override
  String get rightLeg => '[右腿]';

  @override
  String get leftLeg => '[左腿]';

  @override
  String get slrNoData => '无直腿抬高测试数据。';

  @override
  String get slrAbnormalUnder35 => '直腿抬高测试：需关注 (< 35°)';

  @override
  String get slrPositive35to70 => '直腿抬高测试：受限 (35°~70°)';

  @override
  String get slrNegativeOver70 => '直腿抬高测试：灵活 (> 70°)';

  @override
  String get cfsName => '头前伸模式';

  @override
  String get cesName => '颈椎变直模式';

  @override
  String get crsName => '颈部旋转模式';

  @override
  String get wesaVarusName => '肘内扣';

  @override
  String get wesaValgusName => '肘外翻';

  @override
  String get tfsName => '圆背模式 (胸椎屈曲)';

  @override
  String get tesName => '平背模式 (胸椎伸展)';

  @override
  String get lesName => '塌腰模式 (腰椎伸展)';

  @override
  String get lfsName => '腰椎变直模式 (腰椎屈曲)';

  @override
  String get lrsName => '腰椎旋转模式';

  @override
  String get patName => '骨盆前倾';

  @override
  String get pptName => '骨盆后倾';

  @override
  String get kvarName => 'O型腿';

  @override
  String get kvalName => 'X型腿';

  @override
  String get haddsName => '髋内收模式';

  @override
  String get habdsName => '髋外展模式';

  @override
  String get psName => '扁平足模式';

  @override
  String get ssName => '高足弓模式';

  @override
  String get idsName => '足背屈不足模式';

  @override
  String get intoeingName => '内八字';

  @override
  String get outtoeingName => '外八字';

  @override
  String get squatFeetTurnOut => '双脚外展';

  @override
  String get squatFeetFlatten => '足弓塌陷';

  @override
  String get squatKneesInward => '膝盖内扣';

  @override
  String get squatKneesOutward => '膝盖外扩';

  @override
  String get squatExcessiveLean => '过度前倾';

  @override
  String get squatLowBackArches => '下背部反弓 (塌腰)';

  @override
  String get squatLowBackRounds => '下背部拱起 (圆腰)';

  @override
  String get squatArmsFallForward => '手臂前落';

  @override
  String get squatHeelsRise => '足跟离地';

  @override
  String get squatAsymmetricShift => '重心偏移';

  @override
  String get descCFS =>
      '观察到的模式：头前伸 \n\n[推荐流程]\n1. 收下巴 (Chin Tuck)\n2. 胸椎伸展\n3. 靠墙站立\n4. 斜方肌放松拉伸';

  @override
  String get descCES =>
      '观察到的模式：颈椎变直 / 颈部过伸 \n\n[推荐流程]\n1. 深层颈屈肌强化\n2. 枕下肌群放松按摩\n3. 猫牛式 (Cat-Cow)\n4. 耸肩运动';

  @override
  String get descCRS =>
      '观察到的模式：颈部旋转不平衡 \n\n[推荐流程]\n1. 颈部旋转拉伸\n2. 肩胛提肌拉伸\n3. 胸椎旋转 (书本式)\n4. 颈部等长收缩保持';

  @override
  String get descTFS =>
      '观察到的模式：圆背 (驼背) \n\n[推荐流程]\n1. 泡沫轴胸椎伸展\n2. 眼镜蛇式\n3. 弹力带扩胸\n4. 靠墙天使';

  @override
  String get descTES =>
      '观察到的模式：平背 (胸椎) \n\n[推荐流程]\n1. 猫式 (拱背)\n2. 胸椎旋转\n3. 前锯肌强化 (推墙)\n4. 胸廓扩张呼吸';

  @override
  String get descLES =>
      '观察到的模式：塌腰 (腰椎过伸) \n\n[推荐流程]\n1. 腹肌强化 (死虫式)\n2. 髋屈肌拉伸 (弓步)\n3. 腘绳肌强化 (臀桥)\n4. 平板支撑';

  @override
  String get descLFS =>
      '观察到的模式：腰椎变直 (平背) \n\n[推荐流程]\n1. 麦肯基伸展 (眼镜蛇式)\n2. 腘绳肌拉伸\n3. 髋屈肌强化\n4. 超人式 (背部伸展)';

  @override
  String get descLRS =>
      '观察到的模式：腰椎旋转不平衡 \n\n[推荐流程]\n1. 躯干旋转拉伸\n2. 侧平板支撑\n3. 健身球旋转\n4. 鸟狗式';

  @override
  String get descPAT =>
      '观察到的模式：骨盆前倾 \n\n[推荐流程]\n1. 骨盆后倾练习\n2. 核心强化\n3. 臀部强化 (臀推)\n4. 股四头肌拉伸';

  @override
  String get descPPT =>
      '观察到的模式：骨盆后倾 \n\n[推荐流程]\n1. 骨盆前倾练习\n2. 腘绳肌拉伸\n3. 背部肌肉强化 (高位下拉)\n4. 髋屈肌运动';

  @override
  String get descKVAL =>
      '观察到的模式：X型腿 (膝外翻) \n\n[推荐流程]\n1. 臀中肌强化 (蚌式)\n2. 弹力带深蹲\n3. 单腿平衡\n4. 足弓支撑运动';

  @override
  String get descKVAR =>
      '观察到的模式：O型腿 (膝内翻) \n\n[推荐流程]\n1. 内收肌强化 (夹球)\n2. 腘绳肌拉伸\n3. 脚踝灵活性运动\n4. 弓步蹲 (保持对齐)';

  @override
  String get descHADDS =>
      '观察到的模式：髋内收 \n\n[推荐流程]\n1. 臀部强化 (侧抬腿)\n2. 泡沫轴阔筋膜张肌按摩\n3. 怪物行走 (弹力带)\n4. 梨状肌拉伸';

  @override
  String get descHABDS =>
      '观察到的模式：髋外展 \n\n[推荐流程]\n1. 内收肌强化 (哥本哈根平板支撑)\n2. 腿部内收运动\n3. 骨盆水平调整练习\n4. 核心平衡运动';

  @override
  String get descPS =>
      '观察到的模式：扁平足 (足弓低) \n\n[推荐流程]\n1. 缩足运动 (Short Foot)\n2. 提踵 (小腿上提)\n3. 脚趾抓毛巾\n4. 胫骨后肌弹力带运动';

  @override
  String get descSS =>
      '观察到的模式：高足弓 \n\n[推荐流程]\n1. 足底按摩 (滚球)\n2. 小腿拉伸\n3. 腓骨肌强化\n4. 软垫平衡练习';

  @override
  String get descIDS =>
      '观察到的模式：脚踝灵活性受限 \n\n[推荐流程]\n1. 靠墙小腿拉伸\n2. 弹力带脚踝背屈\n3. 深蹲练习\n4. 脚踝旋转';

  @override
  String get descWesaIncrease =>
      '观察到的模式：肘部外展 \n\n[推荐流程]\n1. 腕屈肌强化\n2. 前臂拉伸\n3. 握力强化练习\n4. 肱三头肌强化';

  @override
  String get descWesaDecrease =>
      '观察到的模式：肘部内扣 \n\n[推荐流程]\n1. 肱三头肌拉伸\n2. 肩部外旋运动\n3. 肩胛骨稳定运动\n4. 手臂伸展灵活性训练';

  @override
  String get descNoDetail => '无额外推荐运动。建议进行基础拉伸。';

  @override
  String get wesaIncreaseName => '提携角过大';

  @override
  String get wesaDecreaseName => '提携角过小';

  @override
  String get golfExcessiveForwardBend => '过度前倾';

  @override
  String get golfExcessiveForwardBendDesc => '前倾过大改变重心，阻碍旋转。';

  @override
  String get golfInsufficientForwardBend => '站姿过直';

  @override
  String get golfInsufficientForwardBendDesc => '挥杆弧线扁平可能导致打薄或削顶。';

  @override
  String get golfAddressForwardBendUnit => '(前倾)';

  @override
  String get golfExcessiveKneeFlex => '膝盖过度弯曲';

  @override
  String get golfExcessiveKneeFlexDesc => '挥杆时垂直运动过大，难以精准击球。';

  @override
  String get golfInsufficientKneeFlex => '腿部僵硬';

  @override
  String get golfInsufficientKneeFlexDesc => '下半身僵硬阻碍躯干流畅旋转。';

  @override
  String get golfAddressKneeFlexUnit => '(弯曲)';

  @override
  String get golfInsufficientShoulderTurn => '肩部转动不足';

  @override
  String get golfInsufficientShoulderTurnDesc => '身体卷曲不足导致距离损失。';

  @override
  String golfTargetDegreeOver(String degree) {
    return '约 $degree° 或更多';
  }

  @override
  String get golfInsufficientXFactor => 'X系数不足';

  @override
  String get golfInsufficientXFactorDesc => '肩部和髋部一起转动，未能产生力量。';

  @override
  String get golfSway => '侧移 (Sway)';

  @override
  String get golfSwayDesc => '上杆时髋部过度横向移动。破坏了旋转轴。';

  @override
  String get golfShiftUnit => '% 移动';

  @override
  String get golfShiftWithinUnit => '% 以内';

  @override
  String get golfInsufficientPelvicRotation => '髋部旋转不足';

  @override
  String get golfInsufficientPelvicRotationDesc => '缺乏球杆通过的空间，导致仅用手臂挥杆。';

  @override
  String get golfSlide => '滑动 (Slide)';

  @override
  String get golfSlideDesc => '击球时髋部向目标方向过度横向滑动。推动动作主导了旋转。';

  @override
  String get hipRotationAxis => '髋部旋转 (轴)';

  @override
  String get shoulderRotationAxis => '肩部旋转 (轴)';

  @override
  String get viewRecommendedExercise => '查看推荐运动';

  @override
  String get golfAnalysis => '高尔夫分析';

  @override
  String get swingGraphsTitle => '挥杆图表';

  @override
  String get summaryDiagnosis => '摘要与分析';

  @override
  String get phase => '阶段';

  @override
  String get golfAnalysisReport => '高尔夫分析报告';

  @override
  String get diagnosis => '分析';

  @override
  String get normalRange => '正常范围';

  @override
  String get description => '说明';

  @override
  String get movementAnalysisReport => '动作分析报告';

  @override
  String get angleRangeSummary => '角度范围摘要';

  @override
  String get minAngle => '最小角度';

  @override
  String get maxAngle => '最大角度';

  @override
  String get averageCycleGraphs => '平均周期图表';

  @override
  String get average => '平均';

  @override
  String get rangeOfMotion => '活动范围 (ROM)';

  @override
  String get noKeyFramesFound => '无关键帧显示。';

  @override
  String get noMovementCyclesFound => '无重复数据生成图表。';

  @override
  String get desc_default => '此运动的详细说明暂不可用。';

  @override
  String get desc_tfl_st =>
      '舒适地仰卧。双脚分开与肩同宽，膝盖弯曲。将要拉伸腿的脚放在对侧膝盖上。将躯干向抬起脚的一侧扭转。向下按压膝盖。保持 15 秒，感受大腿前外侧的拉伸。';

  @override
  String get desc_tflroll_rel =>
      '侧卧，泡沫轴置于外侧髋部 (TFL) 下方。用下侧手肘支撑上半身，上侧脚放在前方地面保持平衡。缓慢上下滚动，施加压力以释放肌肉紧张。';

  @override
  String get desc_cheststretchlunge_ex =>
      '侧身靠墙站立。靠近墙的手臂弯曲 90 度贴墙。同侧腿向前呈弓步。弯曲前膝，轻轻向前推躯干。保持 15 秒，感受胸前的拉伸。';

  @override
  String get desc_cheststretchwall_ex =>
      '面向墙角站立。双臂抬至肩高，手肘弯曲 90 度，前臂贴墙。一只脚向前迈出，躯干轻轻向墙角倾斜。保持 15 秒，感受胸部拉伸。';

  @override
  String get desc_cheststretcharmlunge_ex =>
      '站立姿势开始。向前呈弓步。手肘弯曲 90 度，手臂贴墙。将胸部推向墙壁，同时向外打开肩膀。保持 15 秒，感受胸肌拉伸。';

  @override
  String get desc_scapularmoquadbackward_ex =>
      '四点支撑，双手与肩同宽，手肘伸直。注意不要弯曲手肘，用手掌用力推地，使肩胛骨分开。专注于肩胛骨的运动并重复。';

  @override
  String get desc_levaterscapular_st =>
      '端坐在椅子上，一手抓住椅边固定肩膀。头部向对侧倾斜，下巴轻轻转向腋窝。保持此姿势，感受颈部侧后方的拉伸。';

  @override
  String get desc_scapularstability90t_ex =>
      '直立站立，双臂向两侧平举呈 \'T\' 形。向后滚动肩膀，保持下沉不要耸肩。将肩胛骨向脊柱挤压以激活背部肌肉。保持胸部打开，专注于肩胛骨的运动并保持。';

  @override
  String get desc_scapularstability90w_ex =>
      '直立站立，手肘弯曲呈 \'W\' 形。向后滚动肩膀，保持下沉不要耸肩。将肩胛骨向脊柱挤压。专注于下背部肌肉，保持胸部打开并保持姿势。';

  @override
  String get desc_scapularstabilityutinhibition_ex =>
      '直立站立。肩膀向耳朵方向轻耸，然后呼气时将肩膀向地面深沉。放松上斜方肌的紧张，挤压背部肌肉，感觉像是在将肩胛骨拉向脊柱。';

  @override
  String get desc_scapularstabilityutactivation_ex =>
      '直立站立，手背向前。将肩膀尽可能向耳朵方向耸起。短暂亦暂停感受上斜方肌收缩，然后缓慢放松回到起始位置。';

  @override
  String get desc_proneii_ex =>
      '俯卧，双臂举过头顶呈 \'11\' 形。前额轻触地面。呼气并抬起双臂。通过将肩胛骨向下拉向臀部来防止耸肩，感受下背部的参与。';

  @override
  String get desc_pronet_ex =>
      '俯卧，双臂向两侧伸展呈 \'T\' 形。呼气并抬起双臂。挤压背部中间肌肉，仿佛将肩胛骨向脊柱聚拢，确不要耸肩。';

  @override
  String get desc_pronew_ex =>
      '俯卧，手肘弯曲呈 \'W\' 形。呼气并抬起双臂。将肩胛骨向下拉向下脊柱以激活背部肌肉，确保不耸肩。';

  @override
  String get desc_proney_ex =>
      '俯卧，双臂向斜上方伸展呈 \'Y\' 形。呼气并抬起双臂。将肩胛骨向下拉以防止耸肩，感受下背部的参与。';

  @override
  String get desc_foamhipflexkneeflex_ex =>
      '仰卧，泡沫轴置于臀下。双膝弯曲吸气。呼气时，轻轻将一只脚放到地板上，同时将对侧膝盖拉向胸部。保持呼吸，感受腹肌参与和髋屈肌的激活。';

  @override
  String get desc_foam_hipflexkneeext_ex =>
      '仰卧，泡沫轴置于臀下。吸气，双脚指向天花板，呼气时降低并抬起腿部。弯曲一侧膝盖抱向胸部，另一条腿伸直向地面放松。呼吸，感受腹肌收缩和髋屈肌放松。';

  @override
  String get desc_hipflexor_st =>
      '半跪姿弓步。确保膝盖不内扣。上半身直立，弯曲前膝推动骨盆向前。收紧核心，上半身轻微后仰。感受后腿前髋部的拉伸，保持腹部紧张防止下背部过度拱起。';

  @override
  String get desc_foam_hipflexstre_ex =>
      '仰卧，泡沫轴置于骶骨下。双手抱一侧膝盖至胸前。另一条腿伸直并向地面放松。专注于伸直腿前髋部 (髂腰肌) 的拉伸，自然呼吸。';

  @override
  String get desc_foam_hiprfstre_ex =>
      '单膝跪地姿势。膝下垫垫子保护。上半身直立，轻轻推动骨盆向前。抓住后腿的脚，将其拉向臀部。保持呼吸，感受大腿前侧和髋部区域的深度拉伸。';

  @override
  String get desc_hipadductorbridgeball_ex =>
      '仰卧，膝盖弯曲，双膝间夹球。内侧大腿用力夹球，同时抬起臀部。收紧腹肌使身体成一直线，专注于内侧大腿和臀部肌肉。';

  @override
  String get desc_hipadductorsideplanklv1_ex =>
      '侧卧，上方脚踝放在长凳或箱子上，前臂支撑上半身。利用上方腿内侧大腿的力量抬起臀部，从头到脚成一直线。下方腿保持在地面，维持内收肌张力。';

  @override
  String get desc_hipadductorsideplanklv2_ex =>
      '侧卧，上方脚踝放在长凳上，手肘支撑上半身。利用上方腿的力量抬起臀部，同时弯曲下方腿膝盖并将其拉向上方腿。保持身体直线，感受内侧大腿内收肌的强烈参与。';

  @override
  String get desc_hipadductorsidelegraise_ex =>
      '侧卧。弯曲上方膝盖，脚踩地支撑。下方腿伸直，脚尖勾起，利用大腿内侧肌肉将其抬向天花板。保持骨盆稳定并重复动作。';

  @override
  String get desc_foam_hipcircle_ex =>
      '仰卧，泡沫轴置于骶骨下，双腿伸向天花板。脚尖绷直，双腿大幅度画圈，打开再并拢。专注于髋关节的顺畅旋转，同时保持核心参与防止下背部拱起。';

  @override
  String get desc_foam_hiprela => '仰卧，泡沫轴置于臀下。膝盖弯曲，双腿缓慢左右摆动。深呼吸，感受髋关节及周围肌肉的放松。';

  @override
  String get desc_pelvicanteriortilt_ex =>
      '仰卧，膝盖弯曲，双脚平放地面。吸气并轻轻拱起下背部，使其离开地面。保持尾骨贴地，专注于骨盆前倾。';

  @override
  String get desc_foam_hiponecircle_ex =>
      '仰卧，泡沫轴置于臀下，面向天花板。双腿在地面伸直，然后将一条腿抬向天花板，用脚尖在空中画圈。收紧核心稳定躯干，防止骨盆摇晃，专注于髋关节的顺畅运动。';

  @override
  String get desc_pelvicposteiortilt_ex =>
      '舒适仰卧，膝盖弯曲，双脚平放。呼气并收紧下腹部，将肚脐拉向地面，使下背部平贴地面。骨盆后倾，感觉像是在轻轻卷起尾骨。';

  @override
  String get desc_adductfrogleg_st =>
      '四点支撑，膝盖尽可能宽地分开。脚踝与膝盖对齐或脚尖并拢。手掌撑地，上身放低，轻轻将臀部向后推向脚跟。保持呼吸，感受大腿内侧的深度拉伸。';

  @override
  String get desc_adductbackward_st =>
      '四点支撑，膝盖宽于肩。将要拉伸的腿向侧面伸直。手掌推地，轻轻将臀部向后坐向脚跟。舒适呼吸，感受大腿内侧的深度拉伸。';

  @override
  String get desc_foam_hipadduct_ex =>
      '仰卧看天花板，泡沫轴置于臀下。放松双腿，开始时膝盖向两侧宽宽打开。呼气，利用大腿内侧肌肉 (内收肌) 缓慢将膝盖并拢。注意不要让骨盆摇晃，重复动作。';

  @override
  String get desc_latstretchquadruped_ex =>
      '四点支撑。缓慢将臀部降向脚跟，同时手臂向前伸展。轻轻将胸部和腋窝压向地面，深呼吸，感受背部侧面 (背阔肌) 的舒展。';

  @override
  String get desc_scapularretraction_ex =>
      '直立站立，手臂在胸高处弯曲。手肘向后拉，用力将肩胛骨挤向脊柱。打开胸部，专注于背部肌肉的收缩，确保肩膀不耸起。';

  @override
  String get desc_quadrupedchin_ex =>
      '四点支撑姿势，视线朝向地面。轻轻将下巴向颈部收紧，仿佛在做“双下巴”，以对齐颈椎。确保头部不掉落或抬起，感受颈后部的伸展。';

  @override
  String get desc_quadbackward_ex =>
      '四点支撑。手掌轻推地面，缓慢将臀部向后移向脚跟，同时放松臀肌。保持脊柱中立，确保下背部不圆不拱。专注于髋关节的运动并重复。';

  @override
  String get desc_quadrupedheadrot_ex =>
      '四点支撑，手在肩下，膝在臀下。脊柱伸直，向下看地面。保持躯干稳定，注意不要抬头或低头。围绕脊柱轴线缓慢旋转头部，越过肩膀向后看。回到中心时专注于颈部的运动。';

  @override
  String get desc_catcamel_ex =>
      '四点支撑。手掌推地，弓背，将脊柱抬向天花板。看肚脐，感受肩胛骨分开。反之，将肚脐降向地面，向前看。';

  @override
  String get desc_quadforward_ex =>
      '四点支撑。手掌支撑体重，缓慢向前移动身体。收紧核心保持脊柱中立，防止摇晃。向前移动直到肩膀超过手腕，然后返回起始位置。';

  @override
  String get desc_supineelechinrot_ex =>
      '仰卧，手臂舒适地放在头顶。轻轻将下巴收向颈部，制造“双下巴”并对齐颈椎。保持收下巴，缓慢左右旋转头部。呼吸，专注于颈后部的伸展感。';

  @override
  String get desc_supinechinele_ex =>
      '仰卧，双手舒适地放在腹部。凝视天花板，轻轻将下巴收向颈部，仿佛制造“双下巴”，以对齐颈椎。确保头部不离开地面，专注于颈后部向地面伸展的感觉。';

  @override
  String get desc_supine_headrot_ex =>
      '舒适仰卧。轻轻将下巴收向颈部以伸展并对齐颈后部。保持收下巴，缓慢左右旋转头部。确保下巴不抬起，专注于深层颈部肌肉的运动。';

  @override
  String get desc_supinechin_ex =>
      '舒适仰卧。凝视天花板，轻轻将下巴收向颈部以对齐颈椎，仿佛制造“双下巴”。确保后脑勺不离开地面，感受颈后部的伸展感。';

  @override
  String get desc_supine_headelechin_ex =>
      '仰卧，头部离地约 1-2 厘米。看膝盖，将下巴收向锁骨以收缩深层颈部肌肉。指尖伸向脚部以防止耸肩，保持姿势。';

  @override
  String get desc_rhomboidstretchquadruped_ex =>
      '四点支撑。掌心向上，将要拉伸的手臂深深穿过对侧腋下。感受上背部的拉伸并保持呼吸。';

  @override
  String get desc_gluteusmaxfroglift_ex =>
      '仰卧，脚掌相对，膝盖向两侧打开呈蛙式。脚外侧压地，将臀部抬向天花板。收紧核心防止下背部拱起，专注于用力挤压臀部。';

  @override
  String get desc_gluteusmaxdfkneflexleglift_ex =>
      '俯卧，前额枕在手上。弯曲一膝至 90 度，勾脚背（背屈）。将脚推向天花板以抬起大腿，专注于挤压臀部。保持核心参与以防止下背部拱起。';

  @override
  String get desc_gluteusmaxdfkneextleglift_ex =>
      '俯卧，前额枕在手上。保持膝盖伸直，脚尖勾向胫骨。利用臀肌力量将腿抬向天花板。收紧核心稳定骨盆，防止下背部过度拱起。';

  @override
  String get desc_gluteusmaxpfkneflexleglift_ex =>
      '俯卧，前额枕在手上。弯曲一膝至 90 度，脚尖指向天花板。利用臀肌力量抬起大腿。收紧核心防止下背部拱起，专注于臀部收缩。';

  @override
  String get desc_gluteusmaxopfkneextleglift_ex =>
      '俯卧，前额枕在手上。保持膝盖伸直，脚尖指向天花板。利用臀肌力量将腿抬向天花板。收紧核心稳定骨盆，防止下背部过度拱起。';

  @override
  String get desc_gluteusmaxstandleglift_ex =>
      '直立面对墙壁，双手扶墙保持平衡。一膝弯曲 90 度，利用臀肌力量向后抬腿。收紧核心防止下背部过度拱起，确保上半身稳定，重复动作。';

  @override
  String get desc_sitkneeupdown_ex =>
      '端坐在椅子上，伸直一条腿。保持大腿前侧和内侧肌肉紧张，同时用腿做短促的上下脉冲运动。确保膝盖在整个运动过程中保持伸直，专注于大腿肌肉的刺激。';

  @override
  String get desc_sitkneeextband_ex =>
      '端坐在椅子上，阻力带绕过脚踝并固定在身后的椅腿上。利用大腿前侧肌肉缓慢伸展膝盖直至腿伸直。收紧核心稳定上半身，防止下背部拱起，专注于充分收缩大腿内侧肌肉。';

  @override
  String get desc_bridgekneeext_ex =>
      '仰卧，一膝弯曲，另一条腿平放在地板上。脚尖勾起，利用大腿前侧肌肉将腿抬向天花板，然后缓慢放回。专注于保持膝盖完全伸直，防止弯曲。';

  @override
  String get desc_bridgekneeext_exhold =>
      '仰卧，一膝弯曲。伸直另一条腿并稍微抬起臀部离开地面。收紧大腿前侧肌肉保持膝盖完全伸直并保持姿势，确保腿不接触地面。保持核心参与防止下背部拱起。';

  @override
  String get desc_bridgekneeextcircle_ex =>
      '仰卧，一膝弯曲。伸直另一条腿并抬起臀部离开地面。收紧大腿前侧肌肉保持膝盖锁定，用脚尖在空中画小圈。收紧核心保持身体稳定，防止骨盆摇晃。';

  @override
  String get desc_towelkneeext_exhold =>
      '坐在地板上，双腿伸直，在要锻炼的膝盖下放一条卷起的毛巾。收紧大腿前侧肌肉，轻轻将膝盖后部压入毛巾。感受膝盖完全伸直并保持收缩。';

  @override
  String get desc_foamkneeext_exhold =>
      '坐在地板上，在要锻炼的膝盖下放一个泡沫轴。弯曲另一侧膝盖，双手放在臀后支撑。脚尖勾向胫骨，收紧大腿前侧肌肉伸直膝盖，使脚跟离地。保持完全伸直的姿势。';

  @override
  String get desc_deadliftwallsingleleg_ex =>
      '侧身靠墙站立，手扶墙保持平衡。支撑腿膝盖微曲。髋部铰链（折叠）使躯干前倾，同时将另一条腿直直向后伸展。保持从头到脚跟的一条直线，专注于腘绳肌和臀部的张力。';

  @override
  String get desc_deadliftsingleleg_ex =>
      '直立站立，重心移至一条腿以找到平衡。支撑腿膝盖微曲，髋部铰链降低躯干，同时将另一条腿直直向后伸展。保持从头到脚跟的一条直线，感受腘绳肌和臀部的张力，然后返回起始位置。';

  @override
  String get desc_deadliftsinglelegfixed_ex =>
      '直立站立，一只脚放在身后的椅子或长凳上保持平衡。重心移至前腿。保持脊柱伸直，髋部铰链降低上半身。感受支撑腿腘绳肌和臀部的张力，然后返回起始位置。';

  @override
  String get desc_deadbug_ex =>
      '仰卧，手臂伸向天花板，双腿抬起膝盖弯曲 90 度。用力收紧核心，使下背部紧贴地面。呼气时缓慢将对侧手臂和腿伸向地面，然后返回起始位置，确保背部保持平坦。';

  @override
  String get desc_balldeadbug_ex =>
      '仰卧在地板上，手膝之间夹住一个健身球。收紧核心保持下背部平坦，然后将对侧手臂和腿伸向地面。用剩余的手和膝盖保持对球的压力以稳定它，然后缓慢返回起始位置。';

  @override
  String get desc_deadbugcore_ex =>
      '仰卧垫上，膝盖弯曲，双脚平放地面。深吸气并保持 15 秒。2. 完全呼气，骨盆后倾，将肚脐拉向脊柱。3. 收紧括约肌并支撑两侧，同时保持腹部张力。将双腿伸向天花板，手臂向前伸。4. 保持收下巴，继续向胸廓呼吸。最后，专注于保持这个“核心锁定”姿势 20 秒，不移动四肢。';

  @override
  String get desc_ecalfraiseev_ex =>
      '直立站立，双脚与肩同宽。抬起脚跟时，注意不要让脚踝向内滚动。通过抬起脚的外侧边缘（向小脚趾方向）来专注于外侧小腿肌肉。';

  @override
  String get desc_incalfraise_ex =>
      '直立站立，双脚与肩同宽。抬起脚跟时，重心移向脚的外侧边缘（小脚趾），产生脚掌相对的感觉。专注于内侧小腿肌肉，同时确保脚踝保持稳定，不要过度滚动。';

  @override
  String get desc_calrasie_ex =>
      '直立站立，双脚与髋同宽。通过脚趾推地，将脚跟高高抬离地面。重量均匀分布在脚趾上以保持脚踝稳定。专注于小腿肌肉的收缩，然后缓慢返回起始位置。';

  @override
  String get desc_kneeflecalfraise_ex =>
      '直立站立，膝盖微曲呈部分深蹲。保持这个弯曲膝盖的姿势，尽可能高地抬起脚跟并缓慢下落。此变式针对比目鱼肌，即小腿的深层肌肉。';

  @override
  String get desc_heelraiseball_ex =>
      '直立站立，在脚跟之间放一个小球（如网球）。用力夹住球以保持其位置，缓慢将脚跟抬离地面。确保脚踝不向外滚动，专注于锻炼内侧小腿肌肉。';

  @override
  String get desc_obliquelunge_ex =>
      '站直，一只脚向斜后方迈步，弯曲膝盖（像行屈膝礼）。收紧核心使骨盆朝前不扭转，然后缓慢下蹲并站起。';

  @override
  String get desc_reverselunge_ex =>
      '直立站立，双脚并拢。一只脚向后迈出一大步，降低身体直到双膝呈 90 度角。确保膝盖不内扣。保持躯干直立不前倾，用力蹬前脚跟返回起始位置。';

  @override
  String get desc_minilunge_ex =>
      '直立站立，双手在胸前紧握。双脚呈分腿站姿（或迈出一小步），微曲膝盖降低臀部（约 30-45 度）。在短范围内进行动作，而不是深弓步，以锻炼大腿肌肉同时尽量减少膝盖压力。';

  @override
  String get desc_sidelunge_ex =>
      '直立站立，一只脚向侧面迈出一大步。迈步腿髋部铰链向后坐，同时弯曲对侧膝盖。感受迈步腿内侧大腿的拉伸和臀部的力量，然后蹬地返回起始位置。';

  @override
  String get desc_forwardlunge_ex =>
      '直立站立并向前迈步，降低臀部直到双膝呈 90 度角。确保前膝不内扣。保持躯干直立，用力蹬前脚跟返回起始位置。保持膝盖在脚趾后方，专注于大腿和臀部的参与。';

  @override
  String get desc_lungetwistbackward_ex =>
      '直立站立，一只脚向后迈入弓步姿势。降低臀部，不让膝盖内扣，同时将躯干向前腿方向扭转。收紧核心保持平衡，视线随旋转移动，感受腹斜肌和脊柱的参与。';

  @override
  String get desc_lungetwistforward_ex =>
      '直立站立，向前迈入弓步姿势。降低臀部时，将躯干向前腿方向扭转，确膝盖不内扣。收紧核心保持平衡，视线随旋转移动，感受腹斜肌的参与。';

  @override
  String get desc_neckstretcharmopen_ex =>
      '坐或站直。一臂向侧面伸展，掌心向下。轻轻将头向对侧肩膀倾斜，拉伸颈部侧面。保持肩膀下沉，指尖向外延伸以感受拉伸。';

  @override
  String get desc_necktractionocciput_ex =>
      '坐直，手指在脑后交叉，托住颅底。轻轻向上拉头以拉长颈后部，同时微收下巴。保持肩膀放松下沉，专注于拉伸颈椎。';

  @override
  String get desc_neckisometriclateral_ex =>
      '坐直，一只手掌放在头侧。头用力顶手，手用力抵抗，确保头部保持静止直立。确头部不倾斜，肩膀保持下沉，专注于颈侧的张力。';

  @override
  String get desc_neckisometricextension_ex =>
      '坐直，手指在脑后交叉。后脑勺用力顶手，手臂抵抗，确保头部保持静止。保持收下巴，专注于颈后部肌肉的张力。';

  @override
  String get desc_neckisometricrotation_ex =>
      '坐直，手放在太阳穴上。施加压力仿佛要将头转向手，但用手抵抗使头保持静止。保持躯干稳定，感受颈部肌肉的张力。';

  @override
  String get desc_necktractionchin_ex =>
      '坐直，握拳放在下巴下。用拳头轻轻向上推下巴以拉伸颈前部。专注于向上拉长颈部而不是过度后仰头部，确保肩膀保持放松。';

  @override
  String get desc_neckextensionrange_ex =>
      '坐直，脊柱挺直。双手放在胸前保持稳定。缓慢向后仰头，视线指向天花板。嘴巴轻闭，感受颈前部的拉伸。只在无痛范围内移动，然后缓慢返回起始位置。';

  @override
  String get desc_neckrotationrange_ex =>
      '坐直，脊柱挺直。双手放在胸前稳定躯干。缓慢将头转向一侧，下巴靠近肩膀。确保身体不随之转动，视线自然跟随。只在无痛范围内移动，然后回到中心，换边重复。';

  @override
  String get desc_monsterwalkside_ex =>
      '膝盖微曲呈深蹲姿势站立。一只脚向侧面迈一大步。后脚跟随放松，但保持足够的距离以维持带子的张力。确保膝盖不内扣，感受外侧臀肌的参与。';

  @override
  String get desc_monsterwalkforward_ex =>
      '膝盖微曲呈部分深蹲姿势站立。一只脚向斜前方迈步。移动时双脚保持分开以维持带子的恒定张力。确保膝盖不内扣，专注于臀部和大腿的参与。';

  @override
  String get desc_monsterwalkstationaryforward_ex =>
      '膝盖微曲呈深蹲姿势站立。保持站姿，一只脚向前迈出，然后收回起始位置。整个动作过程中保持带子的恒定张力。确保站立腿的膝盖不内扣，专注于臀部和大腿的参与。';

  @override
  String get desc_ankleeversionseatedband_ex =>
      '双腿伸直坐下，带子绕在脚上。用对侧手握住带子从内侧产生阻力。保持脚跟在地面，脚趾向外推以对抗带子。确保腿和膝盖保持静止，仅隔离脚踝运动。';

  @override
  String get desc_ankleinversionseatedband_ex =>
      '双腿伸直坐下，带子绕在脚上。向外拉带子产生阻力。保持脚跟在地面，脚底向内转以对抗带子。保持腿部静止，仅隔离脚踝运动。';

  @override
  String get desc_anklemobilitywriting_ex =>
      '双腿伸直坐下，脚踝垫在泡沫轴或枕头上使脚悬空。想象大脚趾是一支笔，在空中写字母（字母或数字）。保持腿部静止，仅隔离脚踝运动，动作尽可能大且流畅。';

  @override
  String get desc_anklemobilitybandlunge_ex =>
      '一只脚放在台阶或长凳上，阻力带套在脚踝（踝骨下方）。保持脚跟稳固着地，重心前移使膝盖超过脚趾。在无痛范围内移动以提高脚踝灵活性，确保脚跟不抬起。';

  @override
  String get desc_anklemobilityplantarflexionband_ex =>
      '双腿伸直坐下，脚踝垫在泡沫轴上。阻力带绕过前脚掌，手握两端产生张力。脚趾向下推（绷脚尖）对抗阻力。收紧小腿肌肉，缓慢返回起始位置。';

  @override
  String get desc_anklemobilitystandingdorsiflexionband_ex =>
      '将阻力带固定在身后，绕过前脚踝（踝骨下方）。呈弓步姿势，脚跟平放地面，膝盖向前驱动超过脚趾。让带子向后拉动踝关节以提高灵活性和活动范围。';

  @override
  String get desc_anklemobilityseateddorsiflexionband_ex =>
      '双腿伸直坐下，脚踝垫在泡沫轴上。阻力带绕过脚背，固定在前方产生阻力。保持脚跟静止，用力将脚趾拉向胫骨。确保膝盖保持伸直，感受胫骨前侧的参与。';

  @override
  String get desc_footmuscle_rel =>
      '直立站立，一只脚放在按摩工具（如棍子）上。施加轻微体重，缓慢前后滚动脚底。在任何紧绷或压痛点轻轻下压，然后抬起和放下脚趾以轻柔释放足部肌肉张力。';

  @override
  String get desc_seatbandrow_ex =>
      '直立站立，双手握住带子。背部挺直，胸部打开，通过向后驱动肘部拉动带子。保持肩膀下沉避免耸肩，向脊柱挤压肩胛骨以强力激活背部肌肉。';

  @override
  String get desc_bandhight_ex =>
      '直立站立，双手握住带子举过头顶。肘部微曲，向两侧拉开带子。保持肩膀下沉避免耸肩，专注于挤压肩胛骨以激活上背部。';

  @override
  String get desc_bandpullquadruped_ex =>
      '在长凳或长椅上呈四点支撑姿势。单手握住带子，向后拉肘，擦过肋骨。收紧核心防止躯干旋转或臀部偏移，专注于背部肌肉的参与。';

  @override
  String get desc_bandpulltrunkextension_ex =>
      '固定带子并双手握住，以站立姿势准备。收紧核心，利用臀部和下背部挺直躯干并站起。保持脊柱伸直避免圆背，感受背部肌肉的参与。';

  @override
  String get desc_bandpulltrunkrotation_ex =>
      '低位固定带子，侧身站立，双手握住带子。手臂伸直，通过旋转躯干向斜上方拉动带子。专注于用核心和腹斜肌扭转而非手臂力量，保持臀部和下半身稳固着地。';

  @override
  String get desc_bandpullapart_ex =>
      '直立站立，双手握住带子在胸前伸展。向两侧以及斜上下方拉开带子。保持肩膀下沉避免耸肩，专注于向脊柱挤压肩胛骨以激活背部肌肉。';

  @override
  String get desc_bandpullstandingrow1_ex =>
      '将带子固定在门框上，弯曲膝盖，上半身前倾。腰部前弯，背部挺直，像擦过肋骨一样向后拉肘。确保背部不圆或肩膀不内扣，通过挤压肩胛骨感受背部肌肉的刺激。';

  @override
  String get desc_bandpullstandingrow2_ex =>
      '将带子固定在前方，直立站立握住两端。膝盖微曲保持稳定，向后拉带子，肘部紧贴身体两侧。收紧核心保持躯干稳定，专注于挤压肩胛骨以锻炼背部肌肉。';

  @override
  String get desc_bandpullfacepull_ex =>
      '直立站立，双手握住带子。保持肘部与肩同高，将带子拉向面部（前额或耳朵）。保持肩膀下沉避免耸肩，向脊柱挤压肩胛骨以强力激活上背部和后肩。';

  @override
  String get desc_briddog_ex =>
      '在桌式姿势下四点支撑。收紧核心保持背部平坦防止拱起。同时向外伸展对侧手臂和腿。专注于保持平衡和稳定，不让躯干倾斜，尽可能远地伸展手臂和腿。';

  @override
  String get desc_wallarmelev_ex =>
      '背部和臀部靠墙站立，双脚稍微向前迈出。肘部弯曲 90 度与肩同高，向后旋转手臂使手指触墙。收紧核心使下背部平贴墙壁，然后缓慢向上滑动双臂并滑回。';

  @override
  String get desc_wallarmelevheadrot_ex =>
      '背部和臀部靠墙站立，轻收下巴对齐姿势。缓慢举起一只手臂，同时旋转头部视线跟随手部。收紧核心保持下背部平贴墙壁，专注于颈部和肩膀的顺畅协调。';

  @override
  String get desc_wallarmelevchinin_ex =>
      '背部和臀部紧贴墙壁站立，轻收下巴对齐颈部。缓慢举起一只手臂。收紧核心保持下背部平贴墙壁，并确保整个动作中下巴保持收紧。';

  @override
  String get desc_wallfacingpushheadrot_ex =>
      '面向墙壁站立，双手放在肩高处。用手的小指侧轻推墙壁，举过头顶以稳定肩胛骨平贴背部。保持此压力，缓慢左右旋转头部。确保肩膀不耸起，躯干保持静止，专注于颈关节的运动。';

  @override
  String get desc_wallsilde_ex =>
      '面向墙壁站立，手的小指侧靠在墙上。保持小指侧推墙的轻微压力，缓慢向上滑动双臂。收紧腋下保持肩膀下沉，收紧核心防止返回时下背部过度拱起。';

  @override
  String get desc_bridgewband_ex =>
      '仰卧，膝盖弯曲，双脚平放。将带子横跨髋部，双手将两端按在地板上。通过脚跟发力将臀部推向天花板，确保下背部变直。对抗带子的阻力挤压臀部，注意不要过度拱起下背部。';

  @override
  String get desc_bridgewball_ex =>
      '仰卧，膝盖弯曲，双脚平放，膝盖间夹球。挤压球以激活大腿内侧，然后通过脚跟发力将臀部推向天花板。专注于臀部和大腿内侧的张力，避免过度拱起下背部。';

  @override
  String get desc_bridgeoneleglift_ex =>
      '仰卧，膝盖弯曲。准备时弯曲一条腿，与对侧膝盖高度对齐。通过支撑脚的脚跟发力抬起臀部。收紧核心防止骨盆向一侧倾斜，感受支撑腿臀部的强烈收缩。';

  @override
  String get desc_bridge_ex =>
      '仰卧，膝盖弯曲，双脚与髋同宽。通过脚跟发力将臀部推向天花板。收紧核心防止下背部过度拱起，并在顶部专注于挤压臀部。';

  @override
  String get desc_antscalene_st =>
      '坐或站直，双手交叉放在锁骨下方，轻轻下压。保持胸部固定，缓慢转头向斜后方看以拉伸颈前部。将下巴推向天花板以加深前斜角肌的拉伸。';

  @override
  String get desc_midscalene_st =>
      '坐或站直，双手交叉放在锁骨下方，轻轻下压。固定上半身，视线向前，将头向侧面倾斜，耳朵靠近肩膀。确保肩膀不抬起，感受颈侧的拉伸。';

  @override
  String get desc_postscalene_st =>
      '坐或站直，双手交叉放在锁骨下方，轻轻下压。上半身固定，将头向同侧旋转并看向腋窝。感受颈前部的深度放松，仿佛将后脑勺拉向固定手对侧的肩膀。';

  @override
  String get desc_sideplank_ex =>
      '侧卧，前臂在垫子上，确保手肘在肩膀正下方。收紧核心和臀部抬起髋部，从头到脚跟形成一条直线。保持姿势，确保髋部不下垂或向后推。';

  @override
  String get desc_sideplankkneebenthalf_ex =>
      '侧卧，手肘在肩膀正下方，膝盖弯曲 90 度。收紧核心和臀部将髋部抬离地面，从头到膝盖形成一条直线。保持此姿势，确保不塌肩或让髋部下垂。';

  @override
  String get desc_sideplankkneeextendedhalf_ex =>
      '侧卧，手肘在地板上，伸直双膝，腿成直线。手肘位于肩膀正下方。收紧核心和臀部抬起双腿，保持直线至脚趾，保持。';

  @override
  String get desc_sideplankkneeextendedarmextended_ex =>
      '侧卧，手肘在地板上，双腿伸直。收紧核心和臀部抬起髋部，同时将上方手臂伸直指向天花板。保持手臂和腿伸直，保持姿势，平衡以防止躯干摇晃。';

  @override
  String get desc_flexuppertrapezius_st =>
      '端坐在椅子上，一手抓住椅底以固定肩膀。头转向固定手一侧，抓住同侧头部，拉向对侧锁骨。保持固定肩下沉防止耸肩，感受颈后部和上肩的深度拉伸。';

  @override
  String get desc_sideuppertrapezius_st =>
      '端坐在椅子上，一手抓住椅底以固定肩膀。视线向前，抓住固定手同侧的头部，轻轻向对侧肩膀倾斜。确保持住不动使固定肩不抬起，感受颈侧和上肩的拉伸。';

  @override
  String get desc_superman_ex =>
      '俯卧在垫子上，双手放在脸旁。收紧核心和臀部，同时将上半身和双腿抬离地面。视线向下避免拉伤颈部，感受背部和臀部的收缩。';

  @override
  String get desc_supermanoneleglift_ex =>
      '俯卧在垫子上，手臂和腿完全伸展。收紧核心保护下背部，然后缓慢同时抬起一条腿和对侧手臂。确保骨盆紧贴地面防止躯干扭转，保持膝盖和手肘伸直，感受臀部和下背部的参与。';

  @override
  String get desc_ballwsquat_ex =>
      '直立站立，膝盖间夹球。内侧大腿用力挤压球，降低臀部进入深蹲姿势。收紧核心保持脊柱伸直，站起时保持对球的挤压。';

  @override
  String get desc_squat_ex =>
      '直立站立，双脚与肩同宽，双手在胸前紧握。臀部向后向下沉，仿佛坐在隐形椅子上。确保膝盖不内扣或过度超过脚趾。保持背部挺直，通过脚跟发力返回起始位置。';

  @override
  String get desc_widesquat_ex =>
      '站立，双脚宽于肩宽，脚趾向外 45 度角。保持背部挺直并降低臀部，确保膝盖向脚趾方向推出。专注于内侧大腿和臀部的参与，避免膝盖内扣。';

  @override
  String get desc_minisquat_ex =>
      '直立站立，双脚与肩同宽，双手在胸前紧握。弯曲膝盖约 45 度轻微降低臀部。收紧核心防止下背部过度拱起，返回起始位置时感受前大腿的张力。';

  @override
  String get desc_smosquat_ex =>
      '站立，双脚宽于肩宽，脚趾向外约 45 度。保持上半身直立，深蹲，确保膝盖指向脚趾。专注于内侧大腿和臀部的深度参与，站起时强力挤压臀部。';

  @override
  String get desc_dumbellsquat_ex =>
      '站立，双脚与肩同宽，双手持哑铃（或壶铃）于胸高。保持背部挺直，核心收紧，臀部向后向下沉。确保重量贴近身体，躯干不过度前倾，然后通过双脚发力返回起始位置。';

  @override
  String get desc_squatonelegfixedquadriceps_ex =>
      '将一只脚的脚背放在身后的长凳或椅子上支撑。保持躯干直立，弯曲站立腿缓慢降低臀部。确保膝盖与脚趾对齐，专注于前大腿 (股四头肌) 的张力，推回起始位置。';

  @override
  String get desc_squatonelegfixedglute_ex =>
      '将一只脚的脚背放在身后的长凳上，上半身略微前倾将重心移至臀部。弯曲前膝深蹲，仿佛向后坐。重心放在前脚跟，收紧臀部，通过斜向上推头站起。';

  @override
  String get desc_achillesstretchwall_ex =>
      '面对墙壁站立，双手放在墙上与肩同高。后退一条腿，保持膝盖伸直，弯曲前膝使身体向墙倾斜。确保后脚跟平贴地面，感受小腿和跟腱的深度拉伸。';

  @override
  String get desc_serratusanteriorpushpluselbow_ex =>
      '四点支撑开始。弯曲手肘，然后用力用手肘推地，拱起上背部并分开肩胛骨。收紧核心防止下背部拱起，感受腋下肌肉 (前锯肌) 的收缩。';

  @override
  String get desc_serratusanteriorpushplus_ex =>
      '在桌式姿势下四点支撑。保持手肘伸直，用力推地拱起上背部并分开肩胛骨。然后缓慢降低胸部使肩胛骨靠拢。确保整个动作中手肘锁定，专注于腋下肌肉。';

  @override
  String get desc_serratusanteriorsupinepushplusband_ex =>
      '仰卧，膝盖弯曲，带子绕在背部 (肩胛骨处)，双手握住两端伸向天花板。保持手肘锁定，像打天花板一样向上推拳头，使肩胛骨下角离开地面。对抗阻力缓慢降低肩膀，感受腋下肌肉的刺激。';

  @override
  String get desc_serratusanteriorsupinepushplus_ex =>
      '仰卧，膝盖弯曲，手臂伸直指向天花板。保持手肘完全伸展，指尖向上推仿佛戳天花板，使肩胛骨下角离开地面。缓慢返回起始位置，感受腋下内侧肌肉 (前锯肌) 的参与。';

  @override
  String get desc_serratusanteriorstandingpushplusband_ex =>
      '直立站立，带子绕在上背部，手握两端。手臂在肩高处向前伸直。保持手肘锁定，拳头进一步向前推以分开肩胛骨。缓慢返回起始位置，保持对抗带子阻力的控制。';

  @override
  String get desc_shouldermoflexion_ex =>
      '直立站立，手臂在体侧。手肘伸直，拇指向上，缓慢将手臂举过头顶。肋骨下沉防止下背部拱起或耸肩。在无痛范围内尽可能举高，然后返回起始位置。';

  @override
  String get desc_shouldermoabduction_ex =>
      '侧身靠墙站立，手臂在体侧。保持手肘伸直，拇指向上，缓慢向侧面抬起手臂。放松上斜方肌防止耸肩，在无痛范围内尽可能举高，然后缓慢返回起始位置。';

  @override
  String get desc_shouldermoir_ex =>
      '直立站立，一只手背放在腰部。双手握毛巾，沿脊柱缓慢上下滑动。注意不要过度前倾或圆肩，在无痛范围内尽可能高地移动，然后返回开始。';

  @override
  String get desc_shouldermoext_ex =>
      '侧身靠墙站立，靠近墙的手臂向后伸展，手掌贴墙。保持手肘伸直，肩膀向后滚动，弯曲膝盖和髋部做类似深蹲的动作。保持躯干朝前避免扭转，确保肩膀不前卷，在无痛范围内进行。';

  @override
  String get desc_chinsidelying_ex =>
      '侧卧，脊柱和头部对齐。轻轻将下巴收向喉咙制造双下巴，然后头部向后倾斜。注意动作中不要旋转头部。';

  @override
  String get desc_piriformis_st =>
      '仰卧，膝盖弯曲。将一个脚踝交叉在对侧膝盖上形成“4”字形。双手抱住下方腿的大腿或胫骨后侧，轻轻拉向胸部。保持尾骨贴地，感受交叉腿臀部的深度拉伸。';

  @override
  String get desc_iliopsoasstandingbandpull_ex =>
      '直立站立，双脚套上迷你带。保持姿势挺直，对抗阻力将一个膝盖抬向肚脐。收紧核心防止上半身后仰或摇晃，感受髋前部 (髂腰肌) 的收缩，缓慢返回起始位置。';

  @override
  String get desc_iliopsoaskettlebelllift_ex =>
      '侧身靠墙站立，一手支撑。脚勾住壶铃把手。保持上半身直立，利用髋屈肌将膝盖抬向肚脐。收紧核心防止拱背或摇晃，缓慢返回起始位置。';

  @override
  String get desc_iliopsoassupinelegraise_ex =>
      '仰卧，双手放在臀下保护下背部。收紧核心，下背部压向地面，缓慢直腿上举。在下背部不离地的前提下尽可能低地放下双腿，保持髂腰肌和下腹部的持续张力。';

  @override
  String get desc_iliopsoasseatedbandpull_ex =>
      '坐在地板上，腿伸直，双脚套上迷你带，双手放在身后支撑。收紧核心保持稳定，对抗带子阻力将一个膝盖拉向胸部。专注于髋前部深处 (髂腰肌) 的收缩，缓慢返回起始位置。';

  @override
  String get desc_iliopsoasseatedabdbandpull_ex =>
      '坐在地板上，腿伸直，双脚套上迷你带，双手放在身后支撑。收紧核心保持稳定。将一个膝盖拉向胸部，同时向外打开腿 (外展)。感受髋屈肌和外侧髋部肌肉的参与，缓慢返回起始位置。';

  @override
  String get desc_jumpwsoft_ex =>
      '双脚与肩同宽站立。微曲膝盖，手臂后摆，利用动量轻轻跳起。专注于柔软着地，前脚掌先着地，随即弯曲膝盖和髋部以安静吸收冲击。';

  @override
  String get desc_calfstretchstairs_ex =>
      '仅用前脚掌站在台阶或方块边缘，扶墙或栏杆保持平衡。保持膝盖伸直，缓慢降低脚跟至台阶水平以下。利用体重轻轻下压，感受小腿肌肉的深度拉伸。';

  @override
  String get desc_calfstretchkneeflexion_st =>
      '面对墙壁站立，双手扶墙保持平衡。一只脚稍向后退，双膝弯曲，仿佛坐下般降低臀部。保持后脚跟紧贴地面，感受小腿下部 (比目鱼肌) 和跟腱的深度拉伸。';

  @override
  String get desc_calfstretchbandpull_ex =>
      '坐在地板上，腿伸直，将带子 (或毛巾) 绕在一只脚的前脚掌上。保持膝盖伸直，轻轻将带子拉向身体以屈曲脚部。保持背部挺直，感受小腿后侧的拉伸。';

  @override
  String get desc_calfstretchwall_ex =>
      '面对墙壁站立，双手扶墙支撑。一只脚向后退，膝盖伸直，弯曲前膝使身体向墙倾斜。加深前膝弯曲，同时用力将后脚跟压入地面防止抬起，感受后腿小腿的深度拉伸。';

  @override
  String get desc_calfstretchtowel_st =>
      '坐在地板上，腿伸直，将毛巾绕在一只脚的前脚掌上。双手握住两端，轻轻将毛巾拉向自己，同时保持膝盖伸直。确保背部相对挺直，当脚向身体屈曲时感受小腿后侧的深度拉伸。';

  @override
  String get desc_gmedkneeflexlegup_ex =>
      '侧卧，一手支撑头部，双腿堆叠，膝盖弯曲约 90 度。将上方腿的脚趾拉向胫骨，保持膝盖角度，将整条腿抬向天花板。确保腰部和骨盆保持垂直防止向后滚动，缓慢放下腿，感受侧髋 (臀中肌) 的参与。';

  @override
  String get desc_gmedkneeextlegup_ex =>
      '侧卧，下方腿弯曲保持平衡。伸直上方腿，脚趾拉向胫骨。保持腰部和骨盆垂直于地面，向侧面抬腿。确保抬起的脚不相对于躯干前移，脚趾指向前方不向天花板旋转，感受侧髋 (臀中肌) 的参与。';

  @override
  String get desc_gmedbandflexlegup_ex =>
      '大腿套上阻力带，侧卧，膝盖弯曲约 90 度。将上方腿的脚趾拉向胫骨，保持膝盖角度，对抗带子阻力将腿抬向天花板。保持腰部和骨盆垂直防止向后滚动，专注于侧髋 (臀中肌) 的深度参与，缓慢放下腿。';

  @override
  String get desc_gmedbandextlegup_ex =>
      '大腿套上阻力带，侧卧，下方腿弯曲保持平衡。伸直上方腿，脚趾拉向胫骨。保持腰部和骨盆垂直防止向后滚动，对抗带子阻力抬腿。确保抬起的脚不相对于躯干前移，脚趾指向前方不向天花板旋转，感受侧髋 (臀中肌) 的参与。';

  @override
  String get desc_gmedwall_ex =>
      '侧身靠墙呈弓步姿势，在膝盖外侧和墙之间放一个泡沫轴 (或球)。另一只手扶泡沫轴 (或棍子) 保持平衡。膝盖用力向墙推物体保持或上下移动。收紧核心防止骨盆旋转，保持推墙腿侧髋 (臀中肌) 的参与。';

  @override
  String get desc_gmedbridge_ex =>
      '仰卧，膝盖弯曲，在膝盖上方大腿处套上阻力带。抬起臀部进入桥式，同时向外推膝盖对抗带子。收紧核心和臀部防止拱背，感受臀部和外侧髋部 (臀中肌) 的张力，然后返回开始。';

  @override
  String get desc_gmedbandstand_ex =>
      '站立，大腿套上阻力带，扶泡沫轴 (或椅子) 保持平衡。保持微蹲姿势，膝盖微曲，向外推膝盖对抗带子。脚趾拉向胫骨，但确保整个脚底平贴地面不抬起边缘。保持此姿势防止膝盖内扣，维持侧髋 (臀中肌) 的恒定张力。';

  @override
  String get desc_kettleswing_ex =>
      '双脚宽于肩宽站立，双手握壶铃。髋部铰链降低躯干，然后通过臀部的力量向前驱动骨盆，利用动量将壶铃摆动至胸高。避免用手臂提拉，收紧核心防止背部圆起，有节奏地进行动作。';

  @override
  String get desc_kettlesquat_ex =>
      '双脚宽于肩宽站立，双手持壶铃于胸高。收紧核心保持躯干直立，然后臀部向后向下沉，仿佛坐在隐形椅子上。站起时通过脚跟用力推地，利用臀部的力量向前移动骨盆，返回起始位置。';

  @override
  String get desc_clamshell_ex =>
      '侧卧，一手支撑头部，双腿堆叠，膝盖弯曲约 90 度。保持脚跟接触，将上方腿的脚趾拉向胫骨，像贝壳一样打开膝盖向天花板抬起。确保腰部和骨盆垂直于地面防止向后滚动，缓慢放下膝盖时感受侧臀和后臀的参与。';

  @override
  String get desc_clamshellband_ex =>
      '大腿套上阻力带，侧卧，一手支撑头部。双腿堆叠，膝盖弯曲约 90 度。保持脚跟接触，将上方腿的脚趾拉向胫骨，对抗带子阻力像贝壳一样打开膝盖向天花板抬起。确保腰部和骨盆垂直于地面防止向后滚动，缓慢放下膝盖时感受侧臀和后臀的参与。';

  @override
  String get desc_chintuckseated_ex =>
      '直立坐好，脊柱挺直。保持视线向前，水平向喉咙回收下巴，制造双下巴。确保头部不上仰或下低。感受颈后部的拉长，短暂保持，返回起始位置。';

  @override
  String get desc_chintuckplank_ex =>
      '用力推地，用肘部和膝盖支撑自己，保持头背对齐。视线固定在地板上，轻轻将下巴向喉咙回收制造双下巴，然后将后脑勺推向天花板。避免头部过度上仰或下低，专注于拉长颈后部。';

  @override
  String get desc_shortfoot_ex =>
      '坐或站，双脚平行。不卷曲脚趾，保持平放，想象将前脚掌和脚跟相互拉近以抬起内侧足弓。保持张力仿佛脚变短了，然后缓慢释放。专注于激活足部内在肌肉。';

  @override
  String get desc_footsciss_ex =>
      '坐或站，用脚趾做动作。交替抬起大脚趾（其他脚趾按下）和按下大脚趾（其他脚趾抬起）。专注于足底肌肉的精细控制。';

  @override
  String get desc_flatfootexercisebandgrab_ex =>
      '单腿站立，准备用大脚趾抓住悬挂带子的末端。利用大脚趾的力量紧紧抓住并拉动带子。避免简单卷曲脚趾；相反，专注于内侧足弓抬起的感觉，保持张力确保不掉落带子。';

  @override
  String get desc_flatfootexercisebandrockpaperscissors_ex =>
      '将带子放在脚背上，固定在另一只脚周围产生阻力。对抗此张力，抬起脚趾并抬高内侧足弓，仿佛将前脚掌和脚跟相互拉近。对抗阻力移动时感受足底肌肉的强烈收缩。';

  @override
  String get desc_flatfootexercisetowelgrab_ex =>
      '坐或站，脚下放一条毛巾。保持脚跟踩地，卷曲脚趾紧紧抓住毛巾并向自己拉动。继续向内抓皱毛巾以增强足部内在肌肉并支撑足弓。';

  @override
  String get desc_onelegflatfootshortfoot_ex =>
      '直立站立并抬起一条腿，靠另一条腿平衡。在支撑脚上，保持脚趾平放不卷曲，通过想象将前脚掌和脚跟相互拉近来抬起内侧足弓。保持这种“缩短”的足部张力并保持姿势，以提高足弓力量和平衡。';

  @override
  String get desc_plank_ex =>
      '开始时用前臂支撑，肘部在肩膀正下方。抬起膝盖，从头到脚跟形成一条直线。用力收紧核心和臀部，防止下背部下塌或臀部高耸，保持姿势。';

  @override
  String get desc_plankhalf_ex =>
      '用前臂支撑，肘部在肩膀正下方，膝盖和小腿放在地板上。抬起臀部，从头到臀部形成一条直线。收紧核心防止下背部拱起或臀部后移，保持姿势。';

  @override
  String get desc_plankhalfkneebent_ex =>
      '用前臂支撑，肘部在肩膀正下方，膝盖在地板上。弯曲膝盖约 90 度，将脚抬向天花板。抬起臀部，从头到臀部形成一条直线。收紧核心防止下背部拱起，保持姿势。';

  @override
  String get desc_hamstringstretchfigure4_st =>
      '仰卧，膝盖弯曲。将一个脚踝交叉在对侧膝盖上形成“4”字形。双手穿过腿部抱住大腿后侧，轻轻拉向胸部。然后，弯曲并完全伸直被抱腿的膝盖。确保尾骨贴近地面，感受大腿后侧的舒爽拉伸。';

  @override
  String get desc_hamstringstretchtowel_st =>
      '仰卧，一膝弯曲。抬起另一条腿，毛巾绕过脚底，双手握住两端。伸直膝盖使脚底朝向天花板，轻轻拉动毛巾将腿带向躯干。确保尾骨保持在地面，感受大腿后侧 (腘绳肌) 的拉伸。';

  @override
  String get desc_hamstringstandingkneeflexion_ex =>
      '将阻力带固定在一只脚下，另一端套在工作腿的脚踝上。直立站立，靠支撑腿平衡。向后卷曲工作腿，对抗阻力将脚跟带向臀部。保持膝盖对齐防止工作膝前移，保持上半身稳定，感受大腿后侧 (腘绳肌) 的收缩。';

  @override
  String get desc_hamstringpronekneeflexion_ex =>
      '俯卧，阻力带套在脚踝上。收紧核心使骨盆平贴地面并稳定上半身。弯曲一膝，用力将脚跟拉向臀部。确保臀部不抬起，下背部不过度拱起，专注于大腿后侧 (腘绳肌) 的收缩。';

  @override
  String get desc_supinelumbarkneepull_ex =>
      '仰卧，腿伸直。收紧核心将下背部压向地面，确保无缝隙。从这个稳定位置，弯曲双膝并带向胸部，用手抱住。感受下背部的舒爽拉伸。';

  @override
  String get desc_lumbarextensionhandwalk_ex =>
      '俯卧，手放在地板上。用手掌推地抬起上半身。保持骨盆在地面，视线跟随手部移动。按照图片所示数字移动手部，感受背部和腰部的刺激。';

  @override
  String get desc_lumbarextensionsphinx_ex =>
      '俯卧，用前臂支撑上半身，肘部与肩同宽。轻轻将手肘压入地面，向前挺胸，拉长脊柱。确保骨盆保持在地面，避免耸肩。在舒适、无痛的范围内保持姿势。';

  @override
  String get desc_lumbarextensionchin_ex =>
      '舒适俯卧，双手叠放在下巴下。放松全身，释放髋部和下背部的所有张力。保持自然呼吸，在此姿势休息，轻柔地让脊柱曲线形成。';

  @override
  String get desc_lumbarextensionelbowextension_ex =>
      '俯卧，手放在肩高 (或胸旁) 的地板上。缓慢伸直手肘，推地抬起上半身。保持骨盆紧贴地面，确保肩膀放松远离耳朵。伸直手臂拉长脊柱，仅在无痛范围内移动。';

  @override
  String get desc_rotatorcuff90abductionexternalrotation_ex =>
      '将带子固定在前方，单手握住。抬起肘部至肩高，弯曲 90 度。肘部固定在墙上防止移动，旋转肩膀将拳头向后拉向天花板。确保肘部不低于肩高，上半身不后仰，专注于肩膀后侧的深度参与。';

  @override
  String get desc_rotatorcuff90abductioninternalrotation_ex =>
      '将带子固定在身后，单手握住。抬起肘部至肩高，弯曲 90 度。肘部固定在墙上防止移动，向内旋转肩膀，缓慢将拳头向下拉向地面。确保肩膀不前卷，躯干不旋转，专注于肩膀前侧的深度参与。';

  @override
  String get desc_rotatorcuffexternalrotation_ex =>
      '将带子固定在对侧手或柱子上，用锻炼臂握住。肘部弯曲 90 度紧贴体侧，或在腋下夹毛巾确保肘部不漂移。拳头向外旋转，保持肘部固定，利用肩膀后侧肌肉拉动带子。';

  @override
  String get desc_rotatorcuffinternalrotation_ex =>
      '将带子固定在体侧的柱子上，用工作臂握住。肘部弯曲 90 度紧贴体侧，或在腋下夹毛巾防止肘部漂移。拳头向内旋转拉向腹部。保持肘部固定，确保拉动带子时肩膀不前卷。';

  @override
  String get desc_rotatorcuffserratusinfraspinatus_ex =>
      '直立站立，手握带子，肘部在体侧弯曲 90 度。保持躯干稳定，双手向前伸至最远，然后拉回起始位置。接着，拳头向外旋转，确保肘部贴近身体。专注于感受腋下 (前锯肌) 和肩膀后侧 (冈下肌) 的参与。';

  @override
  String get desc_suboccipitalreleasefinger_rel =>
      '双手放在脑后，指尖置于颅底与颈部交界处的凹陷处 (枕下肌群)。用指尖轻轻向上按压颅底。同时，向后收下巴以压迫深层紧张肌肉，感受张力释放。';

  @override
  String get desc_suboccipitalreleasefoamroller_rel =>
      '仰卧，将泡沫轴置于颅底，头颈交界处，而非颈部曲线下方。放松身体，让头部的重量对滚轴施加轻微压力。缓慢左右摇头做“不”的动作，轻柔按摩紧张的枕下肌群。';

  @override
  String get desc_scm_st =>
      '坐或站直，肩膀放松，目视前方。双手固定锁骨。缓慢转头向一侧，然后向天花板方向斜抬下巴。接着，将头侧向倒向固定手的对侧耳朵。保持平稳呼吸，感受从耳后延伸至锁骨前方的胸锁乳突肌 (SCM) 的舒爽拉伸。';

  @override
  String get desc_thoracicmobilityflexion_ex =>
      '端坐在椅子上，双手放在膝盖上。伸直手肘，缓慢呼气时双手向前伸。收下巴看肚脐，拱起背部并向后推。专注于肩胛骨分开的感觉，以放松上背部肌肉并改善胸椎活动度。';

  @override
  String get desc_thoracicmobilityelbowflexionextension_ex =>
      '端坐在椅子上，双手在脑后交叉。向后拱起脊柱，仿佛将胸部抬向天花板。反之，收下巴看肚脐，圆背向后推。此外，旋转躯干并重复伸展和圆背动作。收紧核心防止下背部过度拱起，感受上背部和胸部的拉伸。';

  @override
  String get desc_thoracicmobilityarmextensionextension_ex =>
      '端坐在椅子上，双臂在肩高向前伸直。双臂向两侧大开，将胸部推向天花板以伸展上背部 (胸椎)。专注于挤压肩胛骨，然后将手臂回到起始前方位置并重复动作。';

  @override
  String get desc_foamthoracicext_ex =>
      '仰卧，膝盖弯曲，将泡沫轴置于肩胛骨下方 (上背部)。双手托头，轻轻向后拱起上半身，确保臀部不过度抬起。伸展脊柱，仿佛向天花板打开胸部，感受舒爽拉伸。';

  @override
  String get desc_thoracicrotationquadruped_ex =>
      '双手在肩下，膝盖在臀下，四点支撑。一只手轻放脑后。将肘部卷向对侧手臂，轻微圆背。然后，呼气并向外旋转躯干，将肘部指向天花板。视线跟随肘部，保持臀部稳定，感受上背部 (脊柱) 的旋转。';

  @override
  String get desc_thoracicmoseatopen_ex =>
      '端坐在椅子上，双手紧握向前伸展。固定下半身，使骨盆和膝盖不动。呼气时，向后打开一只手臂旋转躯干。视线跟随移动的指尖，感受胸部和脊柱的舒爽打开。';

  @override
  String get desc_thoracicmoseatarmopen_ex =>
      '端坐在椅子上，双臂在肩高向前伸展。固定下半身防止骨盆旋转，呼气并将躯干向一侧旋转。视线跟随向后移动的手的指尖，充分打开胸部和上背部 (胸椎)，旨在保持手臂成一直线。';

  @override
  String get desc_thoracicmoseated_ex =>
      '端坐在椅子上，双手在脑后交叉。固定下半身，使髋部和膝盖不动。呼气时，向一侧旋转上半身。视线跟随转动，轻柔旋转胸椎 (上背部)，同时保持脊柱向上延展的感觉。';

  @override
  String get desc_thoracicrotarmopenquadruped_ex =>
      '四点支撑，手在肩下，膝在臀下。向侧面伸展一只手臂，旋转躯干将其抬向天花板。视线跟随指尖。用支撑臂推地以充分打开胸部和胸椎，确保臀部保持稳定。';

  @override
  String get desc_thoracicrotationfoamroller_ex =>
      '侧卧，上方膝盖弯曲 90 度放在泡沫轴上以锁定髋部。舒适伸展下方腿。开始时手臂向前伸，然后呼气，将上方手臂和躯干向反方向旋转。关键是将膝盖紧压泡沫轴防止抬起，视线跟随手部，感受胸椎的深度打开。';

  @override
  String get desc_hiphingeballpushup_ex =>
      '端坐在健身球上，双脚与肩同宽平放地面。收紧核心保持脊柱中立。髋部铰链 (腿部折痕处) 使躯干前倾，确保背部不圆。脚踩地将自己推回起始位置，专注于从髋部而非下背部移动。';

  @override
  String get desc_hiphingefoamroller_ex =>
      '双脚与肩同宽站立，将泡沫轴抵在大腿前侧。保持脊柱伸直，髋部铰链 (腿部折痕) 并向后推臀部以降低躯干。泡沫轴保持与腿接触，滑至膝盖。感受腘绳肌的拉伸，然后收紧臀部回到站立姿势。';

  @override
  String get desc_golflungetrunkrotation_ex =>
      '半跪姿弓步开始。前膝侧的手握住哑铃，肘部在肩高弯曲。保持下半身稳定，将哑铃伸向天花板，另一只手放在地板上旋转躯干。像拧毛巾一样扭转上半身，增加胸椎旋转。';

  @override
  String get desc_golfbandtrunkrotation_ex =>
      '半跪姿弓步开始。双手握住阻力带，双臂在胸高向前伸直。固定骨盆和下半身防止摇晃，呼气并旋转躯干拉动带子。专注于围绕脊柱轴线旋转整个上半身，激活胸椎而非仅用手臂拉。';

  @override
  String get desc_golfholdingbandtrunkrotation_ex =>
      '双脚与肩同宽站立，双手握住带子在胸高向前伸展。保持下半身稳定，呼气并旋转躯干将带子拉向一侧。专注于使用核心 (腹部和背部) 的旋转力量而非手臂，视线保持直视前方，感受高尔夫挥杆所需的旋转力量。';

  @override
  String get desc_golfswing_ex =>
      '将带子固定在侧面，像握杆一样握住，采取高尔夫预备站姿，膝盖微曲。保持下半身稳定进行上杆，然后对抗带子阻力驱动下杆和送杆。专注于使用髋部旋转和核心力量而非臂力拉动带子，掌握真实挥杆机制。';

  @override
  String get desc_golfforwardmoveswing_ex =>
      '双手紧握或在胸前握住，微曲膝盖采取预备站姿。一只脚向目标迈出 (重心转移)，同时旋转髋部和躯干形成姿势。利用身体旋转而非手臂产生动作，确保重心完全转移到前脚并保持稳定平衡。';

  @override
  String get desc_golfsidemovetrunkrotation_ex =>
      '大腿套上阻力带，交叉双臂在胸前抱住棍子或球杆。从微蹲姿势开始，一只脚向侧面迈出，同时向该方向旋转躯干。收紧臀肌保持带子张力，防止膝盖内扣。专注于在旋转上半身时保持下半身稳定。';

  @override
  String get desc_golfstatictrunkrotation_ex =>
      '大腿套上阻力带，双脚与肩同宽呈高尔夫预备姿势站立。双臂交叉胸前。固定下半身，呼气并左右旋转上半身。收紧臀肌保持带子张力并防止膝盖移动，完全专注于胸椎的旋转。';

  @override
  String get desc_golftrunkrotationstabilization_ex =>
      '仰卧，头部和上肩靠在健身球上，抬起臀部进入桥式。双手紧握，手臂直指天花板。收紧核心和臀肌稳定骨盆，然后呼气缓慢左右旋转手臂和上半身。专注于在不稳定的球上保持平衡，同时激活胸椎。';

  @override
  String get desc_golftrunkstabilization_ex =>
      '仰卧，头部和上背部靠在健身球上，抬起臀部进入桥式。手臂直指天花板，交替向上伸手仿佛戳刺，产生胸椎旋转。收紧腹部和臀肌保持骨盆稳定，防止摇晃或下垂，增强在不稳定球上的核心稳定性。';

  @override
  String get desc_golffoamrollertrunkrotation_ex =>
      '半跪姿弓步开始。双手握住泡沫轴两端，手臂在胸高向前伸展。固定下半身，呼气并将躯干向前腿一侧旋转。确保泡沫轴保持水平不倾斜，专注于旋转胸椎而非仅移动手臂。';

  @override
  String get desc_lungejack_ex =>
      '站直准备。跳入弓步姿势，同时放下双手在前大腿下击掌。跳回站立姿势并举起双臂在头顶击掌。换腿并在另一侧重复动作。为保护膝关节，确保膝盖不内扣，收紧核心防止上半身前倾。';

  @override
  String get desc_mountainclimber_ex =>
      '高平板支撑姿势开始，双手与肩同宽。保持从头到脚跟的直线，将一膝驱动向胸部。快速换腿，驱动对侧膝盖向前，像登山一样有节奏地重复此动作。保持核心收紧，确保臀部不抬得过高。';

  @override
  String get desc_torsotwist_ex =>
      '双脚与肩同宽站立。双手在胸前紧握，抬起肘部用手臂形成一个圆。保持下半身稳定防止过度髋部旋转，轻轻左右扭转躯干。视线跟随双手，感受脊柱和下背部张力的释放。';

  @override
  String get desc_bicyclecrunch_ex =>
      '平躺，双手轻扶头部。抬起肩膀离地，旋转躯干将右肘带向左膝，同时伸直右腿。以骑车动作换边。专注于从核心旋转而非拉扯颈部，以有效激活腹肌和腹斜肌。';

  @override
  String get desc_skaterhops_ex =>
      '双脚与肩同宽站立。一只脚向侧面蹬地跳向另一侧并着地。对侧腿交叉在身后保持平衡，躯干微前倾，像速滑运动员一样有节奏地左右移动。收紧臀肌和核心保持稳定，防止着地时膝盖晃动。';

  @override
  String get desc_stancejack_ex =>
      '双脚并拢站立。双脚跳开宽于肩宽，降低臀部进入深蹲，单手触地。双脚跳回并拢返回起始位置。重复动作，每次交替触地的手。保持挺胸和核心收紧，防止背部圆起，确保膝盖不内扣。';

  @override
  String get desc_slowburpee_ex =>
      '站直准备。前屈双手撑地，然后双脚依次后撤，形成从头到脚的直线 (俯卧撑姿势)。双脚依次前迈返回蹲姿，然后高举双臂站直。动作缓慢精准，不使用惯性。';

  @override
  String get desc_sidelegraise_ex =>
      '直立站立，双手轻放脑后保持平衡。支撑膝微曲。呼气并将对侧腿向侧面抬起。收紧核心保持躯干直立，防止过度倾斜。抬起时专注于侧臀 (臀中肌) 的收缩，然后控制地缓慢放下腿。';

  @override
  String get desc_jumpingjack_ex =>
      '双脚并拢站立，手臂在体侧。双脚跳开宽于肩宽，同时举起双臂过头顶。双脚跳回并拢，放下双臂返回起始位置。前脚掌轻柔着地，膝盖微曲吸收冲击，有节奏地重复动作。';

  @override
  String get desc_walkinginplace_ex =>
      '挺胸站立，视线向前。原地踏步，交替抬膝仿佛行走。手肘弯曲 90 度，手臂随腿部节奏自然摆动。收紧核心保持背部挺直，双脚轻柔着地，充满活力地重复动作。';

  @override
  String get desc_jumpinplace_ex =>
      '挺胸站立，直视前方。手肘自然弯曲，原地轻跳，保持脚跟微抬。像做隐形跳绳一样有节奏地弹跳，利用脚踝和膝盖的弹力轻柔着地。';

  @override
  String get desc_jumpfrontarm_ex =>
      '站立姿势开始，手臂在体侧。双脚跳开，同时将双臂直直举向前方 (而非侧面)。双脚跳回并拢，放下双臂返回起始位置。保持稳定节奏，专注于手臂的前向运动并保持核心收紧。';

  @override
  String get desc_fastfeet_ex =>
      '运动站姿开始，双脚与肩同宽，膝盖微曲。躯干微前倾，双手举在胸前。保持前脚掌着地，尽可能快且轻地点击地板。敏捷移动，仿佛地板发烫，以快速提升心率。';

  @override
  String get desc_flyjack_ex =>
      '直立准备。双脚跳开，同时双臂向两侧打开，充分扩张胸部。双脚跳回并拢，同时双臂向前在胸前交叉。有节奏地重复动作，专注于胸肌 (胸大肌) 的收缩和扩张。';

  @override
  String get desc_plankleglift_ex =>
      '高平板支撑姿势开始，双手与肩同宽，保持从头到脚跟的直线。收紧臀肌将一条腿直直抬向天花板。保持核心紧绷防止下背部拱起或髋部倾斜。缓慢放下腿，换边重复。';

  @override
  String get desc_highkneejack_ex =>
      '高举双臂站立。将一膝高抬向胸部，同时放下双臂在大腿下方击掌。双臂上举返回起始位置，然后换腿重复动作。保持稳定节奏，专注于使用核心力量拉起膝盖。';

  @override
  String get desc_restcardiorunning_ex =>
      '这是“主动休息”动作，在练习间隙保持轻微活动而非完全停止。原地慢跑以防心率下降过快，深呼吸为下一个练习做准备。放松全身，跟随节奏舒适移动。';

  @override
  String get desc_crossovertoetouch_ex =>
      '双脚宽于肩宽站立，手臂向两侧伸展。髋部铰链并旋转躯干，用手触碰对侧脚趾。返回起始位置，换边重复。保持双腿伸直以最大化腘绳肌和下背部的伸展。';

  @override
  String get desc_trunkkick_ex =>
      '双脚与肩同宽站立，双臂在肩高向前伸展。呼气并用力将一膝高踢向胸部。强力收紧核心保持躯干直立，防止后仰。放下腿，换边重复。像行进一样有节奏地移动，专注于使用腹部力量抬腿。';

  @override
  String get desc_trunkflex_ex =>
      '双脚与肩同宽站立，双手轻放脑后。保持脊柱挺直，呼气并缓慢向侧面倾斜躯干弯曲腰部。保持下半身稳定，髋部不向反方向摇晃，收紧核心返回起始位置。换边重复。';

  @override
  String get cat_core => '核心稳定性';

  @override
  String get cat_chin_tuck => '收下巴';

  @override
  String get cat_neck => '颈部运动';

  @override
  String get cat_chest_stretch => '胸部拉伸';

  @override
  String get cat_thoracic_mobility => '胸椎灵活性';

  @override
  String get cat_shoulder_stability => '肩部稳定性';

  @override
  String get cat_band_pull => '弹力带拉伸';

  @override
  String get cat_lumbar_flexion => '腰椎屈曲';

  @override
  String get cat_lumbar_extension => '腰椎伸展';

  @override
  String get cat_lower_body_stretch => '下肢拉伸';

  @override
  String get cat_hip_flexion => '髋关节屈曲';

  @override
  String get cat_hip_adduction => '髋关节内收';

  @override
  String get cat_quadriceps => '股四头肌';

  @override
  String get cat_iliopsoas => '髂腰肌';

  @override
  String get cat_gluteus_maximus => '臀大肌';

  @override
  String get cat_gluteus_medius => '臀中肌';

  @override
  String get cat_ankle_foot => '脚踝/足部';

  @override
  String get cat_flat_foot => '扁平足';

  @override
  String get cat_quadruped => '四点支撑';

  @override
  String get cat_bridge => '臀桥';

  @override
  String get cat_clamshell => '蚌式开合';

  @override
  String get cat_plank => '平板支撑';

  @override
  String get cat_lunge => '弓步';

  @override
  String get cat_squat => '深蹲';

  @override
  String get cat_deadlift => '硬拉';

  @override
  String get cat_hip_hinge => '髋部铰链';

  @override
  String get cat_monster_walk => '怪物行走';

  @override
  String get cat_kettlebell => '壶铃';

  @override
  String get cat_wall_exercise => '靠墙运动';

  @override
  String get cat_diet_short_term => '短期饮食';

  @override
  String get ex_hip_hinge_foamroller => '髋部铰链 (泡沫轴)';

  @override
  String get ex_hip_hinge_ball_pushup => '髋部铰链 (球上推举)';

  @override
  String get ex_kettlebell_swing => '壶铃摆荡';

  @override
  String get ex_deadlift_single_leg => '单腿硬拉';

  @override
  String get ex_deadlift_wall_single_leg => '单腿硬拉 (靠墙)';

  @override
  String get ex_deadlift_single_leg_fixed => '单腿硬拉 (固定)';

  @override
  String get ex_thoracic_rot_quadruped => '胸椎旋转 (四点支撑)';

  @override
  String get ex_thoracic_rot_arm_open_quad => '胸椎旋转手臂打开 (四点支撑)';

  @override
  String get ex_thoracic_rot_foamroller => '胸椎旋转 (泡沫轴)';

  @override
  String get ex_thoracic_rot_seated => '胸椎旋转 (坐姿)';

  @override
  String get ex_thoracic_rot_seat_open => '胸椎旋转 (坐姿打开)';

  @override
  String get ex_thoracic_rot_seat_arm_open => '胸椎旋转 (坐姿手臂打开)';

  @override
  String get ex_foam_thoracic_ext => '胸椎伸展 (泡沫轴)';

  @override
  String get ex_thoracic_mobility_flex => '胸椎灵活性 (屈曲)';

  @override
  String get ex_thoracic_mobility_elbow_flex_ext => '胸椎灵活性 (肘屈/伸)';

  @override
  String get ex_thoracic_mobility_arm_ext_ext => '胸椎灵活性 (臂伸/伸)';

  @override
  String get ex_band_pull_trunk_ext => '弹力带拉伸 (躯干伸展)';

  @override
  String get ex_cat_camel => '猫骆驼式';

  @override
  String get ex_supine_lumbar_knee_pull => '腰椎屈曲 (抱膝)';

  @override
  String get ex_pelvic_posterior_tilt => '骨盆后倾';

  @override
  String get ex_trunk_flex => '躯干侧屈';

  @override
  String get ex_crossover_toe_touch => '交叉触趾';

  @override
  String get ex_foot_muscle_massage => '足部肌肉按摩';

  @override
  String get ex_short_foot => '缩足运动';

  @override
  String get ex_one_leg_short_foot => '单腿缩足';

  @override
  String get ex_ankle_inversion_seated_band => '脚踝内翻 (坐姿弹力带)';

  @override
  String get ex_towel_grab => '抓毛巾';

  @override
  String get ex_band_grab => '抓弹力带';

  @override
  String get ex_foot_rock_paper_scissors => '足部石头剪刀布';

  @override
  String get ex_band_foot_rock_paper_scissors => '弹力带足部石头剪刀布';

  @override
  String get ex_clamshell => '蚌式开合';

  @override
  String get ex_clamshell_band => '蚌式开合 (弹力带)';

  @override
  String get ex_gmed_knee_flex_leg_up => '屈膝抬腿';

  @override
  String get ex_gmed_band_flex_leg_up => '弹力带屈膝抬腿';

  @override
  String get ex_kettlebell_squat => '壶铃深蹲';

  @override
  String get ex_iliopsoas_standing_band_pull => '髂腰肌站立拉带';

  @override
  String get ex_iliopsoas_kettlebell_lift => '髂腰肌壶铃提拉';

  @override
  String get ex_iliopsoas_supine_leg_raise => '髂腰肌仰卧抬腿';

  @override
  String get ex_iliopsoas_seated_band_pull => '髂腰肌坐姿拉带';

  @override
  String get ex_iliopsoas_seated_abd_band_pull => '髂腰肌坐姿外展拉带';

  @override
  String get ex_foam_hip_flex_knee_flex => '泡沫轴屈髋 (屈膝)';

  @override
  String get ex_foam_hip_flex_knee_ext => '泡沫轴屈髋 (伸膝)';

  @override
  String get ex_squat => '深蹲';

  @override
  String get ex_wide_squat => '宽距深蹲';

  @override
  String get ex_mini_squat => '迷你深蹲';

  @override
  String get ex_sumo_squat => '相扑深蹲';

  @override
  String get ex_dumbbell_squat => '哑铃深蹲';

  @override
  String get ex_ball_squat => '健身球深蹲';

  @override
  String get ex_squat_one_leg_fixed_quad => '单腿深蹲 (股四头肌重点)';

  @override
  String get ex_squat_one_leg_fixed_glute => '单腿深蹲 (臀肌重点)';

  @override
  String get ex_lumbar_ext_sphinx => '腰椎伸展 (斯芬克斯)';

  @override
  String get ex_lumbar_ext_elbow_ext => '腰椎伸展 (伸肘)';

  @override
  String get ex_lumbar_ext_hand_walk => '腰椎伸展 (手爬)';

  @override
  String get ex_lumbar_ext_chin => '腰椎伸展 (下巴)';

  @override
  String get ex_superman => '超人式';

  @override
  String get ex_superman_one_leg => '超人式 (单腿)';

  @override
  String get ex_bird_dog => '鸟狗式';

  @override
  String get ex_pelvic_anterior_tilt => '骨盆前倾';

  @override
  String get ex_plank => '平板支撑';

  @override
  String get ex_plank_half => '半平板支撑';

  @override
  String get ex_plank_half_knee_bent => '半平板支撑 (屈膝)';

  @override
  String get ex_side_plank => '侧平板支撑';

  @override
  String get ex_side_plank_knee_bent_half => '侧平板支撑 (屈膝半程)';

  @override
  String get ex_side_plank_knee_ext_half => '侧平板支撑 (伸膝半程)';

  @override
  String get ex_side_plank_knee_ext_arm_ext => '侧平板支撑 (伸膝伸臂)';

  @override
  String get ex_bridge => '臀桥';

  @override
  String get ex_bridge_one_leg => '单腿臀桥';

  @override
  String get ex_bridge_band => '臀桥 (弹力带)';

  @override
  String get ex_bridge_ball => '臀桥 (球)';

  @override
  String get ex_hip_adductor_bridge_ball => '髋内收臀桥 (球)';

  @override
  String get ex_gmed_bridge => '臀中肌臀桥';

  @override
  String get ex_bridge_knee_ext => '臀桥伸膝';

  @override
  String get ex_bridge_knee_ext_hold => '臀桥伸膝保持';

  @override
  String get ex_bridge_knee_ext_circle => '臀桥伸膝画圈';

  @override
  String get ex_wall_slide => '靠墙滑动';

  @override
  String get ex_wall_arm_elev => '靠墙抬臂';

  @override
  String get ex_wall_arm_elev_chin_in => '靠墙抬臂 (收下巴)';

  @override
  String get ex_wall_arm_elev_head_rot => '靠墙抬臂 (头旋转)';

  @override
  String get ex_wall_head_rot => '靠墙头旋转';

  @override
  String get ex_gmed_wall => '臀中肌靠墙';

  @override
  String get ex_calf_stretch_wall => '小腿拉伸 (靠墙)';

  @override
  String get ex_achilles_stretch_wall => '跟腱拉伸 (靠墙)';

  @override
  String get ex_chest_stretch_wall => '胸部拉伸 (靠墙)';

  @override
  String get ex_band_pull_apart => '弹力带拉开';

  @override
  String get ex_band_pull_standing_row_1 => '弹力带站姿划船 1';

  @override
  String get ex_band_pull_standing_row_2 => '弹力带站姿划船 2';

  @override
  String get ex_band_face_pull => '面拉';

  @override
  String get ex_band_pull_trunk_rot => '弹力带拉伸躯干旋转';

  @override
  String get ex_band_pull_quadruped => '弹力带拉伸四点支撑';

  @override
  String get ex_ankle_eversion_seated_band => '脚踝外翻 (坐姿弹力带)';

  @override
  String get ex_ankle_mobility_writing => '脚踝灵活性 (写字)';

  @override
  String get ex_ankle_mobility_band_lunge => '脚踝灵活性 (弹力带弓步)';

  @override
  String get ex_ankle_mobility_standing_dorsi_band => '站姿背屈 (弹力带)';

  @override
  String get ex_ankle_mobility_plantar_band => '跖屈 (弹力带)';

  @override
  String get ex_in_calf_raise => '内八字提踵';

  @override
  String get ex_e_calf_raise_ev => '外八字提踵';

  @override
  String get ex_calf_stretch_knee_flex => '小腿拉伸 (屈膝)';

  @override
  String get ex_calf_raise => '提踵';

  @override
  String get ex_heel_raise_ball => '提踵 (夹球)';

  @override
  String get ex_knee_flex_calf_raise => '屈膝提踵';

  @override
  String get ex_monster_walk_side => '怪物行走 (侧向)';

  @override
  String get ex_monster_walk_forward => '怪物行走 (向前)';

  @override
  String get ex_monster_walk_stationary_forward => '怪物行走 (原地)';

  @override
  String get ex_neck_iso_lateral => '颈部等长 (侧向)';

  @override
  String get ex_neck_iso_extension => '颈部等长 (伸展)';

  @override
  String get ex_neck_iso_rotation => '颈部等长 (旋转)';

  @override
  String get ex_neck_ext_range => '颈部伸展范围';

  @override
  String get ex_neck_rot_range => '颈部旋转范围';

  @override
  String get ex_suboccipital_rel_finger => '枕下肌释放 (手指)';

  @override
  String get ex_suboccipital_rel_foamroller => '枕下肌释放 (泡沫轴)';

  @override
  String get ex_scm_stretch => '胸锁乳突肌拉伸';

  @override
  String get ex_levator_scap_stretch => '肩胛提肌拉伸';

  @override
  String get ex_upper_trap_stretch_front => '上斜方肌拉伸 (前)';

  @override
  String get ex_upper_trap_stretch_side => '上斜方肌拉伸 (侧)';

  @override
  String get ex_mid_scalene_stretch => '中斜角肌拉伸';

  @override
  String get ex_post_scalene_stretch => '后斜角肌拉伸';

  @override
  String get ex_ant_scalene_stretch => '前斜角肌拉伸';

  @override
  String get ex_neck_stretch_arm_open => '颈部拉伸 (手臂打开)';

  @override
  String get ex_neck_traction_occiput => '颈部牵引 (枕骨)';

  @override
  String get ex_neck_traction_chin => '颈部牵引 (下巴)';

  @override
  String get ex_mini_lunge => '迷你弓步';

  @override
  String get ex_forward_lunge => '向前弓步';

  @override
  String get ex_reverse_lunge => '向后弓步';

  @override
  String get ex_side_lunge => '侧弓步';

  @override
  String get ex_oblique_lunge => '斜弓步';

  @override
  String get ex_lunge_twist_forward => '弓步扭转 (向前)';

  @override
  String get ex_lunge_twist_backward => '弓步扭转 (向后)';

  @override
  String get ex_chest_stretch_lunge => '胸部拉伸 (弓步)';

  @override
  String get ex_glute_max_frog_lift => '臀大肌蛙式抬升';

  @override
  String get ex_prone_leg_raise => '俯卧抬腿';

  @override
  String get ex_glute_max_df_knee_flex_lift => '臀大肌抬升 (背屈/屈膝)';

  @override
  String get ex_glute_max_df_knee_ext_lift => '臀大肌抬升 (背屈/伸膝)';

  @override
  String get ex_glute_max_pf_knee_flex_lift => '臀大肌抬升 (跖屈/屈膝)';

  @override
  String get ex_glute_max_pf_knee_ext_lift => '臀大肌抬升 (跖屈/伸膝)';

  @override
  String get ex_glute_max_stand_lift => '臀大肌站姿抬升';

  @override
  String get ex_quad_forward => '四点支撑前进';

  @override
  String get ex_quad_backward => '四点支撑后退';

  @override
  String get ex_scap_mo_quad_backward => '肩胛灵活性后退';

  @override
  String get ex_quadruped_chin => '四点支撑收下巴';

  @override
  String get ex_quadruped_head_rot => '四点支撑头部旋转';

  @override
  String get ex_lat_stretch_quad => '背阔肌拉伸 (四点支撑)';

  @override
  String get ex_rhomboid_stretch_quad => '菱形肌拉伸 (四点支撑)';

  @override
  String get ex_cervical_retraction => '颈椎回缩';

  @override
  String get ex_supine_chin => '仰卧收下巴';

  @override
  String get ex_chin_tuck_seated => '坐姿收下巴';

  @override
  String get ex_chin_side_lying => '侧卧收下巴';

  @override
  String get ex_chin_tuck_plank => '平板支撑收下巴';

  @override
  String get ex_supine_chin_elev => '仰卧下巴抬升';

  @override
  String get ex_supine_head_elev_chin => '仰卧抬头收下巴';

  @override
  String get ex_deadbug_core => '死虫式核心重点';

  @override
  String get ex_ball_deadbug => '健身球死虫式';

  @override
  String get ex_deadbug => '死虫式';

  @override
  String get ex_bicycle_crunch => '自行车卷腹';

  @override
  String get ex_adductor_frog_stretch => '内收肌蛙式拉伸';

  @override
  String get ex_adductor_backward_stretch => '内收肌后向拉伸';

  @override
  String get ex_hip_adductor_side_plank_1 => '内收肌侧平板 1';

  @override
  String get ex_hip_adductor_side_plank_2 => '内收肌侧平板 2';

  @override
  String get ex_hip_adductor_side_leg_raise => '内收肌侧抬腿';

  @override
  String get ex_foam_hip_adduct_frog => '泡沫轴内收蛙式';

  @override
  String get ex_hip_flexor_stretch => '髋屈肌拉伸';

  @override
  String get ex_foam_hip_flex_stretch => '泡沫轴髋屈肌拉伸';

  @override
  String get ex_foam_hip_rf_stretch => '泡沫轴股直肌拉伸';

  @override
  String get ex_chest_stretch_arm_lunge => '胸部拉伸手臂弓步';

  @override
  String get ex_piriformis_stretch => '梨状肌拉伸';

  @override
  String get ex_foam_hip_relax => '泡沫轴髋部放松';

  @override
  String get ex_hamstring_stretch_figure4 => '腘绳肌拉伸 (4字形)';

  @override
  String get ex_hamstring_stretch_towel => '腘绳肌拉伸 (毛巾)';

  @override
  String get ex_tfl_stretch => '阔筋膜张肌拉伸';

  @override
  String get ex_tfl_roll_release => '阔筋膜张肌滚压放松';

  @override
  String get ex_calf_stretch_towel => '小腿拉伸 (毛巾)';

  @override
  String get ex_calf_stretch_stairs => '小腿拉伸 (楼梯)';

  @override
  String get ex_towel_knee_ext_hold => '毛巾伸膝保持';

  @override
  String get ex_foam_knee_ext_hold => '泡沫轴伸膝保持';

  @override
  String get ex_sit_knee_up_down => '坐姿膝盖上下';

  @override
  String get ex_sit_knee_ext => '坐姿伸膝';

  @override
  String get ex_sit_knee_ext_band => '坐姿伸膝 (弹力带)';

  @override
  String get ex_side_leg_raise => '侧抬腿';

  @override
  String get ex_gmed_knee_ext_leg_up => '伸膝抬腿';

  @override
  String get ex_gmed_band_ext_leg_up => '弹力带伸膝抬腿';

  @override
  String get ex_gmed_band_stand => '站姿臀中肌 (弹力带)';

  @override
  String get ex_rotator_ext_rot => '肩袖外旋';

  @override
  String get ex_rotator_int_rot => '肩袖内旋';

  @override
  String get ex_rotator_90abd_ext_rot => '肩袖90度外展外旋';

  @override
  String get ex_rotator_90abd_int_rot => '肩袖90度外展内旋';

  @override
  String get ex_rotator_serratus_infra => '肩袖前锯肌/冈下肌';

  @override
  String get ex_scap_stabil_90t => '肩胛稳定 90T';

  @override
  String get ex_scap_stabil_90w => '肩胛稳定 90W';

  @override
  String get ex_scap_stabil_ut_inhibit => '肩胛稳定上斜方肌抑制';

  @override
  String get ex_scap_stabil_ut_active => '肩胛稳定上斜方肌激活';

  @override
  String get ex_scap_retraction => '肩胛回缩';

  @override
  String get ex_serratus_push_plus_elbow => '前锯肌推加 (肘)';

  @override
  String get ex_serratus_push_plus => '前锯肌推加';

  @override
  String get ex_serratus_supine_push_plus_band => '仰卧推加 (弹力带)';

  @override
  String get ex_serratus_supine_push_plus => '仰卧推加';

  @override
  String get ex_serratus_stand_push_plus_band => '站姿推加 (弹力带)';

  @override
  String get ex_prone_ii => '俯卧 II';

  @override
  String get ex_prone_t => '俯卧 T';

  @override
  String get ex_prone_w => '俯卧 W';

  @override
  String get ex_prone_y => '俯卧 Y';

  @override
  String get ex_shoulder_mo_flex => '肩部灵活性屈曲';

  @override
  String get ex_shoulder_mo_abd => '肩部灵活性外展';

  @override
  String get ex_shoulder_mo_ir => '肩部灵活性内旋';

  @override
  String get ex_shoulder_mo_ext => '肩部灵活性伸展';

  @override
  String get ex_walking_in_place => '原地踏步';

  @override
  String get ex_jump_in_place => '原地跳跃';

  @override
  String get ex_jump_front_arm => '前臂跳跃';

  @override
  String get ex_slow_burpee => '慢速波比跳';

  @override
  String get ex_fly_jack => '飞鸟跳';

  @override
  String get ex_mountain_climber => '登山者';

  @override
  String get ex_high_knee_jack => '高抬腿开合跳';

  @override
  String get ex_fast_feet => '快速踏步';

  @override
  String get ex_jumping_jack => '开合跳';

  @override
  String get ex_plank_leg_lift => '平板支撑抬腿';

  @override
  String get ex_plank_full => '全平板支撑';

  @override
  String get ex_lunge_jack => '弓步开合跳';

  @override
  String get ex_skater_hops => '滑冰跳';

  @override
  String get ex_trunk_kick => '躯干踢腿';

  @override
  String get ex_stance_jack => '站姿开合跳';

  @override
  String get ex_torso_twist => '躯干扭转';

  @override
  String get ex_torso_stretch => '躯干拉伸';

  @override
  String get ex_hip_stretch => '髋部拉伸';

  @override
  String get ex_hamstring_stretch => '腘绳肌拉伸';

  @override
  String get ex_neck_stretch => '颈部拉伸';

  @override
  String get ex_golf_lunge_trunk_rot => '高尔夫弓步躯干旋转';

  @override
  String get ex_golf_band_trunk_rot => '高尔夫弹力带躯干旋转';

  @override
  String get ex_golf_holding_band_trunk_rot => '高尔夫握带躯干旋转';

  @override
  String get ex_golf_swing => '高尔夫挥杆';

  @override
  String get ex_golf_fwd_move_trunk_rot => '高尔夫前移躯干旋转';

  @override
  String get ex_golf_fwd_move_swing => '高尔夫前移挥杆';

  @override
  String get ex_golf_side_move_trunk_rot => '高尔夫侧移躯干旋转';

  @override
  String get ex_golf_static_trunk_rot => '高尔夫静态躯干旋转';

  @override
  String get ex_golf_trunk_rot_stabil => '高尔夫躯干旋转稳定';

  @override
  String get ex_golf_trunk_stabil => '高尔夫躯干稳定';

  @override
  String get ex_golf_foam_trunk_rot => '高尔夫泡沫轴躯干旋转';

  @override
  String get ex_supine_head_rot => '仰卧头部旋转';

  @override
  String get ex_supine_ele_chin_rot => '仰卧抬高下巴旋转';

  @override
  String get ex_vmo_strengthen => '股内侧肌强化';

  @override
  String get ex_ankle_mobility_seated_dorsi_band => '坐姿背屈 (弹力带)';

  @override
  String get ex_foam_hip_circle => '髋部画圈 (泡沫轴)';

  @override
  String get ex_foam_hip_one_circle => '单腿髋部画圈 (泡沫轴)';

  @override
  String get ex_heel_goblet_squat => '垫高脚跟高脚杯深蹲';

  @override
  String get ex_calf_stretch_band_pull => '小腿拉伸 (弹力带拉)';

  @override
  String get ex_band_foot_rock_paper_scissors_alt => '弹力带足部石头剪刀布 (交替)';

  @override
  String get ex_hamstring_stand_knee_flex => '腘绳肌站姿屈膝';

  @override
  String get ex_hamstring_prone_knee_flex => '腘绳肌俯卧屈膝';

  @override
  String get ex_rest_cardio_running => '休息有氧 (跑步)';

  @override
  String get ex_jump_soft_landing => '跳跃软着陆';

  @override
  String get ex_ces => '颈椎变直推荐运动';

  @override
  String get ex_cfs => '头前伸推荐运动';

  @override
  String get ex_tes => '平背推荐运动';

  @override
  String get ex_tfs => '驼背推荐运动';

  @override
  String get ex_les => '腰椎塌腰推荐运动';

  @override
  String get ex_lfs => '腰椎圆背推荐运动';

  @override
  String get ex_pat => '骨盆前倾推荐运动';

  @override
  String get ex_ppt => '骨盆后倾推荐运动';

  @override
  String get ex_hadds => '髋内收推荐运动';

  @override
  String get ex_habds => '髋外展推荐运动';

  @override
  String get ex_kval => 'X型腿推荐运动';

  @override
  String get ex_kvar => 'O型腿推荐运动';

  @override
  String get ex_ps => '扁平足推荐运动';

  @override
  String get ex_ss => '高足弓推荐运动';

  @override
  String get dateLabel => '日期';

  @override
  String get value => '数值';

  @override
  String get diagnosisName => '分析名称';

  @override
  String get pdfGenerating => '正在生成 PDF 报告...';

  @override
  String get viewCustomExercise => '查看推荐运动';

  @override
  String get m_biceps_femoris_short => '股二头肌 (短头)';

  @override
  String get m_tfl => '阔筋膜张肌 (TFL)';

  @override
  String get m_lat_gastrocnemius => '腓肠肌外侧头';

  @override
  String get m_soleus => '比目鱼肌';

  @override
  String get m_gluteus_med_max => '臀中肌/臀大肌';

  @override
  String get m_medial_hamstring => '内侧腘绳肌';

  @override
  String get m_gracilis => '股薄肌';

  @override
  String get m_sartorius => '缝匠肌';

  @override
  String get m_popliteus => '腘肌';

  @override
  String get m_biceps_femoris => '股二头肌';

  @override
  String get m_peroneal => '腓骨肌群';

  @override
  String get m_gluteus_medius => '臀中肌';

  @override
  String get m_tibialis_ant_post => '胫骨前/后肌';

  @override
  String get m_adductor => '内收肌群';

  @override
  String get m_vastus_lateralis => '股外侧肌';

  @override
  String get m_gluteus_maximus => '臀大肌';

  @override
  String get m_vmo => '股内侧肌 (VMO)';

  @override
  String get m_gluteus_minimus => '臀小肌';

  @override
  String get m_piriformis => '梨状肌';

  @override
  String get m_rectus_abdominis => '腹直肌';

  @override
  String get m_ext_oblique => '腹外斜肌';

  @override
  String get m_hip_flexor => '髋屈肌群';

  @override
  String get m_gastrocnemius => '腓肠肌';

  @override
  String get m_core_stabilizers => '深层核心稳定肌';

  @override
  String get m_erector_spinae => '竖脊肌';

  @override
  String get m_hamstrings => '腘绳肌';

  @override
  String get m_latissimus_dorsi => '背阔肌';

  @override
  String get m_teres_major => '大圆肌';

  @override
  String get m_pectoralis => '胸大肌/胸小肌';

  @override
  String get m_mid_low_trapezius => '中/下斜方肌';

  @override
  String get m_rhomboids => '菱形肌';

  @override
  String get m_rotator_cuff => '肩袖肌群';

  @override
  String get m_ant_tibialis => '胫骨前肌';

  @override
  String get ex_golf_xfactor => 'X系数改善运动';

  @override
  String get ex_golf_thoracic => '胸椎灵活性 (转肩) 运动';

  @override
  String get ex_golf_pelvic => '骨盆旋转运动';

  @override
  String get ex_golf_sway => '侧移/滑动矫正';

  @override
  String get ex_golf_spine => '脊柱角度保持运动';

  @override
  String get ex_golf_head => '头部/颈椎稳定运动';

  @override
  String get ex_golf_lower => '下半身/膝盖稳定运动';

  @override
  String get golfExcellentSwing => '极佳的挥杆！';

  @override
  String get golfPhaseFollowThroughShort => '送杆';

  @override
  String get golfPhaseTakeawayShort => '起杆';

  @override
  String get golfPhaseBackswingShort => '上杆';

  @override
  String get golfPhaseDownswingShort => '下杆';

  @override
  String get premiumRequired => '需要高级会员';

  @override
  String get premiumContentDesc => '使用此功能需要订阅。';

  @override
  String get subscribeNow => '订阅解锁全部';

  @override
  String get restorePurchase => '恢复购买';

  @override
  String get subscriptionActive => '您是高级会员。';

  @override
  String get lockedFeature => '已锁定';

  @override
  String get diyExerciseCreationTitle => '创建自定义运动';

  @override
  String get exerciseTitleLabel => '运动标题';

  @override
  String get exerciseTitleHint => '输入运动标题';

  @override
  String get exerciseDescriptionLabel => '描述 (语音指南)';

  @override
  String get exerciseDescriptionHint => '输入运动期间朗读的文本。\n例如：保持背部挺直并缓慢下降。';

  @override
  String get editExerciseTitle => '编辑运动';

  @override
  String get youtubeLinkLabel => 'YouTube 链接 (可选)';

  @override
  String get loadButton => '加载';

  @override
  String get sttUnavailable => '语音识别不可用。';

  @override
  String get sttPermissionError => '语音识别不可用或权限被拒绝。';

  @override
  String get voiceInputTooltip => '语音输入';

  @override
  String get invalidYoutubeUrl => '无效的 YouTube 链接。';

  @override
  String get diyInputError => '请输入标题并选择视频。';

  @override
  String get diyDefaultDescription => '自定义运动描述';

  @override
  String get selectVideoPrompt => '点击屏幕选择视频';

  @override
  String get checkResult => '查看结果';

  @override
  String get retake => '重拍';

  @override
  String get photocomplete => '完成';

  @override
  String get levelAligned => '水平已对齐';

  @override
  String get levelNotAligned => '水平未对齐';

  @override
  String get heightLabel => '身高';

  @override
  String get editLandmarks => '编辑关键点';

  @override
  String get landmarkEditInstructions => '拖动点/文字进行调整。\n使用方向键移动，按钮缩放。';

  @override
  String get selectAnalysisMode => '选择分析模式';

  @override
  String get analysisModeDesc => '选择点修正或快速分析。';

  @override
  String get quickAnalysis => '快速分析';

  @override
  String get redDotCorrection => '红点修正';

  @override
  String get noPoseDetected => '未检测到姿态。';

  @override
  String get videoCameraAnalysisError => '视频分析错误';

  @override
  String get filterEye => '眼';

  @override
  String get filterNose => '鼻';

  @override
  String get filterMouth => '嘴';

  @override
  String get filterEar => '耳';

  @override
  String get filterFinger => '手指';

  @override
  String get filterUpperBody => '上半身';

  @override
  String get filterLowerBody => '下半身';

  @override
  String get filterLeft => '左';

  @override
  String get filterRight => '右';

  @override
  String get asymmetry => '不对称';

  @override
  String get isHigher => '较高';

  @override
  String get savedToGallery => '已保存到相册';

  @override
  String get descMildCFS => '头部略微前倾，开始给颈部带来压力。需要良好的姿态习惯和拉伸。';

  @override
  String get mild => '轻微';

  @override
  String get levelNotAlignedGallerySkip => '由于未水平对齐，图像未保存到相册。';

  @override
  String get psisDescription => 'PSIS (髂后上棘 - 腰后突起)';

  @override
  String get asisDescription => 'ASIS (髂前上棘 - 腰前突起)';

  @override
  String get addPelvisPoint => '添加骨盆点';

  @override
  String touchLocationMessage(Object point) {
    return '触摸 $point 的位置。';
  }

  @override
  String pointSetMessage(Object point) {
    return '$point 已设置。';
  }

  @override
  String touchScreenMessage(Object point) {
    return '触摸屏幕上的 $point 位置。';
  }

  @override
  String get officialYoutube => 'HPE 官方 YouTube';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get termsConditions => '使用条款';

  @override
  String get instructionPrecaution7 => '7. 注意：在关键点调整期间请勿按下裁剪按钮。位置可能会偏移。';

  @override
  String get actionConfirmStart => '确认并开始';

  @override
  String get actionDoNotShowAgain => '不再显示';

  @override
  String get postureTypeTitle => '全身姿态类型 (侧面)';

  @override
  String get typeSwayBack => '摇摆背姿态 (Sway-Back)';

  @override
  String get typeFlatBack => '平背姿态 (Flat-Back)';

  @override
  String get typeKyphosisLordosis => '圆背-塌腰姿态';

  @override
  String get typeMilitary => '军人姿态 (Military Type)';

  @override
  String get typeNormal => '正常侧面排列';

  @override
  String get descSwayBack => '骨盆相对于脚向前移位，腰椎变平，上背部呈圆形。';

  @override
  String get descFlatBack => '丧失自然的腰椎曲线 (平腰)。冲击吸收能力降低。';

  @override
  String get descKyphosisLordosis => '上背部 (圆背) 和下背部 (塌腰) 的曲线均过度夸张。';

  @override
  String get descMilitary => '胸部抬高，腰椎过度伸展。下背部肌肉高度紧张。';

  @override
  String get upperBack => '上背部';

  @override
  String get waist => '腰部';

  @override
  String get analysisStandards => '分析标准';

  @override
  String get staticAnalysis => '静态姿态';

  @override
  String get squatAnalysis => '过顶深蹲';

  @override
  String get specialAnalysis => '特别分析';

  @override
  String get standardItem => '项目';

  @override
  String get standardCriteria => '标准';

  @override
  String get standardCondition => '状态/结果';

  @override
  String get swayRatio => '摇摆比率 (Sway Ratio)';

  @override
  String get newVersionAvailable => '有新版本可用';

  @override
  String get updateRequiredMessage => '为了确保更好的服务，\n请更新到最新版本。';

  @override
  String get goToStore => '前往 Google Play 商店';

  @override
  String get tkaNormalTitle => '圆背 (胸椎)';

  @override
  String get llaNormalTitle => '塌腰 (腰椎)';

  @override
  String get ptaNormalTitle => '骨盆倾斜';

  @override
  String get kneeAlignmentTitle => '膝盖排列';

  @override
  String get ohsaHipFlexionDepth => '深蹲深度';

  @override
  String get ohsaDepthInsufficient => '深度不足';

  @override
  String get ohsaDorsiflexionLeft => '左侧脚踝背屈';

  @override
  String get ohsaDorsiflexionRight => '右侧脚踝背屈';

  @override
  String get ohsaDorsiflexionNormal => '大于 15°';

  @override
  String get ohsaMobilityLacking => '活动度受限';

  @override
  String get ohsaKneeAlignmentLeft => '左膝排列 (正面)';

  @override
  String get ohsaKneeAlignmentRight => '右膝排列 (正面)';

  @override
  String get ohsaTorsoTibiaDiff => '躯干-胫骨平行差';

  @override
  String get ohsaTorsoExcessiveLean => '过度前倾';

  @override
  String get ohsaWeightShift => '不对称重心转移';

  @override
  String get ohsaWeightShiftLeft => '向左偏移';

  @override
  String get ohsaWeightShiftRight => '向右偏移';

  @override
  String get ohsaShoulderFlexion => '肩部屈曲角度';

  @override
  String get ohsaArmsFallForward => '手臂前落';

  @override
  String get under10Degrees => '小于 10°';

  @override
  String get ohsaDetailedMetrics => '详细指标 (OHSA)';

  @override
  String get statusNotMeasurable => 'N/A';

  @override
  String get desktopServerConnected => '服务器已连接';

  @override
  String get desktopServerDisconnected => '服务器未连接';

  @override
  String get desktopServerOn => '服务器开启';

  @override
  String get desktopServerOff => '服务器关闭';

  @override
  String get desktopServerGuide =>
      '运行: cd server && uvicorn main:app --host 127.0.0.1 --port 8001';

  @override
  String get desktopLoadFileHint => '点击右侧面板的按钮加载文件';

  @override
  String get desktopAnalyzing => '分析中...';

  @override
  String get desktopAngleMeasurements => '角度测量';

  @override
  String get desktopViewType => '视图类型';

  @override
  String get desktopFront => '正面';

  @override
  String get desktopAngle => '角度';

  @override
  String get desktopValue => '值';

  @override
  String get desktopHowToUse => '使用方法';

  @override
  String get desktopHowToUseStep1 => '1. 选择图片文件（右侧面板）';

  @override
  String get desktopHowToUseStep2 => '2. 点击「开始分析」检测姿势';

  @override
  String get desktopHowToUseStep3 => '3. 拖拽关键点修正位置';

  @override
  String get desktopHowToUseStep4 => '4. 角度会实时重新计算';

  @override
  String get ok => 'OK';

  @override
  String get keyframeGenerationFailed => 'Keyframe Generation Warning';

  @override
  String get keyframeGenerationFailedMessage =>
      'Some keyframe images could not be generated properly.';

  @override
  String get licenseLoginButton => '登录';

  @override
  String get licenseSignupButton => '注册';

  @override
  String get licenseName => '姓名';

  @override
  String get licenseEmail => '邮箱';

  @override
  String get licensePassword => '密码';

  @override
  String get licenseConfirmPassword => '确认密码';

  @override
  String get licenseNameRequired => '请输入姓名。';

  @override
  String get licenseEmailRequired => '请输入邮箱。';

  @override
  String get licenseEmailInvalid => '请输入有效的邮箱。';

  @override
  String get licensePasswordRequired => '请输入密码。';

  @override
  String get licensePasswordTooShort => '密码至少需要6个字符。';

  @override
  String get licensePasswordMismatch => '密码不一致。';

  @override
  String get licenseNoAccount => '没有账号？';

  @override
  String get licenseHasAccount => '已有账号？';

  @override
  String get licenseForgotPassword => '忘记密码？';

  @override
  String get licenseResetDescription => '输入注册邮箱，我们将发送密码重置链接。';

  @override
  String get licenseResetButton => '发送重置链接';

  @override
  String get licenseResetSent => '密码重置邮件已发送。';

  @override
  String get licenseInvalidCredentials => '邮箱或密码不正确。';

  @override
  String get licenseEmailExists => '该邮箱已注册。';

  @override
  String get licenseNetworkError => '请检查网络连接。';

  @override
  String get licenseAccountDisabled => '账号已被禁用。请联系管理员。';

  @override
  String get licenseServerError => '服务器错误。请稍后重试。';

  @override
  String get licenseUnknownError => '发生未知错误。';

  @override
  String get licenseTrialActive => '免费试用中';

  @override
  String get licenseActive => '许可证已激活';

  @override
  String get licenseDaysLeft => '天剩余';

  @override
  String get licensePlan => '套餐';

  @override
  String get licenseManage => '管理订阅';

  @override
  String get licenseLogout => '退出登录';

  @override
  String get licenseLogoutConfirm => '确定要退出登录吗？您需要重新登录才能使用应用。';
}
