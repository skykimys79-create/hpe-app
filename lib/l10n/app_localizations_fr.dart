// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'HPE';

  @override
  String get language => 'Langue';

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
  String get headNeck => 'Tête & Cou';

  @override
  String get pelvisLeg => 'Bassin & Jambes';

  @override
  String get scoliosis => 'Symétrie Vertébrale';

  @override
  String get movement => 'Mouvement';

  @override
  String get advice => 'Conseils';

  @override
  String get webTitle => 'Analyse Posturale & Corporelle par IA';

  @override
  String get webSubtitle =>
      'Analysez la tête en avant, la symétrie vertébrale et la marche avec précision grâce au ML Kit et obtenez des recommandations d\'exercices personnalisées.';

  @override
  String get downloadOnAndroid => 'Disponible sur Google Play';

  @override
  String get downloadOnIOS => 'Télécharger dans l\'App Store';

  @override
  String get featureGait => 'Analyse de la Marche';

  @override
  String get featureGolf => 'Analyse de Swing de Golf';

  @override
  String get footerCopyright => '© 2025 AxisCompany. Tous droits réservés.';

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
  String get unknown => 'Inconnu';

  @override
  String errorUnsupportedAnalysisType(String type) {
    return 'Impossible d\'ouvrir l\'écran de résultat pour le type \'$type\'.';
  }

  @override
  String get saveToDevice => 'Enregistrer sur l\'appareil';

  @override
  String pdfSaved(String path) {
    return 'PDF Enregistré :\n$path';
  }

  @override
  String pdfSaveFailed(String error) {
    return 'Échec de l\'enregistrement du PDF : $error';
  }

  @override
  String get labelName => 'Nom';

  @override
  String get labelGender => 'Sexe';

  @override
  String get labelAnalysisType => 'Analyse';

  @override
  String get labelDate => 'Date';

  @override
  String get golfAnalysisTitle => 'Analyse Golf';

  @override
  String get postureAnalysisTitle => 'Analyse Posturale';

  @override
  String get genderMale => 'Homme';

  @override
  String get genderFemale => 'Femme';

  @override
  String get postureAnalysis => 'Analyse Posturale';

  @override
  String get headAndNeck => 'Tête & Cou';

  @override
  String get pelvisAndLegs => 'Analyse Bassin & Jambes';

  @override
  String get scoliosisAnalysis => 'Analyse Symétrie Vertébrale';

  @override
  String get overheadSquat => 'Overhead Squat';

  @override
  String get slrTest => 'Test de Souplesse (Jambe Levée)';

  @override
  String get slsAnalysis => 'Analyse d\'appui unipodal (SLS)';

  @override
  String get movementAnalysis => 'Analyse du Mouvement';

  @override
  String get gaitAnalysis => 'Analyse de la Marche';

  @override
  String get analysisHipleg => 'Analyse Hanche & Jambes';

  @override
  String get analysisPosture => 'Analyse Posturale';

  @override
  String get analysisHeadNeck => 'Analyse Tête & Cou';

  @override
  String get analysisSpine => 'Analyse Colonne & Bassin';

  @override
  String get analysisScoliosis => 'Analyse Symétrie Vertébrale';

  @override
  String get analysisOverheadSquat => 'Analyse Overhead Squat';

  @override
  String get analysisMovement => 'Analyse du Mouvement';

  @override
  String get analysisGait => 'Analyse de la Marche';

  @override
  String get analysisGolf => 'Analyse Golf';

  @override
  String get exercise => 'Exercice';

  @override
  String get exerciseAdvice => 'Routine Personnalisée';

  @override
  String get home => 'Accueil';

  @override
  String get restcount => 'Compteur Repos';

  @override
  String get exercisecount => 'Compteur Exercice';

  @override
  String get title => 'Titre';

  @override
  String get report => 'Rapport de Résultat';

  @override
  String get counseling => 'Consultation';

  @override
  String get settings => 'Paramètres';

  @override
  String get update => 'Mise à jour';

  @override
  String get reportScreenTitle => 'Rapport de Résultat';

  @override
  String get counselingScreenTitle => 'Envoyer une demande';

  @override
  String get settingsScreenTitle => 'Paramètres';

  @override
  String get updateScreenTitle => 'Mise à jour';

  @override
  String get deviceSettings => 'Paramètres de l\'appareil';

  @override
  String get measurementManual => 'Manuel de Mesure';

  @override
  String get appInformation => 'Précautions & Infos App';

  @override
  String get deleteReport => 'Supprimer le rapport';

  @override
  String get cancel => 'Annuler';

  @override
  String get deleteSelectedItems => 'Supprimer la sélection';

  @override
  String get deleteConfirmation => 'Confirmer la suppression';

  @override
  String deleteConfirmationMessage(int count) {
    return 'Voulez-vous vraiment supprimer $count rapport(s) ?';
  }

  @override
  String get delete => 'Supprimer';

  @override
  String reportsDeleted(int count) {
    return '$count rapport(s) ont été supprimés.';
  }

  @override
  String get noSavedReports => 'Aucun rapport enregistré.';

  @override
  String errorOccurred(String error) {
    return 'Une erreur est survenue : $error';
  }

  @override
  String pdfOpenError(String message) {
    return 'Impossible d\'ouvrir le visualiseur de résultats : $message';
  }

  @override
  String get pdfNotFoundError =>
      'Fichier de résultat introuvable. Il a peut-être été supprimé.';

  @override
  String get enterInquiryTitle => 'Entrez le titre de votre demande.';

  @override
  String get content => 'Contenu';

  @override
  String get enterInquiryContent => 'Entrez les détails de votre demande.';

  @override
  String get send => 'Envoyer';

  @override
  String get fillAllFields => 'Veuillez remplir le titre et le contenu.';

  @override
  String get emailAppError =>
      'Impossible d\'ouvrir l\'application de messagerie. Veuillez vérifier si une application mail est installée.';

  @override
  String get latestVersion => 'Vous avez la dernière version';

  @override
  String currentVersion(String version) {
    return 'Version actuelle : $version';
  }

  @override
  String get whatsNew => 'Nouveautés';

  @override
  String get releaseDate => 'v1.0.0 (23/01/2026)';

  @override
  String get releaseNotes =>
      '- Le service officiel a été lancé.\n- La prochaine mise à jour ajoutera des exercices pour les coudes, les mains et les pieds.';

  @override
  String get selectVideo => 'Sélectionner une vidéo';

  @override
  String get takeVideoWithCamera => 'Prendre une vidéo';

  @override
  String get selectVideoFromGallery => 'Choisir depuis la galerie';

  @override
  String get videoAnalysisFailed =>
      'Impossible d\'analyser la pose dans la vidéo.';

  @override
  String videoAnalysisError(String error) {
    return 'Erreur d\'analyse vidéo : $error';
  }

  @override
  String get pleaseAnalyzeAtLeastOneVideo =>
      'Veuillez analyser au moins une vidéo.';

  @override
  String get reportInfoInputTitle => 'Informations du Rapport';

  @override
  String get nameLabel => 'Nom';

  @override
  String get pleaseEnterName => 'Veuillez entrer un nom.';

  @override
  String get sexLabel => 'Sexe';

  @override
  String get male => 'Homme';

  @override
  String get female => 'Femme';

  @override
  String get createPdf => 'Créer le Résultat';

  @override
  String pdfCreationError(String error) {
    return 'Échec de la création du résultat : $error';
  }

  @override
  String get touchToSelectVideo => 'Touchez l\'écran pour choisir une vidéo';

  @override
  String get touchToSelectGaitVideo =>
      'Touchez l\'écran pour choisir une vidéo de marche';

  @override
  String get editAndAnalyzeImage => 'Modifier & Analyser l\'Image';

  @override
  String get complete => 'Terminé';

  @override
  String get cropImage => 'Recadrer';

  @override
  String get faceNotFound => 'Visage introuvable.';

  @override
  String get poseNotFound => 'Impossible de reconnaître la pose.';

  @override
  String get analysisDiagnosisResult => 'Résultat de l\'Analyse';

  @override
  String get allAnglesNormal =>
      'Tous les angles du corps sont dans la plage normale.';

  @override
  String get confirm => 'Confirmer';

  @override
  String get crop => 'Couper';

  @override
  String get removeBackground => 'Suppr. Fond';

  @override
  String get blurFace => 'Flouter Visage';

  @override
  String get startAnalysis => 'Analyser';

  @override
  String pdfViewerError(String message) {
    return 'Impossible d\'ouvrir le visualiseur : $message';
  }

  @override
  String cameraErrorPhoto(String error) {
    return 'Échec de la prise de photo : $error';
  }

  @override
  String cameraErrorVideoStart(String error) {
    return 'Échec du démarrage de l\'enregistrement : $error';
  }

  @override
  String cameraErrorVideoStop(String error) {
    return 'Échec de l\'enregistrement vidéo : $error';
  }

  @override
  String get levelCorrect => 'Le niveau est correct';

  @override
  String get recording => 'ENR';

  @override
  String get pleaseCompleteAllAnalyses =>
      'Veuillez terminer toutes les analyses posturales.';

  @override
  String get selectImage => 'Sélectionner une image';

  @override
  String get takePhotoWithCamera => 'Prendre une photo';

  @override
  String get selectFromGallery => 'Choisir dans la galerie';

  @override
  String get touchToStart => 'Touchez l\'écran';

  @override
  String get recommendedExercises => 'Exercices';

  @override
  String get completeAnalysisForRecommendations =>
      'Veuillez d\'abord compléter l\'analyse.\nDes exercices personnalisés seront recommandés selon les résultats.';

  @override
  String get cfsLabel => 'Tête en avant';

  @override
  String get cesLabel => 'Cou plat';

  @override
  String get crsLabel => 'Rotation du cou';

  @override
  String get tfsLabel => 'Dos rond';

  @override
  String get tesLabel => 'Dos plat (Haut)';

  @override
  String get lfsLabel => 'Dos plat (Bas)';

  @override
  String get lesLabel => 'Dos cambré (Lombaire)';

  @override
  String get lumbarDisc => 'Sensibilité du bas du dos';

  @override
  String get patLabel => 'Bassin vers l\'avant';

  @override
  String get pptLabel => 'Bassin vers l\'arrière';

  @override
  String get kvalLabel => 'Genoux en X';

  @override
  String get kvarLabel => 'Jambes arquées (O)';

  @override
  String get kneepain => 'Douleur au genou';

  @override
  String get psLabel => 'Pieds plats (Pronation)';

  @override
  String get ssLabel => 'Pieds creux (Supination)';

  @override
  String get idsLabel => 'Raideur cheville';

  @override
  String get habdsLabel => 'Abduction Hanche';

  @override
  String get haddsLabel => 'Adduction Hanche';

  @override
  String get sisLabel => 'Pincement';

  @override
  String get mypage => 'Ma Page';

  @override
  String get mypageExerciseTitle => 'Mes Exercices';

  @override
  String get addExercisePrompt => 'Veuillez ajouter des exercices.';

  @override
  String get searchExerciseHint => 'Rechercher des exercices...';

  @override
  String get exerciseAlreadyAdded => 'Exercice déjà ajouté.';

  @override
  String get appSettingsTitle => 'Paramètres de l\'app';

  @override
  String get autoNavigateSettingTitle =>
      'Passer automatiquement à l\'exercice suivant';

  @override
  String get autoNavigateEnabledSubtitle =>
      'Passe automatiquement à l\'exercice suivant une fois terminé.';

  @override
  String get autoNavigateDisabledSubtitle =>
      'Appuyez sur \'Étape Suivante\' pour avancer manuellement.';

  @override
  String get nextStageButton => 'Étape Suivante';

  @override
  String get allExercisesCompleted => 'exercices terminés !';

  @override
  String get stopExercise => 'Arrêter';

  @override
  String get consultation => 'Consultation';

  @override
  String get analyzingMessage =>
      'Analyse en cours... Cela prend environ 1 minute';

  @override
  String get instructionTitle => 'Guide Utilisateur HPE';

  @override
  String get instructionIntro =>
      'Merci d\'utiliser l\'application Human Position Evaluation.\n\nNotre application est une solution intelligente d\'analyse posturale qui utilise l\'IA pour analyser précisément votre posture et vous aider à retrouver un équilibre sain. Grâce à une analyse simple à partir d\'une photo, comprenez intuitivement les déséquilibres de votre corps et obtenez des conseils d\'exercices personnalisés.';

  @override
  String get instructionFeaturesTitle => 'Présentation des Fonctionnalités';

  @override
  String get instructionFeaturesIntro =>
      'Notre application offre des fonctions d\'analyse détaillées adaptées aux divers besoins.';

  @override
  String get instructionFeaturePosture =>
      '* Analyse Posturale : Analyse l\'équilibre complet du corps de la tête aux pieds (face, profil, dos).';

  @override
  String get instructionFeatureHeadNeck =>
      '* Analyse Tête & Cou : Se concentre sur les problèmes courants comme la tête en avant et le cou raide.';

  @override
  String get instructionFeaturePelvisLegs =>
      '* Analyse Bassin & Jambes : Analyse les déséquilibres du bas du corps, incluant la bascule du bassin et l\'alignement des jambes (X ou O).';

  @override
  String get instructionFeatureScoliosis =>
      '* Analyse Symétrie Vertébrale : Test de dépistage simple pour vérifier l\'équilibre gauche-droite de la colonne vertébrale.';

  @override
  String get instructionFeatureReport =>
      '* Rapport de Résultat : Tous les résultats sont fournis sous forme de fichiers contenant des explications et mesures détaillées.';

  @override
  String get instructionFeatureAdvice =>
      '* Conseils d\'Exercices : Recommande des guides d\'exercices personnalisés basés sur les résultats.';

  @override
  String get instructionHowToUseTitle =>
      'Comment utiliser l\'app (Guide étape par étape)';

  @override
  String get instructionStep1Title => '1. Sélectionner le Menu';

  @override
  String get instructionStep1Desc =>
      'Sélectionnez la zone à analyser (ex: \'Analyse Posturale\') sur l\'écran d\'accueil.';

  @override
  String get instructionStep2Title => '2. Préparer & Choisir la Photo';

  @override
  String get instructionStep2Desc =>
      'Touchez l\'icône caméra et choisissez `Prendre une photo` ou `Choisir dans la galerie`. Pour une analyse précise, référez-vous au guide de prise de vue ci-dessous.';

  @override
  String get instructionStep3Title => '3. Modifier l\'Image (Optionnel)';

  @override
  String get instructionStep3Desc =>
      'Une fois la photo affichée, utilisez les outils à droite pour modifier. Utilisez `Recadrer` pour inclure tout le corps, et `Suppr. Fond` ou `Flouter Visage` si besoin.';

  @override
  String get instructionStep4Title => '4. Lancer l\'Analyse';

  @override
  String get instructionStep4Desc =>
      'Appuyez sur le bouton `Analyser` (baguette magique). L\'IA analysera votre posture. Les résultats s\'afficheront ensuite dans une fenêtre contextuelle.';

  @override
  String get instructionStep5Title => '5. Générer le Rapport';

  @override
  String get instructionStep5Desc =>
      'Après avoir terminé toutes les prises de vue (face, dos, profil), le bouton `Logo Résultat` en bas sera activé. Appuyez dessus pour voir et enregistrer le rapport détaillé.';

  @override
  String get instructionPrecautionsTitle =>
      'Précautions pour une Analyse Précise';

  @override
  String get instructionPrecautionsIntro =>
      'La précision de l\'IA dépend de la qualité de la photo. Suivez ce guide pour de meilleurs résultats.';

  @override
  String get instructionPrecautionsClothing =>
      '1. Vêtements : Portez des vêtements près du corps montrant bien vos lignes. Les vêtements amples réduisent la précision.';

  @override
  String get instructionPrecautionsBackground =>
      '2. Fond : L\'idéal est un mur uni et clair, sans objets ni motifs.';

  @override
  String get instructionPrecautionsLighting =>
      '3. Éclairage : Utilisez un environnement lumineux et uniforme pour éviter les ombres.';

  @override
  String get instructionPrecautionsPose =>
      '4. Posture : Ne forcez pas une \'bonne\' posture ; tenez-vous le plus naturellement possible.';

  @override
  String get instructionPrecautionsAngle =>
      '5. Angle : Placez la caméra à hauteur du centre du corps. Assurez-vous que le corps n\'est pas tordu (face/dos) et gardez un angle de 90° pour le profil.';

  @override
  String get instructionPrecautionsFullBody =>
      '6. Corps Entier : Tout le corps, de la tête aux pieds, doit être visible dans le cadre.';

  @override
  String get instructionDisclaimerTitle =>
      'Avis de Non-Responsabilité Important';

  @override
  String get instructionDisclaimerMedicalTitle => '1. Limites Médicales';

  @override
  String get instructionDisclaimerMedical1 =>
      '* Cette application est un **outil de bien-être** et non un dispositif médical.';

  @override
  String get instructionDisclaimerMedical2 =>
      '* Les résultats sont à titre indicatif et ne remplacent pas un diagnostic médical professionnel.';

  @override
  String get instructionDisclaimerMedical3 =>
      '• Pour une évaluation détaillée, consultez un spécialiste.';

  @override
  String get instructionDisclaimerTechnicalTitle => '2. Limites Techniques';

  @override
  String get instructionDisclaimerTechnical1 =>
      '* L\'analyse repose sur l\'estimation de pose par IA ; la précision peut varier selon les conditions (lumière, fond, vêtements).';

  @override
  String get instructionDisclaimerTechnical2 =>
      '* Il peut y avoir une légère marge d\'erreur dans les angles calculés.';

  @override
  String get instructionDisclaimerExerciseTitle => '3. Précautions d\'Exercice';

  @override
  String get instructionDisclaimerExercise1 =>
      '* Les exercices recommandés sont des guides généraux ; l\'efficacité varie selon les individus.';

  @override
  String get instructionDisclaimerExercise2 =>
      '* En cas de douleur ou d\'inconfort, arrêtez immédiatement et consultez un professionnel.';

  @override
  String get instructionDisclaimerSupportTitle => '4. Support';

  @override
  String get instructionDisclaimerSupportDesc =>
      'Si vous avez des questions, utilisez la fonction **`Consultation`** dans le menu inférieur.';

  @override
  String get instructionOutro =>
      'Nous espérons que vous trouverez une posture saine avec l\'application HPE.';

  @override
  String get measurementManualContent =>
      '## 1. Analyse Posturale Statique (Alignement Corporel)\n\n<Équilibre Horizontal>\n- Équilibre des Lèvres (NMA) : Vérifie la symétrie du visage\n- Niveau des Yeux : Équilibre horizontal entre les yeux (Inclinaison tête)\n- Niveau des Oreilles : Niveau entre les oreilles (Alignement cou)\n- Niveau des Épaules : Vérifie si une épaule est plus haute\n- Niveau du Bassin : Équilibre pelvien (Différence longueur jambes)\n- Niveau des Genoux : Alignement horizontal des genoux\n- Niveau des Chevilles : Alignement horizontal des chevilles\n\n<Alignement Vertical>\n- Angle du Talon (AHA) : Alignement vertical du talon (Pronation/Supination)\n- Inclinaison Tête (HNA) : Alignement tête par rapport à la ligne centrale\n\n<Angles Articulaires & Alignement>\n- Angle de Port (WESA) : Angle naturel du bras au coude\n- Alignement Épaule-Bassin (ESHA) : Ligne de posture du haut du corps\n- Inclinaison Torse (SHKA) : Inclinaison du buste vue de profil\n- Alignement Jambes (KVA) : Vérification des jambes en X ou en O\n- Angle Q : Angle Bassin-Genou-Tibia (Stabilité du genou)\n- Angle Cheville (KAFA) : Alignement du pied par rapport au genou\n\n<Profil Latéral (Courbures Vertébrales)>\n- Tête en Avant (CVA) : Vérification du \'Cou Texto\' (Position tête/épaules)\n- Courbure du Cou (C-Curve) : Courbure naturelle (Vérification Cou Plat)\n- Courbure Haut du Dos (Thoracique) : Arrondissement du haut du dos (Dos Rond)\n- Courbure Bas du Dos (Lombaire) : Creux du bas du dos (Dos Cambré/Plat)\n- Bascule du Bassin (PTA) : Bascule vers l\'avant ou l\'arrière\n\n<Dépistage Symétrie Vertébrale>\n- Symétrie : Estimée en comparant les angles gauche/droite du corps\n\n---\n\n## 2. Analyse de la Marche\n\n<Phases Clés>\n- Attaque Talon : Comment le talon touche le sol (Amorti)\n- Appui Milieu : Stabilité sur une jambe\n- Poussée : Utilisation des orteils pour avancer\n- Oscillation : Mouvement de la jambe dans l\'air\n\n<Indicateurs>\n- Direction du Pied (FPA) : Pieds vers l\'intérieur ou l\'extérieur\n- Longueur de Pas : Distance d\'un seul pas\n- Longueur de Foulée : Distance d\'un cycle complet (Droite + Gauche)\n- Vitesse de Marche : Rythme (m/s)\n\n---\n\n## 3. Analyse Golf\n\n<Phases du Swing>\n- Adresse : Posture de départ\n- Top : Sommet du backswing\n- Impact : Moment de frappe\n- Finish : Fin du geste et équilibre\n\n<Indicateurs>\n- Facteur X : Séparation épaules/bassin (Puissance)\n- Décalage (Sway) : Mouvement latéral excessif du bassin au backswing\n- Glissement (Slide) : Glissement latéral excessif du bassin au downswing\n- Angle Inversé : Flexion arrière dangereuse de la colonne au sommet\n- Maintien Posture : Garder l\'angle de la colonne durant le swing\n\n---\n\n## 4. Test de Souplesse (Jambe Levée)\n\n<Aperçu>\n- Allongé sur le dos, lever la jambe pour évaluer la souplesse des ischio-jambiers et du dos\n\n<Guide Amplitude>\n- 0° ~ 30° : Mobilité limitée (Raideur possible)\n- 30° ~ 70° : Tension nerveuse (Sensibilité possible)\n- 70°+ : Bonne souplesse (Raideur musculaire encore possible)';

  @override
  String get autoStartExerciseTitle => 'Démarrage Auto Exercice';

  @override
  String get autoStartExerciseSubtitle =>
      'Repos défini au démarrage et entre les étapes.';

  @override
  String get workoutTimeOptionsTitle => 'Options de Temps';

  @override
  String get workoutTimeOptionsSubtitle =>
      'Choisir les options de temps à afficher.';

  @override
  String get workoutRepsOptionsTitle => 'Options Séries/Répétitions';

  @override
  String get workoutRepsOptionsSubtitle =>
      'Choisir les options de séries/reps à afficher.';

  @override
  String get restDurationTitle => 'Durée du Repos (Max 20s)';

  @override
  String restDurationSubtitle(int duration) {
    return 'Repos avant début/suivant : ${duration}s';
  }

  @override
  String get repIntervalTitle => 'Intervalle Répétition (1-3s)';

  @override
  String repIntervalSubtitle(int interval) {
    return 'Intervalle vocal : ${interval}s';
  }

  @override
  String get autoStartWorkoutTitle => 'Démarrage Auto Entraînement';

  @override
  String get autoStartWorkoutHint => 'Sélectionner une option';

  @override
  String get appSettingsAutoFullScreenTitle => 'Plein Écran Auto';

  @override
  String get appSettingsAutoFullScreenSubtitle =>
      'Affiche le GIF en plein écran après le signal \'Début Exercice\'.';

  @override
  String get golfAnalysisSettings => 'Paramètres Analyse Golf';

  @override
  String get proModeTitle => 'Standard Pro';

  @override
  String get proModeDesc => 'Analyse stricte basée sur les moyennes PGA Tour.';

  @override
  String get amateurModeDesc => 'Analyse réaliste adaptée aux amateurs.';

  @override
  String get unitSets => 'Séries';

  @override
  String get unitReps => 'Reps';

  @override
  String get unitSeconds => 'Sec';

  @override
  String get resumeExercise => 'Reprendre';

  @override
  String get quitExercise => 'Quitter';

  @override
  String get exerciseStart => 'Début Exercice';

  @override
  String get rest => 'Repos';

  @override
  String get restStart => 'Début Repos';

  @override
  String get nextStage => 'Exercice Suivant';

  @override
  String autoStartMessage(int duration) {
    return 'Démarrage dans ${duration}s';
  }

  @override
  String get staticInspection => 'Inspection Statique';

  @override
  String get movementInspection => 'Inspection Mouvement';

  @override
  String get diseaseExercise => 'Routine Sur Mesure';

  @override
  String get sportsExercise => 'Exercice Sportif';

  @override
  String get neck => 'Cou';

  @override
  String get shoulder => 'Épaule';

  @override
  String get back => 'Dos';

  @override
  String get lumbar => 'Lombaires';

  @override
  String get pelvis => 'Bassin';

  @override
  String get knee => 'Genou';

  @override
  String get ankleFoot => 'Cheville/Pied';

  @override
  String get elbow => 'Coude';

  @override
  String get wristHand => 'Poignet/Main';

  @override
  String get golfExercise => 'Exercice Golf';

  @override
  String get contentPreparing => 'Contenu en préparation.';

  @override
  String get antalgicGaitTitle => 'Marche Douloureuse (Boitement)';

  @override
  String antalgicGaitDesc(String normalSpeed) {
    return '• Vitesse réduite : Tendance à marcher lentement à cause de la douleur. (Normal env. $normalSpeed m/s)';
  }

  @override
  String get spasticGaitTitle => 'Marche Raide';

  @override
  String get spasticGaitDesc =>
      '• Pas lent & vitesse réduite : Ressemble à une jambe qui traîne ou mouvement inefficace.';

  @override
  String get ataxicGaitTitle => 'Marche Instable';

  @override
  String ataxicGaitDesc(String normalWidth) {
    return '• Pas larges : Tendance à écarter les pieds pour l\'équilibre. (Normal env. $normalWidth cm)';
  }

  @override
  String get parkinsonianGaitTitle => 'Petits Pas Traînants';

  @override
  String get parkinsonianGaitDesc =>
      '• Pas courts & cadence rapide : Pas traînants, courts et rapides.';

  @override
  String get steppageGaitTitle => 'Marche \'Steppage\'';

  @override
  String get steppageGaitDesc =>
      '• Pas lents : Tendance à lever haut le genou pour ne pas accrocher le pied (pied tombant).';

  @override
  String get myopathicGaitTitle => 'Marche dandinante';

  @override
  String get myopathicGaitDesc =>
      '• Pas larges : Ressemble à un dandinement pour garder la stabilité.';

  @override
  String get earLevel => 'Niveau Oreilles';

  @override
  String get shoulderLevel => 'Niveau Épaules';

  @override
  String get hipLevel => 'Niveau Bassin';

  @override
  String get kneeLevel => 'Niveau Genoux';

  @override
  String get ankleLevel => 'Niveau Chevilles';

  @override
  String get footLevel => 'Niveau Pieds';

  @override
  String get elbowLevel => 'Niveau Coudes';

  @override
  String get wristLevel => 'Niveau Poignets';

  @override
  String get elbowAngle => 'Angle Coude';

  @override
  String get shoulderAngle => 'Angle Épaule';

  @override
  String get hipAngle => 'Angle Hanche';

  @override
  String get hipAddAbd => 'Add/Abd Hanche';

  @override
  String get kneeAngle => 'Angle Genou';

  @override
  String get ankleAngle => 'Angle Cheville';

  @override
  String get headLevel => 'Niveau Tête';

  @override
  String get lumbarLordosis => 'Dos Cambré (Lombaire)';

  @override
  String get pelvicTilt => 'Bascule Bassin';

  @override
  String get spineForwardTilt => 'Inclinaison Colonne';

  @override
  String get kneeFlex => 'Flexion Genou';

  @override
  String get shoulderTurn => 'Rotation Épaule';

  @override
  String get hipTurn => 'Rotation Bassin';

  @override
  String get shoulderTilt => 'Inclinaison Épaule';

  @override
  String get hipTilt => 'Inclinaison Bassin';

  @override
  String get hipLateralShift => 'Décalage Latéral Bassin';

  @override
  String get kneeAlignment => 'Alignement Genou';

  @override
  String get footProgression => 'Angle de Marche';

  @override
  String get heelAlignment => 'Alignement Talon';

  @override
  String get eyeLevel => 'Niveau Yeux';

  @override
  String get mouthLevel => 'Niveau Bouche';

  @override
  String get lumbarLevel => 'Niveau Lombaire';

  @override
  String get hipAdduction => 'Adduction/Abduction Hanche';

  @override
  String get kneeValgusAngle => 'Angle Genoux X';

  @override
  String get qAngle => 'Angle Q';

  @override
  String get ankleAngleAA => 'Angle Cheville';

  @override
  String get ankleHeelAngle => 'Angle Cheville-Talon';

  @override
  String get footDirection => 'Direction Pied';

  @override
  String get femurRotation => 'Rotation Fémur';

  @override
  String get kneePosition => 'Position Genou';

  @override
  String get pelvicTiltPosterior => 'Bascule Bassin';

  @override
  String get heelRise => 'Montée Talon';

  @override
  String get cvaName => 'Angle Vertical Cervical';

  @override
  String get cmaName => 'Angle Horizontal Crânien';

  @override
  String get claName => 'Angle Cervical';

  @override
  String get tkaName => 'Angle Thoracique';

  @override
  String get llaName => 'Angle Lombaire';

  @override
  String get ptaName => 'Angle Bascule Bassin';

  @override
  String get nmaName => 'Angle Nez-Bouche';

  @override
  String get asaName => 'Angle Pente Acromion';

  @override
  String get hnaName => 'Angle Tête-Cou';

  @override
  String get haaName => 'Angle Tête-Bras';

  @override
  String get noseEarAngle => 'Angle Nez-Oreille';

  @override
  String get normalState => 'Normal';

  @override
  String get abnormalState => 'Attention Requise';

  @override
  String get cautionState => 'Prudence';

  @override
  String get leftSide => 'G';

  @override
  String get rightSide => 'D';

  @override
  String get outside => 'Extérieur';

  @override
  String get inside => 'Intérieur';

  @override
  String get neutral => 'Neutre';

  @override
  String get inward => 'Vers l\'intérieur';

  @override
  String get outward => 'Vers l\'extérieur';

  @override
  String get pat => 'Bascule Avant';

  @override
  String get ppt => 'Bascule Arrière';

  @override
  String get diagnosisResult => 'Résultat';

  @override
  String get analyzedViews => 'Vues Analysées';

  @override
  String get measurementValue => 'Valeur';

  @override
  String get overactiveMuscles => 'Muscles Trop Actifs';

  @override
  String get underactiveMuscles => 'Muscles Peu Actifs';

  @override
  String get gaitAnalysisReport => 'Rapport Analyse de Marche';

  @override
  String get gaitSummaryTitle => 'Résumé Marche';

  @override
  String get abnormalGaitDiagnosisTitle => 'Vérif. Motif Marche';

  @override
  String get normalGait => 'Marche Normale';

  @override
  String get normalGaitMessage => 'Marche Normale';

  @override
  String get keyFramesTitle => 'Images Clés';

  @override
  String get cycleGraphsTitle => 'Graphiques de Cycle';

  @override
  String get hipAngleGraph => 'Angle Hanche';

  @override
  String get kneeAngleGraph => 'Angle Genou';

  @override
  String get ankleAngleGraph => 'Angle Cheville';

  @override
  String get footAngleGraph => 'Angle Pied';

  @override
  String get shareResult => 'Partager Résultat';

  @override
  String get pdfGeneratingMessage => 'Génération PDF...';

  @override
  String get analysisDate => 'Date Analyse';

  @override
  String get totalStrides => 'Foulées Totales :';

  @override
  String get totalSteps => 'Pas Totaux :';

  @override
  String get avgStrideLength => 'Long. Foulée Moy :';

  @override
  String get avgStepLength => 'Long. Pas Moy :';

  @override
  String get avgStepWidth => 'Larg. Pas Moy :';

  @override
  String get avgCadence => 'Cadence Moy :';

  @override
  String get avgStrideTime => 'Temps Foulée Moy :';

  @override
  String get avgStepTime => 'Temps Pas Moy :';

  @override
  String get avgWalkingSpeed => 'Vitesse Moy :';

  @override
  String get heelStrike => 'Talon au Sol';

  @override
  String get midStance => 'Appui Milieu';

  @override
  String get toeOff => 'Poussée';

  @override
  String get midSwing => 'Oscillation';

  @override
  String get cycleEnd => 'Fin Cycle';

  @override
  String get left => 'G';

  @override
  String get right => 'D';

  @override
  String get sideRight => 'Droit';

  @override
  String get sideLeft => 'Gauche';

  @override
  String get summaryTab => 'Résumé';

  @override
  String get diagnosisTab => 'Analyse';

  @override
  String get keyFramesTab => 'Images Clés';

  @override
  String get graphsTab => 'Graphiques';

  @override
  String get noGaitCyclesFound => 'Aucun cycle de marche trouvé.';

  @override
  String get noGaitPhasesFound => 'Aucune phase de marche trouvée.';

  @override
  String get dataNotFound => 'données introuvables.';

  @override
  String get imageLoadFailed => 'Échec chargement image';

  @override
  String get noImage => 'Pas d\'image';

  @override
  String get majorAngleMeasurements => 'Mesures d\'Angles Principales';

  @override
  String get measurementItem => 'Item';

  @override
  String get measuredAngle => 'Angle Mesuré';

  @override
  String get noGaitCyclesForGraph =>
      'Pas de cycles disponibles pour le graphique.';

  @override
  String get pdfShareError => 'Échec du partage PDF';

  @override
  String get diySettingTitle => 'Réglages Entraînement';

  @override
  String get autoStartWorkoutSettingTitle => 'Réglages Démarrage Auto';

  @override
  String get repsType => 'Reps';

  @override
  String get timeType => 'Temps';

  @override
  String get setsLabel => 'Séries';

  @override
  String get repsLabel => 'Reps';

  @override
  String get timeLabel => 'Temps (Sec)';

  @override
  String get apply => 'Appliquer';

  @override
  String get save => 'Sauvegarder';

  @override
  String get restartExercise => 'Redémarrer';

  @override
  String get trimVideoTitle => 'Couper Vidéo';

  @override
  String get trimSave => 'Sauver & Analyser';

  @override
  String get trimLoading => 'Chargement vidéo...';

  @override
  String get trimError => 'Échec chargement vidéo';

  @override
  String get trimSaveSuccess => 'Vidéo sauvegardée';

  @override
  String get slrResultUnder35 =>
      'Moins de 35° : Probablement dû à une mobilité de hanche limitée ou des fessiers raides. Étirements du piriforme et mobilité de hanche recommandés.';

  @override
  String get slrResult35to70 =>
      '35° ~ 70° : Signe de raideur importante des ischio-jambiers ou du bas du dos. En cas de douleur vive ou picotement, **arrêtez et consultez un pro**.';

  @override
  String get slrResultOver70 =>
      'Plus de 70° : Bonne souplesse. Une sensation de tension peut venir d\'une raideur musculaire normale.';

  @override
  String get diagnosisNormalMessage =>
      'Excellent alignement ! Dans la plage saine.';

  @override
  String get diagnosisNoLogic => 'Pas de logique d\'analyse pour ce type.';

  @override
  String get rightLeg => '[Jambe Droite]';

  @override
  String get leftLeg => '[Jambe Gauche]';

  @override
  String get slrNoData => 'Aucune donnée de test de jambe levée disponible.';

  @override
  String get slrAbnormalUnder35 =>
      'Test Jambe Levée : Attention Requise (< 35°)';

  @override
  String get slrPositive35to70 => 'Test Jambe Levée : Limité (35°~70°)';

  @override
  String get slrNegativeOver70 => 'Test Jambe Levée : Souple (> 70°)';

  @override
  String get cfsName => 'Tête en Avant';

  @override
  String get cesName => 'Cou Plat';

  @override
  String get crsName => 'Rotation Cervicale';

  @override
  String get wesaVarusName => 'Coude vers l\'intérieur';

  @override
  String get wesaValgusName => 'Coude vers l\'extérieur';

  @override
  String get tfsName => 'Dos Rond (Flexion)';

  @override
  String get tesName => 'Dos Plat (Extension)';

  @override
  String get lesName => 'Dos Cambré (Lombaire)';

  @override
  String get lfsName => 'Dos Plat (Lombaire)';

  @override
  String get lrsName => 'Rotation Lombaire';

  @override
  String get patName => 'Bascule Bassin Avant';

  @override
  String get pptName => 'Bascule Bassin Arrière';

  @override
  String get kvarName => 'Jambes Arquées (O)';

  @override
  String get kvalName => 'Genoux en X';

  @override
  String get haddsName => 'Adduction Hanche';

  @override
  String get habdsName => 'Abduction Hanche';

  @override
  String get psName => 'Pieds Plats';

  @override
  String get ssName => 'Pieds Creux';

  @override
  String get idsName => 'Flexion Dorsale Insuffisante';

  @override
  String get intoeingName => 'Pieds en Dedans';

  @override
  String get outtoeingName => 'Pieds en Canard';

  @override
  String get squatFeetTurnOut => 'Pieds s\'ouvrent';

  @override
  String get squatFeetFlatten => 'Pieds s\'aplatissent';

  @override
  String get squatKneesInward => 'Genoux vers l\'intérieur';

  @override
  String get squatKneesOutward => 'Genoux vers l\'extérieur';

  @override
  String get squatExcessiveLean => 'Penche trop en avant';

  @override
  String get squatLowBackArches => 'Bas du dos se cambre';

  @override
  String get squatLowBackRounds => 'Bas du dos s\'arrondit';

  @override
  String get squatArmsFallForward => 'Bras tombent en avant';

  @override
  String get squatHeelsRise => 'Talons se décollent';

  @override
  String get squatAsymmetricShift => 'Décalage asymétrique';

  @override
  String get descCFS =>
      'Modèle observé : Tête en avant \n\n[Routine Recommandée]\n1. Rentrer le menton\n2. Extension thoracique\n3. Posture murale\n4. Étirement trapèzes';

  @override
  String get descCES =>
      'Modèle observé : Cou Plat / Extension excessive \n\n[Routine Recommandée]\n1. Renforcement fléchisseurs cou\n2. Massage base du crâne\n3. Étirement Chat-Vache\n4. Haussement d\'épaules';

  @override
  String get descCRS =>
      'Modèle observé : Déséquilibre Rotation Cou \n\n[Routine Recommandée]\n1. Étirement rotation cou\n2. Étirement élévateur omoplate\n3. Rotation thoracique (Livre ouvert)\n4. Maintien isométrique cou';

  @override
  String get descTFS =>
      'Modèle observé : Dos Rond \n\n[Routine Recommandée]\n1. Extension dos sur rouleau\n2. Posture Cobra\n3. Écarté élastique\n4. Anges au mur';

  @override
  String get descTES =>
      'Modèle observé : Dos Plat (Haut) \n\n[Routine Recommandée]\n1. Posture Chat (Dos rond)\n2. Rotation thoracique\n3. Renforcement dentelé (Pompes plus)\n4. Respiration thoracique';

  @override
  String get descLES =>
      'Modèle observé : Dos Cambré (Lombaire) \n\n[Routine Recommandée]\n1. Renforcement abdos (Dead Bug)\n2. Étirement fléchisseurs hanche (Fente)\n3. Renforcement ischio-jambiers (Pont)\n4. Gainage';

  @override
  String get descLFS =>
      'Modèle observé : Dos Plat (Lombaire) \n\n[Routine Recommandée]\n1. Extension McKenzie (Cobra)\n2. Étirement ischio-jambiers\n3. Renforcement fléchisseurs hanche\n4. Posture Superman';

  @override
  String get descLRS =>
      'Modèle observé : Déséquilibre Rotation Lombaire \n\n[Routine Recommandée]\n1. Étirement rotation tronc\n2. Gainage latéral\n3. Rotation sur ballon\n4. Bird Dog';

  @override
  String get descPAT =>
      'Modèle observé : Bascule Bassin Avant \n\n[Routine Recommandée]\n1. Exercices bascule arrière\n2. Renforcement centre du corps\n3. Renforcement fessiers\n4. Étirement quadriceps';

  @override
  String get descPPT =>
      'Modèle observé : Bascule Bassin Arrière \n\n[Routine Recommandée]\n1. Exercices bascule avant\n2. Étirement ischio-jambiers\n3. Renforcement dos (Tirage)\n4. Exercices fléchisseurs hanche';

  @override
  String get descKVAL =>
      'Modèle observé : Genoux en X \n\n[Routine Recommandée]\n1. Renforcement moyen fessier\n2. Squats avec élastique\n3. Équilibre sur une jambe\n4. Support voûte plantaire';

  @override
  String get descKVAR =>
      'Modèle observé : Jambes Arquées (O) \n\n[Routine Recommandée]\n1. Renforcement adducteurs\n2. Étirement ischio-jambiers\n3. Mobilité cheville\n4. Fentes (Alignement)';

  @override
  String get descHADDS =>
      'Modèle observé : Adduction Hanche \n\n[Routine Recommandée]\n1. Renforcement fessiers (Côté)\n2. Massage bandelette ilio-tibiale\n3. Marche Monster Walk\n4. Étirement piriforme';

  @override
  String get descHABDS =>
      'Modèle observé : Abduction Hanche \n\n[Routine Recommandée]\n1. Renforcement adducteurs (Gainage Copenhague)\n2. Exercices adduction jambes\n3. Nivellement bassin\n4. Équilibre centre du corps';

  @override
  String get descPS =>
      'Modèle observé : Pieds Plats \n\n[Routine Recommandée]\n1. Exercice pied court\n2. Montée sur pointes\n3. Agripper serviette orteils\n4. Exercice tibial postérieur';

  @override
  String get descSS =>
      'Modèle observé : Pieds Creux \n\n[Routine Recommandée]\n1. Massage plantaire (Balle)\n2. Étirement mollets\n3. Renforcement péroniers\n4. Équilibre sur coussin';

  @override
  String get descIDS =>
      'Modèle observé : Raideur Cheville \n\n[Routine Recommandée]\n1. Étirement mollet mur\n2. Flexion dorsale élastique\n3. Squat profond\n4. Rotations cheville';

  @override
  String get descWesaIncrease =>
      'Modèle observé : Coudes vers l\'extérieur \n\n[Routine Recommandée]\n1. Renforcement fléchisseurs poignet\n2. Étirement avant-bras\n3. Force de préhension\n4. Renforcement triceps';

  @override
  String get descWesaDecrease =>
      'Modèle observé : Coudes vers l\'intérieur \n\n[Routine Recommandée]\n1. Étirement triceps\n2. Rotation externe épaule\n3. Stabilisation omoplates\n4. Mobilité extension bras';

  @override
  String get descNoDetail =>
      'Pas de recommandation supplémentaire. Des étirements de base sont conseillés.';

  @override
  String get wesaIncreaseName => 'Angle de Port Excessif';

  @override
  String get wesaDecreaseName => 'Angle de Port Réduit';

  @override
  String get golfExcessiveForwardBend => 'Penche trop en avant';

  @override
  String get golfExcessiveForwardBendDesc =>
      'Se pencher trop déplace le centre de gravité et gêne la rotation.';

  @override
  String get golfInsufficientForwardBend => 'Trop droit';

  @override
  String get golfInsufficientForwardBendDesc =>
      'Un arc de swing plat peut causer des coups toppés.';

  @override
  String get golfAddressForwardBendUnit => '(Inclinaison)';

  @override
  String get golfExcessiveKneeFlex => 'Genoux trop fléchis';

  @override
  String get golfExcessiveKneeFlexDesc =>
      'Trop de mouvement vertical rend l\'impact difficile.';

  @override
  String get golfInsufficientKneeFlex => 'Jambes raides';

  @override
  String get golfInsufficientKneeFlexDesc =>
      'Le bas du corps rigide gêne la rotation du torse.';

  @override
  String get golfAddressKneeFlexUnit => '(Flexion)';

  @override
  String get golfInsufficientShoulderTurn => 'Rotation Épaules Insuffisante';

  @override
  String get golfInsufficientShoulderTurnDesc =>
      'Manque d\'enroulement réduit la distance.';

  @override
  String golfTargetDegreeOver(String degree) {
    return 'Env. $degree° ou plus';
  }

  @override
  String get golfInsufficientXFactor => 'Facteur X Insuffisant';

  @override
  String get golfInsufficientXFactorDesc =>
      'Épaules et bassin tournent ensemble, sans créer de puissance.';

  @override
  String get golfSway => 'Décalage (Sway)';

  @override
  String get golfSwayDesc =>
      'Mouvement latéral excessif du bassin au backswing. Brise l\'axe de rotation.';

  @override
  String get golfShiftUnit => '% Décalage';

  @override
  String get golfShiftWithinUnit => '% Dedans';

  @override
  String get golfInsufficientPelvicRotation => 'Rotation Bassin Insuffisante';

  @override
  String get golfInsufficientPelvicRotationDesc =>
      'Manque d\'espace pour le club, entraîne un swing \'bras seuls\'.';

  @override
  String get golfSlide => 'Glissement (Slide)';

  @override
  String get golfSlideDesc =>
      'Glissement latéral excessif du bassin vers la cible à l\'impact.';

  @override
  String get hipRotationAxis => 'Rotation Bassin (Axe)';

  @override
  String get shoulderRotationAxis => 'Rotation Épaule (Axe)';

  @override
  String get viewRecommendedExercise => 'Voir Exercices Recommandés';

  @override
  String get golfAnalysis => 'Analyse Golf';

  @override
  String get swingGraphsTitle => 'Graphiques Swing';

  @override
  String get summaryDiagnosis => 'Résumé & Analyse';

  @override
  String get phase => 'Phase';

  @override
  String get golfAnalysisReport => 'Rapport Analyse Golf';

  @override
  String get diagnosis => 'Analyse';

  @override
  String get normalRange => 'Plage Normale';

  @override
  String get description => 'Description';

  @override
  String get movementAnalysisReport => 'Rapport Analyse Mouvement';

  @override
  String get angleRangeSummary => 'Résumé Plage Angles';

  @override
  String get minAngle => 'Angle Min';

  @override
  String get maxAngle => 'Angle Max';

  @override
  String get averageCycleGraphs => 'Graphiques Cycle Moyen';

  @override
  String get average => 'Moyenne';

  @override
  String get rangeOfMotion => 'Amplitude de Mouvement';

  @override
  String get noKeyFramesFound => 'Pas d\'images clés à afficher.';

  @override
  String get noMovementCyclesFound =>
      'Pas de données de répétition pour les graphiques.';

  @override
  String get desc_default =>
      'La description détaillée n\'est pas encore disponible.';

  @override
  String get desc_tfl_st =>
      'Allongez-vous confortablement sur le dos. Pieds largeur épaules, genoux pliés. Placez le pied de la jambe à étirer sur le genou opposé. Tournez le torse vers le côté du pied levé. Poussez le genou vers le bas. Tenez 15s en sentant l\'étirement sur le côté de la cuisse.';

  @override
  String get desc_tflroll_rel =>
      'Allongez-vous sur le côté, rouleau sous la hanche externe. Soutenez le haut du corps avec le coude et posez le pied supérieur au sol pour l\'équilibre. Roulez doucement pour relâcher la tension.';

  @override
  String get desc_cheststretchlunge_ex =>
      'Debout de côté près d\'un mur. Pliez le coude proche du mur à 90° et posez-le contre le mur. Avancez la jambe du même côté en fente. Pliez le genou avant et poussez doucement le torse en avant. Tenez 15s.';

  @override
  String get desc_cheststretchwall_ex =>
      'Face à un coin de mur. Levez les bras hauteur épaules, coudes à 90°, avant-bras aux murs. Avancez un pied et penchez doucement le torse vers le coin. Tenez 15s.';

  @override
  String get desc_cheststretcharmlunge_ex =>
      'Debout en fente. Pliez le coude à 90° et placez le bras contre le mur. Poussez la poitrine vers le mur en ouvrant l\'épaule. Tenez 15s.';

  @override
  String get desc_scapularmoquadbackward_ex =>
      'À quatre pattes, mains largeur épaules. Gardez les coudes droits, poussez fort le sol pour écarter les omoplates. Concentrez-vous sur le mouvement des omoplates.';

  @override
  String get desc_levaterscapular_st =>
      'Assis, tenez le bord de la chaise d\'une main pour ancrer l\'épaule. Penchez la tête du côté opposé et tournez doucement le menton vers l\'aisselle. Tenez la position.';

  @override
  String get desc_scapularstability90t_ex =>
      'Debout, levez les bras sur les côtés à 90° (forme de T). Roulez les épaules en arrière, sans hausser. Serrez les omoplates vers la colonne. Gardez la poitrine ouverte.';

  @override
  String get desc_scapularstability90w_ex =>
      'Debout, pliez les coudes en forme de \'W\'. Roulez les épaules en arrière, sans hausser. Serrez les omoplates vers la colonne. Concentrez-vous sur le bas du dos.';

  @override
  String get desc_scapularstabilityutinhibition_ex =>
      'Debout. Haussez légèrement les épaules, puis expirez en les abaissant profondément vers le sol. Relâchez la tension des trapèzes et serrez les muscles du dos.';

  @override
  String get desc_scapularstabilityutactivation_ex =>
      'Debout, dos des mains vers l\'avant. Haussez les épaules le plus haut possible. Pause pour sentir la contraction, puis relâchez lentement.';

  @override
  String get desc_proneii_ex =>
      'Allongé sur le ventre, bras tendus devant (forme \'11\'). Front au sol. Expirez et levez les deux bras. Gardez les omoplates tirées vers le bas.';

  @override
  String get desc_pronet_ex =>
      'Allongé sur le ventre, bras sur les côtés (forme \'T\'). Expirez et levez les bras. Serrez le milieu du dos sans hausser les épaules.';

  @override
  String get desc_pronew_ex =>
      'Allongé sur le ventre, coudes pliés en \'W\'. Expirez et levez les bras. Tirez les omoplates vers le bas du dos.';

  @override
  String get desc_proney_ex =>
      'Allongé sur le ventre, bras en diagonale (forme \'Y\'). Expirez et levez les bras. Tirez les omoplates vers le bas pour éviter de hausser les épaules.';

  @override
  String get desc_foamhipflexkneeflex_ex =>
      'Sur le dos, rouleau sous les hanches. Genoux pliés. Expirez en baissant un pied au sol tout en tirant l\'autre genou vers la poitrine. Sentez l\'étirement des fléchisseurs.';

  @override
  String get desc_foam_hipflexkneeext_ex =>
      'Sur le dos, rouleau sous les hanches. Pieds vers le plafond. Baissez et levez les jambes. Pliez un genou vers la poitrine, tendez l\'autre vers le sol.';

  @override
  String get desc_hipflexor_st =>
      'En fente genou au sol. Torse droit, pliez le genou avant pour pousser le bassin en avant. Contractez les abdos et penchez légèrement en arrière. Sentez l\'étirement de la hanche arrière.';

  @override
  String get desc_foam_hipflexstre_ex =>
      'Sur le dos, rouleau sous le sacrum. Serrez un genou contre la poitrine. Tendez l\'autre jambe vers le sol. Concentrez-vous sur l\'étirement de l\'avant de la hanche.';

  @override
  String get desc_foam_hiprfstre_ex =>
      'En fente genou au sol (sur coussin). Poussez le bassin en avant. Attrapez le pied arrière et tirez-le vers la fesse. Sentez l\'étirement devant la cuisse.';

  @override
  String get desc_hipadductorbridgeball_ex =>
      'Sur le dos, genoux pliés, balle entre les genoux. Serrez fort la balle et levez les hanches. Alignez le corps, concentrez-vous sur l\'intérieur des cuisses.';

  @override
  String get desc_hipadductorsideplanklv1_ex =>
      'Sur le côté, cheville supérieure sur un banc. Levez les hanches avec la force de la jambe du dessus. Gardez la jambe du dessous au sol.';

  @override
  String get desc_hipadductorsideplanklv2_ex =>
      'Sur le côté, cheville supérieure sur un banc. Levez les hanches et la jambe du dessous pliée vers la jambe du dessus. Sentez l\'effort à l\'intérieur de la cuisse.';

  @override
  String get desc_hipadductorsidelegraise_ex =>
      'Sur le côté. Pliez le genou du dessus, pied au sol. Tendez la jambe du dessous et levez-la vers le plafond. Gardez le bassin stable.';

  @override
  String get desc_foam_hipcircle_ex =>
      'Sur le dos, rouleau sous le sacrum, jambes au plafond. Dessinez de grands cercles avec les jambes. Gardez le centre engagé.';

  @override
  String get desc_foam_hiprela =>
      'Sur le dos, rouleau sous les hanches. Genoux pliés, balancez doucement les jambes de gauche à droite. Respirez profondément.';

  @override
  String get desc_pelvicanteriortilt_ex =>
      'Sur le dos, genoux pliés. Inspirez et cambrez doucement le bas du dos en le décollant du sol. Gardez le coccyx au sol.';

  @override
  String get desc_foam_hiponecircle_ex =>
      'Sur le dos, rouleau sous les hanches. Une jambe tendue au sol, l\'autre vers le plafond dessinant un cercle. Stabilisez le torse.';

  @override
  String get desc_pelvicposteiortilt_ex =>
      'Sur le dos, genoux pliés. Expirez et plaquez le bas du dos au sol en rentrant le nombril. Basculez le bassin vers l\'arrière.';

  @override
  String get desc_adductfrogleg_st =>
      'À quatre pattes, genoux écartés au maximum. Poussez les hanches vers les talons. Sentez l\'étirement à l\'intérieur des cuisses.';

  @override
  String get desc_adductbackward_st =>
      'À quatre pattes, genoux larges. Tendez une jambe sur le côté. Poussez les hanches vers les talons. Sentez l\'étirement.';

  @override
  String get desc_foam_hipadduct_ex =>
      'Sur le dos, rouleau sous les hanches. Écartez les genoux puis rapprochez-les lentement en utilisant l\'intérieur des cuisses.';

  @override
  String get desc_latstretchquadruped_ex =>
      'À quatre pattes. Baissez les hanches vers les talons en tendant les bras devant. Pressez la poitrine vers le sol.';

  @override
  String get desc_scapularretraction_ex =>
      'Debout, bras pliés. Tirez les coudes en arrière pour serrer les omoplates. Ouvrez la poitrine sans hausser les épaules.';

  @override
  String get desc_quadrupedchin_ex =>
      'À quatre pattes. Rentrez le menton pour faire un \'double menton\'. Alignez le cou sans baisser la tête.';

  @override
  String get desc_quadbackward_ex =>
      'À quatre pattes. Poussez le sol et reculez les hanches vers les talons. Gardez le dos neutre, sans arrondir ni cambrer.';

  @override
  String get desc_quadrupedheadrot_ex =>
      'À quatre pattes. Tournez lentement la tête pour regarder par-dessus l\'épaule. Concentrez-vous sur le mouvement du cou.';

  @override
  String get desc_catcamel_ex =>
      'À quatre pattes. Arrondissez le dos vers le plafond (Chat), puis creusez le dos en regardant devant (Vache).';

  @override
  String get desc_quadforward_ex =>
      'À quatre pattes. Avancez le corps jusqu\'à ce que les épaules dépassent les poignets. Gardez le dos neutre.';

  @override
  String get desc_supineelechinrot_ex =>
      'Sur le dos, bras en haut. Rentrez le menton. Tournez lentement la tête de côté en gardant le menton rentré.';

  @override
  String get desc_supinechinele_ex =>
      'Sur le dos. Rentrez le menton (\'double menton\'). Ne décollez pas la tête, sentez la nuque s\'allonger.';

  @override
  String get desc_supine_headrot_ex =>
      'Sur le dos. Rentrez le menton et tournez la tête de gauche à droite. Ne levez pas le menton.';

  @override
  String get desc_supinechin_ex =>
      'Sur le dos. Rentrez le menton pour aligner le cou. Gardez l\'arrière de la tête au sol.';

  @override
  String get desc_supine_headelechin_ex =>
      'Sur le dos, levez la tête de 1-2cm. Regardez vos genoux et rentrez le menton. Tendez les mains vers les pieds.';

  @override
  String get desc_rhomboidstretchquadruped_ex =>
      'À quatre pattes. Passez un bras sous l\'aisselle opposée, paume vers le haut. Sentez l\'étirement du haut du dos.';

  @override
  String get desc_gluteusmaxfroglift_ex =>
      'Sur le dos, plantes de pieds jointes (grenouille). Levez les hanches vers le plafond en serrant les fesses.';

  @override
  String get desc_gluteusmaxdfkneflexleglift_ex =>
      'Sur le ventre, front sur les mains. Pliez un genou à 90°, pied flex. Levez la cuisse vers le plafond en serrant la fesse.';

  @override
  String get desc_gluteusmaxdfkneextleglift_ex =>
      'Sur le ventre. Jambe tendue, orteils vers le tibia. Levez la jambe vers le plafond avec la force des fessiers.';

  @override
  String get desc_gluteusmaxpfkneflexleglift_ex =>
      'Sur le ventre. Genou plié à 90°, pointes tendues. Levez la cuisse avec les fessiers.';

  @override
  String get desc_gluteusmaxopfkneextleglift_ex =>
      'Sur le ventre. Jambe tendue, pointes tendues. Levez la jambe avec les fessiers.';

  @override
  String get desc_gluteusmaxstandleglift_ex =>
      'Debout face au mur. Genou plié à 90°, levez la jambe en arrière avec le fessier. Gardez le torse stable.';

  @override
  String get desc_sitkneeupdown_ex =>
      'Assis, une jambe tendue. Faites de petits mouvements haut-bas avec la jambe tendue. Contractez la cuisse.';

  @override
  String get desc_sitkneeextband_ex =>
      'Assis, élastique à la cheville. Tendez le genou lentement. Contractez la cuisse.';

  @override
  String get desc_bridgekneeext_ex =>
      'Sur le dos, un genou plié, l\'autre tendu au sol. Levez la jambe tendue vers le plafond et redescendez.';

  @override
  String get desc_bridgekneeext_exhold =>
      'Sur le dos, un genou plié. Tendez l\'autre jambe et levez légèrement les hanches. Tenez la position.';

  @override
  String get desc_bridgekneeextcircle_ex =>
      'Sur le dos, un genou plié. Levez les hanches et la jambe tendue. Dessinez de petits cercles avec la jambe.';

  @override
  String get desc_towelkneeext_exhold =>
      'Assis jambes tendues, serviette roulée sous un genou. Pressez le genou contre la serviette en contractant la cuisse.';

  @override
  String get desc_foamkneeext_exhold =>
      'Assis, rouleau sous le genou. Tendez la jambe pour décoller le talon. Tenez la contraction.';

  @override
  String get desc_deadliftwallsingleleg_ex =>
      'Debout de côté au mur. Penchez le torse en avant en tendant une jambe en arrière. Gardez le dos droit.';

  @override
  String get desc_deadliftsingleleg_ex =>
      'Debout sur une jambe. Penchez le torse en avant en tendant l\'autre jambe en arrière. Revenez.';

  @override
  String get desc_deadliftsinglelegfixed_ex =>
      'Debout, un pied posé derrière sur une chaise. Penchez le torse en avant en gardant le dos droit.';

  @override
  String get desc_deadbug_ex =>
      'Sur le dos, bras et jambes levés. Tendez bras et jambe opposés vers le sol sans décoller le dos.';

  @override
  String get desc_balldeadbug_ex =>
      'Sur le dos, tenez une balle entre mains et genoux. Tendez bras et jambe opposés en gardant la balle en place.';

  @override
  String get desc_deadbugcore_ex =>
      'Sur le dos, genoux pliés. Expirez, plaquez le dos au sol. Tendez les jambes vers le plafond et bras devant. Tenez.';

  @override
  String get desc_ecalfraiseev_ex =>
      'Debout. Levez les talons en appuyant sur les bords extérieurs des pieds (petits orteils).';

  @override
  String get desc_incalfraise_ex =>
      'Debout. Levez les talons en appuyant vers l\'intérieur (comme si les plantes se regardaient).';

  @override
  String get desc_calrasie_ex =>
      'Debout. Levez les talons haut en appuyant sur les orteils. Redescendez lentement.';

  @override
  String get desc_kneeflecalfraise_ex =>
      'Debout, genoux légèrement pliés. Levez les talons en gardant les genoux pliés.';

  @override
  String get desc_heelraiseball_ex =>
      'Debout, balle entre les talons. Serrez la balle et levez les talons.';

  @override
  String get desc_obliquelunge_ex =>
      'Debout. Faites un pas en arrière croisé (révérence). Gardez le bassin face avant.';

  @override
  String get desc_reverselunge_ex =>
      'Debout. Faites un grand pas en arrière et descendez en fente. Revenez.';

  @override
  String get desc_minilunge_ex =>
      'Debout, pieds décalés. Pliez légèrement les genoux (mini fente).';

  @override
  String get desc_sidelunge_ex =>
      'Debout. Faites un grand pas sur le côté et asseyez-vous sur cette jambe. L\'autre reste tendue.';

  @override
  String get desc_forwardlunge_ex =>
      'Debout. Faites un pas en avant et descendez en fente. Poussez sur le talon avant pour revenir.';

  @override
  String get desc_lungetwistbackward_ex =>
      'Fente arrière. Tournez le torse vers la jambe avant.';

  @override
  String get desc_lungetwistforward_ex =>
      'Fente avant. Tournez le torse vers la jambe avant.';

  @override
  String get desc_neckstretcharmopen_ex =>
      'Assis ou debout. Tendez un bras sur le côté. Penchez la tête du côté opposé.';

  @override
  String get desc_necktractionocciput_ex =>
      'Mains derrière la tête. Tirez doucement la tête vers le haut en rentrant le menton.';

  @override
  String get desc_neckisometriclateral_ex =>
      'Poussez la tête contre votre main sur le côté, résistez sans bouger.';

  @override
  String get desc_neckisometricextension_ex =>
      'Poussez l\'arrière de la tête contre vos mains, résistez sans bouger.';

  @override
  String get desc_neckisometricrotation_ex =>
      'Essayez de tourner la tête contre votre main qui résiste.';

  @override
  String get desc_necktractionchin_ex =>
      'Poings sous le menton. Poussez doucement le menton vers le haut.';

  @override
  String get desc_neckextensionrange_ex =>
      'Mains sur la poitrine. Penchez la tête en arrière doucement.';

  @override
  String get desc_neckrotationrange_ex =>
      'Tournez la tête lentement d\'un côté puis de l\'autre.';

  @override
  String get desc_monsterwalkside_ex =>
      'Position squat avec élastique. Marchez sur le côté en gardant la tension.';

  @override
  String get desc_monsterwalkforward_ex =>
      'Position squat avec élastique. Marchez en avant en diagonale.';

  @override
  String get desc_monsterwalkstationaryforward_ex =>
      'Squat avec élastique. Avancez un pied puis revenez.';

  @override
  String get desc_ankleeversionseatedband_ex =>
      'Assis, élastique autour du pied. Poussez le pied vers l\'extérieur contre la résistance.';

  @override
  String get desc_ankleinversionseatedband_ex =>
      'Assis, élastique autour du pied. Tournez la plante du pied vers l\'intérieur.';

  @override
  String get desc_anklemobilitywriting_ex =>
      'Écrivez l\'alphabet en l\'air avec votre gros orteil.';

  @override
  String get desc_anklemobilitybandlunge_ex =>
      'Fente avec élastique tirant la cheville vers l\'arrière. Avancez le genou.';

  @override
  String get desc_anklemobilityplantarflexionband_ex =>
      'Assis, pointez le pied vers le bas contre l\'élastique.';

  @override
  String get desc_anklemobilitystandingdorsiflexionband_ex =>
      'Fente avec élastique tirant la cheville. Avancez le genou.';

  @override
  String get desc_anklemobilityseateddorsiflexionband_ex =>
      'Assis, tirez les orteils vers le tibia contre l\'élastique.';

  @override
  String get desc_footmuscle_rel =>
      'Roulez la plante du pied sur un outil de massage.';

  @override
  String get desc_seatbandrow_ex =>
      'Assis ou debout. Tirez l\'élastique en arrière en serrant les omoplates.';

  @override
  String get desc_bandhight_ex =>
      'Bras en haut avec élastique. Écartez les bras sur les côtés.';

  @override
  String get desc_bandpullquadruped_ex =>
      'À quatre pattes. Tirez l\'élastique avec un bras vers la hanche.';

  @override
  String get desc_bandpulltrunkextension_ex =>
      'Debout. Redressez le buste contre la résistance de l\'élastique.';

  @override
  String get desc_bandpulltrunkrotation_ex =>
      'Debout de côté. Tirez l\'élastique en diagonale haute en tournant le torse.';

  @override
  String get desc_bandpullapart_ex =>
      'Bras devant. Écartez l\'élastique horizontalement et en diagonale.';

  @override
  String get desc_bandpullstandingrow1_ex =>
      'Debout penché. Tirez l\'élastique vers les hanches (Rowing).';

  @override
  String get desc_bandpullstandingrow2_ex =>
      'Debout. Tirez l\'élastique vers l\'arrière, coudes près du corps.';

  @override
  String get desc_bandpullfacepull_ex =>
      'Tirez l\'élastique vers le visage, coudes hauts.';

  @override
  String get desc_briddog_ex =>
      'À quatre pattes. Tendez bras et jambe opposés.';

  @override
  String get desc_wallarmelev_ex =>
      'Dos au mur. Glissez les bras le long du mur vers le haut.';

  @override
  String get desc_wallarmelevheadrot_ex =>
      'Dos au mur. Levez un bras et tournez la tête vers la main.';

  @override
  String get desc_wallarmelevchinin_ex =>
      'Dos au mur, menton rentré. Levez un bras.';

  @override
  String get desc_wallfacingpushheadrot_ex =>
      'Face au mur, bras en haut. Tournez la tête.';

  @override
  String get desc_wallsilde_ex =>
      'Face au mur. Glissez les avant-bras vers le haut.';

  @override
  String get desc_bridgewband_ex => 'Pont avec élastique sur les hanches.';

  @override
  String get desc_bridgewball_ex => 'Pont avec balle entre les genoux.';

  @override
  String get desc_bridgeoneleglift_ex => 'Pont sur une jambe.';

  @override
  String get desc_bridge_ex => 'Relevé de bassin classique.';

  @override
  String get desc_antscalene_st =>
      'Mains sur clavicule. Tournez la tête et regardez en haut à l\'opposé.';

  @override
  String get desc_midscalene_st =>
      'Mains sur clavicule. Penchez la tête sur le côté.';

  @override
  String get desc_postscalene_st =>
      'Mains sur clavicule. Tournez la tête vers l\'aisselle du même côté.';

  @override
  String get desc_sideplank_ex => 'Gainage latéral sur l\'avant-bras.';

  @override
  String get desc_sideplankkneebenthalf_ex => 'Gainage latéral genoux pliés.';

  @override
  String get desc_sideplankkneeextendedhalf_ex =>
      'Gainage latéral jambes tendues.';

  @override
  String get desc_sideplankkneeextendedarmextended_ex =>
      'Gainage latéral bras levé.';

  @override
  String get desc_flexuppertrapezius_st =>
      'Assis, main sous la chaise. Tirez la tête vers l\'épaule opposée.';

  @override
  String get desc_sideuppertrapezius_st =>
      'Assis, main sous la chaise. Penchez la tête côté opposé.';

  @override
  String get desc_superman_ex =>
      'Sur le ventre. Levez bras et jambes simultanément.';

  @override
  String get desc_supermanoneleglift_ex =>
      'Sur le ventre. Levez bras et jambe opposés.';

  @override
  String get desc_ballwsquat_ex => 'Squat avec balle entre les genoux.';

  @override
  String get desc_squat_ex => 'Squat classique.';

  @override
  String get desc_widesquat_ex => 'Squat large (Sumo).';

  @override
  String get desc_minisquat_ex => 'Petit squat (45 degrés).';

  @override
  String get desc_smosquat_ex => 'Squat Sumo profond.';

  @override
  String get desc_dumbellsquat_ex => 'Squat avec haltère.';

  @override
  String get desc_squatonelegfixedquadriceps_ex =>
      'Squat bulgare (focus quadriceps).';

  @override
  String get desc_squatonelegfixedglute_ex => 'Squat bulgare (focus fessiers).';

  @override
  String get desc_achillesstretchwall_ex =>
      'Fente face au mur. Étirez le tendon d\'Achille.';

  @override
  String get desc_serratusanteriorpushpluselbow_ex =>
      'À quatre pattes sur coudes. Arrondissez le haut du dos.';

  @override
  String get desc_serratusanteriorpushplus_ex =>
      'À quatre pattes bras tendus. Poussez le sol pour écarter les omoplates.';

  @override
  String get desc_serratusanteriorsupinepushplusband_ex =>
      'Sur le dos avec élastique. Poussez les poings vers le plafond.';

  @override
  String get desc_serratusanteriorsupinepushplus_ex =>
      'Sur le dos. Poussez les bras vers le plafond.';

  @override
  String get desc_serratusanteriorstandingpushplusband_ex =>
      'Debout avec élastique. Poussez les bras vers l\'avant.';

  @override
  String get desc_shouldermoflexion_ex =>
      'Debout. Levez les bras devant jusqu\'en haut.';

  @override
  String get desc_shouldermoabduction_ex =>
      'Debout. Levez les bras sur les côtés.';

  @override
  String get desc_shouldermoir_ex =>
      'Mains dans le dos avec serviette. Glissez haut/bas.';

  @override
  String get desc_shouldermoext_ex =>
      'De côté au mur, bras arrière contre le mur. Faites un squat.';

  @override
  String get desc_chinsidelying_ex =>
      'Allongé sur le côté. Rentrez le menton et penchez la tête en arrière.';

  @override
  String get desc_piriformis_st =>
      'Sur le dos, cheville sur genou opposé. Tirez la jambe vers vous.';

  @override
  String get desc_iliopsoasstandingbandpull_ex =>
      'Debout, élastique aux pieds. Levez un genou.';

  @override
  String get desc_iliopsoaskettlebelllift_ex =>
      'Debout, pied dans kettlebell. Levez le genou.';

  @override
  String get desc_iliopsoassupinelegraise_ex =>
      'Sur le dos. Levez les jambes tendues.';

  @override
  String get desc_iliopsoasseatedbandpull_ex =>
      'Assis, élastique aux pieds. Tirez un genou.';

  @override
  String get desc_iliopsoasseatedabdbandpull_ex =>
      'Assis. Tirez un genou en l\'ouvrant sur le côté.';

  @override
  String get desc_jumpwsoft_ex => 'Saut avec atterrissage en douceur.';

  @override
  String get desc_calfstretchstairs_ex => 'Talons dans le vide sur une marche.';

  @override
  String get desc_calfstretchkneeflexion_st =>
      'Face au mur, genoux pliés. Étirement soléaire.';

  @override
  String get desc_calfstretchbandpull_ex =>
      'Assis, tirez le pied avec un élastique.';

  @override
  String get desc_calfstretchwall_ex => 'Face au mur, fente. Étirement mollet.';

  @override
  String get desc_calfstretchtowel_st =>
      'Assis, tirez le pied avec une serviette.';

  @override
  String get desc_gmedkneeflexlegup_ex =>
      'Sur le côté, genoux pliés. Levez la jambe.';

  @override
  String get desc_gmedkneeextlegup_ex =>
      'Sur le côté, jambe tendue. Levez la jambe.';

  @override
  String get desc_gmedbandflexlegup_ex =>
      'Sur le côté, genoux pliés avec élastique. Levez la jambe.';

  @override
  String get desc_gmedbandextlegup_ex =>
      'Sur le côté, jambe tendue avec élastique. Levez la jambe.';

  @override
  String get desc_gmedwall_ex =>
      'Fente latérale contre mur. Poussez le genou contre le mur.';

  @override
  String get desc_gmedbridge_ex => 'Pont avec élastique autour des genoux.';

  @override
  String get desc_gmedbandstand_ex =>
      'Debout, élastique aux genoux. Poussez les genoux vers l\'extérieur.';

  @override
  String get desc_kettleswing_ex => 'Swing avec Kettlebell.';

  @override
  String get desc_kettlesquat_ex => 'Squat avec Kettlebell.';

  @override
  String get desc_clamshell_ex =>
      'Sur le côté, genoux pliés. Ouvrez le genou (Coquillage).';

  @override
  String get desc_clamshellband_ex => 'Coquillage avec élastique.';

  @override
  String get desc_chintuckseated_ex => 'Assis. Rentrez le menton.';

  @override
  String get desc_chintuckplank_ex => 'En planche. Rentrez le menton.';

  @override
  String get desc_shortfoot_ex =>
      'Pied au sol. Rapprochez orteils et talon sans plier les orteils.';

  @override
  String get desc_footsciss_ex => 'Levez gros orteil / Levez autres orteils.';

  @override
  String get desc_flatfootexercisebandgrab_ex =>
      'Attrapez l\'élastique avec le gros orteil.';

  @override
  String get desc_flatfootexercisebandrockpaperscissors_ex =>
      'Levez les orteils contre l\'élastique.';

  @override
  String get desc_flatfootexercisetowelgrab_ex =>
      'Agrippez une serviette avec les orteils.';

  @override
  String get desc_onelegflatfootshortfoot_ex =>
      'Debout sur un pied. Faites l\'exercice pied court.';

  @override
  String get desc_plank_ex => 'Planche classique.';

  @override
  String get desc_plankhalf_ex => 'Planche sur les genoux.';

  @override
  String get desc_plankhalfkneebent_ex => 'Planche genoux pliés.';

  @override
  String get desc_hamstringstretchfigure4_st =>
      'Étirement ischio en chiffre 4.';

  @override
  String get desc_hamstringstretchtowel_st =>
      'Sur le dos, tirez la jambe tendue avec une serviette.';

  @override
  String get desc_hamstringstandingkneeflexion_ex =>
      'Debout, pliez le genou arrière avec élastique.';

  @override
  String get desc_hamstringpronekneeflexion_ex =>
      'Sur le ventre, pliez le genou avec élastique.';

  @override
  String get desc_supinelumbarkneepull_ex =>
      'Sur le dos, genoux à la poitrine.';

  @override
  String get desc_lumbarextensionhandwalk_ex =>
      'Sur le ventre. Marchez avec les mains.';

  @override
  String get desc_lumbarextensionsphinx_ex => 'Posture du Sphinx.';

  @override
  String get desc_lumbarextensionchin_ex =>
      'Sur le ventre, mains sous le menton.';

  @override
  String get desc_lumbarextensionelbowextension_ex => 'Cobra (bras tendus).';

  @override
  String get desc_rotatorcuff90abductionexternalrotation_ex =>
      'Rotation externe épaule bras à 90°.';

  @override
  String get desc_rotatorcuff90abductioninternalrotation_ex =>
      'Rotation interne épaule bras à 90°.';

  @override
  String get desc_rotatorcuffexternalrotation_ex =>
      'Rotation externe épaule coude au corps.';

  @override
  String get desc_rotatorcuffinternalrotation_ex =>
      'Rotation interne épaule coude au corps.';

  @override
  String get desc_rotatorcuffserratusinfraspinatus_ex =>
      'Mouvements bras avec élastique (Serratus/Infra).';

  @override
  String get desc_suboccipitalreleasefinger_rel =>
      'Massage base du crâne avec doigts.';

  @override
  String get desc_suboccipitalreleasefoamroller_rel =>
      'Massage base du crâne avec rouleau.';

  @override
  String get desc_scm_st => 'Étirement muscle du cou (SCM).';

  @override
  String get desc_thoracicmobilityflexion_ex =>
      'Assis, arrondissez le dos bras devant.';

  @override
  String get desc_thoracicmobilityelbowflexionextension_ex =>
      'Assis, mains derrière tête. Ouvrez/Fermez.';

  @override
  String get desc_thoracicmobilityarmextensionextension_ex =>
      'Assis, ouvrez les bras et la poitrine.';

  @override
  String get desc_foamthoracicext_ex => 'Extension dos sur rouleau.';

  @override
  String get desc_thoracicrotationquadruped_ex =>
      'À quatre pattes, main derrière tête. Tournez.';

  @override
  String get desc_thoracicmoseatopen_ex =>
      'Assis, ouvrez un bras vers l\'arrière.';

  @override
  String get desc_thoracicmoseatarmopen_ex =>
      'Assis bras devant. Tournez le torse.';

  @override
  String get desc_thoracicmoseated_ex =>
      'Assis mains derrière tête. Tournez le torse.';

  @override
  String get desc_thoracicrotarmopenquadruped_ex =>
      'À quatre pattes. Levez un bras vers le plafond.';

  @override
  String get desc_thoracicrotationfoamroller_ex =>
      'Sur le côté, genou sur rouleau. Ouvrez le bras.';

  @override
  String get desc_hiphingeballpushup_ex =>
      'Assis sur ballon. Penchez le buste en avant.';

  @override
  String get desc_hiphingefoamroller_ex =>
      'Debout avec rouleau. Penchez le buste (Hip Hinge).';

  @override
  String get desc_golflungetrunkrotation_ex =>
      'Fente avec haltère. Rotation du torse.';

  @override
  String get desc_golfbandtrunkrotation_ex =>
      'Fente avec élastique. Rotation du torse.';

  @override
  String get desc_golfholdingbandtrunkrotation_ex =>
      'Debout avec élastique. Rotation du torse.';

  @override
  String get desc_golfswing_ex => 'Swing de golf avec élastique.';

  @override
  String get desc_golfforwardmoveswing_ex => 'Swing avec pas en avant.';

  @override
  String get desc_golfsidemovetrunkrotation_ex =>
      'Pas latéral et rotation torse.';

  @override
  String get desc_golfstatictrunkrotation_ex => 'Rotation torse statique.';

  @override
  String get desc_golftrunkrotationstabilization_ex =>
      'Pont sur ballon avec rotation bras.';

  @override
  String get desc_golftrunkstabilization_ex => 'Pont sur ballon bras tendus.';

  @override
  String get desc_golffoamrollertrunkrotation_ex =>
      'Fente avec rouleau. Rotation torse.';

  @override
  String get desc_lungejack_ex => 'Fente sautée avec tape des mains.';

  @override
  String get desc_mountainclimber_ex => 'Mountain Climber.';

  @override
  String get desc_torsotwist_ex => 'Rotation du torse debout.';

  @override
  String get desc_bicyclecrunch_ex => 'Abdos bicyclette.';

  @override
  String get desc_skaterhops_ex => 'Sauts de patineur.';

  @override
  String get desc_stancejack_ex => 'Sauts écartés touché sol.';

  @override
  String get desc_slowburpee_ex => 'Burpee lent.';

  @override
  String get desc_sidelegraise_ex => 'Levé de jambe latérale debout.';

  @override
  String get desc_jumpingjack_ex => 'Jumping Jack.';

  @override
  String get desc_walkinginplace_ex => 'Marche sur place.';

  @override
  String get desc_jumpinplace_ex => 'Sauts sur place.';

  @override
  String get desc_jumpfrontarm_ex => 'Sauts bras devant.';

  @override
  String get desc_fastfeet_ex => 'Piétinement rapide.';

  @override
  String get desc_flyjack_ex => 'Sauts bras ouverts (Fly Jack).';

  @override
  String get desc_plankleglift_ex => 'Planche avec levé de jambe.';

  @override
  String get desc_highkneejack_ex => 'Montée de genoux avec tape.';

  @override
  String get desc_restcardiorunning_ex =>
      'Course légère sur place (Repos actif).';

  @override
  String get desc_crossovertoetouch_ex => 'Touché orteil croisé.';

  @override
  String get desc_trunkkick_ex => 'Coup de pied haut.';

  @override
  String get desc_trunkflex_ex => 'Flexion latérale du tronc.';

  @override
  String get cat_core => 'Stabilité Centre';

  @override
  String get cat_chin_tuck => 'Rentrer Menton';

  @override
  String get cat_neck => 'Exercices Cou';

  @override
  String get cat_chest_stretch => 'Étirement Poitrine';

  @override
  String get cat_thoracic_mobility => 'Mobilité Thoracique';

  @override
  String get cat_shoulder_stability => 'Stabilité Épaule';

  @override
  String get cat_band_pull => 'Tirage Élastique';

  @override
  String get cat_lumbar_flexion => 'Flexion Lombaire';

  @override
  String get cat_lumbar_extension => 'Extension Lombaire';

  @override
  String get cat_lower_body_stretch => 'Étirement Bas Corps';

  @override
  String get cat_hip_flexion => 'Flexion Hanche';

  @override
  String get cat_hip_adduction => 'Adduction Hanche';

  @override
  String get cat_quadriceps => 'Quadriceps';

  @override
  String get cat_iliopsoas => 'Psoas-Iliaque';

  @override
  String get cat_gluteus_maximus => 'Grand Fessier';

  @override
  String get cat_gluteus_medius => 'Moyen Fessier';

  @override
  String get cat_ankle_foot => 'Cheville/Pied';

  @override
  String get cat_flat_foot => 'Pied Plat';

  @override
  String get cat_quadruped => 'Quatre Pattes';

  @override
  String get cat_bridge => 'Pont';

  @override
  String get cat_clamshell => 'Coquillage';

  @override
  String get cat_plank => 'Planche';

  @override
  String get cat_lunge => 'Fente';

  @override
  String get cat_squat => 'Squat';

  @override
  String get cat_deadlift => 'Soulevé de Terre';

  @override
  String get cat_hip_hinge => 'Flexion Hanche';

  @override
  String get cat_monster_walk => 'Marche Monstre';

  @override
  String get cat_kettlebell => 'Kettlebell';

  @override
  String get cat_wall_exercise => 'Exercices Mur';

  @override
  String get cat_diet_short_term => 'Régime Court Terme';

  @override
  String get ex_hip_hinge_foamroller => 'Flexion Hanche (Rouleau)';

  @override
  String get ex_hip_hinge_ball_pushup => 'Flexion Hanche (Ballon)';

  @override
  String get ex_kettlebell_swing => 'Swing Kettlebell';

  @override
  String get ex_deadlift_single_leg => 'Soulevé Terre 1 Jambe';

  @override
  String get ex_deadlift_wall_single_leg => 'Soulevé Terre 1 Jambe (Mur)';

  @override
  String get ex_deadlift_single_leg_fixed => 'Soulevé Terre 1 Jambe (Fixe)';

  @override
  String get ex_thoracic_rot_quadruped => 'Rotation Thoracique (4 Pattes)';

  @override
  String get ex_thoracic_rot_arm_open_quad => 'Rot. Thoracique Bras Ouvert';

  @override
  String get ex_thoracic_rot_foamroller => 'Rot. Thoracique (Rouleau)';

  @override
  String get ex_thoracic_rot_seated => 'Rot. Thoracique (Assis)';

  @override
  String get ex_thoracic_rot_seat_open => 'Rot. Thoracique (Assis Ouvert)';

  @override
  String get ex_thoracic_rot_seat_arm_open => 'Rot. Thoracique Bras Ouvert';

  @override
  String get ex_foam_thoracic_ext => 'Ext. Thoracique (Rouleau)';

  @override
  String get ex_thoracic_mobility_flex => 'Mobilité Thoracique (Flex)';

  @override
  String get ex_thoracic_mobility_elbow_flex_ext =>
      'Mobilité Thoracique (Coudes)';

  @override
  String get ex_thoracic_mobility_arm_ext_ext => 'Mobilité Thoracique (Bras)';

  @override
  String get ex_band_pull_trunk_ext => 'Tirage Élastique (Ext Tronc)';

  @override
  String get ex_cat_camel => 'Chat-Vache';

  @override
  String get ex_supine_lumbar_knee_pull => 'Flexion Lombaire (Genoux)';

  @override
  String get ex_pelvic_posterior_tilt => 'Bascule Bassin Arrière';

  @override
  String get ex_trunk_flex => 'Flexion Latérale Tronc';

  @override
  String get ex_crossover_toe_touch => 'Touché Orteil Croisé';

  @override
  String get ex_foot_muscle_massage => 'Massage Pied';

  @override
  String get ex_short_foot => 'Pied Court';

  @override
  String get ex_one_leg_short_foot => 'Pied Court 1 Jambe';

  @override
  String get ex_ankle_inversion_seated_band => 'Inversion Cheville (Élastique)';

  @override
  String get ex_towel_grab => 'Agripper Serviette';

  @override
  String get ex_band_grab => 'Agripper Élastique';

  @override
  String get ex_foot_rock_paper_scissors => 'Pierre-Papier-Ciseaux Pied';

  @override
  String get ex_band_foot_rock_paper_scissors => 'PPC Pied (Élastique)';

  @override
  String get ex_clamshell => 'Coquillage';

  @override
  String get ex_clamshell_band => 'Coquillage (Élastique)';

  @override
  String get ex_gmed_knee_flex_leg_up => 'Moyen Fessier Genou Plié';

  @override
  String get ex_gmed_band_flex_leg_up => 'Moyen Fessier Genou Plié (Élastique)';

  @override
  String get ex_kettlebell_squat => 'Squat Kettlebell';

  @override
  String get ex_iliopsoas_standing_band_pull => 'Tirage Psoas Debout';

  @override
  String get ex_iliopsoas_kettlebell_lift => 'Levé Psoas Kettlebell';

  @override
  String get ex_iliopsoas_supine_leg_raise => 'Levé Jambe Couché';

  @override
  String get ex_iliopsoas_seated_band_pull => 'Tirage Psoas Assis';

  @override
  String get ex_iliopsoas_seated_abd_band_pull => 'Tirage Psoas Assis Abd';

  @override
  String get ex_foam_hip_flex_knee_flex => 'Flexion Hanche (Rouleau)';

  @override
  String get ex_foam_hip_flex_knee_ext => 'Extension Hanche (Rouleau)';

  @override
  String get ex_squat => 'Squat';

  @override
  String get ex_wide_squat => 'Squat Large';

  @override
  String get ex_mini_squat => 'Mini Squat';

  @override
  String get ex_sumo_squat => 'Squat Sumo';

  @override
  String get ex_dumbbell_squat => 'Squat Haltère';

  @override
  String get ex_ball_squat => 'Squat Ballon';

  @override
  String get ex_squat_one_leg_fixed_quad => 'Squat 1 Jambe (Quadriceps)';

  @override
  String get ex_squat_one_leg_fixed_glute => 'Squat 1 Jambe (Fessier)';

  @override
  String get ex_lumbar_ext_sphinx => 'Ext Lombaire (Sphinx)';

  @override
  String get ex_lumbar_ext_elbow_ext => 'Ext Lombaire (Coudes)';

  @override
  String get ex_lumbar_ext_hand_walk => 'Ext Lombaire (Marche Mains)';

  @override
  String get ex_lumbar_ext_chin => 'Ext Lombaire (Menton)';

  @override
  String get ex_superman => 'Superman';

  @override
  String get ex_superman_one_leg => 'Superman (1 Jambe)';

  @override
  String get ex_bird_dog => 'Bird Dog';

  @override
  String get ex_pelvic_anterior_tilt => 'Bascule Bassin Avant';

  @override
  String get ex_plank => 'Planche';

  @override
  String get ex_plank_half => 'Demi-Planche';

  @override
  String get ex_plank_half_knee_bent => 'Demi-Planche Genoux';

  @override
  String get ex_side_plank => 'Gainage Latéral';

  @override
  String get ex_side_plank_knee_bent_half => 'Gainage Latéral Genoux';

  @override
  String get ex_side_plank_knee_ext_half => 'Gainage Latéral Jambes';

  @override
  String get ex_side_plank_knee_ext_arm_ext => 'Gainage Latéral Bras Levé';

  @override
  String get ex_bridge => 'Pont';

  @override
  String get ex_bridge_one_leg => 'Pont 1 Jambe';

  @override
  String get ex_bridge_band => 'Pont (Élastique)';

  @override
  String get ex_bridge_ball => 'Pont (Ballon)';

  @override
  String get ex_hip_adductor_bridge_ball => 'Pont Adducteur (Ballon)';

  @override
  String get ex_gmed_bridge => 'Pont Moyen Fessier';

  @override
  String get ex_bridge_knee_ext => 'Pont Ext Genou';

  @override
  String get ex_bridge_knee_ext_hold => 'Pont Ext Genou (Maintien)';

  @override
  String get ex_bridge_knee_ext_circle => 'Pont Ext Genou (Cercle)';

  @override
  String get ex_wall_slide => 'Glissement Mur';

  @override
  String get ex_wall_arm_elev => 'Élévation Bras Mur';

  @override
  String get ex_wall_arm_elev_chin_in => 'Élévation Bras (Menton)';

  @override
  String get ex_wall_arm_elev_head_rot => 'Élévation Bras (Tête)';

  @override
  String get ex_wall_head_rot => 'Rotation Tête Mur';

  @override
  String get ex_gmed_wall => 'Moyen Fessier Mur';

  @override
  String get ex_calf_stretch_wall => 'Étirement Mollet Mur';

  @override
  String get ex_achilles_stretch_wall => 'Étirement Achille Mur';

  @override
  String get ex_chest_stretch_wall => 'Étirement Poitrine Mur';

  @override
  String get ex_band_pull_apart => 'Écarté Élastique';

  @override
  String get ex_band_pull_standing_row_1 => 'Rowing Debout 1';

  @override
  String get ex_band_pull_standing_row_2 => 'Rowing Debout 2';

  @override
  String get ex_band_face_pull => 'Face Pull';

  @override
  String get ex_band_pull_trunk_rot => 'Tirage Rotation Tronc';

  @override
  String get ex_band_pull_quadruped => 'Tirage Quatre Pattes';

  @override
  String get ex_ankle_eversion_seated_band => 'Éversion Cheville (Assis)';

  @override
  String get ex_ankle_mobility_writing => 'Mobilité Cheville (Écriture)';

  @override
  String get ex_ankle_mobility_band_lunge => 'Mobilité Cheville (Fente)';

  @override
  String get ex_ankle_mobility_standing_dorsi_band => 'Dorsiflexion Debout';

  @override
  String get ex_ankle_mobility_plantar_band => 'Flexion Plantaire';

  @override
  String get ex_in_calf_raise => 'Montée Mollet Int';

  @override
  String get ex_e_calf_raise_ev => 'Montée Mollet Ext';

  @override
  String get ex_calf_stretch_knee_flex => 'Étirement Mollet (Plié)';

  @override
  String get ex_calf_raise => 'Montée Mollet';

  @override
  String get ex_heel_raise_ball => 'Montée Talon (Balle)';

  @override
  String get ex_knee_flex_calf_raise => 'Montée Mollet Genou Plié';

  @override
  String get ex_monster_walk_side => 'Marche Monstre Latérale';

  @override
  String get ex_monster_walk_forward => 'Marche Monstre Avant';

  @override
  String get ex_monster_walk_stationary_forward => 'Marche Monstre Sur Place';

  @override
  String get ex_neck_iso_lateral => 'Iso Cou Latéral';

  @override
  String get ex_neck_iso_extension => 'Iso Cou Extension';

  @override
  String get ex_neck_iso_rotation => 'Iso Cou Rotation';

  @override
  String get ex_neck_ext_range => 'Amplitude Ext Cou';

  @override
  String get ex_neck_rot_range => 'Amplitude Rot Cou';

  @override
  String get ex_suboccipital_rel_finger => 'Relâchement Crâne (Doigts)';

  @override
  String get ex_suboccipital_rel_foamroller => 'Relâchement Crâne (Rouleau)';

  @override
  String get ex_scm_stretch => 'Étirement SCM';

  @override
  String get ex_levator_scap_stretch => 'Étirement Élévateur Omoplate';

  @override
  String get ex_upper_trap_stretch_front => 'Étirement Trapèze (Avant)';

  @override
  String get ex_upper_trap_stretch_side => 'Étirement Trapèze (Côté)';

  @override
  String get ex_mid_scalene_stretch => 'Étirement Scalène Moyen';

  @override
  String get ex_post_scalene_stretch => 'Étirement Scalène Post';

  @override
  String get ex_ant_scalene_stretch => 'Étirement Scalène Ant';

  @override
  String get ex_neck_stretch_arm_open => 'Étirement Cou Bras Ouvert';

  @override
  String get ex_neck_traction_occiput => 'Traction Cou (Occiput)';

  @override
  String get ex_neck_traction_chin => 'Traction Cou (Menton)';

  @override
  String get ex_mini_lunge => 'Mini Fente';

  @override
  String get ex_forward_lunge => 'Fente Avant';

  @override
  String get ex_reverse_lunge => 'Fente Arrière';

  @override
  String get ex_side_lunge => 'Fente Latérale';

  @override
  String get ex_oblique_lunge => 'Fente Oblique';

  @override
  String get ex_lunge_twist_forward => 'Fente Rotation Avant';

  @override
  String get ex_lunge_twist_backward => 'Fente Rotation Arrière';

  @override
  String get ex_chest_stretch_lunge => 'Étirement Poitrine Fente';

  @override
  String get ex_glute_max_frog_lift => 'Relevé Fessier Grenouille';

  @override
  String get ex_prone_leg_raise => 'Levé Jambe Ventre';

  @override
  String get ex_glute_max_df_knee_flex_lift => 'Relevé Fessier (Plié)';

  @override
  String get ex_glute_max_df_knee_ext_lift => 'Relevé Fessier (Tendu)';

  @override
  String get ex_glute_max_pf_knee_flex_lift => 'Relevé Fessier (Pointe)';

  @override
  String get ex_glute_max_pf_knee_ext_lift => 'Relevé Fessier (Tendu Pte)';

  @override
  String get ex_glute_max_stand_lift => 'Relevé Fessier Debout';

  @override
  String get ex_quad_forward => 'Quatre Pattes Avant';

  @override
  String get ex_quad_backward => 'Quatre Pattes Arrière';

  @override
  String get ex_scap_mo_quad_backward => 'Mobilité Omoplate Arrière';

  @override
  String get ex_quadruped_chin => 'Menton Quatre Pattes';

  @override
  String get ex_quadruped_head_rot => 'Rotation Tête Quatre Pattes';

  @override
  String get ex_lat_stretch_quad => 'Étirement Dorsal (4 Pattes)';

  @override
  String get ex_rhomboid_stretch_quad => 'Étirement Rhomboïde';

  @override
  String get ex_cervical_retraction => 'Rétraction Cervicale';

  @override
  String get ex_supine_chin => 'Menton Couché';

  @override
  String get ex_chin_tuck_seated => 'Menton Assis';

  @override
  String get ex_chin_side_lying => 'Menton Côté';

  @override
  String get ex_chin_tuck_plank => 'Menton Planche';

  @override
  String get ex_supine_chin_elev => 'Élévation Menton Couché';

  @override
  String get ex_supine_head_elev_chin => 'Levé Tête Menton';

  @override
  String get ex_deadbug_core => 'Deadbug Centre';

  @override
  String get ex_ball_deadbug => 'Deadbug Ballon';

  @override
  String get ex_deadbug => 'Deadbug';

  @override
  String get ex_bicycle_crunch => 'Abdos Bicyclette';

  @override
  String get ex_adductor_frog_stretch => 'Étirement Grenouille';

  @override
  String get ex_adductor_backward_stretch => 'Étirement Adducteur Arrière';

  @override
  String get ex_hip_adductor_side_plank_1 => 'Gainage Latéral Adducteur 1';

  @override
  String get ex_hip_adductor_side_plank_2 => 'Gainage Latéral Adducteur 2';

  @override
  String get ex_hip_adductor_side_leg_raise => 'Levé Jambe Latéral Adducteur';

  @override
  String get ex_foam_hip_adduct_frog => 'Adducteur Grenouille Rouleau';

  @override
  String get ex_hip_flexor_stretch => 'Étirement Fléchisseur Hanche';

  @override
  String get ex_foam_hip_flex_stretch => 'Étirement Hanche Rouleau';

  @override
  String get ex_foam_hip_rf_stretch => 'Étirement Quadriceps Rouleau';

  @override
  String get ex_chest_stretch_arm_lunge => 'Étirement Poitrine Bras Fente';

  @override
  String get ex_piriformis_stretch => 'Étirement Piriforme';

  @override
  String get ex_foam_hip_relax => 'Relaxation Hanche Rouleau';

  @override
  String get ex_hamstring_stretch_figure4 => 'Étirement Ischio Chiffre 4';

  @override
  String get ex_hamstring_stretch_towel => 'Étirement Ischio Serviette';

  @override
  String get ex_tfl_stretch => 'Étirement TFL';

  @override
  String get ex_tfl_roll_release => 'Massage TFL';

  @override
  String get ex_calf_stretch_towel => 'Étirement Mollet Serviette';

  @override
  String get ex_calf_stretch_stairs => 'Étirement Mollet Marches';

  @override
  String get ex_towel_knee_ext_hold => 'Ext Genou Serviette';

  @override
  String get ex_foam_knee_ext_hold => 'Ext Genou Rouleau';

  @override
  String get ex_sit_knee_up_down => 'Genou Haut-Bas Assis';

  @override
  String get ex_sit_knee_ext => 'Ext Genou Assis';

  @override
  String get ex_sit_knee_ext_band => 'Ext Genou Assis (Élastique)';

  @override
  String get ex_side_leg_raise => 'Levé Jambe Latéral';

  @override
  String get ex_gmed_knee_ext_leg_up => 'Levé Jambe Tendu Moyen Fes.';

  @override
  String get ex_gmed_band_ext_leg_up => 'Levé Jambe Tendu (Élastique)';

  @override
  String get ex_gmed_band_stand => 'Moyen Fessier Debout';

  @override
  String get ex_rotator_ext_rot => 'Coiffe Rotateurs Ext';

  @override
  String get ex_rotator_int_rot => 'Coiffe Rotateurs Int';

  @override
  String get ex_rotator_90abd_ext_rot => 'Coiffe Rotateurs 90 Ext';

  @override
  String get ex_rotator_90abd_int_rot => 'Coiffe Rotateurs 90 Int';

  @override
  String get ex_rotator_serratus_infra => 'Coiffe Serratus/Infra';

  @override
  String get ex_scap_stabil_90t => 'Stabil Omoplate 90T';

  @override
  String get ex_scap_stabil_90w => 'Stabil Omoplate 90W';

  @override
  String get ex_scap_stabil_ut_inhibit => 'Stabil Omoplate Relax';

  @override
  String get ex_scap_stabil_ut_active => 'Stabil Omoplate Active';

  @override
  String get ex_scap_retraction => 'Rétraction Omoplate';

  @override
  String get ex_serratus_push_plus_elbow => 'Push Plus Coudes';

  @override
  String get ex_serratus_push_plus => 'Push Plus';

  @override
  String get ex_serratus_supine_push_plus_band =>
      'Push Plus Couché (Élastique)';

  @override
  String get ex_serratus_supine_push_plus => 'Push Plus Couché';

  @override
  String get ex_serratus_stand_push_plus_band => 'Push Plus Debout (Élastique)';

  @override
  String get ex_prone_ii => 'Ventre II';

  @override
  String get ex_prone_t => 'Ventre T';

  @override
  String get ex_prone_w => 'Ventre W';

  @override
  String get ex_prone_y => 'Ventre Y';

  @override
  String get ex_shoulder_mo_flex => 'Mobilité Épaule Flex';

  @override
  String get ex_shoulder_mo_abd => 'Mobilité Épaule Abd';

  @override
  String get ex_shoulder_mo_ir => 'Mobilité Épaule Rot Int';

  @override
  String get ex_shoulder_mo_ext => 'Mobilité Épaule Ext';

  @override
  String get ex_walking_in_place => 'Marche Sur Place';

  @override
  String get ex_jump_in_place => 'Saut Sur Place';

  @override
  String get ex_jump_front_arm => 'Saut Bras Avant';

  @override
  String get ex_slow_burpee => 'Burpee Lent';

  @override
  String get ex_fly_jack => 'Fly Jack';

  @override
  String get ex_mountain_climber => 'Mountain Climber';

  @override
  String get ex_high_knee_jack => 'Montée Genoux Tape';

  @override
  String get ex_fast_feet => 'Pieds Rapides';

  @override
  String get ex_jumping_jack => 'Jumping Jack';

  @override
  String get ex_plank_leg_lift => 'Planche Levé Jambe';

  @override
  String get ex_plank_full => 'Planche Complète';

  @override
  String get ex_lunge_jack => 'Fente Sautée';

  @override
  String get ex_skater_hops => 'Sauts Patineur';

  @override
  String get ex_trunk_kick => 'Coup de Pied';

  @override
  String get ex_stance_jack => 'Stance Jack';

  @override
  String get ex_torso_twist => 'Torsion Torse';

  @override
  String get ex_torso_stretch => 'Étirement Torse';

  @override
  String get ex_hip_stretch => 'Étirement Hanche';

  @override
  String get ex_hamstring_stretch => 'Étirement Ischio';

  @override
  String get ex_neck_stretch => 'Étirement Cou';

  @override
  String get ex_golf_lunge_trunk_rot => 'Golf Fente Rot Tronc';

  @override
  String get ex_golf_band_trunk_rot => 'Golf Élastique Rot Tronc';

  @override
  String get ex_golf_holding_band_trunk_rot => 'Golf Maintien Rot Tronc';

  @override
  String get ex_golf_swing => 'Swing Golf';

  @override
  String get ex_golf_fwd_move_trunk_rot => 'Golf Mvt Avant Rot';

  @override
  String get ex_golf_fwd_move_swing => 'Golf Mvt Avant Swing';

  @override
  String get ex_golf_side_move_trunk_rot => 'Golf Mvt Latéral Rot';

  @override
  String get ex_golf_static_trunk_rot => 'Golf Rot Tronc Statique';

  @override
  String get ex_golf_trunk_rot_stabil => 'Golf Stabil Rot Tronc';

  @override
  String get ex_golf_trunk_stabil => 'Golf Stabil Tronc';

  @override
  String get ex_golf_foam_trunk_rot => 'Golf Rot Tronc Rouleau';

  @override
  String get ex_supine_head_rot => 'Rotation Tête Couché';

  @override
  String get ex_supine_ele_chin_rot => 'Rot Menton Levé Couché';

  @override
  String get ex_vmo_strengthen => 'Renforcement Vaste Interne';

  @override
  String get ex_ankle_mobility_seated_dorsi_band =>
      'Dorsiflexion Assis (Élastique)';

  @override
  String get ex_foam_hip_circle => 'Cercle Hanche (Rouleau)';

  @override
  String get ex_foam_hip_one_circle => 'Cercle 1 Jambe (Rouleau)';

  @override
  String get ex_heel_goblet_squat => 'Squat Talons Surélevés';

  @override
  String get ex_calf_stretch_band_pull => 'Étirement Mollet (Élastique)';

  @override
  String get ex_band_foot_rock_paper_scissors_alt =>
      'PPC Pied Alterné (Élastique)';

  @override
  String get ex_hamstring_stand_knee_flex => 'Ischio Debout Genou Plié';

  @override
  String get ex_hamstring_prone_knee_flex => 'Ischio Ventre Genou Plié';

  @override
  String get ex_rest_cardio_running => 'Repos Cardio (Course)';

  @override
  String get ex_jump_soft_landing => 'Saut Réception Douce';

  @override
  String get ex_ces => 'Exercices Recommandés Cou Plat';

  @override
  String get ex_cfs => 'Exercices Recommandés Tête en Avant';

  @override
  String get ex_tes => 'Exercices Recommandés Dos Plat';

  @override
  String get ex_tfs => 'Exercices Recommandés Dos Rond';

  @override
  String get ex_les => 'Exercices Recommandés Dos Cambré';

  @override
  String get ex_lfs => 'Exercices Recommandés Dos Plat (Lomb)';

  @override
  String get ex_pat => 'Exercices Bascule Bassin Avant';

  @override
  String get ex_ppt => 'Exercices Bascule Bassin Arrière';

  @override
  String get ex_hadds => 'Exercices Adduction Hanche';

  @override
  String get ex_habds => 'Exercices Abduction Hanche';

  @override
  String get ex_kval => 'Exercices Genoux en X';

  @override
  String get ex_kvar => 'Exercices Jambes Arquées';

  @override
  String get ex_ps => 'Exercices Pieds Plats';

  @override
  String get ex_ss => 'Exercices Pieds Creux';

  @override
  String get dateLabel => 'Date';

  @override
  String get value => 'Valeur';

  @override
  String get diagnosisName => 'Nom Analyse';

  @override
  String get pdfGenerating => 'Génération du Rapport PDF...';

  @override
  String get viewCustomExercise => 'Voir Exercices Recommandés';

  @override
  String get m_biceps_femoris_short => 'Biceps fémoral (chef court)';

  @override
  String get m_tfl => 'TFL (Tenseur du fascia lata)';

  @override
  String get m_lat_gastrocnemius => 'Gastrocnémien latéral';

  @override
  String get m_soleus => 'Soléaire';

  @override
  String get m_gluteus_med_max => 'Moyen/Grand Fessier';

  @override
  String get m_medial_hamstring => 'Ischio-jambier médian';

  @override
  String get m_gracilis => 'Gracile';

  @override
  String get m_sartorius => 'Sartorius';

  @override
  String get m_popliteus => 'Poplité';

  @override
  String get m_biceps_femoris => 'Biceps fémoral';

  @override
  String get m_peroneal => 'Péroniers';

  @override
  String get m_gluteus_medius => 'Moyen Fessier';

  @override
  String get m_tibialis_ant_post => 'Tibial antérieur/postérieur';

  @override
  String get m_adductor => 'Adducteurs';

  @override
  String get m_vastus_lateralis => 'Vaste latéral';

  @override
  String get m_gluteus_maximus => 'Grand Fessier';

  @override
  String get m_vmo => 'VMO (Vaste interne)';

  @override
  String get m_gluteus_minimus => 'Petit Fessier';

  @override
  String get m_piriformis => 'Piriforme';

  @override
  String get m_rectus_abdominis => 'Grand droit';

  @override
  String get m_ext_oblique => 'Oblique externe';

  @override
  String get m_hip_flexor => 'Fléchisseurs hanche';

  @override
  String get m_gastrocnemius => 'Gastrocnémien';

  @override
  String get m_core_stabilizers => 'Stabilisateurs profonds';

  @override
  String get m_erector_spinae => 'Érecteurs du rachis';

  @override
  String get m_hamstrings => 'Ischio-jambiers';

  @override
  String get m_latissimus_dorsi => 'Grand dorsal';

  @override
  String get m_teres_major => 'Grand rond';

  @override
  String get m_pectoralis => 'Pectoraux';

  @override
  String get m_mid_low_trapezius => 'Trapèze Moyen/Inférieur';

  @override
  String get m_rhomboids => 'Rhomboïdes';

  @override
  String get m_rotator_cuff => 'Coiffe des rotateurs';

  @override
  String get m_ant_tibialis => 'Tibial antérieur';

  @override
  String get ex_golf_xfactor => 'Exercice Facteur X';

  @override
  String get ex_golf_thoracic => 'Mobilité Thoracique (Rotation)';

  @override
  String get ex_golf_pelvic => 'Exercice Rotation Bassin';

  @override
  String get ex_golf_sway => 'Correction Décalage/Glissement';

  @override
  String get ex_golf_spine => 'Maintien Angle Colonne';

  @override
  String get ex_golf_head => 'Stabilisation Tête/Cou';

  @override
  String get ex_golf_lower => 'Stabilisation Bas du Corps';

  @override
  String get golfExcellentSwing => 'Excellent Swing !';

  @override
  String get golfPhaseFollowThroughShort => 'Follow\nThrough';

  @override
  String get golfPhaseTakeawayShort => 'Take\nAway';

  @override
  String get golfPhaseBackswingShort => 'Back\nSwing';

  @override
  String get golfPhaseDownswingShort => 'Down\nSwing';

  @override
  String get premiumRequired => 'Premium Requis';

  @override
  String get premiumContentDesc =>
      'Abonnement requis pour utiliser cette fonction.';

  @override
  String get subscribeNow => 'S\'abonner pour tout débloquer';

  @override
  String get restorePurchase => 'Restaurer l\'achat';

  @override
  String get subscriptionActive => 'Vous êtes membre Premium.';

  @override
  String get lockedFeature => 'Verrouillé';

  @override
  String get diyExerciseCreationTitle => 'Créer Exercice Perso';

  @override
  String get exerciseTitleLabel => 'Titre de l\'Exercice';

  @override
  String get exerciseTitleHint => 'Entrez le titre';

  @override
  String get exerciseDescriptionLabel => 'Description (Guide Vocal)';

  @override
  String get exerciseDescriptionHint =>
      'Texte lu pendant l\'exercice.\nEx: Gardez le dos droit et descendez lentement.';

  @override
  String get editExerciseTitle => 'Modifier l\'Exercice';

  @override
  String get youtubeLinkLabel => 'Lien YouTube (Optionnel)';

  @override
  String get loadButton => 'Charger';

  @override
  String get sttUnavailable => 'Reconnaissance vocale indisponible.';

  @override
  String get sttPermissionError => 'Erreur permission vocale.';

  @override
  String get voiceInputTooltip => 'Entrée Vocale';

  @override
  String get invalidYoutubeUrl => 'Lien YouTube invalide.';

  @override
  String get diyInputError => 'Veuillez entrer un titre et choisir une vidéo.';

  @override
  String get diyDefaultDescription => 'Description personnalisée';

  @override
  String get selectVideoPrompt => 'Touchez l\'écran pour choisir une vidéo';

  @override
  String get checkResult => 'Voir Résultat';

  @override
  String get retake => 'Reprendre';

  @override
  String get photocomplete => 'Terminé';

  @override
  String get levelAligned => 'Niveau Aligné';

  @override
  String get levelNotAligned => 'Niveau Non Aligné';

  @override
  String get heightLabel => 'Taille';

  @override
  String get editLandmarks => 'Modifier Points';

  @override
  String get landmarkEditInstructions =>
      'Glissez Point/Texte pour ajuster.\nUtilisez le pavé pour bouger/zoomer.';

  @override
  String get selectAnalysisMode => 'Mode d\'Analyse';

  @override
  String get analysisModeDesc =>
      'Choisissez entre Correction ou Analyse Rapide.';

  @override
  String get quickAnalysis => 'Analyse Rapide';

  @override
  String get redDotCorrection => 'Correction Points Rouges';

  @override
  String get noPoseDetected => 'Aucune pose détectée.';

  @override
  String get videoCameraAnalysisError => 'Erreur analyse vidéo';

  @override
  String get filterEye => 'Œil';

  @override
  String get filterNose => 'Nez';

  @override
  String get filterMouth => 'Bouche';

  @override
  String get filterEar => 'Oreille';

  @override
  String get filterFinger => 'Doigts';

  @override
  String get filterUpperBody => 'Haut du Corps';

  @override
  String get filterLowerBody => 'Bas du Corps';

  @override
  String get filterLeft => 'Gauche';

  @override
  String get filterRight => 'Droit';

  @override
  String get asymmetry => 'Asymétrie';

  @override
  String get isHigher => 'est plus haut';

  @override
  String get savedToGallery => 'Enregistré dans la galerie';

  @override
  String get descMildCFS =>
      'La tête est légèrement en avant, commençant à fatiguer le cou. De bonnes habitudes et des étirements sont nécessaires.';

  @override
  String get mild => 'Léger';

  @override
  String get levelNotAlignedGallerySkip =>
      'L\'image n\'a pas été enregistrée car elle n\'était pas de niveau.';

  @override
  String get psisDescription => 'EIPS (Épine Iliaque Postéro-Supérieure)';

  @override
  String get asisDescription => 'EIAS (Épine Iliaque Antéro-Supérieure)';

  @override
  String get addPelvisPoint => 'Ajouter Point Bassin';

  @override
  String touchLocationMessage(Object point) {
    return 'Touchez l\'emplacement de $point.';
  }

  @override
  String pointSetMessage(Object point) {
    return '$point défini.';
  }

  @override
  String touchScreenMessage(Object point) {
    return 'Touchez l\'emplacement $point sur l\'écran.';
  }

  @override
  String get officialYoutube => 'YouTube Officiel HPE';

  @override
  String get privacyPolicy => 'Politique de Confidentialité';

  @override
  String get termsConditions => 'Conditions Générales';

  @override
  String get instructionPrecaution7 =>
      '7. Attention : N\'appuyez PAS sur recadrer pendant l\'ajustement des points. Les positions peuvent changer.';

  @override
  String get actionConfirmStart => 'Confirmer & Démarrer';

  @override
  String get actionDoNotShowAgain => 'Ne plus afficher';

  @override
  String get postureTypeTitle => 'Type de Posture Corporelle (Profil)';

  @override
  String get typeSwayBack => 'Posture Sway-Back (Dos voûté en arrière)';

  @override
  String get typeFlatBack => 'Posture Dos Plat';

  @override
  String get typeKyphosisLordosis => 'Posture Dos Rond-Cambré';

  @override
  String get typeMilitary => 'Posture Militaire';

  @override
  String get typeNormal => 'Alignement Latéral Normal';

  @override
  String get descSwayBack =>
      'Le bassin est décalé vers l\'avant, avec des lombaires plates et le haut du dos arrondi.';

  @override
  String get descFlatBack =>
      'Perte de la courbure lombaire naturelle (bas du dos plat). Absorption des chocs réduite.';

  @override
  String get descKyphosisLordosis =>
      'Courbures exagérées en haut (Dos rond) et en bas (Dos cambré).';

  @override
  String get descMilitary =>
      'Poitrine relevée et dos très cambré. Forte tension musculaire.';

  @override
  String get upperBack => 'Haut du dos';

  @override
  String get waist => 'Taille';

  @override
  String get analysisStandards => 'Normes d\'Analyse';

  @override
  String get staticAnalysis => 'Posture Statique';

  @override
  String get squatAnalysis => 'Overhead Squat';

  @override
  String get specialAnalysis => 'Analyse Spéciale';

  @override
  String get standardItem => 'Élément';

  @override
  String get standardCriteria => 'Critères';

  @override
  String get standardCondition => 'Condition/Résultat';

  @override
  String get swayRatio => 'Ratio d\'Oscillation';

  @override
  String get newVersionAvailable => 'Une nouvelle version est disponible';

  @override
  String get updateRequiredMessage =>
      'Pour assurer un meilleur service,\nveuillez mettre à jour l\'application.';

  @override
  String get goToStore => 'Aller sur Google Play Store';

  @override
  String get tkaNormalTitle => 'Dos Rond (Thoracique)';

  @override
  String get llaNormalTitle => 'Dos Cambré (Lombaire)';

  @override
  String get ptaNormalTitle => 'Bascule du Bassin';

  @override
  String get kneeAlignmentTitle => 'Alignement Genoux';

  @override
  String get ohsaHipFlexionDepth => 'Profondeur du Squat';

  @override
  String get ohsaDepthInsufficient => 'Profondeur Insuffisante';

  @override
  String get ohsaDorsiflexionLeft => 'Flexion Dorsale Cheville G';

  @override
  String get ohsaDorsiflexionRight => 'Flexion Dorsale Cheville D';

  @override
  String get ohsaDorsiflexionNormal => 'Plus de 15°';

  @override
  String get ohsaMobilityLacking => 'Mobilité Limitée';

  @override
  String get ohsaKneeAlignmentLeft => 'Alignement Genou G (face)';

  @override
  String get ohsaKneeAlignmentRight => 'Alignement Genou D (face)';

  @override
  String get ohsaTorsoTibiaDiff => 'Diff Parallèle Torse-Tibia';

  @override
  String get ohsaTorsoExcessiveLean => 'Inclinaison Avant Excessive';

  @override
  String get ohsaWeightShift => 'Décalage de Poids Asymétrique';

  @override
  String get ohsaWeightShiftLeft => 'Décalage à Gauche';

  @override
  String get ohsaWeightShiftRight => 'Décalage à Droite';

  @override
  String get ohsaShoulderFlexion => 'Angle de Flexion de l\'Épaule';

  @override
  String get ohsaArmsFallForward => 'Bras Tombent en Avant';

  @override
  String get under10Degrees => 'Moins de 5°';

  @override
  String get ohsaDetailedMetrics => 'Métriques Détaillées (OHSA)';

  @override
  String get statusNotMeasurable => 'N/A';

  @override
  String get desktopServerConnected => 'Serveur connecté';

  @override
  String get desktopServerDisconnected => 'Serveur non connecté';

  @override
  String get desktopServerOn => 'Serveur allumé';

  @override
  String get desktopServerOff => 'Serveur éteint';

  @override
  String get desktopServerGuide =>
      'Exécuter : cd server && uvicorn main:app --host 127.0.0.1 --port 8001';

  @override
  String get desktopLoadFileHint =>
      'Cliquez sur le bouton du panneau droit pour charger un fichier';

  @override
  String get desktopAnalyzing => 'Analyse en cours...';

  @override
  String get desktopAngleMeasurements => 'Mesures d\'angles';

  @override
  String get desktopViewType => 'Type de vue';

  @override
  String get desktopFront => 'Face';

  @override
  String get desktopAngle => 'Angle';

  @override
  String get desktopValue => 'Valeur';

  @override
  String get desktopHowToUse => 'Mode d\'emploi';

  @override
  String get desktopHowToUseStep1 =>
      '1. Sélectionnez un fichier image (panneau droit)';

  @override
  String get desktopHowToUseStep2 =>
      '2. Cliquez sur « Démarrer l\'analyse » pour détecter la pose';

  @override
  String get desktopHowToUseStep3 =>
      '3. Faites glisser les repères pour corriger les positions';

  @override
  String get desktopHowToUseStep4 =>
      '4. Les angles sont recalculés en temps réel';

  @override
  String get ok => 'OK';

  @override
  String get keyframeGenerationFailed => 'Keyframe Generation Warning';

  @override
  String get keyframeGenerationFailedMessage =>
      'Some keyframe images could not be generated properly.';

  @override
  String get licenseLoginButton => 'Connexion';

  @override
  String get licenseSignupButton => 'Inscription';

  @override
  String get licenseName => 'Nom';

  @override
  String get licenseEmail => 'E-mail';

  @override
  String get licensePassword => 'Mot de passe';

  @override
  String get licenseConfirmPassword => 'Confirmer le mot de passe';

  @override
  String get licenseNameRequired => 'Veuillez entrer votre nom.';

  @override
  String get licenseEmailRequired => 'Veuillez entrer votre e-mail.';

  @override
  String get licenseEmailInvalid => 'Veuillez entrer un e-mail valide.';

  @override
  String get licensePasswordRequired => 'Veuillez entrer votre mot de passe.';

  @override
  String get licensePasswordTooShort =>
      'Le mot de passe doit contenir au moins 6 caractères.';

  @override
  String get licensePasswordMismatch =>
      'Les mots de passe ne correspondent pas.';

  @override
  String get licenseNoAccount => 'Vous n\'avez pas de compte ?';

  @override
  String get licenseHasAccount => 'Vous avez déjà un compte ?';

  @override
  String get licenseForgotPassword => 'Mot de passe oublié ?';

  @override
  String get licenseResetDescription =>
      'Entrez votre e-mail et nous vous enverrons un lien de réinitialisation.';

  @override
  String get licenseResetButton => 'Envoyer le lien';

  @override
  String get licenseResetSent => 'L\'e-mail de réinitialisation a été envoyé.';

  @override
  String get licenseInvalidCredentials => 'E-mail ou mot de passe incorrect.';

  @override
  String get licenseEmailExists => 'Cet e-mail est déjà enregistré.';

  @override
  String get licenseNetworkError => 'Veuillez vérifier votre connexion réseau.';

  @override
  String get licenseAccountDisabled =>
      'Compte désactivé. Veuillez contacter le support.';

  @override
  String get licenseServerError =>
      'Erreur serveur. Veuillez réessayer plus tard.';

  @override
  String get licenseUnknownError => 'Une erreur inconnue s\'est produite.';

  @override
  String get licenseTrialActive => 'Essai gratuit';

  @override
  String get licenseActive => 'Licence active';

  @override
  String get licenseDaysLeft => ' jours restants';

  @override
  String get licensePlan => 'Forfait';

  @override
  String get licenseManage => 'Gérer l\'abonnement';

  @override
  String get licenseLogout => 'Déconnexion';

  @override
  String get licenseLogoutConfirm =>
      'Voulez-vous vous déconnecter ? Vous devrez vous reconnecter pour utiliser l\'application.';
}
