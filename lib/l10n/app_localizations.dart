import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('zh')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'HPE'**
  String get appTitle;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @korean.
  ///
  /// In en, this message translates to:
  /// **'한국어'**
  String get korean;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @chinese.
  ///
  /// In en, this message translates to:
  /// **'中文'**
  String get chinese;

  /// No description provided for @japanese.
  ///
  /// In en, this message translates to:
  /// **'日本語'**
  String get japanese;

  /// No description provided for @french.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get french;

  /// No description provided for @italian.
  ///
  /// In en, this message translates to:
  /// **'italiano'**
  String get italian;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get arabic;

  /// No description provided for @hindi.
  ///
  /// In en, this message translates to:
  /// **'हिन्दी'**
  String get hindi;

  /// No description provided for @german.
  ///
  /// In en, this message translates to:
  /// **'das Deutsche'**
  String get german;

  /// No description provided for @spanish.
  ///
  /// In en, this message translates to:
  /// **'el español'**
  String get spanish;

  /// No description provided for @headNeck.
  ///
  /// In en, this message translates to:
  /// **'Head & Neck'**
  String get headNeck;

  /// No description provided for @pelvisLeg.
  ///
  /// In en, this message translates to:
  /// **'Pelvis & Leg'**
  String get pelvisLeg;

  /// No description provided for @scoliosis.
  ///
  /// In en, this message translates to:
  /// **'Physical Balance'**
  String get scoliosis;

  /// No description provided for @movement.
  ///
  /// In en, this message translates to:
  /// **'Movement'**
  String get movement;

  /// No description provided for @advice.
  ///
  /// In en, this message translates to:
  /// **'Advice'**
  String get advice;

  /// No description provided for @webTitle.
  ///
  /// In en, this message translates to:
  /// **'AI-Powered Posture & Body Analysis'**
  String get webTitle;

  /// No description provided for @webSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Analyze forward head posture, Physical Balance, and Walking patterns precisely using ML Kit and get personalized exercise recommandations.'**
  String get webSubtitle;

  /// No description provided for @downloadOnAndroid.
  ///
  /// In en, this message translates to:
  /// **'Get it on Google Play'**
  String get downloadOnAndroid;

  /// No description provided for @downloadOnIOS.
  ///
  /// In en, this message translates to:
  /// **'Download on the App Store'**
  String get downloadOnIOS;

  /// No description provided for @featureGait.
  ///
  /// In en, this message translates to:
  /// **'Walking Analysis'**
  String get featureGait;

  /// No description provided for @featureGolf.
  ///
  /// In en, this message translates to:
  /// **'Golf Swing Analysis'**
  String get featureGolf;

  /// No description provided for @footerCopyright.
  ///
  /// In en, this message translates to:
  /// **'© 2025 AxisCompany. All rights reserved.'**
  String get footerCopyright;

  /// No description provided for @reportListTitleFormat.
  ///
  /// In en, this message translates to:
  /// **'{name}({gender}) {analysisType}, {date}'**
  String reportListTitleFormat(
      String name, String gender, String analysisType, String date);

  /// No description provided for @reportListItemTitle.
  ///
  /// In en, this message translates to:
  /// **'{name} ({gender})'**
  String reportListItemTitle(String name, String gender);

  /// No description provided for @reportListItemSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{analysisType} | {date}'**
  String reportListItemSubtitle(String analysisType, String date);

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @errorUnsupportedAnalysisType.
  ///
  /// In en, this message translates to:
  /// **'Cannot open result screen for type \'{type}\'.'**
  String errorUnsupportedAnalysisType(String type);

  /// Tooltip for save button
  ///
  /// In en, this message translates to:
  /// **'Save to Device'**
  String get saveToDevice;

  /// Message shown when PDF is saved successfully
  ///
  /// In en, this message translates to:
  /// **'PDF Saved:\n{path}'**
  String pdfSaved(String path);

  /// Message shown when PDF save fails
  ///
  /// In en, this message translates to:
  /// **'PDF Save Failed: {error}'**
  String pdfSaveFailed(String error);

  /// No description provided for @labelName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get labelName;

  /// No description provided for @labelGender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get labelGender;

  /// No description provided for @labelAnalysisType.
  ///
  /// In en, this message translates to:
  /// **'Analysis'**
  String get labelAnalysisType;

  /// No description provided for @labelDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get labelDate;

  /// No description provided for @golfAnalysisTitle.
  ///
  /// In en, this message translates to:
  /// **'Golf Analysis'**
  String get golfAnalysisTitle;

  /// No description provided for @postureAnalysisTitle.
  ///
  /// In en, this message translates to:
  /// **'Posture Analysis'**
  String get postureAnalysisTitle;

  /// No description provided for @genderMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get genderMale;

  /// No description provided for @genderFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get genderFemale;

  /// No description provided for @postureAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Posture Analysis'**
  String get postureAnalysis;

  /// No description provided for @headAndNeck.
  ///
  /// In en, this message translates to:
  /// **'Neck Balance Analysis'**
  String get headAndNeck;

  /// No description provided for @pelvisAndLegs.
  ///
  /// In en, this message translates to:
  /// **'Legs Balance Analysis'**
  String get pelvisAndLegs;

  /// No description provided for @scoliosisAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Physical Balance Analysis'**
  String get scoliosisAnalysis;

  /// No description provided for @overheadSquat.
  ///
  /// In en, this message translates to:
  /// **'Overhead Squat Analysis'**
  String get overheadSquat;

  /// No description provided for @slrTest.
  ///
  /// In en, this message translates to:
  /// **'Leg Raise Flexibility Analysis'**
  String get slrTest;

  /// No description provided for @slsAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Single Leg Stance (SLS) Analysis'**
  String get slsAnalysis;

  /// No description provided for @movementAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Movement Analysis'**
  String get movementAnalysis;

  /// No description provided for @gaitAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Walking Analysis'**
  String get gaitAnalysis;

  /// No description provided for @analysisHipleg.
  ///
  /// In en, this message translates to:
  /// **'Leg Balance Analysis'**
  String get analysisHipleg;

  /// No description provided for @analysisPosture.
  ///
  /// In en, this message translates to:
  /// **'Posture Balance Analysis'**
  String get analysisPosture;

  /// No description provided for @analysisHeadNeck.
  ///
  /// In en, this message translates to:
  /// **'Neck Balance Analysis'**
  String get analysisHeadNeck;

  /// No description provided for @analysisSpine.
  ///
  /// In en, this message translates to:
  /// **'Spine & Pelvis Analysis'**
  String get analysisSpine;

  /// No description provided for @analysisScoliosis.
  ///
  /// In en, this message translates to:
  /// **'Physical Balance Analysis'**
  String get analysisScoliosis;

  /// No description provided for @analysisOverheadSquat.
  ///
  /// In en, this message translates to:
  /// **'Overhead Squat Analysis'**
  String get analysisOverheadSquat;

  /// No description provided for @analysisMovement.
  ///
  /// In en, this message translates to:
  /// **'Movement Analysis'**
  String get analysisMovement;

  /// No description provided for @analysisGait.
  ///
  /// In en, this message translates to:
  /// **'Walking Analysis'**
  String get analysisGait;

  /// No description provided for @analysisGolf.
  ///
  /// In en, this message translates to:
  /// **'Golf Analysis'**
  String get analysisGolf;

  /// No description provided for @exercise.
  ///
  /// In en, this message translates to:
  /// **'Exercise'**
  String get exercise;

  /// No description provided for @exerciseAdvice.
  ///
  /// In en, this message translates to:
  /// **'Customized Routine'**
  String get exerciseAdvice;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @restcount.
  ///
  /// In en, this message translates to:
  /// **'Rest Count'**
  String get restcount;

  /// No description provided for @exercisecount.
  ///
  /// In en, this message translates to:
  /// **'Excercise Count'**
  String get exercisecount;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'title'**
  String get title;

  /// No description provided for @report.
  ///
  /// In en, this message translates to:
  /// **'Result Report'**
  String get report;

  /// No description provided for @counseling.
  ///
  /// In en, this message translates to:
  /// **'Counseling'**
  String get counseling;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @reportScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Result Report'**
  String get reportScreenTitle;

  /// No description provided for @counselingScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Send Counseling'**
  String get counselingScreenTitle;

  /// No description provided for @settingsScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsScreenTitle;

  /// No description provided for @updateScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updateScreenTitle;

  /// No description provided for @deviceSettings.
  ///
  /// In en, this message translates to:
  /// **'Device Settings'**
  String get deviceSettings;

  /// No description provided for @measurementManual.
  ///
  /// In en, this message translates to:
  /// **'Measurement Manual'**
  String get measurementManual;

  /// No description provided for @appInformation.
  ///
  /// In en, this message translates to:
  /// **'Precautions & App Info'**
  String get appInformation;

  /// No description provided for @deleteReport.
  ///
  /// In en, this message translates to:
  /// **'Delete Report'**
  String get deleteReport;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @deleteSelectedItems.
  ///
  /// In en, this message translates to:
  /// **'Delete Selected'**
  String get deleteSelectedItems;

  /// No description provided for @deleteConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Confirm Deletion'**
  String get deleteConfirmation;

  /// No description provided for @deleteConfirmationMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {count} report(s)?'**
  String deleteConfirmationMessage(int count);

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @reportsDeleted.
  ///
  /// In en, this message translates to:
  /// **'{count} report(s) have been deleted.'**
  String reportsDeleted(int count);

  /// No description provided for @noSavedReports.
  ///
  /// In en, this message translates to:
  /// **'No saved reports.'**
  String get noSavedReports;

  /// No description provided for @errorOccurred.
  ///
  /// In en, this message translates to:
  /// **'An error occurred: {error}'**
  String errorOccurred(String error);

  /// No description provided for @pdfOpenError.
  ///
  /// In en, this message translates to:
  /// **'Could not open Result viewer: {message}'**
  String pdfOpenError(String message);

  /// No description provided for @pdfNotFoundError.
  ///
  /// In en, this message translates to:
  /// **'Result file not found. It may have been deleted.'**
  String get pdfNotFoundError;

  /// No description provided for @enterInquiryTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the title of your inquiry.'**
  String get enterInquiryTitle;

  /// No description provided for @content.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get content;

  /// No description provided for @enterInquiryContent.
  ///
  /// In en, this message translates to:
  /// **'Enter the details of your inquiry.'**
  String get enterInquiryContent;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @fillAllFields.
  ///
  /// In en, this message translates to:
  /// **'Please fill in both the title and content.'**
  String get fillAllFields;

  /// No description provided for @emailAppError.
  ///
  /// In en, this message translates to:
  /// **'Could not open the email app. Please check if an email app is installed on your device.'**
  String get emailAppError;

  /// No description provided for @latestVersion.
  ///
  /// In en, this message translates to:
  /// **'You are on the latest version'**
  String get latestVersion;

  /// No description provided for @currentVersion.
  ///
  /// In en, this message translates to:
  /// **'Current Version: {version}'**
  String currentVersion(String version);

  /// No description provided for @whatsNew.
  ///
  /// In en, this message translates to:
  /// **'What\'s New'**
  String get whatsNew;

  /// No description provided for @releaseDate.
  ///
  /// In en, this message translates to:
  /// **'v1.0.0 (23/01/2026)'**
  String get releaseDate;

  /// No description provided for @releaseNotes.
  ///
  /// In en, this message translates to:
  /// **'- The official service has been launched.\n- The next update will add posture improvement exercises for elbows, hands, and feet.'**
  String get releaseNotes;

  /// No description provided for @selectVideo.
  ///
  /// In en, this message translates to:
  /// **'Select Video'**
  String get selectVideo;

  /// No description provided for @takeVideoWithCamera.
  ///
  /// In en, this message translates to:
  /// **'Take video with camera'**
  String get takeVideoWithCamera;

  /// No description provided for @selectVideoFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Select video from gallery'**
  String get selectVideoFromGallery;

  /// No description provided for @videoAnalysisFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not analyze pose in the video.'**
  String get videoAnalysisFailed;

  /// No description provided for @videoAnalysisError.
  ///
  /// In en, this message translates to:
  /// **'Video analysis error: {error}'**
  String videoAnalysisError(String error);

  /// No description provided for @pleaseAnalyzeAtLeastOneVideo.
  ///
  /// In en, this message translates to:
  /// **'Please analyze at least one video.'**
  String get pleaseAnalyzeAtLeastOneVideo;

  /// No description provided for @reportInfoInputTitle.
  ///
  /// In en, this message translates to:
  /// **'Report Information'**
  String get reportInfoInputTitle;

  /// No description provided for @nameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nameLabel;

  /// No description provided for @pleaseEnterName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name.'**
  String get pleaseEnterName;

  /// No description provided for @sexLabel.
  ///
  /// In en, this message translates to:
  /// **'Sex'**
  String get sexLabel;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @createPdf.
  ///
  /// In en, this message translates to:
  /// **'Create Result'**
  String get createPdf;

  /// No description provided for @pdfCreationError.
  ///
  /// In en, this message translates to:
  /// **'Result creation failed: {error}'**
  String pdfCreationError(String error);

  /// No description provided for @touchToSelectVideo.
  ///
  /// In en, this message translates to:
  /// **'Touch the screen to select a video'**
  String get touchToSelectVideo;

  /// No description provided for @touchToSelectGaitVideo.
  ///
  /// In en, this message translates to:
  /// **'Touch the screen to select a Walking video'**
  String get touchToSelectGaitVideo;

  /// No description provided for @editAndAnalyzeImage.
  ///
  /// In en, this message translates to:
  /// **'Edit & Analyze Image'**
  String get editAndAnalyzeImage;

  /// No description provided for @complete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get complete;

  /// No description provided for @cropImage.
  ///
  /// In en, this message translates to:
  /// **'Crop Image'**
  String get cropImage;

  /// No description provided for @faceNotFound.
  ///
  /// In en, this message translates to:
  /// **'Could not find a face.'**
  String get faceNotFound;

  /// No description provided for @poseNotFound.
  ///
  /// In en, this message translates to:
  /// **'Could not recognize a pose.'**
  String get poseNotFound;

  /// No description provided for @analysisDiagnosisResult.
  ///
  /// In en, this message translates to:
  /// **'Analysis Result'**
  String get analysisDiagnosisResult;

  /// No description provided for @allAnglesNormal.
  ///
  /// In en, this message translates to:
  /// **'All body angles are within the normal range.'**
  String get allAnglesNormal;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @crop.
  ///
  /// In en, this message translates to:
  /// **'Crop'**
  String get crop;

  /// No description provided for @removeBackground.
  ///
  /// In en, this message translates to:
  /// **'Remove BG'**
  String get removeBackground;

  /// No description provided for @blurFace.
  ///
  /// In en, this message translates to:
  /// **'Blur Face'**
  String get blurFace;

  /// No description provided for @startAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Analyze'**
  String get startAnalysis;

  /// No description provided for @pdfViewerError.
  ///
  /// In en, this message translates to:
  /// **'Could not open Result viewer: {message}'**
  String pdfViewerError(String message);

  /// No description provided for @cameraErrorPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo capture failed: {error}'**
  String cameraErrorPhoto(String error);

  /// No description provided for @cameraErrorVideoStart.
  ///
  /// In en, this message translates to:
  /// **'Failed to start video recording: {error}'**
  String cameraErrorVideoStart(String error);

  /// No description provided for @cameraErrorVideoStop.
  ///
  /// In en, this message translates to:
  /// **'Video save failed: {error}'**
  String cameraErrorVideoStop(String error);

  /// No description provided for @levelCorrect.
  ///
  /// In en, this message translates to:
  /// **'Level is correct'**
  String get levelCorrect;

  /// No description provided for @recording.
  ///
  /// In en, this message translates to:
  /// **'REC'**
  String get recording;

  /// No description provided for @pleaseCompleteAllAnalyses.
  ///
  /// In en, this message translates to:
  /// **'Please complete all posture analyses.'**
  String get pleaseCompleteAllAnalyses;

  /// No description provided for @selectImage.
  ///
  /// In en, this message translates to:
  /// **'Select Image'**
  String get selectImage;

  /// No description provided for @takePhotoWithCamera.
  ///
  /// In en, this message translates to:
  /// **'Take a photo with camera'**
  String get takePhotoWithCamera;

  /// No description provided for @selectFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Select from gallery'**
  String get selectFromGallery;

  /// No description provided for @touchToStart.
  ///
  /// In en, this message translates to:
  /// **'Touch the screen'**
  String get touchToStart;

  /// No description provided for @recommendedExercises.
  ///
  /// In en, this message translates to:
  /// **'Exercises'**
  String get recommendedExercises;

  /// No description provided for @completeAnalysisForRecommendations.
  ///
  /// In en, this message translates to:
  /// **'Please complete a posture analysis first.\nCustomized exercises will be recommended based on the results.'**
  String get completeAnalysisForRecommendations;

  /// No description provided for @cfsLabel.
  ///
  /// In en, this message translates to:
  /// **'Forward Head'**
  String get cfsLabel;

  /// No description provided for @cesLabel.
  ///
  /// In en, this message translates to:
  /// **'Flat Neck'**
  String get cesLabel;

  /// No description provided for @crsLabel.
  ///
  /// In en, this message translates to:
  /// **'Cervical rotation'**
  String get crsLabel;

  /// No description provided for @tfsLabel.
  ///
  /// In en, this message translates to:
  /// **'Round Back'**
  String get tfsLabel;

  /// No description provided for @tesLabel.
  ///
  /// In en, this message translates to:
  /// **'Flat Back (T)'**
  String get tesLabel;

  /// No description provided for @lfsLabel.
  ///
  /// In en, this message translates to:
  /// **'Flat Back (L)'**
  String get lfsLabel;

  /// No description provided for @lesLabel.
  ///
  /// In en, this message translates to:
  /// **'Arched Back(Lumbar)'**
  String get lesLabel;

  /// No description provided for @lumbarDisc.
  ///
  /// In en, this message translates to:
  /// **'Lower Back Sensitivity'**
  String get lumbarDisc;

  /// No description provided for @patLabel.
  ///
  /// In en, this message translates to:
  /// **'Ant. Pelvic Tilt'**
  String get patLabel;

  /// No description provided for @pptLabel.
  ///
  /// In en, this message translates to:
  /// **'Post. Pelvic Tilt'**
  String get pptLabel;

  /// No description provided for @kvalLabel.
  ///
  /// In en, this message translates to:
  /// **'Knock Knees'**
  String get kvalLabel;

  /// No description provided for @kvarLabel.
  ///
  /// In en, this message translates to:
  /// **'Bow Legs'**
  String get kvarLabel;

  /// No description provided for @kneepain.
  ///
  /// In en, this message translates to:
  /// **'Knee Pain'**
  String get kneepain;

  /// No description provided for @psLabel.
  ///
  /// In en, this message translates to:
  /// **'Pronation'**
  String get psLabel;

  /// No description provided for @ssLabel.
  ///
  /// In en, this message translates to:
  /// **'Supination'**
  String get ssLabel;

  /// No description provided for @idsLabel.
  ///
  /// In en, this message translates to:
  /// **'IDS'**
  String get idsLabel;

  /// No description provided for @habdsLabel.
  ///
  /// In en, this message translates to:
  /// **'Hip Abduction Pattern'**
  String get habdsLabel;

  /// No description provided for @haddsLabel.
  ///
  /// In en, this message translates to:
  /// **'Hip Adduction Pattern'**
  String get haddsLabel;

  /// No description provided for @sisLabel.
  ///
  /// In en, this message translates to:
  /// **'Pinching'**
  String get sisLabel;

  /// No description provided for @mypage.
  ///
  /// In en, this message translates to:
  /// **'Mypage'**
  String get mypage;

  /// No description provided for @mypageExerciseTitle.
  ///
  /// In en, this message translates to:
  /// **'Save Routine'**
  String get mypageExerciseTitle;

  /// No description provided for @addExercisePrompt.
  ///
  /// In en, this message translates to:
  /// **'Please add the option to save regular workouts.'**
  String get addExercisePrompt;

  /// No description provided for @searchExerciseHint.
  ///
  /// In en, this message translates to:
  /// **'Search exercises...'**
  String get searchExerciseHint;

  /// No description provided for @exerciseAlreadyAdded.
  ///
  /// In en, this message translates to:
  /// **'Exercise already added.'**
  String get exerciseAlreadyAdded;

  /// No description provided for @appSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'App Settings'**
  String get appSettingsTitle;

  /// No description provided for @autoNavigateSettingTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-navigate to next exercise upon completion'**
  String get autoNavigateSettingTitle;

  /// No description provided for @autoNavigateEnabledSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Automatically moves to the next exercise upon completion.'**
  String get autoNavigateEnabledSubtitle;

  /// No description provided for @autoNavigateDisabledSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Press the \"Next Stage\" button to move manually after completion.'**
  String get autoNavigateDisabledSubtitle;

  /// No description provided for @nextStageButton.
  ///
  /// In en, this message translates to:
  /// **'Next Stage'**
  String get nextStageButton;

  /// No description provided for @allExercisesCompleted.
  ///
  /// In en, this message translates to:
  /// **'exercises completed!'**
  String get allExercisesCompleted;

  /// No description provided for @stopExercise.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stopExercise;

  /// No description provided for @consultation.
  ///
  /// In en, this message translates to:
  /// **'Consultation'**
  String get consultation;

  /// No description provided for @analyzingMessage.
  ///
  /// In en, this message translates to:
  /// **'Analyzing... This may take about 1 minute'**
  String get analyzingMessage;

  /// No description provided for @instructionTitle.
  ///
  /// In en, this message translates to:
  /// **'\"Human Position Evaluation\" App User Guide'**
  String get instructionTitle;

  /// No description provided for @instructionIntro.
  ///
  /// In en, this message translates to:
  /// **'Thank you for using the Human Position Evaluation app.\n\nOur app is a smart posture analysis solution that utilizes the latest Artificial Intelligence (AI) technology to precisely analyze your posture and help you regain healthy body balance. Through simple analysis starting with just one smartphone photo without complex equipment, intuitively understand your body\'s imbalances and even get personalized exercise advice.'**
  String get instructionIntro;

  /// No description provided for @instructionFeaturesTitle.
  ///
  /// In en, this message translates to:
  /// **'Introduction to Main Features'**
  String get instructionFeaturesTitle;

  /// No description provided for @instructionFeaturesIntro.
  ///
  /// In en, this message translates to:
  /// **'Our app provides detailed analysis functions tailored to the diverse needs of users.'**
  String get instructionFeaturesIntro;

  /// No description provided for @instructionFeaturePosture.
  ///
  /// In en, this message translates to:
  /// **'* Posture Balance Analysis: Comprehensively analyzes the balance of the entire body from head to toe, including front, side, and back views.'**
  String get instructionFeaturePosture;

  /// No description provided for @instructionFeatureHeadNeck.
  ///
  /// In en, this message translates to:
  /// **'* Neck Balance Analysis: Focuses on analyzing common cervical alignment issues in modern people, such as forward head posture and flat neck.'**
  String get instructionFeatureHeadNeck;

  /// No description provided for @instructionFeaturePelvisLegs.
  ///
  /// In en, this message translates to:
  /// **'* Legs Balance Analysis: Analyses lower body imbalances, including pelvic tilt and leg alignment (bow legs/knock knees).'**
  String get instructionFeaturePelvisLegs;

  /// No description provided for @instructionFeatureScoliosis.
  ///
  /// In en, this message translates to:
  /// **'* Physical Balance Analysis: Provides a simple screening test to check the left-right balance and alignment of the spine through simple movements.'**
  String get instructionFeatureScoliosis;

  /// No description provided for @instructionFeatureReport.
  ///
  /// In en, this message translates to:
  /// **'* Result Report: All analysis results are provided as Result files containing detailed explanations and measurements, allowing you to review and track changes anytime.'**
  String get instructionFeatureReport;

  /// No description provided for @instructionFeatureAdvice.
  ///
  /// In en, this message translates to:
  /// **'* Exercise Advice: Recommends customized exercise guides essential for the user based on the analysis results.'**
  String get instructionFeatureAdvice;

  /// No description provided for @instructionHowToUseTitle.
  ///
  /// In en, this message translates to:
  /// **'How to Use the App (Step-by-Step Guide)'**
  String get instructionHowToUseTitle;

  /// No description provided for @instructionStep1Title.
  ///
  /// In en, this message translates to:
  /// **'1. Select Analysis Menu'**
  String get instructionStep1Title;

  /// No description provided for @instructionStep1Desc.
  ///
  /// In en, this message translates to:
  /// **'Select the area you want to analyze (e.g., \'Posture Analysis\') from the home screen.'**
  String get instructionStep1Desc;

  /// No description provided for @instructionStep2Title.
  ///
  /// In en, this message translates to:
  /// **'2. Prepare for Shooting & Select Photo'**
  String get instructionStep2Title;

  /// No description provided for @instructionStep2Desc.
  ///
  /// In en, this message translates to:
  /// **'Touch the camera icon in the center of the screen and choose either `Take a photo with camera` or `Select from gallery`. For accurate analysis, please refer to the shooting guide on the \'Precautions\' page below.'**
  String get instructionStep2Desc;

  /// No description provided for @instructionStep3Title.
  ///
  /// In en, this message translates to:
  /// **'3. Edit Image (Optional)'**
  String get instructionStep3Title;

  /// No description provided for @instructionStep3Desc.
  ///
  /// In en, this message translates to:
  /// **'Once the captured photo appears on the screen, you can use the tool bar on the right to edit the image. Use the `Crop` tool to ensure the entire body is included, and use the `Remove BG`, `Blur Face` features as needed.'**
  String get instructionStep3Desc;

  /// No description provided for @instructionStep4Title.
  ///
  /// In en, this message translates to:
  /// **'4. Run Analysis & Check Results'**
  String get instructionStep4Title;

  /// No description provided for @instructionStep4Desc.
  ///
  /// In en, this message translates to:
  /// **'Press the `Analyze` (magic wand icon) button, and the AI will analyze your posture shortly. Once the analysis is complete, the Analysis results will be displayed in a pop-up.'**
  String get instructionStep4Desc;

  /// No description provided for @instructionStep5Title.
  ///
  /// In en, this message translates to:
  /// **'5. Generate Result Report'**
  String get instructionStep5Title;

  /// No description provided for @instructionStep5Desc.
  ///
  /// In en, this message translates to:
  /// **'After completing all the shots for the analysis menu (e.g., front, back, side), the `Result Logo` button at the bottom will be enabled. Press the button to view and save a detailed report containing all measurements and Analysis results.'**
  String get instructionStep5Desc;

  /// No description provided for @instructionPrecautionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Precautions for Accurate Analysis'**
  String get instructionPrecautionsTitle;

  /// No description provided for @instructionPrecautionsIntro.
  ///
  /// In en, this message translates to:
  /// **'The accuracy of AI analysis is greatly affected by the quality of the photo. Please follow the guide below for the best results.'**
  String get instructionPrecautionsIntro;

  /// No description provided for @instructionPrecautionsClothing.
  ///
  /// In en, this message translates to:
  /// **'1. Clothing: Wear tight-fitting clothes that clearly show your body lines. Loose clothing can obscure joint positions and reduce analysis accuracy.'**
  String get instructionPrecautionsClothing;

  /// No description provided for @instructionPrecautionsBackground.
  ///
  /// In en, this message translates to:
  /// **'2. Background: It is best to shoot against a plain, light-colored wall without objects or patterns.'**
  String get instructionPrecautionsBackground;

  /// No description provided for @instructionPrecautionsLighting.
  ///
  /// In en, this message translates to:
  /// **'3. Lighting: Shoot in a bright, evenly lit environment to avoid shadows covering the entire body.'**
  String get instructionPrecautionsLighting;

  /// No description provided for @instructionPrecautionsPose.
  ///
  /// In en, this message translates to:
  /// **'4. Posture: Do not consciously try to hold a correct posture; stand in your most comfortable and natural state.'**
  String get instructionPrecautionsPose;

  /// No description provided for @instructionPrecautionsAngle.
  ///
  /// In en, this message translates to:
  /// **'5. Angle: Align the camera with the center height of your body. Ensure your body is not twisted for front/back shots, and maintain a precise 90° angle between the camera and your body for side shots.'**
  String get instructionPrecautionsAngle;

  /// No description provided for @instructionPrecautionsFullBody.
  ///
  /// In en, this message translates to:
  /// **'6. Full Body Shot: Your entire body, from the top of your head to your toes, must be included within the photo frame.'**
  String get instructionPrecautionsFullBody;

  /// No description provided for @instructionDisclaimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Important Precautions and Disclaimer'**
  String get instructionDisclaimerTitle;

  /// No description provided for @instructionDisclaimerMedicalTitle.
  ///
  /// In en, this message translates to:
  /// **'1. Medical Limitations'**
  String get instructionDisclaimerMedicalTitle;

  /// No description provided for @instructionDisclaimerMedical1.
  ///
  /// In en, this message translates to:
  /// **'* This app is an **auxiliary wellness tool** for health management and is not a medical device.'**
  String get instructionDisclaimerMedical1;

  /// No description provided for @instructionDisclaimerMedical2.
  ///
  /// In en, this message translates to:
  /// **'* The analysis results and information provided by the app are for reference only and cannot replace professional medical advice.'**
  String get instructionDisclaimerMedical2;

  /// No description provided for @instructionDisclaimerMedical3.
  ///
  /// In en, this message translates to:
  /// **'• For a more detailed assessment, we recommend consulting a professional.'**
  String get instructionDisclaimerMedical3;

  /// No description provided for @instructionDisclaimerTechnicalTitle.
  ///
  /// In en, this message translates to:
  /// **'2. Technical Limitations'**
  String get instructionDisclaimerTechnicalTitle;

  /// No description provided for @instructionDisclaimerTechnical1.
  ///
  /// In en, this message translates to:
  /// **'* Analysis results are based on AI pose estimation technology, and accuracy can be affected by shooting conditions (lighting, background, clothing), camera angle, etc.'**
  String get instructionDisclaimerTechnical1;

  /// No description provided for @instructionDisclaimerTechnical2.
  ///
  /// In en, this message translates to:
  /// **'* There may be a slight margin of error in the calculated angles.'**
  String get instructionDisclaimerTechnical2;

  /// No description provided for @instructionDisclaimerExerciseTitle.
  ///
  /// In en, this message translates to:
  /// **'3. Precautions During Exercise'**
  String get instructionDisclaimerExerciseTitle;

  /// No description provided for @instructionDisclaimerExercise1.
  ///
  /// In en, this message translates to:
  /// **'* Recommended exercises are general guidelines and their effectiveness may vary depending on individual physical conditions.'**
  String get instructionDisclaimerExercise1;

  /// No description provided for @instructionDisclaimerExercise2.
  ///
  /// In en, this message translates to:
  /// **'* If you feel pain or discomfort during exercise, stop immediately and seek professional advice.'**
  String get instructionDisclaimerExercise2;

  /// No description provided for @instructionDisclaimerSupportTitle.
  ///
  /// In en, this message translates to:
  /// **'4. Inquiries and Support'**
  String get instructionDisclaimerSupportTitle;

  /// No description provided for @instructionDisclaimerSupportDesc.
  ///
  /// In en, this message translates to:
  /// **'If you have any questions while using the app or need professional advice, please use the **`Counseling`** feature in the bottom menu to send your inquiry.'**
  String get instructionDisclaimerSupportDesc;

  /// No description provided for @instructionOutro.
  ///
  /// In en, this message translates to:
  /// **'We hope you find a healthy posture with our Human Position Evaluation app.'**
  String get instructionOutro;

  /// No description provided for @measurementManualContent.
  ///
  /// In en, this message translates to:
  /// **'## 1. Static Posture Analysis (Body Alignment)\n\n<Horizontal Balance>\n- Lip Balance (NMA) : Check for facial symmetry and tilt\n- Eye Level : Horizontal balance between eyes (Head tilt check)\n- Ear Level : Level check between ears (Neck alignment)\n- Shoulder Level : Check for uneven shoulder heights\n- Hip Level : Pelvic balance check (Leg length difference/Pelvic tilt)\n- Knee Level : Horizontal alignment of knee centers\n- Ankle Level : Horizontal alignment of ankles\n\n<Vertical Alignment>\n- Heel Angle (AHA) : Vertical alignment of the heel (Pronation/Supination check)\n- Head Tilt (HNA) : Head alignment relative to the center line\n\n<Joint Angles & Alignment>\n- Carrying Angle (WESA) : Natural angle of the arm at the elbow\n- Shoulder-Hip Alignment (ESHA) : Upper body posture line\n- Torso Lean (SHKA) : Side view upper body inclination\n- Leg Alignment (KVA) : Knee alignment check (Bow-leg/Knock-knee patterns)\n- Q-angle : Pelvis-Knee-Shin angle (Knee stability indicator)\n- Ankle Angle (KAFA) : Foot alignment relative to the knee\n\n<Side Profile (Spinal Curves)>\n- Forward Head (CVA) : \'Text Neck\' check (Head position relative to shoulders)\n- Neck Curve (C-Curve) : Natural curve of the neck (Check for Flat Neck)\n- Upper Back Curve (Thoracic) : Rounding of the upper back (Hunchback check)\n- Lower Back Curve (Lumbar) : Curve of the lower back (Sway Back/Flat Back)\n- Pelvic Tilt (PTA) : Anterior (Forward) or Posterior (Backward) tilt of the pelvis\n\n<Physical Balance Screening>\n- Physical Balance : Estimated by comparing Left/Right side body angles\n\n---\n\n## 2. Walking Analysis (Walking Pattern)\n\n<Key Walking Phases>\n- Heel Contact : How the heel lands (Shock absorption)\n- Mid Stance : Stability while balancing on one leg\n- Push Off : Using the toes to propel forward\n- Leg Swing : Movement of the leg through the air\n\n<Performance Indicators>\n- Foot Direction (FPA) : In-toeing (pigeon-toed) or Out-toeing (duck-footed)\n- Step Length : Distance of a single step\n- Stride Length : Distance of a full Walking cycle (Right + Left)\n- Walking Speed : Pace of walking (m/s)\n\n---\n\n## 3. Golf Swing Analysis\n\n<Swing Phases>\n- Address : Setup posture\n- Top : Peak of the backswing\n- Impact : Moment of striking the ball\n- Finish : Follow-through and balance\n\n<Performance Indicators>\n- X-Factor : Separation between shoulders and hips (Core Power)\n- Sway : Excessive lateral hip movement during backswing\n- Slide : Excessive lateral hip slide during downswing\n- Reverse Spine Angle : Unsafe backward bending of the spine at the top\n- Posture Retention : Maintaining spine angle throughout the swing\n\n---\n\n## 4. Leg Raise Flexibility Test\n\n<Test Overview>\n- Lying on back, lifting leg to assess hamstring flexibility and lower back health\n\n<Range of Motion Guide>\n- 0° ~ 30° : Limited Hip Mobility (Potential hip stiffness)\n- 30° ~ 70° : Neural Tension (Possible nerve sensitivity or disc pressure)\n- 70°+ : Good Flexibility (Tight hamstrings may still be present)'**
  String get measurementManualContent;

  /// No description provided for @autoStartExerciseTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-start Exercise '**
  String get autoStartExerciseTitle;

  /// No description provided for @autoStartExerciseSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Rests for the set duration when starting and moving to the next stage.'**
  String get autoStartExerciseSubtitle;

  /// No description provided for @workoutTimeOptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Set Workout Time Options'**
  String get workoutTimeOptionsTitle;

  /// No description provided for @workoutTimeOptionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select time options to display on the exercise screen.'**
  String get workoutTimeOptionsSubtitle;

  /// No description provided for @workoutRepsOptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Set Workout Sets/Reps Options'**
  String get workoutRepsOptionsTitle;

  /// No description provided for @workoutRepsOptionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select sets/reps options to display on the exercise screen.'**
  String get workoutRepsOptionsSubtitle;

  /// No description provided for @restDurationTitle.
  ///
  /// In en, this message translates to:
  /// **'Set Rest Duration (Max 20s)'**
  String get restDurationTitle;

  /// No description provided for @restDurationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Rest time before start/next: {duration}s'**
  String restDurationSubtitle(int duration);

  /// No description provided for @repIntervalTitle.
  ///
  /// In en, this message translates to:
  /// **'Set Repetition Interval (1-3s)'**
  String get repIntervalTitle;

  /// No description provided for @repIntervalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Interval between voice cues: {interval}s'**
  String repIntervalSubtitle(int interval);

  /// No description provided for @autoStartWorkoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-Start Default Workout'**
  String get autoStartWorkoutTitle;

  /// No description provided for @autoStartWorkoutHint.
  ///
  /// In en, this message translates to:
  /// **'Select an option'**
  String get autoStartWorkoutHint;

  /// No description provided for @appSettingsAutoFullScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto Full-Screen on Exercise Start'**
  String get appSettingsAutoFullScreenTitle;

  /// No description provided for @appSettingsAutoFullScreenSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Displays the GIF in full-screen after the \'Exercise Start\' cue.'**
  String get appSettingsAutoFullScreenSubtitle;

  /// No description provided for @golfAnalysisSettings.
  ///
  /// In en, this message translates to:
  /// **'Golf Analysis Settings'**
  String get golfAnalysisSettings;

  /// No description provided for @proModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Apply Pro Standards'**
  String get proModeTitle;

  /// No description provided for @proModeDesc.
  ///
  /// In en, this message translates to:
  /// **'Strict analysis based on PGA Tour averages.'**
  String get proModeDesc;

  /// No description provided for @amateurModeDesc.
  ///
  /// In en, this message translates to:
  /// **'Realistic analysis suitable for amateur golfers.'**
  String get amateurModeDesc;

  /// No description provided for @unitSets.
  ///
  /// In en, this message translates to:
  /// **'Sets'**
  String get unitSets;

  /// No description provided for @unitReps.
  ///
  /// In en, this message translates to:
  /// **'Reps'**
  String get unitReps;

  /// No description provided for @unitSeconds.
  ///
  /// In en, this message translates to:
  /// **'Sec'**
  String get unitSeconds;

  /// No description provided for @resumeExercise.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resumeExercise;

  /// No description provided for @quitExercise.
  ///
  /// In en, this message translates to:
  /// **'Quit'**
  String get quitExercise;

  /// No description provided for @exerciseStart.
  ///
  /// In en, this message translates to:
  /// **'Exercise Start'**
  String get exerciseStart;

  /// No description provided for @rest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get rest;

  /// No description provided for @restStart.
  ///
  /// In en, this message translates to:
  /// **'Rest Start'**
  String get restStart;

  /// No description provided for @nextStage.
  ///
  /// In en, this message translates to:
  /// **'Next Exercise'**
  String get nextStage;

  /// No description provided for @autoStartMessage.
  ///
  /// In en, this message translates to:
  /// **'Exercise starting in {duration}s'**
  String autoStartMessage(int duration);

  /// No description provided for @staticInspection.
  ///
  /// In en, this message translates to:
  /// **'Static Inspection'**
  String get staticInspection;

  /// No description provided for @movementInspection.
  ///
  /// In en, this message translates to:
  /// **'Movement Inspection'**
  String get movementInspection;

  /// No description provided for @diseaseExercise.
  ///
  /// In en, this message translates to:
  /// **'Customized Routine'**
  String get diseaseExercise;

  /// No description provided for @sportsExercise.
  ///
  /// In en, this message translates to:
  /// **'Sports Exercise'**
  String get sportsExercise;

  /// No description provided for @neck.
  ///
  /// In en, this message translates to:
  /// **'Neck'**
  String get neck;

  /// No description provided for @shoulder.
  ///
  /// In en, this message translates to:
  /// **'Shoulder'**
  String get shoulder;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @lumbar.
  ///
  /// In en, this message translates to:
  /// **'Lumbar'**
  String get lumbar;

  /// No description provided for @pelvis.
  ///
  /// In en, this message translates to:
  /// **'Pelvis'**
  String get pelvis;

  /// No description provided for @knee.
  ///
  /// In en, this message translates to:
  /// **'Knee'**
  String get knee;

  /// No description provided for @ankleFoot.
  ///
  /// In en, this message translates to:
  /// **'Ankle/Foot'**
  String get ankleFoot;

  /// No description provided for @elbow.
  ///
  /// In en, this message translates to:
  /// **'Elbow'**
  String get elbow;

  /// No description provided for @wristHand.
  ///
  /// In en, this message translates to:
  /// **'Wrist/Hand'**
  String get wristHand;

  /// No description provided for @golfExercise.
  ///
  /// In en, this message translates to:
  /// **'Golf Exercise'**
  String get golfExercise;

  /// No description provided for @contentPreparing.
  ///
  /// In en, this message translates to:
  /// **'Content is being prepared.'**
  String get contentPreparing;

  /// No description provided for @antalgicGaitTitle.
  ///
  /// In en, this message translates to:
  /// **'Limping Pattern'**
  String get antalgicGaitTitle;

  /// No description provided for @antalgicGaitDesc.
  ///
  /// In en, this message translates to:
  /// **'• Decreased walking speed: Tendency to walk slower due to pain. (Normal approx. {normalSpeed} m/s)'**
  String antalgicGaitDesc(String normalSpeed);

  /// No description provided for @spasticGaitTitle.
  ///
  /// In en, this message translates to:
  /// **'Stiff'**
  String get spasticGaitTitle;

  /// No description provided for @spasticGaitDesc.
  ///
  /// In en, this message translates to:
  /// **'• Increased stride time & decreased speed: Similar to dragging legs or inefficient movement patterns.'**
  String get spasticGaitDesc;

  /// No description provided for @ataxicGaitTitle.
  ///
  /// In en, this message translates to:
  /// **'Unbalanced'**
  String get ataxicGaitTitle;

  /// No description provided for @ataxicGaitDesc.
  ///
  /// In en, this message translates to:
  /// **'• Increased step width: Tendency to widen stance for balance. (Normal approx. {normalWidth} cm)'**
  String ataxicGaitDesc(String normalWidth);

  /// No description provided for @parkinsonianGaitTitle.
  ///
  /// In en, this message translates to:
  /// **'Short Shuffling Pattern'**
  String get parkinsonianGaitTitle;

  /// No description provided for @parkinsonianGaitDesc.
  ///
  /// In en, this message translates to:
  /// **'• Decreased step length & increased cadence: Similar to shuffling steps with short, quick movements.'**
  String get parkinsonianGaitDesc;

  /// No description provided for @steppageGaitTitle.
  ///
  /// In en, this message translates to:
  /// **'High-Stepping Pattern'**
  String get steppageGaitTitle;

  /// No description provided for @steppageGaitDesc.
  ///
  /// In en, this message translates to:
  /// **'• Increased stride time & decreased speed: Compensatory high stepping due to foot drop, leading to slower speed.'**
  String get steppageGaitDesc;

  /// No description provided for @myopathicGaitTitle.
  ///
  /// In en, this message translates to:
  /// **'Swaying Walk'**
  String get myopathicGaitTitle;

  /// No description provided for @myopathicGaitDesc.
  ///
  /// In en, this message translates to:
  /// **'• Increased step width & decreased cadence: Similar to waddling Walking to maintain stability.'**
  String get myopathicGaitDesc;

  /// No description provided for @earLevel.
  ///
  /// In en, this message translates to:
  /// **'Ear Level'**
  String get earLevel;

  /// No description provided for @shoulderLevel.
  ///
  /// In en, this message translates to:
  /// **'Shoulder Level'**
  String get shoulderLevel;

  /// No description provided for @hipLevel.
  ///
  /// In en, this message translates to:
  /// **'Hip Level'**
  String get hipLevel;

  /// No description provided for @kneeLevel.
  ///
  /// In en, this message translates to:
  /// **'Knee Level'**
  String get kneeLevel;

  /// No description provided for @ankleLevel.
  ///
  /// In en, this message translates to:
  /// **'Ankle Level'**
  String get ankleLevel;

  /// No description provided for @footLevel.
  ///
  /// In en, this message translates to:
  /// **'Foot Level'**
  String get footLevel;

  /// No description provided for @elbowLevel.
  ///
  /// In en, this message translates to:
  /// **'Elbow Level'**
  String get elbowLevel;

  /// No description provided for @wristLevel.
  ///
  /// In en, this message translates to:
  /// **'Wrist Level'**
  String get wristLevel;

  /// No description provided for @elbowAngle.
  ///
  /// In en, this message translates to:
  /// **'Elbow Angle'**
  String get elbowAngle;

  /// No description provided for @shoulderAngle.
  ///
  /// In en, this message translates to:
  /// **'Shoulder Angle'**
  String get shoulderAngle;

  /// No description provided for @hipAngle.
  ///
  /// In en, this message translates to:
  /// **'Hip Angle'**
  String get hipAngle;

  /// No description provided for @hipAddAbd.
  ///
  /// In en, this message translates to:
  /// **'Hip Add/Abd'**
  String get hipAddAbd;

  /// No description provided for @kneeAngle.
  ///
  /// In en, this message translates to:
  /// **'Knee Angle'**
  String get kneeAngle;

  /// No description provided for @ankleAngle.
  ///
  /// In en, this message translates to:
  /// **'Ankle Angle'**
  String get ankleAngle;

  /// No description provided for @headLevel.
  ///
  /// In en, this message translates to:
  /// **'Head Level'**
  String get headLevel;

  /// No description provided for @lumbarLordosis.
  ///
  /// In en, this message translates to:
  /// **'Arched Back(Lumbar)'**
  String get lumbarLordosis;

  /// No description provided for @pelvicTilt.
  ///
  /// In en, this message translates to:
  /// **'Pelvic Tilt'**
  String get pelvicTilt;

  /// No description provided for @spineForwardTilt.
  ///
  /// In en, this message translates to:
  /// **'Spine Fwd Tilt'**
  String get spineForwardTilt;

  /// No description provided for @kneeFlex.
  ///
  /// In en, this message translates to:
  /// **'Knee Flex'**
  String get kneeFlex;

  /// No description provided for @shoulderTurn.
  ///
  /// In en, this message translates to:
  /// **'Shoulder Turn'**
  String get shoulderTurn;

  /// No description provided for @hipTurn.
  ///
  /// In en, this message translates to:
  /// **'Hip Turn'**
  String get hipTurn;

  /// No description provided for @shoulderTilt.
  ///
  /// In en, this message translates to:
  /// **'Shoulder Tilt'**
  String get shoulderTilt;

  /// No description provided for @hipTilt.
  ///
  /// In en, this message translates to:
  /// **'Hip Tilt'**
  String get hipTilt;

  /// No description provided for @hipLateralShift.
  ///
  /// In en, this message translates to:
  /// **'Hip Lateral Shift'**
  String get hipLateralShift;

  /// No description provided for @kneeAlignment.
  ///
  /// In en, this message translates to:
  /// **'Knee Alignment'**
  String get kneeAlignment;

  /// No description provided for @footProgression.
  ///
  /// In en, this message translates to:
  /// **'Foot Progression'**
  String get footProgression;

  /// No description provided for @heelAlignment.
  ///
  /// In en, this message translates to:
  /// **'Heel Alignment'**
  String get heelAlignment;

  /// No description provided for @eyeLevel.
  ///
  /// In en, this message translates to:
  /// **'Eye Level'**
  String get eyeLevel;

  /// No description provided for @mouthLevel.
  ///
  /// In en, this message translates to:
  /// **'Mouth Level'**
  String get mouthLevel;

  /// No description provided for @lumbarLevel.
  ///
  /// In en, this message translates to:
  /// **'Lumbar Level'**
  String get lumbarLevel;

  /// No description provided for @hipAdduction.
  ///
  /// In en, this message translates to:
  /// **'Hip Adduction/Abduction'**
  String get hipAdduction;

  /// No description provided for @kneeValgusAngle.
  ///
  /// In en, this message translates to:
  /// **'Knock Knees Angle'**
  String get kneeValgusAngle;

  /// No description provided for @qAngle.
  ///
  /// In en, this message translates to:
  /// **'Q-Angle'**
  String get qAngle;

  /// No description provided for @ankleAngleAA.
  ///
  /// In en, this message translates to:
  /// **'Ankle Angle'**
  String get ankleAngleAA;

  /// No description provided for @ankleHeelAngle.
  ///
  /// In en, this message translates to:
  /// **'Ankle-Heel Angle'**
  String get ankleHeelAngle;

  /// No description provided for @footDirection.
  ///
  /// In en, this message translates to:
  /// **'Foot Direction'**
  String get footDirection;

  /// No description provided for @femurRotation.
  ///
  /// In en, this message translates to:
  /// **'Femur Rotation'**
  String get femurRotation;

  /// No description provided for @kneePosition.
  ///
  /// In en, this message translates to:
  /// **'Knee Position'**
  String get kneePosition;

  /// No description provided for @pelvicTiltPosterior.
  ///
  /// In en, this message translates to:
  /// **'Pelvic Tilt'**
  String get pelvicTiltPosterior;

  /// No description provided for @heelRise.
  ///
  /// In en, this message translates to:
  /// **'Heel Rise'**
  String get heelRise;

  /// No description provided for @cvaName.
  ///
  /// In en, this message translates to:
  /// **'Cervical Vertical Angle'**
  String get cvaName;

  /// No description provided for @cmaName.
  ///
  /// In en, this message translates to:
  /// **'Cranio-Horizontal Angle'**
  String get cmaName;

  /// No description provided for @claName.
  ///
  /// In en, this message translates to:
  /// **'Cervical Angle'**
  String get claName;

  /// No description provided for @tkaName.
  ///
  /// In en, this message translates to:
  /// **'Thoracic Angle'**
  String get tkaName;

  /// No description provided for @llaName.
  ///
  /// In en, this message translates to:
  /// **'Lumbar Angle'**
  String get llaName;

  /// No description provided for @ptaName.
  ///
  /// In en, this message translates to:
  /// **'Pelvic Tilt Angle'**
  String get ptaName;

  /// No description provided for @nmaName.
  ///
  /// In en, this message translates to:
  /// **'Nose-Mouth Angle'**
  String get nmaName;

  /// No description provided for @asaName.
  ///
  /// In en, this message translates to:
  /// **'Acromion-Slope Angle'**
  String get asaName;

  /// No description provided for @hnaName.
  ///
  /// In en, this message translates to:
  /// **'Head-Neck Angle'**
  String get hnaName;

  /// No description provided for @haaName.
  ///
  /// In en, this message translates to:
  /// **'Head-Arm Angle'**
  String get haaName;

  /// No description provided for @noseEarAngle.
  ///
  /// In en, this message translates to:
  /// **'Nose-Ear Angle'**
  String get noseEarAngle;

  /// No description provided for @normalState.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get normalState;

  /// No description provided for @abnormalState.
  ///
  /// In en, this message translates to:
  /// **'Attention Needed'**
  String get abnormalState;

  /// No description provided for @cautionState.
  ///
  /// In en, this message translates to:
  /// **'Caution'**
  String get cautionState;

  /// No description provided for @leftSide.
  ///
  /// In en, this message translates to:
  /// **'L'**
  String get leftSide;

  /// No description provided for @rightSide.
  ///
  /// In en, this message translates to:
  /// **'R'**
  String get rightSide;

  /// No description provided for @outside.
  ///
  /// In en, this message translates to:
  /// **'Outside'**
  String get outside;

  /// No description provided for @inside.
  ///
  /// In en, this message translates to:
  /// **'Inside'**
  String get inside;

  /// No description provided for @neutral.
  ///
  /// In en, this message translates to:
  /// **'Neutral'**
  String get neutral;

  /// No description provided for @inward.
  ///
  /// In en, this message translates to:
  /// **'Inward'**
  String get inward;

  /// No description provided for @outward.
  ///
  /// In en, this message translates to:
  /// **'Outward'**
  String get outward;

  /// No description provided for @pat.
  ///
  /// In en, this message translates to:
  /// **'PAT'**
  String get pat;

  /// No description provided for @ppt.
  ///
  /// In en, this message translates to:
  /// **'PPT'**
  String get ppt;

  /// No description provided for @diagnosisResult.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get diagnosisResult;

  /// No description provided for @analyzedViews.
  ///
  /// In en, this message translates to:
  /// **'Analyzed Views'**
  String get analyzedViews;

  /// No description provided for @measurementValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get measurementValue;

  /// No description provided for @overactiveMuscles.
  ///
  /// In en, this message translates to:
  /// **'Overactive Muscles'**
  String get overactiveMuscles;

  /// No description provided for @underactiveMuscles.
  ///
  /// In en, this message translates to:
  /// **'Underactive Muscles'**
  String get underactiveMuscles;

  /// No description provided for @gaitAnalysisReport.
  ///
  /// In en, this message translates to:
  /// **'Walking Analysis Report'**
  String get gaitAnalysisReport;

  /// No description provided for @gaitSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Walking Summary'**
  String get gaitSummaryTitle;

  /// No description provided for @abnormalGaitDiagnosisTitle.
  ///
  /// In en, this message translates to:
  /// **'Walking Pattern Check'**
  String get abnormalGaitDiagnosisTitle;

  /// No description provided for @normalGait.
  ///
  /// In en, this message translates to:
  /// **'Normal Walking'**
  String get normalGait;

  /// No description provided for @normalGaitMessage.
  ///
  /// In en, this message translates to:
  /// **'Normal Walking'**
  String get normalGaitMessage;

  /// No description provided for @keyFramesTitle.
  ///
  /// In en, this message translates to:
  /// **'Key Frames'**
  String get keyFramesTitle;

  /// No description provided for @cycleGraphsTitle.
  ///
  /// In en, this message translates to:
  /// **'Cycle Graphs'**
  String get cycleGraphsTitle;

  /// No description provided for @hipAngleGraph.
  ///
  /// In en, this message translates to:
  /// **'Hip Angle'**
  String get hipAngleGraph;

  /// No description provided for @kneeAngleGraph.
  ///
  /// In en, this message translates to:
  /// **'Knee Angle'**
  String get kneeAngleGraph;

  /// No description provided for @ankleAngleGraph.
  ///
  /// In en, this message translates to:
  /// **'Ankle Angle'**
  String get ankleAngleGraph;

  /// No description provided for @footAngleGraph.
  ///
  /// In en, this message translates to:
  /// **'Foot Angle'**
  String get footAngleGraph;

  /// No description provided for @shareResult.
  ///
  /// In en, this message translates to:
  /// **'Share Result'**
  String get shareResult;

  /// No description provided for @pdfGeneratingMessage.
  ///
  /// In en, this message translates to:
  /// **'Generating PDF...'**
  String get pdfGeneratingMessage;

  /// No description provided for @analysisDate.
  ///
  /// In en, this message translates to:
  /// **'Analysis Date'**
  String get analysisDate;

  /// No description provided for @totalStrides.
  ///
  /// In en, this message translates to:
  /// **'Total Strides:'**
  String get totalStrides;

  /// No description provided for @totalSteps.
  ///
  /// In en, this message translates to:
  /// **'Total Steps:'**
  String get totalSteps;

  /// No description provided for @avgStrideLength.
  ///
  /// In en, this message translates to:
  /// **'Avg Stride Length:'**
  String get avgStrideLength;

  /// No description provided for @avgStepLength.
  ///
  /// In en, this message translates to:
  /// **'Avg Step Length:'**
  String get avgStepLength;

  /// No description provided for @avgStepWidth.
  ///
  /// In en, this message translates to:
  /// **'Avg Step Width:'**
  String get avgStepWidth;

  /// No description provided for @avgCadence.
  ///
  /// In en, this message translates to:
  /// **'Avg Cadence:'**
  String get avgCadence;

  /// No description provided for @avgStrideTime.
  ///
  /// In en, this message translates to:
  /// **'Avg Stride Time:'**
  String get avgStrideTime;

  /// No description provided for @avgStepTime.
  ///
  /// In en, this message translates to:
  /// **'Avg Step Time:'**
  String get avgStepTime;

  /// No description provided for @avgWalkingSpeed.
  ///
  /// In en, this message translates to:
  /// **'Avg Walking Speed:'**
  String get avgWalkingSpeed;

  /// No description provided for @heelStrike.
  ///
  /// In en, this message translates to:
  /// **'Heel Strike'**
  String get heelStrike;

  /// No description provided for @midStance.
  ///
  /// In en, this message translates to:
  /// **'Mid Stance'**
  String get midStance;

  /// No description provided for @toeOff.
  ///
  /// In en, this message translates to:
  /// **'Toe Off'**
  String get toeOff;

  /// No description provided for @midSwing.
  ///
  /// In en, this message translates to:
  /// **'Mid Swing'**
  String get midSwing;

  /// No description provided for @cycleEnd.
  ///
  /// In en, this message translates to:
  /// **'Cycle End'**
  String get cycleEnd;

  /// No description provided for @left.
  ///
  /// In en, this message translates to:
  /// **'Lt'**
  String get left;

  /// No description provided for @right.
  ///
  /// In en, this message translates to:
  /// **'Rt'**
  String get right;

  /// No description provided for @sideRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get sideRight;

  /// No description provided for @sideLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get sideLeft;

  /// No description provided for @summaryTab.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get summaryTab;

  /// No description provided for @diagnosisTab.
  ///
  /// In en, this message translates to:
  /// **'Analysis'**
  String get diagnosisTab;

  /// No description provided for @keyFramesTab.
  ///
  /// In en, this message translates to:
  /// **'Key Frames'**
  String get keyFramesTab;

  /// No description provided for @graphsTab.
  ///
  /// In en, this message translates to:
  /// **'Graphs'**
  String get graphsTab;

  /// No description provided for @noGaitCyclesFound.
  ///
  /// In en, this message translates to:
  /// **'No Walking cycles found.'**
  String get noGaitCyclesFound;

  /// No description provided for @noGaitPhasesFound.
  ///
  /// In en, this message translates to:
  /// **'No Walking phases found.'**
  String get noGaitPhasesFound;

  /// No description provided for @dataNotFound.
  ///
  /// In en, this message translates to:
  /// **'data not found.'**
  String get dataNotFound;

  /// No description provided for @imageLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Image load failed'**
  String get imageLoadFailed;

  /// No description provided for @noImage.
  ///
  /// In en, this message translates to:
  /// **'No Image'**
  String get noImage;

  /// No description provided for @majorAngleMeasurements.
  ///
  /// In en, this message translates to:
  /// **'Major Angle Measurements'**
  String get majorAngleMeasurements;

  /// No description provided for @measurementItem.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get measurementItem;

  /// No description provided for @measuredAngle.
  ///
  /// In en, this message translates to:
  /// **'Measured Angle'**
  String get measuredAngle;

  /// No description provided for @noGaitCyclesForGraph.
  ///
  /// In en, this message translates to:
  /// **'No Walking cycles available for graph.'**
  String get noGaitCyclesForGraph;

  /// No description provided for @pdfShareError.
  ///
  /// In en, this message translates to:
  /// **'Failed to share PDF'**
  String get pdfShareError;

  /// No description provided for @diySettingTitle.
  ///
  /// In en, this message translates to:
  /// **'Workout Settings'**
  String get diySettingTitle;

  /// No description provided for @autoStartWorkoutSettingTitle.
  ///
  /// In en, this message translates to:
  /// **'Default Auto-Start Workout Settings'**
  String get autoStartWorkoutSettingTitle;

  /// No description provided for @repsType.
  ///
  /// In en, this message translates to:
  /// **'Reps'**
  String get repsType;

  /// No description provided for @timeType.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get timeType;

  /// No description provided for @setsLabel.
  ///
  /// In en, this message translates to:
  /// **'Sets'**
  String get setsLabel;

  /// No description provided for @repsLabel.
  ///
  /// In en, this message translates to:
  /// **'Reps'**
  String get repsLabel;

  /// No description provided for @timeLabel.
  ///
  /// In en, this message translates to:
  /// **'Time (Sec)'**
  String get timeLabel;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @restartExercise.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get restartExercise;

  /// No description provided for @trimVideoTitle.
  ///
  /// In en, this message translates to:
  /// **'Trim Video'**
  String get trimVideoTitle;

  /// No description provided for @trimSave.
  ///
  /// In en, this message translates to:
  /// **'Save & Analyze'**
  String get trimSave;

  /// No description provided for @trimLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading video...'**
  String get trimLoading;

  /// No description provided for @trimError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load video'**
  String get trimError;

  /// No description provided for @trimSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Video saved successfully'**
  String get trimSaveSuccess;

  /// No description provided for @slrResultUnder35.
  ///
  /// In en, this message translates to:
  /// **'Under 35°: Likely due to limited hip mobility or tight glutes. Piriformis stretching and hip mobility exercises are recommended.'**
  String get slrResultUnder35;

  /// No description provided for @slrResult35to70.
  ///
  /// In en, this message translates to:
  /// **'35° ~ 70° : Sign of significant hamstring tightness or lower back stiffness. If sharp pain or tingling occurs, **please stop and seek professional advice**.'**
  String get slrResult35to70;

  /// No description provided for @slrResultOver70.
  ///
  /// In en, this message translates to:
  /// **'Over 70°: Good flexibility range. Any tightness felt is likely due to hamstring or hip muscle stiffness.'**
  String get slrResultOver70;

  /// No description provided for @diagnosisNormalMessage.
  ///
  /// In en, this message translates to:
  /// **'Great alignment! Within the healthy range.'**
  String get diagnosisNormalMessage;

  /// No description provided for @diagnosisNoLogic.
  ///
  /// In en, this message translates to:
  /// **'No analysis logic available for this analysis type.'**
  String get diagnosisNoLogic;

  /// No description provided for @rightLeg.
  ///
  /// In en, this message translates to:
  /// **'[Right Leg]'**
  String get rightLeg;

  /// No description provided for @leftLeg.
  ///
  /// In en, this message translates to:
  /// **'[Left Leg]'**
  String get leftLeg;

  /// No description provided for @slrNoData.
  ///
  /// In en, this message translates to:
  /// **'No Leg Raise Flexibility Test measurement data available.'**
  String get slrNoData;

  /// No description provided for @slrAbnormalUnder35.
  ///
  /// In en, this message translates to:
  /// **'Leg Raise Flexibility Test Attention Needed (< 35°)'**
  String get slrAbnormalUnder35;

  /// No description provided for @slrPositive35to70.
  ///
  /// In en, this message translates to:
  /// **'Leg Raise Flexibility Test Restricted (35°~70°)'**
  String get slrPositive35to70;

  /// No description provided for @slrNegativeOver70.
  ///
  /// In en, this message translates to:
  /// **'Leg Raise Flexibility Test Flexible (> 70°)'**
  String get slrNegativeOver70;

  /// No description provided for @cfsName.
  ///
  /// In en, this message translates to:
  /// **'Forward Head Pattern'**
  String get cfsName;

  /// No description provided for @cesName.
  ///
  /// In en, this message translates to:
  /// **'Flat Neck Pattern'**
  String get cesName;

  /// No description provided for @crsName.
  ///
  /// In en, this message translates to:
  /// **'Cervical Rotation Pattern'**
  String get crsName;

  /// No description provided for @wesaVarusName.
  ///
  /// In en, this message translates to:
  /// **'Elbow Inward'**
  String get wesaVarusName;

  /// No description provided for @wesaValgusName.
  ///
  /// In en, this message translates to:
  /// **'Elbow Outward'**
  String get wesaValgusName;

  /// No description provided for @tfsName.
  ///
  /// In en, this message translates to:
  /// **'Thoracic Flexion Pattern'**
  String get tfsName;

  /// No description provided for @tesName.
  ///
  /// In en, this message translates to:
  /// **'Thoracic Extension Pattern'**
  String get tesName;

  /// No description provided for @lesName.
  ///
  /// In en, this message translates to:
  /// **'Lumbar Extension Pattern'**
  String get lesName;

  /// No description provided for @lfsName.
  ///
  /// In en, this message translates to:
  /// **'Lumbar Flexion Pattern'**
  String get lfsName;

  /// No description provided for @lrsName.
  ///
  /// In en, this message translates to:
  /// **'Lumbar Rotation Pattern'**
  String get lrsName;

  /// No description provided for @patName.
  ///
  /// In en, this message translates to:
  /// **'Pelvic Anterior Tilt'**
  String get patName;

  /// No description provided for @pptName.
  ///
  /// In en, this message translates to:
  /// **'Pelvic Posterior Tilt'**
  String get pptName;

  /// No description provided for @kvarName.
  ///
  /// In en, this message translates to:
  /// **'O-Legs'**
  String get kvarName;

  /// No description provided for @kvalName.
  ///
  /// In en, this message translates to:
  /// **'X-Legs'**
  String get kvalName;

  /// No description provided for @haddsName.
  ///
  /// In en, this message translates to:
  /// **'Hip Adduction Pattern'**
  String get haddsName;

  /// No description provided for @habdsName.
  ///
  /// In en, this message translates to:
  /// **'Hip Abduction Pattern'**
  String get habdsName;

  /// No description provided for @psName.
  ///
  /// In en, this message translates to:
  /// **'Pronation Pattern'**
  String get psName;

  /// No description provided for @ssName.
  ///
  /// In en, this message translates to:
  /// **'Supination Pattern '**
  String get ssName;

  /// No description provided for @idsName.
  ///
  /// In en, this message translates to:
  /// **'Insufficient Dorsiflexion Pattern'**
  String get idsName;

  /// No description provided for @intoeingName.
  ///
  /// In en, this message translates to:
  /// **'In-toeing'**
  String get intoeingName;

  /// No description provided for @outtoeingName.
  ///
  /// In en, this message translates to:
  /// **'Out-toeing'**
  String get outtoeingName;

  /// No description provided for @squatFeetTurnOut.
  ///
  /// In en, this message translates to:
  /// **'Feet Turn Out'**
  String get squatFeetTurnOut;

  /// No description provided for @squatFeetFlatten.
  ///
  /// In en, this message translates to:
  /// **'Feet Flatten'**
  String get squatFeetFlatten;

  /// No description provided for @squatKneesInward.
  ///
  /// In en, this message translates to:
  /// **'Knees Move Inward'**
  String get squatKneesInward;

  /// No description provided for @squatKneesOutward.
  ///
  /// In en, this message translates to:
  /// **'Knees Move Outward'**
  String get squatKneesOutward;

  /// No description provided for @squatExcessiveLean.
  ///
  /// In en, this message translates to:
  /// **'Excessive Forward Lean'**
  String get squatExcessiveLean;

  /// No description provided for @squatLowBackArches.
  ///
  /// In en, this message translates to:
  /// **'Low Back Arches'**
  String get squatLowBackArches;

  /// No description provided for @squatLowBackRounds.
  ///
  /// In en, this message translates to:
  /// **'Low Back Rounds'**
  String get squatLowBackRounds;

  /// No description provided for @squatArmsFallForward.
  ///
  /// In en, this message translates to:
  /// **'Arms Fall Forward'**
  String get squatArmsFallForward;

  /// No description provided for @squatHeelsRise.
  ///
  /// In en, this message translates to:
  /// **'Heels Rise Off Floor'**
  String get squatHeelsRise;

  /// No description provided for @squatAsymmetricShift.
  ///
  /// In en, this message translates to:
  /// **'Asymmetric Weight Shift'**
  String get squatAsymmetricShift;

  /// No description provided for @descCFS.
  ///
  /// In en, this message translates to:
  /// **'Observed Pattern: Forward Head Posture \n\n[Recommended Routine]\n1. Chin Tuck\n2. Thoracic Extension\n3. Wall Stand\n4. Trapezius Release Stretch'**
  String get descCFS;

  /// No description provided for @descCES.
  ///
  /// In en, this message translates to:
  /// **'Observed Pattern: Flat Neck / Neck Hyperextension \n\n[Recommended Routine]\n1. Deep Neck Flexor Strengthening\n2. Suboccipital Release Massage\n3. Cat-Cow Stretch\n4. Shoulder Shrugs'**
  String get descCES;

  /// No description provided for @descCRS.
  ///
  /// In en, this message translates to:
  /// **'Observed Pattern: Cervical Rotation Imbalance \n\n[Recommended Routine]\n1. Neck Rotation Stretch\n2. Levator Scapulae Stretch\n3. Thoracic Rotation (Open Book)\n4. Neck Isometric Hold'**
  String get descCRS;

  /// No description provided for @descTFS.
  ///
  /// In en, this message translates to:
  /// **'Observed Pattern: Hunchback \n\n[Recommended Routine]\n1. Foam Roller Thoracic Extension\n2. Cobra Pose\n3. Band Pull-apart\n4. Wall Angels'**
  String get descTFS;

  /// No description provided for @descTES.
  ///
  /// In en, this message translates to:
  /// **'Observed Pattern: Flat Back (Thoracic) \n\n[Recommended Routine]\n1. Cat Pose (Rounding Back)\n2. Thoracic Rotation\n3. Serratus Anterior Strengthening (Push-up Plus)\n4. Rib Cage Expansion Breathing'**
  String get descTES;

  /// No description provided for @descLES.
  ///
  /// In en, this message translates to:
  /// **'Observed Pattern: Lumbar Hyperextension \n\n[Recommended Routine]\n1. Abdominal Strengthening (Dead Bug)\n2. Hip Flexor Stretch (Lunge Stretch)\n3. Hamstring Strengthening (Bridge)\n4. Plank'**
  String get descLES;

  /// No description provided for @descLFS.
  ///
  /// In en, this message translates to:
  /// **'Observed Pattern: Flat Back (Lumbar) \n\n[Recommended Routine]\n1. McKenzie Extension (Cobra)\n2. Hamstring Stretch\n3. Hip Flexor Strengthening\n4. Superman Pose (Back Extension)'**
  String get descLFS;

  /// No description provided for @descLRS.
  ///
  /// In en, this message translates to:
  /// **'Observed Pattern: Lumbar Rotation Imbalance \n\n[Recommended Routine]\n1. Trunk Rotation Stretch\n2. Side Plank\n3. Gym Ball Rotation\n4. Bird Dog'**
  String get descLRS;

  /// No description provided for @descPAT.
  ///
  /// In en, this message translates to:
  /// **'Observed Pattern: Anterior Pelvic Tilt \n\n[Recommended Routine]\n1. Posterior Pelvic Tilt Drills\n2. Core Strengthening\n3. Glute Strengthening (Hip Thrust)\n4. Quadriceps Stretch'**
  String get descPAT;

  /// No description provided for @descPPT.
  ///
  /// In en, this message translates to:
  /// **'Observed Pattern: Posterior Pelvic Tilt \n\n[Recommended Routine]\n1. Anterior Pelvic Tilt Drills\n2. Hamstring Stretch\n3. Back Muscle Strengthening (Lat Pull-down)\n4. Hip Flexor Exercises'**
  String get descPPT;

  /// No description provided for @descKVAL.
  ///
  /// In en, this message translates to:
  /// **'Observed Pattern: Knock Knees \n\n[Recommended Routine]\n1. Gluteus Medius Strengthening (Clamshell)\n2. Banded Squats\n3. Single Leg Balance\n4. Arch Support Exercises'**
  String get descKVAL;

  /// No description provided for @descKVAR.
  ///
  /// In en, this message translates to:
  /// **'Observed Pattern: Bow Legs \n\n[Recommended Routine]\n1. Adductor Strengthening (Ball Squeeze)\n2. Hamstring Stretch\n3. Ankle Mobility Exercises\n4. Lunge (Maintaining Alignment)'**
  String get descKVAR;

  /// No description provided for @descHADDS.
  ///
  /// In en, this message translates to:
  /// **'Observed Pattern: Hip Adduction \n\n[Recommended Routine]\n1. Glute Strengthening (Side Leg Raise)\n2. Foam Roller IT Band Massage\n3. Monster Walk (Band Walk)\n4. Piriformis Stretch'**
  String get descHADDS;

  /// No description provided for @descHABDS.
  ///
  /// In en, this message translates to:
  /// **'Observed Pattern: Hip Abduction \n\n[Recommended Routine]\n1. Adductor Strengthening (Copenhagen Plank)\n2. Leg Adduction Exercises\n3. Pelvic Leveling Drills\n4. Core Balance Exercises'**
  String get descHABDS;

  /// No description provided for @descPS.
  ///
  /// In en, this message translates to:
  /// **'Observed Pattern: Low Arch  \n\n[Recommended Routine]\n1. Short Foot Exercise\n2. Calf Raise\n3. Towel Curl with Toes\n4. Posterior Tibialis Band Exercise'**
  String get descPS;

  /// No description provided for @descSS.
  ///
  /// In en, this message translates to:
  /// **'Observed Pattern: High Arch \n\n[Recommended Routine]\n1. Plantar Massage (Ball Roll)\n2. Calf Stretch\n3. Peroneal Strengthening\n4. Balance on Cushion'**
  String get descSS;

  /// No description provided for @descIDS.
  ///
  /// In en, this message translates to:
  /// **'Observed Pattern: Limited Ankle Flexibility \n\n[Recommended Routine]\n1. Wall Calf Stretch\n2. Ankle Dorsiflexion with Band\n3. Deep Squat Drills\n4. Ankle Rotations'**
  String get descIDS;

  /// No description provided for @descWesaIncrease.
  ///
  /// In en, this message translates to:
  /// **'Observed Pattern: Elbow Flaring Out \n\n[Recommended Routine]\n1. Wrist Flexor Strengthening\n2. Forearm Stretch\n3. Grip Strength Exercises\n4. Triceps Strengthening'**
  String get descWesaIncrease;

  /// No description provided for @descWesaDecrease.
  ///
  /// In en, this message translates to:
  /// **'Observed Pattern: Elbow Inward Collapse \n\n[Recommended Routine]\n1. Triceps Stretch\n2. Shoulder External Rotation\n3. Scapular Stabilization\n4. Arm Extension Mobility'**
  String get descWesaDecrease;

  /// No description provided for @descNoDetail.
  ///
  /// In en, this message translates to:
  /// **'No additional exercise recommendations available. Basic stretching is recommended.'**
  String get descNoDetail;

  /// No description provided for @wesaIncreaseName.
  ///
  /// In en, this message translates to:
  /// **'Excessive Carrying Angle'**
  String get wesaIncreaseName;

  /// No description provided for @wesaDecreaseName.
  ///
  /// In en, this message translates to:
  /// **'Decreased Carrying Angle'**
  String get wesaDecreaseName;

  /// No description provided for @golfExcessiveForwardBend.
  ///
  /// In en, this message translates to:
  /// **'Excessive Forward Bend'**
  String get golfExcessiveForwardBend;

  /// No description provided for @golfExcessiveForwardBendDesc.
  ///
  /// In en, this message translates to:
  /// **'Leaning too far forward shifts the center of gravity and hinders rotation.'**
  String get golfExcessiveForwardBendDesc;

  /// No description provided for @golfInsufficientForwardBend.
  ///
  /// In en, this message translates to:
  /// **'Standing Too Upright'**
  String get golfInsufficientForwardBend;

  /// No description provided for @golfInsufficientForwardBendDesc.
  ///
  /// In en, this message translates to:
  /// **'Flattened swing arc may cause topped or thin shots.'**
  String get golfInsufficientForwardBendDesc;

  /// No description provided for @golfAddressForwardBendUnit.
  ///
  /// In en, this message translates to:
  /// **'(Bend)'**
  String get golfAddressForwardBendUnit;

  /// No description provided for @golfExcessiveKneeFlex.
  ///
  /// In en, this message translates to:
  /// **'Excessive Knee Flex'**
  String get golfExcessiveKneeFlex;

  /// No description provided for @golfExcessiveKneeFlexDesc.
  ///
  /// In en, this message translates to:
  /// **'Excessive vertical movement during the swing makes accurate impact difficult.'**
  String get golfExcessiveKneeFlexDesc;

  /// No description provided for @golfInsufficientKneeFlex.
  ///
  /// In en, this message translates to:
  /// **'Stiff Legs'**
  String get golfInsufficientKneeFlex;

  /// No description provided for @golfInsufficientKneeFlexDesc.
  ///
  /// In en, this message translates to:
  /// **'Rigid lower body hinders smooth torso rotation.'**
  String get golfInsufficientKneeFlexDesc;

  /// No description provided for @golfAddressKneeFlexUnit.
  ///
  /// In en, this message translates to:
  /// **'(Flex)'**
  String get golfAddressKneeFlexUnit;

  /// No description provided for @golfInsufficientShoulderTurn.
  ///
  /// In en, this message translates to:
  /// **'Insufficient Shoulder Turn'**
  String get golfInsufficientShoulderTurn;

  /// No description provided for @golfInsufficientShoulderTurnDesc.
  ///
  /// In en, this message translates to:
  /// **'Lack of body coil causes loss of distance.'**
  String get golfInsufficientShoulderTurnDesc;

  /// No description provided for @golfTargetDegreeOver.
  ///
  /// In en, this message translates to:
  /// **'Approx {degree}° or more'**
  String golfTargetDegreeOver(String degree);

  /// No description provided for @golfInsufficientXFactor.
  ///
  /// In en, this message translates to:
  /// **'Insufficient X-Factor'**
  String get golfInsufficientXFactor;

  /// No description provided for @golfInsufficientXFactorDesc.
  ///
  /// In en, this message translates to:
  /// **'Shoulders and hips turn together, failing to generate power.'**
  String get golfInsufficientXFactorDesc;

  /// No description provided for @golfSway.
  ///
  /// In en, this message translates to:
  /// **'Sway'**
  String get golfSway;

  /// No description provided for @golfSwayDesc.
  ///
  /// In en, this message translates to:
  /// **'Excessive lateral hip movement during backswing. This breaks the rotation axis.'**
  String get golfSwayDesc;

  /// No description provided for @golfShiftUnit.
  ///
  /// In en, this message translates to:
  /// **'% Shift'**
  String get golfShiftUnit;

  /// No description provided for @golfShiftWithinUnit.
  ///
  /// In en, this message translates to:
  /// **'% Within'**
  String get golfShiftWithinUnit;

  /// No description provided for @golfInsufficientPelvicRotation.
  ///
  /// In en, this message translates to:
  /// **'Insufficient Hip Rotation'**
  String get golfInsufficientPelvicRotation;

  /// No description provided for @golfInsufficientPelvicRotationDesc.
  ///
  /// In en, this message translates to:
  /// **'Lack of space for the club to pass leads to an arms-only swing.'**
  String get golfInsufficientPelvicRotationDesc;

  /// No description provided for @golfSlide.
  ///
  /// In en, this message translates to:
  /// **'Slide'**
  String get golfSlide;

  /// No description provided for @golfSlideDesc.
  ///
  /// In en, this message translates to:
  /// **'Excessive lateral hip slide towards the target at impact. Pushing action dominates over rotation.'**
  String get golfSlideDesc;

  /// No description provided for @hipRotationAxis.
  ///
  /// In en, this message translates to:
  /// **'Hip Rotation (Axis)'**
  String get hipRotationAxis;

  /// No description provided for @shoulderRotationAxis.
  ///
  /// In en, this message translates to:
  /// **'Shoulder Rotation (Axis)'**
  String get shoulderRotationAxis;

  /// No description provided for @viewRecommendedExercise.
  ///
  /// In en, this message translates to:
  /// **'View Recommended Exercises'**
  String get viewRecommendedExercise;

  /// No description provided for @golfAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Golf Analysis'**
  String get golfAnalysis;

  /// No description provided for @swingGraphsTitle.
  ///
  /// In en, this message translates to:
  /// **'Swing Graphs'**
  String get swingGraphsTitle;

  /// No description provided for @summaryDiagnosis.
  ///
  /// In en, this message translates to:
  /// **'Summary & Analysis'**
  String get summaryDiagnosis;

  /// No description provided for @phase.
  ///
  /// In en, this message translates to:
  /// **'Phase'**
  String get phase;

  /// No description provided for @golfAnalysisReport.
  ///
  /// In en, this message translates to:
  /// **'Golf Analysis Report'**
  String get golfAnalysisReport;

  /// No description provided for @diagnosis.
  ///
  /// In en, this message translates to:
  /// **'Analysis'**
  String get diagnosis;

  /// No description provided for @normalRange.
  ///
  /// In en, this message translates to:
  /// **'Normal Range'**
  String get normalRange;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @movementAnalysisReport.
  ///
  /// In en, this message translates to:
  /// **'Movement Analysis Report'**
  String get movementAnalysisReport;

  /// No description provided for @angleRangeSummary.
  ///
  /// In en, this message translates to:
  /// **'Angle Range Summary'**
  String get angleRangeSummary;

  /// No description provided for @minAngle.
  ///
  /// In en, this message translates to:
  /// **'Min Angle'**
  String get minAngle;

  /// No description provided for @maxAngle.
  ///
  /// In en, this message translates to:
  /// **'Max Angle'**
  String get maxAngle;

  /// No description provided for @averageCycleGraphs.
  ///
  /// In en, this message translates to:
  /// **'Average Cycle Graphs'**
  String get averageCycleGraphs;

  /// No description provided for @average.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get average;

  /// No description provided for @rangeOfMotion.
  ///
  /// In en, this message translates to:
  /// **'Range of Motion'**
  String get rangeOfMotion;

  /// No description provided for @noKeyFramesFound.
  ///
  /// In en, this message translates to:
  /// **'No key frames to display.'**
  String get noKeyFramesFound;

  /// No description provided for @noMovementCyclesFound.
  ///
  /// In en, this message translates to:
  /// **'No repetition data available to generate graphs.'**
  String get noMovementCyclesFound;

  /// No description provided for @desc_default.
  ///
  /// In en, this message translates to:
  /// **'Detailed description for this exercise is not available yet.'**
  String get desc_default;

  /// No description provided for @desc_tfl_st.
  ///
  /// In en, this message translates to:
  /// **'Lie comfortably on your back. Place your feet shoulder-width apart with your knees bent. Place the foot of the stretching leg on the opposite knee. Twist your torso to the side, towards the raised foot. Press your knee downward in the direction of the purple arrow. Hold for 15 seconds while feeling the stretch in the front and outer thigh.'**
  String get desc_tfl_st;

  /// No description provided for @desc_tflroll_rel.
  ///
  /// In en, this message translates to:
  /// **'Lie on your side with the foam roller positioned under your outer hip (TFL). Support your upper body with your bottom elbow and place your top foot on the floor in front of you for balance. Slowly roll up and down, applying pressure to release tension in the muscle.'**
  String get desc_tflroll_rel;

  /// No description provided for @desc_cheststretchlunge_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand sideways next to a wall. Bend the elbow of the arm closest to the wall to 90 degrees and place it against the wall. Step the leg on the same side forward into a lunge position. Bend your front knee and gently push your torso forward. Hold for 15 seconds while feeling the stretch in the front of your chest.'**
  String get desc_cheststretchlunge_ex;

  /// No description provided for @desc_cheststretchwall_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand facing a corner. Raise your arms to shoulder height with elbows bent at 90 degrees and place your forearms against the walls. Step one foot forward and gently lean your torso towards the corner. Hold for 15 seconds, feeling the stretch across your chest.'**
  String get desc_cheststretchwall_ex;

  /// No description provided for @desc_cheststretcharmlunge_ex.
  ///
  /// In en, this message translates to:
  /// **'Start in a standing position. Step forward into a lunge. Bend your elbow 90 degrees and place your arm against the wall. Push your chest toward the wall while opening your shoulder in the direction of the red arrows. Hold for 15 seconds, feeling the stretch in your chest muscles.'**
  String get desc_cheststretcharmlunge_ex;

  /// No description provided for @desc_scapularmoquadbackward_ex.
  ///
  /// In en, this message translates to:
  /// **'Get on your hands and knees with your hands shoulder-width apart and elbows straight. Be careful not to bend your elbows, and push the floor firmly with your palms to spread your shoulder blades wide apart. Focus on the movement of your shoulder blades and repeat.'**
  String get desc_scapularmoquadbackward_ex;

  /// No description provided for @desc_levaterscapular_st.
  ///
  /// In en, this message translates to:
  /// **'Sit upright on a chair and hold the edge of the seat with one hand to anchor your shoulder down. Tilt your head to the opposite side and gently rotate your chin down toward your armpit. Hold this position as you feel a stretch along the side and back of your neck.'**
  String get desc_levaterscapular_st;

  /// No description provided for @desc_scapularstability90t_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright and raise your arms to the sides to a 90-degree angle, forming a \'T\' shape. Roll your shoulders backward, keeping them down and not shrugged. Squeeze your shoulder blades toward your spine to engage your back muscles. Keep your chest open and focus on the movement of your shoulder blades while holding the position.'**
  String get desc_scapularstability90t_ex;

  /// No description provided for @desc_scapularstability90w_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright and bend your elbows to form a \'W\' shape with your arms. Roll your shoulders backward, keeping them down and not shrugged. Squeeze your shoulder blades toward your spine to engage your back muscles. Focus on the muscles in your lower back while keeping your chest open and holding the position.'**
  String get desc_scapularstability90w_ex;

  /// No description provided for @desc_scapularstabilityutinhibition_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright. Lightly shrug your shoulders toward your ears, then exhale as you deeply lower your shoulders toward the floor. Relax the tension in your upper trapezius and squeeze your back muscles, feeling as if you are drawing your shoulder blades toward your spine.'**
  String get desc_scapularstabilityutinhibition_ex;

  /// No description provided for @desc_scapularstabilityutactivation_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright with the backs of your hands facing forward. Shrug your shoulders up toward your ears as high as possible. Pause briefly to feel the contraction in your upper trapezius, then slowly relax and return to the starting position.'**
  String get desc_scapularstabilityutactivation_ex;

  /// No description provided for @desc_proneii_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie face down and extend your arms overhead to form an \'11\' shape. Rest your forehead gently on the floor. Exhale and lift both arms off the ground. Keep your shoulders from shrugging by pulling your shoulder blades down toward your hips, and feel the engagement in your lower back.'**
  String get desc_proneii_ex;

  /// No description provided for @desc_pronet_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie face down and extend your arms to the sides to form a \'T\' shape. Exhale and lift both arms off the floor. Squeeze the muscles in the middle of your back as if gathering your shoulder blades toward your spine, making sure not to shrug your shoulders.'**
  String get desc_pronet_ex;

  /// No description provided for @desc_pronew_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie face down and bend your elbows to form a \'W\' shape with your arms. Exhale and lift both arms off the floor. Pull your shoulder blades down toward your lower spine to engage your back muscles, ensuring your shoulders do not shrug.'**
  String get desc_pronew_ex;

  /// No description provided for @desc_proney_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie face down and extend your arms diagonally overhead to form a \'Y\' shape. Exhale and lift both arms off the floor. Pull your shoulder blades down toward your lower spine to prevent shrugging, and feel the engagement in your lower back.'**
  String get desc_proney_ex;

  /// No description provided for @desc_foamhipflexkneeflex_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with a foam roller under your hips. Inhale with both knees bent. As you exhale, gently lower one foot to the floor while pulling the opposite knee toward your chest. Maintain your breathing, feeling the engagement in your abs and the activation of your hip flexors.'**
  String get desc_foamhipflexkneeflex_ex;

  /// No description provided for @desc_foam_hipflexkneeext_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with a foam roller under your hips. Inhale with both feet extended toward the ceiling, and exhale as you lower and lift your legs. Bend one knee and hug it to your chest, while extending the other leg straight down toward the floor. Breathe while feeling the contraction of your abs and the relaxation of your hip flexors.'**
  String get desc_foam_hipflexkneeext_ex;

  /// No description provided for @desc_hipflexor_st.
  ///
  /// In en, this message translates to:
  /// **'Start in a half-kneeling lunge position. Ensure your knee does not collapse inward. With your upper body upright, bend your front knee to push your pelvis forward. Engage your core and gently lean your upper body backward. Feel the stretch in the front hip of the back leg, maintaining abdominal tension to prevent excessive arching of the lower back.'**
  String get desc_hipflexor_st;

  /// No description provided for @desc_foam_hipflexstre_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with the foam roller placed under your sacrum. Hug one knee to your chest with both hands. Extend the other leg straight and let it relax down toward the floor. Focus on the stretch in the front of the hip (iliopsoas) of the extended leg and breathe naturally.'**
  String get desc_foam_hipflexstre_ex;

  /// No description provided for @desc_foam_hiprfstre_ex.
  ///
  /// In en, this message translates to:
  /// **'Start in a lunge position with one knee on the floor. Place a cushion or pad under your knee for protection. With your upper body upright, gently push your pelvis forward. Grasp the foot of your back leg and pull it toward your buttocks. Maintain your breathing while feeling a deep stretch in the front of your thigh and hip area.'**
  String get desc_foam_hiprfstre_ex;

  /// No description provided for @desc_hipadductorbridgeball_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with your knees bent and place a ball between them. Squeeze the ball firmly with your inner thighs while lifting your hips. Engage your abs to align your body in a straight line, focusing on your inner thighs and glute muscles.'**
  String get desc_hipadductorbridgeball_ex;

  /// No description provided for @desc_hipadductorsideplanklv1_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your side with your top ankle resting on a bench or box, supporting your upper body with your forearm. Lift your hips using the inner thigh strength of your top leg to form a straight line from head to toe. Keep your bottom leg on the floor while maintaining tension in the adductors.'**
  String get desc_hipadductorsideplanklv1_ex;

  /// No description provided for @desc_hipadductorsideplanklv2_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your side with your top ankle on a bench, supporting your upper body with your elbow. Lift your hips using the strength of your top leg, while lifting your bottom leg off the floor with the knee bent and pulling it toward the top leg. Maintain a straight body line and feel the strong engagement in your inner thigh adductors.'**
  String get desc_hipadductorsideplanklv2_ex;

  /// No description provided for @desc_hipadductorsidelegraise_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your side. Bend your top knee and place your foot on the floor for support. Keep your bottom leg straight with your toes pulled toward you, then lift it toward the ceiling using your inner thigh muscles. Keep your pelvis stable and repeat the movement.'**
  String get desc_hipadductorsidelegraise_ex;

  /// No description provided for @desc_foam_hipcircle_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with a foam roller positioned under your sacrum and extend both legs toward the ceiling. With your toes pointed, draw large circles with both legs by opening them wide and bringing them back together. Focus on the smooth rotation of your hip joints while keeping your core engaged to prevent your lower back from arching.'**
  String get desc_foam_hipcircle_ex;

  /// No description provided for @desc_foam_hiprela.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with a foam roller placed under your hips. With your knees bent, slowly sway your legs from side to side. Breathe deeply and feel the relaxation in your hip joints and surrounding muscles.'**
  String get desc_foam_hiprela;

  /// No description provided for @desc_pelvicanteriortilt_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with your knees bent and feet flat on the floor. Inhale and gently arch your lower back, lifting it off the floor. Keep your tailbone anchored to the ground and focus on tilting your pelvis forward.'**
  String get desc_pelvicanteriortilt_ex;

  /// No description provided for @desc_foam_hiponecircle_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with a foam roller under your hips, facing the ceiling. Extend both legs straight on the floor, then lift one leg toward the ceiling and draw a circle in the air with your toes. Engage your core to stabilize your torso and prevent your pelvis from swaying, focusing on the smooth movement of your hip joint.'**
  String get desc_foam_hiponecircle_ex;

  /// No description provided for @desc_pelvicposteiortilt_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie comfortably on your back with your knees bent and feet on the floor. Exhale and engage your lower abs, pulling your navel toward the floor to press your lower back flat against the ground. Tilt your pelvis backward, feeling as if you are gently curling your tailbone upward.'**
  String get desc_pelvicposteiortilt_ex;

  /// No description provided for @desc_adductfrogleg_st.
  ///
  /// In en, this message translates to:
  /// **'Start on your hands and knees and spread your knees as wide as possible. Align your ankles with your knees or bring your toes together. With your palms on the floor and upper body lowered, gently push your hips back toward your heels. Maintain your breathing as you feel the deep stretch in your inner thighs.'**
  String get desc_adductfrogleg_st;

  /// No description provided for @desc_adductbackward_st.
  ///
  /// In en, this message translates to:
  /// **'Start on your hands and knees with your knees wider than shoulder-width. Extend the leg you want to stretch out to the side. Push against the floor with your palms to gently sit your hips back toward your heels. Breathe comfortably while feeling a deep stretch in your inner thigh.'**
  String get desc_adductbackward_st;

  /// No description provided for @desc_foam_hipadduct_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back looking at the ceiling with a foam roller placed under your hips. Relax your legs and spread your knees wide to the sides to start. Exhale and slowly bring your knees together using your inner thigh muscles (adductors). Be careful not to let your pelvis sway, and repeat the movement.'**
  String get desc_foam_hipadduct_ex;

  /// No description provided for @desc_latstretchquadruped_ex.
  ///
  /// In en, this message translates to:
  /// **'Start on your hands and knees. Slowly lower your hips toward your heels while extending your arms forward. Gently press your chest and armpits toward the floor, breathing deeply as you feel a refreshing stretch along the sides of your back (latissimus dorsi).'**
  String get desc_latstretchquadruped_ex;

  /// No description provided for @desc_scapularretraction_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright with your arms bent at chest height. Pull your elbows back to squeeze your shoulder blades firmly toward your spine. Open your chest and focus on the contraction of your back muscles, ensuring your shoulders do not shrug upwards.'**
  String get desc_scapularretraction_ex;

  /// No description provided for @desc_quadrupedchin_ex.
  ///
  /// In en, this message translates to:
  /// **'Start in a quadruped position with your gaze facing the floor. Gently tuck your chin in towards your neck as if making a \'double chin\' to align your cervical spine. Ensure your head does not drop or lift, and feel the lengthening of the back of your neck.'**
  String get desc_quadrupedchin_ex;

  /// No description provided for @desc_quadbackward_ex.
  ///
  /// In en, this message translates to:
  /// **'Start in a quadruped position. Gently push the floor away with your palms and slowly move your hips back toward your heels while relaxing your glutes. Maintain a neutral spine, ensuring your lower back does not round or arch. Focus on the movement of your hip joints and repeat.'**
  String get desc_quadbackward_ex;

  /// No description provided for @desc_quadrupedheadrot_ex.
  ///
  /// In en, this message translates to:
  /// **'Start in a quadruped position with your hands under your shoulders and knees under your hips. Straighten your spine and look down at the floor. Keep your torso stable and be careful not to lift or drop your head. Slowly rotate your head around the axis of your spine to look over your shoulder. Focus on the movement of your neck as you return to the center.'**
  String get desc_quadrupedheadrot_ex;

  /// No description provided for @desc_catcamel_ex.
  ///
  /// In en, this message translates to:
  /// **'Start in a quadruped position. Push the floor away with your palms and round your back, lifting your spine toward the ceiling. Look at your navel and feel your shoulder blades spreading apart. Conversely, lower your navel toward the floor and look forward.'**
  String get desc_catcamel_ex;

  /// No description provided for @desc_quadforward_ex.
  ///
  /// In en, this message translates to:
  /// **'Start in a quadruped position. Support your weight with your palms and slowly shift your body forward. Engage your core to maintain a neutral spine and prevent swaying. Move forward until your shoulders represent past your wrists, then return to the starting position.'**
  String get desc_quadforward_ex;

  /// No description provided for @desc_supineelechinrot_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with your arms comfortably overhead. Gently tuck your chin toward your neck to create a \'double chin\' and align your cervical spine. While maintaining the tuck, slowly rotate your head from side to side. Breathe while focusing on the lengthening sensation in the back of your neck.'**
  String get desc_supineelechinrot_ex;

  /// No description provided for @desc_supinechinele_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with your hands resting comfortably on your stomach. Gaze toward the ceiling and gently tuck your chin toward your neck, as if creating a \'double chin,\' to align your cervical spine. Ensure your head does not lift off the floor, and focus on the sensation of the back of your neck lengthening toward the ground.'**
  String get desc_supinechinele_ex;

  /// No description provided for @desc_supine_headrot_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie comfortably on your back. Gently tuck your chin toward your neck to lengthen and align the back of your neck. While maintaining the chin tuck, slowly rotate your head from side to side. Ensure your chin does not lift, and focus on the movement of the deep neck muscles.'**
  String get desc_supine_headrot_ex;

  /// No description provided for @desc_supinechin_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie comfortably on your back. Gaze toward the ceiling and gently tuck your chin toward your neck to align your cervical spine, as if making a \'double chin.\' Ensure the back of your head does not lift off the floor, and feel the lengthening sensation in the back of your neck.'**
  String get desc_supinechin_ex;

  /// No description provided for @desc_supine_headelechin_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back and lift your head about 1-2cm off the floor. Look at your knees and tuck your chin toward your collarbone to contract the deep neck muscles. Reach your fingertips toward your feet to prevent your shoulders from shrugging and hold the position.'**
  String get desc_supine_headelechin_ex;

  /// No description provided for @desc_rhomboidstretchquadruped_ex.
  ///
  /// In en, this message translates to:
  /// **'Start in a quadruped position. With your palm facing the ceiling, reach the arm you want to stretch deep under the opposite armpit. Feel the stretch in your upper back and maintain your breathing.'**
  String get desc_rhomboidstretchquadruped_ex;

  /// No description provided for @desc_gluteusmaxfroglift_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with the soles of your feet touching and knees open to the sides in a frog position. Press the outer edges of your feet into the floor to lift your hips toward the ceiling. Engage your core to prevent arching your lower back and focus on squeezing your buttocks firmly.'**
  String get desc_gluteusmaxfroglift_ex;

  /// No description provided for @desc_gluteusmaxdfkneflexleglift_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your stomach with your forehead resting on your hands. Bend one knee to 90 degrees and flex your foot, pulling your toes toward your shin. Lift your thigh off the floor by pushing your foot toward the ceiling, focusing on squeezing your buttocks. Keep your core engaged to prevent arching your lower back.'**
  String get desc_gluteusmaxdfkneflexleglift_ex;

  /// No description provided for @desc_gluteusmaxdfkneextleglift_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your stomach with your forehead resting on your hands. Keep your knee straight and pull your toes toward your shins. Lift your leg toward the ceiling using the strength of your glute muscles. Engage your core to stabilize your pelvis and prevent your lower back from arching excessively.'**
  String get desc_gluteusmaxdfkneextleglift_ex;

  /// No description provided for @desc_gluteusmaxpfkneflexleglift_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your stomach with your forehead resting on your hands. Bend one knee to 90 degrees and keep your toes pointed toward the ceiling. Lift your thigh off the floor using the strength of your glute muscles. Engage your core to prevent your lower back from arching and focus on the contraction of your buttocks.'**
  String get desc_gluteusmaxpfkneflexleglift_ex;

  /// No description provided for @desc_gluteusmaxopfkneextleglift_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your stomach with your forehead resting on your hands. Keep your knee straight and point your toes toward the ceiling. Lift your leg toward the ceiling using the strength of your glute muscles. Engage your core to stabilize your pelvis and prevent your lower back from arching excessively.'**
  String get desc_gluteusmaxopfkneextleglift_ex;

  /// No description provided for @desc_gluteusmaxstandleglift_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright facing a wall and place your hands on it for balance. With one knee bent at 90 degrees, lift your leg backward using the strength of your glute muscles. Engage your core to prevent your lower back from arching excessively, ensure your upper body remains stable, and repeat the movement.'**
  String get desc_gluteusmaxstandleglift_ex;

  /// No description provided for @desc_sitkneeupdown_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit upright on a chair and straighten one leg. Keep your front and inner thigh muscles engaged while performing short up-and-down pulses with your leg. Ensure your knee remains straight throughout the movement and focus on the stimulation in your thigh muscles.'**
  String get desc_sitkneeupdown_ex;

  /// No description provided for @desc_sitkneeextband_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit upright on a chair with a resistance band looped around your ankle and anchored to the chair leg behind you. Slowly extend your knee using your front thigh muscles until your leg is straight. Engage your core to stabilize your upper body and prevent your lower back from arching, focusing on fully contracting your inner thigh muscles.'**
  String get desc_sitkneeextband_ex;

  /// No description provided for @desc_bridgekneeext_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with one knee bent and the other leg straight on the floor. Pull your toes toward you, then use your front thigh muscles to lift your leg toward the ceiling and slowly lower it back down. Focus on keeping your knee fully extended to prevent it from bending.'**
  String get desc_bridgekneeext_ex;

  /// No description provided for @desc_bridgekneeext_exhold.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with one knee bent. Straighten the other leg and slightly lift your hips off the floor. Engage your front thigh muscles to keep the knee fully extended and hold the position, ensuring your leg does not touch the floor. Keep your core engaged to prevent your lower back from arching.'**
  String get desc_bridgekneeext_exhold;

  /// No description provided for @desc_bridgekneeextcircle_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with one knee bent. Straighten the other leg and lift your hips off the floor. Engage your front thigh muscles to keep the knee locked, and draw small circles in the air with your toes. Engage your core to keep your body stable and prevent your pelvis from swaying.'**
  String get desc_bridgekneeextcircle_ex;

  /// No description provided for @desc_towelkneeext_exhold.
  ///
  /// In en, this message translates to:
  /// **'Sit on the floor with your legs extended and place a rolled-up towel under the knee you want to exercise. Engage your front thigh muscles to gently press the back of your knee down into the towel. Feel your knee fully straighten and hold the contraction.'**
  String get desc_towelkneeext_exhold;

  /// No description provided for @desc_foamkneeext_exhold.
  ///
  /// In en, this message translates to:
  /// **'Sit on the floor and place a foam roller under the knee you wish to exercise. Bend the other knee and place your hands behind your hips for support. Pull your toes toward your shins and engage your front thigh muscles to straighten your knee, lifting your heel off the floor. Maintain the fully straightened position.'**
  String get desc_foamkneeext_exhold;

  /// No description provided for @desc_deadliftwallsingleleg_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand sideways to a wall and place your hand on it for balance. Keep a slight bend in your standing knee. Hinge at your hips to lean your torso forward while simultaneously extending your other leg straight back. Maintain a straight line from your head to your heel, focusing on the tension in your hamstrings and glutes.'**
  String get desc_deadliftwallsingleleg_ex;

  /// No description provided for @desc_deadliftsingleleg_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright and shift your weight onto one leg to find your balance. With a slight bend in your standing knee, hinge at your hips to lower your torso while extending the other leg straight back. Maintain a straight line from head to heel, feeling the tension in your hamstrings and glutes, then return to the starting position.'**
  String get desc_deadliftsingleleg_ex;

  /// No description provided for @desc_deadliftsinglelegfixed_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright and rest one foot behind you on a chair or bench for balance. Shift your weight onto your front leg. Keep your spine straight and hinge at the hips to lower your upper body. Feel the tension in the hamstrings and glutes of the supporting leg, then return to the starting position.'**
  String get desc_deadliftsinglelegfixed_ex;

  /// No description provided for @desc_deadbug_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with arms extended toward the ceiling and legs raised with knees bent at 90 degrees. Engage your core firmly to keep your lower back pressed against the floor. Exhale as you slowly extend your opposite arm and leg toward the ground, then return to the starting position, ensuring your back stays flat.'**
  String get desc_deadbug_ex;

  /// No description provided for @desc_balldeadbug_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back on the floor and hold an exercise ball between your hands and knees. Engage your core to keep your lower back flat, then extend your opposite arm and leg toward the floor. Maintain firm pressure on the ball with the remaining hand and knee to stabilize it, then slowly return to the starting position.'**
  String get desc_balldeadbug_ex;

  /// No description provided for @desc_deadbugcore_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on the mat with your knees bent and feet flat on the floor. Inhale deeply and hold for 15 seconds. 2. Exhale fully, tilting your pelvis backward and pulling your navel toward your spine. 3. Tighten your sphincter and brace your sides while maintaining abdominal tension. Extend your legs toward the ceiling and reach your arms forward. 4. Keep your chin tucked and continue breathing into your ribcage. Finally, focus on maintaining this \'core lock\' position for 20 seconds without moving your limbs.'**
  String get desc_deadbugcore_ex;

  /// No description provided for @desc_ecalfraiseev_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright with your feet shoulder-width apart. When lifting your heels, be careful not to let your ankles roll inward. Focus on the outer calf muscles by lifting through the outer edges of your feet (toward the little toes).'**
  String get desc_ecalfraiseev_ex;

  /// No description provided for @desc_incalfraise_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright with your feet shoulder-width apart. As you lift your heels, shift your weight toward the outer edges of your feet (little toes), creating a sensation that the soles are facing each other. Focus on the inner calf muscles while ensuring your ankles remain stable and do not roll excessively.'**
  String get desc_incalfraise_ex;

  /// No description provided for @desc_calrasie_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright with your feet hip-width apart. Push through your toes to lift your heels high off the floor. Distribute your weight evenly across your toes to keep your ankles stable. Focus on the contraction in your calf muscles, then slowly return to the starting position.'**
  String get desc_calrasie_ex;

  /// No description provided for @desc_kneeflecalfraise_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright and bend your knees slightly into a partial squat. Maintaining this bent-knee position, lift your heels as high as possible and slowly lower them. This variation targets the soleus, the deep muscle of the calf.'**
  String get desc_kneeflecalfraise_ex;

  /// No description provided for @desc_heelraiseball_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright and place a small ball (like a tennis ball) between your heels. Squeeze the ball firmly to keep it in place as you slowly lift your heels off the floor. Ensure your ankles do not roll outward and focus on engaging the inner calf muscles.'**
  String get desc_heelraiseball_ex;

  /// No description provided for @desc_obliquelunge_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand tall and step one foot back diagonally, bending your knees (like a curtsy). Engage your core to keep your pelvis facing forward without twisting, then slowly lower yourself and rise back up.'**
  String get desc_obliquelunge_ex;

  /// No description provided for @desc_reverselunge_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright with your feet together. Take a long step back with one foot and lower yourself until both knees are at a 90-degree angle. Ensure your knees do not cave inward. Keep your torso upright without leaning forward, and push off firmly with your front heel to return to the starting position.'**
  String get desc_reverselunge_ex;

  /// No description provided for @desc_minilunge_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright with your hands clasped in front of your chest. With your feet in a split stance (or taking a small step), slightly bend your knees to lower your hips (about 30-45 degrees). Perform the movement within a short range of motion instead of a deep lunge to engage your thigh muscles while minimizing stress on your knees.'**
  String get desc_minilunge_ex;

  /// No description provided for @desc_sidelunge_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright and step one foot wide to the side. Hinge at the hips of the stepping leg to sit back, while bending the opposite knee. Feel the stretch in the inner thigh of the stepping leg and the strength in your glutes, then push off the ground to return to the starting position.'**
  String get desc_sidelunge_ex;

  /// No description provided for @desc_forwardlunge_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright and step forward, lowering your hips until both knees form a 90-degree angle. Ensure your front knee does not collapse inward. Keep your torso upright and push firmly off your front heel to return to the starting position. Keep your knee behind your toes and focus on engaging your thighs and glutes.'**
  String get desc_forwardlunge_ex;

  /// No description provided for @desc_lungetwistbackward_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright and step one foot back into a lunge position. Lower your hips without letting your knee collapse inward, while twisting your torso toward your front leg. Engage your core for balance, follow the rotation with your gaze, and feel the engagement in your obliques and spine.'**
  String get desc_lungetwistbackward_ex;

  /// No description provided for @desc_lungetwistforward_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright and step forward into a lunge position. As you lower your hips, twist your torso toward your front leg, making sure your knee does not collapse inward. Engage your core to maintain balance, follow the rotation with your gaze, and feel the engagement in your obliques.'**
  String get desc_lungetwistforward_ex;

  /// No description provided for @desc_neckstretcharmopen_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit or stand upright. Extend one arm to the side with your palm facing down. Gently tilt your head toward the opposite shoulder to stretch the side of your neck. Keep your shoulder down and reach out through your fingertips to feel the stretch.'**
  String get desc_neckstretcharmopen_ex;

  /// No description provided for @desc_necktractionocciput_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit upright and interlace your fingers behind your head, cupping the base of your skull. Gently pull your head upward to lengthen the back of your neck while slightly tucking your chin. Keep your shoulders relaxed and down, focusing on stretching the cervical spine.'**
  String get desc_necktractionocciput_ex;

  /// No description provided for @desc_neckisometriclateral_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit upright and place one palm against the side of your head. Push your head into your hand while resisting the pressure, ensuring your head remains still and upright. Make sure your head doesn\'t tilt and your shoulders stay down, focusing on the tension in the side of your neck.'**
  String get desc_neckisometriclateral_ex;

  /// No description provided for @desc_neckisometricextension_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit upright and interlace your fingers behind your head. Push the back of your head into your hands while resisting with your arms, ensuring your head remains stationary. Keep your chin tucked and focus on the tension in the muscles at the back of your neck.'**
  String get desc_neckisometricextension_ex;

  /// No description provided for @desc_neckisometricrotation_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit upright and place your hand against your temple. Apply pressure as if trying to rotate your head towards your hand, but resist with your hand so your head remains still. Keep your torso steady and feel the tension in your neck muscles.'**
  String get desc_neckisometricrotation_ex;

  /// No description provided for @desc_necktractionchin_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit upright, make fists, and place them under your chin. Gently push your chin upward with your fists to stretch the front of your neck. Focus on elongating your neck upward rather than tilting your head back excessively, and ensure your shoulders remain relaxed.'**
  String get desc_necktractionchin_ex;

  /// No description provided for @desc_neckextensionrange_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit upright with your spine straight. Place both hands on your chest to keep them steady. Slowly tilt your head back, directing your gaze toward the ceiling. Keep your mouth gently closed and feel the stretch in the front of your neck. Move only within a pain-free range, then slowly return to the starting position.'**
  String get desc_neckextensionrange_ex;

  /// No description provided for @desc_neckrotationrange_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit upright with your spine straight. Place both hands on your chest to stabilize your torso. Slowly turn your head to one side, bringing your chin towards your shoulder. Ensure your body does not rotate with you, and let your gaze naturally follow the movement. Move only within a pain-free range, then return to the center and repeat on the other side.'**
  String get desc_neckrotationrange_ex;

  /// No description provided for @desc_monsterwalkside_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand in a squat position with your knees slightly bent. Step one foot wide to the side. Relax the trailing foot as it follows, but maintain enough distance to keep tension on the band. Ensure your knees do not collapse inward and feel the engagement in your outer glutes.'**
  String get desc_monsterwalkside_ex;

  /// No description provided for @desc_monsterwalkforward_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand in a partial squat position with knees slightly bent. Step one foot forward and out diagonally. Maintain constant tension on the band by keeping your feet apart as you move. Ensure your knees do not collapse inward and focus on engaging your glutes and thighs.'**
  String get desc_monsterwalkforward_ex;

  /// No description provided for @desc_monsterwalkstationaryforward_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand in a squat position with your knees slightly bent. Maintaining your stance, step one foot forward and then return it to the starting position. Keep constant tension on the band throughout the movement. Ensure the knee of your standing leg does not collapse inward and focus on engaging your glutes and thighs.'**
  String get desc_monsterwalkstationaryforward_ex;

  /// No description provided for @desc_ankleeversionseatedband_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit with your legs extended and wrap the band around your foot. Hold the band with your opposite hand to create resistance from the inside. Keeping your heel on the floor, push your toes outward against the band. Make sure your leg and knee remain stationary to isolate the movement to your ankle.'**
  String get desc_ankleeversionseatedband_ex;

  /// No description provided for @desc_ankleinversionseatedband_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit with your legs extended and wrap the band around your foot. Pull the band outward to create resistance. Keeping your heel on the floor, turn the sole of your foot inward against the band. Keep your leg stationary to isolate the movement to your ankle.'**
  String get desc_ankleinversionseatedband_ex;

  /// No description provided for @desc_anklemobilitywriting_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit with your legs extended and elevate your ankle on a foam roller or pillow so your foot is off the floor. Imagine your big toe is a pen and write letters (alphabet or numbers) in the air. Keep your leg stationary to isolate the movement to your ankle, making the motions as large and smooth as possible.'**
  String get desc_anklemobilitywriting_ex;

  /// No description provided for @desc_anklemobilitybandlunge_ex.
  ///
  /// In en, this message translates to:
  /// **'Place one foot on a step or bench with a resistance band looped around your ankle (below the ankle bone). Keep your heel firmly planted and shift your weight forward to drive your knee past your toes. Move within a pain-free range to improve ankle flexibility, ensuring your heel does not lift.'**
  String get desc_anklemobilitybandlunge_ex;

  /// No description provided for @desc_anklemobilityplantarflexionband_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit with your legs extended and place your ankle on a foam roller. Loop a resistance band around the ball of your foot and hold the ends to create tension. Push your toes downward (point your foot) against the resistance. Engage your calf muscles and slowly return to the starting position.'**
  String get desc_anklemobilityplantarflexionband_ex;

  /// No description provided for @desc_anklemobilitystandingdorsiflexionband_ex.
  ///
  /// In en, this message translates to:
  /// **'Anchor a resistance band behind you and loop it around your front ankle (below the ankle bone). In a lunge position, keep your heel flat on the floor and drive your knee forward past your toes. Allow the band to pull your ankle joint backward to improve mobility and range of motion.'**
  String get desc_anklemobilitystandingdorsiflexionband_ex;

  /// No description provided for @desc_anklemobilityseateddorsiflexionband_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit with your legs extended and rest your ankle on a foam roller. Loop a resistance band around the top of your foot, anchoring it in front of you to create resistance. Keeping your heel stationary, pull your toes firmly toward your shin. Ensure your knee remains straight and feel the engagement in the front of your shin.'**
  String get desc_anklemobilityseateddorsiflexionband_ex;

  /// No description provided for @desc_footmuscle_rel.
  ///
  /// In en, this message translates to:
  /// **'Stand upright and place one foot on a massage tool (such as a stick). Apply slight body weight and slowly roll the sole of your foot back and forth. Press down gently on any tight or tender spots, then raise and lower your toes to softly release tension in your foot muscles.'**
  String get desc_footmuscle_rel;

  /// No description provided for @desc_seatbandrow_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright and hold the band with both hands. With your back straight and chest open, pull the band by driving your elbows back. Keep your shoulders down to avoid shrugging, and squeeze your shoulder blades toward your spine to strongly engage your back muscles.'**
  String get desc_seatbandrow_ex;

  /// No description provided for @desc_bandhight_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright holding the band with both hands above your head. With elbows slightly bent, pull the band apart to the sides. Keep your shoulders down to avoid shrugging, and focus on squeezing your shoulder blades together to engage your upper back.'**
  String get desc_bandhight_ex;

  /// No description provided for @desc_bandpullquadruped_ex.
  ///
  /// In en, this message translates to:
  /// **'Start in a quadruped position with your hands and knees on a bench or long chair. Hold the band with one hand and pull your elbow back, grazing your ribs. Engage your core to prevent your torso from rotating or hips from shifting, and focus on the engagement in your back muscles.'**
  String get desc_bandpullquadruped_ex;

  /// No description provided for @desc_bandpulltrunkextension_ex.
  ///
  /// In en, this message translates to:
  /// **'Anchor the band and hold it with both hands, preparing in a standing position. Engage your core and use your glutes and lower back to straighten your torso and rise. Keep your spine straight to avoid rounding and feel the engagement in your back muscles.'**
  String get desc_bandpulltrunkextension_ex;

  /// No description provided for @desc_bandpulltrunkrotation_ex.
  ///
  /// In en, this message translates to:
  /// **'Anchor the band low and stand sideways, holding the band with your hands. Keep your arms straight and pull the band diagonally upward by rotating your torso. Focus on twisting with your core and obliques rather than using arm strength, and keep your hips and lower body firmly planted.'**
  String get desc_bandpulltrunkrotation_ex;

  /// No description provided for @desc_bandpullapart_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright and hold the band with both hands extended in front of your chest. Pull the band apart to the sides, as well as diagonally up and down. Keep your shoulders down to avoid shrugging, and focus on squeezing your shoulder blades toward your spine to engage your back muscles.'**
  String get desc_bandpullapart_ex;

  /// No description provided for @desc_bandpullstandingrow1_ex.
  ///
  /// In en, this message translates to:
  /// **'Anchor the band to a door frame, bend your knees, and lean your upper body forward. With your waist bent forward and back straight, pull your elbows back as if grazing your ribs. Ensure your back does not round or shoulders roll inward, and feel the stimulation in your back muscles by squeezing your shoulder blades.'**
  String get desc_bandpullstandingrow1_ex;

  /// No description provided for @desc_bandpullstandingrow2_ex.
  ///
  /// In en, this message translates to:
  /// **'Anchor the band in front of you and stand upright holding the ends. With your knees slightly bent for stability, pull the band back, keeping your elbows close to your sides. Engage your core to keep your torso steady, and focus on squeezing your shoulder blades together to work your back muscles.'**
  String get desc_bandpullstandingrow2_ex;

  /// No description provided for @desc_bandpullfacepull_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright and hold the band with both hands. Keeping your elbows at shoulder height, pull the band toward your face (forehead or ears). Keep your shoulders down to avoid shrugging, and squeeze your shoulder blades toward your spine to strongly engage your upper back and rear shoulders.'**
  String get desc_bandpullfacepull_ex;

  /// No description provided for @desc_briddog_ex.
  ///
  /// In en, this message translates to:
  /// **'Start on your hands and knees in a tabletop position. Engage your core to keep your back flat and prevent arching. Simultaneously extend your opposite arm and leg outward. Focus on maintaining balance and stability without letting your torso tilt, reaching your arm and leg as far as possible.'**
  String get desc_briddog_ex;

  /// No description provided for @desc_wallarmelev_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand with your back and hips against a wall, stepping your feet slightly forward. Bend your elbows to 90 degrees at shoulder height and rotate your arms back so your fingers touch the wall. Engage your core to keep your lower back flat against the wall, then slowly slide your arms overhead and back down.'**
  String get desc_wallarmelev_ex;

  /// No description provided for @desc_wallarmelevheadrot_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand with your back and hips against the wall and gently tuck your chin to align your posture. Slowly raise one arm overhead while rotating your head to follow your hand with your gaze. Engage your core to keep your lower back flat against the wall, and focus on the smooth coordination between your neck and shoulder.'**
  String get desc_wallarmelevheadrot_ex;

  /// No description provided for @desc_wallarmelevchinin_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand with your back and hips pressed against the wall, and gently tuck your chin to align your neck. Slowly raise one arm overhead. Engage your core to keep your lower back flat against the wall and ensure your chin remains tucked throughout the movement.'**
  String get desc_wallarmelevchinin_ex;

  /// No description provided for @desc_wallfacingpushheadrot_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand facing a wall with both hands placed at shoulder height. Gently push against the wall with the pinky sides of your hands and raise them above your head to stabilize your shoulder blades flat against your back. Maintaining this pressure, slowly rotate your head from side to side. Ensure your shoulders do not shrug and your torso remains stationary, focusing on the movement of your neck joints.'**
  String get desc_wallfacingpushheadrot_ex;

  /// No description provided for @desc_wallsilde_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand facing a wall with the pinky sides of your hands resting against it. Maintain gentle pressure pushing into the wall with your pinky sides as you slowly slide your arms upward. Engage your underarms to keep your shoulders down, and keep your core tight to prevent your lower back from arching excessively as you return.'**
  String get desc_wallsilde_ex;

  /// No description provided for @desc_bridgewband_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with knees bent and feet flat. Place the band across your hips, pinning the ends to the floor with your hands. Drive through your heels to lift your hips toward the ceiling, ensuring your lower back becomes straight. Squeeze your glutes against the band\'s resistance, being careful not to over-arch your lower back.'**
  String get desc_bridgewband_ex;

  /// No description provided for @desc_bridgewball_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with knees bent and feet flat, placing a ball between your knees. Squeeze the ball to engage your inner thighs, then drive through your heels to lift your hips toward the ceiling. Focus on the tension in your glutes and inner thighs, avoiding over-arching your lower back.'**
  String get desc_bridgewball_ex;

  /// No description provided for @desc_bridgeoneleglift_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with your knees bent. Prepare by bending one leg and aligning it with the height of the opposite knee. Drive through the heel of your supporting foot to lift your hips. Engage your core to keep your pelvis from tilting to one side, and feel the strong contraction in the glutes of the supporting leg.'**
  String get desc_bridgeoneleglift_ex;

  /// No description provided for @desc_bridge_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with your knees bent and feet hip-width apart. Drive through your heels to lift your hips toward the ceiling. Engage your core to prevent your lower back from arching excessively, and focus on squeezing your glutes at the top.'**
  String get desc_bridge_ex;

  /// No description provided for @desc_antscalene_st.
  ///
  /// In en, this message translates to:
  /// **'Sit or stand upright and place your hands crossed just below your collarbone, pressing down gently. While keeping your chest anchored, slowly turn your head and look diagonally away to stretch the front of your neck. Push your chin toward the ceiling to deepen the stretch in the anterior scalene muscles.'**
  String get desc_antscalene_st;

  /// No description provided for @desc_midscalene_st.
  ///
  /// In en, this message translates to:
  /// **'Sit or stand upright and place your hands crossed just below your collarbone, pressing down gently. Anchoring your upper body, keep your gaze forward and tilt your head to the side, bringing your ear toward your shoulder. Ensure your shoulder does not lift and feel the stretch along the side of your neck.'**
  String get desc_midscalene_st;

  /// No description provided for @desc_postscalene_st.
  ///
  /// In en, this message translates to:
  /// **'Sit or stand upright and place your hands crossed just below your collarbone, pressing down gently. With your upper body anchored, rotate your head to the same side and look toward your armpit. Feel the deep relaxation in the front of your neck as if pulling the back of your head toward the shoulder opposite your anchored hands.'**
  String get desc_postscalene_st;

  /// No description provided for @desc_sideplank_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your side with your forearm on the mat, ensuring your elbow is directly under your shoulder. Engage your core and glutes to lift your hips, forming a straight line from your head to your heels. Hold the position, making sure your hips do not sag or push backward.'**
  String get desc_sideplank_ex;

  /// No description provided for @desc_sideplankkneebenthalf_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your side with your elbow directly under your shoulder and knees bent at 90 degrees. Engage your core and glutes to lift your hips off the floor, creating a straight line from your head to your knees. Hold this position, ensuring you do not collapse into your shoulder or let your hips sag.'**
  String get desc_sideplankkneebenthalf_ex;

  /// No description provided for @desc_sideplankkneeextendedhalf_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your side with your elbow on the floor, straightening both knees and extending your legs in a straight line. Position your elbow directly under your shoulder. Engage your core and glutes to lift both legs, keeping a straight line to your toes, and hold.'**
  String get desc_sideplankkneeextendedhalf_ex;

  /// No description provided for @desc_sideplankkneeextendedarmextended_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your side with your elbow on the floor and legs extended straight. Engage your core and glutes to lift your hips while extending your top arm straight toward the ceiling. Keep your arms and legs straight, and hold the position, balancing to prevent your torso from swaying.'**
  String get desc_sideplankkneeextendedarmextended_ex;

  /// No description provided for @desc_flexuppertrapezius_st.
  ///
  /// In en, this message translates to:
  /// **'Sit upright on a chair and hold the bottom of the seat with one hand to anchor your shoulder down. Turn your head toward the anchored hand, grasp the side of your head on that same side, and pull it toward the opposite collarbone. Keep your anchored shoulder down to prevent shrugging, and feel the deep stretch in the back of your neck and upper shoulder.'**
  String get desc_flexuppertrapezius_st;

  /// No description provided for @desc_sideuppertrapezius_st.
  ///
  /// In en, this message translates to:
  /// **'Sit upright on a chair and hold the bottom of the seat with one hand to anchor your shoulder down. Keeping your gaze forward, hold the side of your head on the same side as the anchored hand, and gently tilt it toward the opposite shoulder. Ensure your anchored shoulder does not rise by holding firm, and feel the stretch along the side of your neck and upper shoulder.'**
  String get desc_sideuppertrapezius_st;

  /// No description provided for @desc_superman_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie face down on the mat with your hands positioned near your face. Engage your core and glutes to simultaneously lift your upper body and legs off the floor. Keep your gaze down to avoid straining your neck, and feel the contraction throughout your back and glutes.'**
  String get desc_superman_ex;

  /// No description provided for @desc_supermanoneleglift_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie face down on the mat with your arms and legs fully extended. Engage your core to protect your lower back, then slowly lift one leg and the opposite arm simultaneously. Ensure your pelvis remains pressed against the floor to prevent your torso from twisting, and keep your knee and elbow straight to feel the engagement in your glutes and lower back.'**
  String get desc_supermanoneleglift_ex;

  /// No description provided for @desc_ballwsquat_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright and place a ball between your knees. Squeeze the ball firmly with your inner thighs and lower your hips into a squat position. Keep your core engaged to maintain a straight spine, and sustain the squeeze on the ball as you rise back up.'**
  String get desc_ballwsquat_ex;

  /// No description provided for @desc_squat_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright with your feet shoulder-width apart and hands clasped in front of your chest. Lower your hips back and down as if sitting in an invisible chair. Ensure your knees do not cave inward or extend excessively past your toes. Keep your back straight and drive through your heels to return to the starting position.'**
  String get desc_squat_ex;

  /// No description provided for @desc_widesquat_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand with your feet wider than shoulder-width apart and toes pointing outward at a 45-degree angle. Keep your back straight and lower your hips, ensuring your knees push out toward your toes. Focus on the engagement in your inner thighs and glutes, avoiding any inward collapse of the knees.'**
  String get desc_widesquat_ex;

  /// No description provided for @desc_minisquat_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright with your feet shoulder-width apart and hands clasped in front of your chest. Lower your hips slightly by bending your knees to about a 45-degree angle. Engage your core to prevent your lower back from arching excessively, and feel the tension in your front thighs as you return to the starting position.'**
  String get desc_minisquat_ex;

  /// No description provided for @desc_smosquat_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand with your feet wider than shoulder-width apart and toes pointing outward at about 45 degrees. Keep your upper body upright and lower your hips deep, ensuring your knees track toward your toes. Focus on the deep engagement in your inner thighs and glutes, and squeeze your glutes strongly as you rise.'**
  String get desc_smosquat_ex;

  /// No description provided for @desc_dumbellsquat_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand with feet shoulder-width apart, holding a dumbbell (or kettlebell) with both hands at chest height. Keep your back straight and core engaged as you lower your hips back and down. Ensure the weight stays close to your body and your torso doesn\'t lean forward excessively, then drive through your feet to return to the starting position.'**
  String get desc_dumbellsquat_ex;

  /// No description provided for @desc_squatonelegfixedquadriceps_ex.
  ///
  /// In en, this message translates to:
  /// **'Place the top of one foot on a bench or chair behind you for support. Keeping your torso upright, slowly lower your hips by bending your standing leg. Ensure your knee stays aligned with your toes, and focus on the tension in your front thigh (quadriceps) as you push back up to the starting position.'**
  String get desc_squatonelegfixedquadriceps_ex;

  /// No description provided for @desc_squatonelegfixedglute_ex.
  ///
  /// In en, this message translates to:
  /// **'Place the top of one foot on a bench behind you and lean your upper body slightly forward to shift your weight to your glutes. Lower your hips deep by bending your front knee as if sitting back. Keep your weight on your front heel, engage your glutes, and rise by pushing your head diagonally upward.'**
  String get desc_squatonelegfixedglute_ex;

  /// No description provided for @desc_achillesstretchwall_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand facing a wall and place your hands on it at shoulder height. Step one leg back, keeping the knee straight, and bend your front knee to lean your body toward the wall. Ensure your back heel remains flat on the floor, and feel the deep stretch in your calf and Achilles tendon.'**
  String get desc_achillesstretchwall_ex;

  /// No description provided for @desc_serratusanteriorpushpluselbow_ex.
  ///
  /// In en, this message translates to:
  /// **'Start on your hands and knees. Bend your elbows, then strongly push against the floor with your elbows to round your upper back and spread your shoulder blades apart. Engage your core to prevent your lower back from arching, and feel the contraction in the muscles under your armpits (serratus anterior).'**
  String get desc_serratusanteriorpushpluselbow_ex;

  /// No description provided for @desc_serratusanteriorpushplus_ex.
  ///
  /// In en, this message translates to:
  /// **'Start on your hands and knees in a tabletop position. Keeping your elbows straight, push the floor away firmly with your hands to round your upper back and spread your shoulder blades apart. Then slowly lower your chest to bring your shoulder blades together. Ensure your elbows remain locked throughout the movement and focus on the muscles under your armpits.'**
  String get desc_serratusanteriorpushplus_ex;

  /// No description provided for @desc_serratusanteriorsupinepushplusband_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with knees bent, wrap the band behind your back (at the shoulder blades), and extend your arms straight toward the ceiling holding the ends. Keeping your elbows locked, push your fists upward as if punching the ceiling to lift the inferior angle of your shoulder blades off the floor. Slowly lower your shoulders back down against the resistance, feeling the stimulation in the muscles under your armpits.'**
  String get desc_serratusanteriorsupinepushplusband_ex;

  /// No description provided for @desc_serratusanteriorsupinepushplus_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with knees bent and extend your arms straight toward the ceiling. Keeping your elbows fully extended, push your fingertips upward as if poking the ceiling to lift the inferior angle of your shoulder blades off the floor. Slowly return to the starting position, feeling the engagement in the inner underarm muscles (serratus anterior).'**
  String get desc_serratusanteriorsupinepushplus_ex;

  /// No description provided for @desc_serratusanteriorstandingpushplusband_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright with the band wrapped around your upper back, holding the ends in your hands. Extend your arms straight forward at shoulder height. Keeping your elbows locked, push your fists further forward to spread your shoulder blades apart. Slowly return to the starting position, maintaining control against the band\'s resistance.'**
  String get desc_serratusanteriorstandingpushplusband_ex;

  /// No description provided for @desc_shouldermoflexion_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright with your arms by your sides. With your elbows straight and thumbs pointing up, slowly raise your arms overhead. Keep your ribs down to prevent your lower back from arching or shoulders from shrugging. Lift your arms as high as possible within a pain-free range of motion, then return to the starting position.'**
  String get desc_shouldermoflexion_ex;

  /// No description provided for @desc_shouldermoabduction_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand sideways to the wall with your arms by your sides. Keeping your elbows straight and thumbs pointing up, slowly raise your arms out to the sides. Relax your upper trapezius to prevent shrugging, and lift as high as possible within a pain-free range before slowly returning to the starting position.'**
  String get desc_shouldermoabduction_ex;

  /// No description provided for @desc_shouldermoir_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright and place one arm behind your back with the back of your hand on your waist. Holding a towel with both hands, slowly slide them up and down along your spine. Be careful not to lean forward or round your shoulders excessively, and move as high as possible within a pain-free range before returning to the start.'**
  String get desc_shouldermoir_ex;

  /// No description provided for @desc_shouldermoext_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand sideways to a wall and extend the arm closest to the wall backward, placing your palm on it. Keeping your elbow straight and shoulder rolled back, perform a squat-like movement by bending your knees and hips. Keep your torso facing forward to avoid twisting, ensure your shoulder does not roll forward, and perform the movement within a pain-free range.'**
  String get desc_shouldermoext_ex;

  /// No description provided for @desc_chinsidelying_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your side with your spine and head aligned. Gently tuck your chin toward your throat to create a double chin, then tilt your head backward. Be careful not to rotate your head during the movement.'**
  String get desc_chinsidelying_ex;

  /// No description provided for @desc_piriformis_st.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with your knees bent. Cross one ankle over the opposite knee to create a figure-four shape. Clasp your hands behind the thigh or shin of the bottom leg and gently pull it toward your chest. Keep your tailbone pressed to the floor and feel the deep stretch in the glutes of the crossed leg.'**
  String get desc_piriformis_st;

  /// No description provided for @desc_iliopsoasstandingbandpull_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright with a mini band placed around both feet. Keeping your posture straight, lift one knee up toward your belly button against the resistance. Engage your core to prevent your upper body from leaning backward or swaying, and feel the contraction in the front of your hip (iliopsoas) as you slowly return to the starting position.'**
  String get desc_iliopsoasstandingbandpull_ex;

  /// No description provided for @desc_iliopsoaskettlebelllift_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand sideways to a wall, using one hand for support. Hook your foot under the handle of the kettlebell. Keeping your upper body upright, lift your knee toward your belly button using your hip flexor muscles. Engage your core to prevent arching your back or swaying, and slowly return to the starting position.'**
  String get desc_iliopsoaskettlebelllift_ex;

  /// No description provided for @desc_iliopsoassupinelegraise_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back and place your hands under your glutes to protect your lower back. With your core engaged and lower back pressed against the floor, slowly lift your legs straight up. Lower them only as far as you can without your lower back lifting, maintaining continuous tension in your iliopsoas and lower abs.'**
  String get desc_iliopsoassupinelegraise_ex;

  /// No description provided for @desc_iliopsoasseatedbandpull_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit on the floor with legs extended, placing a mini band around both feet and resting your hands behind you for support. Engage your core to maintain stability, then pull one knee toward your chest against the band\'s resistance. Focus on the contraction deep in the front of your hip (iliopsoas) as you slowly return to the starting position.'**
  String get desc_iliopsoasseatedbandpull_ex;

  /// No description provided for @desc_iliopsoasseatedabdbandpull_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit on the floor with legs extended and a mini band around both feet, placing your hands behind you for support. Engage your core to maintain stability. Pull one knee toward your chest while simultaneously opening the leg outward (abduction). Feel the engagement in both your hip flexors and outer hip muscles as you slowly return to the starting position.'**
  String get desc_iliopsoasseatedabdbandpull_ex;

  /// No description provided for @desc_jumpwsoft_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand with your feet shoulder-width apart. Bend your knees slightly and swing your arms back, then jump up lightly using the momentum. Focus on a soft landing by touching down with the balls of your feet first and immediately bending your knees and hips to absorb the impact quietly.'**
  String get desc_jumpwsoft_ex;

  /// No description provided for @desc_calfstretchstairs_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand on the edge of a step or block using only the balls of your feet, holding a wall or railing for balance. Keeping your knees straight, slowly lower your heels below the step level. Use your body weight to press down gently, feeling the deep stretch in your calf muscles.'**
  String get desc_calfstretchstairs_ex;

  /// No description provided for @desc_calfstretchkneeflexion_st.
  ///
  /// In en, this message translates to:
  /// **'Stand facing a wall and place your hands on it for balance. Step one foot back slightly and bend both knees, lowering your hips as if sitting. Keep your back heel firmly pressed against the floor and feel the deep stretch in the lower calf (soleus) and Achilles tendon.'**
  String get desc_calfstretchkneeflexion_st;

  /// No description provided for @desc_calfstretchbandpull_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit on the floor with your legs extended and loop a band (or towel) around the ball of one foot. Keeping your knee straight, gently pull the band toward your body to flex your foot. Maintain a straight back and feel the stretch along the back of your calf.'**
  String get desc_calfstretchbandpull_ex;

  /// No description provided for @desc_calfstretchwall_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand facing a wall and place your hands on it for support. Step one foot back with your knee straight, and bend your front knee to lean toward the wall. Deepen the bend in your front knee while pressing your back heel firmly into the floor to keep it from lifting, and feel the deep stretch throughout the calf of your back leg.'**
  String get desc_calfstretchwall_ex;

  /// No description provided for @desc_calfstretchtowel_st.
  ///
  /// In en, this message translates to:
  /// **'Sit on the floor with your legs extended and loop a towel around the ball of one foot. Holding the ends with both hands, gently pull the towel toward you while keeping your knee straight. Ensure your back remains relatively straight, and feel the deep stretch along the back of your calf as your foot flexes toward your body.'**
  String get desc_calfstretchtowel_st;

  /// No description provided for @desc_gmedkneeflexlegup_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your side, supporting your head with one arm, and stack your legs with knees bent at about 90 degrees. Pull the toes of your top leg toward your shins, and maintaining the knee angle, lift the entire leg toward the ceiling. Ensure your waist and pelvis remain vertical to prevent rolling backward, and slowly lower the leg while feeling the engagement in the side of your hip (gluteus medius).'**
  String get desc_gmedkneeflexlegup_ex;

  /// No description provided for @desc_gmedkneeextlegup_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your side with your bottom leg bent for balance. Straighten your top leg and pull your toes toward your shins. Keeping your waist and pelvis perpendicular to the floor, lift your leg sideways. Ensure your lifted foot does not drift forward relative to your torso, keep your toes pointing forward without rotating toward the ceiling, and feel the engagement in the side of your hip (gluteus medius).'**
  String get desc_gmedkneeextlegup_ex;

  /// No description provided for @desc_gmedbandflexlegup_ex.
  ///
  /// In en, this message translates to:
  /// **'Place a resistance band around your thighs and lie on your side with knees bent at about 90 degrees. Pull the toes of your top leg toward your shins, and maintaining the knee angle, lift the leg toward the ceiling against the band\'s resistance. Keep your waist and pelvis vertical to prevent rolling backward, and focus on the deep engagement in your side hip (gluteus medius) as you slowly lower the leg.'**
  String get desc_gmedbandflexlegup_ex;

  /// No description provided for @desc_gmedbandextlegup_ex.
  ///
  /// In en, this message translates to:
  /// **'Place a resistance band around your thighs and lie on your side with your bottom leg bent for balance. Straighten your top leg and pull your toes toward your shins. Keeping your waist and pelvis vertical to prevent rolling backward, lift your leg against the band\'s resistance. Ensure your lifted foot does not drift forward relative to your torso, keep your toes pointing forward without rotating toward the ceiling, and feel the engagement in the side of your hip (gluteus medius).'**
  String get desc_gmedbandextlegup_ex;

  /// No description provided for @desc_gmedwall_ex.
  ///
  /// In en, this message translates to:
  /// **'Assume a lunge position sideways to a wall and place a foam roller (or ball) between the outside of your knee and the wall. Hold a foam roller (or stick) with your other hand for balance. Push your knee firmly against the object toward the wall to hold or move up and down. Engage your core to prevent pelvic rotation, maintaining the engagement in the side hip (gluteus medius) of the pushing leg.'**
  String get desc_gmedwall_ex;

  /// No description provided for @desc_gmedbridge_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with knees bent, placing a resistance band around your thighs just above your knees. Lift your hips into a bridge while simultaneously pushing your knees outward against the band. Engage your core and glutes to prevent arching your back, feeling the tension in both your glutes and outer hips (gluteus medius) as you return to the start.'**
  String get desc_gmedbridge_ex;

  /// No description provided for @desc_gmedbandstand_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand with a resistance band around your thighs, holding a foam roller (or chair) for balance. Maintain a mini-squat position with knees slightly bent, and push both knees outward against the band. Pull your toes toward your shins, but ensure your entire soles remain flat on the floor without lifting the edges. Hold this position to prevent your knees from collapsing inward, maintaining constant tension in your side hips (gluteus medius).'**
  String get desc_gmedbandstand_ex;

  /// No description provided for @desc_kettleswing_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand with feet wider than shoulder-width, holding the kettlebell with both hands. Hinge at your hips to lower your torso, then drive your pelvis forward through the power of your glutes, using the momentum to swing the kettlebell up to chest height. Avoid lifting with your arms, keep your core engaged to prevent your back from rounding, and perform the movement rhythmically.'**
  String get desc_kettleswing_ex;

  /// No description provided for @desc_kettlesquat_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand with feet shoulder-width apart, holding a kettlebell with both hands at chest height. Engage your core to keep your torso upright, then lower your hips back and down as if sitting in an invisible chair. To stand up, push firmly through your heels and move your pelvis forward using the power of your glutes to return to the starting position.'**
  String get desc_kettlesquat_ex;

  /// No description provided for @desc_clamshell_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your side, supporting your head with one arm, and stack your legs with knees bent at about 90 degrees. Keeping your heels touching, pull the toes of your top leg toward your shins and lift your knee toward the ceiling like a clamshell opening. Ensure your waist and pelvis remain perpendicular to the floor to prevent rolling backward, and feel the engagement in the side and back of your hips as you slowly lower the knee.'**
  String get desc_clamshell_ex;

  /// No description provided for @desc_clamshellband_ex.
  ///
  /// In en, this message translates to:
  /// **'Place a resistance band around your thighs and lie on your side, supporting your head with one arm. Stack your legs with knees bent at about 90 degrees. Keeping your heels touching, pull the toes of your top leg toward your shins and lift your knee toward the ceiling against the band\'s resistance. Ensure your waist and pelvis remain perpendicular to the floor to prevent rolling backward, and feel the engagement in the side and back of your hips as you slowly lower the knee.'**
  String get desc_clamshellband_ex;

  /// No description provided for @desc_chintuckseated_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit upright with your spine straight. Keeping your gaze forward, retract your chin horizontally toward your throat to create a double chin. Ensure your head does not tilt up or down. Feel the lengthening in the back of your neck, hold briefly, and return to the starting position.'**
  String get desc_chintuckseated_ex;

  /// No description provided for @desc_chintuckplank_ex.
  ///
  /// In en, this message translates to:
  /// **'Push the floor away firmly to support yourself on your elbows and knees, keeping your head and back aligned. With your gaze fixed on the floor, gently tuck your chin toward your throat to create a double chin, then push the back of your head up toward the ceiling. Avoid tilting your head up or down excessively, and focus on lengthening the back of your neck.'**
  String get desc_chintuckplank_ex;

  /// No description provided for @desc_shortfoot_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit or stand with your feet parallel. Without curling your toes, keep them flat and imagine drawing the ball of your foot and your heel toward each other to lift the medial arch. Maintain the tension as if your foot is shortening in length, then slowly release. Focus on engaging the intrinsic muscles of the foot.'**
  String get desc_shortfoot_ex;

  /// No description provided for @desc_footsciss_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit or stand and perform the movement with your toes. Alternate between lifting only your big toe while keeping the others down, and pressing your big toe down while lifting the rest. Focus on the delicate control of the muscles in the soles of your feet.'**
  String get desc_footsciss_ex;

  /// No description provided for @desc_flatfootexercisebandgrab_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand on one leg and prepare to grab the end of the hanging band with your big toe. Firmly grip and pull the band using the strength of your big toe. Avoid simply curling your toe; instead, focus on the sensation of your inner arch lifting and maintain the tension to ensure you do not drop the band.'**
  String get desc_flatfootexercisebandgrab_ex;

  /// No description provided for @desc_flatfootexercisebandrockpaperscissors_ex.
  ///
  /// In en, this message translates to:
  /// **'Place the band over your instep and anchor it around your other foot to create resistance. Against this tension, lift your toes and raise your inner arch as if drawing the ball of your foot and heel toward each other. Feel the strong contraction in the muscles of your sole as you move against the resistance.'**
  String get desc_flatfootexercisebandrockpaperscissors_ex;

  /// No description provided for @desc_flatfootexercisetowelgrab_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit or stand with a towel placed under your foot. Keeping your heel planted on the floor, curl your toes to grip the towel firmly and pull it toward you. Continue scrunching the towel inward to strengthen the intrinsic muscles of your foot and support the arch.'**
  String get desc_flatfootexercisetowelgrab_ex;

  /// No description provided for @desc_onelegflatfootshortfoot_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright and lift one leg, balancing on the other. On the supporting foot, keep your toes flat without curling them, and lift the inner arch by imagining drawing the ball of your foot and your heel toward each other. Maintain this \'shortened\' foot tension and hold the position to improve both arch strength and balance.'**
  String get desc_onelegflatfootshortfoot_ex;

  /// No description provided for @desc_plank_ex.
  ///
  /// In en, this message translates to:
  /// **'Start by supporting yourself on your forearms with elbows directly under your shoulders. Lift your knees to form a straight line from your head to your heels. Engage your core and glutes firmly to prevent your lower back from sagging or your hips from hiking up, and hold the position.'**
  String get desc_plank_ex;

  /// No description provided for @desc_plankhalf_ex.
  ///
  /// In en, this message translates to:
  /// **'Start on your forearms with elbows directly under your shoulders, resting your knees and calves on the floor. Lift your hips to form a straight line from your head to your hips. Engage your core to prevent your lower back from arching or your hips from shifting backward, and hold the position.'**
  String get desc_plankhalf_ex;

  /// No description provided for @desc_plankhalfkneebent_ex.
  ///
  /// In en, this message translates to:
  /// **'Start on your forearms with elbows directly under your shoulders and knees on the floor. Bend your knees at about 90 degrees to lift your feet toward the ceiling. Lift your hips to form a straight line from your head to your hips. Engage your core to prevent your lower back from arching and hold the position.'**
  String get desc_plankhalfkneebent_ex;

  /// No description provided for @desc_hamstringstretchfigure4_st.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with knees bent. Cross one ankle over the opposite knee to form a figure \'4\'. Thread your hands through your legs to grasp the back of the thigh and gently pull it toward your chest. Then, bend and fully extend the knee of the held leg. Ensure your tailbone stays close to the floor and feel the refreshing stretch in the back of your thigh.'**
  String get desc_hamstringstretchfigure4_st;

  /// No description provided for @desc_hamstringstretchtowel_st.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with one knee bent. Lift the other leg, loop a towel around the sole of your foot, and hold the ends with both hands. Straighten your knee so the sole of your foot faces the ceiling, and gently pull the towel to bring your leg toward your torso. Ensure your tailbone remains on the floor and feel the stretch in the back of your thigh (hamstrings).'**
  String get desc_hamstringstretchtowel_st;

  /// No description provided for @desc_hamstringstandingkneeflexion_ex.
  ///
  /// In en, this message translates to:
  /// **'Secure a resistance band under one foot and loop the other end around the ankle of your working leg. Stand upright and balance on the supporting leg. Curl your working leg back, bringing your heel toward your glutes against the resistance. Keep your knees aligned to prevent the working knee from drifting forward, maintain a stable upper body, and feel the contraction in the back of your thigh (hamstrings).'**
  String get desc_hamstringstandingkneeflexion_ex;

  /// No description provided for @desc_hamstringpronekneeflexion_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie face down with a resistance band looped around your ankles. Engage your core to keep your pelvis flat on the floor and stabilize your upper body. Bend one knee to pull your heel strongly toward your glutes. Ensure your hips do not rise and your lower back does not arch excessively, focusing on the contraction in the back of your thigh (hamstrings).'**
  String get desc_hamstringpronekneeflexion_ex;

  /// No description provided for @desc_supinelumbarkneepull_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with legs extended. Engage your core to press your lower back against the floor, ensuring there is no gap. From this stable position, bend both knees and bring them toward your chest, hugging them with your hands. Feel the refreshing stretch in your lower back.'**
  String get desc_supinelumbarkneepull_ex;

  /// No description provided for @desc_lumbarextensionhandwalk_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your stomach and place your hands on the floor. Push against the floor with your palms to lift your upper body. Keep your pelvis on the floor, and let your gaze follow the movement of your hands. Move your hands according to the numbers shown in the picture while feeling the stimulation in your back and waist.'**
  String get desc_lumbarextensionhandwalk_ex;

  /// No description provided for @desc_lumbarextensionsphinx_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your stomach and prop your upper body up on your forearms, keeping elbows shoulder-width apart. Gently press your elbows into the floor to lift your chest forward, elongating your spine. Ensure your pelvis remains on the ground and avoid shrugging your shoulders. Maintain the position within a comfortable, pain-free range.'**
  String get desc_lumbarextensionsphinx_ex;

  /// No description provided for @desc_lumbarextensionchin_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie face down comfortably and stack your hands under your chin. Relax your entire body, releasing all tension in your hips and lower back. Maintain natural breathing and rest in this position to gently allow the spinal curve to form.'**
  String get desc_lumbarextensionchin_ex;

  /// No description provided for @desc_lumbarextensionelbowextension_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie face down and place your hands on the floor at shoulder level (or next to your chest). Slowly extend your elbows, pushing against the floor to lift your upper body. Keep your pelvis firmly pressed against the floor and ensure your shoulders stay relaxed and away from your ears. Straighten your arms to elongate the spine, moving only within a pain-free range.'**
  String get desc_lumbarextensionelbowextension_ex;

  /// No description provided for @desc_rotatorcuff90abductionexternalrotation_ex.
  ///
  /// In en, this message translates to:
  /// **'Anchor the band in front of you and hold it with one hand. Lift your elbow to shoulder height, bent at 90 degrees. With your elbow fixed against a wall to prevent movement, rotate your shoulder to pull your fist backward toward the ceiling. Ensure your elbow does not drop below shoulder level and your upper body does not lean back, focusing on the deep engagement in the back of your shoulder.'**
  String get desc_rotatorcuff90abductionexternalrotation_ex;

  /// No description provided for @desc_rotatorcuff90abductioninternalrotation_ex.
  ///
  /// In en, this message translates to:
  /// **'Anchor the band behind you and hold it with one hand. Lift your elbow to shoulder height, bent at 90 degrees. With your elbow fixed against a wall to prevent movement, rotate your shoulder inward to slowly pull your fist down toward the floor. Ensure your shoulder does not roll forward and your torso does not rotate, focusing on the deep engagement in the front of your shoulder.'**
  String get desc_rotatorcuff90abductioninternalrotation_ex;

  /// No description provided for @desc_rotatorcuffexternalrotation_ex.
  ///
  /// In en, this message translates to:
  /// **'Secure the band to your opposite hand or a post, and hold it with the arm you are exercising. Bend your elbow to 90 degrees and keep it close to your side, or place a towel under your armpit to ensure your elbow does not drift away from your body. Rotate your fist outward, keeping the elbow fixed, and pull the band using the muscles in the back of your shoulder.'**
  String get desc_rotatorcuffexternalrotation_ex;

  /// No description provided for @desc_rotatorcuffinternalrotation_ex.
  ///
  /// In en, this message translates to:
  /// **'Anchor the band to a post at your side and hold it with your working arm. Bend your elbow to 90 degrees and keep it close to your side, or place a towel under your armpit to prevent the elbow from drifting away. Rotate your fist inward toward your stomach. Keep your elbow fixed and ensure your shoulder does not roll forward as you pull the band.'**
  String get desc_rotatorcuffinternalrotation_ex;

  /// No description provided for @desc_rotatorcuffserratusinfraspinatus_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright holding the band with elbows bent at 90 degrees by your sides. Maintaining a stable torso, reach your hands forward as far as possible, then pull them back to the starting position. Next, rotate your fists outward, ensuring your elbows stay close to your body. Focus on feeling the engagement under your armpits (Serratus Anterior) and the back of your shoulders (Infraspinatus).'**
  String get desc_rotatorcuffserratusinfraspinatus_ex;

  /// No description provided for @desc_suboccipitalreleasefinger_rel.
  ///
  /// In en, this message translates to:
  /// **'Place your hands behind your head and position your fingertips in the hollows where the base of your skull meets your neck (suboccipital muscles). Gently press upward against the base of the skull with your fingertips. As you do this, pull your chin backward to compress the deep, tight muscles and feel the tension release.'**
  String get desc_suboccipitalreleasefinger_rel;

  /// No description provided for @desc_suboccipitalreleasefoamroller_rel.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back and place the foam roller under the base of your skull, where your head meets your neck, rather than under the neck curve itself. Relax your body and let the weight of your head apply gentle pressure on the roller. Slowly rotate your head side to side in a \'no\' motion to gently massage the tight suboccipital muscles.'**
  String get desc_suboccipitalreleasefoamroller_rel;

  /// No description provided for @desc_scm_st.
  ///
  /// In en, this message translates to:
  /// **'Sit or stand tall with relaxed shoulders, looking straight ahead. Anchor your collarbone with both hands. Slowly turn your head to the side, then lift your chin diagonally toward the ceiling. Next, tilt your head sideways toward the ear opposite the anchored hands. Maintain steady breathing as you feel a refreshing stretch in the sternocleidomastoid (SCM) muscle extending from behind your ear to the front of your collarbone.'**
  String get desc_scm_st;

  /// No description provided for @desc_thoracicmobilityflexion_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit upright on a chair with your hands resting on your knees. Straighten your elbows and reach your hands forward while slowly exhaling. Tuck your chin to look toward your navel, rounding your back and pushing it backward. Focus on the sensation of your shoulder blades spreading apart to relax the upper back muscles and improve thoracic mobility.'**
  String get desc_thoracicmobilityflexion_ex;

  /// No description provided for @desc_thoracicmobilityelbowflexionextension_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit upright on a chair and interlace your hands behind your head. Arch your spine backward as if lifting your chest toward the ceiling. Conversely, tuck your chin to look at your navel and round your back, pushing it backward. Additionally, rotate your torso and repeat the extension and rounding movements. Engage your core to prevent excessive lower back arching, and feel the stretch in your upper back and chest.'**
  String get desc_thoracicmobilityelbowflexionextension_ex;

  /// No description provided for @desc_thoracicmobilityarmextensionextension_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit upright on a chair with your arms extended forward at shoulder height. Open your arms wide to the sides and push your chest toward the ceiling to extend your upper back (thoracic spine). Focus on squeezing your shoulder blades together, then return your arms to the starting forward position and repeat the movement.'**
  String get desc_thoracicmobilityarmextensionextension_ex;

  /// No description provided for @desc_foamthoracicext_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with knees bent and place the foam roller under your shoulder blades (upper back). Support your head with your hands and gently arch your upper body backward, ensuring your hips do not lift excessively. Extend your spine as if opening your chest toward the ceiling, and feel the refreshing stretch.'**
  String get desc_foamthoracicext_ex;

  /// No description provided for @desc_thoracicrotationquadruped_ex.
  ///
  /// In en, this message translates to:
  /// **'Start on your hands and knees, with hands under shoulders and knees under hips. Place one hand lightly behind your head. Curl your elbow toward the opposite arm to slightly round your back. Then, exhale and rotate your torso outward to point your elbow toward the ceiling. Follow your elbow with your gaze, keeping your hips stable, and feel the rotation in your upper back (spine).'**
  String get desc_thoracicrotationquadruped_ex;

  /// No description provided for @desc_thoracicmoseatopen_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit upright on a chair with your hands clasped and extended forward. Keep your lower body firmly fixed so your pelvis and knees do not move. As you exhale, open one arm wide to the back to rotate your torso. Let your gaze follow your moving fingertips and feel the refreshing opening in your chest and spine.'**
  String get desc_thoracicmoseatopen_ex;

  /// No description provided for @desc_thoracicmoseatarmopen_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit upright on a chair and extend your arms forward at shoulder height. Keeping your lower body fixed to prevent your pelvis from rotating, exhale and rotate your torso to one side. Follow the fingertips of the hand moving backward with your gaze, and open your chest and upper back (thoracic spine) fully, aiming to keep your arms in a straight line.'**
  String get desc_thoracicmoseatarmopen_ex;

  /// No description provided for @desc_thoracicmoseated_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit upright on a chair and interlace your hands behind your head. Keep your lower body firmly fixed so your hips and knees do not move. As you exhale, rotate your upper body to one side. Let your gaze follow the turn, and gently rotate your thoracic spine (upper back) while maintaining a sensation of your spine lengthening upward.'**
  String get desc_thoracicmoseated_ex;

  /// No description provided for @desc_thoracicrotarmopenquadruped_ex.
  ///
  /// In en, this message translates to:
  /// **'Start in a quadruped position with hands under shoulders and knees under hips. Extend one arm out to the side and rotate your torso to lift it toward the ceiling. Follow your fingertips with your gaze. Push against the floor with your supporting arm to fully open your chest and thoracic spine, ensuring your hips remain stable.'**
  String get desc_thoracicrotarmopenquadruped_ex;

  /// No description provided for @desc_thoracicrotationfoamroller_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your side with your top knee bent at 90 degrees resting on a foam roller to lock your hips. Extend your bottom leg comfortably. Start with arms reaching forward, then exhale and rotate your top arm and torso toward the opposite side. Crucially, keep your knee pressed firmly against the foam roller to prevent lifting, follow your hand with your gaze, and feel the deep opening in your thoracic spine.'**
  String get desc_thoracicrotationfoamroller_ex;

  /// No description provided for @desc_hiphingeballpushup_ex.
  ///
  /// In en, this message translates to:
  /// **'Sit upright on a gym ball with feet shoulder-width apart and flat on the floor. Engage your core to maintain a neutral spine. Hinge at your hips (the crease of your legs) to lean your torso forward, ensuring your back does not round. Press your feet into the floor to push yourself back up to the starting position, focusing on moving from the hips rather than the lower back.'**
  String get desc_hiphingeballpushup_ex;

  /// No description provided for @desc_hiphingefoamroller_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand with feet shoulder-width apart and hold the foam roller against the front of your thighs. Keeping your spine straight, hinge at the hips (crease of the legs) and push your buttocks backward to lower your torso. Keep the foam roller in contact with your legs as it glides down to your knees. Feel the stretch in your hamstrings, then engage your glutes to return to the standing position.'**
  String get desc_hiphingefoamroller_ex;

  /// No description provided for @desc_golflungetrunkrotation_ex.
  ///
  /// In en, this message translates to:
  /// **'Start in a half-kneeling lunge position. Hold a dumbbell in the hand on the side of your front knee, with your elbow bent at shoulder height. Keeping your lower body stable, reach the dumbbell toward the ceiling and place your opposite hand on the floor to rotate your torso. Twist your upper body like wringing out a towel to increase the rotation of your thoracic spine.'**
  String get desc_golflungetrunkrotation_ex;

  /// No description provided for @desc_golfbandtrunkrotation_ex.
  ///
  /// In en, this message translates to:
  /// **'Start in a half-kneeling lunge position. Hold the resistance band with both hands and extend your arms forward at chest height. Keeping your pelvis and lower body firmly fixed to prevent swaying, exhale and rotate your torso to pull the band. Focus on rotating your entire upper body around the axis of your spine, engaging the thoracic spine rather than just pulling with your arms.'**
  String get desc_golfbandtrunkrotation_ex;

  /// No description provided for @desc_golfholdingbandtrunkrotation_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand with feet shoulder-width apart and hold the band with both hands extended forward at chest height. Keeping your lower body stable, exhale and rotate your torso to pull the band to the side. Focus on using the rotational power of your core (abdomen and back) rather than your arms, and keep your gaze looking straight ahead to feel the rotational power needed for a golf swing.'**
  String get desc_golfholdingbandtrunkrotation_ex;

  /// No description provided for @desc_golfswing_ex.
  ///
  /// In en, this message translates to:
  /// **'Anchor the band to your side and hold it as if gripping a club, adopting a golf address stance with knees slightly bent. Keep your lower body stable as you perform a backswing, then drive through the downswing and follow-through against the band\'s resistance. Focus on pulling the band using hip rotation and core strength rather than arm strength to master the mechanics of a real swing.'**
  String get desc_golfswing_ex;

  /// No description provided for @desc_golfforwardmoveswing_ex.
  ///
  /// In en, this message translates to:
  /// **'Clasp your hands together or hold them in front of your chest, and bend your knees slightly to assume an address stance. Step one foot forward toward the target (weight transfer) while simultaneously rotating your hips and torso to form the position. Generate the movement using body rotation rather than your arms, ensuring you fully shift your weight onto the lead foot and maintain steady balance.'**
  String get desc_golfforwardmoveswing_ex;

  /// No description provided for @desc_golfsidemovetrunkrotation_ex.
  ///
  /// In en, this message translates to:
  /// **'Place a resistance band around your thighs and cross your arms to hold a stick or club against your chest. From a slight squat position, step one foot out to the side while simultaneously rotating your torso in that direction. Engage your glutes to maintain tension in the band and prevent your knees from collapsing inward. Focus on keeping your lower body stable while rotating your upper body.'**
  String get desc_golfsidemovetrunkrotation_ex;

  /// No description provided for @desc_golfstatictrunkrotation_ex.
  ///
  /// In en, this message translates to:
  /// **'Place a resistance band around your thighs and stand with feet shoulder-width apart in a golf address posture. Cross your arms over your chest. Keeping your lower body firmly fixed, exhale and rotate your upper body side to side. Engage your glutes to maintain tension in the band and prevent knee movement, focusing entirely on the rotation of your thoracic spine.'**
  String get desc_golfstatictrunkrotation_ex;

  /// No description provided for @desc_golftrunkrotationstabilization_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with your head and upper shoulders resting on a gym ball, lifting your hips into a bridge position. Clasp your hands together and extend your arms straight toward the ceiling. Engage your core and glutes to stabilize your pelvis, then exhale as you slowly rotate your arms and upper body side to side. Focus on maintaining balance on the unstable ball while engaging your thoracic spine.'**
  String get desc_golftrunkrotationstabilization_ex;

  /// No description provided for @desc_golftrunkstabilization_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with your head and upper back resting on a gym ball, lifting your hips into a bridge position. Extend your arms straight toward the ceiling and alternate reaching your hands upward as if poking, creating rotation in your thoracic spine. Engage your abdomen and glutes to keep your pelvis stable and prevent it from swaying or dropping, strengthening core stability on the unstable ball.'**
  String get desc_golftrunkstabilization_ex;

  /// No description provided for @desc_golffoamrollertrunkrotation_ex.
  ///
  /// In en, this message translates to:
  /// **'Start in a half-kneeling lunge position. Hold the ends of a foam roller with both hands and extend your arms forward at chest height. Keeping your lower body firmly fixed, exhale and rotate your torso toward the side of your front leg. Ensure the foam roller remains horizontal and does not tilt, focusing on rotating your thoracic spine rather than just moving your arms.'**
  String get desc_golffoamrollertrunkrotation_ex;

  /// No description provided for @desc_lungejack_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand straight to prepare. Jump into a lunge position, simultaneously lowering your hands to clap underneath your front thigh. Jump back to the standing position and raise your arms to clap overhead. Switch legs and repeat the movement on the other side. To protect your knee joints, ensure your knees do not collapse inward, and engage your core to prevent your upper body from leaning forward.'**
  String get desc_lungejack_ex;

  /// No description provided for @desc_mountainclimber_ex.
  ///
  /// In en, this message translates to:
  /// **'Start in a high plank position with your hands shoulder-width apart. Keeping your body in a straight line from head to heels, drive one knee toward your chest. Quickly switch legs, driving the opposite knee forward, and repeat this motion rhythmically as if climbing a mountain. Keep your core engaged and ensure your hips do not pike up too high.'**
  String get desc_mountainclimber_ex;

  /// No description provided for @desc_torsotwist_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand with feet shoulder-width apart. Clasp your hands in front of your chest, lifting your elbows to form a circle with your arms. Keeping your lower body stable to prevent excessive hip rotation, gently twist your torso from side to side. Let your gaze follow your hands and feel the tension releasing in your spine and lower back.'**
  String get desc_torsotwist_ex;

  /// No description provided for @desc_bicyclecrunch_ex.
  ///
  /// In en, this message translates to:
  /// **'Lie flat on your back with your hands lightly supporting your head. Lift your shoulders off the floor and rotate your torso to bring your right elbow toward your left knee, while simultaneously extending your right leg straight out. Switch sides in a cycling motion. Focus on rotating from your core rather than pulling on your neck to effectively engage your abs and obliques.'**
  String get desc_bicyclecrunch_ex;

  /// No description provided for @desc_skaterhops_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand with feet shoulder-width apart. Push off the floor sideways with one foot to jump to the other side and land. Cross the opposite leg behind you for balance, lean your torso slightly forward, and move rhythmically side-to-side like a speed skater. Engage your glutes and core to maintain stability and prevent your knee from wobbling upon landing.'**
  String get desc_skaterhops_ex;

  /// No description provided for @desc_stancejack_ex.
  ///
  /// In en, this message translates to:
  /// **'Start in a standing position with feet together. Jump your feet out wider than shoulder-width and lower your hips into a squat, touching the floor with one hand. Jump your feet back together to return to the starting position. Repeat the movement, alternating the hand that touches the floor each time. Keep your chest lifted and core engaged to prevent your back from rounding and ensure your knees do not collapse inward.'**
  String get desc_stancejack_ex;

  /// No description provided for @desc_slowburpee_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand straight to prepare. Bend forward and place your hands on the floor, then step your feet back one at a time to form a straight line from head to toe (push-up position). Step your feet forward one by one to return to a crouching position, then stand up tall reaching both arms overhead. Repeat slowly with precise posture, without using momentum.'**
  String get desc_slowburpee_ex;

  /// No description provided for @desc_sidelegraise_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright with your hands placed lightly behind your head for balance. Keep a slight bend in your supporting knee. Exhale and lift the opposite leg out to the side. Engage your core to keep your torso upright and prevent excessive leaning. Focus on the contraction in your side glutes (gluteus medius) as you lift, then slowly lower your leg with control.'**
  String get desc_sidelegraise_ex;

  /// No description provided for @desc_jumpingjack_ex.
  ///
  /// In en, this message translates to:
  /// **'Start in a standing position with feet together and arms at your sides. Jump your feet out wider than shoulder-width while simultaneously raising your arms overhead. Jump your feet back together and lower your arms to return to the starting position. Land softly on the balls of your feet with a slight bend in your knees to absorb impact, and repeat the movement rhythmically.'**
  String get desc_jumpingjack_ex;

  /// No description provided for @desc_walkinginplace_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand tall with your gaze facing forward. March in place by alternately lifting your knees as if walking. Bend your elbows at 90 degrees and swing your arms naturally in rhythm with your legs. Engage your core to keep your back straight, land softly on your feet, and repeat the movement energetically.'**
  String get desc_walkinginplace_ex;

  /// No description provided for @desc_jumpinplace_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand tall looking straight ahead. Bend your elbows naturally and jump lightly in place, keeping your heels slightly lifted. Bounce rhythmically as if doing invisible jump rope, using the spring of your ankles and knees to land softly.'**
  String get desc_jumpinplace_ex;

  /// No description provided for @desc_jumpfrontarm_ex.
  ///
  /// In en, this message translates to:
  /// **'Start in a standing position with your arms at your sides. Jump your feet out wide while simultaneously raising both arms straight up in front of you (instead of to the sides). Jump your feet back together and lower your arms to return to the starting position. Maintain a steady rhythm, focusing on the forward movement of your arms and keeping your core engaged.'**
  String get desc_jumpfrontarm_ex;

  /// No description provided for @desc_fastfeet_ex.
  ///
  /// In en, this message translates to:
  /// **'Start in an athletic stance with feet shoulder-width apart and knees slightly bent. Lean your torso slightly forward and keep your hands up in front of your chest. Stay on the balls of your feet and tap the floor as fast and lightly as possible. Move with agility, as if the floor were hot, to quickly raise your heart rate.'**
  String get desc_fastfeet_ex;

  /// No description provided for @desc_flyjack_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand upright to prepare. Jump your feet out wide while simultaneously opening your arms out to the sides to fully expand your chest. Jump your feet back together while bringing your arms forward to cross in front of your chest. Repeat the movement rhythmically, focusing on the contraction and expansion of your chest muscles (pectorals).'**
  String get desc_flyjack_ex;

  /// No description provided for @desc_plankleglift_ex.
  ///
  /// In en, this message translates to:
  /// **'Start in a high plank position with your hands shoulder-width apart, maintaining a straight line from head to heels. Engage your glutes to lift one leg straight up toward the ceiling. Keep your core tight to prevent your lower back from arching or your hips from tilting. Slowly lower the leg and repeat on the other side.'**
  String get desc_plankleglift_ex;

  /// No description provided for @desc_highkneejack_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand tall with your arms extended overhead. Lift one knee high toward your chest while simultaneously bringing your arms down to clap your hands underneath your thigh. Return to the starting position with arms reaching up, then switch legs to repeat the movement. Maintain a steady rhythm and focus on using your core strength to pull your knee up.'**
  String get desc_highkneejack_ex;

  /// No description provided for @desc_restcardiorunning_ex.
  ///
  /// In en, this message translates to:
  /// **'This is an \'Active Rest\' movement where you keep moving lightly instead of stopping completely between exercises. Lightly jog in place to prevent your heart rate from dropping too abruptly, and breathe deeply to prepare for the next exercise. Relax your whole body and move comfortably to the rhythm.'**
  String get desc_restcardiorunning_ex;

  /// No description provided for @desc_crossovertoetouch_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand with feet wider than shoulder-width apart and extend your arms out to the sides. Hinge at your hips and rotate your torso to touch your opposite toe with your hand. Return to the starting position and repeat on the other side. Keep your legs straight to maximize the stretch in your hamstrings and lower back.'**
  String get desc_crossovertoetouch_ex;

  /// No description provided for @desc_trunkkick_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand tall with feet shoulder-width apart and extend your arms forward at shoulder height. Exhale and forcefully kick one knee up high toward your chest. Engage your core strongly to keep your torso upright and prevent leaning backward. Lower the leg and repeat with the other side. Move rhythmically like marching, focusing on using your abdominal strength to lift your legs.'**
  String get desc_trunkkick_ex;

  /// No description provided for @desc_trunkflex_ex.
  ///
  /// In en, this message translates to:
  /// **'Stand with feet shoulder-width apart and place your hands lightly behind your head. Keeping your spine straight, exhale and slowly tilt your torso to the side to bend your waist. Keep your lower body stable so your hips don\'t sway to the opposite side, and engage your core to return to the starting position. Repeat on the other side.'**
  String get desc_trunkflex_ex;

  /// No description provided for @cat_core.
  ///
  /// In en, this message translates to:
  /// **'Core Blasters'**
  String get cat_core;

  /// No description provided for @cat_chin_tuck.
  ///
  /// In en, this message translates to:
  /// **'Neck Posture Drills'**
  String get cat_chin_tuck;

  /// No description provided for @cat_neck.
  ///
  /// In en, this message translates to:
  /// **'Neck Strength'**
  String get cat_neck;

  /// No description provided for @cat_chest_stretch.
  ///
  /// In en, this message translates to:
  /// **'Chest Openers'**
  String get cat_chest_stretch;

  /// No description provided for @cat_thoracic_mobility.
  ///
  /// In en, this message translates to:
  /// **'Upper Back Flow'**
  String get cat_thoracic_mobility;

  /// No description provided for @cat_shoulder_stability.
  ///
  /// In en, this message translates to:
  /// **'Shoulder Power'**
  String get cat_shoulder_stability;

  /// No description provided for @cat_band_pull.
  ///
  /// In en, this message translates to:
  /// **'Band Pulls'**
  String get cat_band_pull;

  /// No description provided for @cat_lumbar_flexion.
  ///
  /// In en, this message translates to:
  /// **'Waist Bends'**
  String get cat_lumbar_flexion;

  /// No description provided for @cat_lumbar_extension.
  ///
  /// In en, this message translates to:
  /// **'Back Extensions'**
  String get cat_lumbar_extension;

  /// No description provided for @cat_lower_body_stretch.
  ///
  /// In en, this message translates to:
  /// **'Lower Body Stretches'**
  String get cat_lower_body_stretch;

  /// No description provided for @cat_hip_flexion.
  ///
  /// In en, this message translates to:
  /// **'High Knee Lifts'**
  String get cat_hip_flexion;

  /// No description provided for @cat_hip_adduction.
  ///
  /// In en, this message translates to:
  /// **'Inner Thigh Toners'**
  String get cat_hip_adduction;

  /// No description provided for @cat_quadriceps.
  ///
  /// In en, this message translates to:
  /// **'Quad Builders'**
  String get cat_quadriceps;

  /// No description provided for @cat_iliopsoas.
  ///
  /// In en, this message translates to:
  /// **'Hip Hinge Exercises'**
  String get cat_iliopsoas;

  /// No description provided for @cat_gluteus_maximus.
  ///
  /// In en, this message translates to:
  /// **'Glute Max Power'**
  String get cat_gluteus_maximus;

  /// No description provided for @cat_gluteus_medius.
  ///
  /// In en, this message translates to:
  /// **'Side Glute Builders'**
  String get cat_gluteus_medius;

  /// No description provided for @cat_ankle_foot.
  ///
  /// In en, this message translates to:
  /// **'Ankle & Foot Work'**
  String get cat_ankle_foot;

  /// No description provided for @cat_flat_foot.
  ///
  /// In en, this message translates to:
  /// **'Arch Builders'**
  String get cat_flat_foot;

  /// No description provided for @cat_quadruped.
  ///
  /// In en, this message translates to:
  /// **'Beast & Crawl'**
  String get cat_quadruped;

  /// No description provided for @cat_bridge.
  ///
  /// In en, this message translates to:
  /// **'Glute Bridges'**
  String get cat_bridge;

  /// No description provided for @cat_clamshell.
  ///
  /// In en, this message translates to:
  /// **'Clamshells'**
  String get cat_clamshell;

  /// No description provided for @cat_plank.
  ///
  /// In en, this message translates to:
  /// **'Planks'**
  String get cat_plank;

  /// No description provided for @cat_lunge.
  ///
  /// In en, this message translates to:
  /// **'Lunges'**
  String get cat_lunge;

  /// No description provided for @cat_squat.
  ///
  /// In en, this message translates to:
  /// **'Squats'**
  String get cat_squat;

  /// No description provided for @cat_deadlift.
  ///
  /// In en, this message translates to:
  /// **'Deadlifts'**
  String get cat_deadlift;

  /// No description provided for @cat_hip_hinge.
  ///
  /// In en, this message translates to:
  /// **'Hip Hinges'**
  String get cat_hip_hinge;

  /// No description provided for @cat_monster_walk.
  ///
  /// In en, this message translates to:
  /// **'Monster Walks'**
  String get cat_monster_walk;

  /// No description provided for @cat_kettlebell.
  ///
  /// In en, this message translates to:
  /// **'Kettlebell Work'**
  String get cat_kettlebell;

  /// No description provided for @cat_wall_exercise.
  ///
  /// In en, this message translates to:
  /// **'Wall Drills'**
  String get cat_wall_exercise;

  /// No description provided for @cat_diet_short_term.
  ///
  /// In en, this message translates to:
  /// **'Short-term Diet Guide'**
  String get cat_diet_short_term;

  /// No description provided for @ex_hip_hinge_foamroller.
  ///
  /// In en, this message translates to:
  /// **'Hip Hinge (Foam Roller)'**
  String get ex_hip_hinge_foamroller;

  /// No description provided for @ex_hip_hinge_ball_pushup.
  ///
  /// In en, this message translates to:
  /// **'Hip Hinge (Ball Push-up)'**
  String get ex_hip_hinge_ball_pushup;

  /// No description provided for @ex_kettlebell_swing.
  ///
  /// In en, this message translates to:
  /// **'Kettlebell Swing'**
  String get ex_kettlebell_swing;

  /// No description provided for @ex_deadlift_single_leg.
  ///
  /// In en, this message translates to:
  /// **'Single Leg Deadlift'**
  String get ex_deadlift_single_leg;

  /// No description provided for @ex_deadlift_wall_single_leg.
  ///
  /// In en, this message translates to:
  /// **'Single Leg Deadlift (Wall)'**
  String get ex_deadlift_wall_single_leg;

  /// No description provided for @ex_deadlift_single_leg_fixed.
  ///
  /// In en, this message translates to:
  /// **'Single Leg Deadlift (Fixed)'**
  String get ex_deadlift_single_leg_fixed;

  /// No description provided for @ex_thoracic_rot_quadruped.
  ///
  /// In en, this message translates to:
  /// **'T-Spine Twist (All Fours)'**
  String get ex_thoracic_rot_quadruped;

  /// No description provided for @ex_thoracic_rot_arm_open_quad.
  ///
  /// In en, this message translates to:
  /// **'T-Spine Open Twist (All Fours)'**
  String get ex_thoracic_rot_arm_open_quad;

  /// No description provided for @ex_thoracic_rot_foamroller.
  ///
  /// In en, this message translates to:
  /// **'Upper Body Twist (Foam Roller)'**
  String get ex_thoracic_rot_foamroller;

  /// No description provided for @ex_thoracic_rot_seated.
  ///
  /// In en, this message translates to:
  /// **'Seated Torso Twist'**
  String get ex_thoracic_rot_seated;

  /// No description provided for @ex_thoracic_rot_seat_open.
  ///
  /// In en, this message translates to:
  /// **'Seated Open Twist'**
  String get ex_thoracic_rot_seat_open;

  /// No description provided for @ex_thoracic_rot_seat_arm_open.
  ///
  /// In en, this message translates to:
  /// **'Seated Arm Open Twist'**
  String get ex_thoracic_rot_seat_arm_open;

  /// No description provided for @ex_foam_thoracic_ext.
  ///
  /// In en, this message translates to:
  /// **'Upper Back Roll (Foam Roller)'**
  String get ex_foam_thoracic_ext;

  /// No description provided for @ex_thoracic_mobility_flex.
  ///
  /// In en, this message translates to:
  /// **'Upper Back Rounding'**
  String get ex_thoracic_mobility_flex;

  /// No description provided for @ex_thoracic_mobility_elbow_flex_ext.
  ///
  /// In en, this message translates to:
  /// **'Upper Back Arch & Round'**
  String get ex_thoracic_mobility_elbow_flex_ext;

  /// No description provided for @ex_thoracic_mobility_arm_ext_ext.
  ///
  /// In en, this message translates to:
  /// **'Chest Opener Flow'**
  String get ex_thoracic_mobility_arm_ext_ext;

  /// No description provided for @ex_band_pull_trunk_ext.
  ///
  /// In en, this message translates to:
  /// **'Band Good Morning'**
  String get ex_band_pull_trunk_ext;

  /// No description provided for @ex_cat_camel.
  ///
  /// In en, this message translates to:
  /// **'Cat-Cow Flow'**
  String get ex_cat_camel;

  /// No description provided for @ex_supine_lumbar_knee_pull.
  ///
  /// In en, this message translates to:
  /// **'Lying Knee to Chest'**
  String get ex_supine_lumbar_knee_pull;

  /// No description provided for @ex_pelvic_posterior_tilt.
  ///
  /// In en, this message translates to:
  /// **'Core Tuck (Pelvic)'**
  String get ex_pelvic_posterior_tilt;

  /// No description provided for @ex_trunk_flex.
  ///
  /// In en, this message translates to:
  /// **'Standing Side Bend'**
  String get ex_trunk_flex;

  /// No description provided for @ex_crossover_toe_touch.
  ///
  /// In en, this message translates to:
  /// **'Crossover Toe Touch'**
  String get ex_crossover_toe_touch;

  /// No description provided for @ex_foot_muscle_massage.
  ///
  /// In en, this message translates to:
  /// **'Sole Massage'**
  String get ex_foot_muscle_massage;

  /// No description provided for @ex_short_foot.
  ///
  /// In en, this message translates to:
  /// **'Arch Lift (Short Foot)'**
  String get ex_short_foot;

  /// No description provided for @ex_one_leg_short_foot.
  ///
  /// In en, this message translates to:
  /// **'One Leg Arch Lift'**
  String get ex_one_leg_short_foot;

  /// No description provided for @ex_ankle_inversion_seated_band.
  ///
  /// In en, this message translates to:
  /// **'Ankle Turn In (Band)'**
  String get ex_ankle_inversion_seated_band;

  /// No description provided for @ex_towel_grab.
  ///
  /// In en, this message translates to:
  /// **'Towel Grab'**
  String get ex_towel_grab;

  /// No description provided for @ex_band_grab.
  ///
  /// In en, this message translates to:
  /// **'Band Grab'**
  String get ex_band_grab;

  /// No description provided for @ex_foot_rock_paper_scissors.
  ///
  /// In en, this message translates to:
  /// **'Toe Rock-Paper-Scissors'**
  String get ex_foot_rock_paper_scissors;

  /// No description provided for @ex_band_foot_rock_paper_scissors.
  ///
  /// In en, this message translates to:
  /// **'Band Toe Rock-Paper-Scissors'**
  String get ex_band_foot_rock_paper_scissors;

  /// No description provided for @ex_clamshell.
  ///
  /// In en, this message translates to:
  /// **'Clamshells'**
  String get ex_clamshell;

  /// No description provided for @ex_clamshell_band.
  ///
  /// In en, this message translates to:
  /// **'Clamshells (Band)'**
  String get ex_clamshell_band;

  /// No description provided for @ex_gmed_knee_flex_leg_up.
  ///
  /// In en, this message translates to:
  /// **'Side Lying Leg Lift (Bent)'**
  String get ex_gmed_knee_flex_leg_up;

  /// No description provided for @ex_gmed_band_flex_leg_up.
  ///
  /// In en, this message translates to:
  /// **'Band Side Lying Leg Lift (Bent)'**
  String get ex_gmed_band_flex_leg_up;

  /// No description provided for @ex_kettlebell_squat.
  ///
  /// In en, this message translates to:
  /// **'Kettlebell Squat'**
  String get ex_kettlebell_squat;

  /// No description provided for @ex_iliopsoas_standing_band_pull.
  ///
  /// In en, this message translates to:
  /// **'Standing Knee Drive (Band)'**
  String get ex_iliopsoas_standing_band_pull;

  /// No description provided for @ex_iliopsoas_kettlebell_lift.
  ///
  /// In en, this message translates to:
  /// **'Standing Knee Drive (Kettlebell)'**
  String get ex_iliopsoas_kettlebell_lift;

  /// No description provided for @ex_iliopsoas_supine_leg_raise.
  ///
  /// In en, this message translates to:
  /// **'Lying Leg Raise'**
  String get ex_iliopsoas_supine_leg_raise;

  /// No description provided for @ex_iliopsoas_seated_band_pull.
  ///
  /// In en, this message translates to:
  /// **'Seated Knee Tuck (Band)'**
  String get ex_iliopsoas_seated_band_pull;

  /// No description provided for @ex_iliopsoas_seated_abd_band_pull.
  ///
  /// In en, this message translates to:
  /// **'Seated Knee Tuck & Open (Band)'**
  String get ex_iliopsoas_seated_abd_band_pull;

  /// No description provided for @ex_foam_hip_flex_knee_flex.
  ///
  /// In en, this message translates to:
  /// **'Hip Flexor Roll (Knee Bent)'**
  String get ex_foam_hip_flex_knee_flex;

  /// No description provided for @ex_foam_hip_flex_knee_ext.
  ///
  /// In en, this message translates to:
  /// **'Hip Flexor Roll (Leg Straight)'**
  String get ex_foam_hip_flex_knee_ext;

  /// No description provided for @ex_squat.
  ///
  /// In en, this message translates to:
  /// **'Squat'**
  String get ex_squat;

  /// No description provided for @ex_wide_squat.
  ///
  /// In en, this message translates to:
  /// **'Wide Squat'**
  String get ex_wide_squat;

  /// No description provided for @ex_mini_squat.
  ///
  /// In en, this message translates to:
  /// **'Mini Squat'**
  String get ex_mini_squat;

  /// No description provided for @ex_sumo_squat.
  ///
  /// In en, this message translates to:
  /// **'Sumo Squat'**
  String get ex_sumo_squat;

  /// No description provided for @ex_dumbbell_squat.
  ///
  /// In en, this message translates to:
  /// **'Dumbbell Squat'**
  String get ex_dumbbell_squat;

  /// No description provided for @ex_ball_squat.
  ///
  /// In en, this message translates to:
  /// **'Ball Squat'**
  String get ex_ball_squat;

  /// No description provided for @ex_squat_one_leg_fixed_quad.
  ///
  /// In en, this message translates to:
  /// **'Split Squat (Quad Focus)'**
  String get ex_squat_one_leg_fixed_quad;

  /// No description provided for @ex_squat_one_leg_fixed_glute.
  ///
  /// In en, this message translates to:
  /// **'Split Squat (Glute Focus)'**
  String get ex_squat_one_leg_fixed_glute;

  /// No description provided for @ex_lumbar_ext_sphinx.
  ///
  /// In en, this message translates to:
  /// **'Cobra Pose (Sphinx)'**
  String get ex_lumbar_ext_sphinx;

  /// No description provided for @ex_lumbar_ext_elbow_ext.
  ///
  /// In en, this message translates to:
  /// **'Cobra Pose (Full)'**
  String get ex_lumbar_ext_elbow_ext;

  /// No description provided for @ex_lumbar_ext_hand_walk.
  ///
  /// In en, this message translates to:
  /// **'Prone Hand Walk'**
  String get ex_lumbar_ext_hand_walk;

  /// No description provided for @ex_lumbar_ext_chin.
  ///
  /// In en, this message translates to:
  /// **'Lying Chin Rest'**
  String get ex_lumbar_ext_chin;

  /// No description provided for @ex_superman.
  ///
  /// In en, this message translates to:
  /// **'Superman'**
  String get ex_superman;

  /// No description provided for @ex_superman_one_leg.
  ///
  /// In en, this message translates to:
  /// **'Superman (Single Leg)'**
  String get ex_superman_one_leg;

  /// No description provided for @ex_bird_dog.
  ///
  /// In en, this message translates to:
  /// **'Bird Dog'**
  String get ex_bird_dog;

  /// No description provided for @ex_pelvic_anterior_tilt.
  ///
  /// In en, this message translates to:
  /// **'Pelvic Arch'**
  String get ex_pelvic_anterior_tilt;

  /// No description provided for @ex_plank.
  ///
  /// In en, this message translates to:
  /// **'Plank'**
  String get ex_plank;

  /// No description provided for @ex_plank_half.
  ///
  /// In en, this message translates to:
  /// **'Half Plank'**
  String get ex_plank_half;

  /// No description provided for @ex_plank_half_knee_bent.
  ///
  /// In en, this message translates to:
  /// **'Half Plank (Knees Bent)'**
  String get ex_plank_half_knee_bent;

  /// No description provided for @ex_side_plank.
  ///
  /// In en, this message translates to:
  /// **'Side Plank'**
  String get ex_side_plank;

  /// No description provided for @ex_side_plank_knee_bent_half.
  ///
  /// In en, this message translates to:
  /// **'Side Plank (Knees Bent)'**
  String get ex_side_plank_knee_bent_half;

  /// No description provided for @ex_side_plank_knee_ext_half.
  ///
  /// In en, this message translates to:
  /// **'Side Plank (Legs Straight)'**
  String get ex_side_plank_knee_ext_half;

  /// No description provided for @ex_side_plank_knee_ext_arm_ext.
  ///
  /// In en, this message translates to:
  /// **'Star Side Plank'**
  String get ex_side_plank_knee_ext_arm_ext;

  /// No description provided for @ex_bridge.
  ///
  /// In en, this message translates to:
  /// **'Glute Bridge'**
  String get ex_bridge;

  /// No description provided for @ex_bridge_one_leg.
  ///
  /// In en, this message translates to:
  /// **'Single Leg Glute Bridge'**
  String get ex_bridge_one_leg;

  /// No description provided for @ex_bridge_band.
  ///
  /// In en, this message translates to:
  /// **'Glute Bridge (Band)'**
  String get ex_bridge_band;

  /// No description provided for @ex_bridge_ball.
  ///
  /// In en, this message translates to:
  /// **'Glute Bridge (Ball)'**
  String get ex_bridge_ball;

  /// No description provided for @ex_hip_adductor_bridge_ball.
  ///
  /// In en, this message translates to:
  /// **'Inner Thigh Bridge (Ball)'**
  String get ex_hip_adductor_bridge_ball;

  /// No description provided for @ex_gmed_bridge.
  ///
  /// In en, this message translates to:
  /// **'Side Glute Bridge'**
  String get ex_gmed_bridge;

  /// No description provided for @ex_bridge_knee_ext.
  ///
  /// In en, this message translates to:
  /// **'Bridge & Kick'**
  String get ex_bridge_knee_ext;

  /// No description provided for @ex_bridge_knee_ext_hold.
  ///
  /// In en, this message translates to:
  /// **'Bridge & Hold'**
  String get ex_bridge_knee_ext_hold;

  /// No description provided for @ex_bridge_knee_ext_circle.
  ///
  /// In en, this message translates to:
  /// **'Bridge & Circle'**
  String get ex_bridge_knee_ext_circle;

  /// No description provided for @ex_wall_slide.
  ///
  /// In en, this message translates to:
  /// **'Wall Slides'**
  String get ex_wall_slide;

  /// No description provided for @ex_wall_arm_elev.
  ///
  /// In en, this message translates to:
  /// **'Wall Arm Raises'**
  String get ex_wall_arm_elev;

  /// No description provided for @ex_wall_arm_elev_chin_in.
  ///
  /// In en, this message translates to:
  /// **'Wall Arm Raises (Chin Tuck)'**
  String get ex_wall_arm_elev_chin_in;

  /// No description provided for @ex_wall_arm_elev_head_rot.
  ///
  /// In en, this message translates to:
  /// **'Wall Arm Raises (Head Turn)'**
  String get ex_wall_arm_elev_head_rot;

  /// No description provided for @ex_wall_head_rot.
  ///
  /// In en, this message translates to:
  /// **'Wall Head Turns'**
  String get ex_wall_head_rot;

  /// No description provided for @ex_gmed_wall.
  ///
  /// In en, this message translates to:
  /// **'Wall Press (Side Glute)'**
  String get ex_gmed_wall;

  /// No description provided for @ex_calf_stretch_wall.
  ///
  /// In en, this message translates to:
  /// **'Wall Calf Stretch'**
  String get ex_calf_stretch_wall;

  /// No description provided for @ex_achilles_stretch_wall.
  ///
  /// In en, this message translates to:
  /// **'Wall Achilles Stretch'**
  String get ex_achilles_stretch_wall;

  /// No description provided for @ex_chest_stretch_wall.
  ///
  /// In en, this message translates to:
  /// **'Wall Chest Opener'**
  String get ex_chest_stretch_wall;

  /// No description provided for @ex_band_pull_apart.
  ///
  /// In en, this message translates to:
  /// **'Band Pull Aparts'**
  String get ex_band_pull_apart;

  /// No description provided for @ex_band_pull_standing_row_1.
  ///
  /// In en, this message translates to:
  /// **'Standing Band Row (Bent Over)'**
  String get ex_band_pull_standing_row_1;

  /// No description provided for @ex_band_pull_standing_row_2.
  ///
  /// In en, this message translates to:
  /// **'Standing Band Row'**
  String get ex_band_pull_standing_row_2;

  /// No description provided for @ex_band_face_pull.
  ///
  /// In en, this message translates to:
  /// **'Face Pull'**
  String get ex_band_face_pull;

  /// No description provided for @ex_band_pull_trunk_rot.
  ///
  /// In en, this message translates to:
  /// **'Band Torso Twist'**
  String get ex_band_pull_trunk_rot;

  /// No description provided for @ex_band_pull_quadruped.
  ///
  /// In en, this message translates to:
  /// **'All Fours Band Row'**
  String get ex_band_pull_quadruped;

  /// No description provided for @ex_ankle_eversion_seated_band.
  ///
  /// In en, this message translates to:
  /// **'Ankle Turn Out (Band)'**
  String get ex_ankle_eversion_seated_band;

  /// No description provided for @ex_ankle_mobility_writing.
  ///
  /// In en, this message translates to:
  /// **'Ankle Alphabet'**
  String get ex_ankle_mobility_writing;

  /// No description provided for @ex_ankle_mobility_band_lunge.
  ///
  /// In en, this message translates to:
  /// **'Ankle Lunge (Band)'**
  String get ex_ankle_mobility_band_lunge;

  /// No description provided for @ex_ankle_mobility_standing_dorsi_band.
  ///
  /// In en, this message translates to:
  /// **'Standing Ankle Flex (Band)'**
  String get ex_ankle_mobility_standing_dorsi_band;

  /// No description provided for @ex_ankle_mobility_plantar_band.
  ///
  /// In en, this message translates to:
  /// **'Seated Toe Point (Band)'**
  String get ex_ankle_mobility_plantar_band;

  /// No description provided for @ex_in_calf_raise.
  ///
  /// In en, this message translates to:
  /// **'Inward Calf Raise'**
  String get ex_in_calf_raise;

  /// No description provided for @ex_e_calf_raise_ev.
  ///
  /// In en, this message translates to:
  /// **'Outward Calf Raise'**
  String get ex_e_calf_raise_ev;

  /// No description provided for @ex_calf_stretch_knee_flex.
  ///
  /// In en, this message translates to:
  /// **'Calf Stretch (Bent Knee)'**
  String get ex_calf_stretch_knee_flex;

  /// No description provided for @ex_calf_raise.
  ///
  /// In en, this message translates to:
  /// **'Calf Raise'**
  String get ex_calf_raise;

  /// No description provided for @ex_heel_raise_ball.
  ///
  /// In en, this message translates to:
  /// **'Heel Raise (Ball Squeeze)'**
  String get ex_heel_raise_ball;

  /// No description provided for @ex_knee_flex_calf_raise.
  ///
  /// In en, this message translates to:
  /// **'Bent Knee Calf Raise'**
  String get ex_knee_flex_calf_raise;

  /// No description provided for @ex_monster_walk_side.
  ///
  /// In en, this message translates to:
  /// **'Monster Walk (Side)'**
  String get ex_monster_walk_side;

  /// No description provided for @ex_monster_walk_forward.
  ///
  /// In en, this message translates to:
  /// **'Monster Walk (Forward)'**
  String get ex_monster_walk_forward;

  /// No description provided for @ex_monster_walk_stationary_forward.
  ///
  /// In en, this message translates to:
  /// **'Monster Walk (Stationary)'**
  String get ex_monster_walk_stationary_forward;

  /// No description provided for @ex_neck_iso_lateral.
  ///
  /// In en, this message translates to:
  /// **'Neck Hold (Side)'**
  String get ex_neck_iso_lateral;

  /// No description provided for @ex_neck_iso_extension.
  ///
  /// In en, this message translates to:
  /// **'Neck Hold (Back)'**
  String get ex_neck_iso_extension;

  /// No description provided for @ex_neck_iso_rotation.
  ///
  /// In en, this message translates to:
  /// **'Neck Hold (Turn)'**
  String get ex_neck_iso_rotation;

  /// No description provided for @ex_neck_ext_range.
  ///
  /// In en, this message translates to:
  /// **'Neck Look Up'**
  String get ex_neck_ext_range;

  /// No description provided for @ex_neck_rot_range.
  ///
  /// In en, this message translates to:
  /// **'Neck Look Side'**
  String get ex_neck_rot_range;

  /// No description provided for @ex_suboccipital_rel_finger.
  ///
  /// In en, this message translates to:
  /// **'Neck Base Massage (Finger)'**
  String get ex_suboccipital_rel_finger;

  /// No description provided for @ex_suboccipital_rel_foamroller.
  ///
  /// In en, this message translates to:
  /// **'Neck Base Massage (Roller)'**
  String get ex_suboccipital_rel_foamroller;

  /// No description provided for @ex_scm_stretch.
  ///
  /// In en, this message translates to:
  /// **'Side Neck Stretch'**
  String get ex_scm_stretch;

  /// No description provided for @ex_levator_scap_stretch.
  ///
  /// In en, this message translates to:
  /// **'Back Neck Stretch'**
  String get ex_levator_scap_stretch;

  /// No description provided for @ex_upper_trap_stretch_front.
  ///
  /// In en, this message translates to:
  /// **'Trap Stretch (Front)'**
  String get ex_upper_trap_stretch_front;

  /// No description provided for @ex_upper_trap_stretch_side.
  ///
  /// In en, this message translates to:
  /// **'Trap Stretch (Side)'**
  String get ex_upper_trap_stretch_side;

  /// No description provided for @ex_mid_scalene_stretch.
  ///
  /// In en, this message translates to:
  /// **'Side Neck Deep Stretch'**
  String get ex_mid_scalene_stretch;

  /// No description provided for @ex_post_scalene_stretch.
  ///
  /// In en, this message translates to:
  /// **'Back Neck Deep Stretch'**
  String get ex_post_scalene_stretch;

  /// No description provided for @ex_ant_scalene_stretch.
  ///
  /// In en, this message translates to:
  /// **'Front Neck Stretch'**
  String get ex_ant_scalene_stretch;

  /// No description provided for @ex_neck_stretch_arm_open.
  ///
  /// In en, this message translates to:
  /// **'Neck Stretch (Arm Reach)'**
  String get ex_neck_stretch_arm_open;

  /// No description provided for @ex_neck_traction_occiput.
  ///
  /// In en, this message translates to:
  /// **'Gentle Neck Pull (Back)'**
  String get ex_neck_traction_occiput;

  /// No description provided for @ex_neck_traction_chin.
  ///
  /// In en, this message translates to:
  /// **'Gentle Neck Lift (Chin)'**
  String get ex_neck_traction_chin;

  /// No description provided for @ex_mini_lunge.
  ///
  /// In en, this message translates to:
  /// **'Mini Lunge'**
  String get ex_mini_lunge;

  /// No description provided for @ex_forward_lunge.
  ///
  /// In en, this message translates to:
  /// **'Forward Lunge'**
  String get ex_forward_lunge;

  /// No description provided for @ex_reverse_lunge.
  ///
  /// In en, this message translates to:
  /// **'Reverse Lunge'**
  String get ex_reverse_lunge;

  /// No description provided for @ex_side_lunge.
  ///
  /// In en, this message translates to:
  /// **'Side Lunge'**
  String get ex_side_lunge;

  /// No description provided for @ex_oblique_lunge.
  ///
  /// In en, this message translates to:
  /// **'Curtsy Lunge'**
  String get ex_oblique_lunge;

  /// No description provided for @ex_lunge_twist_forward.
  ///
  /// In en, this message translates to:
  /// **'Lunge & Twist (Forward)'**
  String get ex_lunge_twist_forward;

  /// No description provided for @ex_lunge_twist_backward.
  ///
  /// In en, this message translates to:
  /// **'Lunge & Twist (Backward)'**
  String get ex_lunge_twist_backward;

  /// No description provided for @ex_chest_stretch_lunge.
  ///
  /// In en, this message translates to:
  /// **'Lunge Chest Opener'**
  String get ex_chest_stretch_lunge;

  /// No description provided for @ex_glute_max_frog_lift.
  ///
  /// In en, this message translates to:
  /// **'Frog Pump'**
  String get ex_glute_max_frog_lift;

  /// No description provided for @ex_prone_leg_raise.
  ///
  /// In en, this message translates to:
  /// **'Lying Leg Lift'**
  String get ex_prone_leg_raise;

  /// No description provided for @ex_glute_max_df_knee_flex_lift.
  ///
  /// In en, this message translates to:
  /// **'Glute Kickback (Flex/Bent)'**
  String get ex_glute_max_df_knee_flex_lift;

  /// No description provided for @ex_glute_max_df_knee_ext_lift.
  ///
  /// In en, this message translates to:
  /// **'Glute Kickback (Flex/Straight)'**
  String get ex_glute_max_df_knee_ext_lift;

  /// No description provided for @ex_glute_max_pf_knee_flex_lift.
  ///
  /// In en, this message translates to:
  /// **'Glute Kickback (Point/Bent)'**
  String get ex_glute_max_pf_knee_flex_lift;

  /// No description provided for @ex_glute_max_pf_knee_ext_lift.
  ///
  /// In en, this message translates to:
  /// **'Glute Kickback (Point/Straight)'**
  String get ex_glute_max_pf_knee_ext_lift;

  /// No description provided for @ex_glute_max_stand_lift.
  ///
  /// In en, this message translates to:
  /// **'Standing Glute Kickback'**
  String get ex_glute_max_stand_lift;

  /// No description provided for @ex_quad_forward.
  ///
  /// In en, this message translates to:
  /// **'Bear Crawl (Forward)'**
  String get ex_quad_forward;

  /// No description provided for @ex_quad_backward.
  ///
  /// In en, this message translates to:
  /// **'Bear Crawl (Backward)'**
  String get ex_quad_backward;

  /// No description provided for @ex_scap_mo_quad_backward.
  ///
  /// In en, this message translates to:
  /// **'Shoulder Blade Glide (Back)'**
  String get ex_scap_mo_quad_backward;

  /// No description provided for @ex_quadruped_chin.
  ///
  /// In en, this message translates to:
  /// **'All Fours Neck Align'**
  String get ex_quadruped_chin;

  /// No description provided for @ex_quadruped_head_rot.
  ///
  /// In en, this message translates to:
  /// **'All Fours Head Turn'**
  String get ex_quadruped_head_rot;

  /// No description provided for @ex_lat_stretch_quad.
  ///
  /// In en, this message translates to:
  /// **'Child\'s Pose Lat Stretch'**
  String get ex_lat_stretch_quad;

  /// No description provided for @ex_rhomboid_stretch_quad.
  ///
  /// In en, this message translates to:
  /// **'Thread the Needle'**
  String get ex_rhomboid_stretch_quad;

  /// No description provided for @ex_cervical_retraction.
  ///
  /// In en, this message translates to:
  /// **'Neck Retraction'**
  String get ex_cervical_retraction;

  /// No description provided for @ex_supine_chin.
  ///
  /// In en, this message translates to:
  /// **'Lying Neck Align'**
  String get ex_supine_chin;

  /// No description provided for @ex_chin_tuck_seated.
  ///
  /// In en, this message translates to:
  /// **'Seated Neck Align'**
  String get ex_chin_tuck_seated;

  /// No description provided for @ex_chin_side_lying.
  ///
  /// In en, this message translates to:
  /// **'Side Lying Neck Align'**
  String get ex_chin_side_lying;

  /// No description provided for @ex_chin_tuck_plank.
  ///
  /// In en, this message translates to:
  /// **'Plank Neck Align'**
  String get ex_chin_tuck_plank;

  /// No description provided for @ex_supine_chin_elev.
  ///
  /// In en, this message translates to:
  /// **'Lying Neck Lift'**
  String get ex_supine_chin_elev;

  /// No description provided for @ex_supine_head_elev_chin.
  ///
  /// In en, this message translates to:
  /// **'Lying Head Lift'**
  String get ex_supine_head_elev_chin;

  /// No description provided for @ex_deadbug_core.
  ///
  /// In en, this message translates to:
  /// **'Deadbug (Core Focus)'**
  String get ex_deadbug_core;

  /// No description provided for @ex_ball_deadbug.
  ///
  /// In en, this message translates to:
  /// **'Deadbug (Ball)'**
  String get ex_ball_deadbug;

  /// No description provided for @ex_deadbug.
  ///
  /// In en, this message translates to:
  /// **'Deadbug'**
  String get ex_deadbug;

  /// No description provided for @ex_bicycle_crunch.
  ///
  /// In en, this message translates to:
  /// **'Bicycle Crunch'**
  String get ex_bicycle_crunch;

  /// No description provided for @ex_adductor_frog_stretch.
  ///
  /// In en, this message translates to:
  /// **'Frog Stretch'**
  String get ex_adductor_frog_stretch;

  /// No description provided for @ex_adductor_backward_stretch.
  ///
  /// In en, this message translates to:
  /// **'Inner Thigh Rockback'**
  String get ex_adductor_backward_stretch;

  /// No description provided for @ex_hip_adductor_side_plank_1.
  ///
  /// In en, this message translates to:
  /// **'Copenhagen Plank (Floor)'**
  String get ex_hip_adductor_side_plank_1;

  /// No description provided for @ex_hip_adductor_side_plank_2.
  ///
  /// In en, this message translates to:
  /// **'Copenhagen Plank (Bench)'**
  String get ex_hip_adductor_side_plank_2;

  /// No description provided for @ex_hip_adductor_side_leg_raise.
  ///
  /// In en, this message translates to:
  /// **'Inner Thigh Leg Lift'**
  String get ex_hip_adductor_side_leg_raise;

  /// No description provided for @ex_foam_hip_adduct_frog.
  ///
  /// In en, this message translates to:
  /// **'Foam Roll (Inner Thigh)'**
  String get ex_foam_hip_adduct_frog;

  /// No description provided for @ex_hip_flexor_stretch.
  ///
  /// In en, this message translates to:
  /// **'Kneeling Hip Stretch'**
  String get ex_hip_flexor_stretch;

  /// No description provided for @ex_foam_hip_flex_stretch.
  ///
  /// In en, this message translates to:
  /// **'Foam Roll Stretch (Hip)'**
  String get ex_foam_hip_flex_stretch;

  /// No description provided for @ex_foam_hip_rf_stretch.
  ///
  /// In en, this message translates to:
  /// **'Foam Roll Stretch (Quad)'**
  String get ex_foam_hip_rf_stretch;

  /// No description provided for @ex_chest_stretch_arm_lunge.
  ///
  /// In en, this message translates to:
  /// **'Lunge Arm Open Stretch'**
  String get ex_chest_stretch_arm_lunge;

  /// No description provided for @ex_piriformis_stretch.
  ///
  /// In en, this message translates to:
  /// **'Figure 4 Stretch'**
  String get ex_piriformis_stretch;

  /// No description provided for @ex_foam_hip_relax.
  ///
  /// In en, this message translates to:
  /// **'Hip Release (Foam Roller)'**
  String get ex_foam_hip_relax;

  /// No description provided for @ex_hamstring_stretch_figure4.
  ///
  /// In en, this message translates to:
  /// **'Lying Leg Pull (Figure 4)'**
  String get ex_hamstring_stretch_figure4;

  /// No description provided for @ex_hamstring_stretch_towel.
  ///
  /// In en, this message translates to:
  /// **'Lying Leg Pull (Towel)'**
  String get ex_hamstring_stretch_towel;

  /// No description provided for @ex_tfl_stretch.
  ///
  /// In en, this message translates to:
  /// **'Outer Hip Stretch'**
  String get ex_tfl_stretch;

  /// No description provided for @ex_tfl_roll_release.
  ///
  /// In en, this message translates to:
  /// **'Outer Hip Roll Release'**
  String get ex_tfl_roll_release;

  /// No description provided for @ex_calf_stretch_towel.
  ///
  /// In en, this message translates to:
  /// **'Seated Calf Stretch (Towel)'**
  String get ex_calf_stretch_towel;

  /// No description provided for @ex_calf_stretch_stairs.
  ///
  /// In en, this message translates to:
  /// **'Stair Calf Stretch'**
  String get ex_calf_stretch_stairs;

  /// No description provided for @ex_towel_knee_ext_hold.
  ///
  /// In en, this message translates to:
  /// **'Towel Knee Press'**
  String get ex_towel_knee_ext_hold;

  /// No description provided for @ex_foam_knee_ext_hold.
  ///
  /// In en, this message translates to:
  /// **'Foam Knee Press'**
  String get ex_foam_knee_ext_hold;

  /// No description provided for @ex_sit_knee_up_down.
  ///
  /// In en, this message translates to:
  /// **'Seated Leg Pulse'**
  String get ex_sit_knee_up_down;

  /// No description provided for @ex_sit_knee_ext.
  ///
  /// In en, this message translates to:
  /// **'Seated Leg Kick'**
  String get ex_sit_knee_ext;

  /// No description provided for @ex_sit_knee_ext_band.
  ///
  /// In en, this message translates to:
  /// **'Seated Leg Kick (Band)'**
  String get ex_sit_knee_ext_band;

  /// No description provided for @ex_side_leg_raise.
  ///
  /// In en, this message translates to:
  /// **'Side Leg Raise'**
  String get ex_side_leg_raise;

  /// No description provided for @ex_gmed_knee_ext_leg_up.
  ///
  /// In en, this message translates to:
  /// **'Side Lying Leg Lift (Straight)'**
  String get ex_gmed_knee_ext_leg_up;

  /// No description provided for @ex_gmed_band_ext_leg_up.
  ///
  /// In en, this message translates to:
  /// **'Band Side Lying Leg Lift'**
  String get ex_gmed_band_ext_leg_up;

  /// No description provided for @ex_gmed_band_stand.
  ///
  /// In en, this message translates to:
  /// **'Standing Side Kick (Band)'**
  String get ex_gmed_band_stand;

  /// No description provided for @ex_rotator_ext_rot.
  ///
  /// In en, this message translates to:
  /// **'Shoulder Turn Out'**
  String get ex_rotator_ext_rot;

  /// No description provided for @ex_rotator_int_rot.
  ///
  /// In en, this message translates to:
  /// **'Shoulder Turn In'**
  String get ex_rotator_int_rot;

  /// No description provided for @ex_rotator_90abd_ext_rot.
  ///
  /// In en, this message translates to:
  /// **'Shoulder 90/90 Turn Out'**
  String get ex_rotator_90abd_ext_rot;

  /// No description provided for @ex_rotator_90abd_int_rot.
  ///
  /// In en, this message translates to:
  /// **'Shoulder 90/90 Turn In'**
  String get ex_rotator_90abd_int_rot;

  /// No description provided for @ex_rotator_serratus_infra.
  ///
  /// In en, this message translates to:
  /// **'Shoulder Reach & Turn'**
  String get ex_rotator_serratus_infra;

  /// No description provided for @ex_scap_stabil_90t.
  ///
  /// In en, this message translates to:
  /// **'T-Raise Hold'**
  String get ex_scap_stabil_90t;

  /// No description provided for @ex_scap_stabil_90w.
  ///
  /// In en, this message translates to:
  /// **'W-Raise Hold'**
  String get ex_scap_stabil_90w;

  /// No description provided for @ex_scap_stabil_ut_inhibit.
  ///
  /// In en, this message translates to:
  /// **'Shoulder Drop & Squeeze'**
  String get ex_scap_stabil_ut_inhibit;

  /// No description provided for @ex_scap_stabil_ut_active.
  ///
  /// In en, this message translates to:
  /// **'Shoulder Shrug & Release'**
  String get ex_scap_stabil_ut_active;

  /// No description provided for @ex_scap_retraction.
  ///
  /// In en, this message translates to:
  /// **'Shoulder Blade Squeeze'**
  String get ex_scap_retraction;

  /// No description provided for @ex_serratus_push_plus_elbow.
  ///
  /// In en, this message translates to:
  /// **'Elbow Scapula Push-Up'**
  String get ex_serratus_push_plus_elbow;

  /// No description provided for @ex_serratus_push_plus.
  ///
  /// In en, this message translates to:
  /// **'Scapula Push-Up'**
  String get ex_serratus_push_plus;

  /// No description provided for @ex_serratus_supine_push_plus_band.
  ///
  /// In en, this message translates to:
  /// **'Lying Scapula Punch (Band)'**
  String get ex_serratus_supine_push_plus_band;

  /// No description provided for @ex_serratus_supine_push_plus.
  ///
  /// In en, this message translates to:
  /// **'Lying Scapula Punch'**
  String get ex_serratus_supine_push_plus;

  /// No description provided for @ex_serratus_stand_push_plus_band.
  ///
  /// In en, this message translates to:
  /// **'Standing Scapula Punch (Band)'**
  String get ex_serratus_stand_push_plus_band;

  /// No description provided for @ex_prone_ii.
  ///
  /// In en, this message translates to:
  /// **'Lying \'I\' Raise'**
  String get ex_prone_ii;

  /// No description provided for @ex_prone_t.
  ///
  /// In en, this message translates to:
  /// **'Lying \'T\' Raise'**
  String get ex_prone_t;

  /// No description provided for @ex_prone_w.
  ///
  /// In en, this message translates to:
  /// **'Lying \'W\' Raise'**
  String get ex_prone_w;

  /// No description provided for @ex_prone_y.
  ///
  /// In en, this message translates to:
  /// **'Lying \'Y\' Raise'**
  String get ex_prone_y;

  /// No description provided for @ex_shoulder_mo_flex.
  ///
  /// In en, this message translates to:
  /// **'Arm Raise (Front)'**
  String get ex_shoulder_mo_flex;

  /// No description provided for @ex_shoulder_mo_abd.
  ///
  /// In en, this message translates to:
  /// **'Arm Raise (Side)'**
  String get ex_shoulder_mo_abd;

  /// No description provided for @ex_shoulder_mo_ir.
  ///
  /// In en, this message translates to:
  /// **'Arm Twist (Internal)'**
  String get ex_shoulder_mo_ir;

  /// No description provided for @ex_shoulder_mo_ext.
  ///
  /// In en, this message translates to:
  /// **'Arm Swing (Back)'**
  String get ex_shoulder_mo_ext;

  /// No description provided for @ex_walking_in_place.
  ///
  /// In en, this message translates to:
  /// **'Marching in Place'**
  String get ex_walking_in_place;

  /// No description provided for @ex_jump_in_place.
  ///
  /// In en, this message translates to:
  /// **'Jumping in Place'**
  String get ex_jump_in_place;

  /// No description provided for @ex_jump_front_arm.
  ///
  /// In en, this message translates to:
  /// **'Front Arm Jacks'**
  String get ex_jump_front_arm;

  /// No description provided for @ex_slow_burpee.
  ///
  /// In en, this message translates to:
  /// **'Slow Burpee'**
  String get ex_slow_burpee;

  /// No description provided for @ex_fly_jack.
  ///
  /// In en, this message translates to:
  /// **'Fly Jacks'**
  String get ex_fly_jack;

  /// No description provided for @ex_mountain_climber.
  ///
  /// In en, this message translates to:
  /// **'Mountain Climber'**
  String get ex_mountain_climber;

  /// No description provided for @ex_high_knee_jack.
  ///
  /// In en, this message translates to:
  /// **'High Knee Jacks'**
  String get ex_high_knee_jack;

  /// No description provided for @ex_fast_feet.
  ///
  /// In en, this message translates to:
  /// **'Fast Feet'**
  String get ex_fast_feet;

  /// No description provided for @ex_jumping_jack.
  ///
  /// In en, this message translates to:
  /// **'Jumping Jacks'**
  String get ex_jumping_jack;

  /// No description provided for @ex_plank_leg_lift.
  ///
  /// In en, this message translates to:
  /// **'Plank Leg Lift'**
  String get ex_plank_leg_lift;

  /// No description provided for @ex_plank_full.
  ///
  /// In en, this message translates to:
  /// **'Full Plank'**
  String get ex_plank_full;

  /// No description provided for @ex_lunge_jack.
  ///
  /// In en, this message translates to:
  /// **'Lunge Jacks'**
  String get ex_lunge_jack;

  /// No description provided for @ex_skater_hops.
  ///
  /// In en, this message translates to:
  /// **'Skater Hops'**
  String get ex_skater_hops;

  /// No description provided for @ex_trunk_kick.
  ///
  /// In en, this message translates to:
  /// **'Standing Kick'**
  String get ex_trunk_kick;

  /// No description provided for @ex_stance_jack.
  ///
  /// In en, this message translates to:
  /// **'Stance Jacks'**
  String get ex_stance_jack;

  /// No description provided for @ex_torso_twist.
  ///
  /// In en, this message translates to:
  /// **'Standing Torso Twist'**
  String get ex_torso_twist;

  /// No description provided for @ex_torso_stretch.
  ///
  /// In en, this message translates to:
  /// **'Torso Stretch'**
  String get ex_torso_stretch;

  /// No description provided for @ex_hip_stretch.
  ///
  /// In en, this message translates to:
  /// **'Hip Stretch'**
  String get ex_hip_stretch;

  /// No description provided for @ex_hamstring_stretch.
  ///
  /// In en, this message translates to:
  /// **'Hamstring Stretch'**
  String get ex_hamstring_stretch;

  /// No description provided for @ex_neck_stretch.
  ///
  /// In en, this message translates to:
  /// **'Neck Stretch'**
  String get ex_neck_stretch;

  /// No description provided for @ex_golf_lunge_trunk_rot.
  ///
  /// In en, this message translates to:
  /// **'Lunge Torso Twist (Golf)'**
  String get ex_golf_lunge_trunk_rot;

  /// No description provided for @ex_golf_band_trunk_rot.
  ///
  /// In en, this message translates to:
  /// **'Band Torso Twist (Golf)'**
  String get ex_golf_band_trunk_rot;

  /// No description provided for @ex_golf_holding_band_trunk_rot.
  ///
  /// In en, this message translates to:
  /// **'Static Band Twist'**
  String get ex_golf_holding_band_trunk_rot;

  /// No description provided for @ex_golf_swing.
  ///
  /// In en, this message translates to:
  /// **'Golf Swing Practice'**
  String get ex_golf_swing;

  /// No description provided for @ex_golf_fwd_move_trunk_rot.
  ///
  /// In en, this message translates to:
  /// **'Forward Step Twist'**
  String get ex_golf_fwd_move_trunk_rot;

  /// No description provided for @ex_golf_fwd_move_swing.
  ///
  /// In en, this message translates to:
  /// **'Forward Step Swing'**
  String get ex_golf_fwd_move_swing;

  /// No description provided for @ex_golf_side_move_trunk_rot.
  ///
  /// In en, this message translates to:
  /// **'Side Step Twist'**
  String get ex_golf_side_move_trunk_rot;

  /// No description provided for @ex_golf_static_trunk_rot.
  ///
  /// In en, this message translates to:
  /// **'Static Torso Twist'**
  String get ex_golf_static_trunk_rot;

  /// No description provided for @ex_golf_trunk_rot_stabil.
  ///
  /// In en, this message translates to:
  /// **'Bridge Torso Twist'**
  String get ex_golf_trunk_rot_stabil;

  /// No description provided for @ex_golf_trunk_stabil.
  ///
  /// In en, this message translates to:
  /// **'Bridge Arm Reach'**
  String get ex_golf_trunk_stabil;

  /// No description provided for @ex_golf_foam_trunk_rot.
  ///
  /// In en, this message translates to:
  /// **'Foam Roller Twist'**
  String get ex_golf_foam_trunk_rot;

  /// No description provided for @ex_supine_head_rot.
  ///
  /// In en, this message translates to:
  /// **'Lying Head Turn'**
  String get ex_supine_head_rot;

  /// No description provided for @ex_supine_ele_chin_rot.
  ///
  /// In en, this message translates to:
  /// **'Lying Head Lift & Turn'**
  String get ex_supine_ele_chin_rot;

  /// No description provided for @ex_vmo_strengthen.
  ///
  /// In en, this message translates to:
  /// **'Inner Quad Builder'**
  String get ex_vmo_strengthen;

  /// No description provided for @ex_ankle_mobility_seated_dorsi_band.
  ///
  /// In en, this message translates to:
  /// **'Seated Toe Pull (Band)'**
  String get ex_ankle_mobility_seated_dorsi_band;

  /// No description provided for @ex_foam_hip_circle.
  ///
  /// In en, this message translates to:
  /// **'Hip Circle (Roller)'**
  String get ex_foam_hip_circle;

  /// No description provided for @ex_foam_hip_one_circle.
  ///
  /// In en, this message translates to:
  /// **'One Leg Circle (Roller)'**
  String get ex_foam_hip_one_circle;

  /// No description provided for @ex_heel_goblet_squat.
  ///
  /// In en, this message translates to:
  /// **'Heels Up Goblet Squat'**
  String get ex_heel_goblet_squat;

  /// No description provided for @ex_calf_stretch_band_pull.
  ///
  /// In en, this message translates to:
  /// **'Calf Stretch (Band)'**
  String get ex_calf_stretch_band_pull;

  /// No description provided for @ex_band_foot_rock_paper_scissors_alt.
  ///
  /// In en, this message translates to:
  /// **'Band Toe Games (Alt)'**
  String get ex_band_foot_rock_paper_scissors_alt;

  /// No description provided for @ex_hamstring_stand_knee_flex.
  ///
  /// In en, this message translates to:
  /// **'Standing Leg Curl'**
  String get ex_hamstring_stand_knee_flex;

  /// No description provided for @ex_hamstring_prone_knee_flex.
  ///
  /// In en, this message translates to:
  /// **'Lying Leg Curl'**
  String get ex_hamstring_prone_knee_flex;

  /// No description provided for @ex_rest_cardio_running.
  ///
  /// In en, this message translates to:
  /// **'Active Rest (Jogging)'**
  String get ex_rest_cardio_running;

  /// No description provided for @ex_jump_soft_landing.
  ///
  /// In en, this message translates to:
  /// **'Soft Landing Jump'**
  String get ex_jump_soft_landing;

  /// No description provided for @ex_ces.
  ///
  /// In en, this message translates to:
  /// **'Flat Neck Recommended Exercises'**
  String get ex_ces;

  /// No description provided for @ex_cfs.
  ///
  /// In en, this message translates to:
  /// **'Forward Head RecommendedExercises'**
  String get ex_cfs;

  /// No description provided for @ex_tes.
  ///
  /// In en, this message translates to:
  /// **'Flat Back Recommended Exercises'**
  String get ex_tes;

  /// No description provided for @ex_tfs.
  ///
  /// In en, this message translates to:
  /// **'Hunchback Recommended Exercises'**
  String get ex_tfs;

  /// No description provided for @ex_les.
  ///
  /// In en, this message translates to:
  /// **'Lumbar Arched Back Recommended Exercises'**
  String get ex_les;

  /// No description provided for @ex_lfs.
  ///
  /// In en, this message translates to:
  /// **'Lumbar Round Back Recommended Exercises'**
  String get ex_lfs;

  /// No description provided for @ex_pat.
  ///
  /// In en, this message translates to:
  /// **'Anterior Pelvic Tilt Recommended Exercises'**
  String get ex_pat;

  /// No description provided for @ex_ppt.
  ///
  /// In en, this message translates to:
  /// **'Posterior Pelvic Tilt Recommended Exercises'**
  String get ex_ppt;

  /// No description provided for @ex_hadds.
  ///
  /// In en, this message translates to:
  /// **'Hip Adduction Recommended Exercises'**
  String get ex_hadds;

  /// No description provided for @ex_habds.
  ///
  /// In en, this message translates to:
  /// **'Hip Abduction Recommended Exercises'**
  String get ex_habds;

  /// No description provided for @ex_kval.
  ///
  /// In en, this message translates to:
  /// **'Knock Knees Recommended Exercises'**
  String get ex_kval;

  /// No description provided for @ex_kvar.
  ///
  /// In en, this message translates to:
  /// **'Bow Legs Recommended Exercises'**
  String get ex_kvar;

  /// No description provided for @ex_ps.
  ///
  /// In en, this message translates to:
  /// **'Flat Foot Recommended Exercises'**
  String get ex_ps;

  /// No description provided for @ex_ss.
  ///
  /// In en, this message translates to:
  /// **'High Arch Recommended Exercises'**
  String get ex_ss;

  /// No description provided for @dateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// No description provided for @value.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get value;

  /// No description provided for @diagnosisName.
  ///
  /// In en, this message translates to:
  /// **'Analysis Name'**
  String get diagnosisName;

  /// No description provided for @pdfGenerating.
  ///
  /// In en, this message translates to:
  /// **'Generating PDF Report...'**
  String get pdfGenerating;

  /// No description provided for @viewCustomExercise.
  ///
  /// In en, this message translates to:
  /// **'View Recommended Exercises'**
  String get viewCustomExercise;

  /// No description provided for @m_biceps_femoris_short.
  ///
  /// In en, this message translates to:
  /// **'Biceps femoris (short head)'**
  String get m_biceps_femoris_short;

  /// No description provided for @m_tfl.
  ///
  /// In en, this message translates to:
  /// **'TFL'**
  String get m_tfl;

  /// No description provided for @m_lat_gastrocnemius.
  ///
  /// In en, this message translates to:
  /// **'Lateral gastrocnemius'**
  String get m_lat_gastrocnemius;

  /// No description provided for @m_soleus.
  ///
  /// In en, this message translates to:
  /// **'Soleus'**
  String get m_soleus;

  /// No description provided for @m_gluteus_med_max.
  ///
  /// In en, this message translates to:
  /// **'Gluteus medius/maximus'**
  String get m_gluteus_med_max;

  /// No description provided for @m_medial_hamstring.
  ///
  /// In en, this message translates to:
  /// **'Medial hamstring'**
  String get m_medial_hamstring;

  /// No description provided for @m_gracilis.
  ///
  /// In en, this message translates to:
  /// **'Gracilis'**
  String get m_gracilis;

  /// No description provided for @m_sartorius.
  ///
  /// In en, this message translates to:
  /// **'Sartorius'**
  String get m_sartorius;

  /// No description provided for @m_popliteus.
  ///
  /// In en, this message translates to:
  /// **'Popliteus'**
  String get m_popliteus;

  /// No description provided for @m_biceps_femoris.
  ///
  /// In en, this message translates to:
  /// **'Biceps femoris'**
  String get m_biceps_femoris;

  /// No description provided for @m_peroneal.
  ///
  /// In en, this message translates to:
  /// **'Peroneal complex'**
  String get m_peroneal;

  /// No description provided for @m_gluteus_medius.
  ///
  /// In en, this message translates to:
  /// **'Gluteus medius'**
  String get m_gluteus_medius;

  /// No description provided for @m_tibialis_ant_post.
  ///
  /// In en, this message translates to:
  /// **'Tibialis anterior/posterior'**
  String get m_tibialis_ant_post;

  /// No description provided for @m_adductor.
  ///
  /// In en, this message translates to:
  /// **'Adductor complex'**
  String get m_adductor;

  /// No description provided for @m_vastus_lateralis.
  ///
  /// In en, this message translates to:
  /// **'Vastus lateralis'**
  String get m_vastus_lateralis;

  /// No description provided for @m_gluteus_maximus.
  ///
  /// In en, this message translates to:
  /// **'Gluteus maximus'**
  String get m_gluteus_maximus;

  /// No description provided for @m_vmo.
  ///
  /// In en, this message translates to:
  /// **'VMO'**
  String get m_vmo;

  /// No description provided for @m_gluteus_minimus.
  ///
  /// In en, this message translates to:
  /// **'Gluteus minimus'**
  String get m_gluteus_minimus;

  /// No description provided for @m_piriformis.
  ///
  /// In en, this message translates to:
  /// **'Piriformis'**
  String get m_piriformis;

  /// No description provided for @m_rectus_abdominis.
  ///
  /// In en, this message translates to:
  /// **'Rectus abdominus'**
  String get m_rectus_abdominis;

  /// No description provided for @m_ext_oblique.
  ///
  /// In en, this message translates to:
  /// **'External oblique'**
  String get m_ext_oblique;

  /// No description provided for @m_hip_flexor.
  ///
  /// In en, this message translates to:
  /// **'Hip flexor complex'**
  String get m_hip_flexor;

  /// No description provided for @m_gastrocnemius.
  ///
  /// In en, this message translates to:
  /// **'Gastrocnemius'**
  String get m_gastrocnemius;

  /// No description provided for @m_core_stabilizers.
  ///
  /// In en, this message translates to:
  /// **'Intrinsic core stabilizers'**
  String get m_core_stabilizers;

  /// No description provided for @m_erector_spinae.
  ///
  /// In en, this message translates to:
  /// **'Erector spinae'**
  String get m_erector_spinae;

  /// No description provided for @m_hamstrings.
  ///
  /// In en, this message translates to:
  /// **'Hamstrings'**
  String get m_hamstrings;

  /// No description provided for @m_latissimus_dorsi.
  ///
  /// In en, this message translates to:
  /// **'Latissimus dorsi'**
  String get m_latissimus_dorsi;

  /// No description provided for @m_teres_major.
  ///
  /// In en, this message translates to:
  /// **'Teres major'**
  String get m_teres_major;

  /// No description provided for @m_pectoralis.
  ///
  /// In en, this message translates to:
  /// **'Pectoralis major/minor'**
  String get m_pectoralis;

  /// No description provided for @m_mid_low_trapezius.
  ///
  /// In en, this message translates to:
  /// **'Middle/Lower trapezius'**
  String get m_mid_low_trapezius;

  /// No description provided for @m_rhomboids.
  ///
  /// In en, this message translates to:
  /// **'Rhomboids'**
  String get m_rhomboids;

  /// No description provided for @m_rotator_cuff.
  ///
  /// In en, this message translates to:
  /// **'Rotator cuff'**
  String get m_rotator_cuff;

  /// No description provided for @m_ant_tibialis.
  ///
  /// In en, this message translates to:
  /// **'Anterior tibialis'**
  String get m_ant_tibialis;

  /// No description provided for @ex_golf_xfactor.
  ///
  /// In en, this message translates to:
  /// **'X-Factor Improvement Exercise'**
  String get ex_golf_xfactor;

  /// No description provided for @ex_golf_thoracic.
  ///
  /// In en, this message translates to:
  /// **'Thoracic Mobility (Shoulder Turn) Exercise'**
  String get ex_golf_thoracic;

  /// No description provided for @ex_golf_pelvic.
  ///
  /// In en, this message translates to:
  /// **'Pelvic Rotation Exercise'**
  String get ex_golf_pelvic;

  /// No description provided for @ex_golf_sway.
  ///
  /// In en, this message translates to:
  /// **'Sway/Slide Correction'**
  String get ex_golf_sway;

  /// No description provided for @ex_golf_spine.
  ///
  /// In en, this message translates to:
  /// **'Spine Angle Maintenance Exercise'**
  String get ex_golf_spine;

  /// No description provided for @ex_golf_head.
  ///
  /// In en, this message translates to:
  /// **'Head/Cervical Stabilization Exercise'**
  String get ex_golf_head;

  /// No description provided for @ex_golf_lower.
  ///
  /// In en, this message translates to:
  /// **'Lower Body/Knee Stabilization Exercise'**
  String get ex_golf_lower;

  /// No description provided for @golfExcellentSwing.
  ///
  /// In en, this message translates to:
  /// **'Excellent Swing!'**
  String get golfExcellentSwing;

  /// No description provided for @golfPhaseFollowThroughShort.
  ///
  /// In en, this message translates to:
  /// **'Follow\nThrough'**
  String get golfPhaseFollowThroughShort;

  /// No description provided for @golfPhaseTakeawayShort.
  ///
  /// In en, this message translates to:
  /// **'Take\nAway'**
  String get golfPhaseTakeawayShort;

  /// No description provided for @golfPhaseBackswingShort.
  ///
  /// In en, this message translates to:
  /// **'Back\nSwing'**
  String get golfPhaseBackswingShort;

  /// No description provided for @golfPhaseDownswingShort.
  ///
  /// In en, this message translates to:
  /// **'Down\nSwing'**
  String get golfPhaseDownswingShort;

  /// No description provided for @premiumRequired.
  ///
  /// In en, this message translates to:
  /// **'Premium Required'**
  String get premiumRequired;

  /// No description provided for @premiumContentDesc.
  ///
  /// In en, this message translates to:
  /// **'Subscription is required to use this feature.'**
  String get premiumContentDesc;

  /// No description provided for @subscribeNow.
  ///
  /// In en, this message translates to:
  /// **'Subscribe to Unlock All'**
  String get subscribeNow;

  /// No description provided for @restorePurchase.
  ///
  /// In en, this message translates to:
  /// **'Restore Purchase'**
  String get restorePurchase;

  /// No description provided for @subscriptionActive.
  ///
  /// In en, this message translates to:
  /// **'You are a Premium User.'**
  String get subscriptionActive;

  /// No description provided for @lockedFeature.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get lockedFeature;

  /// No description provided for @diyExerciseCreationTitle.
  ///
  /// In en, this message translates to:
  /// **'Create DIY Exercise'**
  String get diyExerciseCreationTitle;

  /// No description provided for @exerciseTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Exercise Title'**
  String get exerciseTitleLabel;

  /// No description provided for @exerciseTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your exercise title'**
  String get exerciseTitleHint;

  /// No description provided for @exerciseDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description (Voice Guide)'**
  String get exerciseDescriptionLabel;

  /// No description provided for @exerciseDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Enter text to be read during exercise.\nEx: Keep your back straight and lower yourself slowly.'**
  String get exerciseDescriptionHint;

  /// No description provided for @editExerciseTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Exercise'**
  String get editExerciseTitle;

  /// No description provided for @youtubeLinkLabel.
  ///
  /// In en, this message translates to:
  /// **'YouTube Link (Optional)'**
  String get youtubeLinkLabel;

  /// No description provided for @loadButton.
  ///
  /// In en, this message translates to:
  /// **'Load'**
  String get loadButton;

  /// No description provided for @sttUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Voice recognition unavailable.'**
  String get sttUnavailable;

  /// No description provided for @sttPermissionError.
  ///
  /// In en, this message translates to:
  /// **'Voice recognition unavailable or permission denied.'**
  String get sttPermissionError;

  /// No description provided for @voiceInputTooltip.
  ///
  /// In en, this message translates to:
  /// **'Voice Input'**
  String get voiceInputTooltip;

  /// No description provided for @invalidYoutubeUrl.
  ///
  /// In en, this message translates to:
  /// **'Invalid YouTube link.'**
  String get invalidYoutubeUrl;

  /// No description provided for @diyInputError.
  ///
  /// In en, this message translates to:
  /// **'Please enter a title and select a video.'**
  String get diyInputError;

  /// No description provided for @diyDefaultDescription.
  ///
  /// In en, this message translates to:
  /// **'Custom exercise description'**
  String get diyDefaultDescription;

  /// No description provided for @selectVideoPrompt.
  ///
  /// In en, this message translates to:
  /// **'Touch the screen to select a video'**
  String get selectVideoPrompt;

  /// No description provided for @checkResult.
  ///
  /// In en, this message translates to:
  /// **'Check Result'**
  String get checkResult;

  /// No description provided for @retake.
  ///
  /// In en, this message translates to:
  /// **'Retake'**
  String get retake;

  /// No description provided for @photocomplete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get photocomplete;

  /// No description provided for @levelAligned.
  ///
  /// In en, this message translates to:
  /// **'Level Aligned'**
  String get levelAligned;

  /// No description provided for @levelNotAligned.
  ///
  /// In en, this message translates to:
  /// **'Level Not Aligned'**
  String get levelNotAligned;

  /// No description provided for @heightLabel.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get heightLabel;

  /// No description provided for @editLandmarks.
  ///
  /// In en, this message translates to:
  /// **'Edit Landmarks'**
  String get editLandmarks;

  /// No description provided for @landmarkEditInstructions.
  ///
  /// In en, this message translates to:
  /// **'Drag Dot/Text to adjust.\nUse D-Pad to Pan, Buttons to Zoom.'**
  String get landmarkEditInstructions;

  /// No description provided for @selectAnalysisMode.
  ///
  /// In en, this message translates to:
  /// **'Select Analysis Mode'**
  String get selectAnalysisMode;

  /// No description provided for @analysisModeDesc.
  ///
  /// In en, this message translates to:
  /// **'Choose between Dot Correction or Quick Analysis.'**
  String get analysisModeDesc;

  /// No description provided for @quickAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Quick Analysis'**
  String get quickAnalysis;

  /// No description provided for @redDotCorrection.
  ///
  /// In en, this message translates to:
  /// **'Red Dot Correction'**
  String get redDotCorrection;

  /// No description provided for @noPoseDetected.
  ///
  /// In en, this message translates to:
  /// **'No pose detected.'**
  String get noPoseDetected;

  /// No description provided for @videoCameraAnalysisError.
  ///
  /// In en, this message translates to:
  /// **'Video analysis error'**
  String get videoCameraAnalysisError;

  /// No description provided for @filterEye.
  ///
  /// In en, this message translates to:
  /// **'Eye'**
  String get filterEye;

  /// No description provided for @filterNose.
  ///
  /// In en, this message translates to:
  /// **'Nose'**
  String get filterNose;

  /// No description provided for @filterMouth.
  ///
  /// In en, this message translates to:
  /// **'Mouth'**
  String get filterMouth;

  /// No description provided for @filterEar.
  ///
  /// In en, this message translates to:
  /// **'Ear'**
  String get filterEar;

  /// No description provided for @filterFinger.
  ///
  /// In en, this message translates to:
  /// **'Fingers'**
  String get filterFinger;

  /// No description provided for @filterUpperBody.
  ///
  /// In en, this message translates to:
  /// **'Upper Body'**
  String get filterUpperBody;

  /// No description provided for @filterLowerBody.
  ///
  /// In en, this message translates to:
  /// **'Lower Body'**
  String get filterLowerBody;

  /// No description provided for @filterLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get filterLeft;

  /// No description provided for @filterRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get filterRight;

  /// No description provided for @asymmetry.
  ///
  /// In en, this message translates to:
  /// **'Asymmetry'**
  String get asymmetry;

  /// No description provided for @isHigher.
  ///
  /// In en, this message translates to:
  /// **'is higher'**
  String get isHigher;

  /// No description provided for @savedToGallery.
  ///
  /// In en, this message translates to:
  /// **'Saved to gallery'**
  String get savedToGallery;

  /// No description provided for @descMildCFS.
  ///
  /// In en, this message translates to:
  /// **'The head is slightly forward, starting to strain the neck. Good posture habits and stretching are needed.'**
  String get descMildCFS;

  /// No description provided for @mild.
  ///
  /// In en, this message translates to:
  /// **'Mild'**
  String get mild;

  /// No description provided for @levelNotAlignedGallerySkip.
  ///
  /// In en, this message translates to:
  /// **'The image was not saved to the gallery because it was not level.'**
  String get levelNotAlignedGallerySkip;

  /// No description provided for @psisDescription.
  ///
  /// In en, this message translates to:
  /// **'PSIS'**
  String get psisDescription;

  /// No description provided for @asisDescription.
  ///
  /// In en, this message translates to:
  /// **'ASIS'**
  String get asisDescription;

  /// No description provided for @addPelvisPoint.
  ///
  /// In en, this message translates to:
  /// **'Add Pelvis Point'**
  String get addPelvisPoint;

  /// No description provided for @touchLocationMessage.
  ///
  /// In en, this message translates to:
  /// **'Touch the location of {point}.'**
  String touchLocationMessage(Object point);

  /// No description provided for @pointSetMessage.
  ///
  /// In en, this message translates to:
  /// **'{point} set.'**
  String pointSetMessage(Object point);

  /// No description provided for @touchScreenMessage.
  ///
  /// In en, this message translates to:
  /// **'Touch the {point} location on the screen.'**
  String touchScreenMessage(Object point);

  /// No description provided for @officialYoutube.
  ///
  /// In en, this message translates to:
  /// **'HPE Official YouTube'**
  String get officialYoutube;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'HPE Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @termsConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get termsConditions;

  /// No description provided for @instructionPrecaution7.
  ///
  /// In en, this message translates to:
  /// **'7. Caution: Do NOT press the crop button during landmark adjustment. Positions may shift.'**
  String get instructionPrecaution7;

  /// No description provided for @actionConfirmStart.
  ///
  /// In en, this message translates to:
  /// **'Confirm & Start'**
  String get actionConfirmStart;

  /// No description provided for @actionDoNotShowAgain.
  ///
  /// In en, this message translates to:
  /// **'Do not show again'**
  String get actionDoNotShowAgain;

  /// No description provided for @postureTypeTitle.
  ///
  /// In en, this message translates to:
  /// **'Full Body Posture Type (Side)'**
  String get postureTypeTitle;

  /// No description provided for @typeSwayBack.
  ///
  /// In en, this message translates to:
  /// **'Sway-Back Posture'**
  String get typeSwayBack;

  /// No description provided for @typeFlatBack.
  ///
  /// In en, this message translates to:
  /// **'Flat-Back Posture'**
  String get typeFlatBack;

  /// No description provided for @typeKyphosisLordosis.
  ///
  /// In en, this message translates to:
  /// **'Round Back-Arched Back Posture'**
  String get typeKyphosisLordosis;

  /// No description provided for @typeMilitary.
  ///
  /// In en, this message translates to:
  /// **'Military Type Posture'**
  String get typeMilitary;

  /// No description provided for @typeNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal Side Alignment'**
  String get typeNormal;

  /// No description provided for @descSwayBack.
  ///
  /// In en, this message translates to:
  /// **'Pelvis is shifted forward relative to feet, with flattened lumbar and rounded upper back.'**
  String get descSwayBack;

  /// No description provided for @descFlatBack.
  ///
  /// In en, this message translates to:
  /// **'Loss of natural lumbar curve (flat lower back). Reduced shock absorption capability.'**
  String get descFlatBack;

  /// No description provided for @descKyphosisLordosis.
  ///
  /// In en, this message translates to:
  /// **'Exaggerated curves in both upper back (Round back) and lower back (Arched Back).'**
  String get descKyphosisLordosis;

  /// No description provided for @descMilitary.
  ///
  /// In en, this message translates to:
  /// **'Chest elevated and lumbar spine hyperextended. High muscle tension in lower back.'**
  String get descMilitary;

  /// No description provided for @upperBack.
  ///
  /// In en, this message translates to:
  /// **'Upper Back'**
  String get upperBack;

  /// No description provided for @waist.
  ///
  /// In en, this message translates to:
  /// **'Waist'**
  String get waist;

  /// No description provided for @analysisStandards.
  ///
  /// In en, this message translates to:
  /// **'Analysis Standards'**
  String get analysisStandards;

  /// No description provided for @staticAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Static Posture'**
  String get staticAnalysis;

  /// No description provided for @squatAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Overhead Squat'**
  String get squatAnalysis;

  /// No description provided for @specialAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Special Analysis'**
  String get specialAnalysis;

  /// No description provided for @standardItem.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get standardItem;

  /// No description provided for @standardCriteria.
  ///
  /// In en, this message translates to:
  /// **'Criteria'**
  String get standardCriteria;

  /// No description provided for @standardCondition.
  ///
  /// In en, this message translates to:
  /// **'Condition/Result'**
  String get standardCondition;

  /// No description provided for @swayRatio.
  ///
  /// In en, this message translates to:
  /// **'Sway Ratio'**
  String get swayRatio;

  /// No description provided for @newVersionAvailable.
  ///
  /// In en, this message translates to:
  /// **'A new version is available'**
  String get newVersionAvailable;

  /// No description provided for @updateRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'To ensure better service,\nplease update to the latest version.'**
  String get updateRequiredMessage;

  /// No description provided for @goToStore.
  ///
  /// In en, this message translates to:
  /// **'Go to Google Play Store'**
  String get goToStore;

  /// No description provided for @tkaNormalTitle.
  ///
  /// In en, this message translates to:
  /// **'Round Back(thoracic)'**
  String get tkaNormalTitle;

  /// No description provided for @llaNormalTitle.
  ///
  /// In en, this message translates to:
  /// **'Arched Back(Lumbar)'**
  String get llaNormalTitle;

  /// No description provided for @ptaNormalTitle.
  ///
  /// In en, this message translates to:
  /// **'Pelvic Tilt'**
  String get ptaNormalTitle;

  /// No description provided for @kneeAlignmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Knee Alignment'**
  String get kneeAlignmentTitle;

  /// No description provided for @ohsaHipFlexionDepth.
  ///
  /// In en, this message translates to:
  /// **'Squat Depth'**
  String get ohsaHipFlexionDepth;

  /// No description provided for @ohsaDepthInsufficient.
  ///
  /// In en, this message translates to:
  /// **'Insufficient Depth'**
  String get ohsaDepthInsufficient;

  /// No description provided for @ohsaDorsiflexionLeft.
  ///
  /// In en, this message translates to:
  /// **'L Ankle Dorsiflexion'**
  String get ohsaDorsiflexionLeft;

  /// No description provided for @ohsaDorsiflexionRight.
  ///
  /// In en, this message translates to:
  /// **'R Ankle Dorsiflexion'**
  String get ohsaDorsiflexionRight;

  /// No description provided for @ohsaDorsiflexionNormal.
  ///
  /// In en, this message translates to:
  /// **'Over 15°'**
  String get ohsaDorsiflexionNormal;

  /// No description provided for @ohsaMobilityLacking.
  ///
  /// In en, this message translates to:
  /// **'Limited Mobility'**
  String get ohsaMobilityLacking;

  /// No description provided for @ohsaKneeAlignmentLeft.
  ///
  /// In en, this message translates to:
  /// **'L Knee Alignment(front)'**
  String get ohsaKneeAlignmentLeft;

  /// No description provided for @ohsaKneeAlignmentRight.
  ///
  /// In en, this message translates to:
  /// **'R Knee Alignment(front)'**
  String get ohsaKneeAlignmentRight;

  /// No description provided for @ohsaTorsoTibiaDiff.
  ///
  /// In en, this message translates to:
  /// **'Torso-Tibia Parallel Diff'**
  String get ohsaTorsoTibiaDiff;

  /// No description provided for @ohsaTorsoExcessiveLean.
  ///
  /// In en, this message translates to:
  /// **'Excessive Fwd Lean'**
  String get ohsaTorsoExcessiveLean;

  /// No description provided for @ohsaWeightShift.
  ///
  /// In en, this message translates to:
  /// **'Asymmetric Weight Shift'**
  String get ohsaWeightShift;

  /// No description provided for @ohsaWeightShiftLeft.
  ///
  /// In en, this message translates to:
  /// **'Left Shift'**
  String get ohsaWeightShiftLeft;

  /// No description provided for @ohsaWeightShiftRight.
  ///
  /// In en, this message translates to:
  /// **'Right Shift'**
  String get ohsaWeightShiftRight;

  /// No description provided for @ohsaShoulderFlexion.
  ///
  /// In en, this message translates to:
  /// **'Shoulder bending Angle'**
  String get ohsaShoulderFlexion;

  /// No description provided for @ohsaArmsFallForward.
  ///
  /// In en, this message translates to:
  /// **'Arms Fall Fwd'**
  String get ohsaArmsFallForward;

  /// No description provided for @under10Degrees.
  ///
  /// In en, this message translates to:
  /// **'Under 5°'**
  String get under10Degrees;

  /// No description provided for @ohsaDetailedMetrics.
  ///
  /// In en, this message translates to:
  /// **'Detailed Metrics (OHSA)'**
  String get ohsaDetailedMetrics;

  /// No description provided for @statusNotMeasurable.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get statusNotMeasurable;

  /// No description provided for @desktopServerConnected.
  ///
  /// In en, this message translates to:
  /// **'Server Connected'**
  String get desktopServerConnected;

  /// No description provided for @desktopServerDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Server Not Connected'**
  String get desktopServerDisconnected;

  /// No description provided for @desktopServerOn.
  ///
  /// In en, this message translates to:
  /// **'Server On'**
  String get desktopServerOn;

  /// No description provided for @desktopServerOff.
  ///
  /// In en, this message translates to:
  /// **'Server Off'**
  String get desktopServerOff;

  /// No description provided for @desktopServerGuide.
  ///
  /// In en, this message translates to:
  /// **'Run: cd server && uvicorn main:app --host 127.0.0.1 --port 8001'**
  String get desktopServerGuide;

  /// No description provided for @desktopLoadFileHint.
  ///
  /// In en, this message translates to:
  /// **'Click the button on the right panel to load a file'**
  String get desktopLoadFileHint;

  /// No description provided for @desktopAnalyzing.
  ///
  /// In en, this message translates to:
  /// **'Analyzing...'**
  String get desktopAnalyzing;

  /// No description provided for @desktopAngleMeasurements.
  ///
  /// In en, this message translates to:
  /// **'Angle Measurements'**
  String get desktopAngleMeasurements;

  /// No description provided for @desktopViewType.
  ///
  /// In en, this message translates to:
  /// **'View Type'**
  String get desktopViewType;

  /// No description provided for @desktopFront.
  ///
  /// In en, this message translates to:
  /// **'Front'**
  String get desktopFront;

  /// No description provided for @desktopAngle.
  ///
  /// In en, this message translates to:
  /// **'Angle'**
  String get desktopAngle;

  /// No description provided for @desktopValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get desktopValue;

  /// No description provided for @desktopHowToUse.
  ///
  /// In en, this message translates to:
  /// **'How to use'**
  String get desktopHowToUse;

  /// No description provided for @desktopHowToUseStep1.
  ///
  /// In en, this message translates to:
  /// **'1. Select an image file (right panel)'**
  String get desktopHowToUseStep1;

  /// No description provided for @desktopHowToUseStep2.
  ///
  /// In en, this message translates to:
  /// **'2. Click \'Start Analysis\' to detect pose'**
  String get desktopHowToUseStep2;

  /// No description provided for @desktopHowToUseStep3.
  ///
  /// In en, this message translates to:
  /// **'3. Drag landmarks to correct positions'**
  String get desktopHowToUseStep3;

  /// No description provided for @desktopHowToUseStep4.
  ///
  /// In en, this message translates to:
  /// **'4. Angles are recalculated in real-time'**
  String get desktopHowToUseStep4;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @keyframeGenerationFailed.
  ///
  /// In en, this message translates to:
  /// **'Keyframe Generation Warning'**
  String get keyframeGenerationFailed;

  /// No description provided for @keyframeGenerationFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Some keyframe images could not be generated properly.'**
  String get keyframeGenerationFailedMessage;

  /// No description provided for @licenseLoginButton.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get licenseLoginButton;

  /// No description provided for @licenseSignupButton.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get licenseSignupButton;

  /// No description provided for @licenseName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get licenseName;

  /// No description provided for @licenseEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get licenseEmail;

  /// No description provided for @licensePassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get licensePassword;

  /// No description provided for @licenseConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get licenseConfirmPassword;

  /// No description provided for @licenseNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name.'**
  String get licenseNameRequired;

  /// No description provided for @licenseEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email.'**
  String get licenseEmailRequired;

  /// No description provided for @licenseEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email.'**
  String get licenseEmailInvalid;

  /// No description provided for @licensePasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password.'**
  String get licensePasswordRequired;

  /// No description provided for @licensePasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters.'**
  String get licensePasswordTooShort;

  /// No description provided for @licensePasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get licensePasswordMismatch;

  /// No description provided for @licenseNoAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get licenseNoAccount;

  /// No description provided for @licenseHasAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get licenseHasAccount;

  /// No description provided for @licenseForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get licenseForgotPassword;

  /// No description provided for @licenseResetDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and we\'ll send you a password reset link.'**
  String get licenseResetDescription;

  /// No description provided for @licenseResetButton.
  ///
  /// In en, this message translates to:
  /// **'Send Reset Link'**
  String get licenseResetButton;

  /// No description provided for @licenseResetSent.
  ///
  /// In en, this message translates to:
  /// **'Password reset email has been sent.'**
  String get licenseResetSent;

  /// No description provided for @licenseInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid email or password.'**
  String get licenseInvalidCredentials;

  /// No description provided for @licenseEmailExists.
  ///
  /// In en, this message translates to:
  /// **'This email is already registered.'**
  String get licenseEmailExists;

  /// No description provided for @licenseNetworkError.
  ///
  /// In en, this message translates to:
  /// **'Please check your network connection.'**
  String get licenseNetworkError;

  /// No description provided for @licenseAccountDisabled.
  ///
  /// In en, this message translates to:
  /// **'Account is disabled. Please contact support.'**
  String get licenseAccountDisabled;

  /// No description provided for @licenseServerError.
  ///
  /// In en, this message translates to:
  /// **'Server error. Please try again later.'**
  String get licenseServerError;

  /// No description provided for @licenseUnknownError.
  ///
  /// In en, this message translates to:
  /// **'An unknown error occurred.'**
  String get licenseUnknownError;

  /// No description provided for @licenseTrialActive.
  ///
  /// In en, this message translates to:
  /// **'Free Trial'**
  String get licenseTrialActive;

  /// No description provided for @licenseActive.
  ///
  /// In en, this message translates to:
  /// **'License Active'**
  String get licenseActive;

  /// No description provided for @licenseDaysLeft.
  ///
  /// In en, this message translates to:
  /// **' days left'**
  String get licenseDaysLeft;

  /// No description provided for @licensePlan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get licensePlan;

  /// No description provided for @licenseManage.
  ///
  /// In en, this message translates to:
  /// **'Manage Subscription'**
  String get licenseManage;

  /// No description provided for @licenseLogout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get licenseLogout;

  /// No description provided for @licenseLogoutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout? You will need to login again to use the app.'**
  String get licenseLogoutConfirm;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'ar',
        'de',
        'en',
        'es',
        'fr',
        'hi',
        'it',
        'ja',
        'ko',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
