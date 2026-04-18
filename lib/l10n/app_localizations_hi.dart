// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'HPE';

  @override
  String get language => 'भाषा';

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
  String get headNeck => 'सिर और गर्दन';

  @override
  String get pelvisLeg => 'कमर और पैर';

  @override
  String get scoliosis => 'रीढ़ की समानता';

  @override
  String get movement => 'गतिविधि (Movement)';

  @override
  String get advice => 'सलाह';

  @override
  String get webTitle => 'AI-आधारित पोस्चर और शरीर विश्लेषण';

  @override
  String get webSubtitle =>
      'ML Kit का उपयोग करके सिर के आगे झुकने, रीढ़ की समानता और चलने के तरीके का सटीक विश्लेषण करें और व्यक्तिगत व्यायाम अनुशंसाएं प्राप्त करें।';

  @override
  String get downloadOnAndroid => 'Google Play पर प्राप्त करें';

  @override
  String get downloadOnIOS => 'App Store से डाउनलोड करें';

  @override
  String get featureGait => 'चाल (Gait) विश्लेषण';

  @override
  String get featureGolf => 'गोल्फ स्विंग विश्लेषण';

  @override
  String get footerCopyright => '© 2025 AxisCompany. सर्वाधिकार सुरक्षित।';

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
  String get unknown => 'अज्ञात';

  @override
  String errorUnsupportedAnalysisType(String type) {
    return '\'$type\' प्रकार के लिए परिणाम स्क्रीन नहीं खोली जा सकती।';
  }

  @override
  String get saveToDevice => 'डिवाइस में सेव करें';

  @override
  String pdfSaved(String path) {
    return 'PDF सेव हो गया:\n$path';
  }

  @override
  String pdfSaveFailed(String error) {
    return 'PDF सेव विफल: $error';
  }

  @override
  String get labelName => 'नाम';

  @override
  String get labelGender => 'लिंग';

  @override
  String get labelAnalysisType => 'विश्लेषण';

  @override
  String get labelDate => 'तारीख';

  @override
  String get golfAnalysisTitle => 'गोल्फ विश्लेषण';

  @override
  String get postureAnalysisTitle => 'पोस्चर (मुद्रा) विश्लेषण';

  @override
  String get genderMale => 'पुरुष';

  @override
  String get genderFemale => 'महिला';

  @override
  String get postureAnalysis => 'पोस्चर विश्लेषण';

  @override
  String get headAndNeck => 'सिर और गर्दन';

  @override
  String get pelvisAndLegs => 'कमर और पैरों का विश्लेषण';

  @override
  String get scoliosisAnalysis => 'रीढ़ की समानता का विश्लेषण';

  @override
  String get overheadSquat => 'ओवरहेड स्क्वाट';

  @override
  String get slrTest => 'पैर उठाने का लचीलापन टेस्ट';

  @override
  String get slsAnalysis => 'एक पैर पर खड़े होने का विश्लेषण (SLS)';

  @override
  String get movementAnalysis => 'गतिविधि (Movement) विश्लेषण';

  @override
  String get gaitAnalysis => 'चाल (Gait) विश्लेषण';

  @override
  String get analysisHipleg => 'हिप और पैर का विश्लेषण';

  @override
  String get analysisPosture => 'पोस्चर विश्लेषण';

  @override
  String get analysisHeadNeck => 'सिर और गर्दन का विश्लेषण';

  @override
  String get analysisSpine => 'रीढ़ और कमर का विश्लेषण';

  @override
  String get analysisScoliosis => 'रीढ़ की समानता का विश्लेषण';

  @override
  String get analysisOverheadSquat => 'ओवरहेड स्क्वाट विश्लेषण';

  @override
  String get analysisMovement => 'गतिविधि विश्लेषण';

  @override
  String get analysisGait => 'चाल (Gait) विश्लेषण';

  @override
  String get analysisGolf => 'गोल्फ विश्लेषण';

  @override
  String get exercise => 'व्यायाम';

  @override
  String get exerciseAdvice => 'कस्टमाइज्ड रूटीन';

  @override
  String get home => 'होम';

  @override
  String get restcount => 'आराम की गिनती';

  @override
  String get exercisecount => 'व्यायाम की गिनती';

  @override
  String get title => 'शीर्षक';

  @override
  String get report => 'परिणाम रिपोर्ट';

  @override
  String get counseling => 'परामर्श (Counseling)';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get update => 'अपडेट';

  @override
  String get reportScreenTitle => 'परिणाम रिपोर्ट';

  @override
  String get counselingScreenTitle => 'परामर्श भेजें';

  @override
  String get settingsScreenTitle => 'सेटिंग्स';

  @override
  String get updateScreenTitle => 'अपडेट';

  @override
  String get deviceSettings => 'डिवाइस सेटिंग्स';

  @override
  String get measurementManual => 'माप मैनुअल';

  @override
  String get appInformation => 'सावधानियां और ऐप जानकारी';

  @override
  String get deleteReport => 'रिपोर्ट हटाएं';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get deleteSelectedItems => 'चयनित हटाएं';

  @override
  String get deleteConfirmation => 'हटाने की पुष्टि करें';

  @override
  String deleteConfirmationMessage(int count) {
    return 'क्या आप वाकई $count रिपोर्ट हटाना चाहते हैं?';
  }

  @override
  String get delete => 'हटाएं';

  @override
  String reportsDeleted(int count) {
    return '$count रिपोर्ट हटा दी गई हैं।';
  }

  @override
  String get noSavedReports => 'कोई सहेजी गई रिपोर्ट नहीं है।';

  @override
  String errorOccurred(String error) {
    return 'एक त्रुटि हुई: $error';
  }

  @override
  String pdfOpenError(String message) {
    return 'परिणाम व्यूअर नहीं खोला जा सका: $message';
  }

  @override
  String get pdfNotFoundError =>
      'परिणाम फ़ाइल नहीं मिली। इसे हटाया जा सकता है।';

  @override
  String get enterInquiryTitle => 'अपनी पूछताछ का शीर्षक दर्ज करें।';

  @override
  String get content => 'सामग्री';

  @override
  String get enterInquiryContent => 'अपनी पूछताछ का विवरण दर्ज करें।';

  @override
  String get send => 'भेजें';

  @override
  String get fillAllFields => 'कृपया शीर्षक और सामग्री दोनों भरें।';

  @override
  String get emailAppError =>
      'ईमेल ऐप नहीं खोला जा सका। कृपया जांचें कि क्या आपके डिवाइस पर कोई ईमेल ऐप इंस्टॉल है।';

  @override
  String get latestVersion => 'आप नवीनतम संस्करण पर हैं';

  @override
  String currentVersion(String version) {
    return 'वर्तमान संस्करण: $version';
  }

  @override
  String get whatsNew => 'नया क्या है';

  @override
  String get releaseDate => 'v1.0.0 (23/01/2026)';

  @override
  String get releaseNotes =>
      '- आधिकारिक सेवा शुरू की गई है।\n- अगले अपडेट में कोहनी, हाथ और पैरों के लिए पोस्चर सुधार व्यायाम जोड़े जाएंगे।';

  @override
  String get selectVideo => 'वीडियो चुनें';

  @override
  String get takeVideoWithCamera => 'कैमरे से वीडियो लें';

  @override
  String get selectVideoFromGallery => 'गैलरी से वीडियो चुनें';

  @override
  String get videoAnalysisFailed =>
      'वीडियो में पोज़ का विश्लेषण नहीं किया जा सका।';

  @override
  String videoAnalysisError(String error) {
    return 'वीडियो विश्लेषण त्रुटि: $error';
  }

  @override
  String get pleaseAnalyzeAtLeastOneVideo =>
      'कृपया कम से कम एक वीडियो का विश्लेषण करें।';

  @override
  String get reportInfoInputTitle => 'रिपोर्ट जानकारी';

  @override
  String get nameLabel => 'नाम';

  @override
  String get pleaseEnterName => 'कृपया एक नाम दर्ज करें।';

  @override
  String get sexLabel => 'लिंग';

  @override
  String get male => 'पुरुष';

  @override
  String get female => 'महिला';

  @override
  String get createPdf => 'परिणाम बनाएं';

  @override
  String pdfCreationError(String error) {
    return 'परिणाम निर्माण विफल: $error';
  }

  @override
  String get touchToSelectVideo => 'वीडियो चुनने के लिए स्क्रीन को छुएं';

  @override
  String get touchToSelectGaitVideo =>
      'चाल (Gait) वीडियो चुनने के लिए स्क्रीन को छुएं';

  @override
  String get editAndAnalyzeImage => 'इमेज एडिट और विश्लेषण करें';

  @override
  String get complete => 'पूर्ण';

  @override
  String get cropImage => 'इमेज क्रॉप करें';

  @override
  String get faceNotFound => 'चेहरा नहीं मिला।';

  @override
  String get poseNotFound => 'पोज़ को पहचाना नहीं जा सका।';

  @override
  String get analysisDiagnosisResult => 'परिणाम';

  @override
  String get allAnglesNormal => 'शरीर के सभी कोण सामान्य सीमा के भीतर हैं।';

  @override
  String get confirm => 'पुष्टि करें';

  @override
  String get crop => 'क्रॉप';

  @override
  String get removeBackground => 'बैकग्राउंड हटाएं';

  @override
  String get blurFace => 'चेहरा धुंधला करें';

  @override
  String get startAnalysis => 'विश्लेषण करें';

  @override
  String pdfViewerError(String message) {
    return 'परिणाम व्यूअर नहीं खोला जा सका: $message';
  }

  @override
  String cameraErrorPhoto(String error) {
    return 'फोटो कैप्चर विफल: $error';
  }

  @override
  String cameraErrorVideoStart(String error) {
    return 'वीडियो रिकॉर्डिंग शुरू करने में विफल: $error';
  }

  @override
  String cameraErrorVideoStop(String error) {
    return 'वीडियो सेव विफल: $error';
  }

  @override
  String get levelCorrect => 'लेवल सही है';

  @override
  String get recording => 'REC';

  @override
  String get pleaseCompleteAllAnalyses =>
      'कृपया सभी पोस्चर विश्लेषण पूरे करें।';

  @override
  String get selectImage => 'इमेज चुनें';

  @override
  String get takePhotoWithCamera => 'कैमरे से फोटो लें';

  @override
  String get selectFromGallery => 'गैलरी से चुनें';

  @override
  String get touchToStart => 'स्क्रीन को छुएं';

  @override
  String get recommendedExercises => 'व्यायाम';

  @override
  String get completeAnalysisForRecommendations =>
      'कृपया पहले पोस्चर विश्लेषण पूरा करें।\nपरिणामों के आधार पर अनुकूलित व्यायाम की सिफारिश की जाएगी।';

  @override
  String get cfsLabel => 'सिर आगे झुकना';

  @override
  String get cesLabel => 'सपाट गर्दन';

  @override
  String get crsLabel => 'गर्दन का घूमना';

  @override
  String get tfsLabel => 'गोल पीठ (Round Back)';

  @override
  String get tesLabel => 'सपाट पीठ (ऊपरी)';

  @override
  String get lfsLabel => 'सपाट पीठ (निचली)';

  @override
  String get lesLabel => 'मेहराबदार कमर (निचली पीठ)';

  @override
  String get lumbarDisc => 'निचली पीठ की संवेदनशीलता';

  @override
  String get patLabel => 'कमर का आगे झुकना';

  @override
  String get pptLabel => 'कमर का पीछे झुकना';

  @override
  String get kvalLabel => 'घुटनों का टकराना (Knock Knees)';

  @override
  String get kvarLabel => 'बाहर मुड़े पैर (Bow Legs)';

  @override
  String get kneepain => 'घुटने का दर्द';

  @override
  String get psLabel => 'सपाट पैर (Pronation)';

  @override
  String get ssLabel => 'पैर का ऊंचा तलवा (Supination)';

  @override
  String get idsLabel => 'टखने की जकड़न';

  @override
  String get habdsLabel => 'हिप एबडक्शन';

  @override
  String get haddsLabel => 'हिप एडक्शन';

  @override
  String get sisLabel => 'पिंचिंग (Pinching)';

  @override
  String get mypage => 'माई पेज';

  @override
  String get mypageExerciseTitle => 'मेरे व्यायाम';

  @override
  String get addExercisePrompt => 'कृपया व्यायाम जोड़ें।';

  @override
  String get searchExerciseHint => 'व्यायाम खोजें...';

  @override
  String get exerciseAlreadyAdded => 'व्यायाम पहले ही जोड़ा जा चुका है।';

  @override
  String get appSettingsTitle => 'ऐप सेटिंग्स';

  @override
  String get autoNavigateSettingTitle =>
      'पूरा होने पर अगले व्यायाम पर ऑटो-नेविगेट करें';

  @override
  String get autoNavigateEnabledSubtitle =>
      'पूरा होने पर स्वचालित रूप से अगले व्यायाम पर जाता है।';

  @override
  String get autoNavigateDisabledSubtitle =>
      'पूरा होने के बाद मैन्युअल रूप से जाने के लिए \'अगला चरण\' बटन दबाएं।';

  @override
  String get nextStageButton => 'अगला चरण';

  @override
  String get allExercisesCompleted => 'व्यायाम पूरे हुए!';

  @override
  String get stopExercise => 'रोकें';

  @override
  String get consultation => 'परामर्श';

  @override
  String get analyzingMessage =>
      'विश्लेषण हो रहा है... इसमें लगभग 1 मिनट लग सकता है';

  @override
  String get instructionTitle => '\"HPE\" ऐप उपयोगकर्ता गाइड';

  @override
  String get instructionIntro =>
      'Human Position Evaluation ऐप का उपयोग करने के लिए धन्यवाद।\n\nहमारा ऐप एक स्मार्ट पोस्चर विश्लेषण समाधान है जो आपके पोस्चर का सटीक विश्लेषण करने और आपको स्वस्थ शरीर संतुलन हासिल करने में मदद करने के लिए नवीनतम आर्टिफिशियल इंटेलिजेंस (AI) तकनीक का उपयोग करता है। जटिल उपकरणों के बिना केवल एक स्मार्टफोन फोटो से शुरू होने वाले सरल विश्लेषण के माध्यम से, अपने शरीर के असंतुलन को सहजता से समझें और व्यक्तिगत व्यायाम सलाह भी प्राप्त करें।';

  @override
  String get instructionFeaturesTitle => 'मुख्य विशेषताओं का परिचय';

  @override
  String get instructionFeaturesIntro =>
      'हमारा ऐप उपयोगकर्ताओं की विविध आवश्यकताओं के अनुरूप विस्तृत विश्लेषण कार्य प्रदान करता है।';

  @override
  String get instructionFeaturePosture =>
      '* पोस्चर विश्लेषण: सिर से पैर तक पूरे शरीर के संतुलन का व्यापक रूप से विश्लेषण करता है, जिसमें सामने, साइड और पीछे के दृश्य शामिल हैं।';

  @override
  String get instructionFeatureHeadNeck =>
      '* सिर और गर्दन का विश्लेषण: आधुनिक लोगों में सामान्य गर्दन के संरेखण मुद्दों, जैसे सिर का आगे झुकना और सपाट गर्दन का विश्लेषण करने पर केंद्रित है।';

  @override
  String get instructionFeaturePelvisLegs =>
      '* कमर और पैरों का विश्लेषण: शरीर के निचले हिस्से के असंतुलन का विश्लेषण करता है, जिसमें पेल्विक झुकाव और पैरों का संरेखण (धनुषाकार पैर/टकराते घुटने) शामिल हैं।';

  @override
  String get instructionFeatureScoliosis =>
      '* रीढ़ की समानता विश्लेषण: सरल आंदोलनों के माध्यम से रीढ़ के बाएं-दाएं संतुलन और रीढ़ की समानता की जांच करने के लिए एक सरल स्क्रीनिंग टेस्ट प्रदान करता है।';

  @override
  String get instructionFeatureReport =>
      '* परिणाम रिपोर्ट: सभी विश्लेषण परिणाम विस्तृत स्पष्टीकरण और माप वाले परिणाम फ़ाइलों के रूप में प्रदान किए जाते हैं, जिससे आप कभी भी समीक्षा कर सकते हैं और परिवर्तनों को ट्रैक कर सकते हैं।';

  @override
  String get instructionFeatureAdvice =>
      '* व्यायाम सलाह: विश्लेषण परिणामों के आधार पर उपयोगकर्ता के लिए आवश्यक अनुकूलित व्यायाम गाइड की सिफारिश करता है।';

  @override
  String get instructionHowToUseTitle =>
      'ऐप का उपयोग कैसे करें (चरण-दर-चरण गाइड)';

  @override
  String get instructionStep1Title => '1. विश्लेषण मेनू चुनें';

  @override
  String get instructionStep1Desc =>
      'होम स्क्रीन से वह क्षेत्र चुनें जिसका आप विश्लेषण करना चाहते हैं (जैसे, \'पोस्चर विश्लेषण\')।';

  @override
  String get instructionStep2Title => '2. शूटिंग की तैयारी और फोटो चुनें';

  @override
  String get instructionStep2Desc =>
      'स्क्रीन के केंद्र में कैमरा आइकन को छुएं और `कैमरे से फोटो लें` या `गैलरी से चुनें` चुनें। सटीक विश्लेषण के लिए, कृपया नीचे \'सावधानियां\' पृष्ठ पर शूटिंग गाइड देखें।';

  @override
  String get instructionStep3Title => '3. इमेज एडिट करें (वैकल्पिक)';

  @override
  String get instructionStep3Desc =>
      'एक बार जब कैप्चर की गई फोटो स्क्रीन पर दिखाई देती है, तो आप इमेज को एडिट करने के लिए दाईं ओर टूल बार का उपयोग कर सकते हैं। यह सुनिश्चित करने के लिए `क्रॉप` टूल का उपयोग करें कि पूरा शरीर शामिल है, और आवश्यकतानुसार `बैकग्राउंड हटाएं`, `चेहरा धुंधला करें` सुविधाओं का उपयोग करें।';

  @override
  String get instructionStep4Title => '4. विश्लेषण चलाएं और परिणाम जांचें';

  @override
  String get instructionStep4Desc =>
      '`विश्लेषण करें` (जादू की छड़ी आइकन) बटन दबाएं, और AI शीघ्र ही आपके पोस्चर का विश्लेषण करेगा। एक बार विश्लेषण पूरा हो जाने पर, निदान परिणाम एक पॉप-अप में प्रदर्शित किए जाएंगे।';

  @override
  String get instructionStep5Title => '5. परिणाम रिपोर्ट बनाएं';

  @override
  String get instructionStep5Desc =>
      'विश्लेषण मेनू (जैसे, सामने, पीछे, साइड) के लिए सभी शॉट्स को पूरा करने के बाद, नीचे `परिणाम लोगो` बटन सक्षम हो जाएगा। सभी माप और निदान परिणामों वाली विस्तृत रिपोर्ट देखने और सहेजने के लिए बटन दबाएं।';

  @override
  String get instructionPrecautionsTitle => 'सटीक विश्लेषण के लिए सावधानियां';

  @override
  String get instructionPrecautionsIntro =>
      'AI विश्लेषण की सटीकता फोटो की गुणवत्ता से बहुत प्रभावित होती है। सर्वोत्तम परिणामों के लिए कृपया नीचे दी गई गाइड का पालन करें।';

  @override
  String get instructionPrecautionsClothing =>
      '1. कपड़े: टाइट-फिटिंग कपड़े पहनें जो आपके शरीर की रेखाओं को स्पष्ट रूप से दिखाते हैं। ढीले कपड़े जोड़ों की स्थिति को छिपा सकते हैं और विश्लेषण सटीकता को कम कर सकते हैं।';

  @override
  String get instructionPrecautionsBackground =>
      '2. बैकग्राउंड: वस्तुओं या पैटर्न के बिना एक सादी, हल्के रंग की दीवार के सामने शूट करना सबसे अच्छा है।';

  @override
  String get instructionPrecautionsLighting =>
      '3. लाइटिंग: पूरे शरीर को कवर करने वाली छाया से बचने के लिए उज्ज्वल, समान रूप से रोशनी वाले वातावरण में शूट करें।';

  @override
  String get instructionPrecautionsPose =>
      '4. पोस्चर: सही पोस्चर बनाए रखने की सचेत कोशिश न करें; अपनी सबसे आरामदायक और प्राकृतिक स्थिति में खड़े रहें।';

  @override
  String get instructionPrecautionsAngle =>
      '5. कोण: कैमरे को अपने शरीर की केंद्र ऊंचाई के साथ संरेखित करें। सुनिश्चित करें कि आपका शरीर सामने/पीछे के शॉट्स के लिए मुड़ा हुआ नहीं है, और साइड शॉट्स के लिए कैमरे और अपने शरीर के बीच सटीक 90° का कोण बनाए रखें।';

  @override
  String get instructionPrecautionsFullBody =>
      '6. फुल बॉडी शॉट: आपके सिर के ऊपर से लेकर आपके पैर की उंगलियों तक, आपका पूरा शरीर फोटो फ्रेम के भीतर शामिल होना चाहिए।';

  @override
  String get instructionDisclaimerTitle => 'महत्वपूर्ण सावधानियां और अस्वीकरण';

  @override
  String get instructionDisclaimerMedicalTitle => '1. चिकित्सा सीमाएं';

  @override
  String get instructionDisclaimerMedical1 =>
      '* यह ऐप स्वास्थ्य प्रबंधन के लिए एक **सहायक कल्याण उपकरण** है और यह कोई चिकित्सा उपकरण नहीं है।';

  @override
  String get instructionDisclaimerMedical2 =>
      '* ऐप द्वारा प्रदान किए गए विश्लेषण परिणाम और जानकारी केवल संदर्भ के लिए हैं और पेशेवर चिकित्सा निदान की जगह नहीं ले सकते।';

  @override
  String get instructionDisclaimerMedical3 =>
      '• अधिक विस्तृत मूल्यांकन के लिए, हम किसी पेशेवर से परामर्श करने की सलाह देते हैं।';

  @override
  String get instructionDisclaimerTechnicalTitle => '2. तकनीकी सीमाएं';

  @override
  String get instructionDisclaimerTechnical1 =>
      '* विश्लेषण परिणाम AI पोज़ अनुमान तकनीक पर आधारित हैं, और सटीकता शूटिंग की स्थिति (प्रकाश, पृष्ठभूमि, कपड़े), कैमरा कोण आदि से प्रभावित हो सकती है।';

  @override
  String get instructionDisclaimerTechnical2 =>
      '* गणना किए गए कोणों में थोड़ी त्रुटि हो सकती है।';

  @override
  String get instructionDisclaimerExerciseTitle =>
      '3. व्यायाम के दौरान सावधानियां';

  @override
  String get instructionDisclaimerExercise1 =>
      '* अनुशंसित व्यायाम सामान्य दिशानिर्देश हैं और उनकी प्रभावशीलता व्यक्तिगत शारीरिक स्थितियों के आधार पर भिन्न हो सकती है।';

  @override
  String get instructionDisclaimerExercise2 =>
      '* यदि आप व्यायाम के दौरान दर्द या असुविधा महसूस करते हैं, तो तुरंत रुक जाएं और पेशेवर सलाह लें।';

  @override
  String get instructionDisclaimerSupportTitle => '4. पूछताछ और सहायता';

  @override
  String get instructionDisclaimerSupportDesc =>
      'यदि ऐप का उपयोग करते समय आपके कोई प्रश्न हैं या पेशेवर सलाह की आवश्यकता है, तो कृपया अपनी पूछताछ भेजने के लिए निचले मेनू में **`परामर्श`** सुविधा का उपयोग करें।';

  @override
  String get instructionOutro =>
      'हम आशा करते हैं कि आप हमारे HPE ऐप के साथ एक स्वस्थ पोस्चर पाएंगे।';

  @override
  String get measurementManualContent =>
      '## 1. स्थिर पोस्चर विश्लेषण (शरीर संरेखण)\n\n<क्षैतिज संतुलन>\n- होंठ संतुलन (NMA) : चेहरे की समरूपता और झुकाव की जाँच करें\n- आंखों का स्तर : आंखों के बीच क्षैतिज संतुलन (सिर का झुकाव जांचें)\n- कान का स्तर : कानों के बीच के स्तर की जांच (गर्दन संरेखण)\n- कंधे का स्तर : असमान कंधे की ऊंचाई की जाँच करें\n- कमर का स्तर : पेल्विक संतुलन की जांच (पैर की लंबाई का अंतर/पेल्विक झुकाव)\n- घुटने का स्तर : घुटने के केंद्रों का क्षैतिज संरेखण\n- टखने का स्तर : टखनों का क्षैतिज संरेखण\n\n<लंबवत संरेखण>\n- एड़ी का कोण (AHA) : एड़ी का लंबवत संरेखण (पैर का अंदर/बाहर मुड़ना)\n- सिर का झुकाव (HNA) : केंद्र रेखा के सापेक्ष सिर का संरेखण\n\n<जोड़ कोण और संरेखण>\n- कैरीइंग एंगल (WESA) : कोहनी पर हाथ का प्राकृतिक कोण\n- कंधा-कमर संरेखण (ESHA) : ऊपरी शरीर की पोस्चर रेखा\n- धड़ का झुकाव (SHKA) : साइड व्यू ऊपरी शरीर का झुकाव\n- पैर संरेखण (KVA) : घुटने के संरेखण की जांच (बो-लेग/नॉक-नी पैटर्न)\n- Q-कोण : पेल्विस-घुटना-टibia कोण (घुटने की स्थिरता सूचक)\n- टखने का कोण (KAFA) : घुटने के सापेक्ष पैर का संरेखण\n\n<साइड प्रोफाइल (रीढ़ की हड्डी के कर्व्स)>\n- सिर का आगे होना (CVA) : \'टेक्स्ट नेक\' जांच (कंधों के सापेक्ष सिर की स्थिति)\n- गर्दन का कर्व (C-Curve) : गर्दन का प्राकृतिक वक्र (सपाट गर्दन की जांच)\n- ऊपरी पीठ का कर्व (Thoracic) : ऊपरी पीठ का गोल होना (कूबड़ की जांच)\n- निचली पीठ का कर्व (Lumbar) : पीठ के निचले हिस्से का वक्र (मेहराबदार कमर/सपाट पीठ)\n- पेल्विक टिल्ट (PTA) : कमर का आगे (Anterior) या पीछे (Posterior) झुकाव\n\n<रीढ़ की समानता स्क्रीनिंग>\n- रीढ़ की समानता : बाएं/दाएं शरीर के कोणों की तुलना करके अनुमानित\n\n---\n\n## 2. चाल विश्लेषण (चलने का पैटर्न)\n\n<मुख्य चलने के चरण>\n- एड़ी का संपर्क : एड़ी कैसे जमीन पर आती है (झटका अवशोषण)\n- मध्य स्थिति (Mid Stance) : एक पैर पर संतुलन बनाते समय स्थिरता\n- पुश ऑफ : आगे बढ़ने के लिए पैर की उंगलियों का उपयोग करना\n- पैर का झूलना (Leg Swing) : हवा में पैर की गति\n\n<प्रदर्शन संकेतक>\n- पैर की दिशा (FPA) : पंजे अंदर की ओर या बाहर की ओर\n- कदम की लंबाई (Step Length) : एक कदम की दूरी\n- स्ट्राइड की लंबाई (Stride Length) : एक पूर्ण चाल चक्र की दूरी (दाएं + बाएं)\n- चलने की गति : चलने की रफ्तार (m/s)\n\n---\n\n## 3. गोल्फ स्विंग विश्लेषण\n\n<स्विंग चरण>\n- एड्रेस : सेटअप पोस्चर\n- टॉप : बैकस्विंग का शिखर\n- प्रभाव (Impact) : गेंद को मारने का क्षण\n- फिनिश : फॉलो-थ्रू और संतुलन\n\n<प्रदर्शन संकेतक>\n- एक्स-फैक्टर : कंधों और कूल्हों के बीच अलगाव (कोर पावर)\n- स्वे (Sway) : बैकस्विंग के दौरान कूल्हे का अत्यधिक साइड मूवमेंट\n- स्लाइड (Slide) : डाउनस्विंग के दौरान कूल्हे का अत्यधिक साइड स्लाइड\n- रिवर्स स्पाइन एंगल : टॉप पर रीढ़ का असुरक्षित पीछे झुकना\n- पोस्चर बनाए रखना : पूरे स्विंग के दौरान रीढ़ के कोण को बनाए रखना\n\n---\n\n## 4. पैर उठाने का लचीलापन टेस्ट (SLR)\n\n<टेस्ट अवलोकन>\n- पीठ के बल लेटकर, हैमस्ट्रिंग लचीलेपन और पीठ के निचले हिस्से के स्वास्थ्य का आकलन करने के लिए पैर उठाना\n\n<रेंज ऑफ मोशन गाइड>\n- 0° ~ 30° : सीमित कूल्हे की गतिशीलता (संभावित कूल्हे की कठोरता)\n- 30° ~ 70° : न्यूरल टेंशन (संभावित तंत्रिका संवेदनशीलता या डिस्क दबाव)\n- 70°+ : अच्छा लचीलापन (तंग हैमस्ट्रिंग अभी भी मौजूद हो सकते हैं)';

  @override
  String get autoStartExerciseTitle => 'व्यायाम ऑटो-स्टार्ट';

  @override
  String get autoStartExerciseSubtitle =>
      'शुरू करने और अगले चरण पर जाने पर निर्धारित अवधि के लिए आराम करता है।';

  @override
  String get workoutTimeOptionsTitle => 'वर्कआउट समय विकल्प सेट करें';

  @override
  String get workoutTimeOptionsSubtitle =>
      'व्यायाम स्क्रीन पर प्रदर्शित करने के लिए समय विकल्प चुनें।';

  @override
  String get workoutRepsOptionsTitle => 'वर्कआउट सेट/रेप्स विकल्प सेट करें';

  @override
  String get workoutRepsOptionsSubtitle =>
      'व्यायाम स्क्रीन पर प्रदर्शित करने के लिए सेट/रेप्स विकल्प चुनें।';

  @override
  String get restDurationTitle => 'आराम की अवधि सेट करें (अधिकतम 20s)';

  @override
  String restDurationSubtitle(int duration) {
    return 'शुरू/अगले से पहले आराम का समय: ${duration}s';
  }

  @override
  String get repIntervalTitle => 'दोहराव अंतराल सेट करें (1-3s)';

  @override
  String repIntervalSubtitle(int interval) {
    return 'आवाज़ संकेतों के बीच अंतराल: ${interval}s';
  }

  @override
  String get autoStartWorkoutTitle => 'डिफ़ॉल्ट वर्कआउट ऑटो-स्टार्ट';

  @override
  String get autoStartWorkoutHint => 'एक विकल्प चुनें';

  @override
  String get appSettingsAutoFullScreenTitle =>
      'व्यायाम शुरू होने पर ऑटो फुल-स्क्रीन';

  @override
  String get appSettingsAutoFullScreenSubtitle =>
      '\'व्यायाम शुरू\' संकेत के बाद GIF को फुल-स्क्रीन में प्रदर्शित करता है।';

  @override
  String get golfAnalysisSettings => 'गोल्फ विश्लेषण सेटिंग्स';

  @override
  String get proModeTitle => 'प्रो मानक लागू करें';

  @override
  String get proModeDesc => 'PGA टूर औसत के आधार पर सख्त विश्लेषण।';

  @override
  String get amateurModeDesc =>
      'शौकिया गोल्फरों के लिए उपयुक्त यथार्थवादी विश्लेषण।';

  @override
  String get unitSets => 'सेट्स';

  @override
  String get unitReps => 'रेप्स';

  @override
  String get unitSeconds => 'सेकंड';

  @override
  String get resumeExercise => 'फिर शुरू करें';

  @override
  String get quitExercise => 'छोड़ें';

  @override
  String get exerciseStart => 'व्यायाम शुरू';

  @override
  String get rest => 'आराम';

  @override
  String get restStart => 'आराम शुरू';

  @override
  String get nextStage => 'अगला व्यायाम';

  @override
  String autoStartMessage(int duration) {
    return 'व्यायाम $duration सेकंड में शुरू हो रहा है';
  }

  @override
  String get staticInspection => 'स्थिर निरीक्षण';

  @override
  String get movementInspection => 'गतिविधि निरीक्षण';

  @override
  String get diseaseExercise => 'कस्टमाइज्ड रूटीन';

  @override
  String get sportsExercise => 'खेल व्यायाम';

  @override
  String get neck => 'गर्दन';

  @override
  String get shoulder => 'कंधा';

  @override
  String get back => 'पीठ';

  @override
  String get lumbar => 'कमर (Lumba)';

  @override
  String get pelvis => 'पेल्विस (कूला)';

  @override
  String get knee => 'घुटना';

  @override
  String get ankleFoot => 'टखना/पैर';

  @override
  String get elbow => 'कोहनी';

  @override
  String get wristHand => 'कलाई/हाथ';

  @override
  String get golfExercise => 'गोल्फ व्यायाम';

  @override
  String get contentPreparing => 'सामग्री तैयार की जा रही है।';

  @override
  String get antalgicGaitTitle => 'लंगड़ाकर चलना (दर्द के कारण)';

  @override
  String antalgicGaitDesc(String normalSpeed) {
    return '• चलने की गति में कमी: दर्द के कारण धीमे चलने की प्रवृत्ति। (सामान्य लगभग $normalSpeed m/s)';
  }

  @override
  String get spasticGaitTitle => 'अकड़न वाली चाल';

  @override
  String get spasticGaitDesc =>
      '• कदम का समय बढ़ना और गति कम होना: पैर घसीटने या अकुशल गति पैटर्न के समान।';

  @override
  String get ataxicGaitTitle => 'असंतुलित चाल';

  @override
  String ataxicGaitDesc(String normalWidth) {
    return '• कदम की चौड़ाई बढ़ना: संतुलन के लिए पैरों को चौड़ा करने की प्रवृत्ति। (सामान्य लगभग $normalWidth cm)';
  }

  @override
  String get parkinsonianGaitTitle => 'छोटे-छोटे कदम';

  @override
  String get parkinsonianGaitDesc =>
      '• कदम की लंबाई कम होना और गति बढ़ना: छोटे, तेज आंदोलनों के साथ पैर घसीटने के समान।';

  @override
  String get steppageGaitTitle => 'पैर ऊंचा उठाकर चलना';

  @override
  String get steppageGaitDesc =>
      '• कदम का समय बढ़ना और गति कम होना: पैर लटकने (foot drop) के कारण ऊंचा कदम रखना, जिससे गति धीमी हो जाती है।';

  @override
  String get myopathicGaitTitle => 'झूलती हुई चाल';

  @override
  String get myopathicGaitDesc =>
      '• कदम की चौड़ाई बढ़ना और गति कम होना: स्थिरता बनाए रखने के लिए बत्तख की तरह चलने (waddling) के समान।';

  @override
  String get earLevel => 'कान का स्तर';

  @override
  String get shoulderLevel => 'कंधे का स्तर';

  @override
  String get hipLevel => 'कमर का स्तर';

  @override
  String get kneeLevel => 'घुटने का स्तर';

  @override
  String get ankleLevel => 'टखने का स्तर';

  @override
  String get footLevel => 'पैर का स्तर';

  @override
  String get elbowLevel => 'कोहनी का स्तर';

  @override
  String get wristLevel => 'कलाई का स्तर';

  @override
  String get elbowAngle => 'कोहनी का कोण';

  @override
  String get shoulderAngle => 'कंधे का कोण';

  @override
  String get hipAngle => 'कूल्हे का कोण';

  @override
  String get hipAddAbd => 'हिप एड/एब (Add/Abd)';

  @override
  String get kneeAngle => 'घुटने का कोण';

  @override
  String get ankleAngle => 'टखने का कोण';

  @override
  String get headLevel => 'सिर का स्तर';

  @override
  String get lumbarLordosis => 'मेहराबदार कमर (निचली पीठ)';

  @override
  String get pelvicTilt => 'पेल्विस का झुकाव';

  @override
  String get spineForwardTilt => 'रीढ़ का आगे झुकना';

  @override
  String get kneeFlex => 'घुटने का मुड़ना';

  @override
  String get shoulderTurn => 'कंधे का घूमना';

  @override
  String get hipTurn => 'कूल्हे का घूमना';

  @override
  String get shoulderTilt => 'कंधे का झुकाव';

  @override
  String get hipTilt => 'कूल्हे का झुकाव';

  @override
  String get hipLateralShift => 'कूल्हे का साइड शिफ्ट';

  @override
  String get kneeAlignment => 'घुटने का संरेखण';

  @override
  String get footProgression => 'पैर की दिशा';

  @override
  String get heelAlignment => 'एड़ी का संरेखण';

  @override
  String get eyeLevel => 'आंखों का स्तर';

  @override
  String get mouthLevel => 'मुंह का स्तर';

  @override
  String get lumbarLevel => 'कमर का स्तर';

  @override
  String get hipAdduction => 'हिप एडक्शन/एबडक्शन';

  @override
  String get kneeValgusAngle => 'घुटनों के टकराने का कोण';

  @override
  String get qAngle => 'Q-कोण';

  @override
  String get ankleAngleAA => 'टखने का कोण';

  @override
  String get ankleHeelAngle => 'टखने-एड़ी का कोण';

  @override
  String get footDirection => 'पैर की दिशा';

  @override
  String get femurRotation => 'फीमर (जांघ) रोटेशन';

  @override
  String get kneePosition => 'घुटने की स्थिति';

  @override
  String get pelvicTiltPosterior => 'पेल्विस का झुकाव';

  @override
  String get heelRise => 'एड़ी का उठना';

  @override
  String get cvaName => 'गर्दन का लंबवत कोण';

  @override
  String get cmaName => 'खोपड़ी का क्षैतिज कोण';

  @override
  String get claName => 'गर्दन का कोण';

  @override
  String get tkaName => 'ऊपरी पीठ का कोण';

  @override
  String get llaName => 'निचली पीठ का कोण';

  @override
  String get ptaName => 'पेल्विक झुकाव कोण';

  @override
  String get nmaName => 'नाक-मुंह कोण';

  @override
  String get asaName => 'कंधे के ढलान का कोण';

  @override
  String get hnaName => 'सिर-गर्दन कोण';

  @override
  String get haaName => 'सिर-बांह कोण';

  @override
  String get noseEarAngle => 'नाक-कान कोण';

  @override
  String get normalState => 'सामान्य';

  @override
  String get abnormalState => 'ध्यान दें';

  @override
  String get cautionState => 'सावधानी';

  @override
  String get leftSide => 'बायां';

  @override
  String get rightSide => 'दायां';

  @override
  String get outside => 'बाहर';

  @override
  String get inside => 'अंदर';

  @override
  String get neutral => 'तटस्थ (Neutral)';

  @override
  String get inward => 'अंदर की ओर';

  @override
  String get outward => 'बाहर की ओर';

  @override
  String get pat => 'आगे झुकाव';

  @override
  String get ppt => 'पीछे झुकाव';

  @override
  String get diagnosisResult => 'विश्लेषण परिणाम';

  @override
  String get analyzedViews => 'विश्लेषण किए गए दृश्य';

  @override
  String get measurementValue => 'मान (Value)';

  @override
  String get overactiveMuscles => 'अति सक्रिय मांसपेशियां';

  @override
  String get underactiveMuscles => 'कम सक्रिय मांसपेशियां';

  @override
  String get gaitAnalysisReport => 'चाल (Gait) विश्लेषण रिपोर्ट';

  @override
  String get gaitSummaryTitle => 'चाल सारांश';

  @override
  String get abnormalGaitDiagnosisTitle => 'चाल पैटर्न की जांच';

  @override
  String get normalGait => 'सामान्य चाल';

  @override
  String get normalGaitMessage => 'सामान्य चाल';

  @override
  String get keyFramesTitle => 'मुख्य फ्रेम';

  @override
  String get cycleGraphsTitle => 'साइकिल ग्राफ';

  @override
  String get hipAngleGraph => 'कूल्हे का कोण';

  @override
  String get kneeAngleGraph => 'घुटने का कोण';

  @override
  String get ankleAngleGraph => 'टखने का कोण';

  @override
  String get footAngleGraph => 'पैर का कोण';

  @override
  String get shareResult => 'परिणाम साझा करें';

  @override
  String get pdfGeneratingMessage => 'PDF बन रहा है...';

  @override
  String get analysisDate => 'विश्लेषण की तारीख';

  @override
  String get totalStrides => 'कुल कदम (Strides):';

  @override
  String get totalSteps => 'कुल कदम (Steps):';

  @override
  String get avgStrideLength => 'औसत स्ट्राइड लंबाई:';

  @override
  String get avgStepLength => 'औसत कदम लंबाई:';

  @override
  String get avgStepWidth => 'औसत कदम चौड़ाई:';

  @override
  String get avgCadence => 'औसत ताल (Cadence):';

  @override
  String get avgStrideTime => 'औसत स्ट्राइड समय:';

  @override
  String get avgStepTime => 'औसत कदम समय:';

  @override
  String get avgWalkingSpeed => 'औसत चलने की गति:';

  @override
  String get heelStrike => 'एड़ी का जमीन पर आना';

  @override
  String get midStance => 'मध्य स्थिति';

  @override
  String get toeOff => 'पंजों से धक्का';

  @override
  String get midSwing => 'मध्य स्विंग';

  @override
  String get cycleEnd => 'साइकिल अंत';

  @override
  String get left => 'बायां';

  @override
  String get right => 'दायां';

  @override
  String get sideRight => 'दायां';

  @override
  String get sideLeft => 'बायां';

  @override
  String get summaryTab => 'सारांश';

  @override
  String get diagnosisTab => 'विश्लेषण';

  @override
  String get keyFramesTab => 'मुख्य फ्रेम';

  @override
  String get graphsTab => 'ग्राफ';

  @override
  String get noGaitCyclesFound => 'कोई चाल चक्र नहीं मिला।';

  @override
  String get noGaitPhasesFound => 'कोई चाल चरण नहीं मिला।';

  @override
  String get dataNotFound => 'डेटा नहीं मिला।';

  @override
  String get imageLoadFailed => 'इमेज लोड विफल';

  @override
  String get noImage => 'कोई इमेज नहीं';

  @override
  String get majorAngleMeasurements => 'प्रमुख कोण माप';

  @override
  String get measurementItem => 'मद';

  @override
  String get measuredAngle => 'मापा गया कोण';

  @override
  String get noGaitCyclesForGraph =>
      'ग्राफ के लिए कोई चाल चक्र उपलब्ध नहीं है।';

  @override
  String get pdfShareError => 'PDF साझा करने में विफल';

  @override
  String get diySettingTitle => 'वर्कआउट सेटिंग्स';

  @override
  String get autoStartWorkoutSettingTitle =>
      'डिफ़ॉल्ट ऑटो-स्टार्ट वर्कआउट सेटिंग्स';

  @override
  String get repsType => 'रेप्स (Reps)';

  @override
  String get timeType => 'समय';

  @override
  String get setsLabel => 'सेट्स';

  @override
  String get repsLabel => 'रेप्स';

  @override
  String get timeLabel => 'समय (सेकंड)';

  @override
  String get apply => 'लागू करें';

  @override
  String get save => 'सहेजें';

  @override
  String get restartExercise => 'पुनः आरंभ करें';

  @override
  String get trimVideoTitle => 'वीडियो ट्रिम करें';

  @override
  String get trimSave => 'सहेजें और विश्लेषण करें';

  @override
  String get trimLoading => 'वीडियो लोड हो रहा है...';

  @override
  String get trimError => 'वीडियो लोड करने में विफल';

  @override
  String get trimSaveSuccess => 'वीडियो सफलतापूर्वक सहेजा गया';

  @override
  String get slrResultUnder35 =>
      '35° से कम: संभवतः कूल्हे की सीमित गतिशीलता या तंग ग्लूट्स के कारण। पाइरिफॉर्मिस स्ट्रेचिंग और कूल्हे की गतिशीलता व्यायाम की सिफारिश की जाती है।';

  @override
  String get slrResult35to70 =>
      '35° ~ 70° : हैमस्ट्रिंग में जकड़न या पीठ के निचले हिस्से में अकड़न का संकेत। यदि तेज दर्द या झुनझुनी होती है, तो **कृपया रुकें और पेशेवर सलाह लें**।';

  @override
  String get slrResultOver70 =>
      '70° से अधिक: अच्छी लचीलापन सीमा। महसूस की गई कोई भी जकड़न संभवतः हैमस्ट्रिंग या कूल्हे की मांसपेशियों में कठोरता के कारण है।';

  @override
  String get diagnosisNormalMessage => 'बढ़िया संरेखण! स्वस्थ सीमा के भीतर।';

  @override
  String get diagnosisNoLogic =>
      'इस विश्लेषण प्रकार के लिए कोई विश्लेषण तर्क उपलब्ध नहीं है।';

  @override
  String get rightLeg => '[दायां पैर]';

  @override
  String get leftLeg => '[बायां पैर]';

  @override
  String get slrNoData =>
      'कोई पैर उठाने का लचीलापन टेस्ट माप डेटा उपलब्ध नहीं है।';

  @override
  String get slrAbnormalUnder35 =>
      'पैर उठाने का लचीलापन टेस्ट: ध्यान दें (< 35°)';

  @override
  String get slrPositive35to70 => 'पैर उठाने का लचीलापन टेस्ट: सीमित (35°~70°)';

  @override
  String get slrNegativeOver70 => 'पैर उठाने का लचीलापन टेस्ट: लचीला (> 70°)';

  @override
  String get cfsName => 'सिर आगे होने का पैटर्न';

  @override
  String get cesName => 'सपाट गर्दन पैटर्न';

  @override
  String get crsName => 'गर्दन घूमने का पैटर्न';

  @override
  String get wesaVarusName => 'कोहनी अंदर की ओर';

  @override
  String get wesaValgusName => 'कोहनी बाहर की ओर';

  @override
  String get tfsName => 'ऊपरी पीठ झुकने का पैटर्न';

  @override
  String get tesName => 'ऊपरी पीठ सीधी होने का पैटर्न';

  @override
  String get lesName => 'कमर सीधी होने का पैटर्न';

  @override
  String get lfsName => 'कमर झुकने का पैटर्न';

  @override
  String get lrsName => 'कमर घूमने का पैटर्न';

  @override
  String get patName => 'कमर का आगे झुकना';

  @override
  String get pptName => 'कमर का पीछे झुकना';

  @override
  String get kvarName => 'O-आकार के पैर';

  @override
  String get kvalName => 'X-आकार के पैर';

  @override
  String get haddsName => 'हिप एडक्शन पैटर्न';

  @override
  String get habdsName => 'हिप एबडक्शन पैटर्न';

  @override
  String get psName => 'सपाट पैर (Pronation)';

  @override
  String get ssName => 'ऊंचा तलवा (Supination)';

  @override
  String get idsName => 'टखने का कम मुड़ना';

  @override
  String get intoeingName => 'पैर अंदर की ओर (In-toeing)';

  @override
  String get outtoeingName => 'पैर बाहर की ओर (Out-toeing)';

  @override
  String get squatFeetTurnOut => 'पैर बाहर घूमते हैं';

  @override
  String get squatFeetFlatten => 'पैर सपाट हो जाते हैं';

  @override
  String get squatKneesInward => 'घुटने अंदर की ओर आते हैं';

  @override
  String get squatKneesOutward => 'घुटने बाहर की ओर जाते हैं';

  @override
  String get squatExcessiveLean => 'अत्यधिक आगे झुकना';

  @override
  String get squatLowBackArches => 'निचली पीठ मेहराबदार होती है';

  @override
  String get squatLowBackRounds => 'निचली पीठ गोल होती है';

  @override
  String get squatArmsFallForward => 'बाहें आगे गिरती हैं';

  @override
  String get squatHeelsRise => 'एड़ियां फर्श से उठती हैं';

  @override
  String get squatAsymmetricShift => 'असममित वजन शिफ्ट';

  @override
  String get descCFS =>
      'देखा गया पैटर्न: सिर का आगे होना \n\n[अनुशंसित रूटीन]\n1. चिन टक (Chin Tuck)\n2. ऊपरी पीठ का विस्तार\n3. दीवार के सहारे खड़ा होना\n4. ट्रैपेज़ियस रिलीज़ स्ट्रेच';

  @override
  String get descCES =>
      'देखा गया पैटर्न: सपाट गर्दन / गर्दन का ज्यादा मुड़ना \n\n[अनुशंसित रूटीन]\n1. डीप नेक फ्लेक्सर को मजबूत करना\n2. सिर के पीछे की मालिश\n3. कैट-काउ स्ट्रेच\n4. कंधे उचकाना (Shrugs)';

  @override
  String get descCRS =>
      'देखा गया पैटर्न: गर्दन घूमने में असंतुलन \n\n[अनुशंसित रूटीन]\n1. गर्दन घुमाने का स्ट्रेच\n2. कंधे की मांसपेशियों का स्ट्रेच\n3. ऊपरी पीठ का रोटेशन (Open Book)\n4. गर्दन को स्थिर रखना';

  @override
  String get descTFS =>
      'देखा गया पैटर्न: कूबड़ (Hunchback) \n\n[अनुशंसित रूटीन]\n1. फोम रोलर पर पीठ सीधी करना\n2. कोबरा पोज़\n3. बैंड को खींचना (Band Pull-apart)\n4. वॉल एंजल्स';

  @override
  String get descTES =>
      'देखा गया पैटर्न: सपाट पीठ (ऊपरी) \n\n[अनुशंसित रूटीन]\n1. बिल्ली जैसी मुद्रा (पीठ गोल करना)\n2. ऊपरी पीठ का रोटेशन\n3. सेरेटस एंटीरियर को मजबूत करना\n4. गहरी सांस लेना';

  @override
  String get descLES =>
      'देखा गया पैटर्न: मेहराबदार कमर (Lumbar Hyperextension) \n\n[अनुशंसित रूटीन]\n1. पेट को मजबूत करना (Dead Bug)\n2. हिप फ्लेक्सर स्ट्रेच (Lunge)\n3. हैमस्ट्रिंग को मजबूत करना (Bridge)\n4. प्लैंक';

  @override
  String get descLFS =>
      'देखा गया पैटर्न: सपाट पीठ (निचली) \n\n[अनुशंसित रूटीन]\n1. मैकेंजी एक्सटेंशन (Cobra)\n2. हैमस्ट्रिंग स्ट्रेच\n3. हिप फ्लेक्सर को मजबूत करना\n4. सुपरमैन पोज़';

  @override
  String get descLRS =>
      'देखा गया पैटर्न: कमर घूमने में असंतुलन \n\n[अनुशंसित रूटीन]\n1. धड़ घुमाने का स्ट्रेच\n2. साइड प्लैंक\n3. जिम बॉल रोटेशन\n4. बर्ड डॉग';

  @override
  String get descPAT =>
      'देखा गया पैटर्न: कमर का आगे झुकना \n\n[अनुशंसित रूटीन]\n1. कमर को पीछे झुकाने का अभ्यास\n2. कोर को मजबूत करना\n3. ग्लूट्स को मजबूत करना (Hip Thrust)\n4. जांघ के सामने का स्ट्रेच';

  @override
  String get descPPT =>
      'देखा गया पैटर्न: कमर का पीछे झुकना \n\n[अनुशंसित रूटीन]\n1. कमर को आगे झुकाने का अभ्यास\n2. हैमस्ट्रिंग स्ट्रेच\n3. पीठ की मांसपेशियों को मजबूत करना\n4. हिप फ्लेक्सर व्यायाम';

  @override
  String get descKVAL =>
      'देखा गया पैटर्न: घुटनों का टकराना \n\n[अनुशंसित रूटीन]\n1. ग्लूटस मेडियस को मजबूत करना\n2. बैंड के साथ स्क्वाट\n3. एक पैर पर संतुलन\n4. आर्क सपोर्ट व्यायाम';

  @override
  String get descKVAR =>
      'देखा गया पैटर्न: बाहर मुड़े पैर (Bow Legs) \n\n[अनुशंसित रूटीन]\n1. एडक्टर को मजबूत करना (Ball Squeeze)\n2. हैमस्ट्रिंग स्ट्रेच\n3. टखने की गतिशीलता व्यायाम\n4. लंज (संरेखण बनाए रखते हुए)';

  @override
  String get descHADDS =>
      'देखा गया पैटर्न: हिप एडक्शन \n\n[अनुशंसित रूटीन]\n1. ग्लूट को मजबूत करना (Side Leg Raise)\n2. फोम रोलर IT बैंड मालिश\n3. मॉन्स्टर वॉक (Band Walk)\n4. पाइरिफॉर्मिस स्ट्रेच';

  @override
  String get descHABDS =>
      'देखा गया पैटर्न: हिप एबडक्शन \n\n[अनुशंसित रूटीन]\n1. एडक्टर को मजबूत करना (Copenhagen Plank)\n2. पैर जोड़ने का व्यायाम\n3. पेल्विक लेवलिंग ड्रिल्स\n4. कोर बैलेंस व्यायाम';

  @override
  String get descPS =>
      'देखा गया पैटर्न: सपाट पैर (Low Arch) \n\n[अनुशंसित रूटीन]\n1. शॉर्ट फुट एक्सरसाइज\n2. एड़ी उठाना (Calf Raise)\n3. पंजों से तौलिया पकड़ना\n4. पोस्टीरियर टिबियालिस बैंड व्यायाम';

  @override
  String get descSS =>
      'देखा गया पैटर्न: ऊंचा तलवा (High Arch) \n\n[अनुशंसित रूटीन]\n1. तलवे की मालिश (Ball Roll)\n2. पिंडली का स्ट्रेच\n3. पेरोनियल को मजबूत करना\n4. कुशन पर संतुलन';

  @override
  String get descIDS =>
      'देखा गया पैटर्न: टखने का लचीलापन कम होना \n\n[अनुशंसित रूटीन]\n1. दीवार के सहारे पिंडली स्ट्रेच\n2. बैंड के साथ टखने को मोड़ना\n3. डीप स्क्वाट ड्रिल्स\n4. टखना घुमाना';

  @override
  String get descWesaIncrease =>
      'देखा गया पैटर्न: कोहनी बाहर की ओर \n\n[अनुशंसित रूटीन]\n1. कलाई के फ्लेक्सर को मजबूत करना\n2. फोरआर्म स्ट्रेच\n3. पकड़ मजबूत करने का व्यायाम\n4. ट्राइसेप्स को मजबूत करना';

  @override
  String get descWesaDecrease =>
      'देखा गया पैटर्न: कोहनी अंदर की ओर \n\n[अनुशंसित रूटीन]\n1. ट्राइसेप्स स्ट्रेच\n2. कंधे का बाहरी रोटेशन\n3. स्कैपुलर स्थिरता\n4. बांह फैलाने की गतिशीलता';

  @override
  String get descNoDetail =>
      'कोई अतिरिक्त व्यायाम अनुशंसा उपलब्ध नहीं है। बुनियादी स्ट्रेचिंग की सिफारिश की जाती है।';

  @override
  String get wesaIncreaseName => 'अत्यधिक कैरीइंग एंगल';

  @override
  String get wesaDecreaseName => 'कम कैरीइंग एंगल';

  @override
  String get golfExcessiveForwardBend => 'आगे की ओर अत्यधिक झुकना';

  @override
  String get golfExcessiveForwardBendDesc =>
      'बहुत आगे झुकने से गुरुत्वाकर्षण का केंद्र बदल जाता है और रोटेशन में बाधा आती है।';

  @override
  String get golfInsufficientForwardBend => 'बहुत सीधे खड़े होना';

  @override
  String get golfInsufficientForwardBendDesc =>
      'सपाट स्विंग आर्क के कारण शॉट्स ऊपर या पतले लग सकते हैं।';

  @override
  String get golfAddressForwardBendUnit => '(झुकाव)';

  @override
  String get golfExcessiveKneeFlex => 'घुटने बहुत मुड़े होना';

  @override
  String get golfExcessiveKneeFlexDesc =>
      'स्विंग के दौरान अत्यधिक ऊर्ध्वाधर आंदोलन सटीक प्रभाव को कठिन बनाता है।';

  @override
  String get golfInsufficientKneeFlex => 'कठोर पैर';

  @override
  String get golfInsufficientKneeFlexDesc =>
      'कठोर निचला शरीर धड़ के सुचारू रोटेशन में बाधा डालता है।';

  @override
  String get golfAddressKneeFlexUnit => '(फ्लेक्स)';

  @override
  String get golfInsufficientShoulderTurn => 'अपर्याप्त कंधे का रोटेशन';

  @override
  String get golfInsufficientShoulderTurnDesc =>
      'शरीर के घूमने की कमी से दूरी (distance) कम हो जाती है।';

  @override
  String golfTargetDegreeOver(String degree) {
    return 'लगभग $degree° या अधिक';
  }

  @override
  String get golfInsufficientXFactor => 'अपर्याप्त एक्स-फैक्टर';

  @override
  String get golfInsufficientXFactorDesc =>
      'कंधे और कूल्हे एक साथ घूमते हैं, शक्ति उत्पन्न करने में विफल रहते हैं।';

  @override
  String get golfSway => 'स्वे (Sway)';

  @override
  String get golfSwayDesc =>
      'बैकस्विंग के दौरान कूल्हे का अत्यधिक साइड मूवमेंट। यह रोटेशन अक्ष को तोड़ता है।';

  @override
  String get golfShiftUnit => '% शिफ्ट';

  @override
  String get golfShiftWithinUnit => '% भीतर';

  @override
  String get golfInsufficientPelvicRotation => 'अपर्याप्त हिप रोटेशन';

  @override
  String get golfInsufficientPelvicRotationDesc =>
      'क्लब के पास होने के लिए जगह की कमी से केवल हाथों वाला स्विंग होता है।';

  @override
  String get golfSlide => 'स्लाइड (Slide)';

  @override
  String get golfSlideDesc =>
      'इम्पैक्ट पर लक्ष्य की ओर कूल्हे का अत्यधिक साइड स्लाइड। रोटेशन पर धक्का हावी हो जाता है।';

  @override
  String get hipRotationAxis => 'हिप रोटेशन (अक्ष)';

  @override
  String get shoulderRotationAxis => 'शोल्डर रोटेशन (अक्ष)';

  @override
  String get viewRecommendedExercise => 'अनुशंसित व्यायाम देखें';

  @override
  String get golfAnalysis => 'गोल्फ विश्लेषण';

  @override
  String get swingGraphsTitle => 'स्विंग ग्राफ';

  @override
  String get summaryDiagnosis => 'सारांश और विश्लेषण';

  @override
  String get phase => 'चरण';

  @override
  String get golfAnalysisReport => 'गोल्फ विश्लेषण रिपोर्ट';

  @override
  String get diagnosis => 'विश्लेषण';

  @override
  String get normalRange => 'सामान्य सीमा';

  @override
  String get description => 'विवरण';

  @override
  String get movementAnalysisReport => 'गतिविधि विश्लेषण रिपोर्ट';

  @override
  String get angleRangeSummary => 'कोण सीमा सारांश';

  @override
  String get minAngle => 'न्यूनतम कोण';

  @override
  String get maxAngle => 'अधिकतम कोण';

  @override
  String get averageCycleGraphs => 'औसत साइकिल ग्राफ';

  @override
  String get average => 'औसत';

  @override
  String get rangeOfMotion => 'गति की सीमा (ROM)';

  @override
  String get noKeyFramesFound => 'प्रदर्शित करने के लिए कोई की-फ्रेम नहीं।';

  @override
  String get noMovementCyclesFound =>
      'ग्राफ बनाने के लिए कोई डेटा उपलब्ध नहीं है।';

  @override
  String get desc_default =>
      'इस व्यायाम के लिए विस्तृत विवरण अभी उपलब्ध नहीं है।';

  @override
  String get desc_tfl_st =>
      'अपनी पीठ के बल लेट जाएं। पैरों को कंधे की चौड़ाई में रखें और घुटने मोड़ें। स्ट्रेच करने वाले पैर को दूसरे घुटने पर रखें। अपने धड़ को ऊपर वाले पैर की तरफ मोड़ें। अपने घुटने को नीचे दबाएं। 15 सेकंड तक रोकें और जांघ के बाहरी हिस्से में खिंचाव महसूस करें।';

  @override
  String get desc_tflroll_rel =>
      'अपनी करवट लेटें और फोम रोलर को अपने बाहरी कूल्हे (TFL) के नीचे रखें। अपने ऊपरी शरीर को अपनी कोहनी से सहारा दें। धीरे-धीरे ऊपर और नीचे रोल करें।';

  @override
  String get desc_cheststretchlunge_ex =>
      'दीवार के पास साइड में खड़े हों। दीवार के पास वाले हाथ की कोहनी को 90 डिग्री पर मोड़ें और दीवार पर रखें। उसी तरफ के पैर को आगे लंज स्थिति में रखें। सामने वाले घुटने को मोड़ें और धड़ को आगे धकेलें। 15 सेकंड तक रोकें।';

  @override
  String get desc_cheststretchwall_ex =>
      'एक कोने की ओर मुंह करके खड़े हों। कोहनियों को 90 डिग्री पर मोड़कर बाहों को कंधे की ऊंचाई तक उठाएं और दीवारों पर रखें। एक पैर आगे बढ़ाएं और धीरे से कोने की ओर झुकें। 15 सेकंड तक रोकें।';

  @override
  String get desc_cheststretcharmlunge_ex =>
      'खड़े होकर शुरुआत करें। लंज में आगे बढ़ें। अपनी कोहनी को 90 डिग्री मोड़ें और अपनी बांह दीवार पर रखें। अपनी छाती को दीवार की ओर धकेलें। 15 सेकंड तक रोकें।';

  @override
  String get desc_scapularmoquadbackward_ex =>
      'अपने हाथों और घुटनों पर आएं। कोहनियों को सीधा रखें और अपनी हथेलियों से फर्श को मजबूती से धक्का दें ताकि आपके कंधे के ब्लेड अलग हो जाएं। कंधे के ब्लेड की गति पर ध्यान दें।';

  @override
  String get desc_levaterscapular_st =>
      'कुर्सी पर सीधे बैठें और कंधे को नीचे रखने के लिए सीट के किनारे को पकड़ें। अपने सिर को दूसरी तरफ झुकाएं और धीरे से अपनी ठुड्डी को अपनी बगल की ओर घुमाएं। खिंचाव महसूस करें।';

  @override
  String get desc_scapularstability90t_ex =>
      'सीधे खड़े हों और अपनी बाहों को 90 डिग्री के कोण पर साइड में उठाएं (\'T\' आकार)। अपने कंधों को पीछे की ओर घुमाएं, उन्हें ऊपर न उठाएं। अपने कंधे के ब्लेड को रीढ़ की ओर भींचें।';

  @override
  String get desc_scapularstability90w_ex =>
      'सीधे खड़े हों और अपनी कोहनियों को मोड़कर \'W\' आकार बनाएं। अपने कंधों को पीछे की ओर घुमाएं। अपने कंधे के ब्लेड को रीढ़ की ओर भींचें।';

  @override
  String get desc_scapularstabilityutinhibition_ex =>
      'सीधे खड़े हों। अपने कंधों को कानों की ओर थोड़ा ऊपर उठाएं, फिर सांस छोड़ते हुए कंधों को फर्श की ओर नीचे करें। ऊपरी ट्रेपेज़ियस में तनाव को कम करें।';

  @override
  String get desc_scapularstabilityutactivation_ex =>
      'सीधे खड़े हों। अपने कंधों को अपने कानों की ओर जितना हो सके ऊपर उठाएं। थोड़ी देर रुकें और फिर धीरे-धीरे आराम करें।';

  @override
  String get desc_proneii_ex =>
      'पेट के बल लेटें और अपनी बाहों को सिर के ऊपर \'11\' आकार में फैलाएं। माथे को फर्श पर रखें। सांस छोड़ें और दोनों बाहों को उठाएं। कंधों को कानों से दूर रखें।';

  @override
  String get desc_pronet_ex =>
      'पेट के बल लेटें और अपनी बाहों को \'T\' आकार में फैलाएं। सांस छोड़ें और दोनों बाहों को उठाएं। अपने कंधे के ब्लेड को रीढ़ की ओर इकट्ठा करें।';

  @override
  String get desc_pronew_ex =>
      'पेट के बल लेटें और अपनी कोहनियों को मोड़कर \'W\' आकार बनाएं। सांस छोड़ें और दोनों बाहों को उठाएं। अपने कंधे के ब्लेड को नीचे खींचें।';

  @override
  String get desc_proney_ex =>
      'पेट के बल लेटें और अपनी बाहों को \'Y\' आकार में फैलाएं। सांस छोड़ें और दोनों बाहों को उठाएं। कंधों को ऊपर उठाने से बचें।';

  @override
  String get desc_foamhipflexkneeflex_ex =>
      'फोम रोलर को कूल्हों के नीचे रखकर पीठ के बल लेटें। दोनों घुटनों को मोड़कर सांस लें। सांस छोड़ते हुए, एक पैर को फर्श पर नीचे करें जबकि दूसरे घुटने को अपनी छाती की ओर खींचे।';

  @override
  String get desc_foam_hipflexkneeext_ex =>
      'फोम रोलर को कूल्हों के नीचे रखकर पीठ के बल लेटें। दोनों पैरों को छत की ओर फैलाएं। एक घुटने को मोड़ें और छाती से लगाएं, जबकि दूसरे पैर को सीधा नीचे की ओर बढ़ाएं।';

  @override
  String get desc_hipflexor_st =>
      'घुटने के बल लंज स्थिति में आएं। धड़ को सीधा रखते हुए, अपने सामने वाले घुटने को मोड़ें ताकि पेल्विस आगे बढ़े। अपने कोर को व्यस्त रखें और थोड़ा पीछे झुकें।';

  @override
  String get desc_foam_hipflexstre_ex =>
      'फोम रोलर को अपने त्रिक (sacrum) के नीचे रखकर पीठ के बल लेटें। एक घुटने को अपनी छाती से लगाएं। दूसरे पैर को सीधा फैलाएं और उसे फर्श की ओर आराम दें।';

  @override
  String get desc_foam_hiprfstre_ex =>
      'लंज स्थिति में शुरुआत करें जिसमें एक घुटना फर्श पर हो। अपने ऊपरी शरीर को सीधा रखते हुए, धीरे से अपने पेल्विस को आगे धकेलें। अपने पिछले पैर को पकड़ें और इसे अपने नितंबों की ओर खींचें।';

  @override
  String get desc_hipadductorbridgeball_ex =>
      'घुटनों को मोड़कर पीठ के बल लेटें और उनके बीच एक गेंद रखें। अपने कूल्हों को उठाते समय अपनी जांघों से गेंद को मजबूती से दबाएं।';

  @override
  String get desc_hipadductorsideplanklv1_ex =>
      'अपनी करवट लेटें और अपने ऊपरी टखने को बेंच पर रखें। अपने शरीर को एक सीधी रेखा में बनाने के लिए अपने ऊपरी पैर की ताकत का उपयोग करके अपने कूल्हों को उठाएं।';

  @override
  String get desc_hipadductorsideplanklv2_ex =>
      'अपनी करवट लेटें और ऊपरी टखने को बेंच पर रखें। अपने कूल्हों को उठाएं और साथ ही अपने निचले पैर को फर्श से ऊपर उठाएं।';

  @override
  String get desc_hipadductorsidelegraise_ex =>
      'अपनी करवट लेटें। अपने ऊपरी घुटने को मोड़ें और पैर को फर्श पर रखें। अपने निचले पैर को सीधा रखें और इसे छत की ओर उठाएं।';

  @override
  String get desc_foam_hipcircle_ex =>
      'फोम रोलर को कूल्हों के नीचे रखकर पीठ के बल लेटें और दोनों पैरों को छत की ओर फैलाएं। दोनों पैरों से बड़े गोले बनाएं।';

  @override
  String get desc_foam_hiprela =>
      'फोम रोलर को कूल्हों के नीचे रखकर पीठ के बल लेटें। घुटनों को मोड़कर, धीरे-धीरे अपने पैरों को एक तरफ से दूसरी तरफ हिलाएं।';

  @override
  String get desc_pelvicanteriortilt_ex =>
      'घुटनों को मोड़कर पीठ के बल लेटें। सांस लें और अपनी पीठ के निचले हिस्से को फर्श से ऊपर उठाएं (आर्च बनाएं)।';

  @override
  String get desc_foam_hiponecircle_ex =>
      'फोम रोलर को कूल्हों के नीचे रखकर पीठ के बल लेटें। एक पैर को सीधा रखें और दूसरे को छत की ओर उठाकर हवा में गोला बनाएं।';

  @override
  String get desc_pelvicposteiortilt_ex =>
      'घुटनों को मोड़कर पीठ के बल लेटें। सांस छोड़ें और अपनी नाभि को फर्श की ओर खींचकर अपनी पीठ के निचले हिस्से को जमीन पर दबाएं।';

  @override
  String get desc_adductfrogleg_st =>
      'हाथों और घुटनों पर आएं और घुटनों को जितना हो सके चौड़ा करें। अपने कूल्हों को पीछे अपनी एड़ियों की ओर धकेलें।';

  @override
  String get desc_adductbackward_st =>
      'हाथों और घुटनों पर आएं। जिस पैर को स्ट्रेच करना है उसे साइड में फैलाएं। अपनी हथेलियों से फर्श को धक्का दें और कूल्हों को पीछे ले जाएं।';

  @override
  String get desc_foam_hipadduct_ex =>
      'फोम रोलर को कूल्हों के नीचे रखकर पीठ के बल लेटें। अपने घुटनों को चौड़ा करें और फिर धीरे-धीरे उन्हें एक साथ लाएं।';

  @override
  String get desc_latstretchquadruped_ex =>
      'हाथों और घुटनों पर आएं। अपने कूल्हों को एड़ियों की ओर नीचे करें और अपनी बाहों को आगे बढ़ाएं। अपनी छाती को फर्श की ओर दबाएं।';

  @override
  String get desc_scapularretraction_ex =>
      'सीधे खड़े हों और कोहनियों को छाती की ऊंचाई पर मोड़ें। कोहनियों को पीछे खींचें और अपने कंधे के ब्लेड को रीढ़ की ओर मजबूती से भींचें।';

  @override
  String get desc_quadrupedchin_ex =>
      'चौपाया स्थिति में, फर्श की ओर देखें। अपनी ठुड्डी को अपनी गर्दन की ओर धीरे से दबाएं जैसे कि \'डबल चिन\' बना रहे हों।';

  @override
  String get desc_quadbackward_ex =>
      'चौपाया स्थिति में, हथेलियों से फर्श को धक्का दें और धीरे-धीरे अपने कूल्हों को एड़ियों की ओर पीछे ले जाएं। रीढ़ को तटस्थ रखें।';

  @override
  String get desc_quadrupedheadrot_ex =>
      'चौपाया स्थिति में। रीढ़ को सीधा रखें। अपने कंधे के ऊपर देखने के लिए धीरे-धीरे अपने सिर को घुमाएं।';

  @override
  String get desc_catcamel_ex =>
      'चौपाया स्थिति में। अपनी पीठ को गोल करें और रीढ़ को छत की ओर उठाएं। फिर नाभि को फर्श की ओर नीचे करें और सामने देखें।';

  @override
  String get desc_quadforward_ex =>
      'चौपाया स्थिति में। अपने वजन को हथेलियों पर सहारा दें और धीरे-धीरे अपने शरीर को आगे शिफ्ट करें जब तक कि कंधे कलाई से आगे न निकल जाएं।';

  @override
  String get desc_supineelechinrot_ex =>
      'पीठ के बल लेटें। ठुड्डी को गर्दन की ओर दबाएं। टक बनाए रखते हुए, धीरे-धीरे अपने सिर को एक तरफ से दूसरी तरफ घुमाएं।';

  @override
  String get desc_supinechinele_ex =>
      'पीठ के बल लेटें। छत की ओर देखें और ठुड्डी को गर्दन की ओर दबाएं (\'डबल चिन\')। सिर को फर्श से न उठाएं।';

  @override
  String get desc_supine_headrot_ex =>
      'पीठ के बल लेटें। ठुड्डी को गर्दन की ओर दबाएं और सिर को धीरे-धीरे एक तरफ से दूसरी तरफ घुमाएं।';

  @override
  String get desc_supinechin_ex =>
      'पीठ के बल लेटें। छत की ओर देखें और अपनी ग्रीवा रीढ़ को संरेखित करने के लिए ठुड्डी को गर्दन की ओर दबाएं।';

  @override
  String get desc_supine_headelechin_ex =>
      'पीठ के बल लेटें और सिर को फर्श से लगभग 1-2 सेमी ऊपर उठाएं। अपने घुटनों को देखें और ठुड्डी को कॉलरबोन की ओर दबाएं।';

  @override
  String get desc_rhomboidstretchquadruped_ex =>
      'चौपाया स्थिति में। जिस बांह को स्ट्रेच करना है उसे विपरीत बगल के नीचे गहराई तक पहुंचाएं।';

  @override
  String get desc_gluteusmaxfroglift_ex =>
      'पीठ के बल लेटें, पैरों के तलवे आपस में मिले हों। अपने कूल्हों को छत की ओर उठाने के लिए पैरों के बाहरी किनारों को फर्श में दबाएं।';

  @override
  String get desc_gluteusmaxdfkneflexleglift_ex =>
      'पेट के बल लेटें। एक घुटने को 90 डिग्री पर मोड़ें। अपने पैर को छत की ओर धक्का देकर जांघ को फर्श से उठाएं।';

  @override
  String get desc_gluteusmaxdfkneextleglift_ex =>
      'पेट के बल लेटें। घुटने को सीधा रखें और पंजों को अपनी ओर खींचें। अपने ग्लूट्स का उपयोग करके पैर को छत की ओर उठाएं।';

  @override
  String get desc_gluteusmaxpfkneflexleglift_ex =>
      'पेट के बल लेटें। एक घुटने को 90 डिग्री पर मोड़ें। अपनी जांघ को फर्श से ऊपर उठाने के लिए ग्लूट्स का उपयोग करें।';

  @override
  String get desc_gluteusmaxopfkneextleglift_ex =>
      'पेट के बल लेटें। घुटने को सीधा रखें और पंजों को छत की ओर तानें। पैर को छत की ओर उठाएं।';

  @override
  String get desc_gluteusmaxstandleglift_ex =>
      'दीवार के सहारे खड़े हों। एक घुटने को 90 डिग्री पर मोड़ें और अपने ग्लूट्स का उपयोग करके पैर को पीछे उठाएं।';

  @override
  String get desc_sitkneeupdown_ex =>
      'कुर्सी पर बैठें और एक पैर सीधा करें। अपने पैर के साथ छोटे ऊपर-नीचे पल्स करें।';

  @override
  String get desc_sitkneeextband_ex =>
      'कुर्सी पर बैठें, टखने पर बैंड लगाएं। धीरे-धीरे अपने घुटने को सीधा करें।';

  @override
  String get desc_bridgekneeext_ex =>
      'पीठ के बल लेटें, एक घुटना मुड़ा हुआ। दूसरे पैर को सीधा छत की ओर उठाएं और धीरे-धीरे नीचे करें।';

  @override
  String get desc_bridgekneeext_exhold =>
      'पीठ के बल लेटें, एक घुटना मुड़ा हुआ। दूसरे पैर को सीधा करें और कूल्हों को थोड़ा उठाएं। स्थिति को बनाए रखें।';

  @override
  String get desc_bridgekneeextcircle_ex =>
      'पीठ के बल लेटें, एक घुटना मुड़ा हुआ। दूसरे पैर को सीधा करें और कूल्हों को उठाएं। हवा में छोटे गोले बनाएं।';

  @override
  String get desc_towelkneeext_exhold =>
      'फर्श पर बैठें, घुटने के नीचे तौलिया रखें। घुटने के पिछले हिस्से को तौलिये में दबाएं।';

  @override
  String get desc_foamkneeext_exhold =>
      'फर्श पर बैठें, घुटने के नीचे फोम रोलर रखें। अपने घुटने को सीधा करें ताकि एड़ी फर्श से उठ जाए।';

  @override
  String get desc_deadliftwallsingleleg_ex =>
      'दीवार के सहारे खड़े हों। एक पैर को सीधा पीछे करते हुए धड़ को आगे झुकाएं। सीधी रेखा बनाए रखें।';

  @override
  String get desc_deadliftsingleleg_ex =>
      'एक पैर पर खड़े हों। दूसरे पैर को सीधा पीछे करते हुए कूल्हों से झुकें।';

  @override
  String get desc_deadliftsinglelegfixed_ex =>
      'खड़े हों और एक पैर पीछे कुर्सी पर रखें। अपनी पीठ सीधी रखते हुए कूल्हों से आगे झुकें।';

  @override
  String get desc_deadbug_ex =>
      'पीठ के बल लेटें, हाथ और पैर हवा में। विपरीत हाथ और पैर को धीरे-धीरे जमीन की ओर बढ़ाएं।';

  @override
  String get desc_balldeadbug_ex =>
      'पीठ के बल लेटें और हाथों-घुटनों के बीच गेंद पकड़ें। विपरीत हाथ और पैर को बढ़ाएं।';

  @override
  String get desc_deadbugcore_ex =>
      'पीठ के बल लेटें। सांस छोड़ें और पेल्विस को पीछे झुकाएं। पैरों को छत की ओर और बाहों को आगे बढ़ाएं।';

  @override
  String get desc_ecalfraiseev_ex =>
      'सीधे खड़े हों। एड़ियों को उठाते समय पैरों के बाहरी किनारों (छोटी उंगलियों) पर जोर दें।';

  @override
  String get desc_incalfraise_ex =>
      'सीधे खड़े हों। एड़ियों को उठाते समय पैरों के भीतरी किनारों पर जोर दें।';

  @override
  String get desc_calrasie_ex =>
      'सीधे खड़े हों। पंजों पर जोर देकर एड़ियों को ऊपर उठाएं।';

  @override
  String get desc_kneeflecalfraise_ex =>
      'घुटनों को थोड़ा मोड़कर खड़े हों। इस स्थिति में एड़ियों को उठाएं।';

  @override
  String get desc_heelraiseball_ex =>
      'एड़ियों के बीच गेंद रखकर खड़े हों। गेंद को दबाते हुए एड़ियों को उठाएं।';

  @override
  String get desc_obliquelunge_ex =>
      'सीधे खड़े हों। एक पैर को तिरछा पीछे ले जाएं (जैसे कर्त्सी)। नीचे झुकें और उठें।';

  @override
  String get desc_reverselunge_ex =>
      'सीधे खड़े हों। एक पैर पीछे ले जाएं और दोनों घुटनों को 90 डिग्री पर मोड़ें।';

  @override
  String get desc_minilunge_ex =>
      'छोटे कदम के साथ खड़े हों। घुटनों को थोड़ा मोड़कर कूल्हों को नीचे करें (मिनी लंज)।';

  @override
  String get desc_sidelunge_ex =>
      'सीधे खड़े हों। एक पैर को साइड में फैलाएं और उस तरफ झुकें।';

  @override
  String get desc_forwardlunge_ex =>
      'आगे कदम बढ़ाएं और कूल्हों को नीचे करें जब तक कि दोनों घुटने 90 डिग्री पर न हों।';

  @override
  String get desc_lungetwistbackward_ex =>
      'पीछे लंज करें। अपने धड़ को सामने वाले पैर की ओर घुमाएं।';

  @override
  String get desc_lungetwistforward_ex =>
      'आगे लंज करें। अपने धड़ को सामने वाले पैर की ओर घुमाएं।';

  @override
  String get desc_neckstretcharmopen_ex =>
      'बैठें या खड़े हों। एक हाथ साइड में फैलाएं। सिर को विपरीत कंधे की ओर झुकाएं।';

  @override
  String get desc_necktractionocciput_ex =>
      'सिर के पीछे उंगलियां फंसाएं। सिर को धीरे से ऊपर खींचें।';

  @override
  String get desc_neckisometriclateral_ex =>
      'सिर को अपनी हथेली के खिलाफ साइड में दबाएं, लेकिन सिर को हिलने न दें।';

  @override
  String get desc_neckisometricextension_ex =>
      'सिर के पिछले हिस्से को हाथों के खिलाफ दबाएं, सिर को स्थिर रखें।';

  @override
  String get desc_neckisometricrotation_ex =>
      'सिर को घुमाने की कोशिश करें लेकिन हाथ से रोकें।';

  @override
  String get desc_necktractionchin_ex =>
      'ठुड्डी के नीचे मुट्ठी रखें। मुट्ठी से ठुड्डी को ऊपर की ओर धकेलें।';

  @override
  String get desc_neckextensionrange_ex =>
      'सीधे बैठें। धीरे-धीरे सिर को पीछे झुकाएं और छत की ओर देखें।';

  @override
  String get desc_neckrotationrange_ex =>
      'धीरे-धीरे सिर को एक तरफ घुमाएं, फिर दूसरी तरफ।';

  @override
  String get desc_monsterwalkside_ex =>
      'स्क्वाट स्थिति में साइड में कदम बढ़ाएं।';

  @override
  String get desc_monsterwalkforward_ex =>
      'स्क्वाट स्थिति में तिरछा आगे कदम बढ़ाएं।';

  @override
  String get desc_monsterwalkstationaryforward_ex =>
      'स्क्वाट स्थिति में एक पैर आगे बढ़ाएं और फिर वापस लाएं।';

  @override
  String get desc_ankleeversionseatedband_ex =>
      'बैठें, बैंड को पैर के चारों ओर लपेटें। पैर की उंगलियों को बाहर की ओर धकेलें।';

  @override
  String get desc_ankleinversionseatedband_ex =>
      'बैठें, बैंड को पैर के चारों ओर लपेटें। पैर के तलवे को अंदर की ओर मोड़ें।';

  @override
  String get desc_anklemobilitywriting_ex =>
      'पैर को हवा में उठाकर अपने अंगूठे से अक्षर लिखें।';

  @override
  String get desc_anklemobilitybandlunge_ex =>
      'टखने पर बैंड लगाकर लंज करें। घुटने को पंजों से आगे ले जाएं।';

  @override
  String get desc_anklemobilityplantarflexionband_ex =>
      'बैठें, बैंड को पंजों के चारों ओर लपेटें। पंजों को नीचे की ओर धकेलें।';

  @override
  String get desc_anklemobilitystandingdorsiflexionband_ex =>
      'बैंड को पीछे एंकर करें और सामने वाले टखने पर लपेटें। घुटने को आगे बढ़ाएं।';

  @override
  String get desc_anklemobilityseateddorsiflexionband_ex =>
      'बैठें, बैंड को पंजों पर लपेटें। पंजों को अपनी ओर खींचें।';

  @override
  String get desc_footmuscle_rel => 'पैर के तलवे को मसाज टूल पर रोल करें।';

  @override
  String get desc_seatbandrow_ex =>
      'बैठकर या खड़े होकर बैंड को दोनों हाथों से पीछे खींचे।';

  @override
  String get desc_bandhight_ex =>
      'हाथों को ऊपर उठाकर बैंड पकड़ें। बैंड को साइड में खींचें।';

  @override
  String get desc_bandpullquadruped_ex =>
      'चौपाया स्थिति में। एक हाथ से बैंड को पीछे खींचे।';

  @override
  String get desc_bandpulltrunkextension_ex =>
      'खड़े होकर बैंड पकड़ें। धड़ को सीधा करने के लिए ऊपर उठें।';

  @override
  String get desc_bandpulltrunkrotation_ex =>
      'साइड में खड़े होकर बैंड पकड़ें। धड़ को घुमाते हुए बैंड को ऊपर खींचें।';

  @override
  String get desc_bandpullapart_ex =>
      'बैंड को छाती के सामने पकड़ें। बाहों को साइड में फैलाएं।';

  @override
  String get desc_bandpullstandingrow1_ex =>
      'झुककर खड़े हों। कोहनियों को पीछे खींचे।';

  @override
  String get desc_bandpullstandingrow2_ex =>
      'सीधे खड़े हों। कोहनियों को शरीर के पास रखते हुए बैंड को पीछे खींचे।';

  @override
  String get desc_bandpullfacepull_ex =>
      'बैंड को चेहरे की ओर खींचे, कोहनियों को ऊंचा रखें।';

  @override
  String get desc_briddog_ex =>
      'चौपाया स्थिति में। विपरीत हाथ और पैर को सीधा फैलाएं।';

  @override
  String get desc_wallarmelev_ex =>
      'दीवार से पीठ लगाकर खड़े हों। बाहों को दीवार पर ऊपर स्लाइड करें।';

  @override
  String get desc_wallarmelevheadrot_ex =>
      'दीवार से पीठ लगाकर एक हाथ उठाएं और सिर को उस तरफ घुमाएं।';

  @override
  String get desc_wallarmelevchinin_ex =>
      'दीवार से पीठ लगाकर, ठुड्डी को अंदर दबाते हुए हाथ उठाएं।';

  @override
  String get desc_wallfacingpushheadrot_ex =>
      'दीवार की ओर मुंह करके हाथ ऊपर रखें। सिर को घुमाएं।';

  @override
  String get desc_wallsilde_ex =>
      'दीवार की ओर मुंह करके हाथों को ऊपर स्लाइड करें।';

  @override
  String get desc_bridgewband_ex => 'कूल्हों पर बैंड रखकर ब्रिज करें।';

  @override
  String get desc_bridgewball_ex => 'घुटनों के बीच गेंद रखकर ब्रिज करें।';

  @override
  String get desc_bridgeoneleglift_ex => 'एक पैर पर ब्रिज करें।';

  @override
  String get desc_bridge_ex => 'घुटनों को मोड़कर कूल्हों को ऊपर उठाएं (ब्रिज)।';

  @override
  String get desc_antscalene_st =>
      'कॉलरबोन पर हाथ रखें। सिर घुमाएं और ऊपर देखें।';

  @override
  String get desc_midscalene_st =>
      'कॉलरबोन पर हाथ रखें। सिर को साइड में झुकाएं।';

  @override
  String get desc_postscalene_st =>
      'कॉलरबोन पर हाथ रखें। सिर को उसी तरफ की बगल की ओर घुमाएं।';

  @override
  String get desc_sideplank_ex =>
      'करवट लेकर कोहनी पर शरीर को उठाएं (साइड प्लैंक)।';

  @override
  String get desc_sideplankkneebenthalf_ex =>
      'घुटनों को मोड़कर साइड प्लैंक करें।';

  @override
  String get desc_sideplankkneeextendedhalf_ex =>
      'पैरों को सीधा रखकर साइड प्लैंक करें।';

  @override
  String get desc_sideplankkneeextendedarmextended_ex =>
      'साइड प्लैंक में ऊपर वाला हाथ उठाएं।';

  @override
  String get desc_flexuppertrapezius_st =>
      'कुर्सी के नीचे हाथ रखें। सिर को विपरीत कंधे की ओर खींचें।';

  @override
  String get desc_sideuppertrapezius_st =>
      'कुर्सी के नीचे हाथ रखें। सिर को विपरीत दिशा में झुकाएं।';

  @override
  String get desc_superman_ex =>
      'पेट के बल लेटकर बाहों और पैरों को एक साथ उठाएं।';

  @override
  String get desc_supermanoneleglift_ex =>
      'पेट के बल लेटकर विपरीत हाथ और पैर को उठाएं।';

  @override
  String get desc_ballwsquat_ex => 'घुटनों के बीच गेंद रखकर स्क्वाट करें।';

  @override
  String get desc_squat_ex => 'सामान्य स्क्वाट करें।';

  @override
  String get desc_widesquat_ex => 'पैरों को चौड़ा करके स्क्वाट करें।';

  @override
  String get desc_minisquat_ex => 'हल्का स्क्वाट करें (45 डिग्री)।';

  @override
  String get desc_smosquat_ex => 'चौड़े पैरों के साथ गहरा स्क्वाट (सूमो)।';

  @override
  String get desc_dumbellsquat_ex => 'डंबल पकड़कर स्क्वाट करें।';

  @override
  String get desc_squatonelegfixedquadriceps_ex =>
      'एक पैर पीछे रखकर स्क्वाट करें (क्वाड फोकस)।';

  @override
  String get desc_squatonelegfixedglute_ex =>
      'एक पैर पीछे रखकर स्क्वाट करें (ग्लूट फोकस)।';

  @override
  String get desc_achillesstretchwall_ex =>
      'दीवार के सहारे पिंडली और एड़ी का स्ट्रेच।';

  @override
  String get desc_serratusanteriorpushpluselbow_ex =>
      'कोहनियों पर प्लैंक स्थिति में ऊपरी पीठ को गोल करें।';

  @override
  String get desc_serratusanteriorpushplus_ex =>
      'हथेलियों पर प्लैंक स्थिति में फर्श को धक्का दें।';

  @override
  String get desc_serratusanteriorsupinepushplusband_ex =>
      'पीठ के बल लेटकर बैंड के साथ मुट्ठी को ऊपर धकेलें।';

  @override
  String get desc_serratusanteriorsupinepushplus_ex =>
      'पीठ के बल लेटकर उंगलियों को छत की ओर धकेलें।';

  @override
  String get desc_serratusanteriorstandingpushplusband_ex =>
      'खड़े होकर बैंड के साथ मुट्ठी को आगे धकेलें।';

  @override
  String get desc_shouldermoflexion_ex =>
      'सीधे खड़े होकर बाहों को सामने से ऊपर उठाएं।';

  @override
  String get desc_shouldermoabduction_ex =>
      'सीधे खड़े होकर बाहों को साइड से ऊपर उठाएं।';

  @override
  String get desc_shouldermoir_ex =>
      'तौलिये के साथ पीठ के पीछे हाथ स्लाइड करें।';

  @override
  String get desc_shouldermoext_ex =>
      'दीवार के पास खड़े होकर पीछे वाली बांह को दीवार पर रखें और स्क्वाट करें।';

  @override
  String get desc_chinsidelying_ex =>
      'करवट लेटकर ठुड्डी को अंदर करें और सिर को पीछे झुकाएं।';

  @override
  String get desc_piriformis_st =>
      'पीठ के बल लेटकर एक पैर को दूसरे घुटने पर रखें और खींचें।';

  @override
  String get desc_iliopsoasstandingbandpull_ex =>
      'खड़े होकर पैरों में बैंड फंसाएं और घुटने को ऊपर उठाएं।';

  @override
  String get desc_iliopsoaskettlebelllift_ex =>
      'केट्टलबेल में पैर फंसाकर घुटने को उठाएं।';

  @override
  String get desc_iliopsoassupinelegraise_ex =>
      'पीठ के बल लेटकर पैरों को सीधा उठाएं।';

  @override
  String get desc_iliopsoasseatedbandpull_ex =>
      'बैठकर पैरों में बैंड फंसाएं और घुटने को छाती की ओर खींचे।';

  @override
  String get desc_iliopsoasseatedabdbandpull_ex =>
      'बैठकर घुटने को छाती की ओर और बाहर की ओर खींचे।';

  @override
  String get desc_jumpwsoft_ex => 'हल्का कूदें और पंजों पर धीरे से उतरें।';

  @override
  String get desc_calfstretchstairs_ex =>
      'सीढ़ी के किनारे पर खड़े होकर एड़ी को नीचे करें।';

  @override
  String get desc_calfstretchkneeflexion_st =>
      'दीवार के सहारे घुटने मोड़कर पिंडली स्ट्रेच करें।';

  @override
  String get desc_calfstretchbandpull_ex =>
      'बैठकर बैंड से पैर को अपनी ओर खींचे।';

  @override
  String get desc_calfstretchwall_ex =>
      'दीवार के सहारे एक पैर पीछे करके पिंडली स्ट्रेच करें।';

  @override
  String get desc_calfstretchtowel_st =>
      'बैठकर तौलिये से पैर को अपनी ओर खींचे।';

  @override
  String get desc_gmedkneeflexlegup_ex =>
      'करवट लेटकर मुड़े हुए घुटने को ऊपर उठाएं।';

  @override
  String get desc_gmedkneeextlegup_ex => 'करवट लेटकर सीधे पैर को ऊपर उठाएं।';

  @override
  String get desc_gmedbandflexlegup_ex =>
      'करवट लेटकर बैंड के साथ मुड़े हुए घुटने को उठाएं।';

  @override
  String get desc_gmedbandextlegup_ex =>
      'करवट लेटकर बैंड के साथ सीधे पैर को उठाएं।';

  @override
  String get desc_gmedwall_ex =>
      'दीवार के पास लंज करके घुटने को दीवार पर दबाएं।';

  @override
  String get desc_gmedbridge_ex => 'घुटनों पर बैंड लगाकर ब्रिज करें।';

  @override
  String get desc_gmedbandstand_ex =>
      'घुटनों पर बैंड लगाकर खड़े हों और घुटनों को बाहर धकेलें।';

  @override
  String get desc_kettleswing_ex =>
      'केट्टलबेल को दोनों हाथों से पकड़कर स्विंग करें।';

  @override
  String get desc_kettlesquat_ex => 'केट्टलबेल पकड़कर स्क्वाट करें।';

  @override
  String get desc_clamshell_ex => 'करवट लेटकर घुटनों को खोलें (Clamshell)।';

  @override
  String get desc_clamshellband_ex => 'बैंड के साथ क्लैमशेल व्यायाम।';

  @override
  String get desc_chintuckseated_ex =>
      'बैठकर ठुड्डी को पीछे (गले की ओर) खींचे।';

  @override
  String get desc_chintuckplank_ex => 'प्लैक स्थिति में ठुड्डी को अंदर करें।';

  @override
  String get desc_shortfoot_ex => 'पैर के तलवे को सिकोड़कर आर्क बनाएं।';

  @override
  String get desc_footsciss_ex => 'पैर के अंगूठे और उंगलियों को अलग-अलग उठाएं।';

  @override
  String get desc_flatfootexercisebandgrab_ex => 'अंगूठे से बैंड को पकड़ें।';

  @override
  String get desc_flatfootexercisebandrockpaperscissors_ex =>
      'बैंड के खिलाफ पैर की उंगलियों को उठाएं।';

  @override
  String get desc_flatfootexercisetowelgrab_ex =>
      'पैर की उंगलियों से तौलिया पकड़ें।';

  @override
  String get desc_onelegflatfootshortfoot_ex =>
      'एक पैर पर खड़े होकर शॉर्ट फुट व्यायाम करें।';

  @override
  String get desc_plank_ex => 'कोहनियों और पंजों पर शरीर को सीधा रखें (Plank)।';

  @override
  String get desc_plankhalf_ex => 'घुटनों पर प्लैंक करें।';

  @override
  String get desc_plankhalfkneebent_ex => 'घुटनों को मोड़कर प्लैंक करें।';

  @override
  String get desc_hamstringstretchfigure4_st =>
      'पीठ के बल लेटकर फिगर-4 स्ट्रेच करें।';

  @override
  String get desc_hamstringstretchtowel_st =>
      'तौलिये का उपयोग करके हैमस्ट्रिंग स्ट्रेच करें।';

  @override
  String get desc_hamstringstandingkneeflexion_ex =>
      'खड़े होकर बैंड के साथ घुटने को पीछे मोड़ें।';

  @override
  String get desc_hamstringpronekneeflexion_ex =>
      'पेट के बल लेटकर बैंड के साथ घुटने को मोड़ें।';

  @override
  String get desc_supinelumbarkneepull_ex =>
      'पीठ के बल लेटकर घुटनों को छाती से लगाएं।';

  @override
  String get desc_lumbarextensionhandwalk_ex =>
      'पेट के बल लेटकर हाथों से चलें।';

  @override
  String get desc_lumbarextensionsphinx_ex =>
      'स्फिंक्स पोज़ (कोहनियों पर शरीर उठाएं)।';

  @override
  String get desc_lumbarextensionchin_ex =>
      'पेट के बल लेटकर हाथों को ठुड्डी के नीचे रखें।';

  @override
  String get desc_lumbarextensionelbowextension_ex =>
      'कोबरा पोज़ (बाहों को सीधा करें)।';

  @override
  String get desc_rotatorcuff90abductionexternalrotation_ex =>
      'बांह को 90 डिग्री पर रखकर बाहरी रोटेशन (बैंड)।';

  @override
  String get desc_rotatorcuff90abductioninternalrotation_ex =>
      'बांह को 90 डिग्री पर रखकर आंतरिक रोटेशन (बैंड)।';

  @override
  String get desc_rotatorcuffexternalrotation_ex =>
      'कोहनी को शरीर से लगाकर बाहरी रोटेशन।';

  @override
  String get desc_rotatorcuffinternalrotation_ex =>
      'कोहनी को शरीर से लगाकर आंतरिक रोटेशन।';

  @override
  String get desc_rotatorcuffserratusinfraspinatus_ex =>
      'बैंड के साथ बांहों को आगे और बाहर घुमाएं।';

  @override
  String get desc_suboccipitalreleasefinger_rel =>
      'उंगलियों से खोपड़ी के आधार की मालिश करें।';

  @override
  String get desc_suboccipitalreleasefoamroller_rel =>
      'फोम रोलर से गर्दन के ऊपर मालिश करें।';

  @override
  String get desc_scm_st => 'कॉलरबोन को पकड़कर गर्दन को स्ट्रेच करें।';

  @override
  String get desc_thoracicmobilityflexion_ex =>
      'बैठकर पीठ को गोल करें और बाहों को आगे बढ़ाएं।';

  @override
  String get desc_thoracicmobilityelbowflexionextension_ex =>
      'हाथों को सिर के पीछे रखकर पीठ को मोड़ें और सीधा करें।';

  @override
  String get desc_thoracicmobilityarmextensionextension_ex =>
      'बाहों को फैलाकर छाती को खोलें।';

  @override
  String get desc_foamthoracicext_ex => 'फोम रोलर पर ऊपरी पीठ को स्ट्रेच करें।';

  @override
  String get desc_thoracicrotationquadruped_ex =>
      'चौपाया स्थिति में एक हाथ सिर के पीछे रखकर रोटेशन करें।';

  @override
  String get desc_thoracicmoseatopen_ex => 'बैठकर एक हाथ को पीछे की ओर खोलें।';

  @override
  String get desc_thoracicmoseatarmopen_ex =>
      'बैठकर बाहों को फैलाकर धड़ को घुमाएं।';

  @override
  String get desc_thoracicmoseated_ex =>
      'बैठकर हाथों को सिर के पीछे रखकर धड़ को घुमाएं।';

  @override
  String get desc_thoracicrotarmopenquadruped_ex =>
      'चौपाया स्थिति में एक हाथ को छत की ओर उठाएं।';

  @override
  String get desc_thoracicrotationfoamroller_ex =>
      'करवट लेटकर घुटने को रोलर पर रखें और धड़ को घुमाएं।';

  @override
  String get desc_hiphingeballpushup_ex => 'जिम बॉल पर बैठकर आगे झुकें।';

  @override
  String get desc_hiphingefoamroller_ex =>
      'खड़े होकर फोम रोलर के साथ हिप हिंज करें।';

  @override
  String get desc_golflungetrunkrotation_ex => 'लंज स्थिति में धड़ को घुमाएं।';

  @override
  String get desc_golfbandtrunkrotation_ex => 'बैंड के साथ धड़ रोटेशन।';

  @override
  String get desc_golfholdingbandtrunkrotation_ex =>
      'खड़े होकर बैंड के साथ धड़ रोटेशन।';

  @override
  String get desc_golfswing_ex => 'बैंड के साथ गोल्फ स्विंग का अभ्यास।';

  @override
  String get desc_golfforwardmoveswing_ex =>
      'वजन को आगे शिफ्ट करते हुए स्विंग।';

  @override
  String get desc_golfsidemovetrunkrotation_ex =>
      'साइड स्टेप के साथ धड़ रोटेशन।';

  @override
  String get desc_golfstatictrunkrotation_ex =>
      'स्थिर निचले शरीर के साथ धड़ रोटेशन।';

  @override
  String get desc_golftrunkrotationstabilization_ex =>
      'गेंद पर लेटकर धड़ रोटेशन।';

  @override
  String get desc_golftrunkstabilization_ex =>
      'गेंद पर लेटकर बाहों को ऊपर उठाएं।';

  @override
  String get desc_golffoamrollertrunkrotation_ex =>
      'लंज में फोम रोलर पकड़कर रोटेशन।';

  @override
  String get desc_lungejack_ex => 'लंज जैक (कूदकर लंज करना)।';

  @override
  String get desc_mountainclimber_ex => 'माउंटेन क्लाइंबर।';

  @override
  String get desc_torsotwist_ex => 'खड़े होकर धड़ को घुमाना।';

  @override
  String get desc_bicyclecrunch_ex => 'साइकिल क्रंच।';

  @override
  String get desc_skaterhops_ex => 'स्केटर हॉप्स (साइड जंप)।';

  @override
  String get desc_stancejack_ex => 'स्टेंस जैक (कूदकर बैठना)।';

  @override
  String get desc_slowburpee_ex => 'स्लो बर्पी।';

  @override
  String get desc_sidelegraise_ex => 'साइड लेग रेज़।';

  @override
  String get desc_jumpingjack_ex => 'जंपिंग जैक।';

  @override
  String get desc_walkinginplace_ex => 'एक जगह पर चलना (Marching)।';

  @override
  String get desc_jumpinplace_ex => 'एक जगह पर कूदना।';

  @override
  String get desc_jumpfrontarm_ex => 'सामने हाथ करके कूदना।';

  @override
  String get desc_fastfeet_ex => 'तेज़ पैर (Fast Feet)।';

  @override
  String get desc_flyjack_ex => 'फ्लाई जैक।';

  @override
  String get desc_plankleglift_ex => 'प्लैंक लेग लिफ्ट।';

  @override
  String get desc_highkneejack_ex => 'हाई नी जैक।';

  @override
  String get desc_restcardiorunning_ex => 'हल्की दौड़ (सक्रिय आराम)।';

  @override
  String get desc_crossovertoetouch_ex => 'क्रॉसओवर टो टच।';

  @override
  String get desc_trunkkick_ex => 'ट्रंक किक (पैर को ऊपर मारना)।';

  @override
  String get desc_trunkflex_ex => 'ट्रंक फ्लेक्स (साइड झुकना)।';

  @override
  String get cat_core => 'कोर स्थिरता';

  @override
  String get cat_chin_tuck => 'चिन टक';

  @override
  String get cat_neck => 'गर्दन व्यायाम';

  @override
  String get cat_chest_stretch => 'छाती स्ट्रेच';

  @override
  String get cat_thoracic_mobility => 'थोरेसिक (ऊपरी पीठ) गतिशीलता';

  @override
  String get cat_shoulder_stability => 'कंधे की स्थिरता';

  @override
  String get cat_band_pull => 'बैंड पुल';

  @override
  String get cat_lumbar_flexion => 'लम्बर फ्लेक्सन';

  @override
  String get cat_lumbar_extension => 'लम्बर एक्सटेंशन';

  @override
  String get cat_lower_body_stretch => 'निचले शरीर का स्ट्रेच';

  @override
  String get cat_hip_flexion => 'हिप फ्लेक्सन';

  @override
  String get cat_hip_adduction => 'हिप एडक्शन';

  @override
  String get cat_quadriceps => 'quadriceps (जांघ)';

  @override
  String get cat_iliopsoas => 'इलियोसोस';

  @override
  String get cat_gluteus_maximus => 'ग्लूटस मैक्सिमस';

  @override
  String get cat_gluteus_medius => 'ग्लूटस मेडियस';

  @override
  String get cat_ankle_foot => 'टखना/पैर';

  @override
  String get cat_flat_foot => 'सपाट पैर';

  @override
  String get cat_quadruped => 'चौपाया (Quadruped)';

  @override
  String get cat_bridge => 'ब्रिज';

  @override
  String get cat_clamshell => 'क्लैमशेल';

  @override
  String get cat_plank => 'प्लैंक';

  @override
  String get cat_lunge => 'लंज';

  @override
  String get cat_squat => 'स्क्वाट';

  @override
  String get cat_deadlift => 'डेडलिफ्ट';

  @override
  String get cat_hip_hinge => 'हिप हिंज';

  @override
  String get cat_monster_walk => 'मॉन्स्टर वॉक';

  @override
  String get cat_kettlebell => 'केट्टलबेल';

  @override
  String get cat_wall_exercise => 'दीवार व्यायाम';

  @override
  String get cat_diet_short_term => 'अल्पकालिक आहार';

  @override
  String get ex_hip_hinge_foamroller => 'हिप हिंज (फोम रोलर)';

  @override
  String get ex_hip_hinge_ball_pushup => 'हिप हिंज (बॉल पुश-अप)';

  @override
  String get ex_kettlebell_swing => 'केट्टलबेल स्विंग';

  @override
  String get ex_deadlift_single_leg => 'सिंगल लेग डेडलिफ्ट';

  @override
  String get ex_deadlift_wall_single_leg => 'सिंगल लेग डेडलिफ्ट (दीवार)';

  @override
  String get ex_deadlift_single_leg_fixed => 'सिंगल लेग डेडलिफ्ट (फिक्स्ड)';

  @override
  String get ex_thoracic_rot_quadruped => 'थोरेसिक रोटेशन (चौपाया)';

  @override
  String get ex_thoracic_rot_arm_open_quad =>
      'थोरेसिक रोटेशन आर्म ओपन (चौपाया)';

  @override
  String get ex_thoracic_rot_foamroller => 'थोरेसिक रोटेशन (फोम रोलर)';

  @override
  String get ex_thoracic_rot_seated => 'थोरेसिक रोटेशन (बैठकर)';

  @override
  String get ex_thoracic_rot_seat_open => 'थोरेसिक रोटेशन (सीट ओपन)';

  @override
  String get ex_thoracic_rot_seat_arm_open => 'थोरेसिक रोटेशन (सीट आर्म ओपन)';

  @override
  String get ex_foam_thoracic_ext => 'थोरेसिक एक्सटेंशन (फोम रोलर)';

  @override
  String get ex_thoracic_mobility_flex => 'थोरेसिक गतिशीलता (फ्लेक्सन)';

  @override
  String get ex_thoracic_mobility_elbow_flex_ext =>
      'थोरेसिक गतिशीलता (कोहनी फ्लेक्स/एक्स्ट)';

  @override
  String get ex_thoracic_mobility_arm_ext_ext =>
      'थोरेसिक गतिशीलता (आर्म एक्स्ट/एक्स्ट)';

  @override
  String get ex_band_pull_trunk_ext => 'बैंड पुल (ट्रंक एक्सटेंशन)';

  @override
  String get ex_cat_camel => 'कैट-कैमल';

  @override
  String get ex_supine_lumbar_knee_pull => 'लम्बर फ्लेक्सन (नी पुल)';

  @override
  String get ex_pelvic_posterior_tilt => 'पेल्विक पोस्टीरियर टिल्ट';

  @override
  String get ex_trunk_flex => 'ट्रंक फ्लेक्स';

  @override
  String get ex_crossover_toe_touch => 'क्रॉसओवर टो टच';

  @override
  String get ex_foot_muscle_massage => 'पैर की मांसपेशियों की मालिश';

  @override
  String get ex_short_foot => 'शॉर्ट फुट एक्सरसाइज';

  @override
  String get ex_one_leg_short_foot => 'वन लेग शॉर्ट फुट';

  @override
  String get ex_ankle_inversion_seated_band => 'एंकल इन्वर्जन (सीटेड बैंड)';

  @override
  String get ex_towel_grab => 'तौलिया पकड़ना';

  @override
  String get ex_band_grab => 'बैंड पकड़ना';

  @override
  String get ex_foot_rock_paper_scissors => 'फुट रॉक-पेपर-सिज़र';

  @override
  String get ex_band_foot_rock_paper_scissors => 'बैंड फुट रॉक-पेपर-सिज़र';

  @override
  String get ex_clamshell => 'क्लैमशेल';

  @override
  String get ex_clamshell_band => 'क्लैमशेल (बैंड)';

  @override
  String get ex_gmed_knee_flex_leg_up => 'नी फ्लेक्स लेग अप';

  @override
  String get ex_gmed_band_flex_leg_up => 'बैंड नी फ्लेक्स लेग अप';

  @override
  String get ex_kettlebell_squat => 'केट्टलबेल स्क्वाट';

  @override
  String get ex_iliopsoas_standing_band_pull => 'इलियोसोस स्टैंडिंग बैंड पुल';

  @override
  String get ex_iliopsoas_kettlebell_lift => 'इलियोसोस केट्टलबेल लिफ्ट';

  @override
  String get ex_iliopsoas_supine_leg_raise => 'इलियोसोस सुपाइन लेग रेज़';

  @override
  String get ex_iliopsoas_seated_band_pull => 'इलियोसोस सीटेड बैंड पुल';

  @override
  String get ex_iliopsoas_seated_abd_band_pull =>
      'इलियोसोस सीटेड एबीडी बैंड पुल';

  @override
  String get ex_foam_hip_flex_knee_flex => 'फोम हिप फ्लेक्स (नी फ्लेक्स)';

  @override
  String get ex_foam_hip_flex_knee_ext => 'फोम हिप फ्लेक्स (नी एक्सट)';

  @override
  String get ex_squat => 'स्क्वाट';

  @override
  String get ex_wide_squat => 'वाइड स्क्वाट';

  @override
  String get ex_mini_squat => 'मिनी स्क्वाट';

  @override
  String get ex_sumo_squat => 'सूमो स्क्वाट';

  @override
  String get ex_dumbbell_squat => 'डंबल स्क्वाट';

  @override
  String get ex_ball_squat => 'बॉल स्क्वाट';

  @override
  String get ex_squat_one_leg_fixed_quad => 'वन लेग स्क्वाट (क्वाड फोकस)';

  @override
  String get ex_squat_one_leg_fixed_glute => 'वन लेग स्क्वाट (ग्लूट फोकस)';

  @override
  String get ex_lumbar_ext_sphinx => 'लम्बर एक्सट (स्प्रिंक्स)';

  @override
  String get ex_lumbar_ext_elbow_ext => 'लम्बर एक्सट (कोहनी एक्सट)';

  @override
  String get ex_lumbar_ext_hand_walk => 'लम्बर एक्सट (हैंड वॉक)';

  @override
  String get ex_lumbar_ext_chin => 'लम्बर एक्सट (चिन)';

  @override
  String get ex_superman => 'सुपरमैन';

  @override
  String get ex_superman_one_leg => 'सुपरमैन (एक पैर)';

  @override
  String get ex_bird_dog => 'बर्ड डॉग';

  @override
  String get ex_pelvic_anterior_tilt => 'पेल्विक एंटीरियर टिल्ट';

  @override
  String get ex_plank => 'प्लैंक';

  @override
  String get ex_plank_half => 'प्लैंक (आधा)';

  @override
  String get ex_plank_half_knee_bent => 'प्लैंक (आधा घुटना मुड़ा हुआ)';

  @override
  String get ex_side_plank => 'साइड प्लैंक';

  @override
  String get ex_side_plank_knee_bent_half =>
      'साइड प्लैंक (घुटना मुड़ा हुआ आधा)';

  @override
  String get ex_side_plank_knee_ext_half => 'साइड प्लैंक (नी एक्सट हाफ)';

  @override
  String get ex_side_plank_knee_ext_arm_ext =>
      'साइड प्लैंक (नी एक्सट आर्म एक्सट)';

  @override
  String get ex_bridge => 'ब्रिज';

  @override
  String get ex_bridge_one_leg => 'वन लेग ब्रिज';

  @override
  String get ex_bridge_band => 'ब्रिज (बैंड)';

  @override
  String get ex_bridge_ball => 'ब्रिज (बॉल)';

  @override
  String get ex_hip_adductor_bridge_ball => 'हिप एडक्टर ब्रिज (बॉल)';

  @override
  String get ex_gmed_bridge => 'ग्लूटस मेडियस ब्रिज';

  @override
  String get ex_bridge_knee_ext => 'ब्रिज नी एक्सट';

  @override
  String get ex_bridge_knee_ext_hold => 'ब्रिज नी एक्सट होल्ड';

  @override
  String get ex_bridge_knee_ext_circle => 'ब्रिज नी एक्सट सर्कल';

  @override
  String get ex_wall_slide => 'वॉल स्लाइड';

  @override
  String get ex_wall_arm_elev => 'वॉल आर्म एलिवेशन';

  @override
  String get ex_wall_arm_elev_chin_in => 'वॉल आर्म एलिव (चिन इन)';

  @override
  String get ex_wall_arm_elev_head_rot => 'वॉल आर्म एलिव (हेड रोट)';

  @override
  String get ex_wall_head_rot => 'वॉल हेड रोटेशन';

  @override
  String get ex_gmed_wall => 'ग्लूटस मेडियस वॉल';

  @override
  String get ex_calf_stretch_wall => 'काल्फ स्ट्रेच (दीवार)';

  @override
  String get ex_achilles_stretch_wall => 'एकिलीज स्ट्रेच (दीवार)';

  @override
  String get ex_chest_stretch_wall => 'चेस्ट स्ट्रेच (दीवार)';

  @override
  String get ex_band_pull_apart => 'बैंड पुल अपार्ट';

  @override
  String get ex_band_pull_standing_row_1 => 'बैंड स्टैंडिंग रो 1';

  @override
  String get ex_band_pull_standing_row_2 => 'बैंड स्टैंडिंग रो 2';

  @override
  String get ex_band_face_pull => 'फेस पुल';

  @override
  String get ex_band_pull_trunk_rot => 'बैंड पुल ट्रंक रोटेशन';

  @override
  String get ex_band_pull_quadruped => 'बैंड पुल चौपाया';

  @override
  String get ex_ankle_eversion_seated_band => 'एंकल एवर्जन (सीटेड बैंड)';

  @override
  String get ex_ankle_mobility_writing => 'एंकल मोबिलिटी (राइटिंग)';

  @override
  String get ex_ankle_mobility_band_lunge => 'एंकल मोबिलिटी (बैंड लंज)';

  @override
  String get ex_ankle_mobility_standing_dorsi_band =>
      'स्टैंडिंग डोर्सिफ्लेक्सन (बैंड)';

  @override
  String get ex_ankle_mobility_plantar_band => 'प्लांटरफ्लेक्सन (बैंड)';

  @override
  String get ex_in_calf_raise => 'इन्वर्जन काल्फ रेज़';

  @override
  String get ex_e_calf_raise_ev => 'एवर्जन काल्फ रेज़';

  @override
  String get ex_calf_stretch_knee_flex => 'काल्फ स्ट्रेच (नी फ्लेक्स)';

  @override
  String get ex_calf_raise => 'काल्फ रेज़';

  @override
  String get ex_heel_raise_ball => 'हील रेज़ (बॉल)';

  @override
  String get ex_knee_flex_calf_raise => 'नी फ्लेक्स काल्फ रेज़';

  @override
  String get ex_monster_walk_side => 'मॉन्स्टर वॉक (साइड)';

  @override
  String get ex_monster_walk_forward => 'मॉन्स्टर वॉक (फॉरवर्ड)';

  @override
  String get ex_monster_walk_stationary_forward => 'मॉन्स्टर वॉक (स्टेशनरी)';

  @override
  String get ex_neck_iso_lateral => 'नेक आइसो (लेटरल)';

  @override
  String get ex_neck_iso_extension => 'नेक आइसो (एक्सटेंशन)';

  @override
  String get ex_neck_iso_rotation => 'नेक आइसो (रोटेशन)';

  @override
  String get ex_neck_ext_range => 'नेक एक्सट रेंज';

  @override
  String get ex_neck_rot_range => 'नेक रोट रेंज';

  @override
  String get ex_suboccipital_rel_finger => 'सबऑक्सिपिटल रिलीज़ (फिंगर)';

  @override
  String get ex_suboccipital_rel_foamroller => 'सबऑक्सिपिटल रिलीज़ (फोम रोलर)';

  @override
  String get ex_scm_stretch => 'SCM स्ट्रेच';

  @override
  String get ex_levator_scap_stretch => 'लेवेटर स्कैपुला स्ट्रेच';

  @override
  String get ex_upper_trap_stretch_front => 'अपर ट्रैप स्ट्रेच (फ्रंट)';

  @override
  String get ex_upper_trap_stretch_side => 'अपर ट्रैप स्ट्रेच (साइड)';

  @override
  String get ex_mid_scalene_stretch => 'मिड स्केलीन स्ट्रेच';

  @override
  String get ex_post_scalene_stretch => 'पोस्ट स्केलीन स्ट्रेच';

  @override
  String get ex_ant_scalene_stretch => 'एंट स्केलीन स्ट्रेच';

  @override
  String get ex_neck_stretch_arm_open => 'नेक स्ट्रेच (आर्म ओपन)';

  @override
  String get ex_neck_traction_occiput => 'नेक ट्रैक्शन (ओसिपूट)';

  @override
  String get ex_neck_traction_chin => 'नेक ट्रैक्शन (चिन)';

  @override
  String get ex_mini_lunge => 'मिनी लंज';

  @override
  String get ex_forward_lunge => 'फॉरवर्ड लंज';

  @override
  String get ex_reverse_lunge => 'रिवर्स लंज';

  @override
  String get ex_side_lunge => 'साइड लंज';

  @override
  String get ex_oblique_lunge => 'ओब्लिक लंज';

  @override
  String get ex_lunge_twist_forward => 'लंज ट्विस्ट (फॉरवर्ड)';

  @override
  String get ex_lunge_twist_backward => 'लंज ट्विस्ट (बैकवर्ड)';

  @override
  String get ex_chest_stretch_lunge => 'चेस्ट स्ट्रेच (लंज)';

  @override
  String get ex_glute_max_frog_lift => 'ग्लूट मैक्स फ्रॉग लिफ्ट';

  @override
  String get ex_prone_leg_raise => 'प्रोन लेग रेज़';

  @override
  String get ex_glute_max_df_knee_flex_lift => 'ग्लूट मैक्स लिफ्ट (DF/Flex)';

  @override
  String get ex_glute_max_df_knee_ext_lift => 'ग्लूट मैक्स लिफ्ट (DF/Ext)';

  @override
  String get ex_glute_max_pf_knee_flex_lift => 'ग्लूट मैक्स लिफ्ट (PF/Flex)';

  @override
  String get ex_glute_max_pf_knee_ext_lift => 'ग्लूट मैक्स लिफ्ट (PF/Ext)';

  @override
  String get ex_glute_max_stand_lift => 'ग्लूट मैक्स स्टैंड लिफ्ट';

  @override
  String get ex_quad_forward => 'क्वाड फॉरवर्ड';

  @override
  String get ex_quad_backward => 'क्वाड बैकवर्ड';

  @override
  String get ex_scap_mo_quad_backward => 'स्कैपुलर मोबिलिटी बैकवर्ड';

  @override
  String get ex_quadruped_chin => 'चौपाया चिन टक';

  @override
  String get ex_quadruped_head_rot => 'चौपाया हेड रोटेशन';

  @override
  String get ex_lat_stretch_quad => 'लैट स्ट्रेच (चौपाया)';

  @override
  String get ex_rhomboid_stretch_quad => 'रॉम्बोइड स्ट्रेच (चौपाया)';

  @override
  String get ex_cervical_retraction => 'सर्वाइकल रिट्रेक्शन';

  @override
  String get ex_supine_chin => 'सुपाइन चिन टक';

  @override
  String get ex_chin_tuck_seated => 'सीटेड चिन टक';

  @override
  String get ex_chin_side_lying => 'साइड लाइंग चिन टक';

  @override
  String get ex_chin_tuck_plank => 'प्लैंक चिन टक';

  @override
  String get ex_supine_chin_elev => 'सुपाइन चिन एलिवेशन';

  @override
  String get ex_supine_head_elev_chin => 'सुपाइन हेड एलिव चिन';

  @override
  String get ex_deadbug_core => 'डेडबग कोर फोकस';

  @override
  String get ex_ball_deadbug => 'बॉल डेडबग';

  @override
  String get ex_deadbug => 'डेडबग';

  @override
  String get ex_bicycle_crunch => 'बाइसिकल क्रंच';

  @override
  String get ex_adductor_frog_stretch => 'एडक्टर फ्रॉग स्ट्रेच';

  @override
  String get ex_adductor_backward_stretch => 'एडक्टर बैकवर्ड स्ट्रेच';

  @override
  String get ex_hip_adductor_side_plank_1 => 'एडक्टर साइड प्लैंक 1';

  @override
  String get ex_hip_adductor_side_plank_2 => 'एडक्टर साइड प्लैंक 2';

  @override
  String get ex_hip_adductor_side_leg_raise => 'एडक्टर साइड लेग रेज़';

  @override
  String get ex_foam_hip_adduct_frog => 'फोम एडक्टर फ्रॉग';

  @override
  String get ex_hip_flexor_stretch => 'हिप फ्लेक्सर स्ट्रेच';

  @override
  String get ex_foam_hip_flex_stretch => 'फोम हिप फ्लेक्स स्ट्रेच';

  @override
  String get ex_foam_hip_rf_stretch => 'फोम रेक्टस फेमोरिस स्ट्रेच';

  @override
  String get ex_chest_stretch_arm_lunge => 'चेस्ट स्ट्रेच आर्म लंज';

  @override
  String get ex_piriformis_stretch => 'पाइरिफॉर्मिस स्ट्रेच';

  @override
  String get ex_foam_hip_relax => 'फोम हिप रिलैक्स';

  @override
  String get ex_hamstring_stretch_figure4 => 'हैमस्ट्रिंग स्ट्रेच (फिगर 4)';

  @override
  String get ex_hamstring_stretch_towel => 'हैमस्ट्रिंग स्ट्रेच (तौलिया)';

  @override
  String get ex_tfl_stretch => 'TFL स्ट्रेच';

  @override
  String get ex_tfl_roll_release => 'TFL रोल रिलीज़';

  @override
  String get ex_calf_stretch_towel => 'काल्फ स्ट्रेच (तौलिया)';

  @override
  String get ex_calf_stretch_stairs => 'काल्फ स्ट्रेच (सीढ़ियां)';

  @override
  String get ex_towel_knee_ext_hold => 'तौलिया नी एक्सट होल्ड';

  @override
  String get ex_foam_knee_ext_hold => 'फोम नी एक्सट होल्ड';

  @override
  String get ex_sit_knee_up_down => 'सीटेड नी अप डाउन';

  @override
  String get ex_sit_knee_ext => 'सीटेड नी एक्सट';

  @override
  String get ex_sit_knee_ext_band => 'सीटेड नी एक्सट (बैंड)';

  @override
  String get ex_side_leg_raise => 'साइड लेग रेज़';

  @override
  String get ex_gmed_knee_ext_leg_up => 'नी एक्सट लेग अप';

  @override
  String get ex_gmed_band_ext_leg_up => 'बैंड नी एक्सट लेग अप';

  @override
  String get ex_gmed_band_stand => 'स्टैंडिंग ग्लूट मेड (बैंड)';

  @override
  String get ex_rotator_ext_rot => 'रोटेटर कफ एक्सट रोट';

  @override
  String get ex_rotator_int_rot => 'रोटेटर कफ इंट रोट';

  @override
  String get ex_rotator_90abd_ext_rot => 'रोटेटर कफ 90Abd एक्सट रोट';

  @override
  String get ex_rotator_90abd_int_rot => 'रोटेटर कफ 90Abd इंट रोट';

  @override
  String get ex_rotator_serratus_infra => 'रोटेटर कफ सेरेटस/इन्फ्रा';

  @override
  String get ex_scap_stabil_90t => 'स्कैपुलर स्टेबिल 90T';

  @override
  String get ex_scap_stabil_90w => 'स्कैपुलर स्टेबिल 90W';

  @override
  String get ex_scap_stabil_ut_inhibit => 'स्कैपुलर स्टेबिल UT इनहिबिट';

  @override
  String get ex_scap_stabil_ut_active => 'स्कैपुलर स्टेबिल UT एक्टिव';

  @override
  String get ex_scap_retraction => 'स्कैपुलर रिट्रेक्शन';

  @override
  String get ex_serratus_push_plus_elbow => 'सेरेटस पुश प्लस (कोहनी)';

  @override
  String get ex_serratus_push_plus => 'सेरेटस पुश प्लस';

  @override
  String get ex_serratus_supine_push_plus_band => 'सुपाइन पुश प्लस (बैंड)';

  @override
  String get ex_serratus_supine_push_plus => 'सुपाइन पुश प्लस';

  @override
  String get ex_serratus_stand_push_plus_band => 'स्टैंडिंग पुश प्लस (बैंड)';

  @override
  String get ex_prone_ii => 'प्रोन II';

  @override
  String get ex_prone_t => 'प्रोन T';

  @override
  String get ex_prone_w => 'प्रोन W';

  @override
  String get ex_prone_y => 'प्रोन Y';

  @override
  String get ex_shoulder_mo_flex => 'शोल्डर मोबिलिटी फ्लेक्स';

  @override
  String get ex_shoulder_mo_abd => 'शोल्डर मोबिलिटी एबीडी';

  @override
  String get ex_shoulder_mo_ir => 'शोल्डर मोबिलिटी IR';

  @override
  String get ex_shoulder_mo_ext => 'शोल्डर मोबिलिटी एक्सट';

  @override
  String get ex_walking_in_place => 'वॉकिंग इन प्लेस';

  @override
  String get ex_jump_in_place => 'जंप इन प्लेस';

  @override
  String get ex_jump_front_arm => 'जंप फ्रंट आर्म';

  @override
  String get ex_slow_burpee => 'स्लो बर्पी';

  @override
  String get ex_fly_jack => 'फ्लाई जैक';

  @override
  String get ex_mountain_climber => 'माउंटेन क्लाइंबर';

  @override
  String get ex_high_knee_jack => 'हाई नी जैक';

  @override
  String get ex_fast_feet => 'फास्ट फीट';

  @override
  String get ex_jumping_jack => 'जंपिंग जैक';

  @override
  String get ex_plank_leg_lift => 'प्लैंक लेग लिफ्ट';

  @override
  String get ex_plank_full => 'प्लैंक';

  @override
  String get ex_lunge_jack => 'लंज जैक';

  @override
  String get ex_skater_hops => 'स्केटर हॉप्स';

  @override
  String get ex_trunk_kick => 'ट्रंक किक';

  @override
  String get ex_stance_jack => 'स्टेंस जैक';

  @override
  String get ex_torso_twist => 'टोर्सो ट्विस्ट';

  @override
  String get ex_torso_stretch => 'टोर्सो स्ट्रेच';

  @override
  String get ex_hip_stretch => 'हिप स्ट्रेच';

  @override
  String get ex_hamstring_stretch => 'हैमस्ट्रिंग स्ट्रेच';

  @override
  String get ex_neck_stretch => 'नेक स्ट्रेच';

  @override
  String get ex_golf_lunge_trunk_rot => 'गोल्फ लंज ट्रंक रोट';

  @override
  String get ex_golf_band_trunk_rot => 'गोल्फ बैंड ट्रंक रोट';

  @override
  String get ex_golf_holding_band_trunk_rot => 'गोल्फ होल्डिंग बैंड रोट';

  @override
  String get ex_golf_swing => 'गोल्फ स्विंग';

  @override
  String get ex_golf_fwd_move_trunk_rot => 'गोल्फ Fwd मूव ट्रंक रोट';

  @override
  String get ex_golf_fwd_move_swing => 'गोल्फ Fwd मूव स्विंग';

  @override
  String get ex_golf_side_move_trunk_rot => 'गोल्फ साइड मूव ट्रंक रोट';

  @override
  String get ex_golf_static_trunk_rot => 'गोल्फ स्टेटिक ट्रंक रोट';

  @override
  String get ex_golf_trunk_rot_stabil => 'गोल्फ ट्रंक रोट स्टेबिल';

  @override
  String get ex_golf_trunk_stabil => 'गोल्फ ट्रंक स्टेबिल';

  @override
  String get ex_golf_foam_trunk_rot => 'गोल्फ फोम ट्रंक रोट';

  @override
  String get ex_supine_head_rot => 'सुपाइन हेड रोटेशन';

  @override
  String get ex_supine_ele_chin_rot => 'सुपाइन एलिव चिन रोट';

  @override
  String get ex_vmo_strengthen => 'VMO स्ट्रेंथेन';

  @override
  String get ex_ankle_mobility_seated_dorsi_band =>
      'सीटेड डोर्सिफ्लेक्सन (बैंड)';

  @override
  String get ex_foam_hip_circle => 'हिप सर्कल (फोम रोलर)';

  @override
  String get ex_foam_hip_one_circle => 'वन लेग हिप सर्कल (फोम रोलर)';

  @override
  String get ex_heel_goblet_squat => 'हील्स एलिवेटेड गोब्लेट स्क्वाट';

  @override
  String get ex_calf_stretch_band_pull => 'काल्फ स्ट्रेच (बैंड पुल)';

  @override
  String get ex_band_foot_rock_paper_scissors_alt =>
      'बैंड फुट रॉक-पेपर-सिज़र (Alt)';

  @override
  String get ex_hamstring_stand_knee_flex =>
      'हैमस्ट्रिंग स्टैंडिंग नी फ्लेक्सन';

  @override
  String get ex_hamstring_prone_knee_flex => 'हैमस्ट्रिंग प्रोन नी फ्लेक्सन';

  @override
  String get ex_rest_cardio_running => 'रेस्ट कार्डियो (रनिंग)';

  @override
  String get ex_jump_soft_landing => 'जंप सॉफ्ट लैंडिंग';

  @override
  String get ex_ces => 'सपाट गर्दन के लिए अनुशंसित व्यायाम';

  @override
  String get ex_cfs => 'सिर के आगे होने के लिए अनुशंसित व्यायाम';

  @override
  String get ex_tes => 'सपाट पीठ के लिए अनुशंसित व्यायाम';

  @override
  String get ex_tfs => 'कूबड़ के लिए अनुशंसित व्यायाम';

  @override
  String get ex_les => 'मेहराबदार कमर (Arch Back) के लिए अनुशंसित व्यायाम';

  @override
  String get ex_lfs => 'सपाट पीठ (Lomb) के लिए अनुशंसित व्यायाम';

  @override
  String get ex_pat => 'कमर आगे झुकने के लिए अनुशंसित व्यायाम';

  @override
  String get ex_ppt => 'कमर पीछे झुकने के लिए अनुशंसित व्यायाम';

  @override
  String get ex_hadds => 'हिप एडक्शन के लिए अनुशंसित व्यायाम';

  @override
  String get ex_habds => 'हिप एबडक्शन के लिए अनुशंसित व्यायाम';

  @override
  String get ex_kval => 'घुटनों के टकराने के लिए अनुशंसित व्यायाम';

  @override
  String get ex_kvar => 'बाहर मुड़े पैरों के लिए अनुशंसित व्यायाम';

  @override
  String get ex_ps => 'सपाट पैरों के लिए अनुशंसित व्यायाम';

  @override
  String get ex_ss => 'ऊंचे तलवे के लिए अनुशंसित व्यायाम';

  @override
  String get dateLabel => 'तारीख';

  @override
  String get value => 'मान';

  @override
  String get diagnosisName => 'विश्लेषण नाम';

  @override
  String get pdfGenerating => 'PDF रिपोर्ट बनाई जा रही है...';

  @override
  String get viewCustomExercise => 'अनुशंसित व्यायाम देखें';

  @override
  String get m_biceps_femoris_short => 'बाइसेप्स फेमोरिस (शॉर्ट हेड)';

  @override
  String get m_tfl => 'TFL (टेन्सर प्रावरणी लता)';

  @override
  String get m_lat_gastrocnemius => 'लेटरल गैस्ट्रोकनेमियस';

  @override
  String get m_soleus => 'सोलियस';

  @override
  String get m_gluteus_med_max => 'ग्लूटस मेडियस/मैक्सिमस';

  @override
  String get m_medial_hamstring => 'मेडियल हैमस्ट्रिंग';

  @override
  String get m_gracilis => 'ग्रेसिलिस';

  @override
  String get m_sartorius => 'सार्टोरियस';

  @override
  String get m_popliteus => 'पॉपलिटियस';

  @override
  String get m_biceps_femoris => 'बाइसेप्स फेमोरिस';

  @override
  String get m_peroneal => 'पेरोनियल कॉम्प्लेक्स';

  @override
  String get m_gluteus_medius => 'ग्लूटस मेडियस';

  @override
  String get m_tibialis_ant_post => 'टिबियालिस एंटीरियर/पोस्टीरियर';

  @override
  String get m_adductor => 'एडक्टर कॉम्प्लेक्स';

  @override
  String get m_vastus_lateralis => 'वास्टस लेटरलिस';

  @override
  String get m_gluteus_maximus => 'ग्लूटस मैक्सिमस';

  @override
  String get m_vmo => 'VMO (वास्टस मेडियलिस)';

  @override
  String get m_gluteus_minimus => 'ग्लूटस मिनिमस';

  @override
  String get m_piriformis => 'पाइरिफॉर्मिस';

  @override
  String get m_rectus_abdominis => 'रेक्टस एब्डोमिनिस';

  @override
  String get m_ext_oblique => 'एक्सटर्नल ओब्लिक';

  @override
  String get m_hip_flexor => 'हिप फ्लेक्सर कॉम्प्लेक्स';

  @override
  String get m_gastrocnemius => 'गैस्ट्रोकनेमियस';

  @override
  String get m_core_stabilizers => 'इंट्रिंसिक कोर स्टेबलाइजर्स';

  @override
  String get m_erector_spinae => 'इरेक्टर स्पाइना';

  @override
  String get m_hamstrings => 'हैमस्ट्रिंग्स';

  @override
  String get m_latissimus_dorsi => 'लैटिसिमस डोर्सी';

  @override
  String get m_teres_major => 'टेरेस मेजर';

  @override
  String get m_pectoralis => 'पेक्टोरलिस मेजर/माइनर';

  @override
  String get m_mid_low_trapezius => 'मिडिल/लोअर ट्रैपेज़ियस';

  @override
  String get m_rhomboids => 'रॉम्बोइड्स';

  @override
  String get m_rotator_cuff => 'रोटेटर कफ';

  @override
  String get m_ant_tibialis => 'एंटीरियर टिबियालिस';

  @override
  String get ex_golf_xfactor => 'एक्स-फैक्टर सुधार व्यायाम';

  @override
  String get ex_golf_thoracic => 'थोरेसिक गतिशीलता (शोल्डर टर्न) व्यायाम';

  @override
  String get ex_golf_pelvic => 'पेल्विक रोटेशन व्यायाम';

  @override
  String get ex_golf_sway => 'स्वे/स्लाइड सुधार';

  @override
  String get ex_golf_spine => 'स्पाइन एंगल मेंटेनेंस व्यायाम';

  @override
  String get ex_golf_head => 'सिर/गर्दन स्थिरीकरण व्यायाम';

  @override
  String get ex_golf_lower => 'निचले शरीर/घुटने का स्थिरीकरण व्यायाम';

  @override
  String get golfExcellentSwing => 'उत्कृष्ट स्विंग!';

  @override
  String get golfPhaseFollowThroughShort => 'फॉलो\nथ्रू';

  @override
  String get golfPhaseTakeawayShort => 'टेक\nअवे';

  @override
  String get golfPhaseBackswingShort => 'बैक\nस्विंग';

  @override
  String get golfPhaseDownswingShort => 'डाउन\nस्विंग';

  @override
  String get premiumRequired => 'प्रीमियम आवश्यक';

  @override
  String get premiumContentDesc =>
      'इस सुविधा का उपयोग करने के लिए सदस्यता आवश्यक है।';

  @override
  String get subscribeNow => 'सभी अनलॉक करने के लिए सदस्यता लें';

  @override
  String get restorePurchase => 'खरीद पुनर्स्थापित करें';

  @override
  String get subscriptionActive => 'आप एक प्रीमियम उपयोगकर्ता हैं।';

  @override
  String get lockedFeature => 'लॉक है';

  @override
  String get diyExerciseCreationTitle => 'DIY व्यायाम बनाएं';

  @override
  String get exerciseTitleLabel => 'व्यायाम शीर्षक';

  @override
  String get exerciseTitleHint => 'अपना व्यायाम शीर्षक दर्ज करें';

  @override
  String get exerciseDescriptionLabel => 'विवरण (आवाज़ गाइड)';

  @override
  String get exerciseDescriptionHint =>
      'व्यायाम के दौरान पढ़ा जाने वाला टेक्स्ट दर्ज करें।\nउदा: अपनी पीठ सीधी रखें और धीरे-धीरे नीचे जाएं।';

  @override
  String get editExerciseTitle => 'व्यायाम संपादित करें';

  @override
  String get youtubeLinkLabel => 'YouTube लिंक (वैकल्पिक)';

  @override
  String get loadButton => 'लोड करें';

  @override
  String get sttUnavailable => 'आवाज़ पहचान अनुपलब्ध।';

  @override
  String get sttPermissionError => 'आवाज़ पहचान अनुपलब्ध या अनुमति अस्वीकृत।';

  @override
  String get voiceInputTooltip => 'वॉयस इनपुट';

  @override
  String get invalidYoutubeUrl => 'अमान्य YouTube लिंक।';

  @override
  String get diyInputError => 'कृपया एक शीर्षक दर्ज करें और एक वीडियो चुनें।';

  @override
  String get diyDefaultDescription => 'कस्टम व्यायाम विवरण';

  @override
  String get selectVideoPrompt => 'वीडियो चुनने के लिए स्क्रीन को छुएं';

  @override
  String get checkResult => 'परिणाम देखें';

  @override
  String get retake => 'पुनः लें';

  @override
  String get photocomplete => 'पूर्ण';

  @override
  String get levelAligned => 'लेवल सही है';

  @override
  String get levelNotAligned => 'लेवल सही नहीं है';

  @override
  String get heightLabel => 'ऊंचाई';

  @override
  String get editLandmarks => 'बिंदुओं को संपादित करें';

  @override
  String get landmarkEditInstructions =>
      'समायोजित करने के लिए बिंदु/टेक्स्ट को खींचें।\nपैन/ज़ूम करने के लिए D-Pad का उपयोग करें।';

  @override
  String get selectAnalysisMode => 'विश्लेषण मोड चुनें';

  @override
  String get analysisModeDesc => 'डॉट करेक्शन या क्विक एनालिसिस में से चुनें।';

  @override
  String get quickAnalysis => 'त्वरित विश्लेषण';

  @override
  String get redDotCorrection => 'लाल बिंदु सुधार';

  @override
  String get noPoseDetected => 'कोई पोज़ नहीं मिला।';

  @override
  String get videoCameraAnalysisError => 'वीडियो विश्लेषण त्रुटि';

  @override
  String get filterEye => 'आंख';

  @override
  String get filterNose => 'नाक';

  @override
  String get filterMouth => 'मुंह';

  @override
  String get filterEar => 'कान';

  @override
  String get filterFinger => 'उंगलियां';

  @override
  String get filterUpperBody => 'ऊपरी शरीर';

  @override
  String get filterLowerBody => 'निचला शरीर';

  @override
  String get filterLeft => 'बायां';

  @override
  String get filterRight => 'दायां';

  @override
  String get asymmetry => 'असममित';

  @override
  String get isHigher => 'ऊंचा है';

  @override
  String get savedToGallery => 'गैलरी में सहेजा गया';

  @override
  String get descMildCFS =>
      'सिर थोड़ा आगे है, गर्दन पर दबाव पड़ने लगा है। अच्छी पोस्चर आदतों और स्ट्रेचिंग की जरूरत है।';

  @override
  String get mild => 'हल्का';

  @override
  String get levelNotAlignedGallerySkip =>
      'इमेज गैलरी में सहेजी नहीं गई क्योंकि यह लेवल में नहीं थी।';

  @override
  String get psisDescription => 'PSIS';

  @override
  String get asisDescription => 'ASIS';

  @override
  String get addPelvisPoint => 'पेल्विस पॉइंट जोड़ें';

  @override
  String touchLocationMessage(Object point) {
    return '$point का स्थान छुएं।';
  }

  @override
  String pointSetMessage(Object point) {
    return '$point सेट किया गया।';
  }

  @override
  String touchScreenMessage(Object point) {
    return 'स्क्रीन पर $point स्थान को छुएं।';
  }

  @override
  String get officialYoutube => 'HPE आधिकारिक YouTube';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get termsConditions => 'नियम और शर्तें';

  @override
  String get instructionPrecaution7 =>
      '7. सावधानी: लैंडमार्क समायोजन के दौरान क्रॉप बटन न दबाएं। स्थिति बदल सकती है।';

  @override
  String get actionConfirmStart => 'पुष्टि करें और शुरू करें';

  @override
  String get actionDoNotShowAgain => 'फिर से न दिखाएं';

  @override
  String get postureTypeTitle => 'पूर्ण शरीर आसन प्रकार (पार्श्व)';

  @override
  String get typeSwayBack => 'स्वे-बैक आसन (Sway-Back)';

  @override
  String get typeFlatBack => 'सपाट पीठ आसन (Flat-Back)';

  @override
  String get typeKyphosisLordosis => 'गोल पीठ-मेहराबदार पीठ आसन';

  @override
  String get typeMilitary => 'सैन्य प्रकार का आसन (Military Type)';

  @override
  String get typeNormal => 'सामान्य पार्श्व संरेखण';

  @override
  String get descSwayBack =>
      'पैरों के सापेक्ष पेल्विस आगे की ओर खिसका हुआ है, जिसमें लंबर सपाट और ऊपरी पीठ गोल है।';

  @override
  String get descFlatBack =>
      'प्राकृतिक लंबर कर्व का नुकसान (सपाट निचली पीठ)। झटके सहने की क्षमता में कमी।';

  @override
  String get descKyphosisLordosis =>
      'ऊपरी पीठ (गोल पीठ) और निचली पीठ (मेहराबदार पीठ) दोनों में अत्यधिक कर्व।';

  @override
  String get descMilitary =>
      'छाती ऊपर उठी हुई और लंबर स्पाइन हाइपरएक्स्टेंडेड। निचली पीठ में उच्च मांसपेशियों का तनाव।';

  @override
  String get upperBack => 'ऊपरी पीठ';

  @override
  String get waist => 'कमर';

  @override
  String get analysisStandards => 'विश्लेषण मानक';

  @override
  String get staticAnalysis => 'स्थिर आसन';

  @override
  String get squatAnalysis => 'ओवरहेड स्क्वाट';

  @override
  String get specialAnalysis => 'विशेष विश्लेषण';

  @override
  String get standardItem => 'मद';

  @override
  String get standardCriteria => 'मापदंड';

  @override
  String get standardCondition => 'स्थिति/परिणाम';

  @override
  String get swayRatio => 'स्वे अनुपात';

  @override
  String get newVersionAvailable => 'नया संस्करण उपलब्ध है';

  @override
  String get updateRequiredMessage =>
      'बेहतर सेवा सुनिश्चित करने के लिए,\nकृपया नवीनतम संस्करण में अपडेट करें।';

  @override
  String get goToStore => 'Google Play Store पर जाएं';

  @override
  String get tkaNormalTitle => 'गोल पीठ (थोरेसिक)';

  @override
  String get llaNormalTitle => 'मेहराबदार पीठ (लंबर)';

  @override
  String get ptaNormalTitle => 'पेल्विक झुकाव';

  @override
  String get kneeAlignmentTitle => 'घुटने का संरेखण';

  @override
  String get ohsaHipFlexionDepth => 'स्क्वाट की गहराई';

  @override
  String get ohsaDepthInsufficient => 'अपर्याप्त गहराई';

  @override
  String get ohsaDorsiflexionLeft => 'बायां टखना डोर्सिफ्लेक्सन';

  @override
  String get ohsaDorsiflexionRight => 'दायां टखना डोर्सिफ्लेक्सन';

  @override
  String get ohsaDorsiflexionNormal => '15° से अधिक';

  @override
  String get ohsaMobilityLacking => 'सीमित गतिशीलता';

  @override
  String get ohsaKneeAlignmentLeft => 'बाएं घुटने का संरेखण (सामने)';

  @override
  String get ohsaKneeAlignmentRight => 'दाएं घुटने का संरेखण (सामने)';

  @override
  String get ohsaTorsoTibiaDiff => 'धड़-टिबिया समानांतर अंतर';

  @override
  String get ohsaTorsoExcessiveLean => 'अत्यधिक आगे की ओर झुकना';

  @override
  String get ohsaWeightShift => 'असममित वजन शिफ्ट';

  @override
  String get ohsaWeightShiftLeft => 'बायां शिफ्ट';

  @override
  String get ohsaWeightShiftRight => 'दायां शिफ्ट';

  @override
  String get ohsaShoulderFlexion => 'कंधे का झुकने का कोण';

  @override
  String get ohsaArmsFallForward => 'बाहें आगे गिरती हैं';

  @override
  String get under10Degrees => '5° से कम';

  @override
  String get ohsaDetailedMetrics => 'विस्तृत मेट्रिक्स (OHSA)';

  @override
  String get statusNotMeasurable => 'N/A';

  @override
  String get desktopServerConnected => 'सर्वर कनेक्टेड';

  @override
  String get desktopServerDisconnected => 'सर्वर कनेक्ट नहीं है';

  @override
  String get desktopServerOn => 'सर्वर चालू';

  @override
  String get desktopServerOff => 'सर्वर बंद';

  @override
  String get desktopServerGuide =>
      'चलाएँ: cd server && uvicorn main:app --host 127.0.0.1 --port 8001';

  @override
  String get desktopLoadFileHint =>
      'फ़ाइल लोड करने के लिए दाएँ पैनल पर बटन क्लिक करें';

  @override
  String get desktopAnalyzing => 'विश्लेषण हो रहा है...';

  @override
  String get desktopAngleMeasurements => 'कोण माप';

  @override
  String get desktopViewType => 'दृश्य प्रकार';

  @override
  String get desktopFront => 'सामने';

  @override
  String get desktopAngle => 'कोण';

  @override
  String get desktopValue => 'मान';

  @override
  String get desktopHowToUse => 'उपयोग कैसे करें';

  @override
  String get desktopHowToUseStep1 => '1. एक छवि फ़ाइल चुनें (दायाँ पैनल)';

  @override
  String get desktopHowToUseStep2 =>
      '2. पोज़ का पता लगाने के लिए \'विश्लेषण शुरू करें\' पर क्लिक करें';

  @override
  String get desktopHowToUseStep3 =>
      '3. स्थिति सही करने के लिए लैंडमार्क खींचें';

  @override
  String get desktopHowToUseStep4 =>
      '4. कोण वास्तविक समय में पुनर्गणना किए जाते हैं';

  @override
  String get ok => 'OK';

  @override
  String get keyframeGenerationFailed => 'Keyframe Generation Warning';

  @override
  String get keyframeGenerationFailedMessage =>
      'Some keyframe images could not be generated properly.';

  @override
  String get licenseLoginButton => 'लॉगिन';

  @override
  String get licenseSignupButton => 'साइन अप';

  @override
  String get licenseName => 'नाम';

  @override
  String get licenseEmail => 'ईमेल';

  @override
  String get licensePassword => 'पासवर्ड';

  @override
  String get licenseConfirmPassword => 'पासवर्ड की पुष्टि करें';

  @override
  String get licenseNameRequired => 'कृपया अपना नाम दर्ज करें।';

  @override
  String get licenseEmailRequired => 'कृपया अपना ईमेल दर्ज करें।';

  @override
  String get licenseEmailInvalid => 'कृपया एक मान्य ईमेल दर्ज करें।';

  @override
  String get licensePasswordRequired => 'कृपया अपना पासवर्ड दर्ज करें।';

  @override
  String get licensePasswordTooShort =>
      'पासवर्ड कम से कम 6 अक्षर का होना चाहिए।';

  @override
  String get licensePasswordMismatch => 'पासवर्ड मेल नहीं खाते।';

  @override
  String get licenseNoAccount => 'खाता नहीं है?';

  @override
  String get licenseHasAccount => 'पहले से खाता है?';

  @override
  String get licenseForgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get licenseResetDescription =>
      'अपना ईमेल दर्ज करें और हम आपको पासवर्ड रीसेट लिंक भेजेंगे।';

  @override
  String get licenseResetButton => 'रीसेट लिंक भेजें';

  @override
  String get licenseResetSent => 'पासवर्ड रीसेट ईमेल भेज दिया गया है।';

  @override
  String get licenseInvalidCredentials => 'ईमेल या पासवर्ड गलत है।';

  @override
  String get licenseEmailExists => 'यह ईमेल पहले से पंजीकृत है।';

  @override
  String get licenseNetworkError => 'कृपया अपना नेटवर्क कनेक्शन जांचें।';

  @override
  String get licenseAccountDisabled =>
      'खाता अक्षम है। कृपया सहायता से संपर्क करें।';

  @override
  String get licenseServerError =>
      'सर्वर त्रुटि। कृपया बाद में पुनः प्रयास करें।';

  @override
  String get licenseUnknownError => 'एक अज्ञात त्रुटि हुई।';

  @override
  String get licenseTrialActive => 'निःशुल्क परीक्षण';

  @override
  String get licenseActive => 'लाइसेंस सक्रिय';

  @override
  String get licenseDaysLeft => ' दिन शेष';

  @override
  String get licensePlan => 'योजना';

  @override
  String get licenseManage => 'सदस्यता प्रबंधित करें';

  @override
  String get licenseLogout => 'लॉगआउट';

  @override
  String get licenseLogoutConfirm =>
      'क्या आप लॉगआउट करना चाहते हैं? ऐप का उपयोग करने के लिए आपको फिर से लॉगिन करना होगा।';
}
