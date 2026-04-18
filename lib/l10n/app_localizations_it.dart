// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'HPE';

  @override
  String get language => 'Lingua';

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
  String get italian => 'Italiano';

  @override
  String get arabic => 'العربية';

  @override
  String get hindi => 'हिन्दी';

  @override
  String get german => 'das Deutsche';

  @override
  String get spanish => 'el español';

  @override
  String get headNeck => 'Testa e Collo';

  @override
  String get pelvisLeg => 'Bacino e Gambe';

  @override
  String get scoliosis => 'Simmetria Spinale';

  @override
  String get movement => 'Movimento';

  @override
  String get advice => 'Consigli';

  @override
  String get webTitle => 'Analisi Posturale e Corporea con IA';

  @override
  String get webSubtitle =>
      'Analizza con precisione la postura della testa in avanti, la simmetria spinale e i modelli di camminata utilizzando ML Kit e ottieni consigli di esercizi personalizzati.';

  @override
  String get downloadOnAndroid => 'Disponibile su Google Play';

  @override
  String get downloadOnIOS => 'Scarica su App Store';

  @override
  String get featureGait => 'Analisi della Camminata';

  @override
  String get featureGolf => 'Analisi Swing da Golf';

  @override
  String get footerCopyright =>
      '© 2025 AxisCompany. Tutti i diritti riservati.';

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
  String get unknown => 'Sconosciuto';

  @override
  String errorUnsupportedAnalysisType(String type) {
    return 'Impossibile aprire la schermata dei risultati per il tipo \'$type\'.';
  }

  @override
  String get saveToDevice => 'Salva sul dispositivo';

  @override
  String pdfSaved(String path) {
    return 'PDF salvato:\n$path';
  }

  @override
  String pdfSaveFailed(String error) {
    return 'Salvataggio PDF fallito: $error';
  }

  @override
  String get labelName => 'Nome';

  @override
  String get labelGender => 'Sesso';

  @override
  String get labelAnalysisType => 'Analisi';

  @override
  String get labelDate => 'Data';

  @override
  String get golfAnalysisTitle => 'Analisi Golf';

  @override
  String get postureAnalysisTitle => 'Analisi Posturale';

  @override
  String get genderMale => 'Maschio';

  @override
  String get genderFemale => 'Femmina';

  @override
  String get postureAnalysis => 'Analisi Posturale';

  @override
  String get headAndNeck => 'Testa e Collo';

  @override
  String get pelvisAndLegs => 'Analisi Bacino e Gambe';

  @override
  String get scoliosisAnalysis => 'Analisi Simmetria Spinale';

  @override
  String get overheadSquat => 'Overhead Squat';

  @override
  String get slrTest => 'Test Flessibilità Gamba Tesa';

  @override
  String get slsAnalysis => 'Analisi appoggio monopodalico (SLS)';

  @override
  String get movementAnalysis => 'Analisi del Movimento';

  @override
  String get gaitAnalysis => 'Analisi della Camminata';

  @override
  String get analysisHipleg => 'Analisi Anca e Gambe';

  @override
  String get analysisPosture => 'Analisi Posturale';

  @override
  String get analysisHeadNeck => 'Analisi Testa e Collo';

  @override
  String get analysisSpine => 'Analisi Colonna e Bacino';

  @override
  String get analysisScoliosis => 'Analisi Simmetria Spinale';

  @override
  String get analysisOverheadSquat => 'Analisi Overhead Squat';

  @override
  String get analysisMovement => 'Analisi del Movimento';

  @override
  String get analysisGait => 'Analisi della Camminata';

  @override
  String get analysisGolf => 'Analisi Golf';

  @override
  String get exercise => 'Esercizio';

  @override
  String get exerciseAdvice => 'Routine Personalizzata';

  @override
  String get home => 'Home';

  @override
  String get restcount => 'Conteggio Riposo';

  @override
  String get exercisecount => 'Conteggio Esercizio';

  @override
  String get title => 'Titolo';

  @override
  String get report => 'Rapporto Risultati';

  @override
  String get counseling => 'Consulenza';

  @override
  String get settings => 'Impostazioni';

  @override
  String get update => 'Aggiorna';

  @override
  String get reportScreenTitle => 'Rapporto Risultati';

  @override
  String get counselingScreenTitle => 'Invia Richiesta';

  @override
  String get settingsScreenTitle => 'Impostazioni';

  @override
  String get updateScreenTitle => 'Aggiornamento';

  @override
  String get deviceSettings => 'Impostazioni Dispositivo';

  @override
  String get measurementManual => 'Manuale di Misurazione';

  @override
  String get appInformation => 'Precauzioni e Info App';

  @override
  String get deleteReport => 'Elimina Rapporto';

  @override
  String get cancel => 'Annulla';

  @override
  String get deleteSelectedItems => 'Elimina Selezionati';

  @override
  String get deleteConfirmation => 'Conferma Eliminazione';

  @override
  String deleteConfirmationMessage(int count) {
    return 'Sei sicuro di voler eliminare $count rapporto/i?';
  }

  @override
  String get delete => 'Elimina';

  @override
  String reportsDeleted(int count) {
    return '$count rapporto/i eliminato/i.';
  }

  @override
  String get noSavedReports => 'Nessun rapporto salvato.';

  @override
  String errorOccurred(String error) {
    return 'Si è verificato un errore: $error';
  }

  @override
  String pdfOpenError(String message) {
    return 'Impossibile aprire il visualizzatore risultati: $message';
  }

  @override
  String get pdfNotFoundError =>
      'File dei risultati non trovato. Potrebbe essere stato eliminato.';

  @override
  String get enterInquiryTitle => 'Inserisci il titolo della richiesta.';

  @override
  String get content => 'Contenuto';

  @override
  String get enterInquiryContent => 'Inserisci i dettagli della tua richiesta.';

  @override
  String get send => 'Invia';

  @override
  String get fillAllFields =>
      'Per favore compila sia il titolo che il contenuto.';

  @override
  String get emailAppError =>
      'Impossibile aprire l\'app email. Controlla se è installata un\'app email sul dispositivo.';

  @override
  String get latestVersion => 'Stai usando l\'ultima versione';

  @override
  String currentVersion(String version) {
    return 'Versione Attuale: $version';
  }

  @override
  String get whatsNew => 'Novità';

  @override
  String get releaseDate => 'v1.0.0 (23/01/2026)';

  @override
  String get releaseNotes =>
      '- Il servizio ufficiale è stato lanciato.\n- Il prossimo aggiornamento aggiungerà esercizi posturali per gomiti, mani e piedi.';

  @override
  String get selectVideo => 'Seleziona Video';

  @override
  String get takeVideoWithCamera => 'Registra video con fotocamera';

  @override
  String get selectVideoFromGallery => 'Seleziona video dalla galleria';

  @override
  String get videoAnalysisFailed => 'Impossibile analizzare la posa nel video.';

  @override
  String videoAnalysisError(String error) {
    return 'Errore analisi video: $error';
  }

  @override
  String get pleaseAnalyzeAtLeastOneVideo =>
      'Per favore analizza almeno un video.';

  @override
  String get reportInfoInputTitle => 'Informazioni Rapporto';

  @override
  String get nameLabel => 'Nome';

  @override
  String get pleaseEnterName => 'Per favore inserisci un nome.';

  @override
  String get sexLabel => 'Sesso';

  @override
  String get male => 'Maschio';

  @override
  String get female => 'Femmina';

  @override
  String get createPdf => 'Crea Risultato';

  @override
  String pdfCreationError(String error) {
    return 'Creazione risultato fallita: $error';
  }

  @override
  String get touchToSelectVideo => 'Tocca lo schermo per selezionare un video';

  @override
  String get touchToSelectGaitVideo =>
      'Tocca lo schermo per selezionare un video della camminata';

  @override
  String get editAndAnalyzeImage => 'Modifica e Analizza Immagine';

  @override
  String get complete => 'Fatto';

  @override
  String get cropImage => 'Ritaglia';

  @override
  String get faceNotFound => 'Impossibile trovare un volto.';

  @override
  String get poseNotFound => 'Impossibile riconoscere una posa.';

  @override
  String get analysisDiagnosisResult => 'Risultato Analisi';

  @override
  String get allAnglesNormal => 'Tutti gli angoli del corpo sono nella norma.';

  @override
  String get confirm => 'Conferma';

  @override
  String get crop => 'Ritaglia';

  @override
  String get removeBackground => 'Rimuovi Sfondo';

  @override
  String get blurFace => 'Sfoca Volto';

  @override
  String get startAnalysis => 'Analizza';

  @override
  String pdfViewerError(String message) {
    return 'Impossibile aprire il visualizzatore risultati: $message';
  }

  @override
  String cameraErrorPhoto(String error) {
    return 'Scatto foto fallito: $error';
  }

  @override
  String cameraErrorVideoStart(String error) {
    return 'Avvio registrazione video fallito: $error';
  }

  @override
  String cameraErrorVideoStop(String error) {
    return 'Salvataggio video fallito: $error';
  }

  @override
  String get levelCorrect => 'Il livello è corretto';

  @override
  String get recording => 'REG';

  @override
  String get pleaseCompleteAllAnalyses =>
      'Per favore completa tutte le analisi posturali.';

  @override
  String get selectImage => 'Seleziona Immagine';

  @override
  String get takePhotoWithCamera => 'Scatta foto con fotocamera';

  @override
  String get selectFromGallery => 'Seleziona dalla galleria';

  @override
  String get touchToStart => 'Tocca lo schermo';

  @override
  String get recommendedExercises => 'Esercizi';

  @override
  String get completeAnalysisForRecommendations =>
      'Per favore completa prima un\'analisi posturale.\nGli esercizi personalizzati verranno consigliati in base ai risultati.';

  @override
  String get cfsLabel => 'Testa in Avanti';

  @override
  String get cesLabel => 'Collo Piatto';

  @override
  String get crsLabel => 'Rotazione del Collo';

  @override
  String get tfsLabel => 'Dorso Curvo';

  @override
  String get tesLabel => 'Dorso Piatto (Alto)';

  @override
  String get lfsLabel => 'Dorso Piatto (Basso)';

  @override
  String get lesLabel => 'Schiena Inarcata (Lombare)';

  @override
  String get lumbarDisc => 'Sensibilità Bassa Schiena';

  @override
  String get patLabel => 'Bacino in Avanti';

  @override
  String get pptLabel => 'Bacino Indietro';

  @override
  String get kvalLabel => 'Ginocchia a X';

  @override
  String get kvarLabel => 'Gambe a O';

  @override
  String get kneepain => 'Dolore al Ginocchio';

  @override
  String get psLabel => 'Piede Piatto (Pronazione)';

  @override
  String get ssLabel => 'Piede Cavo (Supinazione)';

  @override
  String get idsLabel => 'Rigidità Caviglia';

  @override
  String get habdsLabel => 'Abduzione Anca';

  @override
  String get haddsLabel => 'Adduzione Anca';

  @override
  String get sisLabel => 'Pizzicamento';

  @override
  String get mypage => 'La Mia Pagina';

  @override
  String get mypageExerciseTitle => 'I Miei Esercizi';

  @override
  String get addExercisePrompt => 'Per favore aggiungi esercizi.';

  @override
  String get searchExerciseHint => 'Cerca esercizi...';

  @override
  String get exerciseAlreadyAdded => 'Esercizio già aggiunto.';

  @override
  String get appSettingsTitle => 'Impostazioni App';

  @override
  String get autoNavigateSettingTitle => 'Passa auto al prossimo esercizio';

  @override
  String get autoNavigateEnabledSubtitle =>
      'Passa automaticamente all\'esercizio successivo al completamento.';

  @override
  String get autoNavigateDisabledSubtitle =>
      'Premi \'Prossima Fase\' per passare manualmente.';

  @override
  String get nextStageButton => 'Prossima Fase';

  @override
  String get allExercisesCompleted => 'esercizi completati!';

  @override
  String get stopExercise => 'Ferma';

  @override
  String get consultation => 'Consulenza';

  @override
  String get analyzingMessage =>
      'Analisi in corso... Potrebbe richiedere circa 1 minuto';

  @override
  String get instructionTitle => 'Guida Utente App HPE';

  @override
  String get instructionIntro =>
      'Grazie per utilizzare l\'app Human Position Evaluation.\n\nLa nostra app è una soluzione intelligente per l\'analisi posturale che utilizza l\'ultima tecnologia di Intelligenza Artificiale (IA) per analizzare con precisione la tua postura e aiutarti a ritrovare un sano equilibrio corporeo. Attraverso una semplice analisi partendo da una sola foto con lo smartphone, senza attrezzature complesse, comprendi intuitivamente gli squilibri del tuo corpo e ottieni consigli di esercizi personalizzati.';

  @override
  String get instructionFeaturesTitle =>
      'Introduzione alle Funzionalità Principali';

  @override
  String get instructionFeaturesIntro =>
      'La nostra app fornisce funzioni di analisi dettagliate su misura per le diverse esigenze degli utenti.';

  @override
  String get instructionFeaturePosture =>
      '* Analisi Posturale: Analizza l\'equilibrio completo del corpo dalla testa ai piedi, incluse le viste frontale, laterale e posteriore.';

  @override
  String get instructionFeatureHeadNeck =>
      '* Analisi Testa e Collo: Si concentra sull\'analisi di problemi comuni come la testa in avanti e il collo piatto.';

  @override
  String get instructionFeaturePelvisLegs =>
      '* Analisi Bacino e Gambe: Analizza gli squilibri della parte inferiore del corpo, inclusa l\'inclinazione del bacino e l\'allineamento delle gambe (gambe a O/X).';

  @override
  String get instructionFeatureScoliosis =>
      '* Analisi Simmetria Spinale: Fornisce un semplice test di screening per controllare l\'equilibrio destra-sinistra della colonna vertebrale attraverso semplici movimenti.';

  @override
  String get instructionFeatureReport =>
      '* Rapporto Risultati: Tutti i risultati dell\'analisi sono forniti come file contenenti spiegazioni dettagliate e misurazioni, permettendoti di rivedere e tracciare i cambiamenti in qualsiasi momento.';

  @override
  String get instructionFeatureAdvice =>
      '* Consigli di Esercizio: Raccomanda guide di esercizi personalizzati essenziali per l\'utente in base ai risultati dell\'analisi.';

  @override
  String get instructionHowToUseTitle =>
      'Come usare l\'App (Guida Passo-Passo)';

  @override
  String get instructionStep1Title => '1. Seleziona Menu Analisi';

  @override
  String get instructionStep1Desc =>
      'Seleziona l\'area che vuoi analizzare (es. \'Analisi Posturale\') dalla schermata home.';

  @override
  String get instructionStep2Title => '2. Prepara Scatto & Seleziona Foto';

  @override
  String get instructionStep2Desc =>
      'Tocca l\'icona della fotocamera al centro dello schermo e scegli `Scatta foto con fotocamera` o `Seleziona dalla galleria`. Per un\'analisi accurata, fai riferimento alla guida di scatto nella pagina \'Precauzioni\' qui sotto.';

  @override
  String get instructionStep3Title => '3. Modifica Immagine (Opzionale)';

  @override
  String get instructionStep3Desc =>
      'Una volta che la foto appare sullo schermo, puoi usare la barra degli strumenti a destra per modificarla. Usa `Ritaglia` per assicurarti che l\'intero corpo sia incluso, e usa `Rimuovi Sfondo`, `Sfoca Volto` se necessario.';

  @override
  String get instructionStep4Title => '4. Esegui Analisi & Controlla Risultati';

  @override
  String get instructionStep4Desc =>
      'Premi il pulsante `Analizza` (icona bacchetta magica), e l\'IA analizzerà la tua postura a breve. Una volta completata l\'analisi, i risultati della diagnosi verranno mostrati in un pop-up.';

  @override
  String get instructionStep5Title => '5. Genera Rapporto Risultati';

  @override
  String get instructionStep5Desc =>
      'Dopo aver completato tutti gli scatti per il menu di analisi (es. fronte, retro, lato), il pulsante `Logo Risultato` in basso sarà abilitato. Premi il pulsante per visualizzare e salvare un rapporto dettagliato contenente tutte le misurazioni e i risultati della diagnosi.';

  @override
  String get instructionPrecautionsTitle =>
      'Precauzioni per un\'Analisi Accurata';

  @override
  String get instructionPrecautionsIntro =>
      'L\'accuratezza dell\'analisi IA è fortemente influenzata dalla qualità della foto. Per favore segui la guida qui sotto per i migliori risultati.';

  @override
  String get instructionPrecautionsClothing =>
      '1. Abbigliamento: Indossa vestiti aderenti che mostrino chiaramente le linee del corpo. I vestiti larghi possono nascondere la posizione delle articolazioni e ridurre la precisione.';

  @override
  String get instructionPrecautionsBackground =>
      '2. Sfondo: È meglio scattare contro un muro semplice e chiaro, senza oggetti o motivi.';

  @override
  String get instructionPrecautionsLighting =>
      '3. Illuminazione: Scatta in un ambiente luminoso e uniformemente illuminato per evitare ombre che coprano il corpo.';

  @override
  String get instructionPrecautionsPose =>
      '4. Postura: Non cercare consapevolmente di tenere una postura corretta; stai nella tua posizione più comoda e naturale.';

  @override
  String get instructionPrecautionsAngle =>
      '5. Angolo: Allinea la fotocamera all\'altezza centrale del corpo. Assicurati che il corpo non sia ruotato per gli scatti frontali/posteriori, e mantieni un angolo preciso di 90° per gli scatti laterali.';

  @override
  String get instructionPrecautionsFullBody =>
      '6. Scatto Corpo Intero: L\'intero corpo, dalla testa ai piedi, deve essere incluso nell\'inquadratura.';

  @override
  String get instructionDisclaimerTitle =>
      'Precauzioni Importanti e Disclaimer';

  @override
  String get instructionDisclaimerMedicalTitle => '1. Limitazioni Mediche';

  @override
  String get instructionDisclaimerMedical1 =>
      '* Questa app è uno **strumento ausiliario di benessere** e non un dispositivo medico.';

  @override
  String get instructionDisclaimerMedical2 =>
      '* I risultati e le informazioni fornite dall\'app sono solo di riferimento e non possono sostituire una diagnosi medica professionale.';

  @override
  String get instructionDisclaimerMedical3 =>
      '• Per una valutazione più dettagliata, raccomandiamo di consultare un professionista.';

  @override
  String get instructionDisclaimerTechnicalTitle => '2. Limitazioni Tecniche';

  @override
  String get instructionDisclaimerTechnical1 =>
      '* I risultati dell\'analisi si basano sulla tecnologia di stima della posa IA, e l\'accuratezza può essere influenzata dalle condizioni di scatto (luce, sfondo, vestiti), angolazione della fotocamera, ecc.';

  @override
  String get instructionDisclaimerTechnical2 =>
      '* Potrebbe esserci un leggero margine di errore negli angoli calcolati.';

  @override
  String get instructionDisclaimerExerciseTitle =>
      '3. Precauzioni Durante l\'Esercizio';

  @override
  String get instructionDisclaimerExercise1 =>
      '* Gli esercizi raccomandati sono linee guida generali e la loro efficacia può variare a seconda delle condizioni fisiche individuali.';

  @override
  String get instructionDisclaimerExercise2 =>
      '* Se senti dolore o disagio durante l\'esercizio, fermati immediatamente e cerca un consiglio professionale.';

  @override
  String get instructionDisclaimerSupportTitle => '4. Richieste e Supporto';

  @override
  String get instructionDisclaimerSupportDesc =>
      'Se hai domande durante l\'uso dell\'app, usa la funzione **`Consulenza`** nel menu in basso per inviare la tua richiesta.';

  @override
  String get instructionOutro =>
      'Speriamo che tu possa trovare una postura sana con l\'app Human Position Evaluation.';

  @override
  String get measurementManualContent =>
      '## 1. Analisi Posturale Statica (Allineamento Corporeo)\n\n<Equilibrio Orizzontale>\n- Equilibrio Labbra (NMA) : Controlla simmetria facciale\n- Livello Occhi : Equilibrio orizzontale tra gli occhi (Inclinazione testa)\n- Livello Orecchie : Livello tra le orecchie (Allineamento collo)\n- Livello Spalle : Controlla altezze spalle irregolari\n- Livello Bacino : Equilibrio pelvico (Differenza lunghezza gambe)\n- Livello Ginocchia : Allineamento orizzontale ginocchia\n- Livello Caviglie : Allineamento orizzontale caviglie\n\n<Allineamento Verticale>\n- Angolo Tallone (AHA) : Allineamento verticale tallone (Pronazione/Supinazione)\n- Inclinazione Testa (HNA) : Allineamento testa rispetto linea centrale\n\n<Angoli Articolari e Allineamento>\n- Angolo di Trasporto (WESA) : Angolo naturale del braccio al gomito\n- Allineamento Spalla-Bacino (ESHA) : Linea postura busto\n- Inclinazione Busto (SHKA) : Inclinazione busto vista laterale\n- Allineamento Gambe (KVA) : Controllo allineamento ginocchia (Gambe a O/X)\n- Angolo Q : Angolo Bacino-Ginocchio-Tibia (Stabilità ginocchio)\n- Angolo Caviglia (KAFA) : Allineamento piede rispetto al ginocchio\n\n<Profilo Laterale (Curve Spinali)>\n- Testa in Avanti (CVA) : Controllo \'Collo da testo\' (Posizione testa/spalle)\n- Curva Collo (Curva C) : Curva naturale del collo (Controllo Collo Piatto)\n- Curva Dorsale (Toracica) : Arrotondamento parte alta schiena (Dorso Curvo)\n- Curva Lombare : Curva parte bassa schiena (Schiena Inarcata/Piatta)\n- Inclinazione Bacino (PTA) : Inclinazione in avanti o indietro\n\n<Screening Simmetria Spinale>\n- Simmetria : Stimata confrontando angoli corporei sinistra/destra\n\n---\n\n## 2. Analisi Camminata (Schema Passo)\n\n<Fasi Chiave>\n- Contatto Tallone : Come atterra il tallone (Assorbimento urti)\n- Appoggio Intermedio : Stabilità su una gamba\n- Spinta : Uso delle dita per spingere in avanti\n- Oscillazione : Movimento della gamba in aria\n\n<Indicatori>\n- Direzione Piede (FPA) : Piede in dentro o in fuori\n- Lunghezza Passo : Distanza di un singolo passo\n- Lunghezza Falcata : Distanza ciclo completo (Destra + Sinistra)\n- Velocità Camminata : Ritmo (m/s)\n\n---\n\n## 3. Analisi Golf\n\n<Fasi Swing>\n- Indirizzamento : Postura di partenza\n- Top : Apice del backswing\n- Impatto : Momento colpo palla\n- Finish : Finale ed equilibrio\n\n<Indicatori>\n- Fattore X : Separazione spalle/bacino (Potenza)\n- Spostamento (Sway) : Movimento laterale eccessivo bacino nel backswing\n- Scivolamento (Slide) : Scivolamento laterale eccessivo bacino nel downswing\n- Angolo Inverso : Flessione indietro pericolosa della colonna al top\n- Mantenimento Postura : Mantenere angolo colonna durante lo swing\n\n---\n\n## 4. Test Flessibilità Gamba Tesa (SLR)\n\n<Panoramica>\n- Sdraiati sulla schiena, sollevare la gamba per valutare flessibilità ischiocrurali e salute schiena\n\n<Guida Ampiezza>\n- 0° ~ 30° : Mobilità limitata (Possibile rigidità anca)\n- 30° ~ 70° : Tensione nervosa (Possibile sensibilità nervi)\n- 70°+ : Buona flessibilità (Possibile tensione muscolare residua)';

  @override
  String get autoStartExerciseTitle => 'Avvio Auto Esercizio';

  @override
  String get autoStartExerciseSubtitle =>
      'Riposo impostato all\'avvio e tra le fasi.';

  @override
  String get workoutTimeOptionsTitle => 'Opzioni Tempo';

  @override
  String get workoutTimeOptionsSubtitle => 'Scegli opzioni tempo da mostrare.';

  @override
  String get workoutRepsOptionsTitle => 'Opzioni Serie/Ripetizioni';

  @override
  String get workoutRepsOptionsSubtitle =>
      'Scegli opzioni serie/reps da mostrare.';

  @override
  String get restDurationTitle => 'Durata Riposo (Max 20s)';

  @override
  String restDurationSubtitle(int duration) {
    return 'Riposo prima di inizio/prossimo: ${duration}s';
  }

  @override
  String get repIntervalTitle => 'Intervallo Ripetizione (1-3s)';

  @override
  String repIntervalSubtitle(int interval) {
    return 'Intervallo vocale: ${interval}s';
  }

  @override
  String get autoStartWorkoutTitle => 'Avvio Auto Allenamento';

  @override
  String get autoStartWorkoutHint => 'Seleziona opzione';

  @override
  String get appSettingsAutoFullScreenTitle => 'Schermo Intero Auto';

  @override
  String get appSettingsAutoFullScreenSubtitle =>
      'Mostra GIF a schermo intero dopo il segnale \'Inizio Esercizio\'.';

  @override
  String get golfAnalysisSettings => 'Impostazioni Analisi Golf';

  @override
  String get proModeTitle => 'Standard Pro';

  @override
  String get proModeDesc => 'Analisi rigorosa basata su medie PGA Tour.';

  @override
  String get amateurModeDesc => 'Analisi realistica adatta agli amatori.';

  @override
  String get unitSets => 'Serie';

  @override
  String get unitReps => 'Reps';

  @override
  String get unitSeconds => 'Sec';

  @override
  String get resumeExercise => 'Riprendi';

  @override
  String get quitExercise => 'Esci';

  @override
  String get exerciseStart => 'Inizio Esercizio';

  @override
  String get rest => 'Riposo';

  @override
  String get restStart => 'Inizio Riposo';

  @override
  String get nextStage => 'Prossimo Esercizio';

  @override
  String autoStartMessage(int duration) {
    return 'Inizio tra ${duration}s';
  }

  @override
  String get staticInspection => 'Ispezione Statica';

  @override
  String get movementInspection => 'Ispezione Movimento';

  @override
  String get diseaseExercise => 'Routine Su Misura';

  @override
  String get sportsExercise => 'Esercizio Sportivo';

  @override
  String get neck => 'Collo';

  @override
  String get shoulder => 'Spalla';

  @override
  String get back => 'Dorso';

  @override
  String get lumbar => 'Lombare';

  @override
  String get pelvis => 'Bacino';

  @override
  String get knee => 'Ginocchio';

  @override
  String get ankleFoot => 'Caviglia/Piede';

  @override
  String get elbow => 'Gomito';

  @override
  String get wristHand => 'Polso/Mano';

  @override
  String get golfExercise => 'Esercizio Golf';

  @override
  String get contentPreparing => 'Contenuto in preparazione.';

  @override
  String get antalgicGaitTitle => 'Camminata Dolorosa (Zoppia)';

  @override
  String antalgicGaitDesc(String normalSpeed) {
    return '• Velocità ridotta: Tendenza a camminare piano per dolore. (Normale circa $normalSpeed m/s)';
  }

  @override
  String get spasticGaitTitle => 'Camminata Rigida';

  @override
  String get spasticGaitDesc =>
      '• Passo lento & velocità ridotta: Simile a trascinare le gambe o movimenti inefficienti.';

  @override
  String get ataxicGaitTitle => 'Camminata Instabile';

  @override
  String ataxicGaitDesc(String normalWidth) {
    return '• Passo largo: Tendenza ad allargare i piedi per l\'equilibrio. (Normale circa $normalWidth cm)';
  }

  @override
  String get parkinsonianGaitTitle => 'Passi Corti e Rapidi';

  @override
  String get parkinsonianGaitDesc =>
      '• Passo corto & cadenza alta: Simile a passi strascicati, corti e veloci.';

  @override
  String get steppageGaitTitle => 'Camminata \'Steppage\'';

  @override
  String get steppageGaitDesc =>
      '• Passo alto: Tendenza a sollevare molto la gamba per piede cadente, velocità ridotta.';

  @override
  String get myopathicGaitTitle => 'Camminata Ondeggiante';

  @override
  String get myopathicGaitDesc =>
      '• Passo largo: Simile a un\'andatura dondolante per mantenere stabilità.';

  @override
  String get earLevel => 'Livello Orecchie';

  @override
  String get shoulderLevel => 'Livello Spalle';

  @override
  String get hipLevel => 'Livello Bacino';

  @override
  String get kneeLevel => 'Livello Ginocchia';

  @override
  String get ankleLevel => 'Livello Caviglie';

  @override
  String get footLevel => 'Livello Piedi';

  @override
  String get elbowLevel => 'Livello Gomiti';

  @override
  String get wristLevel => 'Livello Polsi';

  @override
  String get elbowAngle => 'Angolo Gomito';

  @override
  String get shoulderAngle => 'Angolo Spalla';

  @override
  String get hipAngle => 'Angolo Anca';

  @override
  String get hipAddAbd => 'Add/Abd Anca';

  @override
  String get kneeAngle => 'Angolo Ginocchio';

  @override
  String get ankleAngle => 'Angolo Caviglia';

  @override
  String get headLevel => 'Livello Testa';

  @override
  String get lumbarLordosis => 'Schiena Inarcata (Lombare)';

  @override
  String get pelvicTilt => 'Inclinazione Bacino';

  @override
  String get spineForwardTilt => 'Inclinazione Colonna Avanti';

  @override
  String get kneeFlex => 'Flessione Ginocchio';

  @override
  String get shoulderTurn => 'Rotazione Spalla';

  @override
  String get hipTurn => 'Rotazione Bacino';

  @override
  String get shoulderTilt => 'Inclinazione Spalla';

  @override
  String get hipTilt => 'Inclinazione Bacino';

  @override
  String get hipLateralShift => 'Spostamento Laterale Bacino';

  @override
  String get kneeAlignment => 'Allineamento Ginocchio';

  @override
  String get footProgression => 'Angolo Piede';

  @override
  String get heelAlignment => 'Allineamento Tallone';

  @override
  String get eyeLevel => 'Livello Occhi';

  @override
  String get mouthLevel => 'Livello Bocca';

  @override
  String get lumbarLevel => 'Livello Lombare';

  @override
  String get hipAdduction => 'Adduzione/Abduzione Anca';

  @override
  String get kneeValgusAngle => 'Angolo Ginocchia a X';

  @override
  String get qAngle => 'Angolo Q';

  @override
  String get ankleAngleAA => 'Angolo Caviglia';

  @override
  String get ankleHeelAngle => 'Angolo Caviglia-Tallone';

  @override
  String get footDirection => 'Direzione Piede';

  @override
  String get femurRotation => 'Rotazione Femore';

  @override
  String get kneePosition => 'Posizione Ginocchio';

  @override
  String get pelvicTiltPosterior => 'Inclinazione Bacino';

  @override
  String get heelRise => 'Sollevamento Tallone';

  @override
  String get cvaName => 'Angolo Verticale Cervicale';

  @override
  String get cmaName => 'Angolo Orizzontale Cranico';

  @override
  String get claName => 'Angolo Cervicale';

  @override
  String get tkaName => 'Angolo Toracico';

  @override
  String get llaName => 'Angolo Lombare';

  @override
  String get ptaName => 'Angolo Inclinazione Bacino';

  @override
  String get nmaName => 'Angolo Naso-Bocca';

  @override
  String get asaName => 'Angolo Pendenza Acromion';

  @override
  String get hnaName => 'Angolo Testa-Collo';

  @override
  String get haaName => 'Angolo Testa-Braccio';

  @override
  String get noseEarAngle => 'Angolo Naso-Orecchio';

  @override
  String get normalState => 'Normale';

  @override
  String get abnormalState => 'Attenzione';

  @override
  String get cautionState => 'Cautela';

  @override
  String get leftSide => 'Sx';

  @override
  String get rightSide => 'Dx';

  @override
  String get outside => 'Esterno';

  @override
  String get inside => 'Interno';

  @override
  String get neutral => 'Neutro';

  @override
  String get inward => 'Verso l\'interno';

  @override
  String get outward => 'Verso l\'esterno';

  @override
  String get pat => 'Bacino Avanti';

  @override
  String get ppt => 'Bacino Indietro';

  @override
  String get diagnosisResult => 'Risultato';

  @override
  String get analyzedViews => 'Viste Analizzate';

  @override
  String get measurementValue => 'Valore';

  @override
  String get overactiveMuscles => 'Muscoli Troppo Attivi';

  @override
  String get underactiveMuscles => 'Muscoli Poco Attivi';

  @override
  String get gaitAnalysisReport => 'Rapporto Analisi Camminata';

  @override
  String get gaitSummaryTitle => 'Riepilogo Camminata';

  @override
  String get abnormalGaitDiagnosisTitle => 'Controllo Schema Camminata';

  @override
  String get normalGait => 'Camminata Normale';

  @override
  String get normalGaitMessage => 'Camminata Normale';

  @override
  String get keyFramesTitle => 'Fotogrammi Chiave';

  @override
  String get cycleGraphsTitle => 'Grafici Ciclo';

  @override
  String get hipAngleGraph => 'Angolo Anca';

  @override
  String get kneeAngleGraph => 'Angolo Ginocchio';

  @override
  String get ankleAngleGraph => 'Angolo Caviglia';

  @override
  String get footAngleGraph => 'Angolo Piede';

  @override
  String get shareResult => 'Condividi Risultato';

  @override
  String get pdfGeneratingMessage => 'Generazione PDF...';

  @override
  String get analysisDate => 'Data Analisi';

  @override
  String get totalStrides => 'Falcate Totali:';

  @override
  String get totalSteps => 'Passi Totali:';

  @override
  String get avgStrideLength => 'Lunghezza Falcata Media:';

  @override
  String get avgStepLength => 'Lunghezza Passo Media:';

  @override
  String get avgStepWidth => 'Larghezza Passo Media:';

  @override
  String get avgCadence => 'Cadenza Media:';

  @override
  String get avgStrideTime => 'Tempo Falcata Medio:';

  @override
  String get avgStepTime => 'Tempo Passo Medio:';

  @override
  String get avgWalkingSpeed => 'Velocità Media:';

  @override
  String get heelStrike => 'Appoggio Tallone';

  @override
  String get midStance => 'Appoggio Intermedio';

  @override
  String get toeOff => 'Spinta';

  @override
  String get midSwing => 'Oscillazione';

  @override
  String get cycleEnd => 'Fine Ciclo';

  @override
  String get left => 'Sx';

  @override
  String get right => 'Dx';

  @override
  String get sideRight => 'Destra';

  @override
  String get sideLeft => 'Sinistra';

  @override
  String get summaryTab => 'Riepilogo';

  @override
  String get diagnosisTab => 'Analisi';

  @override
  String get keyFramesTab => 'Fotogrammi';

  @override
  String get graphsTab => 'Grafici';

  @override
  String get noGaitCyclesFound => 'Nessun ciclo trovato.';

  @override
  String get noGaitPhasesFound => 'Nessuna fase trovata.';

  @override
  String get dataNotFound => 'dati non trovati.';

  @override
  String get imageLoadFailed => 'Caricamento immagine fallito';

  @override
  String get noImage => 'No Immagine';

  @override
  String get majorAngleMeasurements => 'Misurazioni Angoli Principali';

  @override
  String get measurementItem => 'Voce';

  @override
  String get measuredAngle => 'Angolo Misurato';

  @override
  String get noGaitCyclesForGraph => 'Nessun ciclo disponibile per il grafico.';

  @override
  String get pdfShareError => 'Condivisione PDF fallita';

  @override
  String get diySettingTitle => 'Impostazioni Allenamento';

  @override
  String get autoStartWorkoutSettingTitle => 'Impostazioni Avvio Auto';

  @override
  String get repsType => 'Reps';

  @override
  String get timeType => 'Tempo';

  @override
  String get setsLabel => 'Serie';

  @override
  String get repsLabel => 'Reps';

  @override
  String get timeLabel => 'Tempo (Sec)';

  @override
  String get apply => 'Applica';

  @override
  String get save => 'Salva';

  @override
  String get restartExercise => 'Ricomincia';

  @override
  String get trimVideoTitle => 'Taglia Video';

  @override
  String get trimSave => 'Salva e Analizza';

  @override
  String get trimLoading => 'Caricamento video...';

  @override
  String get trimError => 'Errore caricamento video';

  @override
  String get trimSaveSuccess => 'Video salvato con successo';

  @override
  String get slrResultUnder35 =>
      'Sotto 35°: Probabile mobilità anca limitata o glutei rigidi. Consigliati stretching piriforme e mobilità anca.';

  @override
  String get slrResult35to70 =>
      '35° ~ 70° : Segno di rigidità importante ischiocrurali o schiena. Se senti dolore acuto, **fermati e consulta un pro**.';

  @override
  String get slrResultOver70 =>
      'Oltre 70°: Buona flessibilità. Tensione percepita dovuta a rigidità muscolare normale.';

  @override
  String get diagnosisNormalMessage => 'Ottimo allineamento! Nel range sano.';

  @override
  String get diagnosisNoLogic => 'Nessuna logica di analisi per questo tipo.';

  @override
  String get rightLeg => '[Gamba Destra]';

  @override
  String get leftLeg => '[Gamba Sinistra]';

  @override
  String get slrNoData => 'Nessun dato test gamba tesa disponibile.';

  @override
  String get slrAbnormalUnder35 => 'Test Gamba Tesa: Attenzione (< 35°)';

  @override
  String get slrPositive35to70 => 'Test Gamba Tesa: Limitato (35°~70°)';

  @override
  String get slrNegativeOver70 => 'Test Gamba Tesa: Flessibile (> 70°)';

  @override
  String get cfsName => 'Testa in Avanti';

  @override
  String get cesName => 'Collo Piatto';

  @override
  String get crsName => 'Rotazione Cervicale';

  @override
  String get wesaVarusName => 'Gomito indentro';

  @override
  String get wesaValgusName => 'Gomito in fuori';

  @override
  String get tfsName => 'Dorso Curvo (Flessione)';

  @override
  String get tesName => 'Dorso Piatto (Estensione)';

  @override
  String get lesName => 'Schiena Inarcata (Lombare)';

  @override
  String get lfsName => 'Schiena Piatta (Lombare)';

  @override
  String get lrsName => 'Rotazione Lombare';

  @override
  String get patName => 'Bacino Avanti';

  @override
  String get pptName => 'Bacino Indietro';

  @override
  String get kvarName => 'Gambe a O';

  @override
  String get kvalName => 'Ginocchia a X';

  @override
  String get haddsName => 'Adduzione Anca';

  @override
  String get habdsName => 'Abduzione Anca';

  @override
  String get psName => 'Piede Piatto';

  @override
  String get ssName => 'Piede Cavo';

  @override
  String get idsName => 'Dorsiflessione Insufficiente';

  @override
  String get intoeingName => 'Piedi in Dentro';

  @override
  String get outtoeingName => 'Piedi a Papera';

  @override
  String get squatFeetTurnOut => 'Piedi ruotano fuori';

  @override
  String get squatFeetFlatten => 'Piedi si appiattiscono';

  @override
  String get squatKneesInward => 'Ginocchia indentro';

  @override
  String get squatKneesOutward => 'Ginocchia in fuori';

  @override
  String get squatExcessiveLean => 'Troppo avanti col busto';

  @override
  String get squatLowBackArches => 'Bassa schiena si inarca';

  @override
  String get squatLowBackRounds => 'Bassa schiena si curva';

  @override
  String get squatArmsFallForward => 'Braccia cadono avanti';

  @override
  String get squatHeelsRise => 'Taloni si alzano';

  @override
  String get squatAsymmetricShift => 'Spostamento asimmetrico';

  @override
  String get descCFS =>
      'Modello Osservato: Testa in Avanti \n\n[Routine Consigliata]\n1. Mento indentro\n2. Estensione toracica\n3. Postura al muro\n4. Stretching trapezio';

  @override
  String get descCES =>
      'Modello Osservato: Collo Piatto \n\n[Routine Consigliata]\n1. Rinforzo flessori collo\n2. Massaggio base cranio\n3. Stretching Gatto-Mucca\n4. Scrollate spalle';

  @override
  String get descCRS =>
      'Modello Osservato: Squilibrio Rotazione Collo \n\n[Routine Consigliata]\n1. Stretching rotazione collo\n2. Stretching elevatore scapola\n3. Rotazione toracica (Libro aperto)\n4. Tenuta isometrica collo';

  @override
  String get descTFS =>
      'Modello Osservato: Dorso Curvo \n\n[Routine Consigliata]\n1. Estensione su rullo\n2. Posizione Cobra\n3. Elastico aperto\n4. Angeli al muro';

  @override
  String get descTES =>
      'Modello Osservato: Dorso Piatto (Alto) \n\n[Routine Consigliata]\n1. Posizione Gatto (Dorso curvo)\n2. Rotazione toracica\n3. Rinforzo dentato (Push-up plus)\n4. Respirazione toracica';

  @override
  String get descLES =>
      'Modello Osservato: Schiena Inarcata (Lombare) \n\n[Routine Consigliata]\n1. Rinforzo addominali (Dead Bug)\n2. Stretching flessori anca\n3. Rinforzo ischiocrurali (Ponte)\n4. Plank';

  @override
  String get descLFS =>
      'Modello Osservato: Schiena Piatta (Lombare) \n\n[Routine Consigliata]\n1. Estensione McKenzie (Cobra)\n2. Stretching ischiocrurali\n3. Rinforzo flessori anca\n4. Posizione Superman';

  @override
  String get descLRS =>
      'Modello Osservato: Squilibrio Rotazione Lombare \n\n[Routine Consigliata]\n1. Stretching rotazione tronco\n2. Plank laterale\n3. Rotazione su palla\n4. Bird Dog';

  @override
  String get descPAT =>
      'Modello Osservato: Bacino in Avanti \n\n[Routine Consigliata]\n1. Esercizi bacino indietro\n2. Rinforzo core\n3. Rinforzo glutei\n4. Stretching quadricipiti';

  @override
  String get descPPT =>
      'Modello Osservato: Bacino Indietro \n\n[Routine Consigliata]\n1. Esercizi bacino avanti\n2. Stretching ischiocrurali\n3. Rinforzo schiena (Lat pull)\n4. Esercizi flessori anca';

  @override
  String get descKVAL =>
      'Modello Osservato: Ginocchia a X \n\n[Routine Consigliata]\n1. Rinforzo medio gluteo\n2. Squat con elastico\n3. Equilibrio su una gamba\n4. Supporto arco plantare';

  @override
  String get descKVAR =>
      'Modello Osservato: Gambe a O \n\n[Routine Consigliata]\n1. Rinforzo adduttori\n2. Stretching ischiocrurali\n3. Mobilità caviglia\n4. Affondi (Allineati)';

  @override
  String get descHADDS =>
      'Modello Osservato: Adduzione Anca \n\n[Routine Consigliata]\n1. Rinforzo glutei (Lato)\n2. Massaggio fascia lata\n3. Camminata Monster Walk\n4. Stretching piriforme';

  @override
  String get descHABDS =>
      'Modello Osservato: Abduzione Anca \n\n[Routine Consigliata]\n1. Rinforzo adduttori (Plank Copenaghen)\n2. Esercizi adduzione gambe\n3. Livellamento bacino\n4. Equilibrio core';

  @override
  String get descPS =>
      'Modello Osservato: Piede Piatto \n\n[Routine Consigliata]\n1. Esercizio piede corto\n2. Sollevamento polpacci\n3. Presa asciugamano dita\n4. Esercizio tibiale posteriore';

  @override
  String get descSS =>
      'Modello Osservato: Piede Cavo \n\n[Routine Consigliata]\n1. Massaggio plantare (Palla)\n2. Stretching polpacci\n3. Rinforzo peronieri\n4. Equilibrio su cuscino';

  @override
  String get descIDS =>
      'Modello Osservato: Rigidità Caviglia \n\n[Routine Consigliata]\n1. Stretching polpaccio muro\n2. Dorsiflessione con elastico\n3. Squat profondo\n4. Rotazioni caviglia';

  @override
  String get descWesaIncrease =>
      'Modello Osservato: Gomiti in Fuori \n\n[Routine Consigliata]\n1. Rinforzo flessori polso\n2. Stretching avambraccio\n3. Forza presa\n4. Rinforzo tricipiti';

  @override
  String get descWesaDecrease =>
      'Modello Osservato: Gomiti Indentro \n\n[Routine Consigliata]\n1. Stretching tricipiti\n2. Rotazione esterna spalla\n3. Stabilizzazione scapole\n4. Mobilità estensione braccio';

  @override
  String get descNoDetail =>
      'Nessuna raccomandazione aggiuntiva. Si consiglia stretching base.';

  @override
  String get wesaIncreaseName => 'Angolo Trasporto Eccessivo';

  @override
  String get wesaDecreaseName => 'Angolo Trasporto Ridotto';

  @override
  String get golfExcessiveForwardBend => 'Troppo inclinato avanti';

  @override
  String get golfExcessiveForwardBendDesc =>
      'Inclinarsi troppo sposta il baricentro e ostacola la rotazione.';

  @override
  String get golfInsufficientForwardBend => 'Troppo dritto';

  @override
  String get golfInsufficientForwardBendDesc =>
      'Un arco di swing piatto può causare colpi al top.';

  @override
  String get golfAddressForwardBendUnit => '(Inclinazione)';

  @override
  String get golfExcessiveKneeFlex => 'Ginocchia troppo piegate';

  @override
  String get golfExcessiveKneeFlexDesc =>
      'Troppo movimento verticale rende l\'impatto difficile.';

  @override
  String get golfInsufficientKneeFlex => 'Gambe rigide';

  @override
  String get golfInsufficientKneeFlexDesc =>
      'Parte inferiore rigida ostacola la rotazione del busto.';

  @override
  String get golfAddressKneeFlexUnit => '(Flessione)';

  @override
  String get golfInsufficientShoulderTurn => 'Rotazione Spalle Insufficiente';

  @override
  String get golfInsufficientShoulderTurnDesc =>
      'Mancanza di avvolgimento riduce la distanza.';

  @override
  String golfTargetDegreeOver(String degree) {
    return 'Circa $degree° o più';
  }

  @override
  String get golfInsufficientXFactor => 'Fattore X Insufficiente';

  @override
  String get golfInsufficientXFactorDesc =>
      'Spalle e bacino ruotano insieme, senza generare potenza.';

  @override
  String get golfSway => 'Spostamento (Sway)';

  @override
  String get golfSwayDesc =>
      'Eccessivo movimento laterale del bacino nel backswing. Rompe l\'asse.';

  @override
  String get golfShiftUnit => '% Spostamento';

  @override
  String get golfShiftWithinUnit => '% Entro';

  @override
  String get golfInsufficientPelvicRotation => 'Rotazione Bacino Insufficiente';

  @override
  String get golfInsufficientPelvicRotationDesc =>
      'Mancanza di spazio per il club, porta a swing di sole braccia.';

  @override
  String get golfSlide => 'Scivolamento (Slide)';

  @override
  String get golfSlideDesc =>
      'Eccessivo scivolamento laterale del bacino verso l\'obiettivo all\'impatto.';

  @override
  String get hipRotationAxis => 'Rotazione Bacino (Asse)';

  @override
  String get shoulderRotationAxis => 'Rotazione Spalla (Asse)';

  @override
  String get viewRecommendedExercise => 'Vedi Esercizi Consigliati';

  @override
  String get golfAnalysis => 'Analisi Golf';

  @override
  String get swingGraphsTitle => 'Grafici Swing';

  @override
  String get summaryDiagnosis => 'Riepilogo e Analisi';

  @override
  String get phase => 'Fase';

  @override
  String get golfAnalysisReport => 'Rapporto Analisi Golf';

  @override
  String get diagnosis => 'Analisi';

  @override
  String get normalRange => 'Range Normale';

  @override
  String get description => 'Descrizione';

  @override
  String get movementAnalysisReport => 'Rapporto Analisi Movimento';

  @override
  String get angleRangeSummary => 'Riepilogo Range Angoli';

  @override
  String get minAngle => 'Angolo Min';

  @override
  String get maxAngle => 'Angolo Max';

  @override
  String get averageCycleGraphs => 'Grafici Ciclo Medio';

  @override
  String get average => 'Media';

  @override
  String get rangeOfMotion => 'Raggio di Movimento';

  @override
  String get noKeyFramesFound => 'Nessun fotogramma chiave da mostrare.';

  @override
  String get noMovementCyclesFound =>
      'Nessun dato di ripetizione per i grafici.';

  @override
  String get desc_default =>
      'La descrizione dettagliata non è ancora disponibile.';

  @override
  String get desc_tfl_st =>
      'Sdraiati sulla schiena. Piedi larghezza spalle, ginocchia piegate. Metti il piede della gamba da allungare sul ginocchio opposto. Ruota il busto verso il lato del piede alzato. Premi il ginocchio verso il basso. Tieni per 15s sentendo lo stretching sul lato della coscia.';

  @override
  String get desc_tflroll_rel =>
      'Sdraiati sul fianco, rullo sotto l\'anca esterna. Sostieniti con il gomito e metti il piede superiore a terra per l\'equilibrio. Rotola su e giù per rilasciare la tensione.';

  @override
  String get desc_cheststretchlunge_ex =>
      'In piedi di lato a un muro. Piega il gomito vicino al muro a 90° e appoggialo. Fai un passo avanti con la gamba dello stesso lato. Piega il ginocchio avanti e spingi il busto in avanti. Tieni 15s.';

  @override
  String get desc_cheststretchwall_ex =>
      'Di fronte a un angolo. Alza le braccia altezza spalle, gomiti a 90°, avambracci ai muri. Fai un passo avanti e sporgiti verso l\'angolo. Tieni 15s.';

  @override
  String get desc_cheststretcharmlunge_ex =>
      'In piedi in affondo. Piega il gomito a 90° e appoggia il braccio al muro. Spingi il petto verso il muro aprendo la spalla. Tieni 15s.';

  @override
  String get desc_scapularmoquadbackward_ex =>
      'A quattro zampe, mani larghezza spalle. Tieni i gomiti dritti, spingi forte il pavimento per allargare le scapole. Concentrati sul movimento delle scapole.';

  @override
  String get desc_levaterscapular_st =>
      'Seduto, tieni il bordo della sedia con una mano per ancorare la spalla. Inclina la testa dal lato opposto e ruota il mento verso l\'ascella. Tieni la posizione.';

  @override
  String get desc_scapularstability90t_ex =>
      'In piedi, alza le braccia ai lati a 90° (forma a T). Ruota le spalle indietro, senza alzarle. Stringi le scapole verso la colonna. Tieni il petto aperto.';

  @override
  String get desc_scapularstability90w_ex =>
      'In piedi, piega i gomiti a forma di \'W\'. Ruota le spalle indietro, senza alzarle. Stringi le scapole verso la colonna. Concentrati sulla bassa schiena.';

  @override
  String get desc_scapularstabilityutinhibition_ex =>
      'In piedi. Alza le spalle, poi espira abbassandole profondamente verso il pavimento. Rilassa i trapezi e stringi i muscoli della schiena.';

  @override
  String get desc_scapularstabilityutactivation_ex =>
      'In piedi, dorso mani avanti. Alza le spalle più in alto possibile. Pausa per sentire la contrazione, poi rilassa lentamente.';

  @override
  String get desc_proneii_ex =>
      'Sdraiato a pancia in giù, braccia tese avanti (forma \'11\'). Fronte a terra. Espira e solleva entrambe le braccia. Tieni le scapole giù.';

  @override
  String get desc_pronet_ex =>
      'Sdraiato a pancia in giù, braccia ai lati (forma \'T\'). Espira e solleva le braccia. Stringi il centro della schiena senza alzare le spalle.';

  @override
  String get desc_pronew_ex =>
      'Sdraiato a pancia in giù, gomiti piegati a \'W\'. Espira e solleva le braccia. Tira le scapole verso il basso della schiena.';

  @override
  String get desc_proney_ex =>
      'Sdraiato a pancia in giù, braccia in diagonale (forma \'Y\'). Espira e solleva le braccia. Tira le scapole in basso per evitare di alzare le spalle.';

  @override
  String get desc_foamhipflexkneeflex_ex =>
      'Sulla schiena, rullo sotto i fianchi. Ginocchia piegate. Espira abbassando un piede a terra mentre tiri l\'altro ginocchio al petto. Senti lo stretching dei flessori.';

  @override
  String get desc_foam_hipflexkneeext_ex =>
      'Sulla schiena, rullo sotto i fianchi. Piedi al soffitto. Abbassa e alza le gambe. Piega un ginocchio al petto, tendi l\'altro verso terra.';

  @override
  String get desc_hipflexor_st =>
      'In affondo ginocchio a terra. Busto dritto, piega il ginocchio avanti per spingere il bacino avanti. Contrai addominali e sporgiti leggermente indietro. Senti lo stretching dell\'anca posteriore.';

  @override
  String get desc_foam_hipflexstre_ex =>
      'Sulla schiena, rullo sotto il sacro. Stringi un ginocchio al petto. Tendi l\'altra gamba verso terra. Concentrati sullo stretching davanti all\'anca.';

  @override
  String get desc_foam_hiprfstre_ex =>
      'In affondo ginocchio a terra (su cuscino). Spingi il bacino avanti. Prendi il piede posteriore e tiralo verso il gluteo. Senti lo stretching davanti alla coscia.';

  @override
  String get desc_hipadductorbridgeball_ex =>
      'Sulla schiena, ginocchia piegate, palla tra le ginocchia. Stringi forte la palla e solleva i fianchi. Allinea il corpo, focus su interno coscia.';

  @override
  String get desc_hipadductorsideplanklv1_ex =>
      'Sul fianco, caviglia superiore su panca. Solleva i fianchi con la forza della gamba sopra. Tieni la gamba sotto a terra.';

  @override
  String get desc_hipadductorsideplanklv2_ex =>
      'Sul fianco, caviglia superiore su panca. Solleva i fianchi e la gamba sotto piegata verso quella sopra. Senti lo sforzo interno coscia.';

  @override
  String get desc_hipadductorsidelegraise_ex =>
      'Sul fianco. Piega il ginocchio sopra, piede a terra. Tendi la gamba sotto e sollevala verso il soffitto. Tieni il bacino stabile.';

  @override
  String get desc_foam_hipcircle_ex =>
      'Sulla schiena, rullo sotto il sacro, gambe al soffitto. Disegna grandi cerchi con le gambe. Tieni il centro attivo.';

  @override
  String get desc_foam_hiprela =>
      'Sulla schiena, rullo sotto i fianchi. Ginocchia piegate, dondola le gambe dolcemente a destra e sinistra. Respira profondo.';

  @override
  String get desc_pelvicanteriortilt_ex =>
      'Sulla schiena, ginocchia piegate. Inspira e inarca dolcemente la bassa schiena staccandola da terra. Tieni il coccige a terra.';

  @override
  String get desc_foam_hiponecircle_ex =>
      'Sulla schiena, rullo sotto i fianchi. Una gamba tesa a terra, l\'altra al soffitto disegna un cerchio. Stabilizza il busto.';

  @override
  String get desc_pelvicposteiortilt_ex =>
      'Sulla schiena, ginocchia piegate. Espira e appiattisci la bassa schiena a terra tirando l\'ombelico. Inclina il bacino indietro.';

  @override
  String get desc_adductfrogleg_st =>
      'A quattro zampe, ginocchia larghe al massimo. Spingi i fianchi verso i talloni. Senti lo stretching interno coscia.';

  @override
  String get desc_adductbackward_st =>
      'A quattro zampe, ginocchia larghe. Tendi una gamba di lato. Spingi i fianchi verso i talloni. Senti lo stretching.';

  @override
  String get desc_foam_hipadduct_ex =>
      'Sulla schiena, rullo sotto i fianchi. Allarga le ginocchia poi avvicinale lentamente usando l\'interno coscia.';

  @override
  String get desc_latstretchquadruped_ex =>
      'A quattro zampe. Abbassa i fianchi verso i talloni tendendo le braccia avanti. Premi il petto verso il pavimento.';

  @override
  String get desc_scapularretraction_ex =>
      'In piedi, braccia piegate. Tira i gomiti indietro per stringere le scapole. Apri il petto senza alzare le spalle.';

  @override
  String get desc_quadrupedchin_ex =>
      'A quattro zampe. Ritrai il mento per fare un \'doppio mento\'. Allinea il collo senza abbassare la testa.';

  @override
  String get desc_quadbackward_ex =>
      'A quattro zampe. Spingi il pavimento e arretra i fianchi verso i talloni. Tieni la schiena neutra, senza incurvare.';

  @override
  String get desc_quadrupedheadrot_ex =>
      'A quattro zampe. Ruota lentamente la testa per guardare sopra la spalla. Concentrati sul movimento del collo.';

  @override
  String get desc_catcamel_ex =>
      'A quattro zampe. Incurva la schiena verso il soffitto (Gatto), poi inarca guardando avanti (Mucca).';

  @override
  String get desc_quadforward_ex =>
      'A quattro zampe. Avanza il corpo finché le spalle superano i polsi. Tieni la schiena neutra.';

  @override
  String get desc_supineelechinrot_ex =>
      'Sulla schiena, braccia in alto. Ritrai il mento. Ruota lentamente la testa di lato tenendo il mento ritratto.';

  @override
  String get desc_supinechinele_ex =>
      'Sulla schiena. Ritrai il mento (\'doppio mento\'). Non staccare la testa, senti il collo allungarsi.';

  @override
  String get desc_supine_headrot_ex =>
      'Sulla schiena. Ritrai il mento e ruota la testa a destra e sinistra. Non alzare il mento.';

  @override
  String get desc_supinechin_ex =>
      'Sulla schiena. Ritrai il mento per allineare il collo. Tieni la nuca a terra.';

  @override
  String get desc_supine_headelechin_ex =>
      'Sulla schiena, solleva la testa 1-2cm. Guarda le ginocchia e ritrai il mento. Tendi le mani verso i piedi.';

  @override
  String get desc_rhomboidstretchquadruped_ex =>
      'A quattro zampe. Passa un braccio sotto l\'ascella opposta, palmo in su. Senti lo stretching alta schiena.';

  @override
  String get desc_gluteusmaxfroglift_ex =>
      'Sulla schiena, piante piedi unite (rana). Solleva i fianchi verso il soffitto stringendo i glutei.';

  @override
  String get desc_gluteusmaxdfkneflexleglift_ex =>
      'A pancia in giù, fronte sulle mani. Piega un ginocchio a 90°, piede flex. Solleva la coscia stringendo il gluteo.';

  @override
  String get desc_gluteusmaxdfkneextleglift_ex =>
      'A pancia in giù. Gamba tesa, dita verso tibia. Solleva la gamba col gluteo.';

  @override
  String get desc_gluteusmaxpfkneflexleglift_ex =>
      'A pancia in giù. Ginocchio piegato a 90°, punte tese. Solleva la coscia col gluteo.';

  @override
  String get desc_gluteusmaxopfkneextleglift_ex =>
      'A pancia in giù. Gamba tesa, punte tese. Solleva la gamba col gluteo.';

  @override
  String get desc_gluteusmaxstandleglift_ex =>
      'In piedi fronte al muro. Ginocchio piegato a 90°, solleva la gamba indietro col gluteo. Tieni il busto stabile.';

  @override
  String get desc_sitkneeupdown_ex =>
      'Seduto, una gamba tesa. Fai piccoli movimenti su-giù con la gamba tesa. Contrai la coscia.';

  @override
  String get desc_sitkneeextband_ex =>
      'Seduto, elastico alla caviglia. Estendi il ginocchio lentamente. Contrai la coscia.';

  @override
  String get desc_bridgekneeext_ex =>
      'Sulla schiena, un ginocchio piegato, l\'altro teso a terra. Solleva la gamba tesa al soffitto e scendi.';

  @override
  String get desc_bridgekneeext_exhold =>
      'Sulla schiena, un ginocchio piegato. Tendi l\'altra gamba e solleva leggermente i fianchi. Tieni la posizione.';

  @override
  String get desc_bridgekneeextcircle_ex =>
      'Sulla schiena, un ginocchio piegato. Solleva i fianchi e la gamba tesa. Disegna piccoli cerchi con la gamba.';

  @override
  String get desc_towelkneeext_exhold =>
      'Seduto gambe tese, asciugamano arrotolato sotto un ginocchio. Premi il ginocchio contro l\'asciugamano contraendo la coscia.';

  @override
  String get desc_foamkneeext_exhold =>
      'Seduto, rullo sotto il ginocchio. Tendi la gamba per staccare il tallone. Tieni la contrazione.';

  @override
  String get desc_deadliftwallsingleleg_ex =>
      'In piedi di lato al muro. Inclinati in avanti tendendo una gamba indietro. Tieni la schiena dritta.';

  @override
  String get desc_deadliftsingleleg_ex =>
      'In piedi su una gamba. Inclinati in avanti tendendo l\'altra gamba indietro. Torna su.';

  @override
  String get desc_deadliftsinglelegfixed_ex =>
      'In piedi, un piede appoggiato dietro su una sedia. Inclinati in avanti tenendo la schiena dritta.';

  @override
  String get desc_deadbug_ex =>
      'Sulla schiena, braccia e gambe sollevate. Estendi braccio e gamba opposti verso terra senza staccare la schiena.';

  @override
  String get desc_balldeadbug_ex =>
      'Sulla schiena, tieni una palla tra mani e ginocchia. Estendi braccio e gamba opposti tenendo la palla.';

  @override
  String get desc_deadbugcore_ex =>
      'Sulla schiena, ginocchia piegate. Espira, appiattisci la schiena. Estendi gambe al soffitto e braccia avanti. Tieni.';

  @override
  String get desc_ecalfraiseev_ex =>
      'In piedi. Solleva i talloni premendo sui bordi esterni dei piedi (mignoli).';

  @override
  String get desc_incalfraise_ex =>
      'In piedi. Solleva i talloni premendo verso l\'interno (come se le piante si guardassero).';

  @override
  String get desc_calrasie_ex =>
      'In piedi. Solleva i talloni in alto premendo sulle dita. Scendi piano.';

  @override
  String get desc_kneeflecalfraise_ex =>
      'In piedi, ginocchia leggermente piegate. Solleva i talloni tenendo le ginocchia piegate.';

  @override
  String get desc_heelraiseball_ex =>
      'In piedi, palla tra i talloni. Stringi la palla e solleva i talloni.';

  @override
  String get desc_obliquelunge_ex =>
      'In piedi. Fai un passo indietro incrociato (inchino). Tieni il bacino frontale.';

  @override
  String get desc_reverselunge_ex =>
      'In piedi. Fai un grande passo indietro e scendi in affondo. Torna su.';

  @override
  String get desc_minilunge_ex =>
      'In piedi, piedi sfalsati. Piega leggermente le ginocchia (mini affondo).';

  @override
  String get desc_sidelunge_ex =>
      'In piedi. Fai un grande passo laterale e siediti su quella gamba. L\'altra resta tesa.';

  @override
  String get desc_forwardlunge_ex =>
      'In piedi. Fai un passo avanti e scendi in affondo. Spingi sul tallone avanti per tornare.';

  @override
  String get desc_lungetwistbackward_ex =>
      'Affondo posteriore. Ruota il busto verso la gamba avanti.';

  @override
  String get desc_lungetwistforward_ex =>
      'Affondo anteriore. Ruota il busto verso la gamba avanti.';

  @override
  String get desc_neckstretcharmopen_ex =>
      'Seduto o in piedi. Tendi un braccio di lato. Inclina la testa dal lato opposto.';

  @override
  String get desc_necktractionocciput_ex =>
      'Mani dietro la testa. Tira dolcemente la testa verso l\'alto ritraendo il mento.';

  @override
  String get desc_neckisometriclateral_ex =>
      'Spingi la testa contro la tua mano di lato, resisti senza muovere.';

  @override
  String get desc_neckisometricextension_ex =>
      'Spingi la nuca contro le mani, resisti senza muovere.';

  @override
  String get desc_neckisometricrotation_ex =>
      'Prova a ruotare la testa contro la mano che resiste.';

  @override
  String get desc_necktractionchin_ex =>
      'Pugni sotto il mento. Spingi dolcemente il mento verso l\'alto.';

  @override
  String get desc_neckextensionrange_ex =>
      'Mani sul petto. Inclina la testa indietro dolcemente.';

  @override
  String get desc_neckrotationrange_ex =>
      'Ruota la testa lentamente da un lato e poi dall\'altro.';

  @override
  String get desc_monsterwalkside_ex =>
      'Posizione squat con elastico. Cammina di lato mantenendo tensione.';

  @override
  String get desc_monsterwalkforward_ex =>
      'Posizione squat con elastico. Cammina in avanti in diagonale.';

  @override
  String get desc_monsterwalkstationaryforward_ex =>
      'Squat con elastico. Avanza un piede poi torna.';

  @override
  String get desc_ankleeversionseatedband_ex =>
      'Seduto, elastico al piede. Spingi il piede verso l\'esterno contro resistenza.';

  @override
  String get desc_ankleinversionseatedband_ex =>
      'Seduto, elastico al piede. Ruota la pianta del piede verso l\'interno.';

  @override
  String get desc_anklemobilitywriting_ex =>
      'Scrivi l\'alfabeto in aria col tuo alluce.';

  @override
  String get desc_anklemobilitybandlunge_ex =>
      'Affondo con elastico che tira la caviglia indietro. Avanza il ginocchio.';

  @override
  String get desc_anklemobilityplantarflexionband_ex =>
      'Seduto, punta il piede in giù contro l\'elastico.';

  @override
  String get desc_anklemobilitystandingdorsiflexionband_ex =>
      'Affondo con elastico che tira la caviglia. Avanza il ginocchio.';

  @override
  String get desc_anklemobilityseateddorsiflexionband_ex =>
      'Seduto, tira le dita verso la tibia contro l\'elastico.';

  @override
  String get desc_footmuscle_rel =>
      'Rotola la pianta del piede su uno strumento di massaggio.';

  @override
  String get desc_seatbandrow_ex =>
      'Seduto o in piedi. Tira l\'elastico indietro stringendo le scapole.';

  @override
  String get desc_bandhight_ex =>
      'Braccia in alto con elastico. Allarga le braccia ai lati.';

  @override
  String get desc_bandpullquadruped_ex =>
      'A quattro zampe. Tira l\'elastico con un braccio verso l\'anca.';

  @override
  String get desc_bandpulltrunkextension_ex =>
      'In piedi. Raddrizza il busto contro la resistenza dell\'elastico.';

  @override
  String get desc_bandpulltrunkrotation_ex =>
      'In piedi di lato. Tira l\'elastico in diagonale alta ruotando il busto.';

  @override
  String get desc_bandpullapart_ex =>
      'Braccia avanti. Allarga l\'elastico orizzontalmente e in diagonale.';

  @override
  String get desc_bandpullstandingrow1_ex =>
      'In piedi inclinato. Tira l\'elastico verso i fianchi (Rowing).';

  @override
  String get desc_bandpullstandingrow2_ex =>
      'In piedi. Tira l\'elastico indietro, gomiti vicini al corpo.';

  @override
  String get desc_bandpullfacepull_ex =>
      'Tira l\'elastico verso il viso, gomiti alti.';

  @override
  String get desc_briddog_ex =>
      'A quattro zampe. Tendi braccio e gamba opposti.';

  @override
  String get desc_wallarmelev_ex =>
      'Schiena al muro. Fai scivolare le braccia lungo il muro verso l\'alto.';

  @override
  String get desc_wallarmelevheadrot_ex =>
      'Schiena al muro. Alza un braccio e ruota la testa verso la mano.';

  @override
  String get desc_wallarmelevchinin_ex =>
      'Schiena al muro, mento ritratto. Alza un braccio.';

  @override
  String get desc_wallfacingpushheadrot_ex =>
      'Fronte al muro, braccia in alto. Ruota la testa.';

  @override
  String get desc_wallsilde_ex =>
      'Fronte al muro. Fai scivolare gli avambracci verso l\'alto.';

  @override
  String get desc_bridgewband_ex => 'Ponte con elastico sui fianchi.';

  @override
  String get desc_bridgewball_ex => 'Ponte con palla tra le ginocchia.';

  @override
  String get desc_bridgeoneleglift_ex => 'Ponte su una gamba.';

  @override
  String get desc_bridge_ex => 'Sollevamento bacino classico.';

  @override
  String get desc_antscalene_st =>
      'Mani su clavicola. Ruota la testa e guarda in alto all\'opposto.';

  @override
  String get desc_midscalene_st =>
      'Mani su clavicola. Inclina la testa di lato.';

  @override
  String get desc_postscalene_st =>
      'Mani su clavicola. Ruota la testa verso l\'ascella dello stesso lato.';

  @override
  String get desc_sideplank_ex => 'Plank laterale sull\'avambraccio.';

  @override
  String get desc_sideplankkneebenthalf_ex =>
      'Plank laterale ginocchia piegate.';

  @override
  String get desc_sideplankkneeextendedhalf_ex => 'Plank laterale gambe tese.';

  @override
  String get desc_sideplankkneeextendedarmextended_ex =>
      'Plank laterale braccio alzato.';

  @override
  String get desc_flexuppertrapezius_st =>
      'Seduto, mano sotto la sedia. Tira la testa verso la spalla opposta.';

  @override
  String get desc_sideuppertrapezius_st =>
      'Seduto, mano sotto la sedia. Inclina la testa lato opposto.';

  @override
  String get desc_superman_ex =>
      'A pancia in giù. Solleva braccia e gambe contemporaneamente.';

  @override
  String get desc_supermanoneleglift_ex =>
      'A pancia in giù. Solleva braccio e gamba opposti.';

  @override
  String get desc_ballwsquat_ex => 'Squat con palla tra le ginocchia.';

  @override
  String get desc_squat_ex => 'Squat classico.';

  @override
  String get desc_widesquat_ex => 'Squat largo (Sumo).';

  @override
  String get desc_minisquat_ex => 'Piccolo squat (45 gradi).';

  @override
  String get desc_smosquat_ex => 'Squat Sumo profondo.';

  @override
  String get desc_dumbellsquat_ex => 'Squat con manubrio.';

  @override
  String get desc_squatonelegfixedquadriceps_ex =>
      'Squat bulgaro (focus quadricipiti).';

  @override
  String get desc_squatonelegfixedglute_ex => 'Squat bulgaro (focus glutei).';

  @override
  String get desc_achillesstretchwall_ex =>
      'Affondo fronte al muro. Stira il tendine d\'Achille.';

  @override
  String get desc_serratusanteriorpushpluselbow_ex =>
      'A quattro zampe su gomiti. Arrotonda l\'alta schiena.';

  @override
  String get desc_serratusanteriorpushplus_ex =>
      'A quattro zampe braccia tese. Spingi il pavimento per allargare le scapole.';

  @override
  String get desc_serratusanteriorsupinepushplusband_ex =>
      'Sulla schiena con elastico. Spingi i pugni verso il soffitto.';

  @override
  String get desc_serratusanteriorsupinepushplus_ex =>
      'Sulla schiena. Spingi le braccia verso il soffitto.';

  @override
  String get desc_serratusanteriorstandingpushplusband_ex =>
      'In piedi con elastico. Spingi le braccia in avanti.';

  @override
  String get desc_shouldermoflexion_ex =>
      'In piedi. Alza le braccia avanti fino in alto.';

  @override
  String get desc_shouldermoabduction_ex =>
      'In piedi. Alza le braccia lateralmente.';

  @override
  String get desc_shouldermoir_ex =>
      'Mani dietro la schiena con asciugamano. Scorri su/giù.';

  @override
  String get desc_shouldermoext_ex =>
      'Di lato al muro, braccio dietro contro il muro. Fai uno squat.';

  @override
  String get desc_chinsidelying_ex =>
      'Sdraiato sul fianco. Ritrai il mento e inclina la testa indietro.';

  @override
  String get desc_piriformis_st =>
      'Sulla schiena, caviglia su ginocchio opposto. Tira la gamba verso te.';

  @override
  String get desc_iliopsoasstandingbandpull_ex =>
      'In piedi, elastico ai piedi. Solleva un ginocchio.';

  @override
  String get desc_iliopsoaskettlebelllift_ex =>
      'In piedi, piede nel kettlebell. Solleva il ginocchio.';

  @override
  String get desc_iliopsoassupinelegraise_ex =>
      'Sulla schiena. Solleva le gambe tese.';

  @override
  String get desc_iliopsoasseatedbandpull_ex =>
      'Seduto, elastico ai piedi. Tira un ginocchio.';

  @override
  String get desc_iliopsoasseatedabdbandpull_ex =>
      'Seduto. Tira un ginocchio aprendolo di lato.';

  @override
  String get desc_jumpwsoft_ex => 'Salto con atterraggio morbido.';

  @override
  String get desc_calfstretchstairs_ex => 'Talloni nel vuoto su uno scalino.';

  @override
  String get desc_calfstretchkneeflexion_st =>
      'Fronte al muro, ginocchia piegate. Stretching soleo.';

  @override
  String get desc_calfstretchbandpull_ex =>
      'Seduto, tira il piede con un elastico.';

  @override
  String get desc_calfstretchwall_ex =>
      'Fronte al muro, affondo. Stretching polpaccio.';

  @override
  String get desc_calfstretchtowel_st =>
      'Seduto, tira il piede con un asciugamano.';

  @override
  String get desc_gmedkneeflexlegup_ex =>
      'Sul fianco, ginocchia piegate. Solleva la gamba.';

  @override
  String get desc_gmedkneeextlegup_ex =>
      'Sul fianco, gamba tesa. Solleva la gamba.';

  @override
  String get desc_gmedbandflexlegup_ex =>
      'Sul fianco, ginocchia piegate con elastico. Solleva la gamba.';

  @override
  String get desc_gmedbandextlegup_ex =>
      'Sul fianco, gamba tesa con elastico. Solleva la gamba.';

  @override
  String get desc_gmedwall_ex =>
      'Affondo laterale contro muro. Spingi il ginocchio contro il muro.';

  @override
  String get desc_gmedbridge_ex => 'Ponte con elastico attorno alle ginocchia.';

  @override
  String get desc_gmedbandstand_ex =>
      'In piedi, elastico alle ginocchia. Spingi le ginocchia verso l\'esterno.';

  @override
  String get desc_kettleswing_ex => 'Swing con Kettlebell.';

  @override
  String get desc_kettlesquat_ex => 'Squat con Kettlebell.';

  @override
  String get desc_clamshell_ex =>
      'Sul fianco, ginocchia piegate. Apri il ginocchio (Conchiglia).';

  @override
  String get desc_clamshellband_ex => 'Conchiglia con elastico.';

  @override
  String get desc_chintuckseated_ex => 'Seduto. Ritrai il mento.';

  @override
  String get desc_chintuckplank_ex => 'In plank. Ritrai il mento.';

  @override
  String get desc_shortfoot_ex =>
      'Piede a terra. Avvicina dita e tallone senza piegare le dita.';

  @override
  String get desc_footsciss_ex => 'Alza alluce / Alza altre dita.';

  @override
  String get desc_flatfootexercisebandgrab_ex =>
      'Afferra l\'elastico con l\'alluce.';

  @override
  String get desc_flatfootexercisebandrockpaperscissors_ex =>
      'Alza le dita contro l\'elastico.';

  @override
  String get desc_flatfootexercisetowelgrab_ex =>
      'Afferra un asciugamano con le dita.';

  @override
  String get desc_onelegflatfootshortfoot_ex =>
      'In piedi su un piede. Fai l\'esercizio piede corto.';

  @override
  String get desc_plank_ex => 'Plank classico.';

  @override
  String get desc_plankhalf_ex => 'Plank sulle ginocchia.';

  @override
  String get desc_plankhalfkneebent_ex => 'Plank ginocchia piegate.';

  @override
  String get desc_hamstringstretchfigure4_st => 'Stretching ischio a 4.';

  @override
  String get desc_hamstringstretchtowel_st =>
      'Sulla schiena, tira la gamba tesa con un asciugamano.';

  @override
  String get desc_hamstringstandingkneeflexion_ex =>
      'In piedi, piega il ginocchio posteriore con elastico.';

  @override
  String get desc_hamstringpronekneeflexion_ex =>
      'A pancia in giù, piega il ginocchio con elastico.';

  @override
  String get desc_supinelumbarkneepull_ex =>
      'Sulla schiena, ginocchia al petto.';

  @override
  String get desc_lumbarextensionhandwalk_ex =>
      'A pancia in giù. Cammina con le mani.';

  @override
  String get desc_lumbarextensionsphinx_ex => 'Posizione della Sfinge.';

  @override
  String get desc_lumbarextensionchin_ex =>
      'A pancia in giù, mani sotto il mento.';

  @override
  String get desc_lumbarextensionelbowextension_ex => 'Cobra (braccia tese).';

  @override
  String get desc_rotatorcuff90abductionexternalrotation_ex =>
      'Rotazione esterna spalla braccio a 90°.';

  @override
  String get desc_rotatorcuff90abductioninternalrotation_ex =>
      'Rotazione interna spalla braccio a 90°.';

  @override
  String get desc_rotatorcuffexternalrotation_ex =>
      'Rotazione esterna spalla gomito al corpo.';

  @override
  String get desc_rotatorcuffinternalrotation_ex =>
      'Rotazione interna spalla gomito al corpo.';

  @override
  String get desc_rotatorcuffserratusinfraspinatus_ex =>
      'Movimenti braccia con elastico (Serratus/Infra).';

  @override
  String get desc_suboccipitalreleasefinger_rel =>
      'Massaggio base cranio con dita.';

  @override
  String get desc_suboccipitalreleasefoamroller_rel =>
      'Massaggio base cranio con rullo.';

  @override
  String get desc_scm_st => 'Stretching muscolo del collo (SCM).';

  @override
  String get desc_thoracicmobilityflexion_ex =>
      'Seduto, arrotonda la schiena braccia avanti.';

  @override
  String get desc_thoracicmobilityelbowflexionextension_ex =>
      'Seduto, mani dietro testa. Apri/Chiudi.';

  @override
  String get desc_thoracicmobilityarmextensionextension_ex =>
      'Seduto, apri le braccia e il petto.';

  @override
  String get desc_foamthoracicext_ex => 'Estensione dorso su rullo.';

  @override
  String get desc_thoracicrotationquadruped_ex =>
      'A quattro zampe, mano dietro testa. Ruota.';

  @override
  String get desc_thoracicmoseatopen_ex => 'Seduto, apri un braccio indietro.';

  @override
  String get desc_thoracicmoseatarmopen_ex =>
      'Seduto braccia avanti. Ruota il busto.';

  @override
  String get desc_thoracicmoseated_ex =>
      'Seduto mani dietro testa. Ruota il busto.';

  @override
  String get desc_thoracicrotarmopenquadruped_ex =>
      'A quattro zampe. Alza un braccio al soffitto.';

  @override
  String get desc_thoracicrotationfoamroller_ex =>
      'Sul fianco, ginocchio su rullo. Apri il braccio.';

  @override
  String get desc_hiphingeballpushup_ex =>
      'Seduto su palla. Inclinati in avanti.';

  @override
  String get desc_hiphingefoamroller_ex =>
      'In piedi con rullo. Inclinati in avanti (Hip Hinge).';

  @override
  String get desc_golflungetrunkrotation_ex =>
      'Affondo con manubrio. Rotazione del busto.';

  @override
  String get desc_golfbandtrunkrotation_ex =>
      'Affondo con elastico. Rotazione del busto.';

  @override
  String get desc_golfholdingbandtrunkrotation_ex =>
      'In piedi con elastico. Rotazione del busto.';

  @override
  String get desc_golfswing_ex => 'Swing da golf con elastico.';

  @override
  String get desc_golfforwardmoveswing_ex => 'Swing con passo avanti.';

  @override
  String get desc_golfsidemovetrunkrotation_ex =>
      'Passo laterale e rotazione busto.';

  @override
  String get desc_golfstatictrunkrotation_ex => 'Rotazione busto statica.';

  @override
  String get desc_golftrunkrotationstabilization_ex =>
      'Ponte su palla con rotazione braccia.';

  @override
  String get desc_golftrunkstabilization_ex => 'Ponte su palla braccia tese.';

  @override
  String get desc_golffoamrollertrunkrotation_ex =>
      'Affondo con rullo. Rotazione busto.';

  @override
  String get desc_lungejack_ex => 'Affondo saltato con battito mani.';

  @override
  String get desc_mountainclimber_ex => 'Mountain Climber.';

  @override
  String get desc_torsotwist_ex => 'Rotazione del busto in piedi.';

  @override
  String get desc_bicyclecrunch_ex => 'Addominali bicicletta.';

  @override
  String get desc_skaterhops_ex => 'Salti pattinatore.';

  @override
  String get desc_stancejack_ex => 'Salti divaricati tocco terra.';

  @override
  String get desc_slowburpee_ex => 'Burpee lento.';

  @override
  String get desc_sidelegraise_ex => 'Sollevamento gamba laterale in piedi.';

  @override
  String get desc_jumpingjack_ex => 'Jumping Jack.';

  @override
  String get desc_walkinginplace_ex => 'Marcia sul posto.';

  @override
  String get desc_jumpinplace_ex => 'Saltelli sul posto.';

  @override
  String get desc_jumpfrontarm_ex => 'Salti braccia avanti.';

  @override
  String get desc_fastfeet_ex => 'Piedi veloci.';

  @override
  String get desc_flyjack_ex => 'Salti braccia aperte (Fly Jack).';

  @override
  String get desc_plankleglift_ex => 'Plank con sollevamento gamba.';

  @override
  String get desc_highkneejack_ex => 'Ginocchia alte con battito.';

  @override
  String get desc_restcardiorunning_ex =>
      'Corsa leggera sul posto (Riposo attivo).';

  @override
  String get desc_crossovertoetouch_ex => 'Tocco punta incrociato.';

  @override
  String get desc_trunkkick_ex => 'Calcio alto.';

  @override
  String get desc_trunkflex_ex => 'Flessione laterale del busto.';

  @override
  String get cat_core => 'Stabilità Core';

  @override
  String get cat_chin_tuck => 'Mento Indentro';

  @override
  String get cat_neck => 'Esercizi Collo';

  @override
  String get cat_chest_stretch => 'Stretching Petto';

  @override
  String get cat_thoracic_mobility => 'Mobilità Toracica';

  @override
  String get cat_shoulder_stability => 'Stabilità Spalla';

  @override
  String get cat_band_pull => 'Tirata Elastico';

  @override
  String get cat_lumbar_flexion => 'Flessione Lombare';

  @override
  String get cat_lumbar_extension => 'Estensione Lombare';

  @override
  String get cat_lower_body_stretch => 'Stretching Gambe';

  @override
  String get cat_hip_flexion => 'Flessione Anca';

  @override
  String get cat_hip_adduction => 'Adduzione Anca';

  @override
  String get cat_quadriceps => 'Quadricipiti';

  @override
  String get cat_iliopsoas => 'Ileo-psoas';

  @override
  String get cat_gluteus_maximus => 'Grande Gluteo';

  @override
  String get cat_gluteus_medius => 'Medio Gluteo';

  @override
  String get cat_ankle_foot => 'Caviglia/Piede';

  @override
  String get cat_flat_foot => 'Piede Piatto';

  @override
  String get cat_quadruped => 'Quadrupedia';

  @override
  String get cat_bridge => 'Ponte';

  @override
  String get cat_clamshell => 'Conchiglia';

  @override
  String get cat_plank => 'Plank';

  @override
  String get cat_lunge => 'Affondo';

  @override
  String get cat_squat => 'Squat';

  @override
  String get cat_deadlift => 'Stacco da Terra';

  @override
  String get cat_hip_hinge => 'Hip Hinge';

  @override
  String get cat_monster_walk => 'Monster Walk';

  @override
  String get cat_kettlebell => 'Kettlebell';

  @override
  String get cat_wall_exercise => 'Esercizi Muro';

  @override
  String get cat_diet_short_term => 'Dieta Breve Termine';

  @override
  String get ex_hip_hinge_foamroller => 'Hip Hinge (Rullo)';

  @override
  String get ex_hip_hinge_ball_pushup => 'Hip Hinge (Palla)';

  @override
  String get ex_kettlebell_swing => 'Kettlebell Swing';

  @override
  String get ex_deadlift_single_leg => 'Stacco 1 Gamba';

  @override
  String get ex_deadlift_wall_single_leg => 'Stacco 1 Gamba (Muro)';

  @override
  String get ex_deadlift_single_leg_fixed => 'Stacco 1 Gamba (Fisso)';

  @override
  String get ex_thoracic_rot_quadruped => 'Rotazione Toracica (4 Zampe)';

  @override
  String get ex_thoracic_rot_arm_open_quad => 'Rot. Toracica Braccio Aperto';

  @override
  String get ex_thoracic_rot_foamroller => 'Rot. Toracica (Rullo)';

  @override
  String get ex_thoracic_rot_seated => 'Rot. Toracica (Seduto)';

  @override
  String get ex_thoracic_rot_seat_open => 'Rot. Toracica (Seduto Aperto)';

  @override
  String get ex_thoracic_rot_seat_arm_open => 'Rot. Toracica Braccio Aperto';

  @override
  String get ex_foam_thoracic_ext => 'Est. Toracica (Rullo)';

  @override
  String get ex_thoracic_mobility_flex => 'Mobilità Toracica (Flex)';

  @override
  String get ex_thoracic_mobility_elbow_flex_ext =>
      'Mobilità Toracica (Gomiti)';

  @override
  String get ex_thoracic_mobility_arm_ext_ext => 'Mobilità Toracica (Braccia)';

  @override
  String get ex_band_pull_trunk_ext => 'Tirata Elastico (Ext Busto)';

  @override
  String get ex_cat_camel => 'Gatto-Mucca';

  @override
  String get ex_supine_lumbar_knee_pull => 'Flessione Lombare (Ginocchia)';

  @override
  String get ex_pelvic_posterior_tilt => 'Bacino Indietro';

  @override
  String get ex_trunk_flex => 'Flessione Laterale Busto';

  @override
  String get ex_crossover_toe_touch => 'Tocco Punta Incrociato';

  @override
  String get ex_foot_muscle_massage => 'Massaggio Piede';

  @override
  String get ex_short_foot => 'Piede Corto';

  @override
  String get ex_one_leg_short_foot => 'Piede Corto 1 Gamba';

  @override
  String get ex_ankle_inversion_seated_band => 'Inversione Caviglia (Elastico)';

  @override
  String get ex_towel_grab => 'Presa Asciugamano';

  @override
  String get ex_band_grab => 'Presa Elastico';

  @override
  String get ex_foot_rock_paper_scissors => 'Morra Cinese Piede';

  @override
  String get ex_band_foot_rock_paper_scissors =>
      'Morra Cinese Piede (Elastico)';

  @override
  String get ex_clamshell => 'Conchiglia';

  @override
  String get ex_clamshell_band => 'Conchiglia (Elastico)';

  @override
  String get ex_gmed_knee_flex_leg_up => 'Medio Gluteo Ginocchio Piegato';

  @override
  String get ex_gmed_band_flex_leg_up => 'Medio Gluteo Piegato (Elastico)';

  @override
  String get ex_kettlebell_squat => 'Squat Kettlebell';

  @override
  String get ex_iliopsoas_standing_band_pull => 'Tirata Psoas In Piedi';

  @override
  String get ex_iliopsoas_kettlebell_lift => 'Sollevamento Psoas Kettlebell';

  @override
  String get ex_iliopsoas_supine_leg_raise => 'Sollevamento Gamba Supino';

  @override
  String get ex_iliopsoas_seated_band_pull => 'Tirata Psoas Seduto';

  @override
  String get ex_iliopsoas_seated_abd_band_pull => 'Tirata Psoas Seduto Abd';

  @override
  String get ex_foam_hip_flex_knee_flex => 'Flessione Anca (Rullo)';

  @override
  String get ex_foam_hip_flex_knee_ext => 'Estensione Anca (Rullo)';

  @override
  String get ex_squat => 'Squat';

  @override
  String get ex_wide_squat => 'Squat Largo';

  @override
  String get ex_mini_squat => 'Mini Squat';

  @override
  String get ex_sumo_squat => 'Sumo Squat';

  @override
  String get ex_dumbbell_squat => 'Squat Manubrio';

  @override
  String get ex_ball_squat => 'Squat Palla';

  @override
  String get ex_squat_one_leg_fixed_quad => 'Squat 1 Gamba (Quadricipiti)';

  @override
  String get ex_squat_one_leg_fixed_glute => 'Squat 1 Gamba (Glutei)';

  @override
  String get ex_lumbar_ext_sphinx => 'Ext Lombare (Sfinge)';

  @override
  String get ex_lumbar_ext_elbow_ext => 'Ext Lombare (Gomiti)';

  @override
  String get ex_lumbar_ext_hand_walk => 'Ext Lombare (Mani)';

  @override
  String get ex_lumbar_ext_chin => 'Ext Lombare (Mento)';

  @override
  String get ex_superman => 'Superman';

  @override
  String get ex_superman_one_leg => 'Superman (1 Gamba)';

  @override
  String get ex_bird_dog => 'Bird Dog';

  @override
  String get ex_pelvic_anterior_tilt => 'Bacino Avanti';

  @override
  String get ex_plank => 'Plank';

  @override
  String get ex_plank_half => 'Mezzo Plank';

  @override
  String get ex_plank_half_knee_bent => 'Mezzo Plank Ginocchia';

  @override
  String get ex_side_plank => 'Plank Laterale';

  @override
  String get ex_side_plank_knee_bent_half => 'Plank Laterale Ginocchia';

  @override
  String get ex_side_plank_knee_ext_half => 'Plank Laterale Gambe';

  @override
  String get ex_side_plank_knee_ext_arm_ext => 'Plank Laterale Braccio Su';

  @override
  String get ex_bridge => 'Ponte';

  @override
  String get ex_bridge_one_leg => 'Ponte 1 Gamba';

  @override
  String get ex_bridge_band => 'Ponte (Elastico)';

  @override
  String get ex_bridge_ball => 'Ponte (Palla)';

  @override
  String get ex_hip_adductor_bridge_ball => 'Ponte Adduttori (Palla)';

  @override
  String get ex_gmed_bridge => 'Ponte Medio Gluteo';

  @override
  String get ex_bridge_knee_ext => 'Ponte Ext Ginocchio';

  @override
  String get ex_bridge_knee_ext_hold => 'Ponte Ext Ginocchio (Tenuta)';

  @override
  String get ex_bridge_knee_ext_circle => 'Ponte Ext Ginocchio (Cerchio)';

  @override
  String get ex_wall_slide => 'Scivolamento Muro';

  @override
  String get ex_wall_arm_elev => 'Elevazione Braccia Muro';

  @override
  String get ex_wall_arm_elev_chin_in => 'Elevazione Braccia (Mento)';

  @override
  String get ex_wall_arm_elev_head_rot => 'Elevazione Braccia (Testa)';

  @override
  String get ex_wall_head_rot => 'Rotazione Testa Muro';

  @override
  String get ex_gmed_wall => 'Medio Gluteo Muro';

  @override
  String get ex_calf_stretch_wall => 'Stretch Polpaccio Muro';

  @override
  String get ex_achilles_stretch_wall => 'Stretch Achille Muro';

  @override
  String get ex_chest_stretch_wall => 'Stretch Petto Muro';

  @override
  String get ex_band_pull_apart => 'Apertura Elastico';

  @override
  String get ex_band_pull_standing_row_1 => 'Rowing In Piedi 1';

  @override
  String get ex_band_pull_standing_row_2 => 'Rowing In Piedi 2';

  @override
  String get ex_band_face_pull => 'Face Pull';

  @override
  String get ex_band_pull_trunk_rot => 'Tirata Rotazione Busto';

  @override
  String get ex_band_pull_quadruped => 'Tirata Quadrupedia';

  @override
  String get ex_ankle_eversion_seated_band => 'Eversione Caviglia (Seduto)';

  @override
  String get ex_ankle_mobility_writing => 'Mobilità Caviglia (Scrittura)';

  @override
  String get ex_ankle_mobility_band_lunge => 'Mobilità Caviglia (Affondo)';

  @override
  String get ex_ankle_mobility_standing_dorsi_band => 'Dorsiflessione In Piedi';

  @override
  String get ex_ankle_mobility_plantar_band => 'Flessione Plantaire';

  @override
  String get ex_in_calf_raise => 'Sollevamento Polpaccio Int';

  @override
  String get ex_e_calf_raise_ev => 'Sollevamento Polpaccio Est';

  @override
  String get ex_calf_stretch_knee_flex => 'Stretch Polpaccio (Piegato)';

  @override
  String get ex_calf_raise => 'Sollevamento Polpaccio';

  @override
  String get ex_heel_raise_ball => 'Sollevamento Tallone (Palla)';

  @override
  String get ex_knee_flex_calf_raise => 'Sollevamento Polpaccio Piegato';

  @override
  String get ex_monster_walk_side => 'Monster Walk Laterale';

  @override
  String get ex_monster_walk_forward => 'Monster Walk Avanti';

  @override
  String get ex_monster_walk_stationary_forward => 'Monster Walk Sul Posto';

  @override
  String get ex_neck_iso_lateral => 'Iso Collo Laterale';

  @override
  String get ex_neck_iso_extension => 'Iso Collo Estensione';

  @override
  String get ex_neck_iso_rotation => 'Iso Collo Rotazione';

  @override
  String get ex_neck_ext_range => 'Range Est Collo';

  @override
  String get ex_neck_rot_range => 'Range Rot Collo';

  @override
  String get ex_suboccipital_rel_finger => 'Rilascio Cranio (Dita)';

  @override
  String get ex_suboccipital_rel_foamroller => 'Rilascio Cranio (Rullo)';

  @override
  String get ex_scm_stretch => 'Stretch SCM';

  @override
  String get ex_levator_scap_stretch => 'Stretch Elevatore Scapola';

  @override
  String get ex_upper_trap_stretch_front => 'Stretch Trapezio (Avanti)';

  @override
  String get ex_upper_trap_stretch_side => 'Stretch Trapezio (Lato)';

  @override
  String get ex_mid_scalene_stretch => 'Stretch Scaleno Medio';

  @override
  String get ex_post_scalene_stretch => 'Stretch Scaleno Post';

  @override
  String get ex_ant_scalene_stretch => 'Stretch Scaleno Ant';

  @override
  String get ex_neck_stretch_arm_open => 'Stretch Collo Braccio Aperto';

  @override
  String get ex_neck_traction_occiput => 'Trazione Collo (Occipite)';

  @override
  String get ex_neck_traction_chin => 'Trazione Collo (Mento)';

  @override
  String get ex_mini_lunge => 'Mini Affondo';

  @override
  String get ex_forward_lunge => 'Affondo Avanti';

  @override
  String get ex_reverse_lunge => 'Affondo Indietro';

  @override
  String get ex_side_lunge => 'Affondo Laterale';

  @override
  String get ex_oblique_lunge => 'Affondo Obliquo';

  @override
  String get ex_lunge_twist_forward => 'Affondo Rotazione Avanti';

  @override
  String get ex_lunge_twist_backward => 'Affondo Rotazione Indietro';

  @override
  String get ex_chest_stretch_lunge => 'Stretch Petto Affondo';

  @override
  String get ex_glute_max_frog_lift => 'Sollevamento Gluteo Rana';

  @override
  String get ex_prone_leg_raise => 'Sollevamento Gamba Prono';

  @override
  String get ex_glute_max_df_knee_flex_lift => 'Gluteo Lift (DF/Flex)';

  @override
  String get ex_glute_max_df_knee_ext_lift => 'Gluteo Lift (DF/Ext)';

  @override
  String get ex_glute_max_pf_knee_flex_lift => 'Gluteo Lift (PF/Flex)';

  @override
  String get ex_glute_max_pf_knee_ext_lift => 'Gluteo Lift (PF/Ext)';

  @override
  String get ex_glute_max_stand_lift => 'Gluteo Lift In Piedi';

  @override
  String get ex_quad_forward => 'Quadrupedia Avanti';

  @override
  String get ex_quad_backward => 'Quadrupedia Indietro';

  @override
  String get ex_scap_mo_quad_backward => 'Mobilità Scapola Indietro';

  @override
  String get ex_quadruped_chin => 'Mento Quadrupedia';

  @override
  String get ex_quadruped_head_rot => 'Rotazione Testa Quadrupedia';

  @override
  String get ex_lat_stretch_quad => 'Stretch Dorsale (4 Zampe)';

  @override
  String get ex_rhomboid_stretch_quad => 'Stretch Romboide (4 Zampe)';

  @override
  String get ex_cervical_retraction => 'Retrazione Cervicale';

  @override
  String get ex_supine_chin => 'Mento Supino';

  @override
  String get ex_chin_tuck_seated => 'Mento Seduto';

  @override
  String get ex_chin_side_lying => 'Mento Di Lato';

  @override
  String get ex_chin_tuck_plank => 'Mento Plank';

  @override
  String get ex_supine_chin_elev => 'Elevazione Mento Supino';

  @override
  String get ex_supine_head_elev_chin => 'Sollevamento Testa Mento';

  @override
  String get ex_deadbug_core => 'Deadbug Focus Core';

  @override
  String get ex_ball_deadbug => 'Deadbug Palla';

  @override
  String get ex_deadbug => 'Deadbug';

  @override
  String get ex_bicycle_crunch => 'Bicycle Crunch';

  @override
  String get ex_adductor_frog_stretch => 'Stretch Rana';

  @override
  String get ex_adductor_backward_stretch => 'Stretch Adduttore Indietro';

  @override
  String get ex_hip_adductor_side_plank_1 => 'Plank Laterale Adduttore 1';

  @override
  String get ex_hip_adductor_side_plank_2 => 'Plank Laterale Adduttore 2';

  @override
  String get ex_hip_adductor_side_leg_raise => 'Sollevamento Gamba Adduttore';

  @override
  String get ex_foam_hip_adduct_frog => 'Adduttore Rana Rullo';

  @override
  String get ex_hip_flexor_stretch => 'Stretch Flessore Anca';

  @override
  String get ex_foam_hip_flex_stretch => 'Stretch Anca Rullo';

  @override
  String get ex_foam_hip_rf_stretch => 'Stretch Quadricipite Rullo';

  @override
  String get ex_chest_stretch_arm_lunge => 'Stretch Petto Braccio Affondo';

  @override
  String get ex_piriformis_stretch => 'Stretch Piriforme';

  @override
  String get ex_foam_hip_relax => 'Relax Anca Rullo';

  @override
  String get ex_hamstring_stretch_figure4 => 'Stretch Ischio Figura 4';

  @override
  String get ex_hamstring_stretch_towel => 'Stretch Ischio Asciugamano';

  @override
  String get ex_tfl_stretch => 'Stretch TFL';

  @override
  String get ex_tfl_roll_release => 'Massaggio TFL';

  @override
  String get ex_calf_stretch_towel => 'Stretch Polpaccio Asciugamano';

  @override
  String get ex_calf_stretch_stairs => 'Stretch Polpaccio Scale';

  @override
  String get ex_towel_knee_ext_hold => 'Ext Ginocchio Asciugamano';

  @override
  String get ex_foam_knee_ext_hold => 'Ext Ginocchio Rullo';

  @override
  String get ex_sit_knee_up_down => 'Ginocchio Su Giù Seduto';

  @override
  String get ex_sit_knee_ext => 'Ext Ginocchio Seduto';

  @override
  String get ex_sit_knee_ext_band => 'Ext Ginocchio Seduto (Elastico)';

  @override
  String get ex_side_leg_raise => 'Sollevamento Gamba Laterale';

  @override
  String get ex_gmed_knee_ext_leg_up => 'Gamba Tesa Su';

  @override
  String get ex_gmed_band_ext_leg_up => 'Gamba Tesa Su (Elastico)';

  @override
  String get ex_gmed_band_stand => 'Medio Gluteo In Piedi (Elastico)';

  @override
  String get ex_rotator_ext_rot => 'Cuffia Rotatori Ext';

  @override
  String get ex_rotator_int_rot => 'Cuffia Rotatori Int';

  @override
  String get ex_rotator_90abd_ext_rot => 'Cuffia Rotatori 90 Ext';

  @override
  String get ex_rotator_90abd_int_rot => 'Cuffia Rotatori 90 Int';

  @override
  String get ex_rotator_serratus_infra => 'Cuffia Serratus/Infra';

  @override
  String get ex_scap_stabil_90t => 'Stabil Scapola 90T';

  @override
  String get ex_scap_stabil_90w => 'Stabil Scapola 90W';

  @override
  String get ex_scap_stabil_ut_inhibit => 'Stabil Scapola Relax';

  @override
  String get ex_scap_stabil_ut_active => 'Stabil Scapola Attiva';

  @override
  String get ex_scap_retraction => 'Retrazione Scapolare';

  @override
  String get ex_serratus_push_plus_elbow => 'Push Plus Gomiti';

  @override
  String get ex_serratus_push_plus => 'Push Plus';

  @override
  String get ex_serratus_supine_push_plus_band => 'Push Plus Supino (Elastico)';

  @override
  String get ex_serratus_supine_push_plus => 'Push Plus Supino';

  @override
  String get ex_serratus_stand_push_plus_band =>
      'Push Plus In Piedi (Elastico)';

  @override
  String get ex_prone_ii => 'Prono II';

  @override
  String get ex_prone_t => 'Prono T';

  @override
  String get ex_prone_w => 'Prono W';

  @override
  String get ex_prone_y => 'Prono Y';

  @override
  String get ex_shoulder_mo_flex => 'Mobilità Spalla Flex';

  @override
  String get ex_shoulder_mo_abd => 'Mobilità Spalla Abd';

  @override
  String get ex_shoulder_mo_ir => 'Mobilità Spalla Rot Int';

  @override
  String get ex_shoulder_mo_ext => 'Mobilità Spalla Ext';

  @override
  String get ex_walking_in_place => 'Marcia sul Posto';

  @override
  String get ex_jump_in_place => 'Salto sul Posto';

  @override
  String get ex_jump_front_arm => 'Salto Braccia Avanti';

  @override
  String get ex_slow_burpee => 'Burpee Lento';

  @override
  String get ex_fly_jack => 'Fly Jack';

  @override
  String get ex_mountain_climber => 'Mountain Climber';

  @override
  String get ex_high_knee_jack => 'Ginocchia Alte Jack';

  @override
  String get ex_fast_feet => 'Piedi Veloci';

  @override
  String get ex_jumping_jack => 'Jumping Jack';

  @override
  String get ex_plank_leg_lift => 'Plank Gamba Su';

  @override
  String get ex_plank_full => 'Plank Completo';

  @override
  String get ex_lunge_jack => 'Affondo Saltato';

  @override
  String get ex_skater_hops => 'Salto Pattinatore';

  @override
  String get ex_trunk_kick => 'Calcio Alto';

  @override
  String get ex_stance_jack => 'Stance Jack';

  @override
  String get ex_torso_twist => 'Torsione Busto';

  @override
  String get ex_torso_stretch => 'Stretch Busto';

  @override
  String get ex_hip_stretch => 'Stretch Anca';

  @override
  String get ex_hamstring_stretch => 'Stretch Ischio';

  @override
  String get ex_neck_stretch => 'Stretch Collo';

  @override
  String get ex_golf_lunge_trunk_rot => 'Golf Affondo Rot Busto';

  @override
  String get ex_golf_band_trunk_rot => 'Golf Elastico Rot Busto';

  @override
  String get ex_golf_holding_band_trunk_rot => 'Golf Presa Rot Busto';

  @override
  String get ex_golf_swing => 'Golf Swing';

  @override
  String get ex_golf_fwd_move_trunk_rot => 'Golf Mov Avanti Rot';

  @override
  String get ex_golf_fwd_move_swing => 'Golf Mov Avanti Swing';

  @override
  String get ex_golf_side_move_trunk_rot => 'Golf Mov Laterale Rot';

  @override
  String get ex_golf_static_trunk_rot => 'Golf Rot Busto Statica';

  @override
  String get ex_golf_trunk_rot_stabil => 'Golf Stabil Rot Busto';

  @override
  String get ex_golf_trunk_stabil => 'Golf Stabil Busto';

  @override
  String get ex_golf_foam_trunk_rot => 'Golf Rot Busto Rullo';

  @override
  String get ex_supine_head_rot => 'Rotazione Testa Supino';

  @override
  String get ex_supine_ele_chin_rot => 'Rot Mento Sollevato Supino';

  @override
  String get ex_vmo_strengthen => 'Rinforzo Vasto Mediale';

  @override
  String get ex_ankle_mobility_seated_dorsi_band =>
      'Dorsiflessione Seduto (Elastico)';

  @override
  String get ex_foam_hip_circle => 'Cerchio Anca (Rullo)';

  @override
  String get ex_foam_hip_one_circle => 'Cerchio 1 Gamba (Rullo)';

  @override
  String get ex_heel_goblet_squat => 'Squat Talloni Alzati';

  @override
  String get ex_calf_stretch_band_pull => 'Stretch Polpaccio (Elastico)';

  @override
  String get ex_band_foot_rock_paper_scissors_alt =>
      'Morra Cinese Piede Alt (Elastico)';

  @override
  String get ex_hamstring_stand_knee_flex =>
      'Ischio In Piedi Ginocchio Piegato';

  @override
  String get ex_hamstring_prone_knee_flex => 'Ischio Prono Ginocchio Piegato';

  @override
  String get ex_rest_cardio_running => 'Riposo Cardio (Corsa)';

  @override
  String get ex_jump_soft_landing => 'Salto Atterraggio Morbido';

  @override
  String get ex_ces => 'Esercizi Consigliati Collo Piatto';

  @override
  String get ex_cfs => 'Esercizi Consigliati Testa in Avanti';

  @override
  String get ex_tes => 'Esercizi Consigliati Dorso Piatto';

  @override
  String get ex_tfs => 'Esercizi Consigliati Dorso Curvo';

  @override
  String get ex_les => 'Esercizi Consigliati Schiena Inarcata';

  @override
  String get ex_lfs => 'Esercizi Consigliati Schiena Piatta (Lomb)';

  @override
  String get ex_pat => 'Esercizi Bacino Avanti';

  @override
  String get ex_ppt => 'Esercizi Bacino Indietro';

  @override
  String get ex_hadds => 'Esercizi Adduzione Anca';

  @override
  String get ex_habds => 'Esercizi Abduzione Anca';

  @override
  String get ex_kval => 'Esercizi Ginocchia a X';

  @override
  String get ex_kvar => 'Esercizi Gambe a O';

  @override
  String get ex_ps => 'Esercizi Piede Piatto';

  @override
  String get ex_ss => 'Esercizi Piede Cavo';

  @override
  String get dateLabel => 'Data';

  @override
  String get value => 'Valore';

  @override
  String get diagnosisName => 'Nome Analisi';

  @override
  String get pdfGenerating => 'Generazione Rapporto PDF...';

  @override
  String get viewCustomExercise => 'Vedi Esercizi Consigliati';

  @override
  String get m_biceps_femoris_short => 'Bicipite femorale (capo breve)';

  @override
  String get m_tfl => 'TFL (Tensore fascia lata)';

  @override
  String get m_lat_gastrocnemius => 'Gastrocnemio laterale';

  @override
  String get m_soleus => 'Soleo';

  @override
  String get m_gluteus_med_max => 'Medio/Grande Gluteo';

  @override
  String get m_medial_hamstring => 'Ischio-crurali mediali';

  @override
  String get m_gracilis => 'Gracile';

  @override
  String get m_sartorius => 'Sartorio';

  @override
  String get m_popliteus => 'Popliteo';

  @override
  String get m_biceps_femoris => 'Bicipite femorale';

  @override
  String get m_peroneal => 'Peronieri';

  @override
  String get m_gluteus_medius => 'Medio Gluteo';

  @override
  String get m_tibialis_ant_post => 'Tibiale anteriore/posteriore';

  @override
  String get m_adductor => 'Adduttori';

  @override
  String get m_vastus_lateralis => 'Vasto laterale';

  @override
  String get m_gluteus_maximus => 'Grande Gluteo';

  @override
  String get m_vmo => 'VMO (Vasto mediale obliquo)';

  @override
  String get m_gluteus_minimus => 'Piccolo Gluteo';

  @override
  String get m_piriformis => 'Piriforme';

  @override
  String get m_rectus_abdominis => 'Retto addominale';

  @override
  String get m_ext_oblique => 'Obliquo esterno';

  @override
  String get m_hip_flexor => 'Flessori anca';

  @override
  String get m_gastrocnemius => 'Gastrocnemio';

  @override
  String get m_core_stabilizers => 'Stabilizzatori profondi';

  @override
  String get m_erector_spinae => 'Erettori spinali';

  @override
  String get m_hamstrings => 'Ischio-crurali';

  @override
  String get m_latissimus_dorsi => 'Gran dorsale';

  @override
  String get m_teres_major => 'Grande rotondo';

  @override
  String get m_pectoralis => 'Pettorali';

  @override
  String get m_mid_low_trapezius => 'Trapezio Medio/Inferiore';

  @override
  String get m_rhomboids => 'Romboidi';

  @override
  String get m_rotator_cuff => 'Cuffia dei rotatori';

  @override
  String get m_ant_tibialis => 'Tibiale anteriore';

  @override
  String get ex_golf_xfactor => 'Esercizio Fattore X';

  @override
  String get ex_golf_thoracic => 'Mobilità Toracica (Rotazione)';

  @override
  String get ex_golf_pelvic => 'Esercizio Rotazione Bacino';

  @override
  String get ex_golf_sway => 'Correzione Spostamento/Scivolamento';

  @override
  String get ex_golf_spine => 'Mantenimento Angolo Colonna';

  @override
  String get ex_golf_head => 'Stabilizzazione Testa/Collo';

  @override
  String get ex_golf_lower => 'Stabilizzazione Bassa';

  @override
  String get golfExcellentSwing => 'Swing Eccellente!';

  @override
  String get golfPhaseFollowThroughShort => 'Follow\nThrough';

  @override
  String get golfPhaseTakeawayShort => 'Take\nAway';

  @override
  String get golfPhaseBackswingShort => 'Back\nSwing';

  @override
  String get golfPhaseDownswingShort => 'Down\nSwing';

  @override
  String get premiumRequired => 'Premium Richiesto';

  @override
  String get premiumContentDesc =>
      'Abbonamento richiesto per usare questa funzione.';

  @override
  String get subscribeNow => 'Abbonati per sbloccare tutto';

  @override
  String get restorePurchase => 'Ripristina acquisto';

  @override
  String get subscriptionActive => 'Sei un utente Premium.';

  @override
  String get lockedFeature => 'Bloccato';

  @override
  String get diyExerciseCreationTitle => 'Crea Esercizio Fai-da-Te';

  @override
  String get exerciseTitleLabel => 'Titolo Esercizio';

  @override
  String get exerciseTitleHint => 'Inserisci titolo';

  @override
  String get exerciseDescriptionLabel => 'Descrizione (Guida Vocale)';

  @override
  String get exerciseDescriptionHint =>
      'Testo letto durante l\'esercizio.\nEs: Tieni la schiena dritta e scendi lentamente.';

  @override
  String get editExerciseTitle => 'Modifica Esercizio';

  @override
  String get youtubeLinkLabel => 'Link YouTube (Opzionale)';

  @override
  String get loadButton => 'Carica';

  @override
  String get sttUnavailable => 'Riconoscimento vocale non disponibile.';

  @override
  String get sttPermissionError => 'Errore permesso vocale.';

  @override
  String get voiceInputTooltip => 'Input Vocale';

  @override
  String get invalidYoutubeUrl => 'Link YouTube non valido.';

  @override
  String get diyInputError =>
      'Per favore inserisci un titolo e seleziona un video.';

  @override
  String get diyDefaultDescription => 'Descrizione personalizzata';

  @override
  String get selectVideoPrompt => 'Tocca lo schermo per selezionare un video';

  @override
  String get checkResult => 'Vedi Risultato';

  @override
  String get retake => 'Riprova';

  @override
  String get photocomplete => 'Fatto';

  @override
  String get levelAligned => 'Livello Allineato';

  @override
  String get levelNotAligned => 'Livello Non Allineato';

  @override
  String get heightLabel => 'Altezza';

  @override
  String get editLandmarks => 'Modifica Punti';

  @override
  String get landmarkEditInstructions =>
      'Trascina Punto/Testo per regolare.\nUsa D-Pad per muovere/zoom.';

  @override
  String get selectAnalysisMode => 'Modalità Analisi';

  @override
  String get analysisModeDesc => 'Scegli tra Correzione o Analisi Rapida.';

  @override
  String get quickAnalysis => 'Analisi Rapida';

  @override
  String get redDotCorrection => 'Correzione Punti Rossi';

  @override
  String get noPoseDetected => 'Nessuna posa rilevata.';

  @override
  String get videoCameraAnalysisError => 'Errore analisi video';

  @override
  String get filterEye => 'Occhio';

  @override
  String get filterNose => 'Naso';

  @override
  String get filterMouth => 'Bocca';

  @override
  String get filterEar => 'Orecchio';

  @override
  String get filterFinger => 'Dita';

  @override
  String get filterUpperBody => 'Parte Alta';

  @override
  String get filterLowerBody => 'Parte Bassa';

  @override
  String get filterLeft => 'Sinistra';

  @override
  String get filterRight => 'Destra';

  @override
  String get asymmetry => 'Asimmetria';

  @override
  String get isHigher => 'è più alto';

  @override
  String get savedToGallery => 'Salvato nella galleria';

  @override
  String get descMildCFS =>
      'La testa è leggermente in avanti, iniziando a sforzare il collo. Buone abitudini e stretching sono necessari.';

  @override
  String get mild => 'Lieve';

  @override
  String get levelNotAlignedGallerySkip =>
      'L\'immagine non è stata salvata perché non era a livello.';

  @override
  String get psisDescription => 'SIPS (Spina Iliaca Postero-Superiore)';

  @override
  String get asisDescription => 'SIAS (Spina Iliaca Antero-Superiore)';

  @override
  String get addPelvisPoint => 'Aggiungi Punto Bacino';

  @override
  String touchLocationMessage(Object point) {
    return 'Tocca la posizione di $point.';
  }

  @override
  String pointSetMessage(Object point) {
    return '$point impostato.';
  }

  @override
  String touchScreenMessage(Object point) {
    return 'Tocca la posizione $point sullo schermo.';
  }

  @override
  String get officialYoutube => 'YouTube Ufficiale HPE';

  @override
  String get privacyPolicy => 'Informativa Privacy';

  @override
  String get termsConditions => 'Termini e Condizioni';

  @override
  String get instructionPrecaution7 =>
      '7. Attenzione: NON premere ritaglia durante la regolazione dei punti. Le posizioni potrebbero cambiare.';

  @override
  String get actionConfirmStart => 'Conferma e Avvia';

  @override
  String get actionDoNotShowAgain => 'Non mostrare più';

  @override
  String get postureTypeTitle => 'Tipo di Postura Corporea (Laterale)';

  @override
  String get typeSwayBack => 'Postura Sway-Back (Schiena Indietro)';

  @override
  String get typeFlatBack => 'Postura Dorso Piatto';

  @override
  String get typeKyphosisLordosis => 'Postura Dorso Curvo-Inarcato';

  @override
  String get typeMilitary => 'Postura Militare';

  @override
  String get typeNormal => 'Allineamento Laterale Normale';

  @override
  String get descSwayBack =>
      'Il bacino è spostato in avanti, con lombari piatte e parte alta della schiena curva.';

  @override
  String get descFlatBack =>
      'Perdita della curva lombare naturale (bassa schiena piatta). Assorbimento urti ridotto.';

  @override
  String get descKyphosisLordosis =>
      'Curve esagerate sia in alto (Dorso curvo) che in basso (Schiena inarcata).';

  @override
  String get descMilitary =>
      'Torace sollevato e schiena molto inarcata. Alta tensione muscolare.';

  @override
  String get upperBack => 'Parte alta schiena';

  @override
  String get waist => 'Vita';

  @override
  String get analysisStandards => 'Standard di Analisi';

  @override
  String get staticAnalysis => 'Postura Statica';

  @override
  String get squatAnalysis => 'Overhead Squat';

  @override
  String get specialAnalysis => 'Analisi Speciale';

  @override
  String get standardItem => 'Voce';

  @override
  String get standardCriteria => 'Criteri';

  @override
  String get standardCondition => 'Condizione/Risultato';

  @override
  String get swayRatio => 'Rapporto Oscillazione';

  @override
  String get newVersionAvailable => 'Nuova versione disponibile';

  @override
  String get updateRequiredMessage =>
      'Per garantire un servizio migliore,\nper favore aggiorna all\'ultima versione.';

  @override
  String get goToStore => 'Vai al Google Play Store';

  @override
  String get tkaNormalTitle => 'Dorso Curvo (Toracico)';

  @override
  String get llaNormalTitle => 'Schiena Inarcata (Lombare)';

  @override
  String get ptaNormalTitle => 'Inclinazione Bacino';

  @override
  String get kneeAlignmentTitle => 'Allineamento Ginocchia';

  @override
  String get ohsaHipFlexionDepth => 'Profondità Squat';

  @override
  String get ohsaDepthInsufficient => 'Profondità Insufficiente';

  @override
  String get ohsaDorsiflexionLeft => 'Dorsiflessione Caviglia Sx';

  @override
  String get ohsaDorsiflexionRight => 'Dorsiflessione Caviglia Dx';

  @override
  String get ohsaDorsiflexionNormal => 'Oltre 15°';

  @override
  String get ohsaMobilityLacking => 'Mobilità Limitata';

  @override
  String get ohsaKneeAlignmentLeft => 'Allineamento Ginocchio Sx (fronte)';

  @override
  String get ohsaKneeAlignmentRight => 'Allineamento Ginocchio Dx (fronte)';

  @override
  String get ohsaTorsoTibiaDiff => 'Diff Parallela Torso-Tibia';

  @override
  String get ohsaTorsoExcessiveLean => 'Inclinazione Eccessiva in Avanti';

  @override
  String get ohsaWeightShift => 'Spostamento Peso Asimmetrico';

  @override
  String get ohsaWeightShiftLeft => 'Spostamento a Sinistra';

  @override
  String get ohsaWeightShiftRight => 'Spostamento a Destra';

  @override
  String get ohsaShoulderFlexion => 'Angolo di Flessione Spalla';

  @override
  String get ohsaArmsFallForward => 'Braccia Cadono in Avanti';

  @override
  String get under10Degrees => 'Sotto 5°';

  @override
  String get ohsaDetailedMetrics => 'Metriche Dettagliate (OHSA)';

  @override
  String get statusNotMeasurable => 'N/A';

  @override
  String get desktopServerConnected => 'Server connesso';

  @override
  String get desktopServerDisconnected => 'Server non connesso';

  @override
  String get desktopServerOn => 'Server acceso';

  @override
  String get desktopServerOff => 'Server spento';

  @override
  String get desktopServerGuide =>
      'Eseguire: cd server && uvicorn main:app --host 127.0.0.1 --port 8001';

  @override
  String get desktopLoadFileHint =>
      'Fare clic sul pulsante nel pannello destro per caricare un file';

  @override
  String get desktopAnalyzing => 'Analisi in corso...';

  @override
  String get desktopAngleMeasurements => 'Misurazioni angolari';

  @override
  String get desktopViewType => 'Tipo di vista';

  @override
  String get desktopFront => 'Frontale';

  @override
  String get desktopAngle => 'Angolo';

  @override
  String get desktopValue => 'Valore';

  @override
  String get desktopHowToUse => 'Come usare';

  @override
  String get desktopHowToUseStep1 =>
      '1. Selezionare un file immagine (pannello destro)';

  @override
  String get desktopHowToUseStep2 =>
      '2. Fare clic su \'Avvia analisi\' per rilevare la posa';

  @override
  String get desktopHowToUseStep3 =>
      '3. Trascinare i punti di riferimento per correggere le posizioni';

  @override
  String get desktopHowToUseStep4 =>
      '4. Gli angoli vengono ricalcolati in tempo reale';

  @override
  String get ok => 'OK';

  @override
  String get keyframeGenerationFailed => 'Keyframe Generation Warning';

  @override
  String get keyframeGenerationFailedMessage =>
      'Some keyframe images could not be generated properly.';

  @override
  String get licenseLoginButton => 'Accedi';

  @override
  String get licenseSignupButton => 'Registrati';

  @override
  String get licenseName => 'Nome';

  @override
  String get licenseEmail => 'Email';

  @override
  String get licensePassword => 'Password';

  @override
  String get licenseConfirmPassword => 'Conferma password';

  @override
  String get licenseNameRequired => 'Inserisci il tuo nome.';

  @override
  String get licenseEmailRequired => 'Inserisci la tua email.';

  @override
  String get licenseEmailInvalid => 'Inserisci un\'email valida.';

  @override
  String get licensePasswordRequired => 'Inserisci la tua password.';

  @override
  String get licensePasswordTooShort =>
      'La password deve avere almeno 6 caratteri.';

  @override
  String get licensePasswordMismatch => 'Le password non corrispondono.';

  @override
  String get licenseNoAccount => 'Non hai un account?';

  @override
  String get licenseHasAccount => 'Hai già un account?';

  @override
  String get licenseForgotPassword => 'Password dimenticata?';

  @override
  String get licenseResetDescription =>
      'Inserisci la tua email e ti invieremo un link per reimpostare la password.';

  @override
  String get licenseResetButton => 'Invia link';

  @override
  String get licenseResetSent => 'Email di reimpostazione password inviata.';

  @override
  String get licenseInvalidCredentials => 'Email o password non corretti.';

  @override
  String get licenseEmailExists => 'Questa email è già registrata.';

  @override
  String get licenseNetworkError => 'Controlla la tua connessione di rete.';

  @override
  String get licenseAccountDisabled =>
      'Account disabilitato. Contatta il supporto.';

  @override
  String get licenseServerError => 'Errore del server. Riprova più tardi.';

  @override
  String get licenseUnknownError => 'Si è verificato un errore sconosciuto.';

  @override
  String get licenseTrialActive => 'Prova gratuita';

  @override
  String get licenseActive => 'Licenza attiva';

  @override
  String get licenseDaysLeft => ' giorni rimanenti';

  @override
  String get licensePlan => 'Piano';

  @override
  String get licenseManage => 'Gestisci abbonamento';

  @override
  String get licenseLogout => 'Esci';

  @override
  String get licenseLogoutConfirm =>
      'Vuoi uscire? Dovrai accedere di nuovo per utilizzare l\'app.';
}
