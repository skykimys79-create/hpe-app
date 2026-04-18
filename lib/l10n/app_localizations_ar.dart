// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'HPE';

  @override
  String get language => 'اللغة';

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
  String get headNeck => 'الرأس والرقبة';

  @override
  String get pelvisLeg => 'الحوض والساقين';

  @override
  String get scoliosis => 'استقامة العمود الفقري';

  @override
  String get movement => 'الحركة';

  @override
  String get advice => 'نصائح';

  @override
  String get webTitle => 'تحليل الوضعية والجسم بالذكاء الاصطناعي';

  @override
  String get webSubtitle =>
      'حلل وضعية الرأس المتقدمة، استقامة العمود الفقري، وأنماط المشي بدقة باستخدام ML Kit واحصل على توصيات تمارين مخصصة.';

  @override
  String get downloadOnAndroid => 'احصل عليه من Google Play';

  @override
  String get downloadOnIOS => 'حمل من App Store';

  @override
  String get featureGait => 'تحليل المشي';

  @override
  String get featureGolf => 'تحليل تأرجح الجولف';

  @override
  String get footerCopyright => '© 2025 AxisCompany. جميع الحقوق محفوظة.';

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
  String get unknown => 'غير معروف';

  @override
  String errorUnsupportedAnalysisType(String type) {
    return 'لا يمكن فتح شاشة النتائج للنوع \'$type\'.';
  }

  @override
  String get saveToDevice => 'حفظ على الجهاز';

  @override
  String pdfSaved(String path) {
    return 'تم حفظ ملف PDF:\n$path';
  }

  @override
  String pdfSaveFailed(String error) {
    return 'فشل حفظ ملف PDF: $error';
  }

  @override
  String get labelName => 'الاسم';

  @override
  String get labelGender => 'الجنس';

  @override
  String get labelAnalysisType => 'نوع التحليل';

  @override
  String get labelDate => 'التاريخ';

  @override
  String get golfAnalysisTitle => 'تحليل الجولف';

  @override
  String get postureAnalysisTitle => 'تحليل الوضعية';

  @override
  String get genderMale => 'ذكر';

  @override
  String get genderFemale => 'أنثى';

  @override
  String get postureAnalysis => 'تحليل الوضعية';

  @override
  String get headAndNeck => 'الرأس والرقبة';

  @override
  String get pelvisAndLegs => 'تحليل الحوض والساقين';

  @override
  String get scoliosisAnalysis => 'تحليل استقامة العمود الفقري';

  @override
  String get overheadSquat => 'قرفصاء رفع اليدين';

  @override
  String get slrTest => 'اختبار رفع الساق باستقامة';

  @override
  String get slsAnalysis => 'تحليل الوقوف على قدم واحدة (SLS)';

  @override
  String get movementAnalysis => 'تحليل الحركة';

  @override
  String get gaitAnalysis => 'تحليل المشي';

  @override
  String get analysisHipleg => 'تحليل الورك والساق';

  @override
  String get analysisPosture => 'تحليل الوضعية';

  @override
  String get analysisHeadNeck => 'تحليل الرأس والرقبة';

  @override
  String get analysisSpine => 'تحليل العمود الفقري والحوض';

  @override
  String get analysisScoliosis => 'تحليل استقامة العمود الفقري';

  @override
  String get analysisOverheadSquat => 'تحليل قرفصاء رفع اليدين';

  @override
  String get analysisMovement => 'تحليل الحركة';

  @override
  String get analysisGait => 'تحليل المشي';

  @override
  String get analysisGolf => 'تحليل الجولف';

  @override
  String get exercise => 'تمرين';

  @override
  String get exerciseAdvice => 'روتين مخصص';

  @override
  String get home => 'الرئيسية';

  @override
  String get restcount => 'عدد مرات الراحة';

  @override
  String get exercisecount => 'عدد مرات التمرين';

  @override
  String get title => 'العنوان';

  @override
  String get report => 'تقرير النتائج';

  @override
  String get counseling => 'استشارة';

  @override
  String get settings => 'الإعدادات';

  @override
  String get update => 'تحديث';

  @override
  String get reportScreenTitle => 'تقرير النتائج';

  @override
  String get counselingScreenTitle => 'إرسال استشارة';

  @override
  String get settingsScreenTitle => 'الإعدادات';

  @override
  String get updateScreenTitle => 'تحديث';

  @override
  String get deviceSettings => 'إعدادات الجهاز';

  @override
  String get measurementManual => 'دليل القياس';

  @override
  String get appInformation => 'تنبيهات ومعلومات التطبيق';

  @override
  String get deleteReport => 'حذف التقرير';

  @override
  String get cancel => 'إلغاء';

  @override
  String get deleteSelectedItems => 'حذف المحدد';

  @override
  String get deleteConfirmation => 'تأكيد الحذف';

  @override
  String deleteConfirmationMessage(int count) {
    return 'هل أنت متأكد أنك تريد حذف $count تقرير/تقارير؟';
  }

  @override
  String get delete => 'حذف';

  @override
  String reportsDeleted(int count) {
    return 'تم حذف $count تقرير/تقارير.';
  }

  @override
  String get noSavedReports => 'لا توجد تقارير محفوظة.';

  @override
  String errorOccurred(String error) {
    return 'حدث خطأ: $error';
  }

  @override
  String pdfOpenError(String message) {
    return 'تعذر فتح عارض النتائج: $message';
  }

  @override
  String get pdfNotFoundError => 'ملف النتائج غير موجود. ربما تم حذفه.';

  @override
  String get enterInquiryTitle => 'أدخل عنوان استفسارك.';

  @override
  String get content => 'المحتوى';

  @override
  String get enterInquiryContent => 'أدخل تفاصيل استفسارك.';

  @override
  String get send => 'إرسال';

  @override
  String get fillAllFields => 'يرجى ملء كل من العنوان والمحتوى.';

  @override
  String get emailAppError =>
      'تعذر فتح تطبيق البريد الإلكتروني. يرجى التحقق مما إذا كان هناك تطبيق بريد إلكتروني مثبتًا على جهازك.';

  @override
  String get latestVersion => 'أنت تستخدم أحدث إصدار';

  @override
  String currentVersion(String version) {
    return 'الإصدار الحالي: $version';
  }

  @override
  String get whatsNew => 'ما الجديد';

  @override
  String get releaseDate => 'v1.0.0 (23/01/2026)';

  @override
  String get releaseNotes =>
      '- تم إطلاق الخدمة الرسمية.\n- سيضيف التحديث القادم تمارين لتصحيح وضعية المرفقين واليدين والقدمين.';

  @override
  String get selectVideo => 'اختر فيديو';

  @override
  String get takeVideoWithCamera => 'تسجيل فيديو بالكاميرا';

  @override
  String get selectVideoFromGallery => 'اختيار فيديو من المعرض';

  @override
  String get videoAnalysisFailed => 'تعذر تحليل الوضعية في الفيديو.';

  @override
  String videoAnalysisError(String error) {
    return 'خطأ في تحليل الفيديو: $error';
  }

  @override
  String get pleaseAnalyzeAtLeastOneVideo => 'يرجى تحليل فيديو واحد على الأقل.';

  @override
  String get reportInfoInputTitle => 'معلومات التقرير';

  @override
  String get nameLabel => 'الاسم';

  @override
  String get pleaseEnterName => 'يرجى إدخال اسم.';

  @override
  String get sexLabel => 'الجنس';

  @override
  String get male => 'ذكر';

  @override
  String get female => 'أنثى';

  @override
  String get createPdf => 'إنشاء النتيجة';

  @override
  String pdfCreationError(String error) {
    return 'فشل إنشاء النتيجة: $error';
  }

  @override
  String get touchToSelectVideo => 'المس الشاشة لاختيار فيديو';

  @override
  String get touchToSelectGaitVideo => 'المس الشاشة لاختيار فيديو للمشي';

  @override
  String get editAndAnalyzeImage => 'تعديل وتحليل الصورة';

  @override
  String get complete => 'اكتمل';

  @override
  String get cropImage => 'قص الصورة';

  @override
  String get faceNotFound => 'لم يتم العثور على وجه.';

  @override
  String get poseNotFound => 'تعذر التعرف على الوضعية.';

  @override
  String get analysisDiagnosisResult => 'نتيجة تحليل التشخيص';

  @override
  String get allAnglesNormal => 'جميع زوايا الجسم ضمن النطاق الطبيعي.';

  @override
  String get confirm => 'تأكيد';

  @override
  String get crop => 'قص';

  @override
  String get removeBackground => 'إزالة الخلفية';

  @override
  String get blurFace => 'تمويه الوجه';

  @override
  String get startAnalysis => 'بدء التحليل';

  @override
  String pdfViewerError(String message) {
    return 'تعذر فتح عارض النتائج: $message';
  }

  @override
  String cameraErrorPhoto(String error) {
    return 'فشل التقاط الصورة: $error';
  }

  @override
  String cameraErrorVideoStart(String error) {
    return 'فشل بدء تسجيل الفيديو: $error';
  }

  @override
  String cameraErrorVideoStop(String error) {
    return 'فشل حفظ الفيديو: $error';
  }

  @override
  String get levelCorrect => 'المستوى صحيح';

  @override
  String get recording => 'تسجيل';

  @override
  String get pleaseCompleteAllAnalyses => 'يرجى إكمال جميع تحليلات الوضعية.';

  @override
  String get selectImage => 'اختيار صورة';

  @override
  String get takePhotoWithCamera => 'التقاط صورة بالكاميرا';

  @override
  String get selectFromGallery => 'الاختيار من المعرض';

  @override
  String get touchToStart => 'المس الشاشة';

  @override
  String get recommendedExercises => 'تمارين';

  @override
  String get completeAnalysisForRecommendations =>
      'يرجى إكمال تحليل الوضعية أولاً.\nسيتم التوصية بتمارين مخصصة بناءً على النتائج.';

  @override
  String get cfsLabel => 'الرأس المتقدم';

  @override
  String get cesLabel => 'العنق المسطح';

  @override
  String get crsLabel => 'دوران العنق';

  @override
  String get tfsLabel => 'تحدب الظهر (اعوجاج)';

  @override
  String get tesLabel => 'الظهر المسطح (علوي)';

  @override
  String get lfsLabel => 'الظهر المسطح (سفلي)';

  @override
  String get lesLabel => 'تقوس الظهر (قطني)';

  @override
  String get lumbarDisc => 'حساسية أسفل الظهر';

  @override
  String get patLabel => 'ميل الحوض للأمام';

  @override
  String get pptLabel => 'ميل الحوض للخلف';

  @override
  String get kvalLabel => 'الركبة الروحاء (X)';

  @override
  String get kvarLabel => 'تقوس الساقين (O)';

  @override
  String get kneepain => 'ألم الركبة';

  @override
  String get psLabel => 'القدم المسطحة (انقلاب داخلي)';

  @override
  String get ssLabel => 'القدم المقوسة (انقلاب خارجي)';

  @override
  String get idsLabel => 'تيبس الكاحل';

  @override
  String get habdsLabel => 'تباعد الورك';

  @override
  String get haddsLabel => 'تقارب الورك';

  @override
  String get sisLabel => 'انحشار (Pinching)';

  @override
  String get mypage => 'صفحتي';

  @override
  String get mypageExerciseTitle => 'تماريني';

  @override
  String get addExercisePrompt => 'يرجى إضافة تمارين.';

  @override
  String get searchExerciseHint => 'بحث عن تمارين...';

  @override
  String get exerciseAlreadyAdded => 'تمت إضافة التمرين بالفعل.';

  @override
  String get appSettingsTitle => 'إعدادات التطبيق';

  @override
  String get autoNavigateSettingTitle =>
      'الانتقال التلقائي للتمرين التالي عند الانتهاء';

  @override
  String get autoNavigateEnabledSubtitle =>
      'ينتقل تلقائياً إلى التمرين التالي عند الانتهاء.';

  @override
  String get autoNavigateDisabledSubtitle =>
      'اضغط زر \"المرحلة التالية\" للانتقال يدوياً بعد الانتهاء.';

  @override
  String get nextStageButton => 'المرحلة التالية';

  @override
  String get allExercisesCompleted => 'اكتملت التمارين!';

  @override
  String get stopExercise => 'إيقاف';

  @override
  String get consultation => 'استشارة';

  @override
  String get analyzingMessage =>
      'جاري التحليل... قد يستغرق الأمر حوالي دقيقة واحدة';

  @override
  String get instructionTitle => 'دليل مستخدم تطبيق HPE';

  @override
  String get instructionIntro =>
      'شكراً لاستخدامك تطبيق Human Position Evaluation.\n\nتطبيقنا هو حل ذكي لتحليل الوضعية يستخدم أحدث تقنيات الذكاء الاصطناعي (AI) لتحليل وضعيتك بدقة ومساعدتك على استعادة توازن الجسم الصحي. من خلال تحليل بسيط يبدأ بصورة واحدة فقط من الهاتف الذكي دون معدات معقدة، افهم اختلالات جسمك بشكل حدسي واحصل على نصائح تمارين مخصصة.';

  @override
  String get instructionFeaturesTitle => 'مقدمة للميزات الرئيسية';

  @override
  String get instructionFeaturesIntro =>
      'يوفر تطبيقنا وظائف تحليل مفصلة مصممة لتلبية الاحتياجات المتنوعة للمستخدمين.';

  @override
  String get instructionFeaturePosture =>
      '* تحليل الوضعية: يحلل بشكل شامل توازن الجسم بالكامل من الرأس إلى القدمين، بما في ذلك المشاهد الأمامية والجانبية والخلفية.';

  @override
  String get instructionFeatureHeadNeck =>
      '* تحليل الرأس والرقبة: يركز على تحليل مشاكل محاذاة العنق الشائعة لدى الناس المعاصرين، مثل وضعية الرأس المتقدمة والعنق المسطح.';

  @override
  String get instructionFeaturePelvisLegs =>
      '* تحليل الحوض والساقين: يحلل اختلالات الجزء السفلي من الجسم، بما في ذلك ميل الحوض ومحاذاة الساق (تقوس الساقين/الركبة الروحاء).';

  @override
  String get instructionFeatureScoliosis =>
      '* تحليل استقامة العمود الفقري: يوفر اختبار فحص بسيط للتحقق من التوازن الأيسر والأيمن للعمود الفقري واحتمالية الاعوجاج من خلال حركات بسيطة.';

  @override
  String get instructionFeatureReport =>
      '* تقرير النتائج: يتم توفير جميع نتائج التحليل كملفات نتائج تحتوي على تفسيرات وقياسات مفصلة، مما يتيح لك المراجعة وتتبع التغييرات في أي وقت.';

  @override
  String get instructionFeatureAdvice =>
      '* نصيحة التمرين: يوصي بأدلة تمارين مخصصة ضرورية للمستخدم بناءً على نتائج التحليل.';

  @override
  String get instructionHowToUseTitle =>
      'كيفية استخدام التطبيق (دليل خطوة بخطوة)';

  @override
  String get instructionStep1Title => '1. اختر قائمة التحليل';

  @override
  String get instructionStep1Desc =>
      'اختر المنطقة التي تريد تحليلها (مثل \'تحليل الوضعية\') من الشاشة الرئيسية.';

  @override
  String get instructionStep2Title => '2. التحضير للتصوير واختيار الصورة';

  @override
  String get instructionStep2Desc =>
      'المس أيقونة الكاميرا في وسط الشاشة واختر إما `التقاط صورة بالكاميرا` أو `الاختيار من المعرض`. للحصول على تحليل دقيق، يرجى الرجوع إلى دليل التصوير في صفحة \'تنبيهات\' أدناه.';

  @override
  String get instructionStep3Title => '3. تعديل الصورة (اختياري)';

  @override
  String get instructionStep3Desc =>
      'بمجرد ظهور الصورة الملتقطة على الشاشة، يمكنك استخدام شريط الأدوات على اليمين لتعديل الصورة. استخدم أداة `قص` لضمان تضمين الجسم بالكامل، واستخدم ميزات `إزالة الخلفية` و `تمويه الوجه` حسب الحاجة.';

  @override
  String get instructionStep4Title => '4. تشغيل التحليل والتحقق من النتائج';

  @override
  String get instructionStep4Desc =>
      'اضغط على زر `تحليل` (أيقونة العصا السحرية)، وسيقوم الذكاء الاصطناعي بتحليل وضعيتك قريباً. بمجرد اكتمال التحليل، سيتم عرض نتائج التشخيص في نافذة منبثقة.';

  @override
  String get instructionStep5Title => '5. إنشاء تقرير النتائج';

  @override
  String get instructionStep5Desc =>
      'بعد إكمال جميع اللقطات لقائمة التحليل (مثل الأمامية، الخلفية، الجانبية)، سيتم تفعيل زر `شعار النتيجة` في الأسفل. اضغط على الزر لعرض وحفظ تقرير مفصل يحتوي على جميع القياسات ونتائج التشخيص.';

  @override
  String get instructionPrecautionsTitle => 'تنبيهات للتحليل الدقيق';

  @override
  String get instructionPrecautionsIntro =>
      'تتأثر دقة تحليل الذكاء الاصطناعي بشكل كبير بجودة الصورة. يرجى اتباع الدليل أدناه للحصول على أفضل النتائج.';

  @override
  String get instructionPrecautionsClothing =>
      '1. الملابس: ارتدِ ملابس ضيقة تظهر خطوط جسمك بوضوح. الملابس الفضفاضة يمكن أن تخفي مواضع المفاصل وتقلل من دقة التحليل.';

  @override
  String get instructionPrecautionsBackground =>
      '2. الخلفية: من الأفضل التصوير مقابل جدار سادة فاتح اللون بدون أشياء أو أنماط.';

  @override
  String get instructionPrecautionsLighting =>
      '3. الإضاءة: صور في بيئة مشرقة ومضاءة بشكل متساوٍ لتجنب الظلال التي تغطي الجسم.';

  @override
  String get instructionPrecautionsPose =>
      '4. الوضعية: لا تحاول بوعي الحفاظ على وضعية \'صحيحة\'؛ قف في أكثر حالاتك راحة وطبيعية.';

  @override
  String get instructionPrecautionsAngle =>
      '5. الزاوية: قم بمحاذاة الكاميرا مع ارتفاع مركز جسمك. تأكد من عدم التواء جسمك في اللقطات الأمامية/الخلفية، وحافظ على زاوية دقيقة 90 درجة بين الكاميرا وجسمك في اللقطات الجانبية.';

  @override
  String get instructionPrecautionsFullBody =>
      '6. لقطة الجسم بالكامل: يجب أن يكون جسمك بالكامل، من قمة رأسك إلى أصابع قدميك، مشمولاً داخل إطار الصورة.';

  @override
  String get instructionDisclaimerTitle => 'تنبيهات هامة وإخلاء مسؤولية';

  @override
  String get instructionDisclaimerMedicalTitle => '1. القيود الطبية';

  @override
  String get instructionDisclaimerMedical1 =>
      '* هذا التطبيق هو **أداة صحية مساعدة** لإدارة الصحة وليس جهازاً طبياً.';

  @override
  String get instructionDisclaimerMedical2 =>
      '* نتائج التحليل والمعلومات المقدمة من التطبيق هي للإشارة فقط ولا يمكن أن تحل محل التشخيص الطبي المهني.';

  @override
  String get instructionDisclaimerMedical3 =>
      '• لتقييم أكثر تفصيلاً، نوصي باستشارة مختص.';

  @override
  String get instructionDisclaimerTechnicalTitle => '2. القيود التقنية';

  @override
  String get instructionDisclaimerTechnical1 =>
      '* تستند نتائج التحليل إلى تقنية تقدير الوضعية بالذكاء الاصطناعي، ويمكن أن تتأثر الدقة بظروف التصوير (الإضاءة، الخلفية، الملابس)، زاوية الكاميرا، إلخ.';

  @override
  String get instructionDisclaimerTechnical2 =>
      '* قد يكون هناك هامش خطأ طفيف في الزوايا المحسوبة.';

  @override
  String get instructionDisclaimerExerciseTitle => '3. تنبيهات أثناء التمرين';

  @override
  String get instructionDisclaimerExercise1 =>
      '* التمارين الموصى بها هي إرشادات عامة وقد تختلف فعاليتها حسب الحالة البدنية الفردية.';

  @override
  String get instructionDisclaimerExercise2 =>
      '* إذا شعرت بألم أو عدم راحة أثناء التمرين، توقف فوراً واطلب المشورة المهنية.';

  @override
  String get instructionDisclaimerSupportTitle => '4. الاستفسارات والدعم';

  @override
  String get instructionDisclaimerSupportDesc =>
      'إذا كانت لديك أي أسئلة أثناء استخدام التطبيق أو تحتاج إلى مشورة مهنية، يرجى استخدام ميزة **`استشارة`** في القائمة السفلية لإرسال استفسارك.';

  @override
  String get instructionOutro =>
      'نأمل أن تجد وضعية صحية مع تطبيق Human Position Evaluation.';

  @override
  String get measurementManualContent =>
      '## 1. تحليل الوضعية الثابتة (محاذاة الجسم)\n\n<التوازن الأفقي>\n- توازن الشفاه (NMA) : التحقق من تناظر الوجه والميل\n- مستوى العين : التوازن الأفقي بين العينين (فحص ميل الرأس)\n- مستوى الأذن : التحقق من المستوى بين الأذنين (محاذاة العنق)\n- مستوى الكتف : التحقق من ارتفاعات الكتف غير المتساوية\n- مستوى الورك : فحص توازن الحوض (اختلاف طول الساق/ميل الحوض)\n- مستوى الركبة : المحاذاة الأفقية لمراكز الركبة\n- مستوى الكاحل : المحاذاة الأفقية للكاحلين\n\n<المحاذاة العمودية>\n- زاوية الكعب (AHA) : المحاذاة العمودية للكعب (فحص الانقلاب الداخلي/الخارجي)\n- ميل الرأس (HNA) : محاذاة الرأس بالنسبة لخط المنتصف\n\n<زوايا المفاصل والمحاذاة>\n- زاوية الحمل (WESA) : الزاوية الطبيعية للذراع عند المرفق\n- محاذاة الكتف والورك (ESHA) : خط وضعية الجزء العلوي من الجسم\n- ميل الجذع (SHKA) : ميل الجزء العلوي من الجسم من الجانب\n- محاذاة الساق (KVA) : فحص محاذاة الركبة (أنماط الساق المقوسة/الركبة الروحاء)\n- زاوية Q : زاوية الحوض والركبة والساق (مؤشر ثبات الركبة)\n- زاوية الكاحل (KAFA) : محاذاة القدم بالنسبة للركبة\n\n<الملف الجانبي (منحنيات العمود الفقري)>\n- الرأس المتقدم (CVA) : فحص \'عنق النص\' (موضع الرأس بالنسبة للكتفين)\n- منحنى العنق (C-Curve) : المنحنى الطبيعي للعنق (فحص العنق المسطح)\n- منحنى أعلى الظهر (الصدرية) : استدارة أعلى الظهر (فحص التحدب)\n- منحنى أسفل الظهر (القطنية) : منحنى أسفل الظهر (الظهر المقوس/الظهر المسطح)\n- ميل الحوض (PTA) : الميل الأمامي (للأمام) أو الخلفي (للخلف) للحوض\n\n<فحص استقامة العمود الفقري>\n- استقامة العمود الفقري : يتم تقديره بمقارنة زوايا الجسم للجانب الأيسر/الأيمن\n\n---\n\n## 2. تحليل المشي (نمط المشي)\n\n<مراحل المشي الرئيسية>\n- ملامسة الكعب : كيف يهبط الكعب (امتصاص الصدمات)\n- الثبات المتوسط : الاستقرار أثناء التوازن على ساق واحدة\n- الدفع : استخدام أصابع القدم للدفع للأمام\n- تأرجح الساق : حركة الساق في الهواء\n\n<مؤشرات الأداء>\n- اتجاه القدم (FPA) : القدم للداخل أو للخارج\n- طول الخطوة : مسافة خطوة واحدة\n- طول الخطوة الكاملة (Stride) : مسافة دورة مشي كاملة (يمين + يسار)\n- سرعة المشي : وتيرة المشي (م/ث)\n\n---\n\n## 3. تحليل تأرجح الجولف\n\n<مراحل التأرجح>\n- العنوان (Address) : وضعية الاستعداد\n- القمة (Top) : ذروة التأرجح الخلفي\n- التأثير (Impact) : لحظة ضرب الكرة\n- الإنهاء (Finish) : المتابعة والتوازن\n\n<مؤشرات الأداء>\n- عامل X : الفصل بين الكتفين والوركين (قوة الجذع)\n- التمايل (Sway) : حركة الورك الجانبية المفرطة أثناء التأرجح الخلفي\n- الانزلاق (Slide) : انزلاق الورك الجانبي المفرط أثناء التأرجح لأسفل\n- زاوية العمود الفقري العكسية : انحناء خلفي غير آمن للعمود الفقري عند القمة\n- الحفاظ على الوضعية : الحفاظ على زاوية العمود الفقري طوال التأرجح\n\n---\n\n## 4. اختبار مرونة رفع الساق (SLR)\n\n<نظرة عامة على الاختبار>\n- الاستلقاء على الظهر، رفع الساق لتقييم مرونة أوتار الركبة وصحة أسفل الظهر\n\n<دليل نطاق الحركة>\n- 0° ~ 30° : محدودية حركة الورك (تصلب محتمل في الورك)\n- 30° ~ 70° : توتر عصبي (حساسية عصبية محتملة أو ضغط القرص)\n- 70°+ : مرونة جيدة (قد يظل هناك شد في أوتار الركبة)';

  @override
  String get autoStartExerciseTitle => 'بدء التمرين تلقائياً';

  @override
  String get autoStartExerciseSubtitle =>
      'يستريح للمدة المحددة عند البدء والانتقال للمرحلة التالية.';

  @override
  String get workoutTimeOptionsTitle => 'خيارات وقت التمرين';

  @override
  String get workoutTimeOptionsSubtitle =>
      'اختر خيارات الوقت لعرضها على شاشة التمرين.';

  @override
  String get workoutRepsOptionsTitle => 'خيارات مجموعات/تكرارات التمرين';

  @override
  String get workoutRepsOptionsSubtitle =>
      'اختر خيارات المجموعات/التكرارات لعرضها.';

  @override
  String get restDurationTitle => 'مدة الراحة (حد أقصى 20 ثانية)';

  @override
  String restDurationSubtitle(int duration) {
    return 'وقت الراحة قبل البدء/التالي: $duration ثانية';
  }

  @override
  String get repIntervalTitle => 'فاصل التكرار (1-3 ثواني)';

  @override
  String repIntervalSubtitle(int interval) {
    return 'الفاصل الزمني للإشارات الصوتية: $interval ثانية';
  }

  @override
  String get autoStartWorkoutTitle => 'بدء التمرين الافتراضي تلقائياً';

  @override
  String get autoStartWorkoutHint => 'اختر خياراً';

  @override
  String get appSettingsAutoFullScreenTitle =>
      'شاشة كاملة تلقائية عند بدء التمرين';

  @override
  String get appSettingsAutoFullScreenSubtitle =>
      'يعرض الـ GIF بملء الشاشة بعد إشارة \'بدء التمرين\'.';

  @override
  String get golfAnalysisSettings => 'إعدادات تحليل الجولف';

  @override
  String get proModeTitle => 'تطبيق المعايير الاحترافية';

  @override
  String get proModeDesc => 'تحليل صارم بناءً على متوسطات جولات PGA.';

  @override
  String get amateurModeDesc => 'تحليل واقعي مناسب للاعبي الجولف الهواة.';

  @override
  String get unitSets => 'مجموعات';

  @override
  String get unitReps => 'تكرارات';

  @override
  String get unitSeconds => 'ثانية';

  @override
  String get resumeExercise => 'استئناف';

  @override
  String get quitExercise => 'خروج';

  @override
  String get exerciseStart => 'بدء التمرين';

  @override
  String get rest => 'راحة';

  @override
  String get restStart => 'بدء الراحة';

  @override
  String get nextStage => 'التمرين التالي';

  @override
  String autoStartMessage(int duration) {
    return 'يبدأ التمرين خلال $duration ثانية';
  }

  @override
  String get staticInspection => 'فحص ثابت';

  @override
  String get movementInspection => 'فحص الحركة';

  @override
  String get diseaseExercise => 'روتين مخصص';

  @override
  String get sportsExercise => 'تمارين رياضية';

  @override
  String get neck => 'الرقبة';

  @override
  String get shoulder => 'الكتف';

  @override
  String get back => 'الظهر';

  @override
  String get lumbar => 'أسفل الظهر';

  @override
  String get pelvis => 'الحوض';

  @override
  String get knee => 'الركبة';

  @override
  String get ankleFoot => 'الكاحل/القدم';

  @override
  String get elbow => 'المرفق';

  @override
  String get wristHand => 'المعصم/اليد';

  @override
  String get golfExercise => 'تمارين الجولف';

  @override
  String get contentPreparing => 'المحتوى قيد الإعداد.';

  @override
  String get antalgicGaitTitle => 'نمط العرج';

  @override
  String antalgicGaitDesc(String normalSpeed) {
    return '• انخفاض سرعة المشي: ميل للمشي ببطء بسبب الألم. (طبيعي حوالي $normalSpeed م/ث)';
  }

  @override
  String get spasticGaitTitle => 'مشي متصلب';

  @override
  String get spasticGaitDesc =>
      '• زيادة وقت الخطوة وانخفاض السرعة: يشبه جر الساقين أو أنماط حركة غير فعالة.';

  @override
  String get ataxicGaitTitle => 'مشي غير متوازن';

  @override
  String ataxicGaitDesc(String normalWidth) {
    return '• زيادة عرض الخطوة: ميل لتوسيع الوقفة للتوازن. (طبيعي حوالي $normalWidth سم)';
  }

  @override
  String get parkinsonianGaitTitle => 'خطوات قصيرة خفيفة';

  @override
  String get parkinsonianGaitDesc =>
      '• انخفاض طول الخطوة وزيادة التواتر: يشبه خطوات الزحف بحركات قصيرة وسريعة.';

  @override
  String get steppageGaitTitle => 'نمط الخطوات العالية';

  @override
  String get steppageGaitDesc =>
      '• زيادة وقت الخطوة وانخفاض السرعة: رفع القدم عالياً كتعويض بسبب تدلي القدم، مما يبطئ السرعة.';

  @override
  String get myopathicGaitTitle => 'مشي متمايل';

  @override
  String get myopathicGaitDesc =>
      '• زيادة عرض الخطوة وانخفاض التواتر: يشبه مشية البطة للحفاظ على الاستقرار.';

  @override
  String get earLevel => 'مستوى الأذن';

  @override
  String get shoulderLevel => 'مستوى الكتف';

  @override
  String get hipLevel => 'مستوى الورك';

  @override
  String get kneeLevel => 'مستوى الركبة';

  @override
  String get ankleLevel => 'مستوى الكاحل';

  @override
  String get footLevel => 'مستوى القدم';

  @override
  String get elbowLevel => 'مستوى المرفق';

  @override
  String get wristLevel => 'مستوى المعصم';

  @override
  String get elbowAngle => 'زاوية المرفق';

  @override
  String get shoulderAngle => 'زاوية الكتف';

  @override
  String get hipAngle => 'زاوية الورك';

  @override
  String get hipAddAbd => 'إضافة/إبعاد الورك';

  @override
  String get kneeAngle => 'زاوية الركبة';

  @override
  String get ankleAngle => 'زاوية الكاحل';

  @override
  String get headLevel => 'مستوى الرأس';

  @override
  String get lumbarLordosis => 'تقوس أسفل الظهر';

  @override
  String get pelvicTilt => 'ميل الحوض';

  @override
  String get spineForwardTilt => 'ميل العمود الفقري للأمام';

  @override
  String get kneeFlex => 'انحناء الركبة';

  @override
  String get shoulderTurn => 'دوران الكتف';

  @override
  String get hipTurn => 'دوران الورك';

  @override
  String get shoulderTilt => 'ميل الكتف';

  @override
  String get hipTilt => 'ميل الورك';

  @override
  String get hipLateralShift => 'إزاحة الورك الجانبية';

  @override
  String get kneeAlignment => 'محاذاة الركبة';

  @override
  String get footProgression => 'تقدم القدم';

  @override
  String get heelAlignment => 'محاذاة الكعب';

  @override
  String get eyeLevel => 'مستوى العين';

  @override
  String get mouthLevel => 'مستوى الفم';

  @override
  String get lumbarLevel => 'مستوى الفقرات القطنية';

  @override
  String get hipAdduction => 'تقريب/تبعيد الورك';

  @override
  String get kneeValgusAngle => 'زاوية الركبة الروحاء';

  @override
  String get qAngle => 'زاوية Q';

  @override
  String get ankleAngleAA => 'زاوية الكاحل';

  @override
  String get ankleHeelAngle => 'زاوية الكاحل-الكعب';

  @override
  String get footDirection => 'اتجاه القدم';

  @override
  String get femurRotation => 'دوران عظم الفخذ';

  @override
  String get kneePosition => 'موضع الركبة';

  @override
  String get pelvicTiltPosterior => 'ميل الحوض';

  @override
  String get heelRise => 'ارتفاع الكعب';

  @override
  String get cvaName => 'زاوية العنق العمودية';

  @override
  String get cmaName => 'الزاوية القحفية الأفقية';

  @override
  String get claName => 'زاوية العنق';

  @override
  String get tkaName => 'زاوية الصدر';

  @override
  String get llaName => 'زاوية القطنية';

  @override
  String get ptaName => 'زاوية ميل الحوض';

  @override
  String get nmaName => 'زاوية الأنف-الفم';

  @override
  String get asaName => 'زاوية ميل الأخرم';

  @override
  String get hnaName => 'زاوية الرأس-العنق';

  @override
  String get haaName => 'زاوية الرأس-الذراع';

  @override
  String get noseEarAngle => 'زاوية الأنف-الأذن';

  @override
  String get normalState => 'طبيعي';

  @override
  String get abnormalState => 'يحتاج انتباه';

  @override
  String get cautionState => 'حذر';

  @override
  String get leftSide => 'يسار';

  @override
  String get rightSide => 'يمين';

  @override
  String get outside => 'خارج';

  @override
  String get inside => 'داخل';

  @override
  String get neutral => 'محايد';

  @override
  String get inward => 'للداخل';

  @override
  String get outward => 'للخارج';

  @override
  String get pat => 'ميل للأمام';

  @override
  String get ppt => 'ميل للخلف';

  @override
  String get diagnosisResult => 'النتيجة';

  @override
  String get analyzedViews => 'نتيجة';

  @override
  String get measurementValue => 'القيمة';

  @override
  String get overactiveMuscles => 'عضلات مفرطة النشاط';

  @override
  String get underactiveMuscles => 'عضلات خاملة';

  @override
  String get gaitAnalysisReport => 'تقرير تحليل المشي';

  @override
  String get gaitSummaryTitle => 'ملخص المشي';

  @override
  String get abnormalGaitDiagnosisTitle => 'فحص نمط المشي';

  @override
  String get normalGait => 'مشي طبيعي';

  @override
  String get normalGaitMessage => 'مشي طبيعي';

  @override
  String get keyFramesTitle => 'إطارات رئيسية';

  @override
  String get cycleGraphsTitle => 'رسوم بيانية للدورة';

  @override
  String get hipAngleGraph => 'زاوية الورك';

  @override
  String get kneeAngleGraph => 'زاوية الركبة';

  @override
  String get ankleAngleGraph => 'زاوية الكاحل';

  @override
  String get footAngleGraph => 'زاوية القدم';

  @override
  String get shareResult => 'مشاركة النتيجة';

  @override
  String get pdfGeneratingMessage => 'جاري إنشاء PDF...';

  @override
  String get analysisDate => 'تاريخ التحليل';

  @override
  String get totalStrides => 'إجمالي الخطوات الكاملة:';

  @override
  String get totalSteps => 'إجمالي الخطوات:';

  @override
  String get avgStrideLength => 'متوسط طول الخطوة الكاملة:';

  @override
  String get avgStepLength => 'متوسط طول الخطوة:';

  @override
  String get avgStepWidth => 'متوسط عرض الخطوة:';

  @override
  String get avgCadence => 'متوسط الإيقاع:';

  @override
  String get avgStrideTime => 'متوسط وقت الخطوة الكاملة:';

  @override
  String get avgStepTime => 'متوسط وقت الخطوة:';

  @override
  String get avgWalkingSpeed => 'متوسط سرعة المشي:';

  @override
  String get heelStrike => 'ضربة الكعب';

  @override
  String get midStance => 'وقوف متوسط';

  @override
  String get toeOff => 'رفع الإصبع';

  @override
  String get midSwing => 'تأرجح متوسط';

  @override
  String get cycleEnd => 'نهاية الدورة';

  @override
  String get left => 'يسار';

  @override
  String get right => 'يمين';

  @override
  String get sideRight => 'يمين';

  @override
  String get sideLeft => 'يسار';

  @override
  String get summaryTab => 'ملخص';

  @override
  String get diagnosisTab => 'تحليل';

  @override
  String get keyFramesTab => 'إطارات رئيسية';

  @override
  String get graphsTab => 'رسوم بيانية';

  @override
  String get noGaitCyclesFound => 'لم يتم العثور على دورات مشي.';

  @override
  String get noGaitPhasesFound => 'لم يتم العثور على مراحل مشي.';

  @override
  String get dataNotFound => 'البيانات غير موجودة.';

  @override
  String get imageLoadFailed => 'فشل تحميل الصورة';

  @override
  String get noImage => 'لا توجد صورة';

  @override
  String get majorAngleMeasurements => 'قياسات الزوايا الرئيسية';

  @override
  String get measurementItem => 'العنصر';

  @override
  String get measuredAngle => 'الزاوية المقاسة';

  @override
  String get noGaitCyclesForGraph => 'لا توجد دورات مشي للرسم البياني.';

  @override
  String get pdfShareError => 'فشل مشاركة PDF';

  @override
  String get diySettingTitle => 'إعدادات التمرين';

  @override
  String get autoStartWorkoutSettingTitle =>
      'إعدادات بدء التمرين التلقائي الافتراضية';

  @override
  String get repsType => 'تكرارات';

  @override
  String get timeType => 'وقت';

  @override
  String get setsLabel => 'مجموعات';

  @override
  String get repsLabel => 'تكرارات';

  @override
  String get timeLabel => 'وقت (ثانية)';

  @override
  String get apply => 'تطبيق';

  @override
  String get save => 'حفظ';

  @override
  String get restartExercise => 'إعادة تشغيل';

  @override
  String get trimVideoTitle => 'قص الفيديو';

  @override
  String get trimSave => 'حفظ وتحليل';

  @override
  String get trimLoading => 'جاري تحميل الفيديو...';

  @override
  String get trimError => 'فشل تحميل الفيديو';

  @override
  String get trimSaveSuccess => 'تم حفظ الفيديو بنجاح';

  @override
  String get slrResultUnder35 =>
      'أقل من 35°: يرجع ذلك على الأرجح إلى محدودية حركة الورك أو شد في الأرداف. يوصى بتمارين إطالة العضلة الكمثرية وحركة الورك.';

  @override
  String get slrResult35to70 =>
      '35° ~ 70° : علامة على شد كبير في أوتار الركبة أو تيبس أسفل الظهر. إذا شعرت بألم حاد، **توقف واطلب المشورة المهنية**.';

  @override
  String get slrResultOver70 =>
      'أكثر من 70°: نطاق مرونة جيد. أي شد تشعر به هو على الأرجح شد عضلي طبيعي.';

  @override
  String get diagnosisNormalMessage => 'محاذاة رائعة! ضمن النطاق الصحي.';

  @override
  String get diagnosisNoLogic => 'لا يوجد منطق تحليل متاح لهذا النوع.';

  @override
  String get rightLeg => '[الساق اليمنى]';

  @override
  String get leftLeg => '[الساق اليسرى]';

  @override
  String get slrNoData => 'لا توجد بيانات لاختبار رفع الساق.';

  @override
  String get slrAbnormalUnder35 => 'اختبار رفع الساق: انتباه (< 35°)';

  @override
  String get slrPositive35to70 => 'اختبار رفع الساق: محدود (35°~70°)';

  @override
  String get slrNegativeOver70 => 'اختبار رفع الساق: مرن (> 70°)';

  @override
  String get cfsName => 'نمط الرأس المتقدم';

  @override
  String get cesName => 'نمط العنق المسطح';

  @override
  String get crsName => 'نمط دوران العنق';

  @override
  String get wesaVarusName => 'مرفق للداخل';

  @override
  String get wesaValgusName => 'مرفق للخارج';

  @override
  String get tfsName => 'نمط الظهر المحدب (انثناء صدري)';

  @override
  String get tesName => 'نمط الظهر المسطح (تمديد صدري)';

  @override
  String get lesName => 'نمط الظهر المقوس (تمديد قطني)';

  @override
  String get lfsName => 'نمط الظهر المسطح (انثناء قطني)';

  @override
  String get lrsName => 'نمط دوران قطني';

  @override
  String get patName => 'ميل الحوض للأمام';

  @override
  String get pptName => 'ميل الحوض للخلف';

  @override
  String get kvarName => 'ساقان مقوستان (O)';

  @override
  String get kvalName => 'ركبتان متلامستان (X)';

  @override
  String get haddsName => 'نمط تقارب الورك';

  @override
  String get habdsName => 'نمط تباعد الورك';

  @override
  String get psName => 'نمط القدم المسطحة';

  @override
  String get ssName => 'نمط القدم المقوسة';

  @override
  String get idsName => 'نمط نقص الثني الظهري';

  @override
  String get intoeingName => 'أقدام للداخل';

  @override
  String get outtoeingName => 'أقدام للخارج';

  @override
  String get squatFeetTurnOut => 'الأقدام تتجه للخارج';

  @override
  String get squatFeetFlatten => 'تسطح الأقدام';

  @override
  String get squatKneesInward => 'الركبتان تتجهان للداخل';

  @override
  String get squatKneesOutward => 'الركبتان تتجهان للخارج';

  @override
  String get squatExcessiveLean => 'ميل مفرط للأمام';

  @override
  String get squatLowBackArches => 'تقوس أسفل الظهر';

  @override
  String get squatLowBackRounds => 'استدارة أسفل الظهر';

  @override
  String get squatArmsFallForward => 'الأذرع تسقط للأمام';

  @override
  String get squatHeelsRise => 'ارتفاع الكعبين';

  @override
  String get squatAsymmetricShift => 'إزاحة وزن غير متماثلة';

  @override
  String get descCFS =>
      'النمط الملاحظ: وضعية الرأس المتقدمة \n\n[الروتين الموصى به]\n1. إرجاع الذقن\n2. تمديد الصدر\n3. الوقوف بمحاذاة الحائط\n4. إطالة العضلة شبه المنحرفة';

  @override
  String get descCES =>
      'النمط الملاحظ: عنق مسطح \n\n[الروتين الموصى به]\n1. تقوية عضلات الرقبة العميقة\n2. تدليك أسفل الجمجمة\n3. تمرين القطة-البقرة\n4. هز الكتفين';

  @override
  String get descCRS =>
      'النمط الملاحظ: عدم توازن دوران العنق \n\n[الروتين الموصى به]\n1. إطالة دوران الرقبة\n2. إطالة رافعة الكتف\n3. دوران الصدر (الكتاب المفتوح)\n4. تثبيت الرقبة';

  @override
  String get descTFS =>
      'النمط الملاحظ: تحدب الظهر (حدبة) \n\n[الروتين الموصى به]\n1. تمديد الصدر بالأسطوانة\n2. وضعية الكوبرا\n3. سحب الشريط\n4. ملائكة الحائط';

  @override
  String get descTES =>
      'النمط الملاحظ: ظهر مسطح (علوي) \n\n[الروتين الموصى به]\n1. وضعية القطة (تكوير الظهر)\n2. دوران الصدر\n3. تقوية المنشارية (دفع زائد)\n4. تنفس الصدر';

  @override
  String get descLES =>
      'النمط الملاحظ: تقوس الظهر (قطني) \n\n[الروتين الموصى به]\n1. تقوية البطن (الحشرة الميتة)\n2. إطالة مثنيات الورك\n3. تقوية أوتار الركبة (الجسر)\n4. تمرين البلانك';

  @override
  String get descLFS =>
      'النمط الملاحظ: ظهر مسطح (قطني) \n\n[الروتين الموصى به]\n1. تمديد ماكنزي (كوبرا)\n2. إطالة أوتار الركبة\n3. تقوية مثنيات الورك\n4. وضعية سوبرمان';

  @override
  String get descLRS =>
      'النمط الملاحظ: عدم توازن دوران أسفل الظهر \n\n[الروتين الموصى به]\n1. إطالة دوران الجذع\n2. بلانك جانبي\n3. دوران الكرة\n4. الطائر-الكلب';

  @override
  String get descPAT =>
      'النمط الملاحظ: ميل الحوض للأمام \n\n[الروتين الموصى به]\n1. تمارين ميل الحوض للخلف\n2. تقوية الجذع\n3. تقوية الأرداف\n4. إطالة الفخذ الأمامية';

  @override
  String get descPPT =>
      'النمط الملاحظ: ميل الحوض للخلف \n\n[الروتين الموصى به]\n1. تمارين ميل الحوض للأمام\n2. إطالة أوتار الركبة\n3. تقوية الظهر (سحب لأسفل)\n4. تمارين مثنيات الورك';

  @override
  String get descKVAL =>
      'النمط الملاحظ: ركبتان متلامستان (X) \n\n[الروتين الموصى به]\n1. تقوية الألوية الوسطى\n2. قرفصاء مع شريط\n3. توازن ساق واحدة\n4. دعم قوس القدم';

  @override
  String get descKVAR =>
      'النمط الملاحظ: ساقان مقوستان (O) \n\n[الروتين الموصى به]\n1. تقوية المقربات\n2. إطالة أوتار الركبة\n3. حركة الكاحل\n4. اندفاع (محاذاة)';

  @override
  String get descHADDS =>
      'النمط الملاحظ: تقارب الورك \n\n[الروتين الموصى به]\n1. تقوية الأرداف (جانبي)\n2. تدليك الشريط الحرقفي\n3. مشية الوحش\n4. إطالة الكمثرية';

  @override
  String get descHABDS =>
      'النمط الملاحظ: تباعد الورك \n\n[الروتين الموصى به]\n1. تقوية المقربات (بلانك كوبنهاغن)\n2. تمارين ضم الساقين\n3. تسوية الحوض\n4. توازن الجذع';

  @override
  String get descPS =>
      'النمط الملاحظ: قدم مسطحة \n\n[الروتين الموصى به]\n1. تمرين القدم القصيرة\n2. رفع السمانة\n3. التقاط المنشفة\n4. تمرين الظنبوب الخلفي';

  @override
  String get descSS =>
      'النمط الملاحظ: قدم مقوسة \n\n[الروتين الموصى به]\n1. تدليك القدم (كرة)\n2. إطالة السمانة\n3. تقوية الشظوية\n4. التوازن على وسادة';

  @override
  String get descIDS =>
      'النمط الملاحظ: تيبس الكاحل \n\n[الروتين الموصى به]\n1. إطالة السمانة على الحائط\n2. ثني الكاحل بشريط\n3. قرفصاء عميقة\n4. دوران الكاحل';

  @override
  String get descWesaIncrease =>
      'النمط الملاحظ: مرفقان للخارج \n\n[الروتين الموصى به]\n1. تقوية معصم\n2. إطالة ساعد\n3. قوة القبضة\n4. تقوية العضلة الثلاثية';

  @override
  String get descWesaDecrease =>
      'النمط الملاحظ: مرفقان للداخل \n\n[الروتين الموصى به]\n1. إطالة العضلة الثلاثية\n2. تدوير الكتف الخارجي\n3. استقرار الكتف\n4. حركة تمديد الذراع';

  @override
  String get descNoDetail =>
      'لا توجد توصيات إضافية. يوصى بتمارين إطالة أساسية.';

  @override
  String get wesaIncreaseName => 'زاوية حمل مفرطة';

  @override
  String get wesaDecreaseName => 'زاوية حمل منخفضة';

  @override
  String get golfExcessiveForwardBend => 'انحناء مفرط للأمام';

  @override
  String get golfExcessiveForwardBendDesc =>
      'الميل كثيراً للأمام يغير مركز الثقل ويعيق الدوران.';

  @override
  String get golfInsufficientForwardBend => 'وقوف مستقيم جداً';

  @override
  String get golfInsufficientForwardBendDesc =>
      'قد يتسبب قوس التأرجح المسطح في ضربات علوية أو ضعيفة.';

  @override
  String get golfAddressForwardBendUnit => '(انحناء)';

  @override
  String get golfExcessiveKneeFlex => 'ثني ركبة مفرط';

  @override
  String get golfExcessiveKneeFlexDesc =>
      'الحركة العمودية المفرطة أثناء التأرجح تجعل الضربة الدقيقة صعبة.';

  @override
  String get golfInsufficientKneeFlex => 'تصلب الساقين';

  @override
  String get golfInsufficientKneeFlexDesc =>
      'الجزء السفلي المتصلب يعيق دوران الجذع السلس.';

  @override
  String get golfAddressKneeFlexUnit => '(ثني)';

  @override
  String get golfInsufficientShoulderTurn => 'دوران كتف غير كافٍ';

  @override
  String get golfInsufficientShoulderTurnDesc =>
      'نقص التفاف الجسم يسبب فقدان المسافة.';

  @override
  String golfTargetDegreeOver(String degree) {
    return 'حوالي $degree° أو أكثر';
  }

  @override
  String get golfInsufficientXFactor => 'عامل X غير كافٍ';

  @override
  String get golfInsufficientXFactorDesc =>
      'الكتفان والوركان يدوران معاً، مما يفشل في توليد القوة.';

  @override
  String get golfSway => 'تمايل (Sway)';

  @override
  String get golfSwayDesc =>
      'حركة جانبية مفرطة للورك أثناء التأرجح الخلفي. هذا يكسر محور الدوران.';

  @override
  String get golfShiftUnit => '% إزاحة';

  @override
  String get golfShiftWithinUnit => '% داخل';

  @override
  String get golfInsufficientPelvicRotation => 'دوران ورك غير كافٍ';

  @override
  String get golfInsufficientPelvicRotationDesc =>
      'نقص المساحة لمرور النادي يؤدي إلى تأرجح بالذراعين فقط.';

  @override
  String get golfSlide => 'انزلاق (Slide)';

  @override
  String get golfSlideDesc =>
      'انزلاق جانبي مفرط للورك نحو الهدف عند الاصطدام. حركة الدفع تسيطر على الدوران.';

  @override
  String get hipRotationAxis => 'دوران الورك (المحور)';

  @override
  String get shoulderRotationAxis => 'دوران الكتف (المحور)';

  @override
  String get viewRecommendedExercise => 'عرض التمارين الموصى بها';

  @override
  String get golfAnalysis => 'تحليل الجولف';

  @override
  String get swingGraphsTitle => 'رسوم التأرجح';

  @override
  String get summaryDiagnosis => 'ملخص وتحليل';

  @override
  String get phase => 'المرحلة';

  @override
  String get golfAnalysisReport => 'تقرير تحليل الجولف';

  @override
  String get diagnosis => 'التحليل';

  @override
  String get normalRange => 'النطاق الطبيعي';

  @override
  String get description => 'الوصف';

  @override
  String get movementAnalysisReport => 'تقرير تحليل الحركة';

  @override
  String get angleRangeSummary => 'ملخص نطاق الزاوية';

  @override
  String get minAngle => 'أقل زاوية';

  @override
  String get maxAngle => 'أقصى زاوية';

  @override
  String get averageCycleGraphs => 'رسوم الدورة المتوسطة';

  @override
  String get average => 'المتوسط';

  @override
  String get rangeOfMotion => 'نطاق الحركة';

  @override
  String get noKeyFramesFound => 'لا توجد إطارات رئيسية لعرضها.';

  @override
  String get noMovementCyclesFound =>
      'لا توجد بيانات تكرار لإنشاء الرسوم البيانية.';

  @override
  String get desc_default => 'الوصف التفصيلي لهذا التمرين غير متوفر بعد.';

  @override
  String get desc_tfl_st =>
      'استلقِ بشكل مريح على ظهرك. باعد بين قدميك بعرض الكتفين مع ثني الركبتين. ضع قدم الساق المراد إطالتها على الركبة المقابلة. لف جذعك إلى الجانب، باتجاه القدم المرفوعة. اضغط ركبتك لأسفل. استمر لمدة 15 ثانية مع الشعور بالإطالة في الجزء الأمامي والخارجي للفخذ.';

  @override
  String get desc_tflroll_rel =>
      'استلقِ على جانبك مع وضع الأسطوانة الرغوية تحت وركك الخارجي. ادعم الجزء العلوي من جسمك بمرفقك وضع قدمك العليا على الأرض أمامك للتوازن. تدحرج ببطء لأعلى ولأسفل، مع الضغط لتحرير التوتر.';

  @override
  String get desc_cheststretchlunge_ex =>
      'قف جانباً بجوار حائط. اثنِ مرفق الذراع الأقرب للحائط 90 درجة وضعه على الحائط. تقدم بالساق على نفس الجانب في وضعية اندفاع. اثنِ ركبتك الأمامية وادفع جذعك للأمام برفق. استمر لمدة 15 ثانية.';

  @override
  String get desc_cheststretchwall_ex =>
      'قف مواجهاً لزاوية. ارفع ذراعيك لارتفاع الكتف مع ثني المرفقين 90 درجة وضع ساعديك على الجدران. تقدم بقدم واحدة وقم بإمالة جذعك برفق نحو الزاوية. استمر لمدة 15 ثانية.';

  @override
  String get desc_cheststretcharmlunge_ex =>
      'ابدأ بوضعية الوقوف. تقدم لخطوة اندفاع. اثنِ مرفقك 90 درجة وضع ذراعك على الحائط. ادفع صدرك نحو الحائط مع فتح كتفك للخارج. استمر لمدة 15 ثانية.';

  @override
  String get desc_scapularmoquadbackward_ex =>
      'استند على يديك وركبتيك مع مباعدة اليدين بعرض الكتفين والمرفقين مستقيمين. ادفع الأرض بقوة بكفيك لتباعد شفرتي كتفك. ركز على حركة شفرتي كتفك وكرر.';

  @override
  String get desc_levaterscapular_st =>
      'اجلس مستقيماً على كرسي وأمسك حافة المقعد بيد واحدة لتثبيت كتفك لأسفل. قم بإمالة رأسك إلى الجانب الآخر وقم بتدوير ذقنك برفق لأسفل نحو إبطك. استمر في هذا الوضع.';

  @override
  String get desc_scapularstability90t_ex =>
      'قف مستقيماً وارفع ذراعيك إلى الجانبين بزاوية 90 درجة (شكل \'T\'). لف كتفيك للخلف دون رفعهما. اعصر شفرتي كتفك نحو عمودك الفقري. حافظ على صدرك مفتوحاً.';

  @override
  String get desc_scapularstability90w_ex =>
      'قف مستقيماً واثنِ مرفقيك لتشكيل حرف \'W\'. لف كتفيك للخلف دون رفعهما. اعصر شفرتي كتفك نحو عمودك الفقري. ركز على عضلات أسفل ظهرك.';

  @override
  String get desc_scapularstabilityutinhibition_ex =>
      'قف مستقيماً. هز كتفيك برفق نحو أذنيك، ثم ازفر وأنت تخفض كتفيك بعمق نحو الأرض. أرخِ التوتر في العضلة شبه المنحرفة العليا واضغط عضلات ظهرك.';

  @override
  String get desc_scapularstabilityutactivation_ex =>
      'قف مستقيماً وظهر يديك للأمام. هز كتفيك نحو أذنيك لأعلى ما يمكن. توقف قليلاً لتشعر بالانقباض، ثم استرخ ببطء وعد للبداية.';

  @override
  String get desc_proneii_ex =>
      'استلقِ على وجهك ومد ذراعيك فوق رأسك لتشكيل رقم \'11\'. أرح جبهتك على الأرض. ازفر وارفع كلا الذراعين. حافظ على كتفيك من الارتفاع بسحب شفرتي الكتف لأسفل.';

  @override
  String get desc_pronet_ex =>
      'استلقِ على وجهك ومد ذراعيك إلى الجانبين لتشكيل حرف \'T\'. ازفر وارفع كلا الذراعين. اعصر عضلات منتصف ظهرك دون رفع كتفيك.';

  @override
  String get desc_pronew_ex =>
      'استلقِ على وجهك واثنِ مرفقيك لتشكيل حرف \'W\'. ازفر وارفع كلا الذراعين. اسحب شفرتي كتفك لأسفل نحو أسفل عمودك الفقري.';

  @override
  String get desc_proney_ex =>
      'استلقِ على وجهك ومد ذراعيك قطرياً فوق رأسك لتشكيل حرف \'Y\'. ازفر وارفع كلا الذراعين. اسحب شفرتي كتفك لأسفل لمنع الارتفاع.';

  @override
  String get desc_foamhipflexkneeflex_ex =>
      'استلقِ على ظهرك مع أسطوانة تحت وركيك. استنشق مع ثني الركبتين. مع الزفير، أنزل قدماً واحدة برفق للأرض مع سحب الركبة الأخرى لصدرك.';

  @override
  String get desc_foam_hipflexkneeext_ex =>
      'استلقِ على ظهرك مع أسطوانة تحت وركيك. استنشق مع مد القدمين للسقف، وازفر مع الخفض والرفع. اثنِ ركبة واحدة لصدرك، ومد الأخرى مستقيمة للأرض.';

  @override
  String get desc_hipflexor_st =>
      'ابدأ بوضعية نصف ركوع. تأكد من عدم انهيار ركبتك للداخل. بجذع مستقيم، اثنِ ركبتك الأمامية لدفع الحوض للأمام. شد بطنك ومل بجذعك للخلف قليلاً.';

  @override
  String get desc_foam_hipflexstre_ex =>
      'استلقِ على ظهرك مع الأسطوانة تحت العجز. عانق ركبة واحدة لصدرك. مد الساق الأخرى مستقيمة وأرخها نحو الأرض.';

  @override
  String get desc_foam_hiprfstre_ex =>
      'ابدأ بوضعية اندفاع مع ركبة واحدة على الأرض (استخدم وسادة). بجذع مستقيم، ادفع حوضك للأمام برفق. امسك قدم ساقك الخلفية واسحبها نحو أردافك.';

  @override
  String get desc_hipadductorbridgeball_ex =>
      'استلقِ على ظهرك مع ثني الركبتين وضع كرة بينهما. اعصر الكرة بقوة بفخذيك الداخليين مع رفع وركيك.';

  @override
  String get desc_hipadductorsideplanklv1_ex =>
      'استلقِ على جانبك مع كاحلك العلوي على مقعد. ارفع وركيك باستخدام قوة الفخذ الداخلي لساقك العليا. اترك الساق السفلى على الأرض.';

  @override
  String get desc_hipadductorsideplanklv2_ex =>
      'استلقِ على جانبك مع كاحلك العلوي على مقعد. ارفع وركيك وارفع ساقك السفلى من الأرض مع ثنيها وسحبها نحو الساق العليا.';

  @override
  String get desc_hipadductorsidelegraise_ex =>
      'استلقِ على جانبك. اثنِ ركبتك العليا وضع قدمك على الأرض. أبقِ ساقك السفلى مستقيمة وارفعها نحو السقف.';

  @override
  String get desc_foam_hipcircle_ex =>
      'استلقِ على ظهرك مع أسطوانة تحت العجز ومد ساقيك للسقف. بأصابع ممدودة، ارسم دوائر كبيرة بساقيك.';

  @override
  String get desc_foam_hiprela =>
      'استلقِ على ظهرك مع أسطوانة تحت وركيك. مع ثني الركبتين، أرجح ساقيك ببطء من جانب لآخر. تنفس بعمق.';

  @override
  String get desc_pelvicanteriortilt_ex =>
      'استلقِ على ظهرك مع ثني الركبتين. استنشق وقوس أسفل ظهرك برفق، رافعاً إياه عن الأرض.';

  @override
  String get desc_foam_hiponecircle_ex =>
      'استلقِ على ظهرك مع أسطوانة تحت وركيك. مد ساقاً على الأرض، وارفع الأخرى للسقف وارسم دائرة في الهواء.';

  @override
  String get desc_pelvicposteiortilt_ex =>
      'استلقِ على ظهرك مع ثني الركبتين. ازفر وشد أسفل بطنك، ساحباً سرتك نحو الأرض لضغط أسفل ظهرك عليها.';

  @override
  String get desc_adductfrogleg_st =>
      'ابدأ على يديك وركبتيك وباعد ركبتيك قدر الإمكان. ادفع وركيك برفق للخلف نحو كعبيك.';

  @override
  String get desc_adductbackward_st =>
      'ابدأ على يديك وركبتيك بركب واسعة. مد الساق التي تريد إطالتها للجانب. ادفع للأرض واجلس بوركيك للخلف.';

  @override
  String get desc_foam_hipadduct_ex =>
      'استلقِ على ظهرك مع أسطوانة تحت وركيك. باعد ركبتيك للجانبين. ازفر وقرب ركبتيك ببطء باستخدام فخذيك الداخليين.';

  @override
  String get desc_latstretchquadruped_ex =>
      'ابدأ على يديك وركبتيك. أنزل وركيك ببطء نحو كعبيك مع مد ذراعيك للأمام. اضغط بصدرك نحو الأرض.';

  @override
  String get desc_scapularretraction_ex =>
      'قف مستقيماً بذراعين مثنيين. اسحب مرفقيك للخلف لعصر شفرتي كتفك بقوة نحو عمودك الفقري.';

  @override
  String get desc_quadrupedchin_ex =>
      'وضعية أربع قوائم. أدخل ذقنك برفق نحو رقبتك كما لو كنت تصنع \'ذقناً مزدوجاً\'. حافظ على استقامة رأسك.';

  @override
  String get desc_quadbackward_ex =>
      'وضعية أربع قوائم. ادفع الأرض وحرك وركيك ببطء للخلف نحو كعبيك. حافظ على عمود فقري محايد.';

  @override
  String get desc_quadrupedheadrot_ex =>
      'وضعية أربع قوائم. حافظ على استقامة عمودك الفقري. أدر رأسك ببطء لتنظر فوق كتفك.';

  @override
  String get desc_catcamel_ex =>
      'وضعية أربع قوائم. قوس ظهرك، رافعاً عمودك الفقري للسقف (قطة). ثم اخفض سرتك للأرض وانظر للأمام (بقرة).';

  @override
  String get desc_quadforward_ex =>
      'وضعية أربع قوائم. ادعم وزنك وحول جسمك ببطء للأمام حتى تتجاوز أكتافك معصميك.';

  @override
  String get desc_supineelechinrot_ex =>
      'استلقِ على ظهرك. أدخل ذقنك. مع الحفاظ على الوضع، أدر رأسك ببطء من جانب لآخر.';

  @override
  String get desc_supinechinele_ex =>
      'استلقِ على ظهرك. انظر للسقف وأدخل ذقنك (\'ذقن مزدوج\'). لا ترفع رأسك.';

  @override
  String get desc_supine_headrot_ex =>
      'استلقِ على ظهرك. أدخل ذقنك وأدر رأسك ببطء من جانب لآخر. لا ترفع ذقنك.';

  @override
  String get desc_supinechin_ex =>
      'استلقِ على ظهرك. انظر للسقف وأدخل ذقنك لمحاذاة عنقك. أبقِ رأسك على الأرض.';

  @override
  String get desc_supine_headelechin_ex =>
      'استلقِ على ظهرك وارفع رأسك قليلاً. انظر لركبتيك وأدخل ذقنك. مد يديك نحو قدميك.';

  @override
  String get desc_rhomboidstretchquadruped_ex =>
      'وضعية أربع قوائم. مد ذراعاً بعمق تحت الإبط المقابل، راحة اليد لأعلى. اشعر بالإطالة.';

  @override
  String get desc_gluteusmaxfroglift_ex =>
      'استلقِ على ظهرك، باطن القدمين متلامسان (ضفدع). ارفع وركيك للسقف بالضغط بحواف قدميك.';

  @override
  String get desc_gluteusmaxdfkneflexleglift_ex =>
      'استلقِ على بطنك. اثنِ ركبة واحدة 90 درجة. ارفع فخذك عن الأرض بدفع قدمك للسقف.';

  @override
  String get desc_gluteusmaxdfkneextleglift_ex =>
      'استلقِ على بطنك. ركبة مستقيمة، أصابع القدم نحو الساق. ارفع ساقك للسقف بقوة المؤخرة.';

  @override
  String get desc_gluteusmaxpfkneflexleglift_ex =>
      'استلقِ على بطنك. ركبة مثنية 90 درجة، أصابع للسقف. ارفع فخذك بقوة المؤخرة.';

  @override
  String get desc_gluteusmaxopfkneextleglift_ex =>
      'استلقِ على بطنك. ركبة مستقيمة، أصابع للسقف. ارفع ساقك للسقف بقوة المؤخرة.';

  @override
  String get desc_gluteusmaxstandleglift_ex =>
      'قف بمواجهة جدار. ركبة مثنية 90 درجة، ارفع ساقك للخلف بقوة المؤخرة. حافظ على استقرارك.';

  @override
  String get desc_sitkneeupdown_ex =>
      'اجلس، ساق مستقيمة. قم بنبضات قصيرة للأعلى والأسفل بساقك.';

  @override
  String get desc_sitkneeextband_ex =>
      'اجلس، شريط حول الكاحل. مد ركبتك ببطء بقوة الفخذ.';

  @override
  String get desc_bridgekneeext_ex =>
      'استلقِ على ظهرك، ركبة مثنية، ساق ممدودة. ارفع الساق الممدودة للسقف واخفضها.';

  @override
  String get desc_bridgekneeext_exhold =>
      'استلقِ على ظهرك، ركبة مثنية. مد الساق الأخرى وارفع وركيك قليلاً. اثبت.';

  @override
  String get desc_bridgekneeextcircle_ex =>
      'استلقِ على ظهرك، ركبة مثنية. ارفع وركيك والساق الممدودة. ارسم دوائر صغيرة بساقك.';

  @override
  String get desc_towelkneeext_exhold =>
      'اجلس، منشفة ملفوفة تحت الركبة. اضغط الركبة لأسفل في المنشفة بقوة الفخذ.';

  @override
  String get desc_foamkneeext_exhold =>
      'اجلس، أسطوانة تحت الركبة. مد ساقك لرفع كعبك عن الأرض. اثبت.';

  @override
  String get desc_deadliftwallsingleleg_ex =>
      'قف جانباً لجدار. انحنِ بجذعك للأمام مع مد ساق واحدة للخلف. حافظ على خط مستقيم.';

  @override
  String get desc_deadliftsingleleg_ex =>
      'قف على ساق واحدة. انحنِ للأمام من الورك مع مد الساق الأخرى للخلف.';

  @override
  String get desc_deadliftsinglelegfixed_ex =>
      'قف، قدم واحدة مستندة خلفك. انحنِ بجذعك للأمام مع استقامة الظهر.';

  @override
  String get desc_deadbug_ex =>
      'استلقِ على ظهرك، أطرافك مرفوعة. مد ذراعاً وساقاً متقابلين نحو الأرض دون تقويس ظهرك.';

  @override
  String get desc_balldeadbug_ex =>
      'استلقِ على ظهرك، أمسك كرة بين يديك وركبتيك. مد أطرافاً متقابلة.';

  @override
  String get desc_deadbugcore_ex =>
      'استلقِ على ظهرك، ركبتان مثنيتان. ازفر، اضغط ظهرك للأرض. مد ساقيك وذراعيك. اثبت.';

  @override
  String get desc_ecalfraiseev_ex =>
      'قف. ارفع كعبيك مع الضغط على الحواف الخارجية للقدمين.';

  @override
  String get desc_incalfraise_ex =>
      'قف. ارفع كعبيك مع الضغط نحو الداخل (باطن القدمين متواجهان).';

  @override
  String get desc_calrasie_ex =>
      'قف. ارفع كعبيك عالياً بالضغط على أصابع القدم.';

  @override
  String get desc_kneeflecalfraise_ex =>
      'قف، ركبتان مثنيتان قليلاً. ارفع كعبيك مع الحفاظ على الثني.';

  @override
  String get desc_heelraiseball_ex =>
      'قف، كرة بين الكعبين. اعصر الكرة وارفع كعبيك.';

  @override
  String get desc_obliquelunge_ex =>
      'قف. ارجع خطوة للخلف بشكل قطري (انحناء). حافظ على اتجاه الحوض.';

  @override
  String get desc_reverselunge_ex =>
      'قف. ارجع خطوة كبيرة للخلف واخفض جسمك. عد للوقوف.';

  @override
  String get desc_minilunge_ex =>
      'قف، قدمان متباعدتان. اثنِ ركبتيك قليلاً (اندفاع صغير).';

  @override
  String get desc_sidelunge_ex =>
      'قف. خذ خطوة واسعة للجانب واجلس على تلك الساق. الساق الأخرى مستقيمة.';

  @override
  String get desc_forwardlunge_ex =>
      'قف. تقدم للأمام واخفض جسمك. ادفع بكعبك الأمامي للعودة.';

  @override
  String get desc_lungetwistbackward_ex =>
      'اندفاع للخلف. لف جذعك نحو الساق الأمامية.';

  @override
  String get desc_lungetwistforward_ex =>
      'اندفاع للأمام. لف جذعك نحو الساق الأمامية.';

  @override
  String get desc_neckstretcharmopen_ex =>
      'اجلس أو قف. مد ذراعاً للجانب. أمل رأسك للكتف المعاكس.';

  @override
  String get desc_necktractionocciput_ex =>
      'يدان خلف الرأس. اسحب رأسك برفق للأعلى مع إدخال الذقن.';

  @override
  String get desc_neckisometriclateral_ex =>
      'ادفع رأسك ضد يدك الجانبية، قاوم دون حركة.';

  @override
  String get desc_neckisometricextension_ex =>
      'ادفع مؤخرة رأسك ضد يديك، قاوم دون حركة.';

  @override
  String get desc_neckisometricrotation_ex =>
      'حاول تدوير رأسك ضد يدك المقاومة.';

  @override
  String get desc_necktractionchin_ex =>
      'قبضات تحت الذقن. ادفع الذقن برفق للأعلى.';

  @override
  String get desc_neckextensionrange_ex =>
      'يدان على الصدر. أمل رأسك للخلف ببطء.';

  @override
  String get desc_neckrotationrange_ex => 'أدر رأسك ببطء لجانب ثم للآخر.';

  @override
  String get desc_monsterwalkside_ex =>
      'وضعية قرفصاء مع شريط. امشِ جانبيًا مع الحفاظ على التوتر.';

  @override
  String get desc_monsterwalkforward_ex =>
      'وضعية قرفصاء مع شريط. امشِ للأمام قطرياً.';

  @override
  String get desc_monsterwalkstationaryforward_ex =>
      'قرفصاء مع شريط. قدم للأمام ثم عد.';

  @override
  String get desc_ankleeversionseatedband_ex =>
      'جالس، شريط بالقدم. ادفع القدم للخارج ضد المقاومة.';

  @override
  String get desc_ankleinversionseatedband_ex =>
      'جالس، شريط بالقدم. لف باطن القدم للداخل.';

  @override
  String get desc_anklemobilitywriting_ex =>
      'اكتب الحروف في الهواء بإصبع قدمك الكبير.';

  @override
  String get desc_anklemobilitybandlunge_ex =>
      'اندفاع مع شريط يسحب الكاحل للخلف. حرك الركبة للأمام.';

  @override
  String get desc_anklemobilityplantarflexionband_ex =>
      'جالس، وجّه القدم لأسفل ضد الشريط.';

  @override
  String get desc_anklemobilitystandingdorsiflexionband_ex =>
      'اندفاع مع شريط يسحب الكاحل. حرك الركبة للأمام.';

  @override
  String get desc_anklemobilityseateddorsiflexionband_ex =>
      'جالس، اسحب الأصابع نحو الساق ضد الشريط.';

  @override
  String get desc_footmuscle_rel => 'دحرج باطن القدم على أداة تدليك.';

  @override
  String get desc_seatbandrow_ex =>
      'جالس أو واقف. اسحب الشريط للخلف مع عصر الكتفين.';

  @override
  String get desc_bandhight_ex =>
      'أذرع للأعلى مع شريط. باعد الذراعين للجانبين.';

  @override
  String get desc_bandpullquadruped_ex =>
      'أربع قوائم. اسحب الشريط بذراع واحدة نحو الورك.';

  @override
  String get desc_bandpulltrunkextension_ex =>
      'واقف. استقم بجذعك ضد مقاومة الشريط.';

  @override
  String get desc_bandpulltrunkrotation_ex =>
      'واقف جانبيًا. اسحب الشريط قطرياً لأعلى مع تدوير الجذع.';

  @override
  String get desc_bandpullapart_ex =>
      'أذرع للأمام. باعد الشريط أفقياً وقطرياً.';

  @override
  String get desc_bandpullstandingrow1_ex =>
      'واقف منحني. اسحب الشريط للوركين (تجديف).';

  @override
  String get desc_bandpullstandingrow2_ex =>
      'واقف. اسحب الشريط للخلف، مرفقان قريبان.';

  @override
  String get desc_bandpullfacepull_ex =>
      'اسحب الشريط نحو الوجه، مرفقان مرتفعان.';

  @override
  String get desc_briddog_ex => 'أربع قوائم. مد ذراعاً وساقاً متقابلين.';

  @override
  String get desc_wallarmelev_ex =>
      'ظهر للحائط. زلق الذراعين على الحائط للأعلى.';

  @override
  String get desc_wallarmelevheadrot_ex =>
      'ظهر للحائط. ارفع ذراعاً وأدر الرأس ليدك.';

  @override
  String get desc_wallarmelevchinin_ex =>
      'ظهر للحائط، ذقن للداخل. ارفع ذراعاً.';

  @override
  String get desc_wallfacingpushheadrot_ex =>
      'وجه للحائط، أذرع للأعلى. أدر الرأس.';

  @override
  String get desc_wallsilde_ex => 'وجه للحائط. زلق الساعدين للأعلى.';

  @override
  String get desc_bridgewband_ex => 'جسر مع شريط على الوركين.';

  @override
  String get desc_bridgewball_ex => 'جسر مع كرة بين الركبتين.';

  @override
  String get desc_bridgeoneleglift_ex => 'جسر بساق واحدة.';

  @override
  String get desc_bridge_ex => 'رفع الحوض الكلاسيكي.';

  @override
  String get desc_antscalene_st =>
      'يدان على الترقوة. أدر الرأس وانظر للأعلى عكسياً.';

  @override
  String get desc_midscalene_st => 'يدان على الترقوة. أمل الرأس للجانب.';

  @override
  String get desc_postscalene_st =>
      'يدان على الترقوة. أدر الرأس نحو إبط نفس الجانب.';

  @override
  String get desc_sideplank_ex => 'بلانك جانبي على الساعد.';

  @override
  String get desc_sideplankkneebenthalf_ex => 'بلانك جانبي ركبتان مثنيتان.';

  @override
  String get desc_sideplankkneeextendedhalf_ex => 'بلانك جانبي ساقان ممدودتان.';

  @override
  String get desc_sideplankkneeextendedarmextended_ex =>
      'بلانك جانبي ذراع مرفوعة.';

  @override
  String get desc_flexuppertrapezius_st =>
      'جالس، يد تحت الكرسي. اسحب الرأس للكتف المعاكس.';

  @override
  String get desc_sideuppertrapezius_st =>
      'جالس، يد تحت الكرسي. أمل الرأس للجانب المعاكس.';

  @override
  String get desc_superman_ex => 'على البطن. ارفع الأذرع والسيقان معاً.';

  @override
  String get desc_supermanoneleglift_ex =>
      'على البطن. ارفع ذراع وساق متقابلين.';

  @override
  String get desc_ballwsquat_ex => 'قرفصاء مع كرة بين الركبتين.';

  @override
  String get desc_squat_ex => 'قرفصاء كلاسيكية.';

  @override
  String get desc_widesquat_ex => 'قرفصاء واسعة (سومو).';

  @override
  String get desc_minisquat_ex => 'قرفصاء صغيرة (45 درجة).';

  @override
  String get desc_smosquat_ex => 'قرفصاء سومو عميقة.';

  @override
  String get desc_dumbellsquat_ex => 'قرفصاء مع دمبل.';

  @override
  String get desc_squatonelegfixedquadriceps_ex =>
      'قرفصاء بلغارية (تركيز فخذ أمامي).';

  @override
  String get desc_squatonelegfixedglute_ex => 'قرفصاء بلغارية (تركيز أرداف).';

  @override
  String get desc_achillesstretchwall_ex =>
      'اندفاع أمام الحائط. أطل وتر العرقوب.';

  @override
  String get desc_serratusanteriorpushpluselbow_ex =>
      'أربع قوائم على المرفقين. كور أعلى الظهر.';

  @override
  String get desc_serratusanteriorpushplus_ex =>
      'أربع قوائم أذرع مستقيمة. ادفع الأرض لتباعد الكتفين.';

  @override
  String get desc_serratusanteriorsupinepushplusband_ex =>
      'على الظهر مع شريط. ادفع القبضات للسقف.';

  @override
  String get desc_serratusanteriorsupinepushplus_ex =>
      'على الظهر. ادفع الذراعين للسقف.';

  @override
  String get desc_serratusanteriorstandingpushplusband_ex =>
      'واقف مع شريط. ادفع الذراعين للأمام.';

  @override
  String get desc_shouldermoflexion_ex => 'واقف. ارفع الذراعين للأمام وللأعلى.';

  @override
  String get desc_shouldermoabduction_ex => 'واقف. ارفع الذراعين جانبيًا.';

  @override
  String get desc_shouldermoir_ex => 'يدان خلف الظهر بمنشفة. انزلاق أعلى/أسفل.';

  @override
  String get desc_shouldermoext_ex =>
      'جانبي للحائط، ذراع خلفي للحائط. قم بقرفصاء.';

  @override
  String get desc_chinsidelying_ex =>
      'مستلقٍ جانبيًا. أدخل الذقن وأمل الرأس للخلف.';

  @override
  String get desc_piriformis_st => 'على الظهر، كاحل على ركبة. اسحب الساق نحوك.';

  @override
  String get desc_iliopsoasstandingbandpull_ex =>
      'واقف، شريط بالقدمين. ارفع ركبة.';

  @override
  String get desc_iliopsoaskettlebelllift_ex =>
      'واقف، قدم في كيتل بيل. ارفع الركبة.';

  @override
  String get desc_iliopsoassupinelegraise_ex =>
      'على الظهر. ارفع الساقين مستقيمتين.';

  @override
  String get desc_iliopsoasseatedbandpull_ex =>
      'جالس، شريط بالقدمين. اسحب ركبة.';

  @override
  String get desc_iliopsoasseatedabdbandpull_ex =>
      'جالس. اسحب ركبة مع فتحها للجانب.';

  @override
  String get desc_jumpwsoft_ex => 'قفز مع هبوط ناعم.';

  @override
  String get desc_calfstretchstairs_ex => 'كعوب في الهواء على درجة سلم.';

  @override
  String get desc_calfstretchkneeflexion_st =>
      'أمام حائط، ركبتان مثنيتان. إطالة النعلي.';

  @override
  String get desc_calfstretchbandpull_ex => 'جالس، اسحب القدم بشريط.';

  @override
  String get desc_calfstretchwall_ex => 'أمام حائط، اندفاع. إطالة السمانة.';

  @override
  String get desc_calfstretchtowel_st => 'جالس، اسحب القدم بمنشفة.';

  @override
  String get desc_gmedkneeflexlegup_ex =>
      'على الجانب، ركبتان مثنيتان. ارفع الساق.';

  @override
  String get desc_gmedkneeextlegup_ex => 'على الجانب، ساق ممدودة. ارفع الساق.';

  @override
  String get desc_gmedbandflexlegup_ex =>
      'على الجانب، ركبتان مثنيتان وشريط. ارفع الساق.';

  @override
  String get desc_gmedbandextlegup_ex =>
      'على الجانب، ساق ممدودة وشريط. ارفع الساق.';

  @override
  String get desc_gmedwall_ex => 'اندفاع جانبي وحائط. ادفع الركبة للحائط.';

  @override
  String get desc_gmedbridge_ex => 'جسر مع شريط حول الركبتين.';

  @override
  String get desc_gmedbandstand_ex =>
      'واقف، شريط بالركبتين. ادفع الركبتين للخارج.';

  @override
  String get desc_kettleswing_ex => 'أرجحة كيتل بيل.';

  @override
  String get desc_kettlesquat_ex => 'قرفصاء كيتل بيل.';

  @override
  String get desc_clamshell_ex =>
      'على الجانب، ركبتان مثنيتان. افتح الركبة (صدفة).';

  @override
  String get desc_clamshellband_ex => 'صدفة مع شريط.';

  @override
  String get desc_chintuckseated_ex => 'جالس. أدخل الذقن.';

  @override
  String get desc_chintuckplank_ex => 'في بلانك. أدخل الذقن.';

  @override
  String get desc_shortfoot_ex =>
      'قدم على الأرض. قرب الأصابع والكعب دون ثني الأصابع.';

  @override
  String get desc_footsciss_ex => 'ارفع الإبهام / ارفع باقي الأصابع.';

  @override
  String get desc_flatfootexercisebandgrab_ex => 'أمسك الشريط بالإبهام.';

  @override
  String get desc_flatfootexercisebandrockpaperscissors_ex =>
      'ارفع الأصابع ضد الشريط.';

  @override
  String get desc_flatfootexercisetowelgrab_ex => 'أمسك منشفة بأصابع القدم.';

  @override
  String get desc_onelegflatfootshortfoot_ex =>
      'وقوف على قدم واحدة. تمرين القدم القصيرة.';

  @override
  String get desc_plank_ex => 'بلانك كلاسيكي.';

  @override
  String get desc_plankhalf_ex => 'بلانك على الركبتين.';

  @override
  String get desc_plankhalfkneebent_ex => 'بلانك ركبتين مثنيتين.';

  @override
  String get desc_hamstringstretchfigure4_st => 'إطالة فخذ خلفي شكل 4.';

  @override
  String get desc_hamstringstretchtowel_st =>
      'على الظهر، اسحب الساق الممدودة بمنشفة.';

  @override
  String get desc_hamstringstandingkneeflexion_ex =>
      'واقف، اثنِ الركبة الخلفية بشريط.';

  @override
  String get desc_hamstringpronekneeflexion_ex =>
      'على البطن، اثنِ الركبة بشريط.';

  @override
  String get desc_supinelumbarkneepull_ex => 'على الظهر، ركبتين للصدر.';

  @override
  String get desc_lumbarextensionhandwalk_ex => 'على البطن. امشِ باليدين.';

  @override
  String get desc_lumbarextensionsphinx_ex => 'وضعية أبو الهول.';

  @override
  String get desc_lumbarextensionchin_ex => 'على البطن، يدين تحت الذقن.';

  @override
  String get desc_lumbarextensionelbowextension_ex => 'كوبرا (أذرع ممدودة).';

  @override
  String get desc_rotatorcuff90abductionexternalrotation_ex =>
      'دوران خارجي كتف ذراع 90 درجة.';

  @override
  String get desc_rotatorcuff90abductioninternalrotation_ex =>
      'دوران داخلي كتف ذراع 90 درجة.';

  @override
  String get desc_rotatorcuffexternalrotation_ex =>
      'دوران خارجي كتف مرفق للجسم.';

  @override
  String get desc_rotatorcuffinternalrotation_ex =>
      'دوران داخلي كتف مرفق للجسم.';

  @override
  String get desc_rotatorcuffserratusinfraspinatus_ex =>
      'حركات ذراع بشريط (منشارية/تحت شوكية).';

  @override
  String get desc_suboccipitalreleasefinger_rel =>
      'تدليك قاعدة الجمجمة بالأصابع.';

  @override
  String get desc_suboccipitalreleasefoamroller_rel =>
      'تدليك قاعدة الجمجمة بأسطوانة.';

  @override
  String get desc_scm_st => 'إطالة عضلة العنق (SCM).';

  @override
  String get desc_thoracicmobilityflexion_ex => 'جالس، كور الظهر أذرع للأمام.';

  @override
  String get desc_thoracicmobilityelbowflexionextension_ex =>
      'جالس، يدين خلف الرأس. افتح/أغلق.';

  @override
  String get desc_thoracicmobilityarmextensionextension_ex =>
      'جالس، افتح الأذرع والصدر.';

  @override
  String get desc_foamthoracicext_ex => 'تمديد ظهر على أسطوانة.';

  @override
  String get desc_thoracicrotationquadruped_ex =>
      'أربع قوائم، يد خلف الرأس. دور.';

  @override
  String get desc_thoracicmoseatopen_ex => 'جالس، افتح ذراعاً للخلف.';

  @override
  String get desc_thoracicmoseatarmopen_ex => 'جالس أذرع للأمام. دور الجذع.';

  @override
  String get desc_thoracicmoseated_ex => 'جالس يدين خلف الرأس. دور الجذع.';

  @override
  String get desc_thoracicrotarmopenquadruped_ex =>
      'أربع قوائم. ارفع ذراعاً للسقف.';

  @override
  String get desc_thoracicrotationfoamroller_ex =>
      'على الجانب، ركبة على أسطوانة. افتح الذراع.';

  @override
  String get desc_hiphingeballpushup_ex => 'جالس على كرة. مل بجذعك للأمام.';

  @override
  String get desc_hiphingefoamroller_ex =>
      'واقف بأسطوانة. مل بجذعك (مفصلة ورك).';

  @override
  String get desc_golflungetrunkrotation_ex => 'اندفاع بدمبل. دوران جذع.';

  @override
  String get desc_golfbandtrunkrotation_ex => 'اندفاع بشريط. دوران جذع.';

  @override
  String get desc_golfholdingbandtrunkrotation_ex => 'واقف بشريط. دوران جذع.';

  @override
  String get desc_golfswing_ex => 'أرجحة جولف بشريط.';

  @override
  String get desc_golfforwardmoveswing_ex => 'أرجحة مع خطوة للأمام.';

  @override
  String get desc_golfsidemovetrunkrotation_ex => 'خطوة جانبية ودوران جذع.';

  @override
  String get desc_golfstatictrunkrotation_ex => 'دوران جذع ثابت.';

  @override
  String get desc_golftrunkrotationstabilization_ex =>
      'جسر على كرة مع دوران أذرع.';

  @override
  String get desc_golftrunkstabilization_ex => 'جسر على كرة أذرع ممدودة.';

  @override
  String get desc_golffoamrollertrunkrotation_ex =>
      'اندفاع بأسطوانة. دوران جذع.';

  @override
  String get desc_lungejack_ex => 'اندفاع قفز مع صفقة.';

  @override
  String get desc_mountainclimber_ex => 'متسلق الجبال.';

  @override
  String get desc_torsotwist_ex => 'دوران الجذع وقوفاً.';

  @override
  String get desc_bicyclecrunch_ex => 'بطن دراجة.';

  @override
  String get desc_skaterhops_ex => 'قفزات المتزلج.';

  @override
  String get desc_stancejack_ex => 'قفز مباعد لمس أرض.';

  @override
  String get desc_slowburpee_ex => 'بيربي بطيء.';

  @override
  String get desc_sidelegraise_ex => 'رفع ساق جانبي وقوفاً.';

  @override
  String get desc_jumpingjack_ex => 'قفز الرافعات (Jumping Jack).';

  @override
  String get desc_walkinginplace_ex => 'مشي في المكان.';

  @override
  String get desc_jumpinplace_ex => 'قفز في المكان.';

  @override
  String get desc_jumpfrontarm_ex => 'قفز أذرع أمامية.';

  @override
  String get desc_fastfeet_ex => 'أقدام سريعة.';

  @override
  String get desc_flyjack_ex => 'قفز أذرع مفتوحة.';

  @override
  String get desc_plankleglift_ex => 'بلانك مع رفع ساق.';

  @override
  String get desc_highkneejack_ex => 'ركب عالية مع صفقة.';

  @override
  String get desc_restcardiorunning_ex => 'جري خفيف (راحة نشطة).';

  @override
  String get desc_crossovertoetouch_ex => 'لمس إصبع متقاطع.';

  @override
  String get desc_trunkkick_ex => 'ركلة جذع عالية.';

  @override
  String get desc_trunkflex_ex => 'ثني جانبي للجذع.';

  @override
  String get cat_core => 'استقرار الجذع';

  @override
  String get cat_chin_tuck => 'إدخال الذقن';

  @override
  String get cat_neck => 'تمارين الرقبة';

  @override
  String get cat_chest_stretch => 'إطالة الصدر';

  @override
  String get cat_thoracic_mobility => 'حركية الصدر';

  @override
  String get cat_shoulder_stability => 'استقرار الكتف';

  @override
  String get cat_band_pull => 'سحب الشريط';

  @override
  String get cat_lumbar_flexion => 'انثناء قطني';

  @override
  String get cat_lumbar_extension => 'تمديد قطني';

  @override
  String get cat_lower_body_stretch => 'إطالة أسفل الجسم';

  @override
  String get cat_hip_flexion => 'انثناء الورك';

  @override
  String get cat_hip_adduction => 'تقريب الورك';

  @override
  String get cat_quadriceps => 'الفخذ الأمامية';

  @override
  String get cat_iliopsoas => 'الحرقفية القطنية';

  @override
  String get cat_gluteus_maximus => 'الألوية الكبرى';

  @override
  String get cat_gluteus_medius => 'الألوية الوسطى';

  @override
  String get cat_ankle_foot => 'كاحل/قدم';

  @override
  String get cat_flat_foot => 'قدم مسطحة';

  @override
  String get cat_quadruped => 'أربع قوائم';

  @override
  String get cat_bridge => 'جسر';

  @override
  String get cat_clamshell => 'صدفة';

  @override
  String get cat_plank => 'بلانك';

  @override
  String get cat_lunge => 'اندفاع';

  @override
  String get cat_squat => 'قرفصاء';

  @override
  String get cat_deadlift => 'رفعة ميتة';

  @override
  String get cat_hip_hinge => 'مفصلة الورك';

  @override
  String get cat_monster_walk => 'مشية الوحش';

  @override
  String get cat_kettlebell => 'كيتل بيل';

  @override
  String get cat_wall_exercise => 'تمارين الحائط';

  @override
  String get cat_diet_short_term => 'حمية قصيرة المدى';

  @override
  String get ex_hip_hinge_foamroller => 'مفصلة الورك (أسطوانة)';

  @override
  String get ex_hip_hinge_ball_pushup => 'مفصلة الورك (كرة)';

  @override
  String get ex_kettlebell_swing => 'أرجحة كيتل بيل';

  @override
  String get ex_deadlift_single_leg => 'رفعة ميتة ساق واحدة';

  @override
  String get ex_deadlift_wall_single_leg => 'رفعة ميتة ساق واحدة (حائط)';

  @override
  String get ex_deadlift_single_leg_fixed => 'رفعة ميتة ساق واحدة (ثابت)';

  @override
  String get ex_thoracic_rot_quadruped => 'دوران صدري (4 قوائم)';

  @override
  String get ex_thoracic_rot_arm_open_quad => 'دوران صدري ذراع مفتوح';

  @override
  String get ex_thoracic_rot_foamroller => 'دوران صدري (أسطوانة)';

  @override
  String get ex_thoracic_rot_seated => 'دوران صدري (جالس)';

  @override
  String get ex_thoracic_rot_seat_open => 'دوران صدري (جالس مفتوح)';

  @override
  String get ex_thoracic_rot_seat_arm_open => 'دوران صدري ذراع مفتوح';

  @override
  String get ex_foam_thoracic_ext => 'تمديد صدري (أسطوانة)';

  @override
  String get ex_thoracic_mobility_flex => 'حركية صدرية (انثناء)';

  @override
  String get ex_thoracic_mobility_elbow_flex_ext => 'حركية صدرية (مرفقين)';

  @override
  String get ex_thoracic_mobility_arm_ext_ext => 'حركية صدرية (أذرع)';

  @override
  String get ex_band_pull_trunk_ext => 'سحب شريط (تمديد جذع)';

  @override
  String get ex_cat_camel => 'قطة-جمل';

  @override
  String get ex_supine_lumbar_knee_pull => 'انثناء قطني (سحب ركبة)';

  @override
  String get ex_pelvic_posterior_tilt => 'ميل حوض خلفي';

  @override
  String get ex_trunk_flex => 'ثني جذع جانبي';

  @override
  String get ex_crossover_toe_touch => 'لمس إصبع متقاطع';

  @override
  String get ex_foot_muscle_massage => 'تدليك عضلات القدم';

  @override
  String get ex_short_foot => 'تمرين القدم القصيرة';

  @override
  String get ex_one_leg_short_foot => 'قدم قصيرة ساق واحدة';

  @override
  String get ex_ankle_inversion_seated_band => 'قلب كاحل (جالس شريط)';

  @override
  String get ex_towel_grab => 'التقاط منشفة';

  @override
  String get ex_band_grab => 'التقاط شريط';

  @override
  String get ex_foot_rock_paper_scissors => 'قدم حجر-ورقة-مقص';

  @override
  String get ex_band_foot_rock_paper_scissors => 'قدم حجر-ورقة-مقص (شريط)';

  @override
  String get ex_clamshell => 'صدفة';

  @override
  String get ex_clamshell_band => 'صدفة (شريط)';

  @override
  String get ex_gmed_knee_flex_leg_up => 'ألوية وسطى ركبة مثنية';

  @override
  String get ex_gmed_band_flex_leg_up => 'ألوية وسطى مثنية (شريط)';

  @override
  String get ex_kettlebell_squat => 'قرفصاء كيتل بيل';

  @override
  String get ex_iliopsoas_standing_band_pull => 'سحب حرقفية واقف';

  @override
  String get ex_iliopsoas_kettlebell_lift => 'رفع حرقفية كيتل بيل';

  @override
  String get ex_iliopsoas_supine_leg_raise => 'رفع ساق مستلقي';

  @override
  String get ex_iliopsoas_seated_band_pull => 'سحب حرقفية جالس';

  @override
  String get ex_iliopsoas_seated_abd_band_pull => 'سحب حرقفية جالس متباعد';

  @override
  String get ex_foam_hip_flex_knee_flex => 'ثني ورك أسطوانة (ركبة مثنية)';

  @override
  String get ex_foam_hip_flex_knee_ext => 'ثني ورك أسطوانة (ركبة ممدودة)';

  @override
  String get ex_squat => 'قرفصاء';

  @override
  String get ex_wide_squat => 'قرفصاء واسعة';

  @override
  String get ex_mini_squat => 'قرفصاء صغيرة';

  @override
  String get ex_sumo_squat => 'قرفصاء سومو';

  @override
  String get ex_dumbbell_squat => 'قرفصاء دمبل';

  @override
  String get ex_ball_squat => 'قرفصاء كرة';

  @override
  String get ex_squat_one_leg_fixed_quad => 'قرفصاء ساق واحدة (فخذ)';

  @override
  String get ex_squat_one_leg_fixed_glute => 'قرفصاء ساق واحدة (أرداف)';

  @override
  String get ex_lumbar_ext_sphinx => 'تمديد قطني (أبو الهول)';

  @override
  String get ex_lumbar_ext_elbow_ext => 'تمديد قطني (مرفقين)';

  @override
  String get ex_lumbar_ext_hand_walk => 'تمديد قطني (مشي يدين)';

  @override
  String get ex_lumbar_ext_chin => 'تمديد قطني (ذقن)';

  @override
  String get ex_superman => 'سوبرمان';

  @override
  String get ex_superman_one_leg => 'سوبرمان (ساق واحدة)';

  @override
  String get ex_bird_dog => 'طائر-كلب';

  @override
  String get ex_pelvic_anterior_tilt => 'ميل حوض أمامي';

  @override
  String get ex_plank => 'بلانك';

  @override
  String get ex_plank_half => 'نصف بلانك';

  @override
  String get ex_plank_half_knee_bent => 'نصف بلانك ركبة مثنية';

  @override
  String get ex_side_plank => 'بلانك جانبي';

  @override
  String get ex_side_plank_knee_bent_half => 'بلانك جانبي ركبة مثنية';

  @override
  String get ex_side_plank_knee_ext_half => 'بلانك جانبي ساق ممدودة';

  @override
  String get ex_side_plank_knee_ext_arm_ext => 'بلانك جانبي ذراع مرفوعة';

  @override
  String get ex_bridge => 'جسر';

  @override
  String get ex_bridge_one_leg => 'جسر ساق واحدة';

  @override
  String get ex_bridge_band => 'جسر (شريط)';

  @override
  String get ex_bridge_ball => 'جسر (كرة)';

  @override
  String get ex_hip_adductor_bridge_ball => 'جسر مقربات (كرة)';

  @override
  String get ex_gmed_bridge => 'جسر ألوية وسطى';

  @override
  String get ex_bridge_knee_ext => 'جسر تمديد ركبة';

  @override
  String get ex_bridge_knee_ext_hold => 'جسر تمديد ركبة (ثبات)';

  @override
  String get ex_bridge_knee_ext_circle => 'جسر تمديد ركبة (دائرة)';

  @override
  String get ex_wall_slide => 'انزلاق حائط';

  @override
  String get ex_wall_arm_elev => 'رفع ذراع حائط';

  @override
  String get ex_wall_arm_elev_chin_in => 'رفع ذراع حائط (ذقن)';

  @override
  String get ex_wall_arm_elev_head_rot => 'رفع ذراع حائط (رأس)';

  @override
  String get ex_wall_head_rot => 'دوران رأس حائط';

  @override
  String get ex_gmed_wall => 'ألوية وسطى حائط';

  @override
  String get ex_calf_stretch_wall => 'إطالة سمانة حائط';

  @override
  String get ex_achilles_stretch_wall => 'إطالة أخيل حائط';

  @override
  String get ex_chest_stretch_wall => 'إطالة صدر حائط';

  @override
  String get ex_band_pull_apart => 'فتح شريط';

  @override
  String get ex_band_pull_standing_row_1 => 'تجديف واقف 1';

  @override
  String get ex_band_pull_standing_row_2 => 'تجديف واقف 2';

  @override
  String get ex_band_face_pull => 'سحب للوجه';

  @override
  String get ex_band_pull_trunk_rot => 'سحب شريط دوران جذع';

  @override
  String get ex_band_pull_quadruped => 'سحب شريط 4 قوائم';

  @override
  String get ex_ankle_eversion_seated_band => 'قلب كاحل للخارج (جالس)';

  @override
  String get ex_ankle_mobility_writing => 'حركية كاحل (كتابة)';

  @override
  String get ex_ankle_mobility_band_lunge => 'حركية كاحل (اندفاع)';

  @override
  String get ex_ankle_mobility_standing_dorsi_band => 'ثني ظهري واقف';

  @override
  String get ex_ankle_mobility_plantar_band => 'ثني أخمصي (شريط)';

  @override
  String get ex_in_calf_raise => 'رفع سمانة للداخل';

  @override
  String get ex_e_calf_raise_ev => 'رفع سمانة للخارج';

  @override
  String get ex_calf_stretch_knee_flex => 'إطالة سمانة (مثنية)';

  @override
  String get ex_calf_raise => 'رفع سمانة';

  @override
  String get ex_heel_raise_ball => 'رفع كعب (كرة)';

  @override
  String get ex_knee_flex_calf_raise => 'رفع سمانة ركبة مثنية';

  @override
  String get ex_monster_walk_side => 'مشية وحش جانبية';

  @override
  String get ex_monster_walk_forward => 'مشية وحش أمامية';

  @override
  String get ex_monster_walk_stationary_forward => 'مشية وحش ثابتة';

  @override
  String get ex_neck_iso_lateral => 'آيزو عنق جانبي';

  @override
  String get ex_neck_iso_extension => 'آيزو عنق تمديد';

  @override
  String get ex_neck_iso_rotation => 'آيزو عنق دوران';

  @override
  String get ex_neck_ext_range => 'نطاق تمديد عنق';

  @override
  String get ex_neck_rot_range => 'نطاق دوران عنق';

  @override
  String get ex_suboccipital_rel_finger => 'تحرير قذالي (أصابع)';

  @override
  String get ex_suboccipital_rel_foamroller => 'تحرير قذالي (أسطوانة)';

  @override
  String get ex_scm_stretch => 'إطالة القترائية';

  @override
  String get ex_levator_scap_stretch => 'إطالة رافعة الكتف';

  @override
  String get ex_upper_trap_stretch_front => 'إطالة شبه منحرفة (أمام)';

  @override
  String get ex_upper_trap_stretch_side => 'إطالة شبه منحرفة (جانب)';

  @override
  String get ex_mid_scalene_stretch => 'إطالة أخمعية وسطى';

  @override
  String get ex_post_scalene_stretch => 'إطالة أخمعية خلفية';

  @override
  String get ex_ant_scalene_stretch => 'إطالة أخمعية أمامية';

  @override
  String get ex_neck_stretch_arm_open => 'إطالة عنق ذراع مفتوح';

  @override
  String get ex_neck_traction_occiput => 'سحب عنق (قذالي)';

  @override
  String get ex_neck_traction_chin => 'سحب عنق (ذقن)';

  @override
  String get ex_mini_lunge => 'اندفاع صغير';

  @override
  String get ex_forward_lunge => 'اندفاع أمامي';

  @override
  String get ex_reverse_lunge => 'اندفاع خلفي';

  @override
  String get ex_side_lunge => 'اندفاع جانبي';

  @override
  String get ex_oblique_lunge => 'اندفاع مائل';

  @override
  String get ex_lunge_twist_forward => 'اندفاع دوران أمامي';

  @override
  String get ex_lunge_twist_backward => 'اندفاع دوران خلفي';

  @override
  String get ex_chest_stretch_lunge => 'إطالة صدر اندفاع';

  @override
  String get ex_glute_max_frog_lift => 'رفع ألوية ضفدع';

  @override
  String get ex_prone_leg_raise => 'رفع ساق منبطح';

  @override
  String get ex_glute_max_df_knee_flex_lift => 'رفع ألوية (مثني/مثني)';

  @override
  String get ex_glute_max_df_knee_ext_lift => 'رفع ألوية (مثني/ممدود)';

  @override
  String get ex_glute_max_pf_knee_flex_lift => 'رفع ألوية (ممدود/مثني)';

  @override
  String get ex_glute_max_pf_knee_ext_lift => 'رفع ألوية (ممدود/ممدود)';

  @override
  String get ex_glute_max_stand_lift => 'رفع ألوية واقف';

  @override
  String get ex_quad_forward => '4 قوائم للأمام';

  @override
  String get ex_quad_backward => '4 قوائم للخلف';

  @override
  String get ex_scap_mo_quad_backward => 'حركية كتف للخلف';

  @override
  String get ex_quadruped_chin => 'ذقن 4 قوائم';

  @override
  String get ex_quadruped_head_rot => 'دوران رأس 4 قوائم';

  @override
  String get ex_lat_stretch_quad => 'إطالة ظهرية (4 قوائم)';

  @override
  String get ex_rhomboid_stretch_quad => 'إطالة معينية';

  @override
  String get ex_cervical_retraction => 'رجوع عنقي';

  @override
  String get ex_supine_chin => 'ذقن مستلقي';

  @override
  String get ex_chin_tuck_seated => 'إدخال ذقن جالس';

  @override
  String get ex_chin_side_lying => 'إدخال ذقن جانبي';

  @override
  String get ex_chin_tuck_plank => 'إدخال ذقن بلانك';

  @override
  String get ex_supine_chin_elev => 'رفع ذقن مستلقي';

  @override
  String get ex_supine_head_elev_chin => 'رفع رأس وذقن';

  @override
  String get ex_deadbug_core => 'حشرة ميتة مركزة';

  @override
  String get ex_ball_deadbug => 'حشرة ميتة كرة';

  @override
  String get ex_deadbug => 'حشرة ميتة';

  @override
  String get ex_bicycle_crunch => 'بطن دراجة';

  @override
  String get ex_adductor_frog_stretch => 'إطالة مقربة ضفدع';

  @override
  String get ex_adductor_backward_stretch => 'إطالة مقربة خلفية';

  @override
  String get ex_hip_adductor_side_plank_1 => 'بلانك جانبي مقربة 1';

  @override
  String get ex_hip_adductor_side_plank_2 => 'بلانك جانبي مقربة 2';

  @override
  String get ex_hip_adductor_side_leg_raise => 'رفع ساق جانبي مقربة';

  @override
  String get ex_foam_hip_adduct_frog => 'أسطوانة مقربة ضفدع';

  @override
  String get ex_hip_flexor_stretch => 'إطالة مثنية ورك';

  @override
  String get ex_foam_hip_flex_stretch => 'إطالة ورك أسطوانة';

  @override
  String get ex_foam_hip_rf_stretch => 'إطالة فخذ أسطوانة';

  @override
  String get ex_chest_stretch_arm_lunge => 'إطالة صدر ذراع اندفاع';

  @override
  String get ex_piriformis_stretch => 'إطالة كمثرية';

  @override
  String get ex_foam_hip_relax => 'استرخاء ورك أسطوانة';

  @override
  String get ex_hamstring_stretch_figure4 => 'إطالة فخذ خلفي 4';

  @override
  String get ex_hamstring_stretch_towel => 'إطالة فخذ منشفة';

  @override
  String get ex_tfl_stretch => 'إطالة TFL';

  @override
  String get ex_tfl_roll_release => 'تحرير TFL';

  @override
  String get ex_calf_stretch_towel => 'إطالة سمانة منشفة';

  @override
  String get ex_calf_stretch_stairs => 'إطالة سمانة درج';

  @override
  String get ex_towel_knee_ext_hold => 'تمديد ركبة منشفة';

  @override
  String get ex_foam_knee_ext_hold => 'تمديد ركبة أسطوانة';

  @override
  String get ex_sit_knee_up_down => 'ركبة فوق تحت جالس';

  @override
  String get ex_sit_knee_ext => 'تمديد ركبة جالس';

  @override
  String get ex_sit_knee_ext_band => 'تمديد ركبة جالس (شريط)';

  @override
  String get ex_side_leg_raise => 'رفع ساق جانبي';

  @override
  String get ex_gmed_knee_ext_leg_up => 'رفع ساق ممدودة';

  @override
  String get ex_gmed_band_ext_leg_up => 'رفع ساق ممدودة (شريط)';

  @override
  String get ex_gmed_band_stand => 'ألوية وسطى واقف (شريط)';

  @override
  String get ex_rotator_ext_rot => 'كفة مدورة خارجية';

  @override
  String get ex_rotator_int_rot => 'كفة مدورة داخلية';

  @override
  String get ex_rotator_90abd_ext_rot => 'كفة 90 خارجية';

  @override
  String get ex_rotator_90abd_int_rot => 'كفة 90 داخلية';

  @override
  String get ex_rotator_serratus_infra => 'كفة منشارية/تحت شوكية';

  @override
  String get ex_scap_stabil_90t => 'استقرار كتف 90T';

  @override
  String get ex_scap_stabil_90w => 'استقرار كتف 90W';

  @override
  String get ex_scap_stabil_ut_inhibit => 'استقرار كتف استرخاء';

  @override
  String get ex_scap_stabil_ut_active => 'استقرار كتف نشط';

  @override
  String get ex_scap_retraction => 'رجوع كتف';

  @override
  String get ex_serratus_push_plus_elbow => 'دفع زائد مرفق';

  @override
  String get ex_serratus_push_plus => 'دفع زائد';

  @override
  String get ex_serratus_supine_push_plus_band => 'دفع زائد مستلقي (شريط)';

  @override
  String get ex_serratus_supine_push_plus => 'دفع زائد مستلقي';

  @override
  String get ex_serratus_stand_push_plus_band => 'دفع زائد واقف (شريط)';

  @override
  String get ex_prone_ii => 'منبطح II';

  @override
  String get ex_prone_t => 'منبطح T';

  @override
  String get ex_prone_w => 'منبطح W';

  @override
  String get ex_prone_y => 'منبطح Y';

  @override
  String get ex_shoulder_mo_flex => 'حركية كتف ثني';

  @override
  String get ex_shoulder_mo_abd => 'حركية كتف إبعاد';

  @override
  String get ex_shoulder_mo_ir => 'حركية كتف دوران داخلي';

  @override
  String get ex_shoulder_mo_ext => 'حركية كتف تمديد';

  @override
  String get ex_walking_in_place => 'مشي في المكان';

  @override
  String get ex_jump_in_place => 'قفز في المكان';

  @override
  String get ex_jump_front_arm => 'قفز ذراع أمامي';

  @override
  String get ex_slow_burpee => 'بيربي بطيء';

  @override
  String get ex_fly_jack => 'فلاي جاك';

  @override
  String get ex_mountain_climber => 'متسلق الجبال';

  @override
  String get ex_high_knee_jack => 'جاك ركبة عالية';

  @override
  String get ex_fast_feet => 'أقدام سريعة';

  @override
  String get ex_jumping_jack => 'قفز الرافعات';

  @override
  String get ex_plank_leg_lift => 'بلانك رفع ساق';

  @override
  String get ex_plank_full => 'بلانك كامل';

  @override
  String get ex_lunge_jack => 'اندفاع جاك';

  @override
  String get ex_skater_hops => 'قفزات متزلج';

  @override
  String get ex_trunk_kick => 'ركلة جذع';

  @override
  String get ex_stance_jack => 'ستانس جاك';

  @override
  String get ex_torso_twist => 'لف الجذع';

  @override
  String get ex_torso_stretch => 'إطالة الجذع';

  @override
  String get ex_hip_stretch => 'إطالة الورك';

  @override
  String get ex_hamstring_stretch => 'إطالة الفخذ الخلفي';

  @override
  String get ex_neck_stretch => 'إطالة الرقبة';

  @override
  String get ex_golf_lunge_trunk_rot => 'جولف اندفاع دوران جذع';

  @override
  String get ex_golf_band_trunk_rot => 'جولف شريط دوران جذع';

  @override
  String get ex_golf_holding_band_trunk_rot => 'جولف مسك شريط دوران';

  @override
  String get ex_golf_swing => 'تأرجح الجولف';

  @override
  String get ex_golf_fwd_move_trunk_rot => 'جولف حركة أمام دوران';

  @override
  String get ex_golf_fwd_move_swing => 'جولف حركة أمام تأرجح';

  @override
  String get ex_golf_side_move_trunk_rot => 'جولف حركة جانب دوران';

  @override
  String get ex_golf_static_trunk_rot => 'جولف دوران ثابت';

  @override
  String get ex_golf_trunk_rot_stabil => 'جولف استقرار دوران';

  @override
  String get ex_golf_trunk_stabil => 'جولف استقرار جذع';

  @override
  String get ex_golf_foam_trunk_rot => 'جولف أسطوانة دوران';

  @override
  String get ex_supine_head_rot => 'دوران رأس مستلقي';

  @override
  String get ex_supine_ele_chin_rot => 'دوران ذقن مرفوع مستلقي';

  @override
  String get ex_vmo_strengthen => 'تقوية المتسعة الإنسية';

  @override
  String get ex_ankle_mobility_seated_dorsi_band => 'ثني ظهري جالس (شريط)';

  @override
  String get ex_foam_hip_circle => 'دائرة ورك (أسطوانة)';

  @override
  String get ex_foam_hip_one_circle => 'دائرة ورك واحدة (أسطوانة)';

  @override
  String get ex_heel_goblet_squat => 'قرفصاء كاس كعب مرفوع';

  @override
  String get ex_calf_stretch_band_pull => 'إطالة سمانة (سحب شريط)';

  @override
  String get ex_band_foot_rock_paper_scissors_alt =>
      'قدم حجر-ورقة-مقص (متبادل)';

  @override
  String get ex_hamstring_stand_knee_flex => 'فخذ خلفي واقف ركبة مثنية';

  @override
  String get ex_hamstring_prone_knee_flex => 'فخذ خلفي منبطح ركبة مثنية';

  @override
  String get ex_rest_cardio_running => 'راحة كارديو (جري)';

  @override
  String get ex_jump_soft_landing => 'قفز هبوط ناعم';

  @override
  String get ex_ces => 'تمارين موصى بها للعنق المسطح';

  @override
  String get ex_cfs => 'تمارين موصى بها للرأس المتقدم';

  @override
  String get ex_tes => 'تمارين موصى بها للظهر المسطح';

  @override
  String get ex_tfs => 'تمارين موصى بها للأحدب';

  @override
  String get ex_les => 'تمارين موصى بها للظهر المقوس';

  @override
  String get ex_lfs => 'تمارين موصى بها للظهر المسطح (قطني)';

  @override
  String get ex_pat => 'تمارين ميل الحوض للأمام';

  @override
  String get ex_ppt => 'تمارين ميل الحوض للخلف';

  @override
  String get ex_hadds => 'تمارين تقارب الورك';

  @override
  String get ex_habds => 'تمارين تباعد الورك';

  @override
  String get ex_kval => 'تمارين الركبة الروحاء';

  @override
  String get ex_kvar => 'تمارين تقوس الساقين';

  @override
  String get ex_ps => 'تمارين القدم المسطحة';

  @override
  String get ex_ss => 'تمارين القدم المقوسة';

  @override
  String get dateLabel => 'التاريخ';

  @override
  String get value => 'القيمة';

  @override
  String get diagnosisName => 'اسم التحليل';

  @override
  String get pdfGenerating => 'جاري إنشاء تقرير PDF...';

  @override
  String get viewCustomExercise => 'عرض التمارين الموصى بها';

  @override
  String get m_biceps_femoris_short =>
      'العضلة ذات الرأسين الفخذية (الرأس القصير)';

  @override
  String get m_tfl => 'موتّرة اللفافة العريضة (TFL)';

  @override
  String get m_lat_gastrocnemius => 'الساقية الجانبية';

  @override
  String get m_soleus => 'النعلية';

  @override
  String get m_gluteus_med_max => 'الألوية الوسطى/الكبرى';

  @override
  String get m_medial_hamstring => 'أوتار الركبة الإنسية';

  @override
  String get m_gracilis => 'الناحلة';

  @override
  String get m_sartorius => 'الخياطية';

  @override
  String get m_popliteus => 'المأبضية';

  @override
  String get m_biceps_femoris => 'العضلة ذات الرأسين الفخذية';

  @override
  String get m_peroneal => 'مجموعة الشظوية';

  @override
  String get m_gluteus_medius => 'الألوية الوسطى';

  @override
  String get m_tibialis_ant_post => 'الظنبوبية الأمامية/الخلفية';

  @override
  String get m_adductor => 'مجموعة المقربة';

  @override
  String get m_vastus_lateralis => 'المتسعة الوحشية';

  @override
  String get m_gluteus_maximus => 'الألوية الكبرى';

  @override
  String get m_vmo => 'المتسعة الإنسية المائلة (VMO)';

  @override
  String get m_gluteus_minimus => 'الألوية الصغرى';

  @override
  String get m_piriformis => 'الكمثرية';

  @override
  String get m_rectus_abdominis => 'المستقيمة البطنية';

  @override
  String get m_ext_oblique => 'المائلة الخارجية';

  @override
  String get m_hip_flexor => 'مجموعة مثنيات الورك';

  @override
  String get m_gastrocnemius => 'الساقية';

  @override
  String get m_core_stabilizers => 'مثبتات الجذع الداخلية';

  @override
  String get m_erector_spinae => 'ناصبة العمود الفقري';

  @override
  String get m_hamstrings => 'أوتار الركبة';

  @override
  String get m_latissimus_dorsi => 'الظهرية العريضة';

  @override
  String get m_teres_major => 'المدورة الكبرى';

  @override
  String get m_pectoralis => 'الصدرية الكبرى/الصغرى';

  @override
  String get m_mid_low_trapezius => 'شبه المنحرفة الوسطى/السفلى';

  @override
  String get m_rhomboids => 'المعينيات';

  @override
  String get m_rotator_cuff => 'الكفة المدورة';

  @override
  String get m_ant_tibialis => 'الظنبوبية الأمامية';

  @override
  String get ex_golf_xfactor => 'تمرين تحسين عامل X';

  @override
  String get ex_golf_thoracic => 'تمرين حركية الصدر (دوران الكتف)';

  @override
  String get ex_golf_pelvic => 'تمرين دوران الحوض';

  @override
  String get ex_golf_sway => 'تصحيح التمايل/الانزلاق';

  @override
  String get ex_golf_spine => 'تمرين الحفاظ على زاوية العمود الفقري';

  @override
  String get ex_golf_head => 'تمرين تثبيت الرأس/العنق';

  @override
  String get ex_golf_lower => 'تمرين تثبيت الجزء السفلي/الركبة';

  @override
  String get golfExcellentSwing => 'تأرجح ممتاز!';

  @override
  String get golfPhaseFollowThroughShort => 'متابعة\nالحركة';

  @override
  String get golfPhaseTakeawayShort => 'السحب\nللخلف';

  @override
  String get golfPhaseBackswingShort => 'تأرجح\nخلفي';

  @override
  String get golfPhaseDownswingShort => 'تأرجح\nللأسفل';

  @override
  String get premiumRequired => 'يتطلب اشتراك مميز';

  @override
  String get premiumContentDesc => 'الاشتراك مطلوب لاستخدام هذه الميزة.';

  @override
  String get subscribeNow => 'اشترك لفتح الكل';

  @override
  String get restorePurchase => 'استعادة المشتريات';

  @override
  String get subscriptionActive => 'أنت مستخدم مميز.';

  @override
  String get lockedFeature => 'مقفل';

  @override
  String get diyExerciseCreationTitle => 'إنشاء تمرين DIY';

  @override
  String get exerciseTitleLabel => 'عنوان التمرين';

  @override
  String get exerciseTitleHint => 'أدخل عنوان تمرينك';

  @override
  String get exerciseDescriptionLabel => 'الوصف (دليل صوتي)';

  @override
  String get exerciseDescriptionHint =>
      'أدخل النص ليتم قراءته أثناء التمرين.\nمثال: حافظ على ظهرك مستقيماً وانخفض ببطء.';

  @override
  String get editExerciseTitle => 'تعديل التمرين';

  @override
  String get youtubeLinkLabel => 'رابط YouTube (اختياري)';

  @override
  String get loadButton => 'تحميل';

  @override
  String get sttUnavailable => 'التعرف على الصوت غير متاح.';

  @override
  String get sttPermissionError => 'التعرف على الصوت غير متاح أو تم رفض الإذن.';

  @override
  String get voiceInputTooltip => 'إدخال صوتي';

  @override
  String get invalidYoutubeUrl => 'رابط YouTube غير صالح.';

  @override
  String get diyInputError => 'يرجى إدخال عنوان واختيار فيديو.';

  @override
  String get diyDefaultDescription => 'وصف تمرين مخصص';

  @override
  String get selectVideoPrompt => 'المس الشاشة لاختيار فيديو';

  @override
  String get checkResult => 'تحقق من النتيجة';

  @override
  String get retake => 'إعادة التقاط';

  @override
  String get photocomplete => 'اكتمل';

  @override
  String get levelAligned => 'المستوى محاذي';

  @override
  String get levelNotAligned => 'المستوى غير محاذي';

  @override
  String get heightLabel => 'الطول';

  @override
  String get editLandmarks => 'تعديل النقاط';

  @override
  String get landmarkEditInstructions =>
      'اسحب النقطة/النص للتعديل.\nاستخدم لوحة التحكم للتحريك/التكبير.';

  @override
  String get selectAnalysisMode => 'اختر وضع التحليل';

  @override
  String get analysisModeDesc => 'اختر بين تصحيح النقاط أو التحليل السريع.';

  @override
  String get quickAnalysis => 'تحليل سريع';

  @override
  String get redDotCorrection => 'تصحيح النقاط الحمراء';

  @override
  String get noPoseDetected => 'لم يتم اكتشاف وضعية.';

  @override
  String get videoCameraAnalysisError => 'خطأ في تحليل الفيديو';

  @override
  String get filterEye => 'عين';

  @override
  String get filterNose => 'أنف';

  @override
  String get filterMouth => 'فم';

  @override
  String get filterEar => 'أذن';

  @override
  String get filterFinger => 'أصابع';

  @override
  String get filterUpperBody => 'الجزء العلوي';

  @override
  String get filterLowerBody => 'الجزء السفلي';

  @override
  String get filterLeft => 'يسار';

  @override
  String get filterRight => 'يمين';

  @override
  String get asymmetry => 'عدم تناظر';

  @override
  String get isHigher => 'أعلى';

  @override
  String get savedToGallery => 'تم الحفظ في المعرض';

  @override
  String get descMildCFS =>
      'الرأس متقدم قليلاً، مما يبدأ في إجهاد الرقبة. هناك حاجة لعادات وضعية جيدة وتمديد.';

  @override
  String get mild => 'خفيف';

  @override
  String get levelNotAlignedGallerySkip =>
      'لم يتم حفظ الصورة في المعرض لأنها لم تكن مستوية.';

  @override
  String get psisDescription => 'PSIS (الشوكة الحرقفية الخلفية العلوية)';

  @override
  String get asisDescription => 'ASIS (الشوكة الحرقفية الأمامية العلوية)';

  @override
  String get addPelvisPoint => 'إضافة نقطة الحوض';

  @override
  String touchLocationMessage(Object point) {
    return 'المس موقع $point.';
  }

  @override
  String pointSetMessage(Object point) {
    return 'تم تعيين $point.';
  }

  @override
  String touchScreenMessage(Object point) {
    return 'المس موقع $point على الشاشة.';
  }

  @override
  String get officialYoutube => 'يوتيوب HPE الرسمي';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get termsConditions => 'الشروط والأحكام';

  @override
  String get instructionPrecaution7 =>
      '7. تحذير: لا تضغط على زر القص أثناء تعديل النقاط. قد تتغير المواقع.';

  @override
  String get actionConfirmStart => 'تأكيد وبدء';

  @override
  String get actionDoNotShowAgain => 'لا تظهر مرة أخرى';

  @override
  String get postureTypeTitle => 'نوع وضعية الجسم بالكامل (جانبي)';

  @override
  String get typeSwayBack => 'وضعية التمايل للخلف';

  @override
  String get typeFlatBack => 'وضعية الظهر المسطح';

  @override
  String get typeKyphosisLordosis => 'وضعية التحدب والقعس';

  @override
  String get typeMilitary => 'الوضعية العسكرية';

  @override
  String get typeNormal => 'محاذاة جانبية طبيعية';

  @override
  String get descSwayBack =>
      'الحوض مندفع للأمام بالنسبة للقدمين، مع تسطح في الفقرات القطنية واستدارة في أعلى الظهر.';

  @override
  String get descFlatBack =>
      'فقدان الانحناء الطبيعي للفقرات القطنية (أسفل ظهر مسطح). انخفاض القدرة على امتصاص الصدمات.';

  @override
  String get descKyphosisLordosis =>
      'انحناءات مبالغ فيها في كل من أعلى الظهر (التحدب) وأسفل الظهر (القعس).';

  @override
  String get descMilitary =>
      'الصدر مرفوع والعمود الفقري القطني مفرط التمدد. شد عضلي عالٍ في أسفل الظهر.';

  @override
  String get upperBack => 'أعلى الظهر';

  @override
  String get waist => 'الخصر';

  @override
  String get analysisStandards => 'معايير التحليل';

  @override
  String get staticAnalysis => 'الوضعية الثابتة';

  @override
  String get squatAnalysis => 'قرفصاء رفع اليدين';

  @override
  String get specialAnalysis => 'تحليل خاص';

  @override
  String get standardItem => 'العنصر';

  @override
  String get standardCriteria => 'المعايير';

  @override
  String get standardCondition => 'الحالة/النتيجة';

  @override
  String get swayRatio => 'نسبة التمايل';

  @override
  String get newVersionAvailable => 'نسخة جديدة متوفرة';

  @override
  String get updateRequiredMessage =>
      'لضمان خدمة أفضل،\nيرجى التحديث إلى أحدث إصدار.';

  @override
  String get goToStore => 'الذهاب إلى متجر Google Play';

  @override
  String get tkaNormalTitle => 'استدارة الظهر (صدري)';

  @override
  String get llaNormalTitle => 'تقوس الظهر (قطني)';

  @override
  String get ptaNormalTitle => 'ميل الحوض';

  @override
  String get kneeAlignmentTitle => 'محاذاة الركبة';

  @override
  String get ohsaHipFlexionDepth => 'عمق القرفصاء';

  @override
  String get ohsaDepthInsufficient => 'عمق غير كافٍ';

  @override
  String get ohsaDorsiflexionLeft => 'الانثناء الظهري للكاحل الأيسر';

  @override
  String get ohsaDorsiflexionRight => 'الانثناء الظهري للكاحل الأيمن';

  @override
  String get ohsaDorsiflexionNormal => 'أكثر من15°';

  @override
  String get ohsaMobilityLacking => 'حركة محدودة';

  @override
  String get ohsaKneeAlignmentLeft => 'محاذاة الركبة اليسرى (أمامي)';

  @override
  String get ohsaKneeAlignmentRight => 'محاذاة الركبة اليمنى (أمامي)';

  @override
  String get ohsaTorsoTibiaDiff => 'اختلاف توازي الجذع والظنبوب';

  @override
  String get ohsaTorsoExcessiveLean => 'ميل مفرط للأمام';

  @override
  String get ohsaWeightShift => 'نقل وزن غير متماثل';

  @override
  String get ohsaWeightShiftLeft => 'إزاحة لليسار';

  @override
  String get ohsaWeightShiftRight => 'إزاحة لليمين';

  @override
  String get ohsaShoulderFlexion => 'زاوية انثناء الكتف';

  @override
  String get ohsaArmsFallForward => 'الأذرع تسقط للأمام';

  @override
  String get under10Degrees => 'أقل من5°';

  @override
  String get ohsaDetailedMetrics => 'مقاييس تفصيلية (OHSA)';

  @override
  String get statusNotMeasurable => 'غير متوفر';

  @override
  String get desktopServerConnected => 'الخادم متصل';

  @override
  String get desktopServerDisconnected => 'الخادم غير متصل';

  @override
  String get desktopServerOn => 'الخادم مفتوح';

  @override
  String get desktopServerOff => 'الخادم مغلق';

  @override
  String get desktopServerGuide =>
      'تشغيل: cd server && uvicorn main:app --host 127.0.0.1 --port 8001';

  @override
  String get desktopLoadFileHint => 'انقر على الزر في اللوحة اليمنى لتحميل ملف';

  @override
  String get desktopAnalyzing => 'جارٍ التحليل...';

  @override
  String get desktopAngleMeasurements => 'قياسات الزوايا';

  @override
  String get desktopViewType => 'نوع العرض';

  @override
  String get desktopFront => 'أمامي';

  @override
  String get desktopAngle => 'زاوية';

  @override
  String get desktopValue => 'القيمة';

  @override
  String get desktopHowToUse => 'كيفية الاستخدام';

  @override
  String get desktopHowToUseStep1 => '1. حدد ملف صورة (اللوحة اليمنى)';

  @override
  String get desktopHowToUseStep2 =>
      '2. انقر على \'بدء التحليل\' لاكتشاف الوضعية';

  @override
  String get desktopHowToUseStep3 => '3. اسحب النقاط المرجعية لتصحيح المواضع';

  @override
  String get desktopHowToUseStep4 =>
      '4. يتم إعادة حساب الزوايا في الوقت الفعلي';

  @override
  String get ok => 'OK';

  @override
  String get keyframeGenerationFailed => 'Keyframe Generation Warning';

  @override
  String get keyframeGenerationFailedMessage =>
      'Some keyframe images could not be generated properly.';

  @override
  String get licenseLoginButton => 'تسجيل الدخول';

  @override
  String get licenseSignupButton => 'إنشاء حساب';

  @override
  String get licenseName => 'الاسم';

  @override
  String get licenseEmail => 'البريد الإلكتروني';

  @override
  String get licensePassword => 'كلمة المرور';

  @override
  String get licenseConfirmPassword => 'تأكيد كلمة المرور';

  @override
  String get licenseNameRequired => 'يرجى إدخال الاسم.';

  @override
  String get licenseEmailRequired => 'يرجى إدخال البريد الإلكتروني.';

  @override
  String get licenseEmailInvalid => 'يرجى إدخال بريد إلكتروني صالح.';

  @override
  String get licensePasswordRequired => 'يرجى إدخال كلمة المرور.';

  @override
  String get licensePasswordTooShort =>
      'كلمة المرور يجب أن تكون 6 أحرف على الأقل.';

  @override
  String get licensePasswordMismatch => 'كلمات المرور غير متطابقة.';

  @override
  String get licenseNoAccount => 'ليس لديك حساب؟';

  @override
  String get licenseHasAccount => 'لديك حساب بالفعل؟';

  @override
  String get licenseForgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get licenseResetDescription =>
      'أدخل بريدك الإلكتروني وسنرسل لك رابط إعادة تعيين كلمة المرور.';

  @override
  String get licenseResetButton => 'إرسال الرابط';

  @override
  String get licenseResetSent => 'تم إرسال بريد إعادة تعيين كلمة المرور.';

  @override
  String get licenseInvalidCredentials =>
      'البريد الإلكتروني أو كلمة المرور غير صحيحة.';

  @override
  String get licenseEmailExists => 'هذا البريد الإلكتروني مسجل بالفعل.';

  @override
  String get licenseNetworkError => 'يرجى التحقق من اتصال الشبكة.';

  @override
  String get licenseAccountDisabled => 'الحساب معطل. يرجى الاتصال بالدعم.';

  @override
  String get licenseServerError => 'خطأ في الخادم. يرجى المحاولة لاحقاً.';

  @override
  String get licenseUnknownError => 'حدث خطأ غير معروف.';

  @override
  String get licenseTrialActive => 'فترة تجريبية';

  @override
  String get licenseActive => 'الترخيص مفعل';

  @override
  String get licenseDaysLeft => ' يوم متبقي';

  @override
  String get licensePlan => 'الخطة';

  @override
  String get licenseManage => 'إدارة الاشتراك';

  @override
  String get licenseLogout => 'تسجيل الخروج';

  @override
  String get licenseLogoutConfirm =>
      'هل أنت متأكد من تسجيل الخروج؟ ستحتاج لتسجيل الدخول مرة أخرى لاستخدام التطبيق.';
}
