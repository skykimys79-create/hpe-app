// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'HPE';

  @override
  String get language => 'Language';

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
  String get headNeck => 'Head & Neck';

  @override
  String get pelvisLeg => 'Pelvis & Leg';

  @override
  String get scoliosis => 'Physical Balance';

  @override
  String get movement => 'Movement';

  @override
  String get advice => 'Advice';

  @override
  String get webTitle => 'AI-Powered Posture & Body Analysis';

  @override
  String get webSubtitle =>
      'Analyze forward head posture, Physical Balance, and Walking patterns precisely using ML Kit and get personalized exercise recommandations.';

  @override
  String get downloadOnAndroid => 'Get it on Google Play';

  @override
  String get downloadOnIOS => 'Download on the App Store';

  @override
  String get featureGait => 'Walking Analysis';

  @override
  String get featureGolf => 'Golf Swing Analysis';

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
  String get unknown => 'Unknown';

  @override
  String errorUnsupportedAnalysisType(String type) {
    return 'Cannot open result screen for type \'$type\'.';
  }

  @override
  String get saveToDevice => 'Save to Device';

  @override
  String pdfSaved(String path) {
    return 'PDF Saved:\n$path';
  }

  @override
  String pdfSaveFailed(String error) {
    return 'PDF Save Failed: $error';
  }

  @override
  String get labelName => 'Name';

  @override
  String get labelGender => 'Gender';

  @override
  String get labelAnalysisType => 'Analysis';

  @override
  String get labelDate => 'Date';

  @override
  String get golfAnalysisTitle => 'Golf Analysis';

  @override
  String get postureAnalysisTitle => 'Posture Analysis';

  @override
  String get genderMale => 'Male';

  @override
  String get genderFemale => 'Female';

  @override
  String get postureAnalysis => 'Posture Analysis';

  @override
  String get headAndNeck => 'Neck Balance Analysis';

  @override
  String get pelvisAndLegs => 'Legs Balance Analysis';

  @override
  String get scoliosisAnalysis => 'Physical Balance Analysis';

  @override
  String get overheadSquat => 'Overhead Squat Analysis';

  @override
  String get slrTest => 'Leg Raise Flexibility Analysis';

  @override
  String get slsAnalysis => 'Single Leg Stance (SLS) Analysis';

  @override
  String get movementAnalysis => 'Movement Analysis';

  @override
  String get gaitAnalysis => 'Walking Analysis';

  @override
  String get analysisHipleg => 'Leg Balance Analysis';

  @override
  String get analysisPosture => 'Posture Balance Analysis';

  @override
  String get analysisHeadNeck => 'Neck Balance Analysis';

  @override
  String get analysisSpine => 'Spine & Pelvis Analysis';

  @override
  String get analysisScoliosis => 'Physical Balance Analysis';

  @override
  String get analysisOverheadSquat => 'Overhead Squat Analysis';

  @override
  String get analysisMovement => 'Movement Analysis';

  @override
  String get analysisGait => 'Walking Analysis';

  @override
  String get analysisGolf => 'Golf Analysis';

  @override
  String get exercise => 'Exercise';

  @override
  String get exerciseAdvice => 'Customized Routine';

  @override
  String get home => 'Home';

  @override
  String get restcount => 'Rest Count';

  @override
  String get exercisecount => 'Excercise Count';

  @override
  String get title => 'title';

  @override
  String get report => 'Result Report';

  @override
  String get counseling => 'Counseling';

  @override
  String get settings => 'Settings';

  @override
  String get update => 'Update';

  @override
  String get reportScreenTitle => 'Result Report';

  @override
  String get counselingScreenTitle => 'Send Counseling';

  @override
  String get settingsScreenTitle => 'Settings';

  @override
  String get updateScreenTitle => 'Update';

  @override
  String get deviceSettings => 'Device Settings';

  @override
  String get measurementManual => 'Measurement Manual';

  @override
  String get appInformation => 'Precautions & App Info';

  @override
  String get deleteReport => 'Delete Report';

  @override
  String get cancel => 'Cancel';

  @override
  String get deleteSelectedItems => 'Delete Selected';

  @override
  String get deleteConfirmation => 'Confirm Deletion';

  @override
  String deleteConfirmationMessage(int count) {
    return 'Are you sure you want to delete $count report(s)?';
  }

  @override
  String get delete => 'Delete';

  @override
  String reportsDeleted(int count) {
    return '$count report(s) have been deleted.';
  }

  @override
  String get noSavedReports => 'No saved reports.';

  @override
  String errorOccurred(String error) {
    return 'An error occurred: $error';
  }

  @override
  String pdfOpenError(String message) {
    return 'Could not open Result viewer: $message';
  }

  @override
  String get pdfNotFoundError =>
      'Result file not found. It may have been deleted.';

  @override
  String get enterInquiryTitle => 'Enter the title of your inquiry.';

  @override
  String get content => 'Content';

  @override
  String get enterInquiryContent => 'Enter the details of your inquiry.';

  @override
  String get send => 'Send';

  @override
  String get fillAllFields => 'Please fill in both the title and content.';

  @override
  String get emailAppError =>
      'Could not open the email app. Please check if an email app is installed on your device.';

  @override
  String get latestVersion => 'You are on the latest version';

  @override
  String currentVersion(String version) {
    return 'Current Version: $version';
  }

  @override
  String get whatsNew => 'What\'s New';

  @override
  String get releaseDate => 'v1.0.0 (23/01/2026)';

  @override
  String get releaseNotes =>
      '- The official service has been launched.\n- The next update will add posture improvement exercises for elbows, hands, and feet.';

  @override
  String get selectVideo => 'Select Video';

  @override
  String get takeVideoWithCamera => 'Take video with camera';

  @override
  String get selectVideoFromGallery => 'Select video from gallery';

  @override
  String get videoAnalysisFailed => 'Could not analyze pose in the video.';

  @override
  String videoAnalysisError(String error) {
    return 'Video analysis error: $error';
  }

  @override
  String get pleaseAnalyzeAtLeastOneVideo =>
      'Please analyze at least one video.';

  @override
  String get reportInfoInputTitle => 'Report Information';

  @override
  String get nameLabel => 'Name';

  @override
  String get pleaseEnterName => 'Please enter a name.';

  @override
  String get sexLabel => 'Sex';

  @override
  String get male => 'Male';

  @override
  String get female => 'Female';

  @override
  String get createPdf => 'Create Result';

  @override
  String pdfCreationError(String error) {
    return 'Result creation failed: $error';
  }

  @override
  String get touchToSelectVideo => 'Touch the screen to select a video';

  @override
  String get touchToSelectGaitVideo =>
      'Touch the screen to select a Walking video';

  @override
  String get editAndAnalyzeImage => 'Edit & Analyze Image';

  @override
  String get complete => 'Complete';

  @override
  String get cropImage => 'Crop Image';

  @override
  String get faceNotFound => 'Could not find a face.';

  @override
  String get poseNotFound => 'Could not recognize a pose.';

  @override
  String get analysisDiagnosisResult => 'Analysis Result';

  @override
  String get allAnglesNormal => 'All body angles are within the normal range.';

  @override
  String get confirm => 'Confirm';

  @override
  String get crop => 'Crop';

  @override
  String get removeBackground => 'Remove BG';

  @override
  String get blurFace => 'Blur Face';

  @override
  String get startAnalysis => 'Analyze';

  @override
  String pdfViewerError(String message) {
    return 'Could not open Result viewer: $message';
  }

  @override
  String cameraErrorPhoto(String error) {
    return 'Photo capture failed: $error';
  }

  @override
  String cameraErrorVideoStart(String error) {
    return 'Failed to start video recording: $error';
  }

  @override
  String cameraErrorVideoStop(String error) {
    return 'Video save failed: $error';
  }

  @override
  String get levelCorrect => 'Level is correct';

  @override
  String get recording => 'REC';

  @override
  String get pleaseCompleteAllAnalyses =>
      'Please complete all posture analyses.';

  @override
  String get selectImage => 'Select Image';

  @override
  String get takePhotoWithCamera => 'Take a photo with camera';

  @override
  String get selectFromGallery => 'Select from gallery';

  @override
  String get touchToStart => 'Touch the screen';

  @override
  String get recommendedExercises => 'Exercises';

  @override
  String get completeAnalysisForRecommendations =>
      'Please complete a posture analysis first.\nCustomized exercises will be recommended based on the results.';

  @override
  String get cfsLabel => 'Forward Head';

  @override
  String get cesLabel => 'Flat Neck';

  @override
  String get crsLabel => 'Cervical rotation';

  @override
  String get tfsLabel => 'Round Back';

  @override
  String get tesLabel => 'Flat Back (T)';

  @override
  String get lfsLabel => 'Flat Back (L)';

  @override
  String get lesLabel => 'Arched Back(Lumbar)';

  @override
  String get lumbarDisc => 'Lower Back Sensitivity';

  @override
  String get patLabel => 'Ant. Pelvic Tilt';

  @override
  String get pptLabel => 'Post. Pelvic Tilt';

  @override
  String get kvalLabel => 'Knock Knees';

  @override
  String get kvarLabel => 'Bow Legs';

  @override
  String get kneepain => 'Knee Pain';

  @override
  String get psLabel => 'Pronation';

  @override
  String get ssLabel => 'Supination';

  @override
  String get idsLabel => 'IDS';

  @override
  String get habdsLabel => 'Hip Abduction Pattern';

  @override
  String get haddsLabel => 'Hip Adduction Pattern';

  @override
  String get sisLabel => 'Pinching';

  @override
  String get mypage => 'Mypage';

  @override
  String get mypageExerciseTitle => 'Save Routine';

  @override
  String get addExercisePrompt =>
      'Please add the option to save regular workouts.';

  @override
  String get searchExerciseHint => 'Search exercises...';

  @override
  String get exerciseAlreadyAdded => 'Exercise already added.';

  @override
  String get appSettingsTitle => 'App Settings';

  @override
  String get autoNavigateSettingTitle =>
      'Auto-navigate to next exercise upon completion';

  @override
  String get autoNavigateEnabledSubtitle =>
      'Automatically moves to the next exercise upon completion.';

  @override
  String get autoNavigateDisabledSubtitle =>
      'Press the \"Next Stage\" button to move manually after completion.';

  @override
  String get nextStageButton => 'Next Stage';

  @override
  String get allExercisesCompleted => 'exercises completed!';

  @override
  String get stopExercise => 'Stop';

  @override
  String get consultation => 'Consultation';

  @override
  String get analyzingMessage => 'Analyzing... This may take about 1 minute';

  @override
  String get instructionTitle => '\"Human Position Evaluation\" App User Guide';

  @override
  String get instructionIntro =>
      'Thank you for using the Human Position Evaluation app.\n\nOur app is a smart posture analysis solution that utilizes the latest Artificial Intelligence (AI) technology to precisely analyze your posture and help you regain healthy body balance. Through simple analysis starting with just one smartphone photo without complex equipment, intuitively understand your body\'s imbalances and even get personalized exercise advice.';

  @override
  String get instructionFeaturesTitle => 'Introduction to Main Features';

  @override
  String get instructionFeaturesIntro =>
      'Our app provides detailed analysis functions tailored to the diverse needs of users.';

  @override
  String get instructionFeaturePosture =>
      '* Posture Balance Analysis: Comprehensively analyzes the balance of the entire body from head to toe, including front, side, and back views.';

  @override
  String get instructionFeatureHeadNeck =>
      '* Neck Balance Analysis: Focuses on analyzing common cervical alignment issues in modern people, such as forward head posture and flat neck.';

  @override
  String get instructionFeaturePelvisLegs =>
      '* Legs Balance Analysis: Analyses lower body imbalances, including pelvic tilt and leg alignment (bow legs/knock knees).';

  @override
  String get instructionFeatureScoliosis =>
      '* Physical Balance Analysis: Provides a simple screening test to check the left-right balance and alignment of the spine through simple movements.';

  @override
  String get instructionFeatureReport =>
      '* Result Report: All analysis results are provided as Result files containing detailed explanations and measurements, allowing you to review and track changes anytime.';

  @override
  String get instructionFeatureAdvice =>
      '* Exercise Advice: Recommends customized exercise guides essential for the user based on the analysis results.';

  @override
  String get instructionHowToUseTitle =>
      'How to Use the App (Step-by-Step Guide)';

  @override
  String get instructionStep1Title => '1. Select Analysis Menu';

  @override
  String get instructionStep1Desc =>
      'Select the area you want to analyze (e.g., \'Posture Analysis\') from the home screen.';

  @override
  String get instructionStep2Title => '2. Prepare for Shooting & Select Photo';

  @override
  String get instructionStep2Desc =>
      'Touch the camera icon in the center of the screen and choose either `Take a photo with camera` or `Select from gallery`. For accurate analysis, please refer to the shooting guide on the \'Precautions\' page below.';

  @override
  String get instructionStep3Title => '3. Edit Image (Optional)';

  @override
  String get instructionStep3Desc =>
      'Once the captured photo appears on the screen, you can use the tool bar on the right to edit the image. Use the `Crop` tool to ensure the entire body is included, and use the `Remove BG`, `Blur Face` features as needed.';

  @override
  String get instructionStep4Title => '4. Run Analysis & Check Results';

  @override
  String get instructionStep4Desc =>
      'Press the `Analyze` (magic wand icon) button, and the AI will analyze your posture shortly. Once the analysis is complete, the Analysis results will be displayed in a pop-up.';

  @override
  String get instructionStep5Title => '5. Generate Result Report';

  @override
  String get instructionStep5Desc =>
      'After completing all the shots for the analysis menu (e.g., front, back, side), the `Result Logo` button at the bottom will be enabled. Press the button to view and save a detailed report containing all measurements and Analysis results.';

  @override
  String get instructionPrecautionsTitle => 'Precautions for Accurate Analysis';

  @override
  String get instructionPrecautionsIntro =>
      'The accuracy of AI analysis is greatly affected by the quality of the photo. Please follow the guide below for the best results.';

  @override
  String get instructionPrecautionsClothing =>
      '1. Clothing: Wear tight-fitting clothes that clearly show your body lines. Loose clothing can obscure joint positions and reduce analysis accuracy.';

  @override
  String get instructionPrecautionsBackground =>
      '2. Background: It is best to shoot against a plain, light-colored wall without objects or patterns.';

  @override
  String get instructionPrecautionsLighting =>
      '3. Lighting: Shoot in a bright, evenly lit environment to avoid shadows covering the entire body.';

  @override
  String get instructionPrecautionsPose =>
      '4. Posture: Do not consciously try to hold a correct posture; stand in your most comfortable and natural state.';

  @override
  String get instructionPrecautionsAngle =>
      '5. Angle: Align the camera with the center height of your body. Ensure your body is not twisted for front/back shots, and maintain a precise 90° angle between the camera and your body for side shots.';

  @override
  String get instructionPrecautionsFullBody =>
      '6. Full Body Shot: Your entire body, from the top of your head to your toes, must be included within the photo frame.';

  @override
  String get instructionDisclaimerTitle =>
      'Important Precautions and Disclaimer';

  @override
  String get instructionDisclaimerMedicalTitle => '1. Medical Limitations';

  @override
  String get instructionDisclaimerMedical1 =>
      '* This app is an **auxiliary wellness tool** for health management and is not a medical device.';

  @override
  String get instructionDisclaimerMedical2 =>
      '* The analysis results and information provided by the app are for reference only and cannot replace professional medical advice.';

  @override
  String get instructionDisclaimerMedical3 =>
      '• For a more detailed assessment, we recommend consulting a professional.';

  @override
  String get instructionDisclaimerTechnicalTitle => '2. Technical Limitations';

  @override
  String get instructionDisclaimerTechnical1 =>
      '* Analysis results are based on AI pose estimation technology, and accuracy can be affected by shooting conditions (lighting, background, clothing), camera angle, etc.';

  @override
  String get instructionDisclaimerTechnical2 =>
      '* There may be a slight margin of error in the calculated angles.';

  @override
  String get instructionDisclaimerExerciseTitle =>
      '3. Precautions During Exercise';

  @override
  String get instructionDisclaimerExercise1 =>
      '* Recommended exercises are general guidelines and their effectiveness may vary depending on individual physical conditions.';

  @override
  String get instructionDisclaimerExercise2 =>
      '* If you feel pain or discomfort during exercise, stop immediately and seek professional advice.';

  @override
  String get instructionDisclaimerSupportTitle => '4. Inquiries and Support';

  @override
  String get instructionDisclaimerSupportDesc =>
      'If you have any questions while using the app or need professional advice, please use the **`Counseling`** feature in the bottom menu to send your inquiry.';

  @override
  String get instructionOutro =>
      'We hope you find a healthy posture with our Human Position Evaluation app.';

  @override
  String get measurementManualContent =>
      '## 1. Static Posture Analysis (Body Alignment)\n\n<Horizontal Balance>\n- Lip Balance (NMA) : Check for facial symmetry and tilt\n- Eye Level : Horizontal balance between eyes (Head tilt check)\n- Ear Level : Level check between ears (Neck alignment)\n- Shoulder Level : Check for uneven shoulder heights\n- Hip Level : Pelvic balance check (Leg length difference/Pelvic tilt)\n- Knee Level : Horizontal alignment of knee centers\n- Ankle Level : Horizontal alignment of ankles\n\n<Vertical Alignment>\n- Heel Angle (AHA) : Vertical alignment of the heel (Pronation/Supination check)\n- Head Tilt (HNA) : Head alignment relative to the center line\n\n<Joint Angles & Alignment>\n- Carrying Angle (WESA) : Natural angle of the arm at the elbow\n- Shoulder-Hip Alignment (ESHA) : Upper body posture line\n- Torso Lean (SHKA) : Side view upper body inclination\n- Leg Alignment (KVA) : Knee alignment check (Bow-leg/Knock-knee patterns)\n- Q-angle : Pelvis-Knee-Shin angle (Knee stability indicator)\n- Ankle Angle (KAFA) : Foot alignment relative to the knee\n\n<Side Profile (Spinal Curves)>\n- Forward Head (CVA) : \'Text Neck\' check (Head position relative to shoulders)\n- Neck Curve (C-Curve) : Natural curve of the neck (Check for Flat Neck)\n- Upper Back Curve (Thoracic) : Rounding of the upper back (Hunchback check)\n- Lower Back Curve (Lumbar) : Curve of the lower back (Sway Back/Flat Back)\n- Pelvic Tilt (PTA) : Anterior (Forward) or Posterior (Backward) tilt of the pelvis\n\n<Physical Balance Screening>\n- Physical Balance : Estimated by comparing Left/Right side body angles\n\n---\n\n## 2. Walking Analysis (Walking Pattern)\n\n<Key Walking Phases>\n- Heel Contact : How the heel lands (Shock absorption)\n- Mid Stance : Stability while balancing on one leg\n- Push Off : Using the toes to propel forward\n- Leg Swing : Movement of the leg through the air\n\n<Performance Indicators>\n- Foot Direction (FPA) : In-toeing (pigeon-toed) or Out-toeing (duck-footed)\n- Step Length : Distance of a single step\n- Stride Length : Distance of a full Walking cycle (Right + Left)\n- Walking Speed : Pace of walking (m/s)\n\n---\n\n## 3. Golf Swing Analysis\n\n<Swing Phases>\n- Address : Setup posture\n- Top : Peak of the backswing\n- Impact : Moment of striking the ball\n- Finish : Follow-through and balance\n\n<Performance Indicators>\n- X-Factor : Separation between shoulders and hips (Core Power)\n- Sway : Excessive lateral hip movement during backswing\n- Slide : Excessive lateral hip slide during downswing\n- Reverse Spine Angle : Unsafe backward bending of the spine at the top\n- Posture Retention : Maintaining spine angle throughout the swing\n\n---\n\n## 4. Leg Raise Flexibility Test\n\n<Test Overview>\n- Lying on back, lifting leg to assess hamstring flexibility and lower back health\n\n<Range of Motion Guide>\n- 0° ~ 30° : Limited Hip Mobility (Potential hip stiffness)\n- 30° ~ 70° : Neural Tension (Possible nerve sensitivity or disc pressure)\n- 70°+ : Good Flexibility (Tight hamstrings may still be present)';

  @override
  String get autoStartExerciseTitle => 'Auto-start Exercise ';

  @override
  String get autoStartExerciseSubtitle =>
      'Rests for the set duration when starting and moving to the next stage.';

  @override
  String get workoutTimeOptionsTitle => 'Set Workout Time Options';

  @override
  String get workoutTimeOptionsSubtitle =>
      'Select time options to display on the exercise screen.';

  @override
  String get workoutRepsOptionsTitle => 'Set Workout Sets/Reps Options';

  @override
  String get workoutRepsOptionsSubtitle =>
      'Select sets/reps options to display on the exercise screen.';

  @override
  String get restDurationTitle => 'Set Rest Duration (Max 20s)';

  @override
  String restDurationSubtitle(int duration) {
    return 'Rest time before start/next: ${duration}s';
  }

  @override
  String get repIntervalTitle => 'Set Repetition Interval (1-3s)';

  @override
  String repIntervalSubtitle(int interval) {
    return 'Interval between voice cues: ${interval}s';
  }

  @override
  String get autoStartWorkoutTitle => 'Auto-Start Default Workout';

  @override
  String get autoStartWorkoutHint => 'Select an option';

  @override
  String get appSettingsAutoFullScreenTitle =>
      'Auto Full-Screen on Exercise Start';

  @override
  String get appSettingsAutoFullScreenSubtitle =>
      'Displays the GIF in full-screen after the \'Exercise Start\' cue.';

  @override
  String get golfAnalysisSettings => 'Golf Analysis Settings';

  @override
  String get proModeTitle => 'Apply Pro Standards';

  @override
  String get proModeDesc => 'Strict analysis based on PGA Tour averages.';

  @override
  String get amateurModeDesc =>
      'Realistic analysis suitable for amateur golfers.';

  @override
  String get unitSets => 'Sets';

  @override
  String get unitReps => 'Reps';

  @override
  String get unitSeconds => 'Sec';

  @override
  String get resumeExercise => 'Resume';

  @override
  String get quitExercise => 'Quit';

  @override
  String get exerciseStart => 'Exercise Start';

  @override
  String get rest => 'Rest';

  @override
  String get restStart => 'Rest Start';

  @override
  String get nextStage => 'Next Exercise';

  @override
  String autoStartMessage(int duration) {
    return 'Exercise starting in ${duration}s';
  }

  @override
  String get staticInspection => 'Static Inspection';

  @override
  String get movementInspection => 'Movement Inspection';

  @override
  String get diseaseExercise => 'Customized Routine';

  @override
  String get sportsExercise => 'Sports Exercise';

  @override
  String get neck => 'Neck';

  @override
  String get shoulder => 'Shoulder';

  @override
  String get back => 'Back';

  @override
  String get lumbar => 'Lumbar';

  @override
  String get pelvis => 'Pelvis';

  @override
  String get knee => 'Knee';

  @override
  String get ankleFoot => 'Ankle/Foot';

  @override
  String get elbow => 'Elbow';

  @override
  String get wristHand => 'Wrist/Hand';

  @override
  String get golfExercise => 'Golf Exercise';

  @override
  String get contentPreparing => 'Content is being prepared.';

  @override
  String get antalgicGaitTitle => 'Limping Pattern';

  @override
  String antalgicGaitDesc(String normalSpeed) {
    return '• Decreased walking speed: Tendency to walk slower due to pain. (Normal approx. $normalSpeed m/s)';
  }

  @override
  String get spasticGaitTitle => 'Stiff';

  @override
  String get spasticGaitDesc =>
      '• Increased stride time & decreased speed: Similar to dragging legs or inefficient movement patterns.';

  @override
  String get ataxicGaitTitle => 'Unbalanced';

  @override
  String ataxicGaitDesc(String normalWidth) {
    return '• Increased step width: Tendency to widen stance for balance. (Normal approx. $normalWidth cm)';
  }

  @override
  String get parkinsonianGaitTitle => 'Short Shuffling Pattern';

  @override
  String get parkinsonianGaitDesc =>
      '• Decreased step length & increased cadence: Similar to shuffling steps with short, quick movements.';

  @override
  String get steppageGaitTitle => 'High-Stepping Pattern';

  @override
  String get steppageGaitDesc =>
      '• Increased stride time & decreased speed: Compensatory high stepping due to foot drop, leading to slower speed.';

  @override
  String get myopathicGaitTitle => 'Swaying Walk';

  @override
  String get myopathicGaitDesc =>
      '• Increased step width & decreased cadence: Similar to waddling Walking to maintain stability.';

  @override
  String get earLevel => 'Ear Level';

  @override
  String get shoulderLevel => 'Shoulder Level';

  @override
  String get hipLevel => 'Hip Level';

  @override
  String get kneeLevel => 'Knee Level';

  @override
  String get ankleLevel => 'Ankle Level';

  @override
  String get footLevel => 'Foot Level';

  @override
  String get elbowLevel => 'Elbow Level';

  @override
  String get wristLevel => 'Wrist Level';

  @override
  String get elbowAngle => 'Elbow Angle';

  @override
  String get shoulderAngle => 'Shoulder Angle';

  @override
  String get hipAngle => 'Hip Angle';

  @override
  String get hipAddAbd => 'Hip Add/Abd';

  @override
  String get kneeAngle => 'Knee Angle';

  @override
  String get ankleAngle => 'Ankle Angle';

  @override
  String get headLevel => 'Head Level';

  @override
  String get lumbarLordosis => 'Arched Back(Lumbar)';

  @override
  String get pelvicTilt => 'Pelvic Tilt';

  @override
  String get spineForwardTilt => 'Spine Fwd Tilt';

  @override
  String get kneeFlex => 'Knee Flex';

  @override
  String get shoulderTurn => 'Shoulder Turn';

  @override
  String get hipTurn => 'Hip Turn';

  @override
  String get shoulderTilt => 'Shoulder Tilt';

  @override
  String get hipTilt => 'Hip Tilt';

  @override
  String get hipLateralShift => 'Hip Lateral Shift';

  @override
  String get kneeAlignment => 'Knee Alignment';

  @override
  String get footProgression => 'Foot Progression';

  @override
  String get heelAlignment => 'Heel Alignment';

  @override
  String get eyeLevel => 'Eye Level';

  @override
  String get mouthLevel => 'Mouth Level';

  @override
  String get lumbarLevel => 'Lumbar Level';

  @override
  String get hipAdduction => 'Hip Adduction/Abduction';

  @override
  String get kneeValgusAngle => 'Knock Knees Angle';

  @override
  String get qAngle => 'Q-Angle';

  @override
  String get ankleAngleAA => 'Ankle Angle';

  @override
  String get ankleHeelAngle => 'Ankle-Heel Angle';

  @override
  String get footDirection => 'Foot Direction';

  @override
  String get femurRotation => 'Femur Rotation';

  @override
  String get kneePosition => 'Knee Position';

  @override
  String get pelvicTiltPosterior => 'Pelvic Tilt';

  @override
  String get heelRise => 'Heel Rise';

  @override
  String get cvaName => 'Cervical Vertical Angle';

  @override
  String get cmaName => 'Cranio-Horizontal Angle';

  @override
  String get claName => 'Cervical Angle';

  @override
  String get tkaName => 'Thoracic Angle';

  @override
  String get llaName => 'Lumbar Angle';

  @override
  String get ptaName => 'Pelvic Tilt Angle';

  @override
  String get nmaName => 'Nose-Mouth Angle';

  @override
  String get asaName => 'Acromion-Slope Angle';

  @override
  String get hnaName => 'Head-Neck Angle';

  @override
  String get haaName => 'Head-Arm Angle';

  @override
  String get noseEarAngle => 'Nose-Ear Angle';

  @override
  String get normalState => 'Normal';

  @override
  String get abnormalState => 'Attention Needed';

  @override
  String get cautionState => 'Caution';

  @override
  String get leftSide => 'L';

  @override
  String get rightSide => 'R';

  @override
  String get outside => 'Outside';

  @override
  String get inside => 'Inside';

  @override
  String get neutral => 'Neutral';

  @override
  String get inward => 'Inward';

  @override
  String get outward => 'Outward';

  @override
  String get pat => 'PAT';

  @override
  String get ppt => 'PPT';

  @override
  String get diagnosisResult => 'Result';

  @override
  String get analyzedViews => 'Analyzed Views';

  @override
  String get measurementValue => 'Value';

  @override
  String get overactiveMuscles => 'Overactive Muscles';

  @override
  String get underactiveMuscles => 'Underactive Muscles';

  @override
  String get gaitAnalysisReport => 'Walking Analysis Report';

  @override
  String get gaitSummaryTitle => 'Walking Summary';

  @override
  String get abnormalGaitDiagnosisTitle => 'Walking Pattern Check';

  @override
  String get normalGait => 'Normal Walking';

  @override
  String get normalGaitMessage => 'Normal Walking';

  @override
  String get keyFramesTitle => 'Key Frames';

  @override
  String get cycleGraphsTitle => 'Cycle Graphs';

  @override
  String get hipAngleGraph => 'Hip Angle';

  @override
  String get kneeAngleGraph => 'Knee Angle';

  @override
  String get ankleAngleGraph => 'Ankle Angle';

  @override
  String get footAngleGraph => 'Foot Angle';

  @override
  String get shareResult => 'Share Result';

  @override
  String get pdfGeneratingMessage => 'Generating PDF...';

  @override
  String get analysisDate => 'Analysis Date';

  @override
  String get totalStrides => 'Total Strides:';

  @override
  String get totalSteps => 'Total Steps:';

  @override
  String get avgStrideLength => 'Avg Stride Length:';

  @override
  String get avgStepLength => 'Avg Step Length:';

  @override
  String get avgStepWidth => 'Avg Step Width:';

  @override
  String get avgCadence => 'Avg Cadence:';

  @override
  String get avgStrideTime => 'Avg Stride Time:';

  @override
  String get avgStepTime => 'Avg Step Time:';

  @override
  String get avgWalkingSpeed => 'Avg Walking Speed:';

  @override
  String get heelStrike => 'Heel Strike';

  @override
  String get midStance => 'Mid Stance';

  @override
  String get toeOff => 'Toe Off';

  @override
  String get midSwing => 'Mid Swing';

  @override
  String get cycleEnd => 'Cycle End';

  @override
  String get left => 'Lt';

  @override
  String get right => 'Rt';

  @override
  String get sideRight => 'Right';

  @override
  String get sideLeft => 'Left';

  @override
  String get summaryTab => 'Summary';

  @override
  String get diagnosisTab => 'Analysis';

  @override
  String get keyFramesTab => 'Key Frames';

  @override
  String get graphsTab => 'Graphs';

  @override
  String get noGaitCyclesFound => 'No Walking cycles found.';

  @override
  String get noGaitPhasesFound => 'No Walking phases found.';

  @override
  String get dataNotFound => 'data not found.';

  @override
  String get imageLoadFailed => 'Image load failed';

  @override
  String get noImage => 'No Image';

  @override
  String get majorAngleMeasurements => 'Major Angle Measurements';

  @override
  String get measurementItem => 'Item';

  @override
  String get measuredAngle => 'Measured Angle';

  @override
  String get noGaitCyclesForGraph => 'No Walking cycles available for graph.';

  @override
  String get pdfShareError => 'Failed to share PDF';

  @override
  String get diySettingTitle => 'Workout Settings';

  @override
  String get autoStartWorkoutSettingTitle =>
      'Default Auto-Start Workout Settings';

  @override
  String get repsType => 'Reps';

  @override
  String get timeType => 'Time';

  @override
  String get setsLabel => 'Sets';

  @override
  String get repsLabel => 'Reps';

  @override
  String get timeLabel => 'Time (Sec)';

  @override
  String get apply => 'Apply';

  @override
  String get save => 'Save';

  @override
  String get restartExercise => 'Restart';

  @override
  String get trimVideoTitle => 'Trim Video';

  @override
  String get trimSave => 'Save & Analyze';

  @override
  String get trimLoading => 'Loading video...';

  @override
  String get trimError => 'Failed to load video';

  @override
  String get trimSaveSuccess => 'Video saved successfully';

  @override
  String get slrResultUnder35 =>
      'Under 35°: Likely due to limited hip mobility or tight glutes. Piriformis stretching and hip mobility exercises are recommended.';

  @override
  String get slrResult35to70 =>
      '35° ~ 70° : Sign of significant hamstring tightness or lower back stiffness. If sharp pain or tingling occurs, **please stop and seek professional advice**.';

  @override
  String get slrResultOver70 =>
      'Over 70°: Good flexibility range. Any tightness felt is likely due to hamstring or hip muscle stiffness.';

  @override
  String get diagnosisNormalMessage =>
      'Great alignment! Within the healthy range.';

  @override
  String get diagnosisNoLogic =>
      'No analysis logic available for this analysis type.';

  @override
  String get rightLeg => '[Right Leg]';

  @override
  String get leftLeg => '[Left Leg]';

  @override
  String get slrNoData =>
      'No Leg Raise Flexibility Test measurement data available.';

  @override
  String get slrAbnormalUnder35 =>
      'Leg Raise Flexibility Test Attention Needed (< 35°)';

  @override
  String get slrPositive35to70 =>
      'Leg Raise Flexibility Test Restricted (35°~70°)';

  @override
  String get slrNegativeOver70 => 'Leg Raise Flexibility Test Flexible (> 70°)';

  @override
  String get cfsName => 'Forward Head Pattern';

  @override
  String get cesName => 'Flat Neck Pattern';

  @override
  String get crsName => 'Cervical Rotation Pattern';

  @override
  String get wesaVarusName => 'Elbow Inward';

  @override
  String get wesaValgusName => 'Elbow Outward';

  @override
  String get tfsName => 'Thoracic Flexion Pattern';

  @override
  String get tesName => 'Thoracic Extension Pattern';

  @override
  String get lesName => 'Lumbar Extension Pattern';

  @override
  String get lfsName => 'Lumbar Flexion Pattern';

  @override
  String get lrsName => 'Lumbar Rotation Pattern';

  @override
  String get patName => 'Pelvic Anterior Tilt';

  @override
  String get pptName => 'Pelvic Posterior Tilt';

  @override
  String get kvarName => 'O-Legs';

  @override
  String get kvalName => 'X-Legs';

  @override
  String get haddsName => 'Hip Adduction Pattern';

  @override
  String get habdsName => 'Hip Abduction Pattern';

  @override
  String get psName => 'Pronation Pattern';

  @override
  String get ssName => 'Supination Pattern ';

  @override
  String get idsName => 'Insufficient Dorsiflexion Pattern';

  @override
  String get intoeingName => 'In-toeing';

  @override
  String get outtoeingName => 'Out-toeing';

  @override
  String get squatFeetTurnOut => 'Feet Turn Out';

  @override
  String get squatFeetFlatten => 'Feet Flatten';

  @override
  String get squatKneesInward => 'Knees Move Inward';

  @override
  String get squatKneesOutward => 'Knees Move Outward';

  @override
  String get squatExcessiveLean => 'Excessive Forward Lean';

  @override
  String get squatLowBackArches => 'Low Back Arches';

  @override
  String get squatLowBackRounds => 'Low Back Rounds';

  @override
  String get squatArmsFallForward => 'Arms Fall Forward';

  @override
  String get squatHeelsRise => 'Heels Rise Off Floor';

  @override
  String get squatAsymmetricShift => 'Asymmetric Weight Shift';

  @override
  String get descCFS =>
      'Observed Pattern: Forward Head Posture \n\n[Recommended Routine]\n1. Chin Tuck\n2. Thoracic Extension\n3. Wall Stand\n4. Trapezius Release Stretch';

  @override
  String get descCES =>
      'Observed Pattern: Flat Neck / Neck Hyperextension \n\n[Recommended Routine]\n1. Deep Neck Flexor Strengthening\n2. Suboccipital Release Massage\n3. Cat-Cow Stretch\n4. Shoulder Shrugs';

  @override
  String get descCRS =>
      'Observed Pattern: Cervical Rotation Imbalance \n\n[Recommended Routine]\n1. Neck Rotation Stretch\n2. Levator Scapulae Stretch\n3. Thoracic Rotation (Open Book)\n4. Neck Isometric Hold';

  @override
  String get descTFS =>
      'Observed Pattern: Hunchback \n\n[Recommended Routine]\n1. Foam Roller Thoracic Extension\n2. Cobra Pose\n3. Band Pull-apart\n4. Wall Angels';

  @override
  String get descTES =>
      'Observed Pattern: Flat Back (Thoracic) \n\n[Recommended Routine]\n1. Cat Pose (Rounding Back)\n2. Thoracic Rotation\n3. Serratus Anterior Strengthening (Push-up Plus)\n4. Rib Cage Expansion Breathing';

  @override
  String get descLES =>
      'Observed Pattern: Lumbar Hyperextension \n\n[Recommended Routine]\n1. Abdominal Strengthening (Dead Bug)\n2. Hip Flexor Stretch (Lunge Stretch)\n3. Hamstring Strengthening (Bridge)\n4. Plank';

  @override
  String get descLFS =>
      'Observed Pattern: Flat Back (Lumbar) \n\n[Recommended Routine]\n1. McKenzie Extension (Cobra)\n2. Hamstring Stretch\n3. Hip Flexor Strengthening\n4. Superman Pose (Back Extension)';

  @override
  String get descLRS =>
      'Observed Pattern: Lumbar Rotation Imbalance \n\n[Recommended Routine]\n1. Trunk Rotation Stretch\n2. Side Plank\n3. Gym Ball Rotation\n4. Bird Dog';

  @override
  String get descPAT =>
      'Observed Pattern: Anterior Pelvic Tilt \n\n[Recommended Routine]\n1. Posterior Pelvic Tilt Drills\n2. Core Strengthening\n3. Glute Strengthening (Hip Thrust)\n4. Quadriceps Stretch';

  @override
  String get descPPT =>
      'Observed Pattern: Posterior Pelvic Tilt \n\n[Recommended Routine]\n1. Anterior Pelvic Tilt Drills\n2. Hamstring Stretch\n3. Back Muscle Strengthening (Lat Pull-down)\n4. Hip Flexor Exercises';

  @override
  String get descKVAL =>
      'Observed Pattern: Knock Knees \n\n[Recommended Routine]\n1. Gluteus Medius Strengthening (Clamshell)\n2. Banded Squats\n3. Single Leg Balance\n4. Arch Support Exercises';

  @override
  String get descKVAR =>
      'Observed Pattern: Bow Legs \n\n[Recommended Routine]\n1. Adductor Strengthening (Ball Squeeze)\n2. Hamstring Stretch\n3. Ankle Mobility Exercises\n4. Lunge (Maintaining Alignment)';

  @override
  String get descHADDS =>
      'Observed Pattern: Hip Adduction \n\n[Recommended Routine]\n1. Glute Strengthening (Side Leg Raise)\n2. Foam Roller IT Band Massage\n3. Monster Walk (Band Walk)\n4. Piriformis Stretch';

  @override
  String get descHABDS =>
      'Observed Pattern: Hip Abduction \n\n[Recommended Routine]\n1. Adductor Strengthening (Copenhagen Plank)\n2. Leg Adduction Exercises\n3. Pelvic Leveling Drills\n4. Core Balance Exercises';

  @override
  String get descPS =>
      'Observed Pattern: Low Arch  \n\n[Recommended Routine]\n1. Short Foot Exercise\n2. Calf Raise\n3. Towel Curl with Toes\n4. Posterior Tibialis Band Exercise';

  @override
  String get descSS =>
      'Observed Pattern: High Arch \n\n[Recommended Routine]\n1. Plantar Massage (Ball Roll)\n2. Calf Stretch\n3. Peroneal Strengthening\n4. Balance on Cushion';

  @override
  String get descIDS =>
      'Observed Pattern: Limited Ankle Flexibility \n\n[Recommended Routine]\n1. Wall Calf Stretch\n2. Ankle Dorsiflexion with Band\n3. Deep Squat Drills\n4. Ankle Rotations';

  @override
  String get descWesaIncrease =>
      'Observed Pattern: Elbow Flaring Out \n\n[Recommended Routine]\n1. Wrist Flexor Strengthening\n2. Forearm Stretch\n3. Grip Strength Exercises\n4. Triceps Strengthening';

  @override
  String get descWesaDecrease =>
      'Observed Pattern: Elbow Inward Collapse \n\n[Recommended Routine]\n1. Triceps Stretch\n2. Shoulder External Rotation\n3. Scapular Stabilization\n4. Arm Extension Mobility';

  @override
  String get descNoDetail =>
      'No additional exercise recommendations available. Basic stretching is recommended.';

  @override
  String get wesaIncreaseName => 'Excessive Carrying Angle';

  @override
  String get wesaDecreaseName => 'Decreased Carrying Angle';

  @override
  String get golfExcessiveForwardBend => 'Excessive Forward Bend';

  @override
  String get golfExcessiveForwardBendDesc =>
      'Leaning too far forward shifts the center of gravity and hinders rotation.';

  @override
  String get golfInsufficientForwardBend => 'Standing Too Upright';

  @override
  String get golfInsufficientForwardBendDesc =>
      'Flattened swing arc may cause topped or thin shots.';

  @override
  String get golfAddressForwardBendUnit => '(Bend)';

  @override
  String get golfExcessiveKneeFlex => 'Excessive Knee Flex';

  @override
  String get golfExcessiveKneeFlexDesc =>
      'Excessive vertical movement during the swing makes accurate impact difficult.';

  @override
  String get golfInsufficientKneeFlex => 'Stiff Legs';

  @override
  String get golfInsufficientKneeFlexDesc =>
      'Rigid lower body hinders smooth torso rotation.';

  @override
  String get golfAddressKneeFlexUnit => '(Flex)';

  @override
  String get golfInsufficientShoulderTurn => 'Insufficient Shoulder Turn';

  @override
  String get golfInsufficientShoulderTurnDesc =>
      'Lack of body coil causes loss of distance.';

  @override
  String golfTargetDegreeOver(String degree) {
    return 'Approx $degree° or more';
  }

  @override
  String get golfInsufficientXFactor => 'Insufficient X-Factor';

  @override
  String get golfInsufficientXFactorDesc =>
      'Shoulders and hips turn together, failing to generate power.';

  @override
  String get golfSway => 'Sway';

  @override
  String get golfSwayDesc =>
      'Excessive lateral hip movement during backswing. This breaks the rotation axis.';

  @override
  String get golfShiftUnit => '% Shift';

  @override
  String get golfShiftWithinUnit => '% Within';

  @override
  String get golfInsufficientPelvicRotation => 'Insufficient Hip Rotation';

  @override
  String get golfInsufficientPelvicRotationDesc =>
      'Lack of space for the club to pass leads to an arms-only swing.';

  @override
  String get golfSlide => 'Slide';

  @override
  String get golfSlideDesc =>
      'Excessive lateral hip slide towards the target at impact. Pushing action dominates over rotation.';

  @override
  String get hipRotationAxis => 'Hip Rotation (Axis)';

  @override
  String get shoulderRotationAxis => 'Shoulder Rotation (Axis)';

  @override
  String get viewRecommendedExercise => 'View Recommended Exercises';

  @override
  String get golfAnalysis => 'Golf Analysis';

  @override
  String get swingGraphsTitle => 'Swing Graphs';

  @override
  String get summaryDiagnosis => 'Summary & Analysis';

  @override
  String get phase => 'Phase';

  @override
  String get golfAnalysisReport => 'Golf Analysis Report';

  @override
  String get diagnosis => 'Analysis';

  @override
  String get normalRange => 'Normal Range';

  @override
  String get description => 'Description';

  @override
  String get movementAnalysisReport => 'Movement Analysis Report';

  @override
  String get angleRangeSummary => 'Angle Range Summary';

  @override
  String get minAngle => 'Min Angle';

  @override
  String get maxAngle => 'Max Angle';

  @override
  String get averageCycleGraphs => 'Average Cycle Graphs';

  @override
  String get average => 'Average';

  @override
  String get rangeOfMotion => 'Range of Motion';

  @override
  String get noKeyFramesFound => 'No key frames to display.';

  @override
  String get noMovementCyclesFound =>
      'No repetition data available to generate graphs.';

  @override
  String get desc_default =>
      'Detailed description for this exercise is not available yet.';

  @override
  String get desc_tfl_st =>
      'Lie comfortably on your back. Place your feet shoulder-width apart with your knees bent. Place the foot of the stretching leg on the opposite knee. Twist your torso to the side, towards the raised foot. Press your knee downward in the direction of the purple arrow. Hold for 15 seconds while feeling the stretch in the front and outer thigh.';

  @override
  String get desc_tflroll_rel =>
      'Lie on your side with the foam roller positioned under your outer hip (TFL). Support your upper body with your bottom elbow and place your top foot on the floor in front of you for balance. Slowly roll up and down, applying pressure to release tension in the muscle.';

  @override
  String get desc_cheststretchlunge_ex =>
      'Stand sideways next to a wall. Bend the elbow of the arm closest to the wall to 90 degrees and place it against the wall. Step the leg on the same side forward into a lunge position. Bend your front knee and gently push your torso forward. Hold for 15 seconds while feeling the stretch in the front of your chest.';

  @override
  String get desc_cheststretchwall_ex =>
      'Stand facing a corner. Raise your arms to shoulder height with elbows bent at 90 degrees and place your forearms against the walls. Step one foot forward and gently lean your torso towards the corner. Hold for 15 seconds, feeling the stretch across your chest.';

  @override
  String get desc_cheststretcharmlunge_ex =>
      'Start in a standing position. Step forward into a lunge. Bend your elbow 90 degrees and place your arm against the wall. Push your chest toward the wall while opening your shoulder in the direction of the red arrows. Hold for 15 seconds, feeling the stretch in your chest muscles.';

  @override
  String get desc_scapularmoquadbackward_ex =>
      'Get on your hands and knees with your hands shoulder-width apart and elbows straight. Be careful not to bend your elbows, and push the floor firmly with your palms to spread your shoulder blades wide apart. Focus on the movement of your shoulder blades and repeat.';

  @override
  String get desc_levaterscapular_st =>
      'Sit upright on a chair and hold the edge of the seat with one hand to anchor your shoulder down. Tilt your head to the opposite side and gently rotate your chin down toward your armpit. Hold this position as you feel a stretch along the side and back of your neck.';

  @override
  String get desc_scapularstability90t_ex =>
      'Stand upright and raise your arms to the sides to a 90-degree angle, forming a \'T\' shape. Roll your shoulders backward, keeping them down and not shrugged. Squeeze your shoulder blades toward your spine to engage your back muscles. Keep your chest open and focus on the movement of your shoulder blades while holding the position.';

  @override
  String get desc_scapularstability90w_ex =>
      'Stand upright and bend your elbows to form a \'W\' shape with your arms. Roll your shoulders backward, keeping them down and not shrugged. Squeeze your shoulder blades toward your spine to engage your back muscles. Focus on the muscles in your lower back while keeping your chest open and holding the position.';

  @override
  String get desc_scapularstabilityutinhibition_ex =>
      'Stand upright. Lightly shrug your shoulders toward your ears, then exhale as you deeply lower your shoulders toward the floor. Relax the tension in your upper trapezius and squeeze your back muscles, feeling as if you are drawing your shoulder blades toward your spine.';

  @override
  String get desc_scapularstabilityutactivation_ex =>
      'Stand upright with the backs of your hands facing forward. Shrug your shoulders up toward your ears as high as possible. Pause briefly to feel the contraction in your upper trapezius, then slowly relax and return to the starting position.';

  @override
  String get desc_proneii_ex =>
      'Lie face down and extend your arms overhead to form an \'11\' shape. Rest your forehead gently on the floor. Exhale and lift both arms off the ground. Keep your shoulders from shrugging by pulling your shoulder blades down toward your hips, and feel the engagement in your lower back.';

  @override
  String get desc_pronet_ex =>
      'Lie face down and extend your arms to the sides to form a \'T\' shape. Exhale and lift both arms off the floor. Squeeze the muscles in the middle of your back as if gathering your shoulder blades toward your spine, making sure not to shrug your shoulders.';

  @override
  String get desc_pronew_ex =>
      'Lie face down and bend your elbows to form a \'W\' shape with your arms. Exhale and lift both arms off the floor. Pull your shoulder blades down toward your lower spine to engage your back muscles, ensuring your shoulders do not shrug.';

  @override
  String get desc_proney_ex =>
      'Lie face down and extend your arms diagonally overhead to form a \'Y\' shape. Exhale and lift both arms off the floor. Pull your shoulder blades down toward your lower spine to prevent shrugging, and feel the engagement in your lower back.';

  @override
  String get desc_foamhipflexkneeflex_ex =>
      'Lie on your back with a foam roller under your hips. Inhale with both knees bent. As you exhale, gently lower one foot to the floor while pulling the opposite knee toward your chest. Maintain your breathing, feeling the engagement in your abs and the activation of your hip flexors.';

  @override
  String get desc_foam_hipflexkneeext_ex =>
      'Lie on your back with a foam roller under your hips. Inhale with both feet extended toward the ceiling, and exhale as you lower and lift your legs. Bend one knee and hug it to your chest, while extending the other leg straight down toward the floor. Breathe while feeling the contraction of your abs and the relaxation of your hip flexors.';

  @override
  String get desc_hipflexor_st =>
      'Start in a half-kneeling lunge position. Ensure your knee does not collapse inward. With your upper body upright, bend your front knee to push your pelvis forward. Engage your core and gently lean your upper body backward. Feel the stretch in the front hip of the back leg, maintaining abdominal tension to prevent excessive arching of the lower back.';

  @override
  String get desc_foam_hipflexstre_ex =>
      'Lie on your back with the foam roller placed under your sacrum. Hug one knee to your chest with both hands. Extend the other leg straight and let it relax down toward the floor. Focus on the stretch in the front of the hip (iliopsoas) of the extended leg and breathe naturally.';

  @override
  String get desc_foam_hiprfstre_ex =>
      'Start in a lunge position with one knee on the floor. Place a cushion or pad under your knee for protection. With your upper body upright, gently push your pelvis forward. Grasp the foot of your back leg and pull it toward your buttocks. Maintain your breathing while feeling a deep stretch in the front of your thigh and hip area.';

  @override
  String get desc_hipadductorbridgeball_ex =>
      'Lie on your back with your knees bent and place a ball between them. Squeeze the ball firmly with your inner thighs while lifting your hips. Engage your abs to align your body in a straight line, focusing on your inner thighs and glute muscles.';

  @override
  String get desc_hipadductorsideplanklv1_ex =>
      'Lie on your side with your top ankle resting on a bench or box, supporting your upper body with your forearm. Lift your hips using the inner thigh strength of your top leg to form a straight line from head to toe. Keep your bottom leg on the floor while maintaining tension in the adductors.';

  @override
  String get desc_hipadductorsideplanklv2_ex =>
      'Lie on your side with your top ankle on a bench, supporting your upper body with your elbow. Lift your hips using the strength of your top leg, while lifting your bottom leg off the floor with the knee bent and pulling it toward the top leg. Maintain a straight body line and feel the strong engagement in your inner thigh adductors.';

  @override
  String get desc_hipadductorsidelegraise_ex =>
      'Lie on your side. Bend your top knee and place your foot on the floor for support. Keep your bottom leg straight with your toes pulled toward you, then lift it toward the ceiling using your inner thigh muscles. Keep your pelvis stable and repeat the movement.';

  @override
  String get desc_foam_hipcircle_ex =>
      'Lie on your back with a foam roller positioned under your sacrum and extend both legs toward the ceiling. With your toes pointed, draw large circles with both legs by opening them wide and bringing them back together. Focus on the smooth rotation of your hip joints while keeping your core engaged to prevent your lower back from arching.';

  @override
  String get desc_foam_hiprela =>
      'Lie on your back with a foam roller placed under your hips. With your knees bent, slowly sway your legs from side to side. Breathe deeply and feel the relaxation in your hip joints and surrounding muscles.';

  @override
  String get desc_pelvicanteriortilt_ex =>
      'Lie on your back with your knees bent and feet flat on the floor. Inhale and gently arch your lower back, lifting it off the floor. Keep your tailbone anchored to the ground and focus on tilting your pelvis forward.';

  @override
  String get desc_foam_hiponecircle_ex =>
      'Lie on your back with a foam roller under your hips, facing the ceiling. Extend both legs straight on the floor, then lift one leg toward the ceiling and draw a circle in the air with your toes. Engage your core to stabilize your torso and prevent your pelvis from swaying, focusing on the smooth movement of your hip joint.';

  @override
  String get desc_pelvicposteiortilt_ex =>
      'Lie comfortably on your back with your knees bent and feet on the floor. Exhale and engage your lower abs, pulling your navel toward the floor to press your lower back flat against the ground. Tilt your pelvis backward, feeling as if you are gently curling your tailbone upward.';

  @override
  String get desc_adductfrogleg_st =>
      'Start on your hands and knees and spread your knees as wide as possible. Align your ankles with your knees or bring your toes together. With your palms on the floor and upper body lowered, gently push your hips back toward your heels. Maintain your breathing as you feel the deep stretch in your inner thighs.';

  @override
  String get desc_adductbackward_st =>
      'Start on your hands and knees with your knees wider than shoulder-width. Extend the leg you want to stretch out to the side. Push against the floor with your palms to gently sit your hips back toward your heels. Breathe comfortably while feeling a deep stretch in your inner thigh.';

  @override
  String get desc_foam_hipadduct_ex =>
      'Lie on your back looking at the ceiling with a foam roller placed under your hips. Relax your legs and spread your knees wide to the sides to start. Exhale and slowly bring your knees together using your inner thigh muscles (adductors). Be careful not to let your pelvis sway, and repeat the movement.';

  @override
  String get desc_latstretchquadruped_ex =>
      'Start on your hands and knees. Slowly lower your hips toward your heels while extending your arms forward. Gently press your chest and armpits toward the floor, breathing deeply as you feel a refreshing stretch along the sides of your back (latissimus dorsi).';

  @override
  String get desc_scapularretraction_ex =>
      'Stand upright with your arms bent at chest height. Pull your elbows back to squeeze your shoulder blades firmly toward your spine. Open your chest and focus on the contraction of your back muscles, ensuring your shoulders do not shrug upwards.';

  @override
  String get desc_quadrupedchin_ex =>
      'Start in a quadruped position with your gaze facing the floor. Gently tuck your chin in towards your neck as if making a \'double chin\' to align your cervical spine. Ensure your head does not drop or lift, and feel the lengthening of the back of your neck.';

  @override
  String get desc_quadbackward_ex =>
      'Start in a quadruped position. Gently push the floor away with your palms and slowly move your hips back toward your heels while relaxing your glutes. Maintain a neutral spine, ensuring your lower back does not round or arch. Focus on the movement of your hip joints and repeat.';

  @override
  String get desc_quadrupedheadrot_ex =>
      'Start in a quadruped position with your hands under your shoulders and knees under your hips. Straighten your spine and look down at the floor. Keep your torso stable and be careful not to lift or drop your head. Slowly rotate your head around the axis of your spine to look over your shoulder. Focus on the movement of your neck as you return to the center.';

  @override
  String get desc_catcamel_ex =>
      'Start in a quadruped position. Push the floor away with your palms and round your back, lifting your spine toward the ceiling. Look at your navel and feel your shoulder blades spreading apart. Conversely, lower your navel toward the floor and look forward.';

  @override
  String get desc_quadforward_ex =>
      'Start in a quadruped position. Support your weight with your palms and slowly shift your body forward. Engage your core to maintain a neutral spine and prevent swaying. Move forward until your shoulders represent past your wrists, then return to the starting position.';

  @override
  String get desc_supineelechinrot_ex =>
      'Lie on your back with your arms comfortably overhead. Gently tuck your chin toward your neck to create a \'double chin\' and align your cervical spine. While maintaining the tuck, slowly rotate your head from side to side. Breathe while focusing on the lengthening sensation in the back of your neck.';

  @override
  String get desc_supinechinele_ex =>
      'Lie on your back with your hands resting comfortably on your stomach. Gaze toward the ceiling and gently tuck your chin toward your neck, as if creating a \'double chin,\' to align your cervical spine. Ensure your head does not lift off the floor, and focus on the sensation of the back of your neck lengthening toward the ground.';

  @override
  String get desc_supine_headrot_ex =>
      'Lie comfortably on your back. Gently tuck your chin toward your neck to lengthen and align the back of your neck. While maintaining the chin tuck, slowly rotate your head from side to side. Ensure your chin does not lift, and focus on the movement of the deep neck muscles.';

  @override
  String get desc_supinechin_ex =>
      'Lie comfortably on your back. Gaze toward the ceiling and gently tuck your chin toward your neck to align your cervical spine, as if making a \'double chin.\' Ensure the back of your head does not lift off the floor, and feel the lengthening sensation in the back of your neck.';

  @override
  String get desc_supine_headelechin_ex =>
      'Lie on your back and lift your head about 1-2cm off the floor. Look at your knees and tuck your chin toward your collarbone to contract the deep neck muscles. Reach your fingertips toward your feet to prevent your shoulders from shrugging and hold the position.';

  @override
  String get desc_rhomboidstretchquadruped_ex =>
      'Start in a quadruped position. With your palm facing the ceiling, reach the arm you want to stretch deep under the opposite armpit. Feel the stretch in your upper back and maintain your breathing.';

  @override
  String get desc_gluteusmaxfroglift_ex =>
      'Lie on your back with the soles of your feet touching and knees open to the sides in a frog position. Press the outer edges of your feet into the floor to lift your hips toward the ceiling. Engage your core to prevent arching your lower back and focus on squeezing your buttocks firmly.';

  @override
  String get desc_gluteusmaxdfkneflexleglift_ex =>
      'Lie on your stomach with your forehead resting on your hands. Bend one knee to 90 degrees and flex your foot, pulling your toes toward your shin. Lift your thigh off the floor by pushing your foot toward the ceiling, focusing on squeezing your buttocks. Keep your core engaged to prevent arching your lower back.';

  @override
  String get desc_gluteusmaxdfkneextleglift_ex =>
      'Lie on your stomach with your forehead resting on your hands. Keep your knee straight and pull your toes toward your shins. Lift your leg toward the ceiling using the strength of your glute muscles. Engage your core to stabilize your pelvis and prevent your lower back from arching excessively.';

  @override
  String get desc_gluteusmaxpfkneflexleglift_ex =>
      'Lie on your stomach with your forehead resting on your hands. Bend one knee to 90 degrees and keep your toes pointed toward the ceiling. Lift your thigh off the floor using the strength of your glute muscles. Engage your core to prevent your lower back from arching and focus on the contraction of your buttocks.';

  @override
  String get desc_gluteusmaxopfkneextleglift_ex =>
      'Lie on your stomach with your forehead resting on your hands. Keep your knee straight and point your toes toward the ceiling. Lift your leg toward the ceiling using the strength of your glute muscles. Engage your core to stabilize your pelvis and prevent your lower back from arching excessively.';

  @override
  String get desc_gluteusmaxstandleglift_ex =>
      'Stand upright facing a wall and place your hands on it for balance. With one knee bent at 90 degrees, lift your leg backward using the strength of your glute muscles. Engage your core to prevent your lower back from arching excessively, ensure your upper body remains stable, and repeat the movement.';

  @override
  String get desc_sitkneeupdown_ex =>
      'Sit upright on a chair and straighten one leg. Keep your front and inner thigh muscles engaged while performing short up-and-down pulses with your leg. Ensure your knee remains straight throughout the movement and focus on the stimulation in your thigh muscles.';

  @override
  String get desc_sitkneeextband_ex =>
      'Sit upright on a chair with a resistance band looped around your ankle and anchored to the chair leg behind you. Slowly extend your knee using your front thigh muscles until your leg is straight. Engage your core to stabilize your upper body and prevent your lower back from arching, focusing on fully contracting your inner thigh muscles.';

  @override
  String get desc_bridgekneeext_ex =>
      'Lie on your back with one knee bent and the other leg straight on the floor. Pull your toes toward you, then use your front thigh muscles to lift your leg toward the ceiling and slowly lower it back down. Focus on keeping your knee fully extended to prevent it from bending.';

  @override
  String get desc_bridgekneeext_exhold =>
      'Lie on your back with one knee bent. Straighten the other leg and slightly lift your hips off the floor. Engage your front thigh muscles to keep the knee fully extended and hold the position, ensuring your leg does not touch the floor. Keep your core engaged to prevent your lower back from arching.';

  @override
  String get desc_bridgekneeextcircle_ex =>
      'Lie on your back with one knee bent. Straighten the other leg and lift your hips off the floor. Engage your front thigh muscles to keep the knee locked, and draw small circles in the air with your toes. Engage your core to keep your body stable and prevent your pelvis from swaying.';

  @override
  String get desc_towelkneeext_exhold =>
      'Sit on the floor with your legs extended and place a rolled-up towel under the knee you want to exercise. Engage your front thigh muscles to gently press the back of your knee down into the towel. Feel your knee fully straighten and hold the contraction.';

  @override
  String get desc_foamkneeext_exhold =>
      'Sit on the floor and place a foam roller under the knee you wish to exercise. Bend the other knee and place your hands behind your hips for support. Pull your toes toward your shins and engage your front thigh muscles to straighten your knee, lifting your heel off the floor. Maintain the fully straightened position.';

  @override
  String get desc_deadliftwallsingleleg_ex =>
      'Stand sideways to a wall and place your hand on it for balance. Keep a slight bend in your standing knee. Hinge at your hips to lean your torso forward while simultaneously extending your other leg straight back. Maintain a straight line from your head to your heel, focusing on the tension in your hamstrings and glutes.';

  @override
  String get desc_deadliftsingleleg_ex =>
      'Stand upright and shift your weight onto one leg to find your balance. With a slight bend in your standing knee, hinge at your hips to lower your torso while extending the other leg straight back. Maintain a straight line from head to heel, feeling the tension in your hamstrings and glutes, then return to the starting position.';

  @override
  String get desc_deadliftsinglelegfixed_ex =>
      'Stand upright and rest one foot behind you on a chair or bench for balance. Shift your weight onto your front leg. Keep your spine straight and hinge at the hips to lower your upper body. Feel the tension in the hamstrings and glutes of the supporting leg, then return to the starting position.';

  @override
  String get desc_deadbug_ex =>
      'Lie on your back with arms extended toward the ceiling and legs raised with knees bent at 90 degrees. Engage your core firmly to keep your lower back pressed against the floor. Exhale as you slowly extend your opposite arm and leg toward the ground, then return to the starting position, ensuring your back stays flat.';

  @override
  String get desc_balldeadbug_ex =>
      'Lie on your back on the floor and hold an exercise ball between your hands and knees. Engage your core to keep your lower back flat, then extend your opposite arm and leg toward the floor. Maintain firm pressure on the ball with the remaining hand and knee to stabilize it, then slowly return to the starting position.';

  @override
  String get desc_deadbugcore_ex =>
      'Lie on the mat with your knees bent and feet flat on the floor. Inhale deeply and hold for 15 seconds. 2. Exhale fully, tilting your pelvis backward and pulling your navel toward your spine. 3. Tighten your sphincter and brace your sides while maintaining abdominal tension. Extend your legs toward the ceiling and reach your arms forward. 4. Keep your chin tucked and continue breathing into your ribcage. Finally, focus on maintaining this \'core lock\' position for 20 seconds without moving your limbs.';

  @override
  String get desc_ecalfraiseev_ex =>
      'Stand upright with your feet shoulder-width apart. When lifting your heels, be careful not to let your ankles roll inward. Focus on the outer calf muscles by lifting through the outer edges of your feet (toward the little toes).';

  @override
  String get desc_incalfraise_ex =>
      'Stand upright with your feet shoulder-width apart. As you lift your heels, shift your weight toward the outer edges of your feet (little toes), creating a sensation that the soles are facing each other. Focus on the inner calf muscles while ensuring your ankles remain stable and do not roll excessively.';

  @override
  String get desc_calrasie_ex =>
      'Stand upright with your feet hip-width apart. Push through your toes to lift your heels high off the floor. Distribute your weight evenly across your toes to keep your ankles stable. Focus on the contraction in your calf muscles, then slowly return to the starting position.';

  @override
  String get desc_kneeflecalfraise_ex =>
      'Stand upright and bend your knees slightly into a partial squat. Maintaining this bent-knee position, lift your heels as high as possible and slowly lower them. This variation targets the soleus, the deep muscle of the calf.';

  @override
  String get desc_heelraiseball_ex =>
      'Stand upright and place a small ball (like a tennis ball) between your heels. Squeeze the ball firmly to keep it in place as you slowly lift your heels off the floor. Ensure your ankles do not roll outward and focus on engaging the inner calf muscles.';

  @override
  String get desc_obliquelunge_ex =>
      'Stand tall and step one foot back diagonally, bending your knees (like a curtsy). Engage your core to keep your pelvis facing forward without twisting, then slowly lower yourself and rise back up.';

  @override
  String get desc_reverselunge_ex =>
      'Stand upright with your feet together. Take a long step back with one foot and lower yourself until both knees are at a 90-degree angle. Ensure your knees do not cave inward. Keep your torso upright without leaning forward, and push off firmly with your front heel to return to the starting position.';

  @override
  String get desc_minilunge_ex =>
      'Stand upright with your hands clasped in front of your chest. With your feet in a split stance (or taking a small step), slightly bend your knees to lower your hips (about 30-45 degrees). Perform the movement within a short range of motion instead of a deep lunge to engage your thigh muscles while minimizing stress on your knees.';

  @override
  String get desc_sidelunge_ex =>
      'Stand upright and step one foot wide to the side. Hinge at the hips of the stepping leg to sit back, while bending the opposite knee. Feel the stretch in the inner thigh of the stepping leg and the strength in your glutes, then push off the ground to return to the starting position.';

  @override
  String get desc_forwardlunge_ex =>
      'Stand upright and step forward, lowering your hips until both knees form a 90-degree angle. Ensure your front knee does not collapse inward. Keep your torso upright and push firmly off your front heel to return to the starting position. Keep your knee behind your toes and focus on engaging your thighs and glutes.';

  @override
  String get desc_lungetwistbackward_ex =>
      'Stand upright and step one foot back into a lunge position. Lower your hips without letting your knee collapse inward, while twisting your torso toward your front leg. Engage your core for balance, follow the rotation with your gaze, and feel the engagement in your obliques and spine.';

  @override
  String get desc_lungetwistforward_ex =>
      'Stand upright and step forward into a lunge position. As you lower your hips, twist your torso toward your front leg, making sure your knee does not collapse inward. Engage your core to maintain balance, follow the rotation with your gaze, and feel the engagement in your obliques.';

  @override
  String get desc_neckstretcharmopen_ex =>
      'Sit or stand upright. Extend one arm to the side with your palm facing down. Gently tilt your head toward the opposite shoulder to stretch the side of your neck. Keep your shoulder down and reach out through your fingertips to feel the stretch.';

  @override
  String get desc_necktractionocciput_ex =>
      'Sit upright and interlace your fingers behind your head, cupping the base of your skull. Gently pull your head upward to lengthen the back of your neck while slightly tucking your chin. Keep your shoulders relaxed and down, focusing on stretching the cervical spine.';

  @override
  String get desc_neckisometriclateral_ex =>
      'Sit upright and place one palm against the side of your head. Push your head into your hand while resisting the pressure, ensuring your head remains still and upright. Make sure your head doesn\'t tilt and your shoulders stay down, focusing on the tension in the side of your neck.';

  @override
  String get desc_neckisometricextension_ex =>
      'Sit upright and interlace your fingers behind your head. Push the back of your head into your hands while resisting with your arms, ensuring your head remains stationary. Keep your chin tucked and focus on the tension in the muscles at the back of your neck.';

  @override
  String get desc_neckisometricrotation_ex =>
      'Sit upright and place your hand against your temple. Apply pressure as if trying to rotate your head towards your hand, but resist with your hand so your head remains still. Keep your torso steady and feel the tension in your neck muscles.';

  @override
  String get desc_necktractionchin_ex =>
      'Sit upright, make fists, and place them under your chin. Gently push your chin upward with your fists to stretch the front of your neck. Focus on elongating your neck upward rather than tilting your head back excessively, and ensure your shoulders remain relaxed.';

  @override
  String get desc_neckextensionrange_ex =>
      'Sit upright with your spine straight. Place both hands on your chest to keep them steady. Slowly tilt your head back, directing your gaze toward the ceiling. Keep your mouth gently closed and feel the stretch in the front of your neck. Move only within a pain-free range, then slowly return to the starting position.';

  @override
  String get desc_neckrotationrange_ex =>
      'Sit upright with your spine straight. Place both hands on your chest to stabilize your torso. Slowly turn your head to one side, bringing your chin towards your shoulder. Ensure your body does not rotate with you, and let your gaze naturally follow the movement. Move only within a pain-free range, then return to the center and repeat on the other side.';

  @override
  String get desc_monsterwalkside_ex =>
      'Stand in a squat position with your knees slightly bent. Step one foot wide to the side. Relax the trailing foot as it follows, but maintain enough distance to keep tension on the band. Ensure your knees do not collapse inward and feel the engagement in your outer glutes.';

  @override
  String get desc_monsterwalkforward_ex =>
      'Stand in a partial squat position with knees slightly bent. Step one foot forward and out diagonally. Maintain constant tension on the band by keeping your feet apart as you move. Ensure your knees do not collapse inward and focus on engaging your glutes and thighs.';

  @override
  String get desc_monsterwalkstationaryforward_ex =>
      'Stand in a squat position with your knees slightly bent. Maintaining your stance, step one foot forward and then return it to the starting position. Keep constant tension on the band throughout the movement. Ensure the knee of your standing leg does not collapse inward and focus on engaging your glutes and thighs.';

  @override
  String get desc_ankleeversionseatedband_ex =>
      'Sit with your legs extended and wrap the band around your foot. Hold the band with your opposite hand to create resistance from the inside. Keeping your heel on the floor, push your toes outward against the band. Make sure your leg and knee remain stationary to isolate the movement to your ankle.';

  @override
  String get desc_ankleinversionseatedband_ex =>
      'Sit with your legs extended and wrap the band around your foot. Pull the band outward to create resistance. Keeping your heel on the floor, turn the sole of your foot inward against the band. Keep your leg stationary to isolate the movement to your ankle.';

  @override
  String get desc_anklemobilitywriting_ex =>
      'Sit with your legs extended and elevate your ankle on a foam roller or pillow so your foot is off the floor. Imagine your big toe is a pen and write letters (alphabet or numbers) in the air. Keep your leg stationary to isolate the movement to your ankle, making the motions as large and smooth as possible.';

  @override
  String get desc_anklemobilitybandlunge_ex =>
      'Place one foot on a step or bench with a resistance band looped around your ankle (below the ankle bone). Keep your heel firmly planted and shift your weight forward to drive your knee past your toes. Move within a pain-free range to improve ankle flexibility, ensuring your heel does not lift.';

  @override
  String get desc_anklemobilityplantarflexionband_ex =>
      'Sit with your legs extended and place your ankle on a foam roller. Loop a resistance band around the ball of your foot and hold the ends to create tension. Push your toes downward (point your foot) against the resistance. Engage your calf muscles and slowly return to the starting position.';

  @override
  String get desc_anklemobilitystandingdorsiflexionband_ex =>
      'Anchor a resistance band behind you and loop it around your front ankle (below the ankle bone). In a lunge position, keep your heel flat on the floor and drive your knee forward past your toes. Allow the band to pull your ankle joint backward to improve mobility and range of motion.';

  @override
  String get desc_anklemobilityseateddorsiflexionband_ex =>
      'Sit with your legs extended and rest your ankle on a foam roller. Loop a resistance band around the top of your foot, anchoring it in front of you to create resistance. Keeping your heel stationary, pull your toes firmly toward your shin. Ensure your knee remains straight and feel the engagement in the front of your shin.';

  @override
  String get desc_footmuscle_rel =>
      'Stand upright and place one foot on a massage tool (such as a stick). Apply slight body weight and slowly roll the sole of your foot back and forth. Press down gently on any tight or tender spots, then raise and lower your toes to softly release tension in your foot muscles.';

  @override
  String get desc_seatbandrow_ex =>
      'Stand upright and hold the band with both hands. With your back straight and chest open, pull the band by driving your elbows back. Keep your shoulders down to avoid shrugging, and squeeze your shoulder blades toward your spine to strongly engage your back muscles.';

  @override
  String get desc_bandhight_ex =>
      'Stand upright holding the band with both hands above your head. With elbows slightly bent, pull the band apart to the sides. Keep your shoulders down to avoid shrugging, and focus on squeezing your shoulder blades together to engage your upper back.';

  @override
  String get desc_bandpullquadruped_ex =>
      'Start in a quadruped position with your hands and knees on a bench or long chair. Hold the band with one hand and pull your elbow back, grazing your ribs. Engage your core to prevent your torso from rotating or hips from shifting, and focus on the engagement in your back muscles.';

  @override
  String get desc_bandpulltrunkextension_ex =>
      'Anchor the band and hold it with both hands, preparing in a standing position. Engage your core and use your glutes and lower back to straighten your torso and rise. Keep your spine straight to avoid rounding and feel the engagement in your back muscles.';

  @override
  String get desc_bandpulltrunkrotation_ex =>
      'Anchor the band low and stand sideways, holding the band with your hands. Keep your arms straight and pull the band diagonally upward by rotating your torso. Focus on twisting with your core and obliques rather than using arm strength, and keep your hips and lower body firmly planted.';

  @override
  String get desc_bandpullapart_ex =>
      'Stand upright and hold the band with both hands extended in front of your chest. Pull the band apart to the sides, as well as diagonally up and down. Keep your shoulders down to avoid shrugging, and focus on squeezing your shoulder blades toward your spine to engage your back muscles.';

  @override
  String get desc_bandpullstandingrow1_ex =>
      'Anchor the band to a door frame, bend your knees, and lean your upper body forward. With your waist bent forward and back straight, pull your elbows back as if grazing your ribs. Ensure your back does not round or shoulders roll inward, and feel the stimulation in your back muscles by squeezing your shoulder blades.';

  @override
  String get desc_bandpullstandingrow2_ex =>
      'Anchor the band in front of you and stand upright holding the ends. With your knees slightly bent for stability, pull the band back, keeping your elbows close to your sides. Engage your core to keep your torso steady, and focus on squeezing your shoulder blades together to work your back muscles.';

  @override
  String get desc_bandpullfacepull_ex =>
      'Stand upright and hold the band with both hands. Keeping your elbows at shoulder height, pull the band toward your face (forehead or ears). Keep your shoulders down to avoid shrugging, and squeeze your shoulder blades toward your spine to strongly engage your upper back and rear shoulders.';

  @override
  String get desc_briddog_ex =>
      'Start on your hands and knees in a tabletop position. Engage your core to keep your back flat and prevent arching. Simultaneously extend your opposite arm and leg outward. Focus on maintaining balance and stability without letting your torso tilt, reaching your arm and leg as far as possible.';

  @override
  String get desc_wallarmelev_ex =>
      'Stand with your back and hips against a wall, stepping your feet slightly forward. Bend your elbows to 90 degrees at shoulder height and rotate your arms back so your fingers touch the wall. Engage your core to keep your lower back flat against the wall, then slowly slide your arms overhead and back down.';

  @override
  String get desc_wallarmelevheadrot_ex =>
      'Stand with your back and hips against the wall and gently tuck your chin to align your posture. Slowly raise one arm overhead while rotating your head to follow your hand with your gaze. Engage your core to keep your lower back flat against the wall, and focus on the smooth coordination between your neck and shoulder.';

  @override
  String get desc_wallarmelevchinin_ex =>
      'Stand with your back and hips pressed against the wall, and gently tuck your chin to align your neck. Slowly raise one arm overhead. Engage your core to keep your lower back flat against the wall and ensure your chin remains tucked throughout the movement.';

  @override
  String get desc_wallfacingpushheadrot_ex =>
      'Stand facing a wall with both hands placed at shoulder height. Gently push against the wall with the pinky sides of your hands and raise them above your head to stabilize your shoulder blades flat against your back. Maintaining this pressure, slowly rotate your head from side to side. Ensure your shoulders do not shrug and your torso remains stationary, focusing on the movement of your neck joints.';

  @override
  String get desc_wallsilde_ex =>
      'Stand facing a wall with the pinky sides of your hands resting against it. Maintain gentle pressure pushing into the wall with your pinky sides as you slowly slide your arms upward. Engage your underarms to keep your shoulders down, and keep your core tight to prevent your lower back from arching excessively as you return.';

  @override
  String get desc_bridgewband_ex =>
      'Lie on your back with knees bent and feet flat. Place the band across your hips, pinning the ends to the floor with your hands. Drive through your heels to lift your hips toward the ceiling, ensuring your lower back becomes straight. Squeeze your glutes against the band\'s resistance, being careful not to over-arch your lower back.';

  @override
  String get desc_bridgewball_ex =>
      'Lie on your back with knees bent and feet flat, placing a ball between your knees. Squeeze the ball to engage your inner thighs, then drive through your heels to lift your hips toward the ceiling. Focus on the tension in your glutes and inner thighs, avoiding over-arching your lower back.';

  @override
  String get desc_bridgeoneleglift_ex =>
      'Lie on your back with your knees bent. Prepare by bending one leg and aligning it with the height of the opposite knee. Drive through the heel of your supporting foot to lift your hips. Engage your core to keep your pelvis from tilting to one side, and feel the strong contraction in the glutes of the supporting leg.';

  @override
  String get desc_bridge_ex =>
      'Lie on your back with your knees bent and feet hip-width apart. Drive through your heels to lift your hips toward the ceiling. Engage your core to prevent your lower back from arching excessively, and focus on squeezing your glutes at the top.';

  @override
  String get desc_antscalene_st =>
      'Sit or stand upright and place your hands crossed just below your collarbone, pressing down gently. While keeping your chest anchored, slowly turn your head and look diagonally away to stretch the front of your neck. Push your chin toward the ceiling to deepen the stretch in the anterior scalene muscles.';

  @override
  String get desc_midscalene_st =>
      'Sit or stand upright and place your hands crossed just below your collarbone, pressing down gently. Anchoring your upper body, keep your gaze forward and tilt your head to the side, bringing your ear toward your shoulder. Ensure your shoulder does not lift and feel the stretch along the side of your neck.';

  @override
  String get desc_postscalene_st =>
      'Sit or stand upright and place your hands crossed just below your collarbone, pressing down gently. With your upper body anchored, rotate your head to the same side and look toward your armpit. Feel the deep relaxation in the front of your neck as if pulling the back of your head toward the shoulder opposite your anchored hands.';

  @override
  String get desc_sideplank_ex =>
      'Lie on your side with your forearm on the mat, ensuring your elbow is directly under your shoulder. Engage your core and glutes to lift your hips, forming a straight line from your head to your heels. Hold the position, making sure your hips do not sag or push backward.';

  @override
  String get desc_sideplankkneebenthalf_ex =>
      'Lie on your side with your elbow directly under your shoulder and knees bent at 90 degrees. Engage your core and glutes to lift your hips off the floor, creating a straight line from your head to your knees. Hold this position, ensuring you do not collapse into your shoulder or let your hips sag.';

  @override
  String get desc_sideplankkneeextendedhalf_ex =>
      'Lie on your side with your elbow on the floor, straightening both knees and extending your legs in a straight line. Position your elbow directly under your shoulder. Engage your core and glutes to lift both legs, keeping a straight line to your toes, and hold.';

  @override
  String get desc_sideplankkneeextendedarmextended_ex =>
      'Lie on your side with your elbow on the floor and legs extended straight. Engage your core and glutes to lift your hips while extending your top arm straight toward the ceiling. Keep your arms and legs straight, and hold the position, balancing to prevent your torso from swaying.';

  @override
  String get desc_flexuppertrapezius_st =>
      'Sit upright on a chair and hold the bottom of the seat with one hand to anchor your shoulder down. Turn your head toward the anchored hand, grasp the side of your head on that same side, and pull it toward the opposite collarbone. Keep your anchored shoulder down to prevent shrugging, and feel the deep stretch in the back of your neck and upper shoulder.';

  @override
  String get desc_sideuppertrapezius_st =>
      'Sit upright on a chair and hold the bottom of the seat with one hand to anchor your shoulder down. Keeping your gaze forward, hold the side of your head on the same side as the anchored hand, and gently tilt it toward the opposite shoulder. Ensure your anchored shoulder does not rise by holding firm, and feel the stretch along the side of your neck and upper shoulder.';

  @override
  String get desc_superman_ex =>
      'Lie face down on the mat with your hands positioned near your face. Engage your core and glutes to simultaneously lift your upper body and legs off the floor. Keep your gaze down to avoid straining your neck, and feel the contraction throughout your back and glutes.';

  @override
  String get desc_supermanoneleglift_ex =>
      'Lie face down on the mat with your arms and legs fully extended. Engage your core to protect your lower back, then slowly lift one leg and the opposite arm simultaneously. Ensure your pelvis remains pressed against the floor to prevent your torso from twisting, and keep your knee and elbow straight to feel the engagement in your glutes and lower back.';

  @override
  String get desc_ballwsquat_ex =>
      'Stand upright and place a ball between your knees. Squeeze the ball firmly with your inner thighs and lower your hips into a squat position. Keep your core engaged to maintain a straight spine, and sustain the squeeze on the ball as you rise back up.';

  @override
  String get desc_squat_ex =>
      'Stand upright with your feet shoulder-width apart and hands clasped in front of your chest. Lower your hips back and down as if sitting in an invisible chair. Ensure your knees do not cave inward or extend excessively past your toes. Keep your back straight and drive through your heels to return to the starting position.';

  @override
  String get desc_widesquat_ex =>
      'Stand with your feet wider than shoulder-width apart and toes pointing outward at a 45-degree angle. Keep your back straight and lower your hips, ensuring your knees push out toward your toes. Focus on the engagement in your inner thighs and glutes, avoiding any inward collapse of the knees.';

  @override
  String get desc_minisquat_ex =>
      'Stand upright with your feet shoulder-width apart and hands clasped in front of your chest. Lower your hips slightly by bending your knees to about a 45-degree angle. Engage your core to prevent your lower back from arching excessively, and feel the tension in your front thighs as you return to the starting position.';

  @override
  String get desc_smosquat_ex =>
      'Stand with your feet wider than shoulder-width apart and toes pointing outward at about 45 degrees. Keep your upper body upright and lower your hips deep, ensuring your knees track toward your toes. Focus on the deep engagement in your inner thighs and glutes, and squeeze your glutes strongly as you rise.';

  @override
  String get desc_dumbellsquat_ex =>
      'Stand with feet shoulder-width apart, holding a dumbbell (or kettlebell) with both hands at chest height. Keep your back straight and core engaged as you lower your hips back and down. Ensure the weight stays close to your body and your torso doesn\'t lean forward excessively, then drive through your feet to return to the starting position.';

  @override
  String get desc_squatonelegfixedquadriceps_ex =>
      'Place the top of one foot on a bench or chair behind you for support. Keeping your torso upright, slowly lower your hips by bending your standing leg. Ensure your knee stays aligned with your toes, and focus on the tension in your front thigh (quadriceps) as you push back up to the starting position.';

  @override
  String get desc_squatonelegfixedglute_ex =>
      'Place the top of one foot on a bench behind you and lean your upper body slightly forward to shift your weight to your glutes. Lower your hips deep by bending your front knee as if sitting back. Keep your weight on your front heel, engage your glutes, and rise by pushing your head diagonally upward.';

  @override
  String get desc_achillesstretchwall_ex =>
      'Stand facing a wall and place your hands on it at shoulder height. Step one leg back, keeping the knee straight, and bend your front knee to lean your body toward the wall. Ensure your back heel remains flat on the floor, and feel the deep stretch in your calf and Achilles tendon.';

  @override
  String get desc_serratusanteriorpushpluselbow_ex =>
      'Start on your hands and knees. Bend your elbows, then strongly push against the floor with your elbows to round your upper back and spread your shoulder blades apart. Engage your core to prevent your lower back from arching, and feel the contraction in the muscles under your armpits (serratus anterior).';

  @override
  String get desc_serratusanteriorpushplus_ex =>
      'Start on your hands and knees in a tabletop position. Keeping your elbows straight, push the floor away firmly with your hands to round your upper back and spread your shoulder blades apart. Then slowly lower your chest to bring your shoulder blades together. Ensure your elbows remain locked throughout the movement and focus on the muscles under your armpits.';

  @override
  String get desc_serratusanteriorsupinepushplusband_ex =>
      'Lie on your back with knees bent, wrap the band behind your back (at the shoulder blades), and extend your arms straight toward the ceiling holding the ends. Keeping your elbows locked, push your fists upward as if punching the ceiling to lift the inferior angle of your shoulder blades off the floor. Slowly lower your shoulders back down against the resistance, feeling the stimulation in the muscles under your armpits.';

  @override
  String get desc_serratusanteriorsupinepushplus_ex =>
      'Lie on your back with knees bent and extend your arms straight toward the ceiling. Keeping your elbows fully extended, push your fingertips upward as if poking the ceiling to lift the inferior angle of your shoulder blades off the floor. Slowly return to the starting position, feeling the engagement in the inner underarm muscles (serratus anterior).';

  @override
  String get desc_serratusanteriorstandingpushplusband_ex =>
      'Stand upright with the band wrapped around your upper back, holding the ends in your hands. Extend your arms straight forward at shoulder height. Keeping your elbows locked, push your fists further forward to spread your shoulder blades apart. Slowly return to the starting position, maintaining control against the band\'s resistance.';

  @override
  String get desc_shouldermoflexion_ex =>
      'Stand upright with your arms by your sides. With your elbows straight and thumbs pointing up, slowly raise your arms overhead. Keep your ribs down to prevent your lower back from arching or shoulders from shrugging. Lift your arms as high as possible within a pain-free range of motion, then return to the starting position.';

  @override
  String get desc_shouldermoabduction_ex =>
      'Stand sideways to the wall with your arms by your sides. Keeping your elbows straight and thumbs pointing up, slowly raise your arms out to the sides. Relax your upper trapezius to prevent shrugging, and lift as high as possible within a pain-free range before slowly returning to the starting position.';

  @override
  String get desc_shouldermoir_ex =>
      'Stand upright and place one arm behind your back with the back of your hand on your waist. Holding a towel with both hands, slowly slide them up and down along your spine. Be careful not to lean forward or round your shoulders excessively, and move as high as possible within a pain-free range before returning to the start.';

  @override
  String get desc_shouldermoext_ex =>
      'Stand sideways to a wall and extend the arm closest to the wall backward, placing your palm on it. Keeping your elbow straight and shoulder rolled back, perform a squat-like movement by bending your knees and hips. Keep your torso facing forward to avoid twisting, ensure your shoulder does not roll forward, and perform the movement within a pain-free range.';

  @override
  String get desc_chinsidelying_ex =>
      'Lie on your side with your spine and head aligned. Gently tuck your chin toward your throat to create a double chin, then tilt your head backward. Be careful not to rotate your head during the movement.';

  @override
  String get desc_piriformis_st =>
      'Lie on your back with your knees bent. Cross one ankle over the opposite knee to create a figure-four shape. Clasp your hands behind the thigh or shin of the bottom leg and gently pull it toward your chest. Keep your tailbone pressed to the floor and feel the deep stretch in the glutes of the crossed leg.';

  @override
  String get desc_iliopsoasstandingbandpull_ex =>
      'Stand upright with a mini band placed around both feet. Keeping your posture straight, lift one knee up toward your belly button against the resistance. Engage your core to prevent your upper body from leaning backward or swaying, and feel the contraction in the front of your hip (iliopsoas) as you slowly return to the starting position.';

  @override
  String get desc_iliopsoaskettlebelllift_ex =>
      'Stand sideways to a wall, using one hand for support. Hook your foot under the handle of the kettlebell. Keeping your upper body upright, lift your knee toward your belly button using your hip flexor muscles. Engage your core to prevent arching your back or swaying, and slowly return to the starting position.';

  @override
  String get desc_iliopsoassupinelegraise_ex =>
      'Lie on your back and place your hands under your glutes to protect your lower back. With your core engaged and lower back pressed against the floor, slowly lift your legs straight up. Lower them only as far as you can without your lower back lifting, maintaining continuous tension in your iliopsoas and lower abs.';

  @override
  String get desc_iliopsoasseatedbandpull_ex =>
      'Sit on the floor with legs extended, placing a mini band around both feet and resting your hands behind you for support. Engage your core to maintain stability, then pull one knee toward your chest against the band\'s resistance. Focus on the contraction deep in the front of your hip (iliopsoas) as you slowly return to the starting position.';

  @override
  String get desc_iliopsoasseatedabdbandpull_ex =>
      'Sit on the floor with legs extended and a mini band around both feet, placing your hands behind you for support. Engage your core to maintain stability. Pull one knee toward your chest while simultaneously opening the leg outward (abduction). Feel the engagement in both your hip flexors and outer hip muscles as you slowly return to the starting position.';

  @override
  String get desc_jumpwsoft_ex =>
      'Stand with your feet shoulder-width apart. Bend your knees slightly and swing your arms back, then jump up lightly using the momentum. Focus on a soft landing by touching down with the balls of your feet first and immediately bending your knees and hips to absorb the impact quietly.';

  @override
  String get desc_calfstretchstairs_ex =>
      'Stand on the edge of a step or block using only the balls of your feet, holding a wall or railing for balance. Keeping your knees straight, slowly lower your heels below the step level. Use your body weight to press down gently, feeling the deep stretch in your calf muscles.';

  @override
  String get desc_calfstretchkneeflexion_st =>
      'Stand facing a wall and place your hands on it for balance. Step one foot back slightly and bend both knees, lowering your hips as if sitting. Keep your back heel firmly pressed against the floor and feel the deep stretch in the lower calf (soleus) and Achilles tendon.';

  @override
  String get desc_calfstretchbandpull_ex =>
      'Sit on the floor with your legs extended and loop a band (or towel) around the ball of one foot. Keeping your knee straight, gently pull the band toward your body to flex your foot. Maintain a straight back and feel the stretch along the back of your calf.';

  @override
  String get desc_calfstretchwall_ex =>
      'Stand facing a wall and place your hands on it for support. Step one foot back with your knee straight, and bend your front knee to lean toward the wall. Deepen the bend in your front knee while pressing your back heel firmly into the floor to keep it from lifting, and feel the deep stretch throughout the calf of your back leg.';

  @override
  String get desc_calfstretchtowel_st =>
      'Sit on the floor with your legs extended and loop a towel around the ball of one foot. Holding the ends with both hands, gently pull the towel toward you while keeping your knee straight. Ensure your back remains relatively straight, and feel the deep stretch along the back of your calf as your foot flexes toward your body.';

  @override
  String get desc_gmedkneeflexlegup_ex =>
      'Lie on your side, supporting your head with one arm, and stack your legs with knees bent at about 90 degrees. Pull the toes of your top leg toward your shins, and maintaining the knee angle, lift the entire leg toward the ceiling. Ensure your waist and pelvis remain vertical to prevent rolling backward, and slowly lower the leg while feeling the engagement in the side of your hip (gluteus medius).';

  @override
  String get desc_gmedkneeextlegup_ex =>
      'Lie on your side with your bottom leg bent for balance. Straighten your top leg and pull your toes toward your shins. Keeping your waist and pelvis perpendicular to the floor, lift your leg sideways. Ensure your lifted foot does not drift forward relative to your torso, keep your toes pointing forward without rotating toward the ceiling, and feel the engagement in the side of your hip (gluteus medius).';

  @override
  String get desc_gmedbandflexlegup_ex =>
      'Place a resistance band around your thighs and lie on your side with knees bent at about 90 degrees. Pull the toes of your top leg toward your shins, and maintaining the knee angle, lift the leg toward the ceiling against the band\'s resistance. Keep your waist and pelvis vertical to prevent rolling backward, and focus on the deep engagement in your side hip (gluteus medius) as you slowly lower the leg.';

  @override
  String get desc_gmedbandextlegup_ex =>
      'Place a resistance band around your thighs and lie on your side with your bottom leg bent for balance. Straighten your top leg and pull your toes toward your shins. Keeping your waist and pelvis vertical to prevent rolling backward, lift your leg against the band\'s resistance. Ensure your lifted foot does not drift forward relative to your torso, keep your toes pointing forward without rotating toward the ceiling, and feel the engagement in the side of your hip (gluteus medius).';

  @override
  String get desc_gmedwall_ex =>
      'Assume a lunge position sideways to a wall and place a foam roller (or ball) between the outside of your knee and the wall. Hold a foam roller (or stick) with your other hand for balance. Push your knee firmly against the object toward the wall to hold or move up and down. Engage your core to prevent pelvic rotation, maintaining the engagement in the side hip (gluteus medius) of the pushing leg.';

  @override
  String get desc_gmedbridge_ex =>
      'Lie on your back with knees bent, placing a resistance band around your thighs just above your knees. Lift your hips into a bridge while simultaneously pushing your knees outward against the band. Engage your core and glutes to prevent arching your back, feeling the tension in both your glutes and outer hips (gluteus medius) as you return to the start.';

  @override
  String get desc_gmedbandstand_ex =>
      'Stand with a resistance band around your thighs, holding a foam roller (or chair) for balance. Maintain a mini-squat position with knees slightly bent, and push both knees outward against the band. Pull your toes toward your shins, but ensure your entire soles remain flat on the floor without lifting the edges. Hold this position to prevent your knees from collapsing inward, maintaining constant tension in your side hips (gluteus medius).';

  @override
  String get desc_kettleswing_ex =>
      'Stand with feet wider than shoulder-width, holding the kettlebell with both hands. Hinge at your hips to lower your torso, then drive your pelvis forward through the power of your glutes, using the momentum to swing the kettlebell up to chest height. Avoid lifting with your arms, keep your core engaged to prevent your back from rounding, and perform the movement rhythmically.';

  @override
  String get desc_kettlesquat_ex =>
      'Stand with feet shoulder-width apart, holding a kettlebell with both hands at chest height. Engage your core to keep your torso upright, then lower your hips back and down as if sitting in an invisible chair. To stand up, push firmly through your heels and move your pelvis forward using the power of your glutes to return to the starting position.';

  @override
  String get desc_clamshell_ex =>
      'Lie on your side, supporting your head with one arm, and stack your legs with knees bent at about 90 degrees. Keeping your heels touching, pull the toes of your top leg toward your shins and lift your knee toward the ceiling like a clamshell opening. Ensure your waist and pelvis remain perpendicular to the floor to prevent rolling backward, and feel the engagement in the side and back of your hips as you slowly lower the knee.';

  @override
  String get desc_clamshellband_ex =>
      'Place a resistance band around your thighs and lie on your side, supporting your head with one arm. Stack your legs with knees bent at about 90 degrees. Keeping your heels touching, pull the toes of your top leg toward your shins and lift your knee toward the ceiling against the band\'s resistance. Ensure your waist and pelvis remain perpendicular to the floor to prevent rolling backward, and feel the engagement in the side and back of your hips as you slowly lower the knee.';

  @override
  String get desc_chintuckseated_ex =>
      'Sit upright with your spine straight. Keeping your gaze forward, retract your chin horizontally toward your throat to create a double chin. Ensure your head does not tilt up or down. Feel the lengthening in the back of your neck, hold briefly, and return to the starting position.';

  @override
  String get desc_chintuckplank_ex =>
      'Push the floor away firmly to support yourself on your elbows and knees, keeping your head and back aligned. With your gaze fixed on the floor, gently tuck your chin toward your throat to create a double chin, then push the back of your head up toward the ceiling. Avoid tilting your head up or down excessively, and focus on lengthening the back of your neck.';

  @override
  String get desc_shortfoot_ex =>
      'Sit or stand with your feet parallel. Without curling your toes, keep them flat and imagine drawing the ball of your foot and your heel toward each other to lift the medial arch. Maintain the tension as if your foot is shortening in length, then slowly release. Focus on engaging the intrinsic muscles of the foot.';

  @override
  String get desc_footsciss_ex =>
      'Sit or stand and perform the movement with your toes. Alternate between lifting only your big toe while keeping the others down, and pressing your big toe down while lifting the rest. Focus on the delicate control of the muscles in the soles of your feet.';

  @override
  String get desc_flatfootexercisebandgrab_ex =>
      'Stand on one leg and prepare to grab the end of the hanging band with your big toe. Firmly grip and pull the band using the strength of your big toe. Avoid simply curling your toe; instead, focus on the sensation of your inner arch lifting and maintain the tension to ensure you do not drop the band.';

  @override
  String get desc_flatfootexercisebandrockpaperscissors_ex =>
      'Place the band over your instep and anchor it around your other foot to create resistance. Against this tension, lift your toes and raise your inner arch as if drawing the ball of your foot and heel toward each other. Feel the strong contraction in the muscles of your sole as you move against the resistance.';

  @override
  String get desc_flatfootexercisetowelgrab_ex =>
      'Sit or stand with a towel placed under your foot. Keeping your heel planted on the floor, curl your toes to grip the towel firmly and pull it toward you. Continue scrunching the towel inward to strengthen the intrinsic muscles of your foot and support the arch.';

  @override
  String get desc_onelegflatfootshortfoot_ex =>
      'Stand upright and lift one leg, balancing on the other. On the supporting foot, keep your toes flat without curling them, and lift the inner arch by imagining drawing the ball of your foot and your heel toward each other. Maintain this \'shortened\' foot tension and hold the position to improve both arch strength and balance.';

  @override
  String get desc_plank_ex =>
      'Start by supporting yourself on your forearms with elbows directly under your shoulders. Lift your knees to form a straight line from your head to your heels. Engage your core and glutes firmly to prevent your lower back from sagging or your hips from hiking up, and hold the position.';

  @override
  String get desc_plankhalf_ex =>
      'Start on your forearms with elbows directly under your shoulders, resting your knees and calves on the floor. Lift your hips to form a straight line from your head to your hips. Engage your core to prevent your lower back from arching or your hips from shifting backward, and hold the position.';

  @override
  String get desc_plankhalfkneebent_ex =>
      'Start on your forearms with elbows directly under your shoulders and knees on the floor. Bend your knees at about 90 degrees to lift your feet toward the ceiling. Lift your hips to form a straight line from your head to your hips. Engage your core to prevent your lower back from arching and hold the position.';

  @override
  String get desc_hamstringstretchfigure4_st =>
      'Lie on your back with knees bent. Cross one ankle over the opposite knee to form a figure \'4\'. Thread your hands through your legs to grasp the back of the thigh and gently pull it toward your chest. Then, bend and fully extend the knee of the held leg. Ensure your tailbone stays close to the floor and feel the refreshing stretch in the back of your thigh.';

  @override
  String get desc_hamstringstretchtowel_st =>
      'Lie on your back with one knee bent. Lift the other leg, loop a towel around the sole of your foot, and hold the ends with both hands. Straighten your knee so the sole of your foot faces the ceiling, and gently pull the towel to bring your leg toward your torso. Ensure your tailbone remains on the floor and feel the stretch in the back of your thigh (hamstrings).';

  @override
  String get desc_hamstringstandingkneeflexion_ex =>
      'Secure a resistance band under one foot and loop the other end around the ankle of your working leg. Stand upright and balance on the supporting leg. Curl your working leg back, bringing your heel toward your glutes against the resistance. Keep your knees aligned to prevent the working knee from drifting forward, maintain a stable upper body, and feel the contraction in the back of your thigh (hamstrings).';

  @override
  String get desc_hamstringpronekneeflexion_ex =>
      'Lie face down with a resistance band looped around your ankles. Engage your core to keep your pelvis flat on the floor and stabilize your upper body. Bend one knee to pull your heel strongly toward your glutes. Ensure your hips do not rise and your lower back does not arch excessively, focusing on the contraction in the back of your thigh (hamstrings).';

  @override
  String get desc_supinelumbarkneepull_ex =>
      'Lie on your back with legs extended. Engage your core to press your lower back against the floor, ensuring there is no gap. From this stable position, bend both knees and bring them toward your chest, hugging them with your hands. Feel the refreshing stretch in your lower back.';

  @override
  String get desc_lumbarextensionhandwalk_ex =>
      'Lie on your stomach and place your hands on the floor. Push against the floor with your palms to lift your upper body. Keep your pelvis on the floor, and let your gaze follow the movement of your hands. Move your hands according to the numbers shown in the picture while feeling the stimulation in your back and waist.';

  @override
  String get desc_lumbarextensionsphinx_ex =>
      'Lie on your stomach and prop your upper body up on your forearms, keeping elbows shoulder-width apart. Gently press your elbows into the floor to lift your chest forward, elongating your spine. Ensure your pelvis remains on the ground and avoid shrugging your shoulders. Maintain the position within a comfortable, pain-free range.';

  @override
  String get desc_lumbarextensionchin_ex =>
      'Lie face down comfortably and stack your hands under your chin. Relax your entire body, releasing all tension in your hips and lower back. Maintain natural breathing and rest in this position to gently allow the spinal curve to form.';

  @override
  String get desc_lumbarextensionelbowextension_ex =>
      'Lie face down and place your hands on the floor at shoulder level (or next to your chest). Slowly extend your elbows, pushing against the floor to lift your upper body. Keep your pelvis firmly pressed against the floor and ensure your shoulders stay relaxed and away from your ears. Straighten your arms to elongate the spine, moving only within a pain-free range.';

  @override
  String get desc_rotatorcuff90abductionexternalrotation_ex =>
      'Anchor the band in front of you and hold it with one hand. Lift your elbow to shoulder height, bent at 90 degrees. With your elbow fixed against a wall to prevent movement, rotate your shoulder to pull your fist backward toward the ceiling. Ensure your elbow does not drop below shoulder level and your upper body does not lean back, focusing on the deep engagement in the back of your shoulder.';

  @override
  String get desc_rotatorcuff90abductioninternalrotation_ex =>
      'Anchor the band behind you and hold it with one hand. Lift your elbow to shoulder height, bent at 90 degrees. With your elbow fixed against a wall to prevent movement, rotate your shoulder inward to slowly pull your fist down toward the floor. Ensure your shoulder does not roll forward and your torso does not rotate, focusing on the deep engagement in the front of your shoulder.';

  @override
  String get desc_rotatorcuffexternalrotation_ex =>
      'Secure the band to your opposite hand or a post, and hold it with the arm you are exercising. Bend your elbow to 90 degrees and keep it close to your side, or place a towel under your armpit to ensure your elbow does not drift away from your body. Rotate your fist outward, keeping the elbow fixed, and pull the band using the muscles in the back of your shoulder.';

  @override
  String get desc_rotatorcuffinternalrotation_ex =>
      'Anchor the band to a post at your side and hold it with your working arm. Bend your elbow to 90 degrees and keep it close to your side, or place a towel under your armpit to prevent the elbow from drifting away. Rotate your fist inward toward your stomach. Keep your elbow fixed and ensure your shoulder does not roll forward as you pull the band.';

  @override
  String get desc_rotatorcuffserratusinfraspinatus_ex =>
      'Stand upright holding the band with elbows bent at 90 degrees by your sides. Maintaining a stable torso, reach your hands forward as far as possible, then pull them back to the starting position. Next, rotate your fists outward, ensuring your elbows stay close to your body. Focus on feeling the engagement under your armpits (Serratus Anterior) and the back of your shoulders (Infraspinatus).';

  @override
  String get desc_suboccipitalreleasefinger_rel =>
      'Place your hands behind your head and position your fingertips in the hollows where the base of your skull meets your neck (suboccipital muscles). Gently press upward against the base of the skull with your fingertips. As you do this, pull your chin backward to compress the deep, tight muscles and feel the tension release.';

  @override
  String get desc_suboccipitalreleasefoamroller_rel =>
      'Lie on your back and place the foam roller under the base of your skull, where your head meets your neck, rather than under the neck curve itself. Relax your body and let the weight of your head apply gentle pressure on the roller. Slowly rotate your head side to side in a \'no\' motion to gently massage the tight suboccipital muscles.';

  @override
  String get desc_scm_st =>
      'Sit or stand tall with relaxed shoulders, looking straight ahead. Anchor your collarbone with both hands. Slowly turn your head to the side, then lift your chin diagonally toward the ceiling. Next, tilt your head sideways toward the ear opposite the anchored hands. Maintain steady breathing as you feel a refreshing stretch in the sternocleidomastoid (SCM) muscle extending from behind your ear to the front of your collarbone.';

  @override
  String get desc_thoracicmobilityflexion_ex =>
      'Sit upright on a chair with your hands resting on your knees. Straighten your elbows and reach your hands forward while slowly exhaling. Tuck your chin to look toward your navel, rounding your back and pushing it backward. Focus on the sensation of your shoulder blades spreading apart to relax the upper back muscles and improve thoracic mobility.';

  @override
  String get desc_thoracicmobilityelbowflexionextension_ex =>
      'Sit upright on a chair and interlace your hands behind your head. Arch your spine backward as if lifting your chest toward the ceiling. Conversely, tuck your chin to look at your navel and round your back, pushing it backward. Additionally, rotate your torso and repeat the extension and rounding movements. Engage your core to prevent excessive lower back arching, and feel the stretch in your upper back and chest.';

  @override
  String get desc_thoracicmobilityarmextensionextension_ex =>
      'Sit upright on a chair with your arms extended forward at shoulder height. Open your arms wide to the sides and push your chest toward the ceiling to extend your upper back (thoracic spine). Focus on squeezing your shoulder blades together, then return your arms to the starting forward position and repeat the movement.';

  @override
  String get desc_foamthoracicext_ex =>
      'Lie on your back with knees bent and place the foam roller under your shoulder blades (upper back). Support your head with your hands and gently arch your upper body backward, ensuring your hips do not lift excessively. Extend your spine as if opening your chest toward the ceiling, and feel the refreshing stretch.';

  @override
  String get desc_thoracicrotationquadruped_ex =>
      'Start on your hands and knees, with hands under shoulders and knees under hips. Place one hand lightly behind your head. Curl your elbow toward the opposite arm to slightly round your back. Then, exhale and rotate your torso outward to point your elbow toward the ceiling. Follow your elbow with your gaze, keeping your hips stable, and feel the rotation in your upper back (spine).';

  @override
  String get desc_thoracicmoseatopen_ex =>
      'Sit upright on a chair with your hands clasped and extended forward. Keep your lower body firmly fixed so your pelvis and knees do not move. As you exhale, open one arm wide to the back to rotate your torso. Let your gaze follow your moving fingertips and feel the refreshing opening in your chest and spine.';

  @override
  String get desc_thoracicmoseatarmopen_ex =>
      'Sit upright on a chair and extend your arms forward at shoulder height. Keeping your lower body fixed to prevent your pelvis from rotating, exhale and rotate your torso to one side. Follow the fingertips of the hand moving backward with your gaze, and open your chest and upper back (thoracic spine) fully, aiming to keep your arms in a straight line.';

  @override
  String get desc_thoracicmoseated_ex =>
      'Sit upright on a chair and interlace your hands behind your head. Keep your lower body firmly fixed so your hips and knees do not move. As you exhale, rotate your upper body to one side. Let your gaze follow the turn, and gently rotate your thoracic spine (upper back) while maintaining a sensation of your spine lengthening upward.';

  @override
  String get desc_thoracicrotarmopenquadruped_ex =>
      'Start in a quadruped position with hands under shoulders and knees under hips. Extend one arm out to the side and rotate your torso to lift it toward the ceiling. Follow your fingertips with your gaze. Push against the floor with your supporting arm to fully open your chest and thoracic spine, ensuring your hips remain stable.';

  @override
  String get desc_thoracicrotationfoamroller_ex =>
      'Lie on your side with your top knee bent at 90 degrees resting on a foam roller to lock your hips. Extend your bottom leg comfortably. Start with arms reaching forward, then exhale and rotate your top arm and torso toward the opposite side. Crucially, keep your knee pressed firmly against the foam roller to prevent lifting, follow your hand with your gaze, and feel the deep opening in your thoracic spine.';

  @override
  String get desc_hiphingeballpushup_ex =>
      'Sit upright on a gym ball with feet shoulder-width apart and flat on the floor. Engage your core to maintain a neutral spine. Hinge at your hips (the crease of your legs) to lean your torso forward, ensuring your back does not round. Press your feet into the floor to push yourself back up to the starting position, focusing on moving from the hips rather than the lower back.';

  @override
  String get desc_hiphingefoamroller_ex =>
      'Stand with feet shoulder-width apart and hold the foam roller against the front of your thighs. Keeping your spine straight, hinge at the hips (crease of the legs) and push your buttocks backward to lower your torso. Keep the foam roller in contact with your legs as it glides down to your knees. Feel the stretch in your hamstrings, then engage your glutes to return to the standing position.';

  @override
  String get desc_golflungetrunkrotation_ex =>
      'Start in a half-kneeling lunge position. Hold a dumbbell in the hand on the side of your front knee, with your elbow bent at shoulder height. Keeping your lower body stable, reach the dumbbell toward the ceiling and place your opposite hand on the floor to rotate your torso. Twist your upper body like wringing out a towel to increase the rotation of your thoracic spine.';

  @override
  String get desc_golfbandtrunkrotation_ex =>
      'Start in a half-kneeling lunge position. Hold the resistance band with both hands and extend your arms forward at chest height. Keeping your pelvis and lower body firmly fixed to prevent swaying, exhale and rotate your torso to pull the band. Focus on rotating your entire upper body around the axis of your spine, engaging the thoracic spine rather than just pulling with your arms.';

  @override
  String get desc_golfholdingbandtrunkrotation_ex =>
      'Stand with feet shoulder-width apart and hold the band with both hands extended forward at chest height. Keeping your lower body stable, exhale and rotate your torso to pull the band to the side. Focus on using the rotational power of your core (abdomen and back) rather than your arms, and keep your gaze looking straight ahead to feel the rotational power needed for a golf swing.';

  @override
  String get desc_golfswing_ex =>
      'Anchor the band to your side and hold it as if gripping a club, adopting a golf address stance with knees slightly bent. Keep your lower body stable as you perform a backswing, then drive through the downswing and follow-through against the band\'s resistance. Focus on pulling the band using hip rotation and core strength rather than arm strength to master the mechanics of a real swing.';

  @override
  String get desc_golfforwardmoveswing_ex =>
      'Clasp your hands together or hold them in front of your chest, and bend your knees slightly to assume an address stance. Step one foot forward toward the target (weight transfer) while simultaneously rotating your hips and torso to form the position. Generate the movement using body rotation rather than your arms, ensuring you fully shift your weight onto the lead foot and maintain steady balance.';

  @override
  String get desc_golfsidemovetrunkrotation_ex =>
      'Place a resistance band around your thighs and cross your arms to hold a stick or club against your chest. From a slight squat position, step one foot out to the side while simultaneously rotating your torso in that direction. Engage your glutes to maintain tension in the band and prevent your knees from collapsing inward. Focus on keeping your lower body stable while rotating your upper body.';

  @override
  String get desc_golfstatictrunkrotation_ex =>
      'Place a resistance band around your thighs and stand with feet shoulder-width apart in a golf address posture. Cross your arms over your chest. Keeping your lower body firmly fixed, exhale and rotate your upper body side to side. Engage your glutes to maintain tension in the band and prevent knee movement, focusing entirely on the rotation of your thoracic spine.';

  @override
  String get desc_golftrunkrotationstabilization_ex =>
      'Lie on your back with your head and upper shoulders resting on a gym ball, lifting your hips into a bridge position. Clasp your hands together and extend your arms straight toward the ceiling. Engage your core and glutes to stabilize your pelvis, then exhale as you slowly rotate your arms and upper body side to side. Focus on maintaining balance on the unstable ball while engaging your thoracic spine.';

  @override
  String get desc_golftrunkstabilization_ex =>
      'Lie on your back with your head and upper back resting on a gym ball, lifting your hips into a bridge position. Extend your arms straight toward the ceiling and alternate reaching your hands upward as if poking, creating rotation in your thoracic spine. Engage your abdomen and glutes to keep your pelvis stable and prevent it from swaying or dropping, strengthening core stability on the unstable ball.';

  @override
  String get desc_golffoamrollertrunkrotation_ex =>
      'Start in a half-kneeling lunge position. Hold the ends of a foam roller with both hands and extend your arms forward at chest height. Keeping your lower body firmly fixed, exhale and rotate your torso toward the side of your front leg. Ensure the foam roller remains horizontal and does not tilt, focusing on rotating your thoracic spine rather than just moving your arms.';

  @override
  String get desc_lungejack_ex =>
      'Stand straight to prepare. Jump into a lunge position, simultaneously lowering your hands to clap underneath your front thigh. Jump back to the standing position and raise your arms to clap overhead. Switch legs and repeat the movement on the other side. To protect your knee joints, ensure your knees do not collapse inward, and engage your core to prevent your upper body from leaning forward.';

  @override
  String get desc_mountainclimber_ex =>
      'Start in a high plank position with your hands shoulder-width apart. Keeping your body in a straight line from head to heels, drive one knee toward your chest. Quickly switch legs, driving the opposite knee forward, and repeat this motion rhythmically as if climbing a mountain. Keep your core engaged and ensure your hips do not pike up too high.';

  @override
  String get desc_torsotwist_ex =>
      'Stand with feet shoulder-width apart. Clasp your hands in front of your chest, lifting your elbows to form a circle with your arms. Keeping your lower body stable to prevent excessive hip rotation, gently twist your torso from side to side. Let your gaze follow your hands and feel the tension releasing in your spine and lower back.';

  @override
  String get desc_bicyclecrunch_ex =>
      'Lie flat on your back with your hands lightly supporting your head. Lift your shoulders off the floor and rotate your torso to bring your right elbow toward your left knee, while simultaneously extending your right leg straight out. Switch sides in a cycling motion. Focus on rotating from your core rather than pulling on your neck to effectively engage your abs and obliques.';

  @override
  String get desc_skaterhops_ex =>
      'Stand with feet shoulder-width apart. Push off the floor sideways with one foot to jump to the other side and land. Cross the opposite leg behind you for balance, lean your torso slightly forward, and move rhythmically side-to-side like a speed skater. Engage your glutes and core to maintain stability and prevent your knee from wobbling upon landing.';

  @override
  String get desc_stancejack_ex =>
      'Start in a standing position with feet together. Jump your feet out wider than shoulder-width and lower your hips into a squat, touching the floor with one hand. Jump your feet back together to return to the starting position. Repeat the movement, alternating the hand that touches the floor each time. Keep your chest lifted and core engaged to prevent your back from rounding and ensure your knees do not collapse inward.';

  @override
  String get desc_slowburpee_ex =>
      'Stand straight to prepare. Bend forward and place your hands on the floor, then step your feet back one at a time to form a straight line from head to toe (push-up position). Step your feet forward one by one to return to a crouching position, then stand up tall reaching both arms overhead. Repeat slowly with precise posture, without using momentum.';

  @override
  String get desc_sidelegraise_ex =>
      'Stand upright with your hands placed lightly behind your head for balance. Keep a slight bend in your supporting knee. Exhale and lift the opposite leg out to the side. Engage your core to keep your torso upright and prevent excessive leaning. Focus on the contraction in your side glutes (gluteus medius) as you lift, then slowly lower your leg with control.';

  @override
  String get desc_jumpingjack_ex =>
      'Start in a standing position with feet together and arms at your sides. Jump your feet out wider than shoulder-width while simultaneously raising your arms overhead. Jump your feet back together and lower your arms to return to the starting position. Land softly on the balls of your feet with a slight bend in your knees to absorb impact, and repeat the movement rhythmically.';

  @override
  String get desc_walkinginplace_ex =>
      'Stand tall with your gaze facing forward. March in place by alternately lifting your knees as if walking. Bend your elbows at 90 degrees and swing your arms naturally in rhythm with your legs. Engage your core to keep your back straight, land softly on your feet, and repeat the movement energetically.';

  @override
  String get desc_jumpinplace_ex =>
      'Stand tall looking straight ahead. Bend your elbows naturally and jump lightly in place, keeping your heels slightly lifted. Bounce rhythmically as if doing invisible jump rope, using the spring of your ankles and knees to land softly.';

  @override
  String get desc_jumpfrontarm_ex =>
      'Start in a standing position with your arms at your sides. Jump your feet out wide while simultaneously raising both arms straight up in front of you (instead of to the sides). Jump your feet back together and lower your arms to return to the starting position. Maintain a steady rhythm, focusing on the forward movement of your arms and keeping your core engaged.';

  @override
  String get desc_fastfeet_ex =>
      'Start in an athletic stance with feet shoulder-width apart and knees slightly bent. Lean your torso slightly forward and keep your hands up in front of your chest. Stay on the balls of your feet and tap the floor as fast and lightly as possible. Move with agility, as if the floor were hot, to quickly raise your heart rate.';

  @override
  String get desc_flyjack_ex =>
      'Stand upright to prepare. Jump your feet out wide while simultaneously opening your arms out to the sides to fully expand your chest. Jump your feet back together while bringing your arms forward to cross in front of your chest. Repeat the movement rhythmically, focusing on the contraction and expansion of your chest muscles (pectorals).';

  @override
  String get desc_plankleglift_ex =>
      'Start in a high plank position with your hands shoulder-width apart, maintaining a straight line from head to heels. Engage your glutes to lift one leg straight up toward the ceiling. Keep your core tight to prevent your lower back from arching or your hips from tilting. Slowly lower the leg and repeat on the other side.';

  @override
  String get desc_highkneejack_ex =>
      'Stand tall with your arms extended overhead. Lift one knee high toward your chest while simultaneously bringing your arms down to clap your hands underneath your thigh. Return to the starting position with arms reaching up, then switch legs to repeat the movement. Maintain a steady rhythm and focus on using your core strength to pull your knee up.';

  @override
  String get desc_restcardiorunning_ex =>
      'This is an \'Active Rest\' movement where you keep moving lightly instead of stopping completely between exercises. Lightly jog in place to prevent your heart rate from dropping too abruptly, and breathe deeply to prepare for the next exercise. Relax your whole body and move comfortably to the rhythm.';

  @override
  String get desc_crossovertoetouch_ex =>
      'Stand with feet wider than shoulder-width apart and extend your arms out to the sides. Hinge at your hips and rotate your torso to touch your opposite toe with your hand. Return to the starting position and repeat on the other side. Keep your legs straight to maximize the stretch in your hamstrings and lower back.';

  @override
  String get desc_trunkkick_ex =>
      'Stand tall with feet shoulder-width apart and extend your arms forward at shoulder height. Exhale and forcefully kick one knee up high toward your chest. Engage your core strongly to keep your torso upright and prevent leaning backward. Lower the leg and repeat with the other side. Move rhythmically like marching, focusing on using your abdominal strength to lift your legs.';

  @override
  String get desc_trunkflex_ex =>
      'Stand with feet shoulder-width apart and place your hands lightly behind your head. Keeping your spine straight, exhale and slowly tilt your torso to the side to bend your waist. Keep your lower body stable so your hips don\'t sway to the opposite side, and engage your core to return to the starting position. Repeat on the other side.';

  @override
  String get cat_core => 'Core Blasters';

  @override
  String get cat_chin_tuck => 'Neck Posture Drills';

  @override
  String get cat_neck => 'Neck Strength';

  @override
  String get cat_chest_stretch => 'Chest Openers';

  @override
  String get cat_thoracic_mobility => 'Upper Back Flow';

  @override
  String get cat_shoulder_stability => 'Shoulder Power';

  @override
  String get cat_band_pull => 'Band Pulls';

  @override
  String get cat_lumbar_flexion => 'Waist Bends';

  @override
  String get cat_lumbar_extension => 'Back Extensions';

  @override
  String get cat_lower_body_stretch => 'Lower Body Stretches';

  @override
  String get cat_hip_flexion => 'High Knee Lifts';

  @override
  String get cat_hip_adduction => 'Inner Thigh Toners';

  @override
  String get cat_quadriceps => 'Quad Builders';

  @override
  String get cat_iliopsoas => 'Hip Hinge Exercises';

  @override
  String get cat_gluteus_maximus => 'Glute Max Power';

  @override
  String get cat_gluteus_medius => 'Side Glute Builders';

  @override
  String get cat_ankle_foot => 'Ankle & Foot Work';

  @override
  String get cat_flat_foot => 'Arch Builders';

  @override
  String get cat_quadruped => 'Beast & Crawl';

  @override
  String get cat_bridge => 'Glute Bridges';

  @override
  String get cat_clamshell => 'Clamshells';

  @override
  String get cat_plank => 'Planks';

  @override
  String get cat_lunge => 'Lunges';

  @override
  String get cat_squat => 'Squats';

  @override
  String get cat_deadlift => 'Deadlifts';

  @override
  String get cat_hip_hinge => 'Hip Hinges';

  @override
  String get cat_monster_walk => 'Monster Walks';

  @override
  String get cat_kettlebell => 'Kettlebell Work';

  @override
  String get cat_wall_exercise => 'Wall Drills';

  @override
  String get cat_diet_short_term => 'Short-term Diet Guide';

  @override
  String get ex_hip_hinge_foamroller => 'Hip Hinge (Foam Roller)';

  @override
  String get ex_hip_hinge_ball_pushup => 'Hip Hinge (Ball Push-up)';

  @override
  String get ex_kettlebell_swing => 'Kettlebell Swing';

  @override
  String get ex_deadlift_single_leg => 'Single Leg Deadlift';

  @override
  String get ex_deadlift_wall_single_leg => 'Single Leg Deadlift (Wall)';

  @override
  String get ex_deadlift_single_leg_fixed => 'Single Leg Deadlift (Fixed)';

  @override
  String get ex_thoracic_rot_quadruped => 'T-Spine Twist (All Fours)';

  @override
  String get ex_thoracic_rot_arm_open_quad => 'T-Spine Open Twist (All Fours)';

  @override
  String get ex_thoracic_rot_foamroller => 'Upper Body Twist (Foam Roller)';

  @override
  String get ex_thoracic_rot_seated => 'Seated Torso Twist';

  @override
  String get ex_thoracic_rot_seat_open => 'Seated Open Twist';

  @override
  String get ex_thoracic_rot_seat_arm_open => 'Seated Arm Open Twist';

  @override
  String get ex_foam_thoracic_ext => 'Upper Back Roll (Foam Roller)';

  @override
  String get ex_thoracic_mobility_flex => 'Upper Back Rounding';

  @override
  String get ex_thoracic_mobility_elbow_flex_ext => 'Upper Back Arch & Round';

  @override
  String get ex_thoracic_mobility_arm_ext_ext => 'Chest Opener Flow';

  @override
  String get ex_band_pull_trunk_ext => 'Band Good Morning';

  @override
  String get ex_cat_camel => 'Cat-Cow Flow';

  @override
  String get ex_supine_lumbar_knee_pull => 'Lying Knee to Chest';

  @override
  String get ex_pelvic_posterior_tilt => 'Core Tuck (Pelvic)';

  @override
  String get ex_trunk_flex => 'Standing Side Bend';

  @override
  String get ex_crossover_toe_touch => 'Crossover Toe Touch';

  @override
  String get ex_foot_muscle_massage => 'Sole Massage';

  @override
  String get ex_short_foot => 'Arch Lift (Short Foot)';

  @override
  String get ex_one_leg_short_foot => 'One Leg Arch Lift';

  @override
  String get ex_ankle_inversion_seated_band => 'Ankle Turn In (Band)';

  @override
  String get ex_towel_grab => 'Towel Grab';

  @override
  String get ex_band_grab => 'Band Grab';

  @override
  String get ex_foot_rock_paper_scissors => 'Toe Rock-Paper-Scissors';

  @override
  String get ex_band_foot_rock_paper_scissors => 'Band Toe Rock-Paper-Scissors';

  @override
  String get ex_clamshell => 'Clamshells';

  @override
  String get ex_clamshell_band => 'Clamshells (Band)';

  @override
  String get ex_gmed_knee_flex_leg_up => 'Side Lying Leg Lift (Bent)';

  @override
  String get ex_gmed_band_flex_leg_up => 'Band Side Lying Leg Lift (Bent)';

  @override
  String get ex_kettlebell_squat => 'Kettlebell Squat';

  @override
  String get ex_iliopsoas_standing_band_pull => 'Standing Knee Drive (Band)';

  @override
  String get ex_iliopsoas_kettlebell_lift => 'Standing Knee Drive (Kettlebell)';

  @override
  String get ex_iliopsoas_supine_leg_raise => 'Lying Leg Raise';

  @override
  String get ex_iliopsoas_seated_band_pull => 'Seated Knee Tuck (Band)';

  @override
  String get ex_iliopsoas_seated_abd_band_pull =>
      'Seated Knee Tuck & Open (Band)';

  @override
  String get ex_foam_hip_flex_knee_flex => 'Hip Flexor Roll (Knee Bent)';

  @override
  String get ex_foam_hip_flex_knee_ext => 'Hip Flexor Roll (Leg Straight)';

  @override
  String get ex_squat => 'Squat';

  @override
  String get ex_wide_squat => 'Wide Squat';

  @override
  String get ex_mini_squat => 'Mini Squat';

  @override
  String get ex_sumo_squat => 'Sumo Squat';

  @override
  String get ex_dumbbell_squat => 'Dumbbell Squat';

  @override
  String get ex_ball_squat => 'Ball Squat';

  @override
  String get ex_squat_one_leg_fixed_quad => 'Split Squat (Quad Focus)';

  @override
  String get ex_squat_one_leg_fixed_glute => 'Split Squat (Glute Focus)';

  @override
  String get ex_lumbar_ext_sphinx => 'Cobra Pose (Sphinx)';

  @override
  String get ex_lumbar_ext_elbow_ext => 'Cobra Pose (Full)';

  @override
  String get ex_lumbar_ext_hand_walk => 'Prone Hand Walk';

  @override
  String get ex_lumbar_ext_chin => 'Lying Chin Rest';

  @override
  String get ex_superman => 'Superman';

  @override
  String get ex_superman_one_leg => 'Superman (Single Leg)';

  @override
  String get ex_bird_dog => 'Bird Dog';

  @override
  String get ex_pelvic_anterior_tilt => 'Pelvic Arch';

  @override
  String get ex_plank => 'Plank';

  @override
  String get ex_plank_half => 'Half Plank';

  @override
  String get ex_plank_half_knee_bent => 'Half Plank (Knees Bent)';

  @override
  String get ex_side_plank => 'Side Plank';

  @override
  String get ex_side_plank_knee_bent_half => 'Side Plank (Knees Bent)';

  @override
  String get ex_side_plank_knee_ext_half => 'Side Plank (Legs Straight)';

  @override
  String get ex_side_plank_knee_ext_arm_ext => 'Star Side Plank';

  @override
  String get ex_bridge => 'Glute Bridge';

  @override
  String get ex_bridge_one_leg => 'Single Leg Glute Bridge';

  @override
  String get ex_bridge_band => 'Glute Bridge (Band)';

  @override
  String get ex_bridge_ball => 'Glute Bridge (Ball)';

  @override
  String get ex_hip_adductor_bridge_ball => 'Inner Thigh Bridge (Ball)';

  @override
  String get ex_gmed_bridge => 'Side Glute Bridge';

  @override
  String get ex_bridge_knee_ext => 'Bridge & Kick';

  @override
  String get ex_bridge_knee_ext_hold => 'Bridge & Hold';

  @override
  String get ex_bridge_knee_ext_circle => 'Bridge & Circle';

  @override
  String get ex_wall_slide => 'Wall Slides';

  @override
  String get ex_wall_arm_elev => 'Wall Arm Raises';

  @override
  String get ex_wall_arm_elev_chin_in => 'Wall Arm Raises (Chin Tuck)';

  @override
  String get ex_wall_arm_elev_head_rot => 'Wall Arm Raises (Head Turn)';

  @override
  String get ex_wall_head_rot => 'Wall Head Turns';

  @override
  String get ex_gmed_wall => 'Wall Press (Side Glute)';

  @override
  String get ex_calf_stretch_wall => 'Wall Calf Stretch';

  @override
  String get ex_achilles_stretch_wall => 'Wall Achilles Stretch';

  @override
  String get ex_chest_stretch_wall => 'Wall Chest Opener';

  @override
  String get ex_band_pull_apart => 'Band Pull Aparts';

  @override
  String get ex_band_pull_standing_row_1 => 'Standing Band Row (Bent Over)';

  @override
  String get ex_band_pull_standing_row_2 => 'Standing Band Row';

  @override
  String get ex_band_face_pull => 'Face Pull';

  @override
  String get ex_band_pull_trunk_rot => 'Band Torso Twist';

  @override
  String get ex_band_pull_quadruped => 'All Fours Band Row';

  @override
  String get ex_ankle_eversion_seated_band => 'Ankle Turn Out (Band)';

  @override
  String get ex_ankle_mobility_writing => 'Ankle Alphabet';

  @override
  String get ex_ankle_mobility_band_lunge => 'Ankle Lunge (Band)';

  @override
  String get ex_ankle_mobility_standing_dorsi_band =>
      'Standing Ankle Flex (Band)';

  @override
  String get ex_ankle_mobility_plantar_band => 'Seated Toe Point (Band)';

  @override
  String get ex_in_calf_raise => 'Inward Calf Raise';

  @override
  String get ex_e_calf_raise_ev => 'Outward Calf Raise';

  @override
  String get ex_calf_stretch_knee_flex => 'Calf Stretch (Bent Knee)';

  @override
  String get ex_calf_raise => 'Calf Raise';

  @override
  String get ex_heel_raise_ball => 'Heel Raise (Ball Squeeze)';

  @override
  String get ex_knee_flex_calf_raise => 'Bent Knee Calf Raise';

  @override
  String get ex_monster_walk_side => 'Monster Walk (Side)';

  @override
  String get ex_monster_walk_forward => 'Monster Walk (Forward)';

  @override
  String get ex_monster_walk_stationary_forward => 'Monster Walk (Stationary)';

  @override
  String get ex_neck_iso_lateral => 'Neck Hold (Side)';

  @override
  String get ex_neck_iso_extension => 'Neck Hold (Back)';

  @override
  String get ex_neck_iso_rotation => 'Neck Hold (Turn)';

  @override
  String get ex_neck_ext_range => 'Neck Look Up';

  @override
  String get ex_neck_rot_range => 'Neck Look Side';

  @override
  String get ex_suboccipital_rel_finger => 'Neck Base Massage (Finger)';

  @override
  String get ex_suboccipital_rel_foamroller => 'Neck Base Massage (Roller)';

  @override
  String get ex_scm_stretch => 'Side Neck Stretch';

  @override
  String get ex_levator_scap_stretch => 'Back Neck Stretch';

  @override
  String get ex_upper_trap_stretch_front => 'Trap Stretch (Front)';

  @override
  String get ex_upper_trap_stretch_side => 'Trap Stretch (Side)';

  @override
  String get ex_mid_scalene_stretch => 'Side Neck Deep Stretch';

  @override
  String get ex_post_scalene_stretch => 'Back Neck Deep Stretch';

  @override
  String get ex_ant_scalene_stretch => 'Front Neck Stretch';

  @override
  String get ex_neck_stretch_arm_open => 'Neck Stretch (Arm Reach)';

  @override
  String get ex_neck_traction_occiput => 'Gentle Neck Pull (Back)';

  @override
  String get ex_neck_traction_chin => 'Gentle Neck Lift (Chin)';

  @override
  String get ex_mini_lunge => 'Mini Lunge';

  @override
  String get ex_forward_lunge => 'Forward Lunge';

  @override
  String get ex_reverse_lunge => 'Reverse Lunge';

  @override
  String get ex_side_lunge => 'Side Lunge';

  @override
  String get ex_oblique_lunge => 'Curtsy Lunge';

  @override
  String get ex_lunge_twist_forward => 'Lunge & Twist (Forward)';

  @override
  String get ex_lunge_twist_backward => 'Lunge & Twist (Backward)';

  @override
  String get ex_chest_stretch_lunge => 'Lunge Chest Opener';

  @override
  String get ex_glute_max_frog_lift => 'Frog Pump';

  @override
  String get ex_prone_leg_raise => 'Lying Leg Lift';

  @override
  String get ex_glute_max_df_knee_flex_lift => 'Glute Kickback (Flex/Bent)';

  @override
  String get ex_glute_max_df_knee_ext_lift => 'Glute Kickback (Flex/Straight)';

  @override
  String get ex_glute_max_pf_knee_flex_lift => 'Glute Kickback (Point/Bent)';

  @override
  String get ex_glute_max_pf_knee_ext_lift => 'Glute Kickback (Point/Straight)';

  @override
  String get ex_glute_max_stand_lift => 'Standing Glute Kickback';

  @override
  String get ex_quad_forward => 'Bear Crawl (Forward)';

  @override
  String get ex_quad_backward => 'Bear Crawl (Backward)';

  @override
  String get ex_scap_mo_quad_backward => 'Shoulder Blade Glide (Back)';

  @override
  String get ex_quadruped_chin => 'All Fours Neck Align';

  @override
  String get ex_quadruped_head_rot => 'All Fours Head Turn';

  @override
  String get ex_lat_stretch_quad => 'Child\'s Pose Lat Stretch';

  @override
  String get ex_rhomboid_stretch_quad => 'Thread the Needle';

  @override
  String get ex_cervical_retraction => 'Neck Retraction';

  @override
  String get ex_supine_chin => 'Lying Neck Align';

  @override
  String get ex_chin_tuck_seated => 'Seated Neck Align';

  @override
  String get ex_chin_side_lying => 'Side Lying Neck Align';

  @override
  String get ex_chin_tuck_plank => 'Plank Neck Align';

  @override
  String get ex_supine_chin_elev => 'Lying Neck Lift';

  @override
  String get ex_supine_head_elev_chin => 'Lying Head Lift';

  @override
  String get ex_deadbug_core => 'Deadbug (Core Focus)';

  @override
  String get ex_ball_deadbug => 'Deadbug (Ball)';

  @override
  String get ex_deadbug => 'Deadbug';

  @override
  String get ex_bicycle_crunch => 'Bicycle Crunch';

  @override
  String get ex_adductor_frog_stretch => 'Frog Stretch';

  @override
  String get ex_adductor_backward_stretch => 'Inner Thigh Rockback';

  @override
  String get ex_hip_adductor_side_plank_1 => 'Copenhagen Plank (Floor)';

  @override
  String get ex_hip_adductor_side_plank_2 => 'Copenhagen Plank (Bench)';

  @override
  String get ex_hip_adductor_side_leg_raise => 'Inner Thigh Leg Lift';

  @override
  String get ex_foam_hip_adduct_frog => 'Foam Roll (Inner Thigh)';

  @override
  String get ex_hip_flexor_stretch => 'Kneeling Hip Stretch';

  @override
  String get ex_foam_hip_flex_stretch => 'Foam Roll Stretch (Hip)';

  @override
  String get ex_foam_hip_rf_stretch => 'Foam Roll Stretch (Quad)';

  @override
  String get ex_chest_stretch_arm_lunge => 'Lunge Arm Open Stretch';

  @override
  String get ex_piriformis_stretch => 'Figure 4 Stretch';

  @override
  String get ex_foam_hip_relax => 'Hip Release (Foam Roller)';

  @override
  String get ex_hamstring_stretch_figure4 => 'Lying Leg Pull (Figure 4)';

  @override
  String get ex_hamstring_stretch_towel => 'Lying Leg Pull (Towel)';

  @override
  String get ex_tfl_stretch => 'Outer Hip Stretch';

  @override
  String get ex_tfl_roll_release => 'Outer Hip Roll Release';

  @override
  String get ex_calf_stretch_towel => 'Seated Calf Stretch (Towel)';

  @override
  String get ex_calf_stretch_stairs => 'Stair Calf Stretch';

  @override
  String get ex_towel_knee_ext_hold => 'Towel Knee Press';

  @override
  String get ex_foam_knee_ext_hold => 'Foam Knee Press';

  @override
  String get ex_sit_knee_up_down => 'Seated Leg Pulse';

  @override
  String get ex_sit_knee_ext => 'Seated Leg Kick';

  @override
  String get ex_sit_knee_ext_band => 'Seated Leg Kick (Band)';

  @override
  String get ex_side_leg_raise => 'Side Leg Raise';

  @override
  String get ex_gmed_knee_ext_leg_up => 'Side Lying Leg Lift (Straight)';

  @override
  String get ex_gmed_band_ext_leg_up => 'Band Side Lying Leg Lift';

  @override
  String get ex_gmed_band_stand => 'Standing Side Kick (Band)';

  @override
  String get ex_rotator_ext_rot => 'Shoulder Turn Out';

  @override
  String get ex_rotator_int_rot => 'Shoulder Turn In';

  @override
  String get ex_rotator_90abd_ext_rot => 'Shoulder 90/90 Turn Out';

  @override
  String get ex_rotator_90abd_int_rot => 'Shoulder 90/90 Turn In';

  @override
  String get ex_rotator_serratus_infra => 'Shoulder Reach & Turn';

  @override
  String get ex_scap_stabil_90t => 'T-Raise Hold';

  @override
  String get ex_scap_stabil_90w => 'W-Raise Hold';

  @override
  String get ex_scap_stabil_ut_inhibit => 'Shoulder Drop & Squeeze';

  @override
  String get ex_scap_stabil_ut_active => 'Shoulder Shrug & Release';

  @override
  String get ex_scap_retraction => 'Shoulder Blade Squeeze';

  @override
  String get ex_serratus_push_plus_elbow => 'Elbow Scapula Push-Up';

  @override
  String get ex_serratus_push_plus => 'Scapula Push-Up';

  @override
  String get ex_serratus_supine_push_plus_band => 'Lying Scapula Punch (Band)';

  @override
  String get ex_serratus_supine_push_plus => 'Lying Scapula Punch';

  @override
  String get ex_serratus_stand_push_plus_band =>
      'Standing Scapula Punch (Band)';

  @override
  String get ex_prone_ii => 'Lying \'I\' Raise';

  @override
  String get ex_prone_t => 'Lying \'T\' Raise';

  @override
  String get ex_prone_w => 'Lying \'W\' Raise';

  @override
  String get ex_prone_y => 'Lying \'Y\' Raise';

  @override
  String get ex_shoulder_mo_flex => 'Arm Raise (Front)';

  @override
  String get ex_shoulder_mo_abd => 'Arm Raise (Side)';

  @override
  String get ex_shoulder_mo_ir => 'Arm Twist (Internal)';

  @override
  String get ex_shoulder_mo_ext => 'Arm Swing (Back)';

  @override
  String get ex_walking_in_place => 'Marching in Place';

  @override
  String get ex_jump_in_place => 'Jumping in Place';

  @override
  String get ex_jump_front_arm => 'Front Arm Jacks';

  @override
  String get ex_slow_burpee => 'Slow Burpee';

  @override
  String get ex_fly_jack => 'Fly Jacks';

  @override
  String get ex_mountain_climber => 'Mountain Climber';

  @override
  String get ex_high_knee_jack => 'High Knee Jacks';

  @override
  String get ex_fast_feet => 'Fast Feet';

  @override
  String get ex_jumping_jack => 'Jumping Jacks';

  @override
  String get ex_plank_leg_lift => 'Plank Leg Lift';

  @override
  String get ex_plank_full => 'Full Plank';

  @override
  String get ex_lunge_jack => 'Lunge Jacks';

  @override
  String get ex_skater_hops => 'Skater Hops';

  @override
  String get ex_trunk_kick => 'Standing Kick';

  @override
  String get ex_stance_jack => 'Stance Jacks';

  @override
  String get ex_torso_twist => 'Standing Torso Twist';

  @override
  String get ex_torso_stretch => 'Torso Stretch';

  @override
  String get ex_hip_stretch => 'Hip Stretch';

  @override
  String get ex_hamstring_stretch => 'Hamstring Stretch';

  @override
  String get ex_neck_stretch => 'Neck Stretch';

  @override
  String get ex_golf_lunge_trunk_rot => 'Lunge Torso Twist (Golf)';

  @override
  String get ex_golf_band_trunk_rot => 'Band Torso Twist (Golf)';

  @override
  String get ex_golf_holding_band_trunk_rot => 'Static Band Twist';

  @override
  String get ex_golf_swing => 'Golf Swing Practice';

  @override
  String get ex_golf_fwd_move_trunk_rot => 'Forward Step Twist';

  @override
  String get ex_golf_fwd_move_swing => 'Forward Step Swing';

  @override
  String get ex_golf_side_move_trunk_rot => 'Side Step Twist';

  @override
  String get ex_golf_static_trunk_rot => 'Static Torso Twist';

  @override
  String get ex_golf_trunk_rot_stabil => 'Bridge Torso Twist';

  @override
  String get ex_golf_trunk_stabil => 'Bridge Arm Reach';

  @override
  String get ex_golf_foam_trunk_rot => 'Foam Roller Twist';

  @override
  String get ex_supine_head_rot => 'Lying Head Turn';

  @override
  String get ex_supine_ele_chin_rot => 'Lying Head Lift & Turn';

  @override
  String get ex_vmo_strengthen => 'Inner Quad Builder';

  @override
  String get ex_ankle_mobility_seated_dorsi_band => 'Seated Toe Pull (Band)';

  @override
  String get ex_foam_hip_circle => 'Hip Circle (Roller)';

  @override
  String get ex_foam_hip_one_circle => 'One Leg Circle (Roller)';

  @override
  String get ex_heel_goblet_squat => 'Heels Up Goblet Squat';

  @override
  String get ex_calf_stretch_band_pull => 'Calf Stretch (Band)';

  @override
  String get ex_band_foot_rock_paper_scissors_alt => 'Band Toe Games (Alt)';

  @override
  String get ex_hamstring_stand_knee_flex => 'Standing Leg Curl';

  @override
  String get ex_hamstring_prone_knee_flex => 'Lying Leg Curl';

  @override
  String get ex_rest_cardio_running => 'Active Rest (Jogging)';

  @override
  String get ex_jump_soft_landing => 'Soft Landing Jump';

  @override
  String get ex_ces => 'Flat Neck Recommended Exercises';

  @override
  String get ex_cfs => 'Forward Head RecommendedExercises';

  @override
  String get ex_tes => 'Flat Back Recommended Exercises';

  @override
  String get ex_tfs => 'Hunchback Recommended Exercises';

  @override
  String get ex_les => 'Lumbar Arched Back Recommended Exercises';

  @override
  String get ex_lfs => 'Lumbar Round Back Recommended Exercises';

  @override
  String get ex_pat => 'Anterior Pelvic Tilt Recommended Exercises';

  @override
  String get ex_ppt => 'Posterior Pelvic Tilt Recommended Exercises';

  @override
  String get ex_hadds => 'Hip Adduction Recommended Exercises';

  @override
  String get ex_habds => 'Hip Abduction Recommended Exercises';

  @override
  String get ex_kval => 'Knock Knees Recommended Exercises';

  @override
  String get ex_kvar => 'Bow Legs Recommended Exercises';

  @override
  String get ex_ps => 'Flat Foot Recommended Exercises';

  @override
  String get ex_ss => 'High Arch Recommended Exercises';

  @override
  String get dateLabel => 'Date';

  @override
  String get value => 'Value';

  @override
  String get diagnosisName => 'Analysis Name';

  @override
  String get pdfGenerating => 'Generating PDF Report...';

  @override
  String get viewCustomExercise => 'View Recommended Exercises';

  @override
  String get m_biceps_femoris_short => 'Biceps femoris (short head)';

  @override
  String get m_tfl => 'TFL';

  @override
  String get m_lat_gastrocnemius => 'Lateral gastrocnemius';

  @override
  String get m_soleus => 'Soleus';

  @override
  String get m_gluteus_med_max => 'Gluteus medius/maximus';

  @override
  String get m_medial_hamstring => 'Medial hamstring';

  @override
  String get m_gracilis => 'Gracilis';

  @override
  String get m_sartorius => 'Sartorius';

  @override
  String get m_popliteus => 'Popliteus';

  @override
  String get m_biceps_femoris => 'Biceps femoris';

  @override
  String get m_peroneal => 'Peroneal complex';

  @override
  String get m_gluteus_medius => 'Gluteus medius';

  @override
  String get m_tibialis_ant_post => 'Tibialis anterior/posterior';

  @override
  String get m_adductor => 'Adductor complex';

  @override
  String get m_vastus_lateralis => 'Vastus lateralis';

  @override
  String get m_gluteus_maximus => 'Gluteus maximus';

  @override
  String get m_vmo => 'VMO';

  @override
  String get m_gluteus_minimus => 'Gluteus minimus';

  @override
  String get m_piriformis => 'Piriformis';

  @override
  String get m_rectus_abdominis => 'Rectus abdominus';

  @override
  String get m_ext_oblique => 'External oblique';

  @override
  String get m_hip_flexor => 'Hip flexor complex';

  @override
  String get m_gastrocnemius => 'Gastrocnemius';

  @override
  String get m_core_stabilizers => 'Intrinsic core stabilizers';

  @override
  String get m_erector_spinae => 'Erector spinae';

  @override
  String get m_hamstrings => 'Hamstrings';

  @override
  String get m_latissimus_dorsi => 'Latissimus dorsi';

  @override
  String get m_teres_major => 'Teres major';

  @override
  String get m_pectoralis => 'Pectoralis major/minor';

  @override
  String get m_mid_low_trapezius => 'Middle/Lower trapezius';

  @override
  String get m_rhomboids => 'Rhomboids';

  @override
  String get m_rotator_cuff => 'Rotator cuff';

  @override
  String get m_ant_tibialis => 'Anterior tibialis';

  @override
  String get ex_golf_xfactor => 'X-Factor Improvement Exercise';

  @override
  String get ex_golf_thoracic => 'Thoracic Mobility (Shoulder Turn) Exercise';

  @override
  String get ex_golf_pelvic => 'Pelvic Rotation Exercise';

  @override
  String get ex_golf_sway => 'Sway/Slide Correction';

  @override
  String get ex_golf_spine => 'Spine Angle Maintenance Exercise';

  @override
  String get ex_golf_head => 'Head/Cervical Stabilization Exercise';

  @override
  String get ex_golf_lower => 'Lower Body/Knee Stabilization Exercise';

  @override
  String get golfExcellentSwing => 'Excellent Swing!';

  @override
  String get golfPhaseFollowThroughShort => 'Follow\nThrough';

  @override
  String get golfPhaseTakeawayShort => 'Take\nAway';

  @override
  String get golfPhaseBackswingShort => 'Back\nSwing';

  @override
  String get golfPhaseDownswingShort => 'Down\nSwing';

  @override
  String get premiumRequired => 'Premium Required';

  @override
  String get premiumContentDesc =>
      'Subscription is required to use this feature.';

  @override
  String get subscribeNow => 'Subscribe to Unlock All';

  @override
  String get restorePurchase => 'Restore Purchase';

  @override
  String get subscriptionActive => 'You are a Premium User.';

  @override
  String get lockedFeature => 'Locked';

  @override
  String get diyExerciseCreationTitle => 'Create DIY Exercise';

  @override
  String get exerciseTitleLabel => 'Exercise Title';

  @override
  String get exerciseTitleHint => 'Enter your exercise title';

  @override
  String get exerciseDescriptionLabel => 'Description (Voice Guide)';

  @override
  String get exerciseDescriptionHint =>
      'Enter text to be read during exercise.\nEx: Keep your back straight and lower yourself slowly.';

  @override
  String get editExerciseTitle => 'Edit Exercise';

  @override
  String get youtubeLinkLabel => 'YouTube Link (Optional)';

  @override
  String get loadButton => 'Load';

  @override
  String get sttUnavailable => 'Voice recognition unavailable.';

  @override
  String get sttPermissionError =>
      'Voice recognition unavailable or permission denied.';

  @override
  String get voiceInputTooltip => 'Voice Input';

  @override
  String get invalidYoutubeUrl => 'Invalid YouTube link.';

  @override
  String get diyInputError => 'Please enter a title and select a video.';

  @override
  String get diyDefaultDescription => 'Custom exercise description';

  @override
  String get selectVideoPrompt => 'Touch the screen to select a video';

  @override
  String get checkResult => 'Check Result';

  @override
  String get retake => 'Retake';

  @override
  String get photocomplete => 'Complete';

  @override
  String get levelAligned => 'Level Aligned';

  @override
  String get levelNotAligned => 'Level Not Aligned';

  @override
  String get heightLabel => 'Height';

  @override
  String get editLandmarks => 'Edit Landmarks';

  @override
  String get landmarkEditInstructions =>
      'Drag Dot/Text to adjust.\nUse D-Pad to Pan, Buttons to Zoom.';

  @override
  String get selectAnalysisMode => 'Select Analysis Mode';

  @override
  String get analysisModeDesc =>
      'Choose between Dot Correction or Quick Analysis.';

  @override
  String get quickAnalysis => 'Quick Analysis';

  @override
  String get redDotCorrection => 'Red Dot Correction';

  @override
  String get noPoseDetected => 'No pose detected.';

  @override
  String get videoCameraAnalysisError => 'Video analysis error';

  @override
  String get filterEye => 'Eye';

  @override
  String get filterNose => 'Nose';

  @override
  String get filterMouth => 'Mouth';

  @override
  String get filterEar => 'Ear';

  @override
  String get filterFinger => 'Fingers';

  @override
  String get filterUpperBody => 'Upper Body';

  @override
  String get filterLowerBody => 'Lower Body';

  @override
  String get filterLeft => 'Left';

  @override
  String get filterRight => 'Right';

  @override
  String get asymmetry => 'Asymmetry';

  @override
  String get isHigher => 'is higher';

  @override
  String get savedToGallery => 'Saved to gallery';

  @override
  String get descMildCFS =>
      'The head is slightly forward, starting to strain the neck. Good posture habits and stretching are needed.';

  @override
  String get mild => 'Mild';

  @override
  String get levelNotAlignedGallerySkip =>
      'The image was not saved to the gallery because it was not level.';

  @override
  String get psisDescription => 'PSIS';

  @override
  String get asisDescription => 'ASIS';

  @override
  String get addPelvisPoint => 'Add Pelvis Point';

  @override
  String touchLocationMessage(Object point) {
    return 'Touch the location of $point.';
  }

  @override
  String pointSetMessage(Object point) {
    return '$point set.';
  }

  @override
  String touchScreenMessage(Object point) {
    return 'Touch the $point location on the screen.';
  }

  @override
  String get officialYoutube => 'HPE Official YouTube';

  @override
  String get privacyPolicy => 'HPE Privacy Policy';

  @override
  String get termsConditions => 'Terms & Conditions';

  @override
  String get instructionPrecaution7 =>
      '7. Caution: Do NOT press the crop button during landmark adjustment. Positions may shift.';

  @override
  String get actionConfirmStart => 'Confirm & Start';

  @override
  String get actionDoNotShowAgain => 'Do not show again';

  @override
  String get postureTypeTitle => 'Full Body Posture Type (Side)';

  @override
  String get typeSwayBack => 'Sway-Back Posture';

  @override
  String get typeFlatBack => 'Flat-Back Posture';

  @override
  String get typeKyphosisLordosis => 'Round Back-Arched Back Posture';

  @override
  String get typeMilitary => 'Military Type Posture';

  @override
  String get typeNormal => 'Normal Side Alignment';

  @override
  String get descSwayBack =>
      'Pelvis is shifted forward relative to feet, with flattened lumbar and rounded upper back.';

  @override
  String get descFlatBack =>
      'Loss of natural lumbar curve (flat lower back). Reduced shock absorption capability.';

  @override
  String get descKyphosisLordosis =>
      'Exaggerated curves in both upper back (Round back) and lower back (Arched Back).';

  @override
  String get descMilitary =>
      'Chest elevated and lumbar spine hyperextended. High muscle tension in lower back.';

  @override
  String get upperBack => 'Upper Back';

  @override
  String get waist => 'Waist';

  @override
  String get analysisStandards => 'Analysis Standards';

  @override
  String get staticAnalysis => 'Static Posture';

  @override
  String get squatAnalysis => 'Overhead Squat';

  @override
  String get specialAnalysis => 'Special Analysis';

  @override
  String get standardItem => 'Item';

  @override
  String get standardCriteria => 'Criteria';

  @override
  String get standardCondition => 'Condition/Result';

  @override
  String get swayRatio => 'Sway Ratio';

  @override
  String get newVersionAvailable => 'A new version is available';

  @override
  String get updateRequiredMessage =>
      'To ensure better service,\nplease update to the latest version.';

  @override
  String get goToStore => 'Go to Google Play Store';

  @override
  String get tkaNormalTitle => 'Round Back(thoracic)';

  @override
  String get llaNormalTitle => 'Arched Back(Lumbar)';

  @override
  String get ptaNormalTitle => 'Pelvic Tilt';

  @override
  String get kneeAlignmentTitle => 'Knee Alignment';

  @override
  String get ohsaHipFlexionDepth => 'Squat Depth';

  @override
  String get ohsaDepthInsufficient => 'Insufficient Depth';

  @override
  String get ohsaDorsiflexionLeft => 'L Ankle Dorsiflexion';

  @override
  String get ohsaDorsiflexionRight => 'R Ankle Dorsiflexion';

  @override
  String get ohsaDorsiflexionNormal => 'Over 15°';

  @override
  String get ohsaMobilityLacking => 'Limited Mobility';

  @override
  String get ohsaKneeAlignmentLeft => 'L Knee Alignment(front)';

  @override
  String get ohsaKneeAlignmentRight => 'R Knee Alignment(front)';

  @override
  String get ohsaTorsoTibiaDiff => 'Torso-Tibia Parallel Diff';

  @override
  String get ohsaTorsoExcessiveLean => 'Excessive Fwd Lean';

  @override
  String get ohsaWeightShift => 'Asymmetric Weight Shift';

  @override
  String get ohsaWeightShiftLeft => 'Left Shift';

  @override
  String get ohsaWeightShiftRight => 'Right Shift';

  @override
  String get ohsaShoulderFlexion => 'Shoulder bending Angle';

  @override
  String get ohsaArmsFallForward => 'Arms Fall Fwd';

  @override
  String get under10Degrees => 'Under 5°';

  @override
  String get ohsaDetailedMetrics => 'Detailed Metrics (OHSA)';

  @override
  String get statusNotMeasurable => 'N/A';

  @override
  String get desktopServerConnected => 'Server Connected';

  @override
  String get desktopServerDisconnected => 'Server Not Connected';

  @override
  String get desktopServerOn => 'Server On';

  @override
  String get desktopServerOff => 'Server Off';

  @override
  String get desktopServerGuide =>
      'Run: cd server && uvicorn main:app --host 127.0.0.1 --port 8001';

  @override
  String get desktopLoadFileHint =>
      'Click the button on the right panel to load a file';

  @override
  String get desktopAnalyzing => 'Analyzing...';

  @override
  String get desktopAngleMeasurements => 'Angle Measurements';

  @override
  String get desktopViewType => 'View Type';

  @override
  String get desktopFront => 'Front';

  @override
  String get desktopAngle => 'Angle';

  @override
  String get desktopValue => 'Value';

  @override
  String get desktopHowToUse => 'How to use';

  @override
  String get desktopHowToUseStep1 => '1. Select an image file (right panel)';

  @override
  String get desktopHowToUseStep2 =>
      '2. Click \'Start Analysis\' to detect pose';

  @override
  String get desktopHowToUseStep3 => '3. Drag landmarks to correct positions';

  @override
  String get desktopHowToUseStep4 => '4. Angles are recalculated in real-time';

  @override
  String get ok => 'OK';

  @override
  String get keyframeGenerationFailed => 'Keyframe Generation Warning';

  @override
  String get keyframeGenerationFailedMessage =>
      'Some keyframe images could not be generated properly.';

  @override
  String get licenseLoginButton => 'Login';

  @override
  String get licenseSignupButton => 'Sign Up';

  @override
  String get licenseName => 'Name';

  @override
  String get licenseEmail => 'Email';

  @override
  String get licensePassword => 'Password';

  @override
  String get licenseConfirmPassword => 'Confirm Password';

  @override
  String get licenseNameRequired => 'Please enter your name.';

  @override
  String get licenseEmailRequired => 'Please enter your email.';

  @override
  String get licenseEmailInvalid => 'Please enter a valid email.';

  @override
  String get licensePasswordRequired => 'Please enter your password.';

  @override
  String get licensePasswordTooShort =>
      'Password must be at least 6 characters.';

  @override
  String get licensePasswordMismatch => 'Passwords do not match.';

  @override
  String get licenseNoAccount => 'Don\'t have an account?';

  @override
  String get licenseHasAccount => 'Already have an account?';

  @override
  String get licenseForgotPassword => 'Forgot password?';

  @override
  String get licenseResetDescription =>
      'Enter your email and we\'ll send you a password reset link.';

  @override
  String get licenseResetButton => 'Send Reset Link';

  @override
  String get licenseResetSent => 'Password reset email has been sent.';

  @override
  String get licenseInvalidCredentials => 'Invalid email or password.';

  @override
  String get licenseEmailExists => 'This email is already registered.';

  @override
  String get licenseNetworkError => 'Please check your network connection.';

  @override
  String get licenseAccountDisabled =>
      'Account is disabled. Please contact support.';

  @override
  String get licenseServerError => 'Server error. Please try again later.';

  @override
  String get licenseUnknownError => 'An unknown error occurred.';

  @override
  String get licenseTrialActive => 'Free Trial';

  @override
  String get licenseActive => 'License Active';

  @override
  String get licenseDaysLeft => ' days left';

  @override
  String get licensePlan => 'Plan';

  @override
  String get licenseManage => 'Manage Subscription';

  @override
  String get licenseLogout => 'Logout';

  @override
  String get licenseLogoutConfirm =>
      'Are you sure you want to logout? You will need to login again to use the app.';
}
