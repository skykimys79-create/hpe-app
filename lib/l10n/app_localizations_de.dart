// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'HPE';

  @override
  String get language => 'Sprache';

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
  String get german => 'Deutsch';

  @override
  String get spanish => 'el español';

  @override
  String get headNeck => 'Kopf & Nacken';

  @override
  String get pelvisLeg => 'Becken & Beine';

  @override
  String get scoliosis => 'Wirbelsäulensymmetrie';

  @override
  String get movement => 'Bewegung';

  @override
  String get advice => 'Ratschläge';

  @override
  String get webTitle => 'KI-gestützte Haltungs- & Körperanalyse';

  @override
  String get webSubtitle =>
      'Analysieren Sie Vorkopfhaltung, Wirbelsäulensymmetrie und Gangmuster präzise mit ML Kit und erhalten Sie personalisierte Übungsempfehlungen.';

  @override
  String get downloadOnAndroid => 'Jetzt bei Google Play';

  @override
  String get downloadOnIOS => 'Laden im App Store';

  @override
  String get featureGait => 'Ganganalyse';

  @override
  String get featureGolf => 'Golfschwung-Analyse';

  @override
  String get footerCopyright => '© 2025 AxisCompany. Alle Rechte vorbehalten.';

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
  String get unknown => 'Unbekannt';

  @override
  String errorUnsupportedAnalysisType(String type) {
    return 'Ergebnisbildschirm für Typ \'$type\' kann nicht geöffnet werden.';
  }

  @override
  String get saveToDevice => 'Auf Gerät speichern';

  @override
  String pdfSaved(String path) {
    return 'PDF gespeichert:\n$path';
  }

  @override
  String pdfSaveFailed(String error) {
    return 'PDF-Speichern fehlgeschlagen: $error';
  }

  @override
  String get labelName => 'Name';

  @override
  String get labelGender => 'Geschlecht';

  @override
  String get labelAnalysisType => 'Analyse';

  @override
  String get labelDate => 'Datum';

  @override
  String get golfAnalysisTitle => 'Golf-Analyse';

  @override
  String get postureAnalysisTitle => 'Haltungsanalyse';

  @override
  String get genderMale => 'Männlich';

  @override
  String get genderFemale => 'Weiblich';

  @override
  String get postureAnalysis => 'Haltungsanalyse';

  @override
  String get headAndNeck => 'Kopf & Nacken';

  @override
  String get pelvisAndLegs => 'Becken & Beine Analyse';

  @override
  String get scoliosisAnalysis => 'Wirbelsäulensymmetrie-Analyse';

  @override
  String get overheadSquat => 'Überkopfkniebeuge';

  @override
  String get slrTest => 'Test mit gestrecktem Bein (SLR)';

  @override
  String get slsAnalysis => 'Einbeinstand-Analyse (SLS)';

  @override
  String get movementAnalysis => 'Bewegungsanalyse';

  @override
  String get gaitAnalysis => 'Ganganalyse';

  @override
  String get analysisHipleg => 'Hüft- & Beinanalyse';

  @override
  String get analysisPosture => 'Haltungsanalyse';

  @override
  String get analysisHeadNeck => 'Kopf- & Nackenanalyse';

  @override
  String get analysisSpine => 'Wirbelsäulen- & Beckenanalyse';

  @override
  String get analysisScoliosis => 'Wirbelsäulensymmetrie-Analyse';

  @override
  String get analysisOverheadSquat => 'Überkopfkniebeuge-Analyse';

  @override
  String get analysisMovement => 'Bewegungsanalyse';

  @override
  String get analysisGait => 'Ganganalyse';

  @override
  String get analysisGolf => 'Golf-Analyse';

  @override
  String get exercise => 'Übung';

  @override
  String get exerciseAdvice => 'Individuelle Routine';

  @override
  String get home => 'Start';

  @override
  String get restcount => 'Pausenzähler';

  @override
  String get exercisecount => 'Übungszähler';

  @override
  String get title => 'Titel';

  @override
  String get report => 'Ergebnisbericht';

  @override
  String get counseling => 'Beratung';

  @override
  String get settings => 'Einstellungen';

  @override
  String get update => 'Update';

  @override
  String get reportScreenTitle => 'Ergebnisbericht';

  @override
  String get counselingScreenTitle => 'Anfrage senden';

  @override
  String get settingsScreenTitle => 'Einstellungen';

  @override
  String get updateScreenTitle => 'Update';

  @override
  String get deviceSettings => 'Geräteeinstellungen';

  @override
  String get measurementManual => 'Messhandbuch';

  @override
  String get appInformation => 'Vorsichtsmaßnahmen & App-Info';

  @override
  String get deleteReport => 'Bericht löschen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get deleteSelectedItems => 'Ausgewählte löschen';

  @override
  String get deleteConfirmation => 'Löschen bestätigen';

  @override
  String deleteConfirmationMessage(int count) {
    return 'Sind Sie sicher, dass Sie $count Bericht(e) löschen möchten?';
  }

  @override
  String get delete => 'Löschen';

  @override
  String reportsDeleted(int count) {
    return '$count Bericht(e) wurden gelöscht.';
  }

  @override
  String get noSavedReports => 'Keine gespeicherten Berichte.';

  @override
  String errorOccurred(String error) {
    return 'Ein Fehler ist aufgetreten: $error';
  }

  @override
  String pdfOpenError(String message) {
    return 'Ergebnis-Viewer konnte nicht geöffnet werden: $message';
  }

  @override
  String get pdfNotFoundError =>
      'Ergebnisdatei nicht gefunden. Sie wurde möglicherweise gelöscht.';

  @override
  String get enterInquiryTitle => 'Geben Sie den Titel Ihrer Anfrage ein.';

  @override
  String get content => 'Inhalt';

  @override
  String get enterInquiryContent => 'Geben Sie die Details Ihrer Anfrage ein.';

  @override
  String get send => 'Senden';

  @override
  String get fillAllFields => 'Bitte füllen Sie Titel und Inhalt aus.';

  @override
  String get emailAppError =>
      'E-Mail-App konnte nicht geöffnet werden. Bitte prüfen Sie, ob eine E-Mail-App installiert ist.';

  @override
  String get latestVersion => 'Sie haben die neueste Version';

  @override
  String currentVersion(String version) {
    return 'Aktuelle Version: $version';
  }

  @override
  String get whatsNew => 'Was ist neu';

  @override
  String get releaseDate => 'v1.0.0 (23.01.2026)';

  @override
  String get releaseNotes =>
      '- Der offizielle Dienst wurde gestartet.\n- Das nächste Update wird Haltungskorrekturübungen für Ellbogen, Hände und Füße hinzufügen.';

  @override
  String get selectVideo => 'Video auswählen';

  @override
  String get takeVideoWithCamera => 'Video aufnehmen';

  @override
  String get selectVideoFromGallery => 'Video aus Galerie wählen';

  @override
  String get videoAnalysisFailed =>
      'Haltung im Video konnte nicht analysiert werden.';

  @override
  String videoAnalysisError(String error) {
    return 'Videoanalyse-Fehler: $error';
  }

  @override
  String get pleaseAnalyzeAtLeastOneVideo =>
      'Bitte analysieren Sie mindestens ein Video.';

  @override
  String get reportInfoInputTitle => 'Berichtsinformationen';

  @override
  String get nameLabel => 'Name';

  @override
  String get pleaseEnterName => 'Bitte geben Sie einen Namen ein.';

  @override
  String get sexLabel => 'Geschlecht';

  @override
  String get male => 'Männlich';

  @override
  String get female => 'Weiblich';

  @override
  String get createPdf => 'Ergebnis erstellen';

  @override
  String pdfCreationError(String error) {
    return 'Ergebniserstellung fehlgeschlagen: $error';
  }

  @override
  String get touchToSelectVideo => 'Bildschirm berühren, um Video zu wählen';

  @override
  String get touchToSelectGaitVideo =>
      'Bildschirm berühren, um Gangvideo zu wählen';

  @override
  String get editAndAnalyzeImage => 'Bild bearbeiten & analysieren';

  @override
  String get complete => 'Fertig';

  @override
  String get cropImage => 'Zuschneiden';

  @override
  String get faceNotFound => 'Kein Gesicht gefunden.';

  @override
  String get poseNotFound => 'Haltung konnte nicht erkannt werden.';

  @override
  String get analysisDiagnosisResult => 'Analyse-Ergebnis';

  @override
  String get allAnglesNormal => 'Alle Körperwinkel sind im normalen Bereich.';

  @override
  String get confirm => 'Bestätigen';

  @override
  String get crop => 'Schneiden';

  @override
  String get removeBackground => 'HG entfernen';

  @override
  String get blurFace => 'Gesicht verpixeln';

  @override
  String get startAnalysis => 'Analysieren';

  @override
  String pdfViewerError(String message) {
    return 'Ergebnis-Viewer konnte nicht geöffnet werden: $message';
  }

  @override
  String cameraErrorPhoto(String error) {
    return 'Fotoaufnahme fehlgeschlagen: $error';
  }

  @override
  String cameraErrorVideoStart(String error) {
    return 'Videostart fehlgeschlagen: $error';
  }

  @override
  String cameraErrorVideoStop(String error) {
    return 'Videospeichern fehlgeschlagen: $error';
  }

  @override
  String get levelCorrect => 'Ebene ist korrekt';

  @override
  String get recording => 'REC';

  @override
  String get pleaseCompleteAllAnalyses =>
      'Bitte schließen Sie alle Haltungsanalysen ab.';

  @override
  String get selectImage => 'Bild auswählen';

  @override
  String get takePhotoWithCamera => 'Foto aufnehmen';

  @override
  String get selectFromGallery => 'Aus Galerie wählen';

  @override
  String get touchToStart => 'Bildschirm berühren';

  @override
  String get recommendedExercises => 'Übungen';

  @override
  String get completeAnalysisForRecommendations =>
      'Bitte schließen Sie erst eine Haltungsanalyse ab.\nMaßgeschneiderte Übungen werden basierend auf den Ergebnissen empfohlen.';

  @override
  String get cfsLabel => 'Vorkopfhaltung';

  @override
  String get cesLabel => 'Flachnacken (Steilstellung)';

  @override
  String get crsLabel => 'Halsdrehung';

  @override
  String get tfsLabel => 'Rundrücken (Buckel)';

  @override
  String get tesLabel => 'Flachrücken (Oben)';

  @override
  String get lfsLabel => 'Flachrücken (Unten)';

  @override
  String get lesLabel => 'Hohlkreuz (Lendenwirbelsäule)';

  @override
  String get lumbarDisc => 'Lendenempfindlichkeit';

  @override
  String get patLabel => 'Beckenkippung vorwärts';

  @override
  String get pptLabel => 'Beckenkippung rückwärts';

  @override
  String get kvalLabel => 'X-Beine';

  @override
  String get kvarLabel => 'O-Beine';

  @override
  String get kneepain => 'Knieschmerzen';

  @override
  String get psLabel => 'Plattfuß (Pronation)';

  @override
  String get ssLabel => 'Hohlfuß (Supination)';

  @override
  String get idsLabel => 'Steifer Knöchel';

  @override
  String get habdsLabel => 'Hüftabduktion';

  @override
  String get haddsLabel => 'Hüftadduktion';

  @override
  String get sisLabel => 'Einklemmung';

  @override
  String get mypage => 'Meine Seite';

  @override
  String get mypageExerciseTitle => 'Meine Übungen';

  @override
  String get addExercisePrompt => 'Bitte fügen Sie Übungen hinzu.';

  @override
  String get searchExerciseHint => 'Übungen suchen...';

  @override
  String get exerciseAlreadyAdded => 'Übung bereits hinzugefügt.';

  @override
  String get appSettingsTitle => 'App-Einstellungen';

  @override
  String get autoNavigateSettingTitle =>
      'Automatisch zur nächsten Übung wechseln';

  @override
  String get autoNavigateEnabledSubtitle =>
      'Wechselt nach Abschluss automatisch zur nächsten Übung.';

  @override
  String get autoNavigateDisabledSubtitle =>
      'Drücken Sie \'Nächster Schritt\', um manuell fortzufahren.';

  @override
  String get nextStageButton => 'Nächster Schritt';

  @override
  String get allExercisesCompleted => 'Übungen abgeschlossen!';

  @override
  String get stopExercise => 'Stopp';

  @override
  String get consultation => 'Beratung';

  @override
  String get analyzingMessage => 'Analysiere... Dies kann ca. 1 Minute dauern';

  @override
  String get instructionTitle => 'HPE App Benutzerhandbuch';

  @override
  String get instructionIntro =>
      'Danke, dass Sie die Human Position Evaluation App nutzen.\n\nUnsere App ist eine intelligente Lösung zur Haltungsanalyse, die neueste KI-Technologie nutzt, um Ihre Haltung präzise zu analysieren und Ihnen zu helfen, ein gesundes Körpergleichgewicht wiederzuerlangen. Durch eine einfache Analyse mit nur einem Smartphone-Foto, ganz ohne komplexe Geräte, verstehen Sie intuitiv Ungleichgewichte Ihres Körpers und erhalten persönliche Übungstipps.';

  @override
  String get instructionFeaturesTitle => 'Einführung in die Hauptfunktionen';

  @override
  String get instructionFeaturesIntro =>
      'Unsere App bietet detaillierte Analysefunktionen, die auf die unterschiedlichen Bedürfnisse der Nutzer zugeschnitten sind.';

  @override
  String get instructionFeaturePosture =>
      '* Haltungsanalyse: Analysiert umfassend das Gleichgewicht des gesamten Körpers von Kopf bis Fuß, einschließlich Vorder-, Seiten- und Rückansicht.';

  @override
  String get instructionFeatureHeadNeck =>
      '* Kopf- & Nackenanalyse: Konzentriert sich auf häufige Ausrichtungsprobleme wie Vorkopfhaltung und Flachnacken.';

  @override
  String get instructionFeaturePelvisLegs =>
      '* Becken- & Bein-Analyse: Analysiert Ungleichgewichte im Unterkörper, einschließlich Beckenkippung und Beinausrichtung (O-Beine/X-Beine).';

  @override
  String get instructionFeatureScoliosis =>
      '* Wirbelsäulensymmetrie-Analyse: Bietet einen einfachen Screening-Test zur Überprüfung des Links-Rechts-Gleichgewichts der Wirbelsäule durch einfache Bewegungen.';

  @override
  String get instructionFeatureReport =>
      '* Ergebnisbericht: Alle Analyseergebnisse werden als Dateien mit detaillierten Erklärungen und Messwerten bereitgestellt, damit Sie Änderungen jederzeit überprüfen und verfolgen können.';

  @override
  String get instructionFeatureAdvice =>
      '* Übungstipp: Empfiehlt maßgeschneiderte Übungsanleitungen, die für den Nutzer basierend auf den Analyseergebnissen wichtig sind.';

  @override
  String get instructionHowToUseTitle =>
      'So nutzen Sie die App (Schritt-für-Schritt)';

  @override
  String get instructionStep1Title => '1. Analysemneü wählen';

  @override
  String get instructionStep1Desc =>
      'Wählen Sie auf dem Startbildschirm den Bereich aus, den Sie analysieren möchten (z. B. \'Haltungsanalyse\').';

  @override
  String get instructionStep2Title => '2. Vorbereitung & Fotoauswahl';

  @override
  String get instructionStep2Desc =>
      'Tippen Sie auf das Kamerasymbol in der Mitte und wählen Sie `Foto aufnehmen` oder `Aus Galerie wählen`. Für eine genaue Analyse beachten Sie bitte den Aufnahmeratgeber auf der Seite \'Vorsichtsmaßnahmen\' unten.';

  @override
  String get instructionStep3Title => '3. Bild bearbeiten (Optional)';

  @override
  String get instructionStep3Desc =>
      'Sobald das Foto erscheint, können Sie die Werkzeugleiste rechts nutzen. Verwenden Sie `Zuschneiden`, um sicherzustellen, dass der ganze Körper im Bild ist, und nutzen Sie `HG entfernen` oder `Gesicht verpixeln` bei Bedarf.';

  @override
  String get instructionStep4Title => '4. Analyse starten & Ergebnisse prüfen';

  @override
  String get instructionStep4Desc =>
      'Drücken Sie den `Analysieren`-Button (Zauberstab-Symbol), und die KI analysiert Ihre Haltung in Kürze. Nach Abschluss werden die Diagnoseergebnisse in einem Pop-up angezeigt.';

  @override
  String get instructionStep5Title => '5. Ergebnisbericht erstellen';

  @override
  String get instructionStep5Desc =>
      'Nach Abschluss aller Aufnahmen für das Menü (z. B. Vorne, Hinten, Seite) wird der Button `Ergebnis-Logo` unten aktiviert. Drücken Sie ihn, um einen detaillierten Bericht mit allen Messwerten und Ergebnissen anzuzeigen und zu speichern.';

  @override
  String get instructionPrecautionsTitle =>
      'Vorsichtsmaßnahmen für genaue Analyse';

  @override
  String get instructionPrecautionsIntro =>
      'Die Genauigkeit der KI-Analyse hängt stark von der Fotoqualität ab. Bitte befolgen Sie diese Anleitung für beste Ergebnisse.';

  @override
  String get instructionPrecautionsClothing =>
      '1. Kleidung: Tragen Sie eng anliegende Kleidung, die Ihre Körperlinien deutlich zeigt. Lockere Kleidung kann Gelenkpositionen verdecken und die Genauigkeit verringern.';

  @override
  String get instructionPrecautionsBackground =>
      '2. Hintergrund: Am besten fotografieren Sie vor einer schlichten, hellen Wand ohne Gegenstände oder Muster.';

  @override
  String get instructionPrecautionsLighting =>
      '3. Beleuchtung: Fotografieren Sie in einer hellen, gleichmäßig beleuchteten Umgebung, um Schatten auf dem Körper zu vermeiden.';

  @override
  String get instructionPrecautionsPose =>
      '4. Haltung: Versuchen Sie nicht bewusst, eine \'korrekte\' Haltung einzunehmen; stehen Sie in Ihrem bequemsten und natürlichsten Zustand.';

  @override
  String get instructionPrecautionsAngle =>
      '5. Winkel: Richten Sie die Kamera auf die mittlere Höhe Ihres Körpers aus. Stellen Sie sicher, dass Ihr Körper bei Front-/Rückaufnahmen nicht verdreht ist, und halten Sie bei Seitenaufnahmen einen genauen 90°-Winkel.';

  @override
  String get instructionPrecautionsFullBody =>
      '6. Ganzkörperaufnahme: Ihr gesamter Körper, von Kopf bis Fuß, muss im Bildrahmen enthalten sein.';

  @override
  String get instructionDisclaimerTitle =>
      'Wichtige Hinweise und Haftungsausschluss';

  @override
  String get instructionDisclaimerMedicalTitle =>
      '1. Medizinische Einschränkungen';

  @override
  String get instructionDisclaimerMedical1 =>
      '* Diese App ist ein **hilfreiches Wellness-Tool** für das Gesundheitsmanagement und kein medizinisches Gerät.';

  @override
  String get instructionDisclaimerMedical2 =>
      '* Die Analyseergebnisse und Informationen dienen nur als Referenz und können eine professionelle medizinische Diagnose nicht ersetzen.';

  @override
  String get instructionDisclaimerMedical3 =>
      '• Für eine detailliertere Bewertung empfehlen wir, einen Fachmann zu konsultieren.';

  @override
  String get instructionDisclaimerTechnicalTitle =>
      '2. Technische Einschränkungen';

  @override
  String get instructionDisclaimerTechnical1 =>
      '* Analyseergebnisse basieren auf KI-Posenschätzung, und die Genauigkeit kann durch Aufnahmebedingungen (Licht, Hintergrund, Kleidung), Kamerawinkel usw. beeinflusst werden.';

  @override
  String get instructionDisclaimerTechnical2 =>
      '* Es kann eine leichte Fehlertoleranz bei den berechneten Winkeln geben.';

  @override
  String get instructionDisclaimerExerciseTitle =>
      '3. Vorsichtsmaßnahmen beim Training';

  @override
  String get instructionDisclaimerExercise1 =>
      '* Empfohlene Übungen sind allgemeine Richtlinien und ihre Wirksamkeit kann je nach körperlicher Verfassung variieren.';

  @override
  String get instructionDisclaimerExercise2 =>
      '* Wenn Sie Schmerzen oder Unbehagen verspüren, brechen Sie sofort ab und suchen Sie professionellen Rat.';

  @override
  String get instructionDisclaimerSupportTitle => '4. Anfragen und Support';

  @override
  String get instructionDisclaimerSupportDesc =>
      'Wenn Sie Fragen zur Nutzung der App haben oder professionellen Rat benötigen, nutzen Sie bitte die Funktion **`Beratung`** im unteren Menü.';

  @override
  String get instructionOutro =>
      'Wir hoffen, Sie finden mit der HPE App zu einer gesunden Haltung.';

  @override
  String get measurementManualContent =>
      '## 1. Statische Haltungsanalyse (Körperausrichtung)\n\n<Horizontale Balance>\n- Lippenbalance (NMA) : Prüft Gesichtssymmetrie und Neigung\n- Augenhöhe : Horizontale Balance zwischen den Augen (Kopfneigung)\n- Ohrenhöhe : Ebene zwischen den Ohren (Halsausrichtung)\n- Schulterhöhe : Prüft auf ungleiche Schulterhöhen\n- Hüfthöhe : Beckenbalance (Beinlängendifferenz/Beckenkippung)\n- Kniehöhe : Horizontale Ausrichtung der Kniemittelpunkte\n- Knöchelhöhe : Horizontale Ausrichtung der Knöchel\n\n<Vertikale Ausrichtung>\n- Fersenwinkel (AHA) : Vertikale Ausrichtung der Ferse (Pronation/Supination)\n- Kopfneigung (HNA) : Kopfausrichtung relativ zur Mittellinie\n\n<Gelenkwinkel & Ausrichtung>\n- Tragewinkel (WESA) : Natürlicher Winkel des Arms am Ellbogen\n- Schulter-Hüft-Ausrichtung (ESHA) : Haltungslinie des Oberkörpers\n- Rumpfneigung (SHKA) : Oberkörperneigung in der Seitenansicht\n- Beinausrichtung (KVA) : Knieausrichtungsprüfung (O-Beine/X-Beine)\n- Q-Winkel : Becken-Knie-Schienbein-Winkel (Indikator für Kniestabilität)\n- Knöchelwinkel (KAFA) : Fußausrichtung relativ zum Knie\n\n<Seitenprofil (Wirbelsäulenkurven)>\n- Vorkopfhaltung (CVA) : \'Handynacken\'-Check (Kopfposition zu Schultern)\n- Halskurve (C-Kurve) : Natürliche Kurve des Halses (Check auf Steilstellung)\n- Oberer Rücken (Brustwirbelsäule) : Rundung des oberen Rückens (Buckel-Check)\n- Unterer Rücken (Lendenwirbelsäule) : Kurve des unteren Rückens (Hohlkreuz/Flachrücken)\n- Beckenneigung (PTA) : Vorwärts- (Anterior) oder Rückwärtsneigung (Posterior)\n\n<Wirbelsäulensymmetrie-Screening>\n- Wirbelsäulensymmetrie : Geschätzt durch Vergleich der linken/rechten Körperwinkel\n\n---\n\n## 2. Ganganalyse (Gehmuster)\n\n<Wichtige Gehphasen>\n- Fersenkontakt : Wie die Ferse landet (Stoßdämpfung)\n- Mittlere Standphase : Stabilität beim Balancieren auf einem Bein\n- Abstoß : Nutzung der Zehen zum Vorwärtsschieben\n- Schwungphase : Bewegung des Beins durch die Luft\n\n<Leistungsindikatoren>\n- Fußrichtung (FPA) : Einwärtsgang oder Auswärtsgang\n- Schrittlänge : Distanz eines einzelnen Schritts\n- Doppelschrittlänge (Stride) : Distanz eines vollen Zyklus (Rechts + Links)\n- Gehgeschwindigkeit : Gehtempo (m/s)\n\n---\n\n## 3. Golfschwunganalyse\n\n<Schwungphasen>\n- Ansprechen (Address) : Startposition\n- Top : Höchster Punkt des Rückschwungs\n- Impact : Moment des Ballkontakts\n- Finish : Ausschwung und Balance\n\n<Leistungsindikatoren>\n- X-Faktor : Trennung zwischen Schultern und Hüften (Rumpfkraft)\n- Verschiebung (Sway) : Seitliche Hüftbewegung im Rückschwung\n- Gleiten (Slide) : Seitliches Hüftgleiten im Abschwung\n- Inverser Winkel : Gefährliche Rückwärtsbeugung der Wirbelsäule am Top\n- Haltungserhalt : Beibehaltung des Wirbelsäulenwinkels im Schwung\n\n---\n\n## 4. Beinhebetest (SLR - Flexibilität)\n\n<Testübersicht>\n- Auf dem Rücken liegend das Bein heben, um Flexibilität der Oberschenkelrückseite und Rückengesundheit zu prüfen\n\n<Bewegungsumfang-Leitfaden>\n- 0° ~ 30° : Eingeschränkte Mobilität (Mögliche Hüftsteifheit)\n- 30° ~ 70° : Neurale Spannung (Mögliche Nervenempfindlichkeit)\n- 70°+ : Gute Flexibilität (Straffe Muskeln dennoch möglich)';

  @override
  String get autoStartExerciseTitle => 'Übung Auto-Start';

  @override
  String get autoStartExerciseSubtitle =>
      'Pausiert für die eingestellte Dauer beim Start und Wechsel.';

  @override
  String get workoutTimeOptionsTitle => 'Zeitoptionen einstellen';

  @override
  String get workoutTimeOptionsSubtitle =>
      'Wählen Sie Zeitoptionen für die Anzeige.';

  @override
  String get workoutRepsOptionsTitle => 'Sätze/Reps Optionen';

  @override
  String get workoutRepsOptionsSubtitle =>
      'Wählen Sie Sätze/Reps Optionen für die Anzeige.';

  @override
  String get restDurationTitle => 'Pausendauer (Max 20s)';

  @override
  String restDurationSubtitle(int duration) {
    return 'Pause vor Start/Nächstem: ${duration}s';
  }

  @override
  String get repIntervalTitle => 'Wiederholungsintervall (1-3s)';

  @override
  String repIntervalSubtitle(int interval) {
    return 'Intervall zwischen Ansagen: ${interval}s';
  }

  @override
  String get autoStartWorkoutTitle => 'Auto-Start Standard-Training';

  @override
  String get autoStartWorkoutHint => 'Option wählen';

  @override
  String get appSettingsAutoFullScreenTitle => 'Auto-Vollbild bei Start';

  @override
  String get appSettingsAutoFullScreenSubtitle =>
      'Zeigt GIF im Vollbild nach \'Übungsstart\'-Ansage.';

  @override
  String get golfAnalysisSettings => 'Golf-Analyse Einstellungen';

  @override
  String get proModeTitle => 'Profi-Standards';

  @override
  String get proModeDesc =>
      'Strenge Analyse basierend auf PGA Tour Durchschnitt.';

  @override
  String get amateurModeDesc => 'Realistische Analyse für Amateure.';

  @override
  String get unitSets => 'Sätze';

  @override
  String get unitReps => 'Reps';

  @override
  String get unitSeconds => 'Sek';

  @override
  String get resumeExercise => 'Fortsetzen';

  @override
  String get quitExercise => 'Beenden';

  @override
  String get exerciseStart => 'Übungsstart';

  @override
  String get rest => 'Pause';

  @override
  String get restStart => 'Pausenstart';

  @override
  String get nextStage => 'Nächste Übung';

  @override
  String autoStartMessage(int duration) {
    return 'Übung startet in ${duration}s';
  }

  @override
  String get staticInspection => 'Statische Prüfung';

  @override
  String get movementInspection => 'Bewegungsprüfung';

  @override
  String get diseaseExercise => 'Maßgeschneiderte Routine';

  @override
  String get sportsExercise => 'Sportübung';

  @override
  String get neck => 'Hals';

  @override
  String get shoulder => 'Schulter';

  @override
  String get back => 'Rücken';

  @override
  String get lumbar => 'Lenden';

  @override
  String get pelvis => 'Becken';

  @override
  String get knee => 'Knie';

  @override
  String get ankleFoot => 'Knöchel/Fuß';

  @override
  String get elbow => 'Ellbogen';

  @override
  String get wristHand => 'Handgelenk/Hand';

  @override
  String get golfExercise => 'Golfübung';

  @override
  String get contentPreparing => 'Inhalt wird vorbereitet.';

  @override
  String get antalgicGaitTitle => 'Schonhinken';

  @override
  String antalgicGaitDesc(String normalSpeed) {
    return '• Verringerte Gehgeschwindigkeit: Tendenz, wegen Schmerzen langsamer zu gehen. (Normal ca. $normalSpeed m/s)';
  }

  @override
  String get spasticGaitTitle => 'Steifer Gang';

  @override
  String get spasticGaitDesc =>
      '• Erhöhte Schrittzeit & geringere Geschwindigkeit: Ähnlich wie Beine nachziehen oder ineffiziente Bewegung.';

  @override
  String get ataxicGaitTitle => 'Unsicherer Gang';

  @override
  String ataxicGaitDesc(String normalWidth) {
    return '• Erhöhte Schrittbreite: Tendenz, die Beine zur Balance breit aufzustellen. (Normal ca. $normalWidth cm)';
  }

  @override
  String get parkinsonianGaitTitle => 'Kleinschrittiger Gang';

  @override
  String get parkinsonianGaitDesc =>
      '• Verringerte Schrittlänge & erhöhte Frequenz: Ähnlich wie schlurfende, kurze, schnelle Schritte.';

  @override
  String get steppageGaitTitle => 'Steppergang (Hahnentritt)';

  @override
  String get steppageGaitDesc =>
      '• Erhöhte Schrittzeit & geringere Geschwindigkeit: Hohes Anheben des Beins als Ausgleich für Fußheberschwäche.';

  @override
  String get myopathicGaitTitle => 'Watschelgang';

  @override
  String get myopathicGaitDesc =>
      '• Erhöhte Schrittbreite & verringerte Frequenz: Ähnlich wie Watscheln zur Stabilitätserhaltung.';

  @override
  String get earLevel => 'Ohrenhöhe';

  @override
  String get shoulderLevel => 'Schulterhöhe';

  @override
  String get hipLevel => 'Hüfthöhe';

  @override
  String get kneeLevel => 'Kniehöhe';

  @override
  String get ankleLevel => 'Knöchelhöhe';

  @override
  String get footLevel => 'Fußhöhe';

  @override
  String get elbowLevel => 'Ellbogenhöhe';

  @override
  String get wristLevel => 'Handgelenkhöhe';

  @override
  String get elbowAngle => 'Ellbogenwinkel';

  @override
  String get shoulderAngle => 'Schulterwinkel';

  @override
  String get hipAngle => 'Hüftwinkel';

  @override
  String get hipAddAbd => 'Hüft Add/Abd';

  @override
  String get kneeAngle => 'Kniewinkel';

  @override
  String get ankleAngle => 'Knöchelwinkel';

  @override
  String get headLevel => 'Kopfhöhe';

  @override
  String get lumbarLordosis => 'Hohlkreuz (Lenden)';

  @override
  String get pelvicTilt => 'Beckenkippung';

  @override
  String get spineForwardTilt => 'Wirbelsäulenvorneigung';

  @override
  String get kneeFlex => 'Kniebeugung';

  @override
  String get shoulderTurn => 'Schulterdrehung';

  @override
  String get hipTurn => 'Hüftdrehung';

  @override
  String get shoulderTilt => 'Schulterneigung';

  @override
  String get hipTilt => 'Hüftneigung';

  @override
  String get hipLateralShift => 'Hüftverschiebung seitlich';

  @override
  String get kneeAlignment => 'Knieausrichtung';

  @override
  String get footProgression => 'Fußfortschritt';

  @override
  String get heelAlignment => 'Fersenausrichtung';

  @override
  String get eyeLevel => 'Augenhöhe';

  @override
  String get mouthLevel => 'Mundhöhe';

  @override
  String get lumbarLevel => 'Lendenhöhe';

  @override
  String get hipAdduction => 'Hüft Adduktion/Abduktion';

  @override
  String get kneeValgusAngle => 'X-Bein-Winkel';

  @override
  String get qAngle => 'Q-Winkel';

  @override
  String get ankleAngleAA => 'Knöchelwinkel';

  @override
  String get ankleHeelAngle => 'Knöchel-Fersen-Winkel';

  @override
  String get footDirection => 'Fußrichtung';

  @override
  String get femurRotation => 'Oberschenkelrotation';

  @override
  String get kneePosition => 'Knieposition';

  @override
  String get pelvicTiltPosterior => 'Beckenkippung';

  @override
  String get heelRise => 'Fersenhebung';

  @override
  String get cvaName => 'Zervikaler Vertikalwinkel';

  @override
  String get cmaName => 'Kranio-Horizontalwinkel';

  @override
  String get claName => 'Zervikalwinkel';

  @override
  String get tkaName => 'Thorakalwinkel';

  @override
  String get llaName => 'Lumbalwinkel';

  @override
  String get ptaName => 'Beckenkippwinkel';

  @override
  String get nmaName => 'Nase-Mund-Winkel';

  @override
  String get asaName => 'Schulterdach-Neigungswinkel';

  @override
  String get hnaName => 'Kopf-Hals-Winkel';

  @override
  String get haaName => 'Kopf-Arm-Winkel';

  @override
  String get noseEarAngle => 'Nase-Ohr-Winkel';

  @override
  String get normalState => 'Normal';

  @override
  String get abnormalState => 'Achtung';

  @override
  String get cautionState => 'Vorsicht';

  @override
  String get leftSide => 'L';

  @override
  String get rightSide => 'R';

  @override
  String get outside => 'Außen';

  @override
  String get inside => 'Innen';

  @override
  String get neutral => 'Neutral';

  @override
  String get inward => 'Einwärts';

  @override
  String get outward => 'Auswärts';

  @override
  String get pat => 'Vorwärtskippung';

  @override
  String get ppt => 'Rückwärtskippung';

  @override
  String get diagnosisResult => 'Ergebnis';

  @override
  String get analyzedViews => 'Analysierte Ansichten';

  @override
  String get measurementValue => 'Wert';

  @override
  String get overactiveMuscles => 'Überaktive Muskeln';

  @override
  String get underactiveMuscles => 'Unteraktive Muskeln';

  @override
  String get gaitAnalysisReport => 'Ganganalyse-Bericht';

  @override
  String get gaitSummaryTitle => 'Gang-Zusammenfassung';

  @override
  String get abnormalGaitDiagnosisTitle => 'Gangmuster-Check';

  @override
  String get normalGait => 'Normaler Gang';

  @override
  String get normalGaitMessage => 'Normaler Gang';

  @override
  String get keyFramesTitle => 'Schlüsselbilder';

  @override
  String get cycleGraphsTitle => 'Zyklus-Grafiken';

  @override
  String get hipAngleGraph => 'Hüftwinkel';

  @override
  String get kneeAngleGraph => 'Kniewinkel';

  @override
  String get ankleAngleGraph => 'Knöchelwinkel';

  @override
  String get footAngleGraph => 'Fußwinkel';

  @override
  String get shareResult => 'Ergebnis teilen';

  @override
  String get pdfGeneratingMessage => 'Erstelle PDF...';

  @override
  String get analysisDate => 'Analysedatum';

  @override
  String get totalStrides => 'Gesamtschritte (Doppel):';

  @override
  String get totalSteps => 'Gesamtschritte (Einzel):';

  @override
  String get avgStrideLength => 'Ø Doppelschrittlänge:';

  @override
  String get avgStepLength => 'Ø Einzelschrittlänge:';

  @override
  String get avgStepWidth => 'Ø Schrittbreite:';

  @override
  String get avgCadence => 'Ø Kadenz:';

  @override
  String get avgStrideTime => 'Ø Doppelschrittzeit:';

  @override
  String get avgStepTime => 'Ø Einzelschrittzeit:';

  @override
  String get avgWalkingSpeed => 'Ø Gehgeschwindigkeit:';

  @override
  String get heelStrike => 'Fersenkontakt';

  @override
  String get midStance => 'Mittlere Standphase';

  @override
  String get toeOff => 'Zehenabstoß';

  @override
  String get midSwing => 'Mittlere Schwungphase';

  @override
  String get cycleEnd => 'Zyklusende';

  @override
  String get left => 'Li';

  @override
  String get right => 'Re';

  @override
  String get sideRight => 'Rechts';

  @override
  String get sideLeft => 'Links';

  @override
  String get summaryTab => 'Zusammenfassung';

  @override
  String get diagnosisTab => 'Analyse';

  @override
  String get keyFramesTab => 'Schlüsselbilder';

  @override
  String get graphsTab => 'Grafiken';

  @override
  String get noGaitCyclesFound => 'Keine Gangzyklen gefunden.';

  @override
  String get noGaitPhasesFound => 'Keine Gangphasen gefunden.';

  @override
  String get dataNotFound => 'Daten nicht gefunden.';

  @override
  String get imageLoadFailed => 'Bild laden fehlgeschlagen';

  @override
  String get noImage => 'Kein Bild';

  @override
  String get majorAngleMeasurements => 'Hauptwinkel-Messungen';

  @override
  String get measurementItem => 'Punkt';

  @override
  String get measuredAngle => 'Gemessener Winkel';

  @override
  String get noGaitCyclesForGraph => 'Keine Zyklen für Grafik.';

  @override
  String get pdfShareError => 'PDF teilen fehlgeschlagen';

  @override
  String get diySettingTitle => 'Trainingseinstellungen';

  @override
  String get autoStartWorkoutSettingTitle =>
      'Standard Auto-Start Einstellungen';

  @override
  String get repsType => 'Reps';

  @override
  String get timeType => 'Zeit';

  @override
  String get setsLabel => 'Sätze';

  @override
  String get repsLabel => 'Reps';

  @override
  String get timeLabel => 'Zeit (Sek)';

  @override
  String get apply => 'Anwenden';

  @override
  String get save => 'Speichern';

  @override
  String get restartExercise => 'Neustart';

  @override
  String get trimVideoTitle => 'Video kürzen';

  @override
  String get trimSave => 'Speichern & Analysieren';

  @override
  String get trimLoading => 'Lade Video...';

  @override
  String get trimError => 'Video laden fehlgeschlagen';

  @override
  String get trimSaveSuccess => 'Video erfolgreich gespeichert';

  @override
  String get slrResultUnder35 =>
      'Unter 35°: Wahrscheinlich durch eingeschränkte Hüftbeweglichkeit oder straffe Gesäßmuskeln. Piriformis-Dehnung und Hüftmobilität empfohlen.';

  @override
  String get slrResult35to70 =>
      '35° ~ 70° : Anzeichen für erhebliche Verspannung der Oberschenkelrückseite oder Lendensteifheit. Bei stechendem Schmerz **stoppen und Fachmann fragen**.';

  @override
  String get slrResultOver70 =>
      'Über 70°: Guter Flexibilitätsbereich. Gespürte Spannung ist wahrscheinlich normale Muskelstraffheit.';

  @override
  String get diagnosisNormalMessage =>
      'Tolle Ausrichtung! Im gesunden Bereich.';

  @override
  String get diagnosisNoLogic => 'Keine Analyselogik verfügbar.';

  @override
  String get rightLeg => '[Rechtes Bein]';

  @override
  String get leftLeg => '[Linkes Bein]';

  @override
  String get slrNoData => 'Keine SLR-Testdaten verfügbar.';

  @override
  String get slrAbnormalUnder35 => 'Beinhebetest: Achtung (< 35°)';

  @override
  String get slrPositive35to70 => 'Beinhebetest: Eingeschränkt (35°~70°)';

  @override
  String get slrNegativeOver70 => 'Beinhebetest: Flexibel (> 70°)';

  @override
  String get cfsName => 'Vorkopf-Muster';

  @override
  String get cesName => 'Flachnacken-Muster';

  @override
  String get crsName => 'Halsrotations-Muster';

  @override
  String get wesaVarusName => 'Ellbogen einwärts';

  @override
  String get wesaValgusName => 'Ellbogen auswärts';

  @override
  String get tfsName => 'Rundrücken-Muster';

  @override
  String get tesName => 'Flachrücken-Muster (Brust)';

  @override
  String get lesName => 'Hohlkreuz-Muster';

  @override
  String get lfsName => 'Flachrücken-Muster (Lenden)';

  @override
  String get lrsName => 'Lendenrotations-Muster';

  @override
  String get patName => 'Beckenkippung vorwärts';

  @override
  String get pptName => 'Beckenkippung rückwärts';

  @override
  String get kvarName => 'O-Beine';

  @override
  String get kvalName => 'X-Beine';

  @override
  String get haddsName => 'Hüftadduktions-Muster';

  @override
  String get habdsName => 'Hüftabduktions-Muster';

  @override
  String get psName => 'Plattfuß-Muster';

  @override
  String get ssName => 'Hohlfuß-Muster';

  @override
  String get idsName => 'Eingeschränkte Dorsalflexion';

  @override
  String get intoeingName => 'Einwärtsgang';

  @override
  String get outtoeingName => 'Auswärtsgang';

  @override
  String get squatFeetTurnOut => 'Füße drehen nach außen';

  @override
  String get squatFeetFlatten => 'Füße flachen ab';

  @override
  String get squatKneesInward => 'Knie gehen nach innen';

  @override
  String get squatKneesOutward => 'Knie gehen nach außen';

  @override
  String get squatExcessiveLean => 'Übermäßiges Vorbeugen';

  @override
  String get squatLowBackArches => 'Unterer Rücken wölbt sich (Hohlkreuz)';

  @override
  String get squatLowBackRounds => 'Unterer Rücken rundet sich';

  @override
  String get squatArmsFallForward => 'Arme fallen nach vorne';

  @override
  String get squatHeelsRise => 'Fersen heben ab';

  @override
  String get squatAsymmetricShift => 'Asymmetrische Gewichtsverlagerung';

  @override
  String get descCFS =>
      'Beobachtetes Muster: Vorkopfhaltung \n\n[Empfohlene Routine]\n1. Doppelkinn machen (Chin Tuck)\n2. Brustwirbelsäulenstreckung\n3. Wandstehen\n4. Trapezmuskel-Dehnung';

  @override
  String get descCES =>
      'Beobachtetes Muster: Flachnacken / Überstreckung \n\n[Empfohlene Routine]\n1. Tiefe Halsbeuger stärken\n2. Subokzipitale Massage\n3. Katze-Kuh-Übung\n4. Schulterheben';

  @override
  String get descCRS =>
      'Beobachtetes Muster: Ungleichgewicht Halsrotation \n\n[Empfohlene Routine]\n1. Nackenrotationsdehnung\n2. Schulterblattheber dehnen\n3. Brustrotation (Open Book)\n4. Nacken isometrisch halten';

  @override
  String get descTFS =>
      'Beobachtetes Muster: Rundrücken \n\n[Empfohlene Routine]\n1. BWS-Streckung auf Rolle\n2. Kobra-Pose\n3. Band auseinanderziehen\n4. Wall Angels';

  @override
  String get descTES =>
      'Beobachtetes Muster: Flachrücken (Oben) \n\n[Empfohlene Routine]\n1. Katzenbuckel\n2. Brustrotation\n3. Sägemuskel stärken (Push-up plus)\n4. Brustkorb-Atmung';

  @override
  String get descLES =>
      'Beobachtetes Muster: Hohlkreuz (Lenden) \n\n[Empfohlene Routine]\n1. Bauch stärken (Dead Bug)\n2. Hüftbeuger dehnen\n3. Hamstrings stärken (Brücke)\n4. Plank';

  @override
  String get descLFS =>
      'Beobachtetes Muster: Flachrücken (Unten) \n\n[Empfohlene Routine]\n1. McKenzie-Streckung (Kobra)\n2. Hamstrings dehnen\n3. Hüftbeuger stärken\n4. Superman-Pose';

  @override
  String get descLRS =>
      'Beobachtetes Muster: Ungleichgewicht Lendenrotation \n\n[Empfohlene Routine]\n1. Rumpfrotationsdehnung\n2. Seitstütz\n3. Ballrotation\n4. Bird Dog';

  @override
  String get descPAT =>
      'Beobachtetes Muster: Becken vorwärts gekippt \n\n[Empfohlene Routine]\n1. Übungen Becken rückwärts\n2. Rumpf stärken\n3. Gesäß stärken\n4. Oberschenkel vorne dehnen';

  @override
  String get descPPT =>
      'Beobachtetes Muster: Becken rückwärts gekippt \n\n[Empfohlene Routine]\n1. Übungen Becken vorwärts\n2. Hamstrings dehnen\n3. Rücken stärken (Latzug)\n4. Hüftbeuger-Übungen';

  @override
  String get descKVAL =>
      'Beobachtetes Muster: X-Beine \n\n[Empfohlene Routine]\n1. Mittleren Gesäßmuskel stärken\n2. Kniebeugen mit Band\n3. Einbeinstand\n4. Fußgewölbe-Übungen';

  @override
  String get descKVAR =>
      'Beobachtetes Muster: O-Beine \n\n[Empfohlene Routine]\n1. Adduktoren stärken\n2. Hamstrings dehnen\n3. Sprunggelenksmobilität\n4. Ausfallschritt (gerade)';

  @override
  String get descHADDS =>
      'Beobachtetes Muster: Hüftadduktion \n\n[Empfohlene Routine]\n1. Gesäß stärken (Seite)\n2. Faszienrolle IT-Band\n3. Monster Walk\n4. Piriformis dehnen';

  @override
  String get descHABDS =>
      'Beobachtetes Muster: Hüftabduktion \n\n[Empfohlene Routine]\n1. Adduktoren stärken (Copenhagen Plank)\n2. Beinanziehen\n3. Beckennivellierung\n4. Rumpfbalance';

  @override
  String get descPS =>
      'Beobachtetes Muster: Plattfuß \n\n[Empfohlene Routine]\n1. Kurzer Fuß Übung\n2. Wadenheben\n3. Handtuchgreifen\n4. Tibialis Posterior Übung';

  @override
  String get descSS =>
      'Beobachtetes Muster: Hohlfuß \n\n[Empfohlene Routine]\n1. Fußsohlenmassage (Ball)\n2. Waden dehnen\n3. Peroneus stärken\n4. Balance auf Kissen';

  @override
  String get descIDS =>
      'Beobachtetes Muster: Steifer Knöchel \n\n[Empfohlene Routine]\n1. Wadendehnung an Wand\n2. Dorsalflexion mit Band\n3. Tiefe Kniebeuge\n4. Fußkreisen';

  @override
  String get descWesaIncrease =>
      'Beobachtetes Muster: Ellbogen nach außen \n\n[Empfohlene Routine]\n1. Handgelenkbeuger stärken\n2. Unterarm dehnen\n3. Griffkraft\n4. Trizeps stärken';

  @override
  String get descWesaDecrease =>
      'Beobachtetes Muster: Ellbogen nach innen \n\n[Empfohlene Routine]\n1. Trizeps dehnen\n2. Schulter Außenrotation\n3. Schulterblattstabilisation\n4. Armstreck-Mobilität';

  @override
  String get descNoDetail =>
      'Keine weiteren Empfehlungen. Grundlegende Dehnungen empfohlen.';

  @override
  String get wesaIncreaseName => 'Übermäßiger Tragewinkel';

  @override
  String get wesaDecreaseName => 'Verringerter Tragewinkel';

  @override
  String get golfExcessiveForwardBend => 'Zu stark vorgebeugt';

  @override
  String get golfExcessiveForwardBendDesc =>
      'Zu starkes Vorbeugen verlagert den Schwerpunkt und behindert die Drehung.';

  @override
  String get golfInsufficientForwardBend => 'Zu aufrecht';

  @override
  String get golfInsufficientForwardBendDesc =>
      'Flacher Schwungbogen kann zu getoppten Bällen führen.';

  @override
  String get golfAddressForwardBendUnit => '(Vorbeuge)';

  @override
  String get golfExcessiveKneeFlex => 'Knie zu stark gebeugt';

  @override
  String get golfExcessiveKneeFlexDesc =>
      'Zu viel vertikale Bewegung erschwert präzisen Treffpunkt.';

  @override
  String get golfInsufficientKneeFlex => 'Steife Beine';

  @override
  String get golfInsufficientKneeFlexDesc =>
      'Steifer Unterkörper behindert flüssige Rumpfdrehung.';

  @override
  String get golfAddressKneeFlexUnit => '(Beugung)';

  @override
  String get golfInsufficientShoulderTurn => 'Schulterdrehung unzureichend';

  @override
  String get golfInsufficientShoulderTurnDesc =>
      'Mangelnde Körperspannung führt zu Distanzverlust.';

  @override
  String golfTargetDegreeOver(String degree) {
    return 'Ca. $degree° oder mehr';
  }

  @override
  String get golfInsufficientXFactor => 'Unzureichender X-Faktor';

  @override
  String get golfInsufficientXFactorDesc =>
      'Schultern und Hüften drehen sich zusammen, keine Kraftentwicklung.';

  @override
  String get golfSway => 'Verschiebung (Sway)';

  @override
  String get golfSwayDesc =>
      'Übermäßige seitliche Hüftbewegung im Rückschwung. Bricht die Achse.';

  @override
  String get golfShiftUnit => '% Verschiebung';

  @override
  String get golfShiftWithinUnit => '% Innerhalb';

  @override
  String get golfInsufficientPelvicRotation => 'Hüftdrehung unzureichend';

  @override
  String get golfInsufficientPelvicRotationDesc =>
      'Platzmangel für Schläger führt zu reinem Armschwung.';

  @override
  String get golfSlide => 'Gleiten (Slide)';

  @override
  String get golfSlideDesc =>
      'Übermäßiges seitliches Hüftgleiten zum Ziel im Treffmoment. Schieben dominiert Drehung.';

  @override
  String get hipRotationAxis => 'Hüftdrehung (Achse)';

  @override
  String get shoulderRotationAxis => 'Schulterdrehung (Achse)';

  @override
  String get viewRecommendedExercise => 'Empfohlene Übungen ansehen';

  @override
  String get golfAnalysis => 'Golf-Analyse';

  @override
  String get swingGraphsTitle => 'Schwung-Grafiken';

  @override
  String get summaryDiagnosis => 'Zusammenfassung & Analyse';

  @override
  String get phase => 'Phase';

  @override
  String get golfAnalysisReport => 'Golf-Analyse Bericht';

  @override
  String get diagnosis => 'Analyse';

  @override
  String get normalRange => 'Normalbereich';

  @override
  String get description => 'Beschreibung';

  @override
  String get movementAnalysisReport => 'Bewegungsanalyse Bericht';

  @override
  String get angleRangeSummary => 'Winkelbereich Zusammenfassung';

  @override
  String get minAngle => 'Min Winkel';

  @override
  String get maxAngle => 'Max Winkel';

  @override
  String get averageCycleGraphs => 'Durchschnitts-Zyklus Grafiken';

  @override
  String get average => 'Durchschnitt';

  @override
  String get rangeOfMotion => 'Bewegungsumfang';

  @override
  String get noKeyFramesFound => 'Keine Schlüsselbilder zum Anzeigen.';

  @override
  String get noMovementCyclesFound => 'Keine Wiederholungsdaten für Grafiken.';

  @override
  String get desc_default =>
      'Detaillierte Beschreibung für diese Übung noch nicht verfügbar.';

  @override
  String get desc_tfl_st =>
      'Bequem auf den Rücken legen. Füße schulterbreit, Knie gebeugt. Fuß des zu dehnenden Beins auf das andere Knie legen. Rumpf zur Seite des gehobenen Fußes drehen. Knie nach unten drücken. 15s halten, Dehnung an Oberschenkelaußenseite spüren.';

  @override
  String get desc_tflroll_rel =>
      'Auf die Seite legen, Rolle unter äußere Hüfte (TFL). Oberkörper auf Ellbogen stützen, oberes Bein zur Balance vorne aufstellen. Langsam rollen, um Spannung zu lösen.';

  @override
  String get desc_cheststretchlunge_ex =>
      'Seitlich zur Wand stellen. Wandnahen Ellbogen 90° beugen und anlegen. Gleiches Bein in Ausfallschritt vor. Vorderes Knie beugen, Rumpf sanft vor schieben. 15s halten.';

  @override
  String get desc_cheststretchwall_ex =>
      'In eine Ecke stellen. Arme auf Schulterhöhe heben, Ellbogen 90°, Unterarme an Wände. Einen Fuß vor, Rumpf sanft zur Ecke neigen. 15s halten.';

  @override
  String get desc_cheststretcharmlunge_ex =>
      'Im Stehen starten. Ausfallschritt vor. Ellbogen 90° beugen, Arm an Wand. Brust zur Wand drücken, Schulter öffnen. 15s halten.';

  @override
  String get desc_scapularmoquadbackward_ex =>
      'Vierfüßlerstand, Hände schulterbreit. Ellbogen gerade lassen, Boden wegdrücken, um Schulterblätter zu spreizen. Auf Schulterblattbewegung konzentrieren.';

  @override
  String get desc_levaterscapular_st =>
      'Gerade sitzen, Stuhlkante greifen um Schulter unten zu halten. Kopf zur Gegenseite neigen, Kinn sanft zur Achsel drehen. Halten.';

  @override
  String get desc_scapularstability90t_ex =>
      'Gerade stehen, Arme seitlich auf 90° heben (\'T\'). Schultern nach hinten rollen, nicht hochziehen. Schulterblätter zur Wirbelsäule drücken. Brust offen halten.';

  @override
  String get desc_scapularstability90w_ex =>
      'Gerade stehen, Ellbogen zu einem \'W\' beugen. Schultern nach hinten rollen, nicht hochziehen. Schulterblätter zur Wirbelsäule drücken. Fokus auf unteren Rücken.';

  @override
  String get desc_scapularstabilityutinhibition_ex =>
      'Gerade stehen. Schultern leicht zu Ohren ziehen, dann ausatmend tief Richtung Boden senken. Nacken entspannen, Rückenmuskeln anspannen.';

  @override
  String get desc_scapularstabilityutactivation_ex =>
      'Gerade stehen, Handrücken nach vorne. Schultern so hoch wie möglich zu den Ohren ziehen. Kurz halten, dann langsam entspannen.';

  @override
  String get desc_proneii_ex =>
      'Bauchlage, Arme über Kopf (\'11\'). Stirn am Boden. Ausatmen und beide Arme heben. Schulterblätter Richtung Hüfte ziehen, um Hochziehen zu vermeiden.';

  @override
  String get desc_pronet_ex =>
      'Bauchlage, Arme seitlich (\'T\'). Ausatmen und Arme heben. Mittleren Rücken anspannen, Schulterblätter zusammenziehen, nicht hochziehen.';

  @override
  String get desc_pronew_ex =>
      'Bauchlage, Ellbogen gebeugt (\'W\'). Ausatmen und Arme heben. Schulterblätter zur unteren Wirbelsäule ziehen.';

  @override
  String get desc_proney_ex =>
      'Bauchlage, Arme diagonal (\'Y\'). Ausatmen und Arme heben. Schulterblätter nach unten ziehen, um Hochziehen zu vermeiden.';

  @override
  String get desc_foamhipflexkneeflex_ex =>
      'Rückenlage, Rolle unter Hüfte. Einatmen mit gebeugten Knien. Ausatmend einen Fuß senken, anderes Knie zur Brust ziehen. Dehnung im Beuger spüren.';

  @override
  String get desc_foam_hipflexkneeext_ex =>
      'Rückenlage, Rolle unter Hüfte. Füße zur Decke. Beine senken und heben. Ein Knie zur Brust, anderes Bein gerade zum Boden strecken.';

  @override
  String get desc_hipflexor_st =>
      'Halbknieend im Ausfallschritt. Knie nicht nach innen fallen lassen. Oberkörper gerade, vorderes Knie beugen, Becken vorschieben. Bauch anspannen, leicht zurücklehnen.';

  @override
  String get desc_foam_hipflexstre_ex =>
      'Rückenlage, Rolle unter Kreuzbein. Ein Knie zur Brust. Anderes Bein gerade zum Boden entspannen. Dehnung vorne an der Hüfte spüren.';

  @override
  String get desc_foam_hiprfstre_ex =>
      'Ausfallschritt mit Knie am Boden (Polster nutzen). Oberkörper gerade, Becken vorschieben. Hinteren Fuß greifen und zum Gesäß ziehen. Dehnung Oberschenkelvorderseite.';

  @override
  String get desc_hipadductorbridgeball_ex =>
      'Rückenlage, Knie gebeugt, Ball zwischen Knien. Ball fest drücken, Hüfte heben. Körper in Linie, Fokus auf Innenschenkel.';

  @override
  String get desc_hipadductorsideplanklv1_ex =>
      'Seitenlage, oberer Knöchel auf Bank. Hüfte mit Kraft des oberen Beins heben. Unteres Bein am Boden lassen.';

  @override
  String get desc_hipadductorsideplanklv2_ex =>
      'Seitenlage, oberer Knöchel auf Bank. Hüfte heben, unteres Bein gebeugt zum oberen Bein heben. Starke Anspannung im Innenschenkel.';

  @override
  String get desc_hipadductorsidelegraise_ex =>
      'Seitenlage. Oberes Knie gebeugt auf Boden. Unteres Bein gestreckt zur Decke heben. Becken stabil halten.';

  @override
  String get desc_foam_hipcircle_ex =>
      'Rückenlage, Rolle unter Kreuzbein, Beine zur Decke. Große Kreise mit Beinen zeichnen. Rumpf anspannen.';

  @override
  String get desc_foam_hiprela =>
      'Rückenlage, Rolle unter Hüfte. Knie gebeugt, Beine sanft seitlich schaukeln. Tief atmen.';

  @override
  String get desc_pelvicanteriortilt_ex =>
      'Rückenlage, Knie gebeugt. Einatmen und unteren Rücken sanft vom Boden wölben. Steißbein am Boden lassen.';

  @override
  String get desc_foam_hiponecircle_ex =>
      'Rückenlage, Rolle unter Hüfte. Ein Bein am Boden, anderes zur Decke, Kreis zeichnen. Rumpf stabilisieren.';

  @override
  String get desc_pelvicposteiortilt_ex =>
      'Rückenlage, Knie gebeugt. Ausatmen, Bauchnabel einziehen, unteren Rücken flach auf Boden drücken.';

  @override
  String get desc_adductfrogleg_st =>
      'Vierfüßler, Knie weit spreizen. Hüfte nach hinten zu Fersen schieben. Dehnung Innenschenkel.';

  @override
  String get desc_adductbackward_st =>
      'Vierfüßler, Knie breit. Ein Bein seitlich strecken. Hüfte nach hinten schieben. Dehnung spüren.';

  @override
  String get desc_foam_hipadduct_ex =>
      'Rückenlage, Rolle unter Hüfte. Knie weit öffnen, dann langsam mit Kraft der Innenschenkel schließen.';

  @override
  String get desc_latstretchquadruped_ex =>
      'Vierfüßler. Hüfte zu Fersen senken, Arme weit vorstrecken. Brust zum Boden drücken.';

  @override
  String get desc_scapularretraction_ex =>
      'Stehen, Arme gebeugt. Ellbogen nach hinten ziehen, Schulterblätter fest zusammenpressen. Brust öffnen, Schultern nicht hochziehen.';

  @override
  String get desc_quadrupedchin_ex =>
      'Vierfüßler, Blick zum Boden. Kinn zum Hals ziehen (\'Doppelkinn\'). Kopf gerade halten.';

  @override
  String get desc_quadbackward_ex =>
      'Vierfüßler. Boden wegdrücken, Hüfte langsam zu Fersen schieben. Rücken neutral halten.';

  @override
  String get desc_quadrupedheadrot_ex =>
      'Vierfüßler. Wirbelsäule gerade. Kopf langsam drehen, um über Schulter zu schauen. Fokus auf Halsbewegung.';

  @override
  String get desc_catcamel_ex =>
      'Vierfüßler. Rücken rund machen zur Decke (Katze), dann senken und nach vorne schauen (Kuh).';

  @override
  String get desc_quadforward_ex =>
      'Vierfüßler. Gewicht auf Hände, Körper langsam vor schieben bis Schultern über Handgelenken. Rücken neutral.';

  @override
  String get desc_supineelechinrot_ex =>
      'Rückenlage, Arme oben. Kinn einziehen. Kopf langsam seitlich drehen, Kinn eingezogen lassen.';

  @override
  String get desc_supinechinele_ex =>
      'Rückenlage. Zur Decke schauen, Kinn einziehen (\'Doppelkinn\'). Kopf nicht heben, Nacken lang machen.';

  @override
  String get desc_supine_headrot_ex =>
      'Rückenlage. Kinn einziehen, Kopf langsam links/rechts drehen. Kinn nicht heben.';

  @override
  String get desc_supinechin_ex =>
      'Rückenlage. Zur Decke schauen, Kinn einziehen. Hinterkopf am Boden lassen.';

  @override
  String get desc_supine_headelechin_ex =>
      'Rückenlage, Kopf 1-2cm heben. Knie anschauen, Kinn zum Schlüsselbein ziehen. Hände zu Füßen strecken.';

  @override
  String get desc_rhomboidstretchquadruped_ex =>
      'Vierfüßler. Arm unter dem anderen durchschieben, Handfläche hoch. Dehnung oberer Rücken.';

  @override
  String get desc_gluteusmaxfroglift_ex =>
      'Rückenlage, Fußsohlen zusammen (Frosch). Hüfte zur Decke heben, Gesäß anspannen.';

  @override
  String get desc_gluteusmaxdfkneflexleglift_ex =>
      'Bauchlage, Stirn auf Hände. Knie 90° beugen, Fuß flex. Oberschenkel heben, Gesäß anspannen.';

  @override
  String get desc_gluteusmaxdfkneextleglift_ex =>
      'Bauchlage. Bein gestreckt, Zehen zum Schienbein. Bein heben mit Gesäßkraft.';

  @override
  String get desc_gluteusmaxpfkneflexleglift_ex =>
      'Bauchlage. Knie 90°, Zehen zur Decke. Oberschenkel heben mit Gesäß.';

  @override
  String get desc_gluteusmaxopfkneextleglift_ex =>
      'Bauchlage. Bein gestreckt, Zehen gestreckt. Bein heben mit Gesäß.';

  @override
  String get desc_gluteusmaxstandleglift_ex =>
      'Stehen vor Wand. Knie 90°, Bein nach hinten heben mit Gesäß. Oberkörper stabil.';

  @override
  String get desc_sitkneeupdown_ex =>
      'Sitzen, ein Bein gestreckt. Kurze Auf-Ab-Bewegungen mit gestrecktem Bein.';

  @override
  String get desc_sitkneeextband_ex =>
      'Sitzen, Band am Knöchel. Knie langsam strecken. Oberschenkel anspannen.';

  @override
  String get desc_bridgekneeext_ex =>
      'Rückenlage, ein Knie gebeugt, anderes gestreckt am Boden. Gestrecktes Bein heben und senken.';

  @override
  String get desc_bridgekneeext_exhold =>
      'Rückenlage, ein Knie gebeugt. Anderes Bein strecken, Hüfte leicht heben. Halten.';

  @override
  String get desc_bridgekneeextcircle_ex =>
      'Rückenlage, ein Knie gebeugt. Hüfte und gestrecktes Bein heben. Kleine Kreise mit Bein.';

  @override
  String get desc_towelkneeext_exhold =>
      'Sitzen, Handtuchrolle unter Knie. Kniekehle in Handtuch drücken, Oberschenkel anspannen.';

  @override
  String get desc_foamkneeext_exhold =>
      'Sitzen, Rolle unter Knie. Bein strecken, Ferse heben. Halten.';

  @override
  String get desc_deadliftwallsingleleg_ex =>
      'Stehen seitlich zur Wand. Vorbeugen, ein Bein nach hinten strecken. Gerade Linie.';

  @override
  String get desc_deadliftsingleleg_ex =>
      'Stehen auf einem Bein. Vorbeugen aus der Hüfte, anderes Bein zurück.';

  @override
  String get desc_deadliftsinglelegfixed_ex =>
      'Stehen, ein Fuß hinten auf Stuhl. Vorbeugen mit geradem Rücken.';

  @override
  String get desc_deadbug_ex =>
      'Rückenlage, Arme/Beine oben. Gegenüberliegenden Arm/Bein senken, Rücken flach halten.';

  @override
  String get desc_balldeadbug_ex =>
      'Rückenlage, Ball zwischen Händen/Knien. Gegenüberliegende Glieder strecken.';

  @override
  String get desc_deadbugcore_ex =>
      'Rückenlage, Knie gebeugt. Ausatmen, Rücken flach drücken. Beine/Arme strecken. Halten.';

  @override
  String get desc_ecalfraiseev_ex =>
      'Stehen. Fersen heben, Druck auf Außenkanten.';

  @override
  String get desc_incalfraise_ex =>
      'Stehen. Fersen heben, Druck nach innen (als ob Sohlen sich ansehen).';

  @override
  String get desc_calrasie_ex =>
      'Stehen. Fersen hoch heben über Zehenballen. Langsam senken.';

  @override
  String get desc_kneeflecalfraise_ex =>
      'Stehen, Knie leicht gebeugt. Fersen heben, Knie gebeugt lassen.';

  @override
  String get desc_heelraiseball_ex =>
      'Stehen, Ball zwischen Fersen. Ball quetschen, Fersen heben.';

  @override
  String get desc_obliquelunge_ex =>
      'Stehen. Schritt diagonal nach hinten (Knicks). Becken gerade lassen.';

  @override
  String get desc_reverselunge_ex =>
      'Stehen. Großer Schritt zurück, tief gehen. Zurückdrücken.';

  @override
  String get desc_minilunge_ex =>
      'Schrittstellung. Knie leicht beugen (Mini-Lunge).';

  @override
  String get desc_sidelunge_ex =>
      'Stehen. Großer Schritt zur Seite, auf dieses Bein setzen. Anderes Bein gerade.';

  @override
  String get desc_forwardlunge_ex =>
      'Stehen. Schritt vor, tief gehen. Über vordere Ferse zurückdrücken.';

  @override
  String get desc_lungetwistbackward_ex =>
      'Ausfallschritt zurück. Rumpf zum vorderen Bein drehen.';

  @override
  String get desc_lungetwistforward_ex =>
      'Ausfallschritt vor. Rumpf zum vorderen Bein drehen.';

  @override
  String get desc_neckstretcharmopen_ex =>
      'Sitzen/Stehen. Arm seitlich strecken. Kopf zur Gegenseite neigen.';

  @override
  String get desc_necktractionocciput_ex =>
      'Hände hinter Kopf. Kopf sanft hochziehen, Kinn rein.';

  @override
  String get desc_neckisometriclateral_ex =>
      'Kopf seitlich gegen Hand drücken, ohne Bewegung.';

  @override
  String get desc_neckisometricextension_ex =>
      'Hinterkopf gegen Hände drücken, ohne Bewegung.';

  @override
  String get desc_neckisometricrotation_ex =>
      'Versuchen Kopf zu drehen gegen Handwiderstand.';

  @override
  String get desc_necktractionchin_ex =>
      'Fäuste unter Kinn. Kinn sanft hochdrücken.';

  @override
  String get desc_neckextensionrange_ex =>
      'Hände auf Brust. Kopf sanft in Nacken legen.';

  @override
  String get desc_neckrotationrange_ex =>
      'Kopf langsam von Seite zu Seite drehen.';

  @override
  String get desc_monsterwalkside_ex =>
      'Squat-Haltung mit Band. Seitlich gehen, Spannung halten.';

  @override
  String get desc_monsterwalkforward_ex =>
      'Squat-Haltung mit Band. Diagonal vorwärts gehen.';

  @override
  String get desc_monsterwalkstationaryforward_ex =>
      'Squat mit Band. Fuß vor und zurück.';

  @override
  String get desc_ankleeversionseatedband_ex =>
      'Sitzen, Band um Fuß. Fuß gegen Widerstand nach außen drücken.';

  @override
  String get desc_ankleinversionseatedband_ex =>
      'Sitzen, Band um Fuß. Fußsohle nach innen drehen.';

  @override
  String get desc_anklemobilitywriting_ex =>
      'Alphabet mit großem Zeh in die Luft schreiben.';

  @override
  String get desc_anklemobilitybandlunge_ex =>
      'Ausfallschritt mit Band, das Knöchel nach hinten zieht. Knie vor.';

  @override
  String get desc_anklemobilityplantarflexionband_ex =>
      'Sitzen, Fuß gegen Band nach unten strecken.';

  @override
  String get desc_anklemobilitystandingdorsiflexionband_ex =>
      'Ausfallschritt mit Band, das Knöchel zieht. Knie vor.';

  @override
  String get desc_anklemobilityseateddorsiflexionband_ex =>
      'Sitzen, Zehen gegen Band zum Schienbein ziehen.';

  @override
  String get desc_footmuscle_rel => 'Fußsohle über Massage-Tool rollen.';

  @override
  String get desc_seatbandrow_ex =>
      'Sitzen/Stehen. Band nach hinten ziehen, Schulterblätter zusammen.';

  @override
  String get desc_bandhight_ex =>
      'Arme oben mit Band. Arme zur Seite auseinanderziehen.';

  @override
  String get desc_bandpullquadruped_ex =>
      'Vierfüßler. Band mit einem Arm zur Hüfte ziehen.';

  @override
  String get desc_bandpulltrunkextension_ex =>
      'Stehen. Oberkörper gegen Bandwiderstand aufrichten.';

  @override
  String get desc_bandpulltrunkrotation_ex =>
      'Stehen seitlich. Band diagonal hochziehen mit Rumpfdrehung.';

  @override
  String get desc_bandpullapart_ex =>
      'Arme vor. Band horizontal und diagonal auseinanderziehen.';

  @override
  String get desc_bandpullstandingrow1_ex =>
      'Stehen vorgebeugt. Band zu Hüften ziehen (Rudern).';

  @override
  String get desc_bandpullstandingrow2_ex =>
      'Stehen. Band nach hinten ziehen, Ellbogen eng.';

  @override
  String get desc_bandpullfacepull_ex =>
      'Band zum Gesicht ziehen, Ellbogen hoch.';

  @override
  String get desc_briddog_ex =>
      'Vierfüßler. Arm und gegengleiches Bein strecken.';

  @override
  String get desc_wallarmelev_ex => 'Rücken an Wand. Arme an Wand hochgleiten.';

  @override
  String get desc_wallarmelevheadrot_ex =>
      'Rücken an Wand. Arm heben, Kopf zur Hand drehen.';

  @override
  String get desc_wallarmelevchinin_ex =>
      'Rücken an Wand, Kinn rein. Arm heben.';

  @override
  String get desc_wallfacingpushheadrot_ex =>
      'Gesicht zur Wand, Arme hoch. Kopf drehen.';

  @override
  String get desc_wallsilde_ex => 'Gesicht zur Wand. Unterarme hochgleiten.';

  @override
  String get desc_bridgewband_ex => 'Brücke mit Band über Hüfte.';

  @override
  String get desc_bridgewball_ex => 'Brücke mit Ball zwischen Knien.';

  @override
  String get desc_bridgeoneleglift_ex => 'Brücke auf einem Bein.';

  @override
  String get desc_bridge_ex => 'Klassisches Beckenheben.';

  @override
  String get desc_antscalene_st =>
      'Hände auf Schlüsselbein. Kopf drehen und diagonal hoch schauen.';

  @override
  String get desc_midscalene_st =>
      'Hände auf Schlüsselbein. Kopf zur Seite neigen.';

  @override
  String get desc_postscalene_st =>
      'Hände auf Schlüsselbein. Kopf zur Achsel derselben Seite drehen.';

  @override
  String get desc_sideplank_ex => 'Seitstütz auf Unterarm.';

  @override
  String get desc_sideplankkneebenthalf_ex => 'Seitstütz auf Knien.';

  @override
  String get desc_sideplankkneeextendedhalf_ex => 'Seitstütz Beine gestreckt.';

  @override
  String get desc_sideplankkneeextendedarmextended_ex => 'Seitstütz Arm oben.';

  @override
  String get desc_flexuppertrapezius_st =>
      'Sitzen, Hand unter Stuhl. Kopf zur Gegenschulter ziehen.';

  @override
  String get desc_sideuppertrapezius_st =>
      'Sitzen, Hand unter Stuhl. Kopf zur Gegenseite neigen.';

  @override
  String get desc_superman_ex =>
      'Bauchlage. Arme und Beine gleichzeitig heben.';

  @override
  String get desc_supermanoneleglift_ex =>
      'Bauchlage. Gegengleichen Arm und Bein heben.';

  @override
  String get desc_ballwsquat_ex => 'Kniebeuge mit Ball zwischen Knien.';

  @override
  String get desc_squat_ex => 'Klassische Kniebeuge.';

  @override
  String get desc_widesquat_ex => 'Breite Kniebeuge (Sumo).';

  @override
  String get desc_minisquat_ex => 'Kleine Kniebeuge (45 Grad).';

  @override
  String get desc_smosquat_ex => 'Tiefe Sumo-Kniebeuge.';

  @override
  String get desc_dumbellsquat_ex => 'Kniebeuge mit Hantel.';

  @override
  String get desc_squatonelegfixedquadriceps_ex =>
      'Bulgarian Squat (Fokus Quads).';

  @override
  String get desc_squatonelegfixedglute_ex => 'Bulgarian Squat (Fokus Gesäß).';

  @override
  String get desc_achillesstretchwall_ex =>
      'Ausfallschritt vor Wand. Achillessehne dehnen.';

  @override
  String get desc_serratusanteriorpushpluselbow_ex =>
      'Vierfüßler auf Ellbogen. Oberen Rücken runden.';

  @override
  String get desc_serratusanteriorpushplus_ex =>
      'Vierfüßler Arme gerade. Boden wegdrücken für Schulterblätter.';

  @override
  String get desc_serratusanteriorsupinepushplusband_ex =>
      'Rückenlage mit Band. Fäuste zur Decke drücken.';

  @override
  String get desc_serratusanteriorsupinepushplus_ex =>
      'Rückenlage. Arme zur Decke schieben.';

  @override
  String get desc_serratusanteriorstandingpushplusband_ex =>
      'Stehen mit Band. Arme vor schieben.';

  @override
  String get desc_shouldermoflexion_ex =>
      'Stehen. Arme vor bis ganz oben heben.';

  @override
  String get desc_shouldermoabduction_ex => 'Stehen. Arme seitlich heben.';

  @override
  String get desc_shouldermoir_ex =>
      'Hände am Rücken mit Handtuch. Hoch/Runter gleiten.';

  @override
  String get desc_shouldermoext_ex =>
      'Seitlich zur Wand, Arm hinten an Wand. Kniebeuge machen.';

  @override
  String get desc_chinsidelying_ex =>
      'Seitenlage. Kinn rein und Kopf nach hinten neigen.';

  @override
  String get desc_piriformis_st =>
      'Rückenlage, Knöchel auf Gegenknie. Bein heranziehen.';

  @override
  String get desc_iliopsoasstandingbandpull_ex =>
      'Stehen, Band an Füßen. Knie heben.';

  @override
  String get desc_iliopsoaskettlebelllift_ex =>
      'Stehen, Fuß in Kettlebell. Knie heben.';

  @override
  String get desc_iliopsoassupinelegraise_ex =>
      'Rückenlage. Beine gestreckt heben.';

  @override
  String get desc_iliopsoasseatedbandpull_ex =>
      'Sitzen, Band an Füßen. Knie ziehen.';

  @override
  String get desc_iliopsoasseatedabdbandpull_ex =>
      'Sitzen. Knie ziehen und zur Seite öffnen.';

  @override
  String get desc_jumpwsoft_ex => 'Sprung mit weicher Landung.';

  @override
  String get desc_calfstretchstairs_ex => 'Fersen im Freien auf Stufe.';

  @override
  String get desc_calfstretchkneeflexion_st =>
      'Vor Wand, Knie gebeugt. Schollenmuskel dehnen.';

  @override
  String get desc_calfstretchbandpull_ex => 'Sitzen, Fuß mit Band ziehen.';

  @override
  String get desc_calfstretchwall_ex =>
      'Vor Wand, Ausfallschritt. Wade dehnen.';

  @override
  String get desc_calfstretchtowel_st => 'Sitzen, Fuß mit Handtuch ziehen.';

  @override
  String get desc_gmedkneeflexlegup_ex =>
      'Seitenlage, Knie gebeugt. Bein heben.';

  @override
  String get desc_gmedkneeextlegup_ex =>
      'Seitenlage, Bein gestreckt. Bein heben.';

  @override
  String get desc_gmedbandflexlegup_ex =>
      'Seitenlage, Knie gebeugt mit Band. Bein heben.';

  @override
  String get desc_gmedbandextlegup_ex =>
      'Seitenlage, Bein gestreckt mit Band. Bein heben.';

  @override
  String get desc_gmedwall_ex =>
      'Seitlicher Ausfallschritt Wand. Knie gegen Wand drücken.';

  @override
  String get desc_gmedbridge_ex => 'Brücke mit Band um Knie.';

  @override
  String get desc_gmedbandstand_ex =>
      'Stehen, Band an Knien. Knie nach außen drücken.';

  @override
  String get desc_kettleswing_ex => 'Kettlebell Swing.';

  @override
  String get desc_kettlesquat_ex => 'Kettlebell Squat.';

  @override
  String get desc_clamshell_ex =>
      'Seitenlage, Knie gebeugt. Knie öffnen (Muschel).';

  @override
  String get desc_clamshellband_ex => 'Muschel mit Band.';

  @override
  String get desc_chintuckseated_ex => 'Sitzen. Kinn rein.';

  @override
  String get desc_chintuckplank_ex => 'Im Plank. Kinn rein.';

  @override
  String get desc_shortfoot_ex =>
      'Fuß am Boden. Zehen und Ferse annähern ohne Krallen.';

  @override
  String get desc_footsciss_ex => 'Großen Zeh heben / Andere Zehen heben.';

  @override
  String get desc_flatfootexercisebandgrab_ex => 'Band mit großem Zeh greifen.';

  @override
  String get desc_flatfootexercisebandrockpaperscissors_ex =>
      'Zehen gegen Band heben.';

  @override
  String get desc_flatfootexercisetowelgrab_ex => 'Handtuch mit Zehen greifen.';

  @override
  String get desc_onelegflatfootshortfoot_ex =>
      'Einbeinstand. Kurzer Fuß Übung machen.';

  @override
  String get desc_plank_ex => 'Klassischer Plank.';

  @override
  String get desc_plankhalf_ex => 'Plank auf Knien.';

  @override
  String get desc_plankhalfkneebent_ex => 'Plank Knie gebeugt.';

  @override
  String get desc_hamstringstretchfigure4_st =>
      'Dehnung Rückseite in 4er-Form.';

  @override
  String get desc_hamstringstretchtowel_st =>
      'Rückenlage, gestrecktes Bein mit Handtuch ziehen.';

  @override
  String get desc_hamstringstandingkneeflexion_ex =>
      'Stehen, hinteres Knie mit Band beugen.';

  @override
  String get desc_hamstringpronekneeflexion_ex =>
      'Bauchlage, Knie mit Band beugen.';

  @override
  String get desc_supinelumbarkneepull_ex => 'Rückenlage, Knie zur Brust.';

  @override
  String get desc_lumbarextensionhandwalk_ex => 'Bauchlage. Mit Händen laufen.';

  @override
  String get desc_lumbarextensionsphinx_ex => 'Sphinx-Pose.';

  @override
  String get desc_lumbarextensionchin_ex => 'Bauchlage, Hände unter Kinn.';

  @override
  String get desc_lumbarextensionelbowextension_ex => 'Kobra (Arme gestreckt).';

  @override
  String get desc_rotatorcuff90abductionexternalrotation_ex =>
      'Außenrotation Schulter Arm 90°.';

  @override
  String get desc_rotatorcuff90abductioninternalrotation_ex =>
      'Innenrotation Schulter Arm 90°.';

  @override
  String get desc_rotatorcuffexternalrotation_ex =>
      'Außenrotation Schulter Ellbogen am Körper.';

  @override
  String get desc_rotatorcuffinternalrotation_ex =>
      'Innenrotation Schulter Ellbogen am Körper.';

  @override
  String get desc_rotatorcuffserratusinfraspinatus_ex =>
      'Armbewegungen mit Band (Serratus/Infra).';

  @override
  String get desc_suboccipitalreleasefinger_rel =>
      'Massage Schädelbasis mit Fingern.';

  @override
  String get desc_suboccipitalreleasefoamroller_rel =>
      'Massage Schädelbasis mit Rolle.';

  @override
  String get desc_scm_st => 'Dehnung Halsmuskel (SCM).';

  @override
  String get desc_thoracicmobilityflexion_ex =>
      'Sitzen, Rücken runden Arme vor.';

  @override
  String get desc_thoracicmobilityelbowflexionextension_ex =>
      'Sitzen, Hände hinter Kopf. Auf/Zu.';

  @override
  String get desc_thoracicmobilityarmextensionextension_ex =>
      'Sitzen, Arme und Brust öffnen.';

  @override
  String get desc_foamthoracicext_ex => 'Rückenstreckung auf Rolle.';

  @override
  String get desc_thoracicrotationquadruped_ex =>
      'Vierfüßler, Hand hinter Kopf. Drehen.';

  @override
  String get desc_thoracicmoseatopen_ex =>
      'Sitzen, einen Arm nach hinten öffnen.';

  @override
  String get desc_thoracicmoseatarmopen_ex => 'Sitzen Arme vor. Rumpf drehen.';

  @override
  String get desc_thoracicmoseated_ex =>
      'Sitzen Hände hinter Kopf. Rumpf drehen.';

  @override
  String get desc_thoracicrotarmopenquadruped_ex =>
      'Vierfüßler. Arm zur Decke heben.';

  @override
  String get desc_thoracicrotationfoamroller_ex =>
      'Seitenlage, Knie auf Rolle. Arm öffnen.';

  @override
  String get desc_hiphingeballpushup_ex => 'Sitzen auf Ball. Vorbeugen.';

  @override
  String get desc_hiphingefoamroller_ex =>
      'Stehen mit Rolle. Vorbeugen (Hüftscharnier).';

  @override
  String get desc_golflungetrunkrotation_ex =>
      'Ausfallschritt mit Hantel. Rumpfdrehung.';

  @override
  String get desc_golfbandtrunkrotation_ex =>
      'Ausfallschritt mit Band. Rumpfdrehung.';

  @override
  String get desc_golfholdingbandtrunkrotation_ex =>
      'Stehen mit Band. Rumpfdrehung.';

  @override
  String get desc_golfswing_ex => 'Golfschwung mit Band.';

  @override
  String get desc_golfforwardmoveswing_ex => 'Schwung mit Schritt vor.';

  @override
  String get desc_golfsidemovetrunkrotation_ex =>
      'Seitschritt und Rumpfdrehung.';

  @override
  String get desc_golfstatictrunkrotation_ex => 'Statische Rumpfdrehung.';

  @override
  String get desc_golftrunkrotationstabilization_ex =>
      'Brücke auf Ball mit Armdrehung.';

  @override
  String get desc_golftrunkstabilization_ex =>
      'Brücke auf Ball Arme gestreckt.';

  @override
  String get desc_golffoamrollertrunkrotation_ex =>
      'Ausfallschritt mit Rolle. Rumpfdrehung.';

  @override
  String get desc_lungejack_ex => 'Ausfallschritt-Sprung mit Klatschen.';

  @override
  String get desc_mountainclimber_ex => 'Mountain Climber.';

  @override
  String get desc_torsotwist_ex => 'Rumpfdrehung im Stehen.';

  @override
  String get desc_bicyclecrunch_ex => 'Fahrrad-Crunches.';

  @override
  String get desc_skaterhops_ex => 'Schlittschuh-Sprünge.';

  @override
  String get desc_stancejack_ex => 'Sprung breit Boden berühren.';

  @override
  String get desc_slowburpee_ex => 'Langsamer Burpee.';

  @override
  String get desc_sidelegraise_ex => 'Seitliches Beinheben im Stehen.';

  @override
  String get desc_jumpingjack_ex => 'Hampelmann (Jumping Jack).';

  @override
  String get desc_walkinginplace_ex => 'Marschieren am Platz.';

  @override
  String get desc_jumpinplace_ex => 'Hüpfen am Platz.';

  @override
  String get desc_jumpfrontarm_ex => 'Hüpfen Arme vor.';

  @override
  String get desc_fastfeet_ex => 'Schnelle Füße.';

  @override
  String get desc_flyjack_ex => 'Hüpfen Arme auf (Fly Jack).';

  @override
  String get desc_plankleglift_ex => 'Plank mit Beinheben.';

  @override
  String get desc_highkneejack_ex => 'Hohe Knie mit Klatschen.';

  @override
  String get desc_restcardiorunning_ex =>
      'Lockeres Laufen am Platz (Aktive Pause).';

  @override
  String get desc_crossovertoetouch_ex => 'Gekreuztes Zehenberühren.';

  @override
  String get desc_trunkkick_ex => 'Hoher Rumpf-Kick.';

  @override
  String get desc_trunkflex_ex => 'Seitliche Rumpfbeuge.';

  @override
  String get cat_core => 'Rumpfstabilität';

  @override
  String get cat_chin_tuck => 'Kinn einziehen';

  @override
  String get cat_neck => 'Halsübungen';

  @override
  String get cat_chest_stretch => 'Brustdehnung';

  @override
  String get cat_thoracic_mobility => 'Brustwirbel-Mobilität';

  @override
  String get cat_shoulder_stability => 'Schulterstabilität';

  @override
  String get cat_band_pull => 'Bandziehen';

  @override
  String get cat_lumbar_flexion => 'Lendenbeugung';

  @override
  String get cat_lumbar_extension => 'Lendenstreckung';

  @override
  String get cat_lower_body_stretch => 'Unterkörperdehnung';

  @override
  String get cat_hip_flexion => 'Hüftbeugung';

  @override
  String get cat_hip_adduction => 'Hüftadduktion';

  @override
  String get cat_quadriceps => 'Oberschenkel vorne';

  @override
  String get cat_iliopsoas => 'Hüftbeuger';

  @override
  String get cat_gluteus_maximus => 'Großer Gesäßmuskel';

  @override
  String get cat_gluteus_medius => 'Mittlerer Gesäßmuskel';

  @override
  String get cat_ankle_foot => 'Knöchel/Fuß';

  @override
  String get cat_flat_foot => 'Plattfuß';

  @override
  String get cat_quadruped => 'Vierfüßler';

  @override
  String get cat_bridge => 'Brücke';

  @override
  String get cat_clamshell => 'Muschel';

  @override
  String get cat_plank => 'Plank';

  @override
  String get cat_lunge => 'Ausfallschritt';

  @override
  String get cat_squat => 'Kniebeuge';

  @override
  String get cat_deadlift => 'Kreuzheben';

  @override
  String get cat_hip_hinge => 'Hüftscharnier';

  @override
  String get cat_monster_walk => 'Monster Walk';

  @override
  String get cat_kettlebell => 'Kettlebell';

  @override
  String get cat_wall_exercise => 'Wandübungen';

  @override
  String get cat_diet_short_term => 'Kurzzeitdiät';

  @override
  String get ex_hip_hinge_foamroller => 'Hüftscharnier (Rolle)';

  @override
  String get ex_hip_hinge_ball_pushup => 'Hüftscharnier (Ball)';

  @override
  String get ex_kettlebell_swing => 'Kettlebell Swing';

  @override
  String get ex_deadlift_single_leg => 'Einbein-Kreuzheben';

  @override
  String get ex_deadlift_wall_single_leg => 'Einbein-Kreuzheben (Wand)';

  @override
  String get ex_deadlift_single_leg_fixed => 'Einbein-Kreuzheben (Fix)';

  @override
  String get ex_thoracic_rot_quadruped => 'BWS-Rotation (Vierfüßler)';

  @override
  String get ex_thoracic_rot_arm_open_quad => 'BWS-Rot Arm offen';

  @override
  String get ex_thoracic_rot_foamroller => 'BWS-Rot (Rolle)';

  @override
  String get ex_thoracic_rot_seated => 'BWS-Rot (Sitzend)';

  @override
  String get ex_thoracic_rot_seat_open => 'BWS-Rot (Sitzend offen)';

  @override
  String get ex_thoracic_rot_seat_arm_open => 'BWS-Rot Arm offen';

  @override
  String get ex_foam_thoracic_ext => 'BWS-Ext (Rolle)';

  @override
  String get ex_thoracic_mobility_flex => 'BWS-Mobilität (Flex)';

  @override
  String get ex_thoracic_mobility_elbow_flex_ext => 'BWS-Mobilität (Ellbogen)';

  @override
  String get ex_thoracic_mobility_arm_ext_ext => 'BWS-Mobilität (Arm)';

  @override
  String get ex_band_pull_trunk_ext => 'Bandzug (Rumpf Ext)';

  @override
  String get ex_cat_camel => 'Katze-Kuh';

  @override
  String get ex_supine_lumbar_knee_pull => 'Lendenflex (Kniezug)';

  @override
  String get ex_pelvic_posterior_tilt => 'Beckenkippung Rück';

  @override
  String get ex_trunk_flex => 'Rumpfbeuge Seit';

  @override
  String get ex_crossover_toe_touch => 'Kreuz-Zehenberühren';

  @override
  String get ex_foot_muscle_massage => 'Fußmassage';

  @override
  String get ex_short_foot => 'Kurzer Fuß';

  @override
  String get ex_one_leg_short_foot => 'Einbein Kurzer Fuß';

  @override
  String get ex_ankle_inversion_seated_band => 'Knöchel inv (Sitzend Band)';

  @override
  String get ex_towel_grab => 'Handtuch greifen';

  @override
  String get ex_band_grab => 'Band greifen';

  @override
  String get ex_foot_rock_paper_scissors => 'Fuß Schere-Stein-Papier';

  @override
  String get ex_band_foot_rock_paper_scissors => 'SSP Fuß (Band)';

  @override
  String get ex_clamshell => 'Muschel';

  @override
  String get ex_clamshell_band => 'Muschel (Band)';

  @override
  String get ex_gmed_knee_flex_leg_up => 'Glute Med Knie gebeugt';

  @override
  String get ex_gmed_band_flex_leg_up => 'Glute Med gebeugt (Band)';

  @override
  String get ex_kettlebell_squat => 'Kettlebell Squat';

  @override
  String get ex_iliopsoas_standing_band_pull => 'Psoas Zug Stehend';

  @override
  String get ex_iliopsoas_kettlebell_lift => 'Psoas Lift Kettlebell';

  @override
  String get ex_iliopsoas_supine_leg_raise => 'Beinheben Liegend';

  @override
  String get ex_iliopsoas_seated_band_pull => 'Psoas Zug Sitzend';

  @override
  String get ex_iliopsoas_seated_abd_band_pull => 'Psoas Zug Sitzend Abd';

  @override
  String get ex_foam_hip_flex_knee_flex => 'Rolle Hüftflex (Knie geb)';

  @override
  String get ex_foam_hip_flex_knee_ext => 'Rolle Hüftflex (Knie str)';

  @override
  String get ex_squat => 'Kniebeuge';

  @override
  String get ex_wide_squat => 'Breite Kniebeuge';

  @override
  String get ex_mini_squat => 'Mini Kniebeuge';

  @override
  String get ex_sumo_squat => 'Sumo Kniebeuge';

  @override
  String get ex_dumbbell_squat => 'Hantel Kniebeuge';

  @override
  String get ex_ball_squat => 'Ball Kniebeuge';

  @override
  String get ex_squat_one_leg_fixed_quad => 'Einbein Kniebeuge (Quad)';

  @override
  String get ex_squat_one_leg_fixed_glute => 'Einbein Kniebeuge (Glute)';

  @override
  String get ex_lumbar_ext_sphinx => 'Lenden Ext (Sphinx)';

  @override
  String get ex_lumbar_ext_elbow_ext => 'Lenden Ext (Ellbogen)';

  @override
  String get ex_lumbar_ext_hand_walk => 'Lenden Ext (Handlauf)';

  @override
  String get ex_lumbar_ext_chin => 'Lenden Ext (Kinn)';

  @override
  String get ex_superman => 'Superman';

  @override
  String get ex_superman_one_leg => 'Superman (Einbein)';

  @override
  String get ex_bird_dog => 'Bird Dog';

  @override
  String get ex_pelvic_anterior_tilt => 'Beckenkippung Vor';

  @override
  String get ex_plank => 'Plank';

  @override
  String get ex_plank_half => 'Halbe Plank';

  @override
  String get ex_plank_half_knee_bent => 'Halbe Plank Knie';

  @override
  String get ex_side_plank => 'Side Plank';

  @override
  String get ex_side_plank_knee_bent_half => 'Side Plank Knie';

  @override
  String get ex_side_plank_knee_ext_half => 'Side Plank Bein';

  @override
  String get ex_side_plank_knee_ext_arm_ext => 'Side Plank Arm hoch';

  @override
  String get ex_bridge => 'Brücke';

  @override
  String get ex_bridge_one_leg => 'Einbein Brücke';

  @override
  String get ex_bridge_band => 'Brücke (Band)';

  @override
  String get ex_bridge_ball => 'Brücke (Ball)';

  @override
  String get ex_hip_adductor_bridge_ball => 'Adduktor Brücke (Ball)';

  @override
  String get ex_gmed_bridge => 'Glute Med Brücke';

  @override
  String get ex_bridge_knee_ext => 'Brücke Knie Ext';

  @override
  String get ex_bridge_knee_ext_hold => 'Brücke Knie Ext (Halt)';

  @override
  String get ex_bridge_knee_ext_circle => 'Brücke Knie Ext (Kreis)';

  @override
  String get ex_wall_slide => 'Wandgleiten';

  @override
  String get ex_wall_arm_elev => 'Wand Armheben';

  @override
  String get ex_wall_arm_elev_chin_in => 'Wand Armheben (Kinn)';

  @override
  String get ex_wall_arm_elev_head_rot => 'Wand Armheben (Kopf)';

  @override
  String get ex_wall_head_rot => 'Wand Kopfrot';

  @override
  String get ex_gmed_wall => 'Glute Med Wand';

  @override
  String get ex_calf_stretch_wall => 'Waden Stretch Wand';

  @override
  String get ex_achilles_stretch_wall => 'Achilles Stretch Wand';

  @override
  String get ex_chest_stretch_wall => 'Brust Stretch Wand';

  @override
  String get ex_band_pull_apart => 'Band auseinander';

  @override
  String get ex_band_pull_standing_row_1 => 'Rudern Stehend 1';

  @override
  String get ex_band_pull_standing_row_2 => 'Rudern Stehend 2';

  @override
  String get ex_band_face_pull => 'Face Pull';

  @override
  String get ex_band_pull_trunk_rot => 'Bandzug Rumpfrot';

  @override
  String get ex_band_pull_quadruped => 'Bandzug Vierfüßler';

  @override
  String get ex_ankle_eversion_seated_band => 'Knöchel Eversion (Sitz)';

  @override
  String get ex_ankle_mobility_writing => 'Knöchel Mobilität (Schreiben)';

  @override
  String get ex_ankle_mobility_band_lunge => 'Knöchel Mobilität (Lunge)';

  @override
  String get ex_ankle_mobility_standing_dorsi_band => 'Stehend Dorsal (Band)';

  @override
  String get ex_ankle_mobility_plantar_band => 'Plantarflexion (Band)';

  @override
  String get ex_in_calf_raise => 'Wadenheben Innen';

  @override
  String get ex_e_calf_raise_ev => 'Wadenheben Außen';

  @override
  String get ex_calf_stretch_knee_flex => 'Waden Stretch (Gebeugt)';

  @override
  String get ex_calf_raise => 'Wadenheben';

  @override
  String get ex_heel_raise_ball => 'Fersenheben (Ball)';

  @override
  String get ex_knee_flex_calf_raise => 'Wadenheben Knie gebeugt';

  @override
  String get ex_monster_walk_side => 'Monster Walk Seit';

  @override
  String get ex_monster_walk_forward => 'Monster Walk Vor';

  @override
  String get ex_monster_walk_stationary_forward => 'Monster Walk Stand';

  @override
  String get ex_neck_iso_lateral => 'Iso Hals Lateral';

  @override
  String get ex_neck_iso_extension => 'Iso Hals Extension';

  @override
  String get ex_neck_iso_rotation => 'Iso Hals Rotation';

  @override
  String get ex_neck_ext_range => 'Range Ext Hals';

  @override
  String get ex_neck_rot_range => 'Range Rot Hals';

  @override
  String get ex_suboccipital_rel_finger => 'Kranio Release (Finger)';

  @override
  String get ex_suboccipital_rel_foamroller => 'Kranio Release (Rolle)';

  @override
  String get ex_scm_stretch => 'SCM Stretch';

  @override
  String get ex_levator_scap_stretch => 'Levator Scap Stretch';

  @override
  String get ex_upper_trap_stretch_front => 'Trapez Stretch (Vorne)';

  @override
  String get ex_upper_trap_stretch_side => 'Trapez Stretch (Seite)';

  @override
  String get ex_mid_scalene_stretch => 'Skalenus Mitte Stretch';

  @override
  String get ex_post_scalene_stretch => 'Skalenus Hinten Stretch';

  @override
  String get ex_ant_scalene_stretch => 'Skalenus Vorne Stretch';

  @override
  String get ex_neck_stretch_arm_open => 'Hals Stretch Arm offen';

  @override
  String get ex_neck_traction_occiput => 'Hals Traktion (Kopf)';

  @override
  String get ex_neck_traction_chin => 'Hals Traktion (Kinn)';

  @override
  String get ex_mini_lunge => 'Mini Ausfallschritt';

  @override
  String get ex_forward_lunge => 'Ausfallschritt Vor';

  @override
  String get ex_reverse_lunge => 'Ausfallschritt Rück';

  @override
  String get ex_side_lunge => 'Ausfallschritt Seit';

  @override
  String get ex_oblique_lunge => 'Ausfallschritt Schräg';

  @override
  String get ex_lunge_twist_forward => 'Lunge Twist Vor';

  @override
  String get ex_lunge_twist_backward => 'Lunge Twist Rück';

  @override
  String get ex_chest_stretch_lunge => 'Brust Stretch Lunge';

  @override
  String get ex_glute_max_frog_lift => 'Glute Max Frosch Lift';

  @override
  String get ex_prone_leg_raise => 'Beinheben Bauchlage';

  @override
  String get ex_glute_max_df_knee_flex_lift => 'Glute Max Lift (DF/Flex)';

  @override
  String get ex_glute_max_df_knee_ext_lift => 'Glute Max Lift (DF/Ext)';

  @override
  String get ex_glute_max_pf_knee_flex_lift => 'Glute Max Lift (PF/Flex)';

  @override
  String get ex_glute_max_pf_knee_ext_lift => 'Glute Max Lift (PF/Ext)';

  @override
  String get ex_glute_max_stand_lift => 'Glute Max Lift Stehend';

  @override
  String get ex_quad_forward => 'Vierfüßler Vor';

  @override
  String get ex_quad_backward => 'Vierfüßler Rück';

  @override
  String get ex_scap_mo_quad_backward => 'Schulter Mobilität Rück';

  @override
  String get ex_quadruped_chin => 'Vierfüßler Kinn';

  @override
  String get ex_quadruped_head_rot => 'Vierfüßler Kopf Rot';

  @override
  String get ex_lat_stretch_quad => 'Lat Stretch (4-Füßler)';

  @override
  String get ex_rhomboid_stretch_quad => 'Rhomboideen Stretch';

  @override
  String get ex_cervical_retraction => 'Hals Retraktion';

  @override
  String get ex_supine_chin => 'Kinn Liegend';

  @override
  String get ex_chin_tuck_seated => 'Kinn Sitzend';

  @override
  String get ex_chin_side_lying => 'Kinn Seitlage';

  @override
  String get ex_chin_tuck_plank => 'Kinn Plank';

  @override
  String get ex_supine_chin_elev => 'Kinn Lift Liegend';

  @override
  String get ex_supine_head_elev_chin => 'Kopf Lift Kinn';

  @override
  String get ex_deadbug_core => 'Deadbug Core Fokus';

  @override
  String get ex_ball_deadbug => 'Ball Deadbug';

  @override
  String get ex_deadbug => 'Deadbug';

  @override
  String get ex_bicycle_crunch => 'Fahrrad Crunch';

  @override
  String get ex_adductor_frog_stretch => 'Adduktor Frosch Stretch';

  @override
  String get ex_adductor_backward_stretch => 'Adduktor Rück Stretch';

  @override
  String get ex_hip_adductor_side_plank_1 => 'Adduktor Side Plank 1';

  @override
  String get ex_hip_adductor_side_plank_2 => 'Adduktor Side Plank 2';

  @override
  String get ex_hip_adductor_side_leg_raise => 'Adduktor Side Leg Raise';

  @override
  String get ex_foam_hip_adduct_frog => 'Rolle Adduktor Frosch';

  @override
  String get ex_hip_flexor_stretch => 'Hüftbeuger Stretch';

  @override
  String get ex_foam_hip_flex_stretch => 'Rolle Hüftflex Stretch';

  @override
  String get ex_foam_hip_rf_stretch => 'Rolle Quad Stretch';

  @override
  String get ex_chest_stretch_arm_lunge => 'Brust Stretch Arm Lunge';

  @override
  String get ex_piriformis_stretch => 'Piriformis Stretch';

  @override
  String get ex_foam_hip_relax => 'Rolle Hüfte Relax';

  @override
  String get ex_hamstring_stretch_figure4 => 'Hamstring Stretch 4er';

  @override
  String get ex_hamstring_stretch_towel => 'Hamstring Stretch Tuch';

  @override
  String get ex_tfl_stretch => 'TFL Stretch';

  @override
  String get ex_tfl_roll_release => 'TFL Roll Massage';

  @override
  String get ex_calf_stretch_towel => 'Waden Stretch Tuch';

  @override
  String get ex_calf_stretch_stairs => 'Waden Stretch Treppe';

  @override
  String get ex_towel_knee_ext_hold => 'Tuch Knie Ext Halt';

  @override
  String get ex_foam_knee_ext_hold => 'Rolle Knie Ext Halt';

  @override
  String get ex_sit_knee_up_down => 'Sitzend Knie Auf Ab';

  @override
  String get ex_sit_knee_ext => 'Sitzend Knie Ext';

  @override
  String get ex_sit_knee_ext_band => 'Sitzend Knie Ext (Band)';

  @override
  String get ex_side_leg_raise => 'Beinheben Seitlich';

  @override
  String get ex_gmed_knee_ext_leg_up => 'Beinheben Gestreckt';

  @override
  String get ex_gmed_band_ext_leg_up => 'Beinheben Gestreckt (Band)';

  @override
  String get ex_gmed_band_stand => 'Glute Med Stehend (Band)';

  @override
  String get ex_rotator_ext_rot => 'Rotatorenmanschette Ext';

  @override
  String get ex_rotator_int_rot => 'Rotatorenmanschette Int';

  @override
  String get ex_rotator_90abd_ext_rot => 'Rotator 90 Abd Ext';

  @override
  String get ex_rotator_90abd_int_rot => 'Rotator 90 Abd Int';

  @override
  String get ex_rotator_serratus_infra => 'Rotator Serratus/Infra';

  @override
  String get ex_scap_stabil_90t => 'Scap Stabil 90T';

  @override
  String get ex_scap_stabil_90w => 'Scap Stabil 90W';

  @override
  String get ex_scap_stabil_ut_inhibit => 'Scap Stabil UT Relax';

  @override
  String get ex_scap_stabil_ut_active => 'Scap Stabil UT Aktiv';

  @override
  String get ex_scap_retraction => 'Scap Retraktion';

  @override
  String get ex_serratus_push_plus_elbow => 'Push Plus Ellbogen';

  @override
  String get ex_serratus_push_plus => 'Push Plus';

  @override
  String get ex_serratus_supine_push_plus_band => 'Liegend Push Plus (Band)';

  @override
  String get ex_serratus_supine_push_plus => 'Liegend Push Plus';

  @override
  String get ex_serratus_stand_push_plus_band => 'Stehend Push Plus (Band)';

  @override
  String get ex_prone_ii => 'Prono II';

  @override
  String get ex_prone_t => 'Prono T';

  @override
  String get ex_prone_w => 'Prono W';

  @override
  String get ex_prone_y => 'Prono Y';

  @override
  String get ex_shoulder_mo_flex => 'Schulter Mobilität Flex';

  @override
  String get ex_shoulder_mo_abd => 'Schulter Mobilität Abd';

  @override
  String get ex_shoulder_mo_ir => 'Schulter Mobilität IR';

  @override
  String get ex_shoulder_mo_ext => 'Schulter Mobilität Ext';

  @override
  String get ex_walking_in_place => 'Gehen am Platz';

  @override
  String get ex_jump_in_place => 'Springen am Platz';

  @override
  String get ex_jump_front_arm => 'Sprung Arme Vor';

  @override
  String get ex_slow_burpee => 'Langsamer Burpee';

  @override
  String get ex_fly_jack => 'Fly Jack';

  @override
  String get ex_mountain_climber => 'Mountain Climber';

  @override
  String get ex_high_knee_jack => 'High Knee Jack';

  @override
  String get ex_fast_feet => 'Fast Feet';

  @override
  String get ex_jumping_jack => 'Hampelmann';

  @override
  String get ex_plank_leg_lift => 'Plank Beinheben';

  @override
  String get ex_plank_full => 'Full Plank';

  @override
  String get ex_lunge_jack => 'Lunge Jack';

  @override
  String get ex_skater_hops => 'Skater Hops';

  @override
  String get ex_trunk_kick => 'Rumpf Kick';

  @override
  String get ex_stance_jack => 'Stance Jack';

  @override
  String get ex_torso_twist => 'Rumpfdrehung';

  @override
  String get ex_torso_stretch => 'Rumpfstreckung';

  @override
  String get ex_hip_stretch => 'Hüftstreckung';

  @override
  String get ex_hamstring_stretch => 'Hamstringstreckung';

  @override
  String get ex_neck_stretch => 'Halsstreckung';

  @override
  String get ex_golf_lunge_trunk_rot => 'Golf Lunge Rumpf Rot';

  @override
  String get ex_golf_band_trunk_rot => 'Golf Band Rumpf Rot';

  @override
  String get ex_golf_holding_band_trunk_rot => 'Golf Halt Band Rot';

  @override
  String get ex_golf_swing => 'Golfschwung';

  @override
  String get ex_golf_fwd_move_trunk_rot => 'Golf Vor Move Rot';

  @override
  String get ex_golf_fwd_move_swing => 'Golf Vor Move Swing';

  @override
  String get ex_golf_side_move_trunk_rot => 'Golf Seit Move Rot';

  @override
  String get ex_golf_static_trunk_rot => 'Golf Statisch Rumpf Rot';

  @override
  String get ex_golf_trunk_rot_stabil => 'Golf Rumpf Rot Stabil';

  @override
  String get ex_golf_trunk_stabil => 'Golf Rumpf Stabil';

  @override
  String get ex_golf_foam_trunk_rot => 'Golf Rolle Rumpf Rot';

  @override
  String get ex_supine_head_rot => 'Liegend Kopf Rot';

  @override
  String get ex_supine_ele_chin_rot => 'Liegend Kinn Hoch Rot';

  @override
  String get ex_vmo_strengthen => 'VMO Stärken';

  @override
  String get ex_ankle_mobility_seated_dorsi_band => 'Sitzend Dorsal (Band)';

  @override
  String get ex_foam_hip_circle => 'Hüftkreis (Rolle)';

  @override
  String get ex_foam_hip_one_circle => 'Einbein Hüftkreis (Rolle)';

  @override
  String get ex_heel_goblet_squat => 'Fersen Hoch Goblet Squat';

  @override
  String get ex_calf_stretch_band_pull => 'Waden Stretch (Band Zug)';

  @override
  String get ex_band_foot_rock_paper_scissors_alt => 'Band Fuß SSP (Alt)';

  @override
  String get ex_hamstring_stand_knee_flex => 'Hamstring Stehend Knie Flex';

  @override
  String get ex_hamstring_prone_knee_flex => 'Hamstring Prono Knie Flex';

  @override
  String get ex_rest_cardio_running => 'Pause Cardio (Laufen)';

  @override
  String get ex_jump_soft_landing => 'Sprung Weich Landen';

  @override
  String get ex_ces => 'Übungen gegen Flachnacken';

  @override
  String get ex_cfs => 'Übungen gegen Vorkopfhaltung';

  @override
  String get ex_tes => 'Übungen gegen Flachrücken';

  @override
  String get ex_tfs => 'Übungen gegen Rundrücken';

  @override
  String get ex_les => 'Übungen gegen Hohlkreuz';

  @override
  String get ex_lfs => 'Übungen gegen Flachrücken (Lenden)';

  @override
  String get ex_pat => 'Übungen bei Beckenkippung vor';

  @override
  String get ex_ppt => 'Übungen bei Beckenkippung zurück';

  @override
  String get ex_hadds => 'Übungen für Hüftadduktion';

  @override
  String get ex_habds => 'Übungen für Hüftabduktion';

  @override
  String get ex_kval => 'Übungen gegen X-Beine';

  @override
  String get ex_kvar => 'Übungen gegen O-Beine';

  @override
  String get ex_ps => 'Übungen gegen Plattfüße';

  @override
  String get ex_ss => 'Übungen gegen Hohlfüße';

  @override
  String get dateLabel => 'Datum';

  @override
  String get value => 'Wert';

  @override
  String get diagnosisName => 'Analysename';

  @override
  String get pdfGenerating => 'Erstelle PDF-Bericht...';

  @override
  String get viewCustomExercise => 'Empfohlene Übungen ansehen';

  @override
  String get m_biceps_femoris_short => 'Biceps femoris (kurzer Kopf)';

  @override
  String get m_tfl => 'TFL (Schenkelbindenspanner)';

  @override
  String get m_lat_gastrocnemius => 'Gastrocnemius lateral';

  @override
  String get m_soleus => 'Schollenmuskel';

  @override
  String get m_gluteus_med_max => 'Gluteus medius/maximus';

  @override
  String get m_medial_hamstring => 'Mediale Hamstrings';

  @override
  String get m_gracilis => 'Gracilis';

  @override
  String get m_sartorius => 'Schneidermuskel';

  @override
  String get m_popliteus => 'Kniekehlenmuskel';

  @override
  String get m_biceps_femoris => 'Biceps femoris';

  @override
  String get m_peroneal => 'Wadenbeinmuskeln';

  @override
  String get m_gluteus_medius => 'Gluteus medius';

  @override
  String get m_tibialis_ant_post => 'Tibialis anterior/posterior';

  @override
  String get m_adductor => 'Adduktoren';

  @override
  String get m_vastus_lateralis => 'Vastus lateralis';

  @override
  String get m_gluteus_maximus => 'Gluteus maximus';

  @override
  String get m_vmo => 'VMO (Vastus medialis)';

  @override
  String get m_gluteus_minimus => 'Gluteus minimus';

  @override
  String get m_piriformis => 'Piriformis';

  @override
  String get m_rectus_abdominis => 'Gerader Bauchmuskel';

  @override
  String get m_ext_oblique => 'Äußerer schräger Bauchmuskel';

  @override
  String get m_hip_flexor => 'Hüftbeuger';

  @override
  String get m_gastrocnemius => 'Gastrocnemius';

  @override
  String get m_core_stabilizers => 'Tiefe Rumpfstabilisatoren';

  @override
  String get m_erector_spinae => 'Rückenstrecker';

  @override
  String get m_hamstrings => 'Hamstrings';

  @override
  String get m_latissimus_dorsi => 'Breiter Rückenmuskel';

  @override
  String get m_teres_major => 'Großer Rundmuskel';

  @override
  String get m_pectoralis => 'Brustmuskeln';

  @override
  String get m_mid_low_trapezius => 'Trapez Mitte/Unten';

  @override
  String get m_rhomboids => 'Rhomboideen';

  @override
  String get m_rotator_cuff => 'Rotatorenmanschette';

  @override
  String get m_ant_tibialis => 'Vorderer Schienbeinmuskel';

  @override
  String get ex_golf_xfactor => 'X-Faktor Übung';

  @override
  String get ex_golf_thoracic => 'BWS-Mobilität (Drehung)';

  @override
  String get ex_golf_pelvic => 'Beckenrotations-Übung';

  @override
  String get ex_golf_sway => 'Sway/Slide Korrektur';

  @override
  String get ex_golf_spine => 'Wirbelsäulenwinkel halten';

  @override
  String get ex_golf_head => 'Kopf/Hals Stabilisation';

  @override
  String get ex_golf_lower => 'Unterkörper Stabilisation';

  @override
  String get golfExcellentSwing => 'Exzellenter Schwung!';

  @override
  String get golfPhaseFollowThroughShort => 'Follow\nThrough';

  @override
  String get golfPhaseTakeawayShort => 'Take\nAway';

  @override
  String get golfPhaseBackswingShort => 'Back\nSwing';

  @override
  String get golfPhaseDownswingShort => 'Down\nSwing';

  @override
  String get premiumRequired => 'Premium Erforderlich';

  @override
  String get premiumContentDesc => 'Abo erforderlich für diese Funktion.';

  @override
  String get subscribeNow => 'Abonnieren & alles freischalten';

  @override
  String get restorePurchase => 'Kauf wiederherstellen';

  @override
  String get subscriptionActive => 'Du bist Premium-Nutzer.';

  @override
  String get lockedFeature => 'Gesperrt';

  @override
  String get diyExerciseCreationTitle => 'DIY Übung erstellen';

  @override
  String get exerciseTitleLabel => 'Übungstitel';

  @override
  String get exerciseTitleHint => 'Titel eingeben';

  @override
  String get exerciseDescriptionLabel => 'Beschreibung (Sprachguide)';

  @override
  String get exerciseDescriptionHint =>
      'Text eingeben, der vorgelesen wird.\nBsp: Rücken gerade halten und langsam senken.';

  @override
  String get editExerciseTitle => 'Übung bearbeiten';

  @override
  String get youtubeLinkLabel => 'YouTube Link (Optional)';

  @override
  String get loadButton => 'Laden';

  @override
  String get sttUnavailable => 'Spracherkennung nicht verfügbar.';

  @override
  String get sttPermissionError => 'Sprach-Berechtigung fehlt.';

  @override
  String get voiceInputTooltip => 'Spracheingabe';

  @override
  String get invalidYoutubeUrl => 'Ungültiger YouTube Link.';

  @override
  String get diyInputError => 'Bitte Titel eingeben und Video wählen.';

  @override
  String get diyDefaultDescription => 'Benutzerdefinierte Beschreibung';

  @override
  String get selectVideoPrompt => 'Bildschirm berühren für Video';

  @override
  String get checkResult => 'Ergebnis prüfen';

  @override
  String get retake => 'Wiederholen';

  @override
  String get photocomplete => 'Fertig';

  @override
  String get levelAligned => 'Ebene ausgerichtet';

  @override
  String get levelNotAligned => 'Nicht ausgerichtet';

  @override
  String get heightLabel => 'Größe';

  @override
  String get editLandmarks => 'Punkte bearbeiten';

  @override
  String get landmarkEditInstructions =>
      'Punkt/Text ziehen zum Anpassen.\nPad zum Bewegen/Zoomen.';

  @override
  String get selectAnalysisMode => 'Analyse-Modus';

  @override
  String get analysisModeDesc => 'Wähle Korrektur oder Schnelle Analyse.';

  @override
  String get quickAnalysis => 'Schnelle Analyse';

  @override
  String get redDotCorrection => 'Rote Punkte Korrektur';

  @override
  String get noPoseDetected => 'Keine Pose erkannt.';

  @override
  String get videoCameraAnalysisError => 'Videoanalyse Fehler';

  @override
  String get filterEye => 'Auge';

  @override
  String get filterNose => 'Nase';

  @override
  String get filterMouth => 'Mund';

  @override
  String get filterEar => 'Ohr';

  @override
  String get filterFinger => 'Finger';

  @override
  String get filterUpperBody => 'Oberkörper';

  @override
  String get filterLowerBody => 'Unterkörper';

  @override
  String get filterLeft => 'Links';

  @override
  String get filterRight => 'Rechts';

  @override
  String get asymmetry => 'Asymmetrie';

  @override
  String get isHigher => 'ist höher';

  @override
  String get savedToGallery => 'In Galerie gespeichert';

  @override
  String get descMildCFS =>
      'Kopf ist leicht vorne, belastet den Nacken. Gute Haltung und Dehnung nötig.';

  @override
  String get mild => 'Leicht';

  @override
  String get levelNotAlignedGallerySkip =>
      'Bild nicht gespeichert, da nicht waagerecht.';

  @override
  String get psisDescription => 'PSIS (Hinterer oberer Darmbeinstachel)';

  @override
  String get asisDescription => 'ASIS (Vorderer oberer Darmbeinstachel)';

  @override
  String get addPelvisPoint => 'Beckenpunkt hinzufügen';

  @override
  String touchLocationMessage(Object point) {
    return 'Berühre Ort von $point.';
  }

  @override
  String pointSetMessage(Object point) {
    return '$point gesetzt.';
  }

  @override
  String touchScreenMessage(Object point) {
    return 'Berühre $point auf dem Bildschirm.';
  }

  @override
  String get officialYoutube => 'HPE Offizielles YouTube';

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get termsConditions => 'AGB';

  @override
  String get instructionPrecaution7 =>
      '7. Achtung: NICHT Zuschneiden drücken während Punktanpassung. Positionen können sich verschieben.';

  @override
  String get actionConfirmStart => 'Bestätigen & Start';

  @override
  String get actionDoNotShowAgain => 'Nicht mehr anzeigen';

  @override
  String get postureTypeTitle => 'Ganzkörper-Haltungstyp (Seite)';

  @override
  String get typeSwayBack => 'Sway-Back-Haltung (Rücklage)';

  @override
  String get typeFlatBack => 'Flachrücken-Haltung';

  @override
  String get typeKyphosisLordosis => 'Rundrücken-Hohlkreuz-Haltung';

  @override
  String get typeMilitary => 'Militärhaltung';

  @override
  String get typeNormal => 'Normale Seitenausrichtung';

  @override
  String get descSwayBack =>
      'Das Becken ist im Verhältnis zu den Füßen nach vorne verschoben, mit abgeflachter Lendenwirbelsäule und rundem oberen Rücken.';

  @override
  String get descFlatBack =>
      'Verlust der natürlichen Lendenkrümmung (flacher unterer Rücken). Reduzierte Stoßdämpfungsfähigkeit.';

  @override
  String get descKyphosisLordosis =>
      'Übertriebene Krümmungen sowohl im oberen Rücken (Rundrücken) als auch im unteren Rücken (Hohlkreuz).';

  @override
  String get descMilitary =>
      'Brustkorb angehoben und Lendenwirbelsäule überstreckt. Hohe Muskelspannung im unteren Rücken.';

  @override
  String get upperBack => 'Oberer Rücken';

  @override
  String get waist => 'Taille';

  @override
  String get analysisStandards => 'Analysestandards';

  @override
  String get staticAnalysis => 'Statische Haltung';

  @override
  String get squatAnalysis => 'Überkopfkniebeuge';

  @override
  String get specialAnalysis => 'Spezialanalyse';

  @override
  String get standardItem => 'Punkt';

  @override
  String get standardCriteria => 'Kriterien';

  @override
  String get standardCondition => 'Zustand/Ergebnis';

  @override
  String get swayRatio => 'Schwankungsverhältnis';

  @override
  String get newVersionAvailable => 'Eine neue Version ist verfügbar';

  @override
  String get updateRequiredMessage =>
      'Um einen besseren Service zu gewährleisten,\naktualisieren Sie bitte auf die neueste Version.';

  @override
  String get goToStore => 'Zum Google Play Store';

  @override
  String get tkaNormalTitle => 'Rundrücken (Brustwirbelsäule)';

  @override
  String get llaNormalTitle => 'Hohlkreuz (Lendenwirbelsäule)';

  @override
  String get ptaNormalTitle => 'Beckenneigung';

  @override
  String get kneeAlignmentTitle => 'Knieausrichtung';

  @override
  String get ohsaHipFlexionDepth => 'Kniebeugentiefe';

  @override
  String get ohsaDepthInsufficient => 'Unzureichende Tiefe';

  @override
  String get ohsaDorsiflexionLeft => 'L Dorsalflexion Knöchel';

  @override
  String get ohsaDorsiflexionRight => 'R Dorsalflexion Knöchel';

  @override
  String get ohsaDorsiflexionNormal => 'Über 15°';

  @override
  String get ohsaMobilityLacking => 'Eingeschränkte Mobilität';

  @override
  String get ohsaKneeAlignmentLeft => 'L Knieausrichtung (vorne)';

  @override
  String get ohsaKneeAlignmentRight => 'R Knieausrichtung (vorne)';

  @override
  String get ohsaTorsoTibiaDiff => 'Torso-Schienbein-Parallel-Diff';

  @override
  String get ohsaTorsoExcessiveLean => 'Übermäßige Vorneigung';

  @override
  String get ohsaWeightShift => 'Asymmetrische Gewichtsverlagerung';

  @override
  String get ohsaWeightShiftLeft => 'Linksverschiebung';

  @override
  String get ohsaWeightShiftRight => 'Rechtsverschiebung';

  @override
  String get ohsaShoulderFlexion => 'Schulterbeugewinkel';

  @override
  String get ohsaArmsFallForward => 'Arme fallen nach vorne';

  @override
  String get under10Degrees => 'Unter 5°';

  @override
  String get ohsaDetailedMetrics => 'Detaillierte Metriken (OHSA)';

  @override
  String get statusNotMeasurable => 'k.A.';

  @override
  String get desktopServerConnected => 'Server verbunden';

  @override
  String get desktopServerDisconnected => 'Server nicht verbunden';

  @override
  String get desktopServerOn => 'Server an';

  @override
  String get desktopServerOff => 'Server aus';

  @override
  String get desktopServerGuide =>
      'Ausführen: cd server && uvicorn main:app --host 127.0.0.1 --port 8001';

  @override
  String get desktopLoadFileHint =>
      'Klicken Sie auf die Schaltfläche im rechten Panel, um eine Datei zu laden';

  @override
  String get desktopAnalyzing => 'Analyse läuft...';

  @override
  String get desktopAngleMeasurements => 'Winkelmessungen';

  @override
  String get desktopViewType => 'Ansichtstyp';

  @override
  String get desktopFront => 'Vorderseite';

  @override
  String get desktopAngle => 'Winkel';

  @override
  String get desktopValue => 'Wert';

  @override
  String get desktopHowToUse => 'Anleitung';

  @override
  String get desktopHowToUseStep1 => '1. Bilddatei auswählen (rechtes Panel)';

  @override
  String get desktopHowToUseStep2 =>
      '2. Klicken Sie auf \'Analyse starten\' zur Poseerkennung';

  @override
  String get desktopHowToUseStep3 =>
      '3. Ziehen Sie die Markierungen zur Korrektur';

  @override
  String get desktopHowToUseStep4 =>
      '4. Winkel werden in Echtzeit neu berechnet';

  @override
  String get ok => 'OK';

  @override
  String get keyframeGenerationFailed => 'Keyframe Generation Warning';

  @override
  String get keyframeGenerationFailedMessage =>
      'Some keyframe images could not be generated properly.';

  @override
  String get licenseLoginButton => 'Anmelden';

  @override
  String get licenseSignupButton => 'Registrieren';

  @override
  String get licenseName => 'Name';

  @override
  String get licenseEmail => 'E-Mail';

  @override
  String get licensePassword => 'Passwort';

  @override
  String get licenseConfirmPassword => 'Passwort bestätigen';

  @override
  String get licenseNameRequired => 'Bitte geben Sie Ihren Namen ein.';

  @override
  String get licenseEmailRequired => 'Bitte geben Sie Ihre E-Mail ein.';

  @override
  String get licenseEmailInvalid => 'Bitte geben Sie eine gültige E-Mail ein.';

  @override
  String get licensePasswordRequired => 'Bitte geben Sie Ihr Passwort ein.';

  @override
  String get licensePasswordTooShort =>
      'Das Passwort muss mindestens 6 Zeichen lang sein.';

  @override
  String get licensePasswordMismatch => 'Die Passwörter stimmen nicht überein.';

  @override
  String get licenseNoAccount => 'Kein Konto?';

  @override
  String get licenseHasAccount => 'Bereits ein Konto?';

  @override
  String get licenseForgotPassword => 'Passwort vergessen?';

  @override
  String get licenseResetDescription =>
      'Geben Sie Ihre E-Mail ein und wir senden Ihnen einen Link zum Zurücksetzen.';

  @override
  String get licenseResetButton => 'Link senden';

  @override
  String get licenseResetSent =>
      'E-Mail zum Zurücksetzen des Passworts wurde gesendet.';

  @override
  String get licenseInvalidCredentials => 'E-Mail oder Passwort ist falsch.';

  @override
  String get licenseEmailExists => 'Diese E-Mail ist bereits registriert.';

  @override
  String get licenseNetworkError =>
      'Bitte überprüfen Sie Ihre Netzwerkverbindung.';

  @override
  String get licenseAccountDisabled =>
      'Konto deaktiviert. Bitte kontaktieren Sie den Support.';

  @override
  String get licenseServerError =>
      'Serverfehler. Bitte versuchen Sie es später erneut.';

  @override
  String get licenseUnknownError => 'Ein unbekannter Fehler ist aufgetreten.';

  @override
  String get licenseTrialActive => 'Kostenlose Testversion';

  @override
  String get licenseActive => 'Lizenz aktiv';

  @override
  String get licenseDaysLeft => ' Tage übrig';

  @override
  String get licensePlan => 'Plan';

  @override
  String get licenseManage => 'Abonnement verwalten';

  @override
  String get licenseLogout => 'Abmelden';

  @override
  String get licenseLogoutConfirm =>
      'Möchten Sie sich abmelden? Sie müssen sich erneut anmelden, um die App zu verwenden.';
}
