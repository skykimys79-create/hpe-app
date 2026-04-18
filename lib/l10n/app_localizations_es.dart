// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'HPE';

  @override
  String get language => 'Idioma';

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
  String get spanish => 'Español';

  @override
  String get headNeck => 'Cabeza y Cuello';

  @override
  String get pelvisLeg => 'Pelvis y Piernas';

  @override
  String get scoliosis => 'Simetría de la Columna';

  @override
  String get movement => 'Movimiento';

  @override
  String get advice => 'Consejos';

  @override
  String get webTitle => 'Análisis Corporal y de Postura con IA';

  @override
  String get webSubtitle =>
      'Analiza la cabeza adelantada, la simetría de la columna y los patrones de marcha con precisión usando ML Kit y obtén recomendaciones de ejercicios personalizadas.';

  @override
  String get downloadOnAndroid => 'Consíguelo en Google Play';

  @override
  String get downloadOnIOS => 'Descárgalo en el App Store';

  @override
  String get featureGait => 'Análisis de la Marcha';

  @override
  String get featureGolf => 'Análisis de Swing de Golf';

  @override
  String get footerCopyright =>
      '© 2025 AxisCompany. Todos los derechos reservados.';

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
  String get unknown => 'Desconocido';

  @override
  String errorUnsupportedAnalysisType(String type) {
    return 'No se puede abrir la pantalla de resultados para el tipo \'$type\'.';
  }

  @override
  String get saveToDevice => 'Guardar en Dispositivo';

  @override
  String pdfSaved(String path) {
    return 'PDF Guardado:\n$path';
  }

  @override
  String pdfSaveFailed(String error) {
    return 'Fallo al Guardar PDF: $error';
  }

  @override
  String get labelName => 'Nombre';

  @override
  String get labelGender => 'Género';

  @override
  String get labelAnalysisType => 'Análisis';

  @override
  String get labelDate => 'Fecha';

  @override
  String get golfAnalysisTitle => 'Análisis de Golf';

  @override
  String get postureAnalysisTitle => 'Análisis de Postura';

  @override
  String get genderMale => 'Hombre';

  @override
  String get genderFemale => 'Mujer';

  @override
  String get postureAnalysis => 'Análisis de Postura';

  @override
  String get headAndNeck => 'Cabeza y Cuello';

  @override
  String get pelvisAndLegs => 'Análisis de Pelvis y Piernas';

  @override
  String get scoliosisAnalysis => 'Análisis de Simetría de Columna';

  @override
  String get overheadSquat => 'Sentadilla sobre la Cabeza';

  @override
  String get slrTest => 'Test de Flexibilidad (Pierna Recta)';

  @override
  String get slsAnalysis => 'Análisis de apoyo unipodal (SLS)';

  @override
  String get movementAnalysis => 'Análisis de Movimiento';

  @override
  String get gaitAnalysis => 'Análisis de la Marcha';

  @override
  String get analysisHipleg => 'Análisis de Cadera y Pierna';

  @override
  String get analysisPosture => 'Análisis de Postura';

  @override
  String get analysisHeadNeck => 'Análisis de Cabeza y Cuello';

  @override
  String get analysisSpine => 'Análisis de Columna y Pelvis';

  @override
  String get analysisScoliosis => 'Análisis de Simetría de Columna';

  @override
  String get analysisOverheadSquat => 'Análisis de Sentadilla sobre la Cabeza';

  @override
  String get analysisMovement => 'Análisis de Movimiento';

  @override
  String get analysisGait => 'Análisis de la Marcha';

  @override
  String get analysisGolf => 'Análisis de Golf';

  @override
  String get exercise => 'Ejercicio';

  @override
  String get exerciseAdvice => 'Rutina Personalizada';

  @override
  String get home => 'Inicio';

  @override
  String get restcount => 'Contador de Descanso';

  @override
  String get exercisecount => 'Contador de Ejercicio';

  @override
  String get title => 'Título';

  @override
  String get report => 'Informe de Resultados';

  @override
  String get counseling => 'Consulta';

  @override
  String get settings => 'Ajustes';

  @override
  String get update => 'Actualizar';

  @override
  String get reportScreenTitle => 'Informe de Resultados';

  @override
  String get counselingScreenTitle => 'Enviar Consulta';

  @override
  String get settingsScreenTitle => 'Ajustes';

  @override
  String get updateScreenTitle => 'Actualización';

  @override
  String get deviceSettings => 'Ajustes del Dispositivo';

  @override
  String get measurementManual => 'Manual de Medición';

  @override
  String get appInformation => 'Precauciones e Info de la App';

  @override
  String get deleteReport => 'Eliminar Informe';

  @override
  String get cancel => 'Cancelar';

  @override
  String get deleteSelectedItems => 'Eliminar Seleccionados';

  @override
  String get deleteConfirmation => 'Confirmar Eliminación';

  @override
  String deleteConfirmationMessage(int count) {
    return '¿Estás seguro de que quieres eliminar $count informe(s)?';
  }

  @override
  String get delete => 'Eliminar';

  @override
  String reportsDeleted(int count) {
    return 'Se han eliminado $count informe(s).';
  }

  @override
  String get noSavedReports => 'No hay informes guardados.';

  @override
  String errorOccurred(String error) {
    return 'Ocurrió un error: $error';
  }

  @override
  String pdfOpenError(String message) {
    return 'No se pudo abrir el visor de resultados: $message';
  }

  @override
  String get pdfNotFoundError =>
      'Archivo de resultados no encontrado. Puede haber sido eliminado.';

  @override
  String get enterInquiryTitle => 'Introduce el título de tu consulta.';

  @override
  String get content => 'Contenido';

  @override
  String get enterInquiryContent => 'Introduce los detalles de tu consulta.';

  @override
  String get send => 'Enviar';

  @override
  String get fillAllFields =>
      'Por favor, rellena tanto el título como el contenido.';

  @override
  String get emailAppError =>
      'No se pudo abrir la app de correo. Por favor, verifica si tienes una app de correo instalada.';

  @override
  String get latestVersion => 'Estás en la última versión';

  @override
  String currentVersion(String version) {
    return 'Versión Actual: $version';
  }

  @override
  String get whatsNew => 'Novedades';

  @override
  String get releaseDate => 'v1.0.0 (23/01/2026)';

  @override
  String get releaseNotes =>
      '- Se ha lanzado el servicio oficial.\n- La próxima actualización añadirá ejercicios de corrección postural para codos, manos y pies.';

  @override
  String get selectVideo => 'Seleccionar Video';

  @override
  String get takeVideoWithCamera => 'Grabar video con cámara';

  @override
  String get selectVideoFromGallery => 'Seleccionar video de la galería';

  @override
  String get videoAnalysisFailed =>
      'No se pudo analizar la postura en el video.';

  @override
  String videoAnalysisError(String error) {
    return 'Error de análisis de video: $error';
  }

  @override
  String get pleaseAnalyzeAtLeastOneVideo =>
      'Por favor, analiza al menos un video.';

  @override
  String get reportInfoInputTitle => 'Información del Informe';

  @override
  String get nameLabel => 'Nombre';

  @override
  String get pleaseEnterName => 'Por favor, introduce un nombre.';

  @override
  String get sexLabel => 'Sexo';

  @override
  String get male => 'Hombre';

  @override
  String get female => 'Mujer';

  @override
  String get createPdf => 'Crear Resultado';

  @override
  String pdfCreationError(String error) {
    return 'Fallo al crear el resultado: $error';
  }

  @override
  String get touchToSelectVideo => 'Toca la pantalla para seleccionar un video';

  @override
  String get touchToSelectGaitVideo =>
      'Toca la pantalla para seleccionar un video de marcha';

  @override
  String get editAndAnalyzeImage => 'Editar y Analizar Imagen';

  @override
  String get complete => 'Completar';

  @override
  String get cropImage => 'Recortar Imagen';

  @override
  String get faceNotFound => 'No se pudo encontrar un rostro.';

  @override
  String get poseNotFound => 'No se pudo reconocer una postura.';

  @override
  String get analysisDiagnosisResult => 'Resultado del Análisis';

  @override
  String get allAnglesNormal =>
      'Todos los ángulos del cuerpo están dentro del rango normal.';

  @override
  String get confirm => 'Confirmar';

  @override
  String get crop => 'Recortar';

  @override
  String get removeBackground => 'Quitar Fondo';

  @override
  String get blurFace => 'Desenfocar Cara';

  @override
  String get startAnalysis => 'Analizar';

  @override
  String pdfViewerError(String message) {
    return 'No se pudo abrir el visor de resultados: $message';
  }

  @override
  String cameraErrorPhoto(String error) {
    return 'Fallo al capturar foto: $error';
  }

  @override
  String cameraErrorVideoStart(String error) {
    return 'Fallo al iniciar grabación de video: $error';
  }

  @override
  String cameraErrorVideoStop(String error) {
    return 'Fallo al guardar video: $error';
  }

  @override
  String get levelCorrect => 'El nivel es correcto';

  @override
  String get recording => 'GRABANDO';

  @override
  String get pleaseCompleteAllAnalyses =>
      'Por favor, completa todos los análisis posturales.';

  @override
  String get selectImage => 'Seleccionar Imagen';

  @override
  String get takePhotoWithCamera => 'Hacer una foto con la cámara';

  @override
  String get selectFromGallery => 'Seleccionar de la galería';

  @override
  String get touchToStart => 'Toca la pantalla';

  @override
  String get recommendedExercises => 'Ejercicios';

  @override
  String get completeAnalysisForRecommendations =>
      'Por favor, completa primero un análisis postural.\nSe recomendarán ejercicios personalizados basados en los resultados.';

  @override
  String get cfsLabel => 'Cabeza Adelantada';

  @override
  String get cesLabel => 'Cuello Plano';

  @override
  String get crsLabel => 'Rotación Cervical';

  @override
  String get tfsLabel => 'Espalda Redonda (Joroba)';

  @override
  String get tesLabel => 'Espalda Plana (Superior)';

  @override
  String get lfsLabel => 'Espalda Plana (Inferior)';

  @override
  String get lesLabel => 'Espalda Arqueada (Lumbar)';

  @override
  String get lumbarDisc => 'Sensibilidad Lumbar';

  @override
  String get patLabel => 'Pelvis hacia adelante';

  @override
  String get pptLabel => 'Pelvis hacia atrás';

  @override
  String get kvalLabel => 'Rodillas en X';

  @override
  String get kvarLabel => 'Piernas en O';

  @override
  String get kneepain => 'Dolor de Rodilla';

  @override
  String get psLabel => 'Pie Plano (Pronación)';

  @override
  String get ssLabel => 'Pie Cavo (Supinación)';

  @override
  String get idsLabel => 'Rigidez de Tobillo';

  @override
  String get habdsLabel => 'Abducción de Cadera';

  @override
  String get haddsLabel => 'Aducción de Cadera';

  @override
  String get sisLabel => 'Pinzamiento';

  @override
  String get mypage => 'Mi Página';

  @override
  String get mypageExerciseTitle => 'Mis Ejercicios';

  @override
  String get addExercisePrompt => 'Por favor, añade ejercicios.';

  @override
  String get searchExerciseHint => 'Buscar ejercicios...';

  @override
  String get exerciseAlreadyAdded => 'Ejercicio ya añadido.';

  @override
  String get appSettingsTitle => 'Ajustes de la App';

  @override
  String get autoNavigateSettingTitle =>
      'Pasar automáticamente al siguiente ejercicio al terminar';

  @override
  String get autoNavigateEnabledSubtitle =>
      'Pasa automáticamente al siguiente ejercicio al completarlo.';

  @override
  String get autoNavigateDisabledSubtitle =>
      'Pulsa el botón \"Siguiente Paso\" para avanzar manualmente.';

  @override
  String get nextStageButton => 'Siguiente Paso';

  @override
  String get allExercisesCompleted => '¡Ejercicios completados!';

  @override
  String get stopExercise => 'Parar';

  @override
  String get consultation => 'Consulta';

  @override
  String get analyzingMessage => 'Analizando... Esto puede tardar 1 minuto';

  @override
  String get instructionTitle => 'Guía de Usuario App HPE';

  @override
  String get instructionIntro =>
      'Gracias por usar la aplicación Human Position Evaluation.\n\nNuestra aplicación es una solución de análisis postural inteligente que utiliza la última tecnología de Inteligencia Artificial (IA) para analizar con precisión tu postura y ayudarte a recuperar un equilibrio corporal saludable. A través de un análisis simple comenzando con solo una foto de tu smartphone, comprende intuitivamente los desequilibrios de tu cuerpo y obtén consejos de ejercicios personalizados.';

  @override
  String get instructionFeaturesTitle =>
      'Introducción a las Funciones Principales';

  @override
  String get instructionFeaturesIntro =>
      'Nuestra app proporciona funciones de análisis detalladas adaptadas a las diversas necesidades de los usuarios.';

  @override
  String get instructionFeaturePosture =>
      '* Análisis de Postura: Analiza exhaustivamente el equilibrio de todo el cuerpo de la cabeza a los pies, incluyendo vistas frontal, lateral y trasera.';

  @override
  String get instructionFeatureHeadNeck =>
      '* Análisis de Cabeza y Cuello: Se enfoca en analizar problemas comunes de alineación cervical, como la cabeza adelantada y el cuello plano.';

  @override
  String get instructionFeaturePelvisLegs =>
      '* Análisis de Pelvis y Piernas: Analiza desequilibrios del tren inferior, incluyendo inclinación pélvica y alineación de piernas (piernas en O/X).';

  @override
  String get instructionFeatureScoliosis =>
      '* Análisis de Simetría de Columna: Proporciona una prueba de detección simple para verificar el equilibrio izquierda-derecha de la columna mediante movimientos simples.';

  @override
  String get instructionFeatureReport =>
      '* Informe de Resultados: Todos los resultados del análisis se proporcionan como archivos que contienen explicaciones detalladas y mediciones, permitiéndote revisar y rastrear cambios en cualquier momento.';

  @override
  String get instructionFeatureAdvice =>
      '* Consejos de Ejercicio: Recomienda guías de ejercicios personalizadas esenciales para el usuario basadas en los resultados del análisis.';

  @override
  String get instructionHowToUseTitle => 'Cómo usar la App (Guía Paso a Paso)';

  @override
  String get instructionStep1Title => '1. Seleccionar Menú de Análisis';

  @override
  String get instructionStep1Desc =>
      'Selecciona el área que deseas analizar (ej. \'Análisis de Postura\') desde la pantalla de inicio.';

  @override
  String get instructionStep2Title => '2. Preparar Toma y Seleccionar Foto';

  @override
  String get instructionStep2Desc =>
      'Toca el icono de la cámara en el centro de la pantalla y elige `Hacer una foto con la cámara` o `Seleccionar de la galería`. Para un análisis preciso, consulta la guía de toma en la página de \'Precauciones\' a continuación.';

  @override
  String get instructionStep3Title => '3. Editar Imagen (Opcional)';

  @override
  String get instructionStep3Desc =>
      'Una vez que aparezca la foto capturada, puedes usar la barra de herramientas a la derecha para editar la imagen. Usa la herramienta `Recortar` para asegurar que se incluya todo el cuerpo, y usa las funciones `Quitar Fondo`, `Desenfocar Cara` según sea necesario.';

  @override
  String get instructionStep4Title => '4. Ejecutar Análisis y Ver Resultados';

  @override
  String get instructionStep4Desc =>
      'Pulsa el botón `Analizar` (icono de varita mágica), y la IA analizará tu postura en breve. Una vez completado el análisis, los resultados del diagnóstico se mostrarán en una ventana emergente.';

  @override
  String get instructionStep5Title => '5. Generar Informe de Resultados';

  @override
  String get instructionStep5Desc =>
      'Después de completar todas las tomas para el menú de análisis (ej. frente, espalda, lado), el botón `Logo Resultado` en la parte inferior se habilitará. Pulsa el botón para ver y guardar un informe detallado con todas las mediciones y resultados del diagnóstico.';

  @override
  String get instructionPrecautionsTitle =>
      'Precauciones para un Análisis Preciso';

  @override
  String get instructionPrecautionsIntro =>
      'La precisión del análisis de IA se ve muy afectada por la calidad de la foto. Por favor, sigue la guía a continuación para obtener los mejores resultados.';

  @override
  String get instructionPrecautionsClothing =>
      '1. Ropa: Usa ropa ajustada que muestre claramente las líneas de tu cuerpo. La ropa holgada puede ocultar la posición de las articulaciones y reducir la precisión del análisis.';

  @override
  String get instructionPrecautionsBackground =>
      '2. Fondo: Es mejor tomar la foto contra una pared lisa y de color claro, sin objetos ni patrones.';

  @override
  String get instructionPrecautionsLighting =>
      '3. Iluminación: Toma la foto en un ambiente brillante y uniformemente iluminado para evitar sombras que cubran el cuerpo.';

  @override
  String get instructionPrecautionsPose =>
      '4. Postura: No intentes conscientemente mantener una postura \'correcta\'; párate en tu estado más cómodo y natural.';

  @override
  String get instructionPrecautionsAngle =>
      '5. Ángulo: Alinea la cámara con la altura central de tu cuerpo. Asegúrate de que tu cuerpo no esté girado para tomas frontales/traseras, y mantén un ángulo preciso de 90° para tomas laterales.';

  @override
  String get instructionPrecautionsFullBody =>
      '6. Toma de Cuerpo Entero: Todo tu cuerpo, desde la parte superior de la cabeza hasta los pies, debe estar incluido dentro del marco de la foto.';

  @override
  String get instructionDisclaimerTitle =>
      'Precauciones Importantes y Descargo de Responsabilidad';

  @override
  String get instructionDisclaimerMedicalTitle => '1. Limitaciones Médicas';

  @override
  String get instructionDisclaimerMedical1 =>
      '* Esta aplicación es una **herramienta auxiliar de bienestar** para la gestión de la salud y no es un dispositivo médico.';

  @override
  String get instructionDisclaimerMedical2 =>
      '* Los resultados del análisis y la información proporcionada por la app son solo de referencia y no pueden reemplazar un diagnóstico médico profesional.';

  @override
  String get instructionDisclaimerMedical3 =>
      '• Para una evaluación más detallada, te recomendamos consultar a un profesional.';

  @override
  String get instructionDisclaimerTechnicalTitle => '2. Limitaciones Técnicas';

  @override
  String get instructionDisclaimerTechnical1 =>
      '* Los resultados del análisis se basan en tecnología de estimación de pose por IA, y la precisión puede verse afectada por las condiciones de la toma (luz, fondo, ropa), ángulo de cámara, etc.';

  @override
  String get instructionDisclaimerTechnical2 =>
      '* Puede haber un ligero margen de error en los ángulos calculados.';

  @override
  String get instructionDisclaimerExerciseTitle =>
      '3. Precauciones Durante el Ejercicio';

  @override
  String get instructionDisclaimerExercise1 =>
      '* Los ejercicios recomendados son pautas generales y su efectividad puede variar dependiendo de las condiciones físicas individuales.';

  @override
  String get instructionDisclaimerExercise2 =>
      '* Si sientes dolor o molestias durante el ejercicio, detente inmediatamente y busca consejo profesional.';

  @override
  String get instructionDisclaimerSupportTitle => '4. Consultas y Soporte';

  @override
  String get instructionDisclaimerSupportDesc =>
      'Si tienes alguna pregunta mientras usas la app o necesitas consejo profesional, por favor usa la función **`Consulta`** en el menú inferior para enviar tu consulta.';

  @override
  String get instructionOutro =>
      'Esperamos que encuentres una postura saludable con la aplicación HPE.';

  @override
  String get measurementManualContent =>
      '## 1. Análisis de Postura Estática (Alineación Corporal)\n\n<Equilibrio Horizontal>\n- Equilibrio de Labios (NMA) : Verifica simetría e inclinación facial\n- Nivel de Ojos : Equilibrio horizontal entre ojos (Inclinación de cabeza)\n- Nivel de Orejas : Nivel entre orejas (Alineación de cuello)\n- Nivel de Hombros : Verifica alturas de hombros desiguales\n- Nivel de Cadera : Equilibrio pélvico (Diferencia longitud piernas)\n- Nivel de Rodilla : Alineación horizontal de centros de rodillas\n- Nivel de Tobillo : Alineación horizontal de tobillos\n\n<Alineación Vertical>\n- Ángulo del Talón (AHA) : Alineación vertical del talón (Pronación/Supinación)\n- Inclinación de Cabeza (HNA) : Alineación de cabeza relativa a línea central\n\n<Ángulos Articulares y Alineación>\n- Ángulo de Transporte (WESA) : Ángulo natural del brazo en el codo\n- Alineación Hombro-Cadera (ESHA) : Línea de postura del torso\n- Inclinación del Torso (SHKA) : Inclinación del cuerpo superior vista lateral\n- Alineación de Piernas (KVA) : Verificación alineación rodillas (Piernas en O/X)\n- Ángulo Q : Ángulo Pelvis-Rodilla-Espinilla (Estabilidad de rodilla)\n- Ángulo de Tobillo (KAFA) : Alineación del pie relativa a la rodilla\n\n<Perfil Lateral (Curvas de la Columna)>\n- Cabeza Adelantada (CVA) : Chequeo \'Cuello de Texto\' (Posición cabeza/hombros)\n- Curva del Cuello (Curva C) : Curva natural del cuello (Chequeo Cuello Plano)\n- Curva Espalda Alta (Torácica) : Redondeo espalda alta (Chequeo Joroba)\n- Curva Espalda Baja (Lumbar) : Curva espalda baja (Espalda Arqueada/Plana)\n- Inclinación Pélvica (PTA) : Inclinación Anterior (adelante) o Posterior (atrás)\n\n<Detección de Simetría de Columna>\n- Simetría Espinal : Estimada comparando ángulos corporales lado Izquierdo/Derecho\n\n---\n\n## 2. Análisis de Marcha (Patrón de Caminar)\n\n<Fases Clave>\n- Contacto del Talón : Cómo aterriza el talón (Absorción impacto)\n- Apoyo Medio : Estabilidad al balancearse en una pierna\n- Despegue : Uso de los dedos para impulsarse adelante\n- Balanceo : Movimiento de la pierna en el aire\n\n<Indicadores de Rendimiento>\n- Dirección del Pie (FPA) : Pie hacia adentro o hacia afuera\n- Longitud del Paso : Distancia de un solo paso\n- Longitud de Zancada : Distancia de un ciclo completo (Derecha + Izquierda)\n- Velocidad de Marcha : Ritmo de caminata (m/s)\n\n---\n\n## 3. Análisis de Swing de Golf\n\n<Fases del Swing>\n- Address : Postura de preparación\n- Top : Punto máximo del backswing\n- Impacto : Momento de golpear la bola\n- Finish : Terminación y equilibrio\n\n<Indicadores de Rendimiento>\n- Factor X : Separación entre hombros y caderas (Potencia)\n- Desplazamiento (Sway) : Movimiento lateral excesivo de cadera en backswing\n- Deslizamiento (Slide) : Deslizamiento lateral excesivo de cadera en downswing\n- Ángulo Inverso : Flexión trasera insegura de la columna en el top\n- Retención de Postura : Mantener el ángulo de la columna durante el swing\n\n---\n\n## 4. Test de Flexibilidad (Elevación Pierna Recta - SLR)\n\n<Resumen del Test>\n- Acostado boca arriba, levantar la pierna para evaluar flexibilidad de isquiotibiales y salud lumbar\n\n<Guía de Rango de Movimiento>\n- 0° ~ 30° : Movilidad limitada (Posible rigidez de cadera)\n- 30° ~ 70° : Tensión neural (Posible sensibilidad nerviosa)\n- 70°+ : Buena flexibilidad (Puede haber rigidez muscular normal)';

  @override
  String get autoStartExerciseTitle => 'Inicio Auto de Ejercicio';

  @override
  String get autoStartExerciseSubtitle =>
      'Descansa la duración fijada al iniciar y pasar al siguiente paso.';

  @override
  String get workoutTimeOptionsTitle => 'Opciones de Tiempo';

  @override
  String get workoutTimeOptionsSubtitle =>
      'Selecciona opciones de tiempo para mostrar.';

  @override
  String get workoutRepsOptionsTitle => 'Opciones Series/Reps';

  @override
  String get workoutRepsOptionsSubtitle =>
      'Selecciona opciones de series/reps para mostrar.';

  @override
  String get restDurationTitle => 'Duración Descanso (Max 20s)';

  @override
  String restDurationSubtitle(int duration) {
    return 'Descanso antes de inicio/siguiente: ${duration}s';
  }

  @override
  String get repIntervalTitle => 'Intervalo Repetición (1-3s)';

  @override
  String repIntervalSubtitle(int interval) {
    return 'Intervalo de voz: ${interval}s';
  }

  @override
  String get autoStartWorkoutTitle => 'Inicio Auto Rutina Básica';

  @override
  String get autoStartWorkoutHint => 'Selecciona una opción';

  @override
  String get appSettingsAutoFullScreenTitle =>
      'Pantalla Completa Auto al Iniciar';

  @override
  String get appSettingsAutoFullScreenSubtitle =>
      'Muestra el GIF en pantalla completa tras la señal \'Inicio Ejercicio\'.';

  @override
  String get golfAnalysisSettings => 'Ajustes Análisis Golf';

  @override
  String get proModeTitle => 'Aplicar Estándares Pro';

  @override
  String get proModeDesc =>
      'Análisis estricto basado en promedios del PGA Tour.';

  @override
  String get amateurModeDesc =>
      'Análisis realista adecuado para golfistas amateurs.';

  @override
  String get unitSets => 'Series';

  @override
  String get unitReps => 'Reps';

  @override
  String get unitSeconds => 'Seg';

  @override
  String get resumeExercise => 'Reanudar';

  @override
  String get quitExercise => 'Salir';

  @override
  String get exerciseStart => 'Inicio Ejercicio';

  @override
  String get rest => 'Descanso';

  @override
  String get restStart => 'Inicio Descanso';

  @override
  String get nextStage => 'Siguiente Ejercicio';

  @override
  String autoStartMessage(int duration) {
    return 'El ejercicio comienza en ${duration}s';
  }

  @override
  String get staticInspection => 'Inspección Estática';

  @override
  String get movementInspection => 'Inspección Movimiento';

  @override
  String get diseaseExercise => 'Rutina a Medida';

  @override
  String get sportsExercise => 'Ejercicio Deportivo';

  @override
  String get neck => 'Cuello';

  @override
  String get shoulder => 'Hombro';

  @override
  String get back => 'Espalda';

  @override
  String get lumbar => 'Lumbar';

  @override
  String get pelvis => 'Pelvis';

  @override
  String get knee => 'Rodilla';

  @override
  String get ankleFoot => 'Tobillo/Pie';

  @override
  String get elbow => 'Codo';

  @override
  String get wristHand => 'Muñeca/Mano';

  @override
  String get golfExercise => 'Ejercicio Golf';

  @override
  String get contentPreparing => 'Contenido en preparación.';

  @override
  String get antalgicGaitTitle => 'Marcha Antálgica (Cojera)';

  @override
  String antalgicGaitDesc(String normalSpeed) {
    return '• Velocidad reducida: Tendencia a caminar lento por dolor. (Normal aprox. $normalSpeed m/s)';
  }

  @override
  String get spasticGaitTitle => 'Marcha Rígida';

  @override
  String get spasticGaitDesc =>
      '• Tiempo de zancada alto y velocidad baja: Similar a arrastrar piernas o movimiento ineficiente.';

  @override
  String get ataxicGaitTitle => 'Marcha Inestable';

  @override
  String ataxicGaitDesc(String normalWidth) {
    return '• Paso ancho aumentado: Tendencia a abrir las piernas para equilibrio. (Normal aprox. $normalWidth cm)';
  }

  @override
  String get parkinsonianGaitTitle => 'Pasos Cortos y Rápidos';

  @override
  String get parkinsonianGaitDesc =>
      '• Paso corto y cadencia alta: Similar a arrastrar los pies con pasos cortos y rápidos.';

  @override
  String get steppageGaitTitle => 'Marcha de Estepaje (Paso Alto)';

  @override
  String get steppageGaitDesc =>
      '• Paso lento: Tendencia a levantar mucho la pierna por pie caído, velocidad reducida.';

  @override
  String get myopathicGaitTitle => 'Marcha de Pato (Balanceo)';

  @override
  String get myopathicGaitDesc =>
      '• Paso ancho y cadencia baja: Similar a caminar balanceándose para mantener estabilidad.';

  @override
  String get earLevel => 'Nivel Orejas';

  @override
  String get shoulderLevel => 'Nivel Hombros';

  @override
  String get hipLevel => 'Nivel Cadera';

  @override
  String get kneeLevel => 'Nivel Rodillas';

  @override
  String get ankleLevel => 'Nivel Tobillos';

  @override
  String get footLevel => 'Nivel Pies';

  @override
  String get elbowLevel => 'Nivel Codos';

  @override
  String get wristLevel => 'Nivel Muñecas';

  @override
  String get elbowAngle => 'Ángulo Codo';

  @override
  String get shoulderAngle => 'Ángulo Hombro';

  @override
  String get hipAngle => 'Ángulo Cadera';

  @override
  String get hipAddAbd => 'Add/Abd Cadera';

  @override
  String get kneeAngle => 'Ángulo Rodilla';

  @override
  String get ankleAngle => 'Ángulo Tobillo';

  @override
  String get headLevel => 'Nivel Cabeza';

  @override
  String get lumbarLordosis => 'Espalda Arqueada (Lumbar)';

  @override
  String get pelvicTilt => 'Inclinación Pélvica';

  @override
  String get spineForwardTilt => 'Inclinación Columna';

  @override
  String get kneeFlex => 'Flexión Rodilla';

  @override
  String get shoulderTurn => 'Giro Hombro';

  @override
  String get hipTurn => 'Giro Cadera';

  @override
  String get shoulderTilt => 'Inclinación Hombro';

  @override
  String get hipTilt => 'Inclinación Cadera';

  @override
  String get hipLateralShift => 'Desplazamiento Lateral Cadera';

  @override
  String get kneeAlignment => 'Alineación Rodilla';

  @override
  String get footProgression => 'Progresión del Pie';

  @override
  String get heelAlignment => 'Alineación Talón';

  @override
  String get eyeLevel => 'Nivel Ojos';

  @override
  String get mouthLevel => 'Nivel Boca';

  @override
  String get lumbarLevel => 'Nivel Lumbar';

  @override
  String get hipAdduction => 'Aducción/Abducción Cadera';

  @override
  String get kneeValgusAngle => 'Ángulo Rodillas en X';

  @override
  String get qAngle => 'Ángulo Q';

  @override
  String get ankleAngleAA => 'Ángulo Tobillo';

  @override
  String get ankleHeelAngle => 'Ángulo Tobillo-Talón';

  @override
  String get footDirection => 'Dirección del Pie';

  @override
  String get femurRotation => 'Rotación Fémur';

  @override
  String get kneePosition => 'Posición Rodilla';

  @override
  String get pelvicTiltPosterior => 'Inclinación Pélvica';

  @override
  String get heelRise => 'Elevación Talón';

  @override
  String get cvaName => 'Ángulo Vertical Cervical';

  @override
  String get cmaName => 'Ángulo Horizontal Craneal';

  @override
  String get claName => 'Ángulo Cervical';

  @override
  String get tkaName => 'Ángulo Torácico';

  @override
  String get llaName => 'Ángulo Lumbar';

  @override
  String get ptaName => 'Ángulo Inclinación Pélvica';

  @override
  String get nmaName => 'Ángulo Nariz-Boca';

  @override
  String get asaName => 'Ángulo Pendiente Acromion';

  @override
  String get hnaName => 'Ángulo Cabeza-Cuello';

  @override
  String get haaName => 'Ángulo Cabeza-Brazo';

  @override
  String get noseEarAngle => 'Ángulo Nariz-Oreja';

  @override
  String get normalState => 'Normal';

  @override
  String get abnormalState => 'Atención Necesaria';

  @override
  String get cautionState => 'Precaución';

  @override
  String get leftSide => 'Izq';

  @override
  String get rightSide => 'Der';

  @override
  String get outside => 'Exterior';

  @override
  String get inside => 'Interior';

  @override
  String get neutral => 'Neutro';

  @override
  String get inward => 'Hacia adentro';

  @override
  String get outward => 'Hacia afuera';

  @override
  String get pat => 'Hacia delante';

  @override
  String get ppt => 'Hacia atrás';

  @override
  String get diagnosisResult => 'Resultado';

  @override
  String get analyzedViews => 'Vistas Analizadas';

  @override
  String get measurementValue => 'Valor';

  @override
  String get overactiveMuscles => 'Músculos Hiperactivos';

  @override
  String get underactiveMuscles => 'Músculos Hipoactivos';

  @override
  String get gaitAnalysisReport => 'Informe Análisis Marcha';

  @override
  String get gaitSummaryTitle => 'Resumen Marcha';

  @override
  String get abnormalGaitDiagnosisTitle => 'Chequeo Patrón Marcha';

  @override
  String get normalGait => 'Marcha Normal';

  @override
  String get normalGaitMessage => 'Marcha Normal';

  @override
  String get keyFramesTitle => 'Fotogramas Clave';

  @override
  String get cycleGraphsTitle => 'Gráficos de Ciclo';

  @override
  String get hipAngleGraph => 'Ángulo Cadera';

  @override
  String get kneeAngleGraph => 'Ángulo Rodilla';

  @override
  String get ankleAngleGraph => 'Ángulo Tobillo';

  @override
  String get footAngleGraph => 'Ángulo Pie';

  @override
  String get shareResult => 'Compartir Resultado';

  @override
  String get pdfGeneratingMessage => 'Generando PDF...';

  @override
  String get analysisDate => 'Fecha Análisis';

  @override
  String get totalStrides => 'Zancadas Totales:';

  @override
  String get totalSteps => 'Pasos Totales:';

  @override
  String get avgStrideLength => 'Longitud Zancada Media:';

  @override
  String get avgStepLength => 'Longitud Paso Media:';

  @override
  String get avgStepWidth => 'Ancho Paso Medio:';

  @override
  String get avgCadence => 'Cadencia Media:';

  @override
  String get avgStrideTime => 'Tiempo Zancada Medio:';

  @override
  String get avgStepTime => 'Tiempo Paso Medio:';

  @override
  String get avgWalkingSpeed => 'Velocidad Media:';

  @override
  String get heelStrike => 'Golpe de Talón';

  @override
  String get midStance => 'Apoyo Medio';

  @override
  String get toeOff => 'Despegue';

  @override
  String get midSwing => 'Balanceo Medio';

  @override
  String get cycleEnd => 'Fin Ciclo';

  @override
  String get left => 'Iz';

  @override
  String get right => 'De';

  @override
  String get sideRight => 'Derecha';

  @override
  String get sideLeft => 'Izquierda';

  @override
  String get summaryTab => 'Resumen';

  @override
  String get diagnosisTab => 'Análisis';

  @override
  String get keyFramesTab => 'Fotogramas';

  @override
  String get graphsTab => 'Gráficos';

  @override
  String get noGaitCyclesFound => 'No se encontraron ciclos de marcha.';

  @override
  String get noGaitPhasesFound => 'No se encontraron fases de marcha.';

  @override
  String get dataNotFound => 'datos no encontrados.';

  @override
  String get imageLoadFailed => 'Fallo carga imagen';

  @override
  String get noImage => 'Sin Imagen';

  @override
  String get majorAngleMeasurements => 'Mediciones Ángulos Principales';

  @override
  String get measurementItem => 'Ítem';

  @override
  String get measuredAngle => 'Ángulo Medido';

  @override
  String get noGaitCyclesForGraph => 'No hay ciclos para el gráfico.';

  @override
  String get pdfShareError => 'Fallo al compartir PDF';

  @override
  String get diySettingTitle => 'Ajustes Entrenamiento';

  @override
  String get autoStartWorkoutSettingTitle => 'Ajustes Inicio Auto';

  @override
  String get repsType => 'Reps';

  @override
  String get timeType => 'Tiempo';

  @override
  String get setsLabel => 'Series';

  @override
  String get repsLabel => 'Reps';

  @override
  String get timeLabel => 'Tiempo (Seg)';

  @override
  String get apply => 'Aplicar';

  @override
  String get save => 'Guardar';

  @override
  String get restartExercise => 'Reiniciar';

  @override
  String get trimVideoTitle => 'Recortar Video';

  @override
  String get trimSave => 'Guardar y Analizar';

  @override
  String get trimLoading => 'Cargando video...';

  @override
  String get trimError => 'Fallo al cargar video';

  @override
  String get trimSaveSuccess => 'Video guardado con éxito';

  @override
  String get slrResultUnder35 =>
      'Menos de 35°: Probablemente por movilidad de cadera limitada o glúteos tensos. Se recomiendan estiramientos de piriforme y movilidad de cadera.';

  @override
  String get slrResult35to70 =>
      '35° ~ 70° : Signo de rigidez importante en isquiotibiales o espalda baja. Si hay dolor agudo, **detente y consulta a un profesional**.';

  @override
  String get slrResultOver70 =>
      'Más de 70°: Buen rango de flexibilidad. Cualquier tensión sentida es probablemente rigidez muscular normal.';

  @override
  String get diagnosisNormalMessage =>
      '¡Excelente alineación! Dentro del rango saludable.';

  @override
  String get diagnosisNoLogic => 'No hay lógica de análisis para este tipo.';

  @override
  String get rightLeg => '[Pierna Derecha]';

  @override
  String get leftLeg => '[Pierna Izquierda]';

  @override
  String get slrNoData => 'No hay datos de medición del test de pierna recta.';

  @override
  String get slrAbnormalUnder35 =>
      'Test Pierna Recta: Atención Necesaria (< 35°)';

  @override
  String get slrPositive35to70 => 'Test Pierna Recta: Limitado (35°~70°)';

  @override
  String get slrNegativeOver70 => 'Test Pierna Recta: Flexible (> 70°)';

  @override
  String get cfsName => 'Cabeza Adelantada';

  @override
  String get cesName => 'Cuello Plano';

  @override
  String get crsName => 'Rotación Cervical';

  @override
  String get wesaVarusName => 'Codo hacia adentro';

  @override
  String get wesaValgusName => 'Codo hacia afuera';

  @override
  String get tfsName => 'Espalda Redonda (Flexión)';

  @override
  String get tesName => 'Espalda Plana (Extensión)';

  @override
  String get lesName => 'Espalda Arqueada (Lumbar)';

  @override
  String get lfsName => 'Espalda Plana (Lumbar)';

  @override
  String get lrsName => 'Rotación Lumbar';

  @override
  String get patName => 'Pelvis hacia adelante';

  @override
  String get pptName => 'Pelvis hacia atrás';

  @override
  String get kvarName => 'Piernas en O';

  @override
  String get kvalName => 'Rodillas en X';

  @override
  String get haddsName => 'Aducción de Cadera';

  @override
  String get habdsName => 'Abducción de Cadera';

  @override
  String get psName => 'Pie Plano';

  @override
  String get ssName => 'Pie Cavo';

  @override
  String get idsName => 'Dorsiflexión Insuficiente';

  @override
  String get intoeingName => 'Pies hacia adentro';

  @override
  String get outtoeingName => 'Pies hacia afuera';

  @override
  String get squatFeetTurnOut => 'Pies giran afuera';

  @override
  String get squatFeetFlatten => 'Pies se aplanan';

  @override
  String get squatKneesInward => 'Rodillas se meten';

  @override
  String get squatKneesOutward => 'Rodillas se abren';

  @override
  String get squatExcessiveLean => 'Se inclina demasiado';

  @override
  String get squatLowBackArches => 'Espalda baja se arquea';

  @override
  String get squatLowBackRounds => 'Espalda baja se redondea';

  @override
  String get squatArmsFallForward => 'Brazos caen adelante';

  @override
  String get squatHeelsRise => 'Talones se levantan';

  @override
  String get squatAsymmetricShift => 'Desplazamiento asimétrico';

  @override
  String get descCFS =>
      'Patrón Observado: Cabeza Adelantada \n\n[Rutina Recomendada]\n1. Meter Barbilla (Chin Tuck)\n2. Extensión Torácica\n3. Postura en Pared\n4. Estiramiento Trapecio';

  @override
  String get descCES =>
      'Patrón Observado: Cuello Plano \n\n[Rutina Recomendada]\n1. Fortalecer flexores cuello\n2. Masaje base cráneo\n3. Estiramiento Gato-Vaca\n4. Encogimiento hombros';

  @override
  String get descCRS =>
      'Patrón Observado: Desequilibrio Rotación Cuello \n\n[Rutina Recomendada]\n1. Estiramiento rotación cuello\n2. Estiramiento elevador escápula\n3. Rotación torácica (Libro abierto)\n4. Isométrico de cuello';

  @override
  String get descTFS =>
      'Patrón Observado: Espalda Redonda (Joroba) \n\n[Rutina Recomendada]\n1. Extensión en rodillo\n2. Postura Cobra\n3. Separar banda elástica\n4. Ángeles en pared';

  @override
  String get descTES =>
      'Patrón Observado: Espalda Plana (Alta) \n\n[Rutina Recomendada]\n1. Postura Gato (Redondear)\n2. Rotación torácica\n3. Fortalecer serrato (Push-up plus)\n4. Respiración torácica';

  @override
  String get descLES =>
      'Patrón Observado: Espalda Arqueada (Lumbar) \n\n[Rutina Recomendada]\n1. Fortalecer abdomen (Bicho Muerto)\n2. Estiramiento flexores cadera\n3. Fortalecer isquios (Puente)\n4. Plancha';

  @override
  String get descLFS =>
      'Patrón Observado: Espalda Plana (Lumbar) \n\n[Rutina Recomendada]\n1. Extensión McKenzie (Cobra)\n2. Estiramiento isquios\n3. Fortalecer flexores cadera\n4. Postura Supermán';

  @override
  String get descLRS =>
      'Patrón Observado: Desequilibrio Rotación Lumbar \n\n[Rutina Recomendada]\n1. Estiramiento rotación tronco\n2. Plancha lateral\n3. Rotación en pelota\n4. Perro de Caza (Bird Dog)';

  @override
  String get descPAT =>
      'Patrón Observado: Pelvis hacia adelante \n\n[Rutina Recomendada]\n1. Ejercicios pelvis atrás\n2. Fortalecer core\n3. Fortalecer glúteos\n4. Estiramiento cuádriceps';

  @override
  String get descPPT =>
      'Patrón Observado: Pelvis hacia atrás \n\n[Rutina Recomendada]\n1. Ejercicios pelvis adelante\n2. Estiramiento isquios\n3. Fortalecer espalda (Jalón)\n4. Ejercicios flexores cadera';

  @override
  String get descKVAL =>
      'Patrón Observado: Rodillas en X \n\n[Rutina Recomendada]\n1. Fortalecer glúteo medio\n2. Sentadillas con banda\n3. Equilibrio una pierna\n4. Soporte arco plantar';

  @override
  String get descKVAR =>
      'Patrón Observado: Piernas en O \n\n[Rutina Recomendada]\n1. Fortalecer aductores\n2. Estiramiento isquios\n3. Movilidad tobillo\n4. Zancadas (Alineadas)';

  @override
  String get descHADDS =>
      'Patrón Observado: Aducción Cadera \n\n[Rutina Recomendada]\n1. Fortalecer glúteos (Lado)\n2. Masaje banda iliotibial\n3. Caminata Monstruo\n4. Estiramiento piriforme';

  @override
  String get descHABDS =>
      'Patrón Observado: Abducción Cadera \n\n[Rutina Recomendada]\n1. Fortalecer aductores (Plancha Copenhague)\n2. Ejercicios aducción piernas\n3. Nivelación pélvica\n4. Equilibrio core';

  @override
  String get descPS =>
      'Patrón Observado: Pie Plano \n\n[Rutina Recomendada]\n1. Ejercicio pie corto\n2. Elevación talones\n3. Agarre toalla dedos\n4. Ejercicio tibial posterior';

  @override
  String get descSS =>
      'Patrón Observado: Pie Cavo \n\n[Rutina Recomendada]\n1. Masaje plantar (Pelota)\n2. Estiramiento pantorrilla\n3. Fortalecer peroneos\n4. Equilibrio en cojín';

  @override
  String get descIDS =>
      'Patrón Observado: Rigidez Tobillo \n\n[Rutina Recomendada]\n1. Estiramiento pantorrilla pared\n2. Dorsiflexión con banda\n3. Sentadilla profunda\n4. Rotaciones tobillo';

  @override
  String get descWesaIncrease =>
      'Patrón Observado: Codos hacia afuera \n\n[Rutina Recomendada]\n1. Fortalecer flexores muñeca\n2. Estiramiento antebrazo\n3. Fuerza de agarre\n4. Fortalecer tríceps';

  @override
  String get descWesaDecrease =>
      'Patrón Observado: Codos hacia adentro \n\n[Rutina Recomendada]\n1. Estiramiento tríceps\n2. Rotación externa hombro\n3. Estabilización escápulas\n4. Movilidad extensión brazo';

  @override
  String get descNoDetail =>
      'No hay recomendaciones adicionales. Se recomiendan estiramientos básicos.';

  @override
  String get wesaIncreaseName => 'Ángulo Transporte Excesivo';

  @override
  String get wesaDecreaseName => 'Ángulo Transporte Reducido';

  @override
  String get golfExcessiveForwardBend => 'Inclinación Excesiva';

  @override
  String get golfExcessiveForwardBendDesc =>
      'Inclinarse demasiado desplaza el centro de gravedad y dificulta el giro.';

  @override
  String get golfInsufficientForwardBend => 'Demasiado erguido';

  @override
  String get golfInsufficientForwardBendDesc =>
      'Un arco de swing plano puede causar golpes topados.';

  @override
  String get golfAddressForwardBendUnit => '(Inclinación)';

  @override
  String get golfExcessiveKneeFlex => 'Rodillas muy flexionadas';

  @override
  String get golfExcessiveKneeFlexDesc =>
      'Demasiado movimiento vertical dificulta el impacto preciso.';

  @override
  String get golfInsufficientKneeFlex => 'Piernas rígidas';

  @override
  String get golfInsufficientKneeFlexDesc =>
      'El tren inferior rígido dificulta el giro suave del torso.';

  @override
  String get golfAddressKneeFlexUnit => '(Flexión)';

  @override
  String get golfInsufficientShoulderTurn => 'Giro de hombros insuficiente';

  @override
  String get golfInsufficientShoulderTurnDesc =>
      'La falta de enrosque del cuerpo reduce la distancia.';

  @override
  String golfTargetDegreeOver(String degree) {
    return 'Aprox $degree° o más';
  }

  @override
  String get golfInsufficientXFactor => 'Factor X Insuficiente';

  @override
  String get golfInsufficientXFactorDesc =>
      'Hombros y caderas giran juntos, sin generar potencia.';

  @override
  String get golfSway => 'Desplazamiento (Sway)';

  @override
  String get golfSwayDesc =>
      'Movimiento lateral excesivo de cadera en el backswing. Rompe el eje.';

  @override
  String get golfShiftUnit => '% Desplazamiento';

  @override
  String get golfShiftWithinUnit => '% Dentro';

  @override
  String get golfInsufficientPelvicRotation => 'Giro de cadera insuficiente';

  @override
  String get golfInsufficientPelvicRotationDesc =>
      'Falta de espacio para el palo, lleva a un swing solo de brazos.';

  @override
  String get golfSlide => 'Deslizamiento (Slide)';

  @override
  String get golfSlideDesc =>
      'Deslizamiento lateral excesivo de cadera hacia el objetivo al impacto.';

  @override
  String get hipRotationAxis => 'Giro Cadera (Eje)';

  @override
  String get shoulderRotationAxis => 'Giro Hombro (Eje)';

  @override
  String get viewRecommendedExercise => 'Ver Ejercicios Recomendados';

  @override
  String get golfAnalysis => 'Análisis de Golf';

  @override
  String get swingGraphsTitle => 'Gráficos del Swing';

  @override
  String get summaryDiagnosis => 'Resumen y Análisis';

  @override
  String get phase => 'Fase';

  @override
  String get golfAnalysisReport => 'Informe Análisis Golf';

  @override
  String get diagnosis => 'Análisis';

  @override
  String get normalRange => 'Rango Normal';

  @override
  String get description => 'Descripción';

  @override
  String get movementAnalysisReport => 'Informe Análisis Movimiento';

  @override
  String get angleRangeSummary => 'Resumen Rango Ángulos';

  @override
  String get minAngle => 'Ángulo Mín';

  @override
  String get maxAngle => 'Ángulo Máx';

  @override
  String get averageCycleGraphs => 'Gráficos Ciclo Medio';

  @override
  String get average => 'Promedio';

  @override
  String get rangeOfMotion => 'Rango de Movimiento';

  @override
  String get noKeyFramesFound => 'No hay fotogramas clave para mostrar.';

  @override
  String get noMovementCyclesFound =>
      'No hay datos de repetición para gráficos.';

  @override
  String get desc_default => 'La descripción detallada no está disponible aún.';

  @override
  String get desc_tfl_st =>
      'Acuéstate cómodamente boca arriba. Pies ancho de hombros, rodillas flexionadas. Pon el pie de la pierna a estirar sobre la rodilla opuesta. Gira el torso hacia el lado del pie levantado. Presiona la rodilla hacia abajo. Mantén 15s sintiendo el estiramiento en el lateral del muslo.';

  @override
  String get desc_tflroll_rel =>
      'Acuéstate de lado, rodillo bajo la cadera externa. Apóyate en el codo y pon el pie superior en el suelo para equilibrar. Rueda suavemente para liberar tensión.';

  @override
  String get desc_cheststretchlunge_ex =>
      'De pie de lado a una pared. Dobla el codo cercano a la pared a 90° y apóyalo. Adelanta la pierna del mismo lado en zancada. Dobla la rodilla delantera y empuja suavemente el torso adelante. Mantén 15s.';

  @override
  String get desc_cheststretchwall_ex =>
      'Frente a una esquina. Levanta brazos a altura de hombros, codos 90°, antebrazos en paredes. Adelanta un pie e inclina suavemente el torso hacia la esquina. Mantén 15s.';

  @override
  String get desc_cheststretcharmlunge_ex =>
      'De pie en zancada. Dobla el codo a 90° y apoya el brazo en la pared. Empuja el pecho hacia la pared abriendo el hombro. Mantén 15s.';

  @override
  String get desc_scapularmoquadbackward_ex =>
      'A cuatro patas, manos ancho de hombros. Mantén codos rectos, empuja fuerte el suelo para separar los omóplatos. Concéntrate en el movimiento de los omóplatos.';

  @override
  String get desc_levaterscapular_st =>
      'Sentado, sujeta el borde de la silla con una mano para anclar el hombro. Inclina la cabeza al lado opuesto y gira suavemente el mentón hacia la axila. Mantén la posición.';

  @override
  String get desc_scapularstability90t_ex =>
      'De pie, levanta brazos a los lados a 90° (forma de T). Rota hombros atrás, sin encogerlos. Aprieta omóplatos hacia la columna. Mantén pecho abierto.';

  @override
  String get desc_scapularstability90w_ex =>
      'De pie, dobla codos formando una \'W\'. Rota hombros atrás, sin encogerlos. Aprieta omóplatos hacia la columna. Concéntrate en la espalda baja.';

  @override
  String get desc_scapularstabilityutinhibition_ex =>
      'De pie. Encoge ligeramente los hombros, luego exhala bajándolos profundamente hacia el suelo. Relaja la tensión de trapecios y aprieta músculos de la espalda.';

  @override
  String get desc_scapularstabilityutactivation_ex =>
      'De pie, dorso de manos al frente. Encoge los hombros lo más alto posible. Pausa para sentir la contracción, luego relaja lentamente.';

  @override
  String get desc_proneii_ex =>
      'Boca abajo, brazos estirados adelante (forma \'11\'). Frente al suelo. Exhala y levanta ambos brazos. Mantén omóplatos hacia abajo.';

  @override
  String get desc_pronet_ex =>
      'Boca abajo, brazos a los lados (forma \'T\'). Exhala y levanta brazos. Aprieta el centro de la espalda sin encoger hombros.';

  @override
  String get desc_pronew_ex =>
      'Boca abajo, codos doblados en \'W\'. Exhala y levanta brazos. Tira de los omóplatos hacia la espalda baja.';

  @override
  String get desc_proney_ex =>
      'Boca abajo, brazos en diagonal (forma \'Y\'). Exhala y levanta brazos. Tira de los omóplatos hacia abajo para evitar encoger hombros.';

  @override
  String get desc_foamhipflexkneeflex_ex =>
      'Boca arriba, rodillo bajo caderas. Rodillas flexionadas. Exhala bajando un pie al suelo mientras tiras la otra rodilla al pecho. Siente el estiramiento de los flexores.';

  @override
  String get desc_foam_hipflexkneeext_ex =>
      'Boca arriba, rodillo bajo caderas. Pies al techo. Baja y sube las piernas. Dobla una rodilla al pecho, estira la otra hacia el suelo.';

  @override
  String get desc_hipflexor_st =>
      'En zancada rodilla al suelo. Torso recto, dobla la rodilla delantera para empujar la pelvis adelante. Contrae abdomen e inclínate un poco atrás. Siente estiramiento en cadera trasera.';

  @override
  String get desc_foam_hipflexstre_ex =>
      'Boca arriba, rodillo bajo el sacro. Abraza una rodilla al pecho. Estira la otra pierna hacia el suelo. Concéntrate en estirar el frente de la cadera.';

  @override
  String get desc_foam_hiprfstre_ex =>
      'En zancada rodilla al suelo (sobre cojín). Empuja pelvis adelante. Agarra el pie trasero y tíralo hacia el glúteo. Siente estiramiento frente al muslo.';

  @override
  String get desc_hipadductorbridgeball_ex =>
      'Boca arriba, rodillas flexionadas, pelota entre rodillas. Aprieta fuerte la pelota y levanta caderas. Alinea el cuerpo, enfócate en interior de muslos.';

  @override
  String get desc_hipadductorsideplanklv1_ex =>
      'De lado, tobillo superior en banco. Levanta caderas con fuerza de la pierna de arriba. Mantén la pierna de abajo en el suelo.';

  @override
  String get desc_hipadductorsideplanklv2_ex =>
      'De lado, tobillo superior en banco. Levanta caderas y la pierna de abajo flexionada hacia la de arriba. Siente el esfuerzo en el interior del muslo.';

  @override
  String get desc_hipadductorsidelegraise_ex =>
      'De lado. Dobla la rodilla de arriba, pie en suelo. Estira la pierna de abajo y levántala hacia el techo. Mantén pelvis estable.';

  @override
  String get desc_foam_hipcircle_ex =>
      'Boca arriba, rodillo bajo sacro, piernas al techo. Dibuja grandes círculos con las piernas. Mantén el centro activo.';

  @override
  String get desc_foam_hiprela =>
      'Boca arriba, rodillo bajo caderas. Rodillas flexionadas, balancea suavemente las piernas de lado a lado. Respira profundo.';

  @override
  String get desc_pelvicanteriortilt_ex =>
      'Boca arriba, rodillas flexionadas. Inspira y arquea suavemente la espalda baja despegándola del suelo. Mantén coxis en el suelo.';

  @override
  String get desc_foam_hiponecircle_ex =>
      'Boca arriba, rodillo bajo caderas. Una pierna estirada en suelo, la otra al techo dibujando un círculo. Estabiliza el torso.';

  @override
  String get desc_pelvicposteiortilt_ex =>
      'Boca arriba, rodillas flexionadas. Exhala y aplana la espalda baja contra el suelo metiendo el ombligo. Inclina la pelvis hacia atrás.';

  @override
  String get desc_adductfrogleg_st =>
      'A cuatro patas, rodillas separadas al máximo. Empuja caderas hacia los talones. Siente estiramiento interior muslos.';

  @override
  String get desc_adductbackward_st =>
      'A cuatro patas, rodillas anchas. Estira una pierna al lado. Empuja caderas hacia los talones. Siente el estiramiento.';

  @override
  String get desc_foam_hipadduct_ex =>
      'Boca arriba, rodillo bajo caderas. Separa rodillas y luego acércalas lentamente usando el interior de los muslos.';

  @override
  String get desc_latstretchquadruped_ex =>
      'A cuatro patas. Baja caderas hacia talones estirando brazos adelante. Presiona el pecho hacia el suelo.';

  @override
  String get desc_scapularretraction_ex =>
      'De pie, brazos doblados. Tira codos atrás para juntar omóplatos. Abre el pecho sin encoger hombros.';

  @override
  String get desc_quadrupedchin_ex =>
      'A cuatro patas. Mete la barbilla para hacer \'papada\'. Alinea el cuello sin bajar la cabeza.';

  @override
  String get desc_quadbackward_ex =>
      'A cuatro patas. Empuja el suelo y retrocede caderas hacia talones. Mantén espalda neutra, sin redondear ni arquear.';

  @override
  String get desc_quadrupedheadrot_ex =>
      'A cuatro patas. Rota lentamente la cabeza para mirar sobre el hombro. Concéntrate en el movimiento del cuello.';

  @override
  String get desc_catcamel_ex =>
      'A cuatro patas. Redondea la espalda al techo (Gato), luego arquea mirando al frente (Vaca).';

  @override
  String get desc_quadforward_ex =>
      'A cuatro patas. Avanza el cuerpo hasta que los hombros pasen las muñecas. Mantén espalda neutra.';

  @override
  String get desc_supineelechinrot_ex =>
      'Boca arriba, brazos arriba. Mete barbilla. Rota lentamente la cabeza de lado manteniendo barbilla metida.';

  @override
  String get desc_supinechinele_ex =>
      'Boca arriba. Mete barbilla (\'papada\'). No despegues la cabeza, siente el cuello alargarse.';

  @override
  String get desc_supine_headrot_ex =>
      'Boca arriba. Mete barbilla y rota la cabeza a izquierda y derecha. No levantes la barbilla.';

  @override
  String get desc_supinechin_ex =>
      'Boca arriba. Mete la barbilla para alinear el cuello. Mantén la nuca en el suelo.';

  @override
  String get desc_supine_headelechin_ex =>
      'Boca arriba, levanta la cabeza 1-2cm. Mira tus rodillas y mete la barbilla. Estira manos hacia los pies.';

  @override
  String get desc_rhomboidstretchquadruped_ex =>
      'A cuatro patas. Pasa un brazo bajo la axila opuesta, palma arriba. Siente estiramiento espalda alta.';

  @override
  String get desc_gluteusmaxfroglift_ex =>
      'Boca arriba, plantas pies juntas (rana). Levanta caderas al techo apretando glúteos.';

  @override
  String get desc_gluteusmaxdfkneflexleglift_ex =>
      'Boca abajo, frente en manos. Dobla una rodilla 90°, pie flex. Levanta el muslo al techo apretando glúteo.';

  @override
  String get desc_gluteusmaxdfkneextleglift_ex =>
      'Boca abajo. Pierna estirada, dedos hacia espinilla. Levanta la pierna con fuerza del glúteo.';

  @override
  String get desc_gluteusmaxpfkneflexleglift_ex =>
      'Boca abajo. Rodilla doblada 90°, puntas estiradas. Levanta el muslo con el glúteo.';

  @override
  String get desc_gluteusmaxopfkneextleglift_ex =>
      'Boca abajo. Pierna estirada, puntas estiradas. Levanta la pierna con el glúteo.';

  @override
  String get desc_gluteusmaxstandleglift_ex =>
      'De pie frente a pared. Rodilla doblada 90°, levanta pierna atrás con el glúteo. Mantén torso estable.';

  @override
  String get desc_sitkneeupdown_ex =>
      'Sentado, una pierna estirada. Haz pequeños movimientos arriba-abajo con la pierna estirada. Contrae el muslo.';

  @override
  String get desc_sitkneeextband_ex =>
      'Sentado, banda en tobillo. Extiende la rodilla lentamente. Contrae el muslo.';

  @override
  String get desc_bridgekneeext_ex =>
      'Boca arriba, una rodilla doblada, otra estirada en suelo. Levanta pierna estirada al techo y baja.';

  @override
  String get desc_bridgekneeext_exhold =>
      'Boca arriba, una rodilla doblada. Estira la otra pierna y levanta caderas un poco. Mantén posición.';

  @override
  String get desc_bridgekneeextcircle_ex =>
      'Boca arriba, una rodilla doblada. Levanta caderas y pierna estirada. Dibuja pequeños círculos con la pierna.';

  @override
  String get desc_towelkneeext_exhold =>
      'Sentado piernas estiradas, toalla enrollada bajo una rodilla. Presiona rodilla contra toalla contrayendo muslo.';

  @override
  String get desc_foamkneeext_exhold =>
      'Sentado, rodillo bajo rodilla. Estira la pierna para despegar el talón. Mantén contracción.';

  @override
  String get desc_deadliftwallsingleleg_ex =>
      'De pie de lado a pared. Inclínate adelante estirando una pierna atrás. Mantén espalda recta.';

  @override
  String get desc_deadliftsingleleg_ex =>
      'De pie en una pierna. Inclínate adelante estirando la otra pierna atrás. Vuelve arriba.';

  @override
  String get desc_deadliftsinglelegfixed_ex =>
      'De pie, un pie apoyado atrás en silla. Inclínate adelante manteniendo espalda recta.';

  @override
  String get desc_deadbug_ex =>
      'Boca arriba, brazos y piernas levantados. Extiende brazo y pierna opuestos hacia el suelo sin despegar espalda.';

  @override
  String get desc_balldeadbug_ex =>
      'Boca arriba, sostén pelota entre manos y rodillas. Extiende brazo y pierna opuestos sosteniendo la pelota.';

  @override
  String get desc_deadbugcore_ex =>
      'Boca arriba, rodillas dobladas. Exhala, aplana espalda al suelo. Extiende piernas al techo y brazos adelante. Mantén.';

  @override
  String get desc_ecalfraiseev_ex =>
      'De pie. Levanta talones presionando en los bordes externos de los pies (dedos pequeños).';

  @override
  String get desc_incalfraise_ex =>
      'De pie. Levanta talones presionando hacia adentro (como si las plantas se miraran).';

  @override
  String get desc_calrasie_ex =>
      'De pie. Levanta talones alto presionando sobre los dedos. Baja lento.';

  @override
  String get desc_kneeflecalfraise_ex =>
      'De pie, rodillas algo dobladas. Levanta talones manteniendo rodillas dobladas.';

  @override
  String get desc_heelraiseball_ex =>
      'De pie, pelota entre talones. Aprieta la pelota y levanta talones.';

  @override
  String get desc_obliquelunge_ex =>
      'De pie. Da un paso atrás cruzado (reverencia). Mantén pelvis frontal.';

  @override
  String get desc_reverselunge_ex =>
      'De pie. Da un gran paso atrás y baja en zancada. Vuelve arriba.';

  @override
  String get desc_minilunge_ex =>
      'De pie, pies escalonados. Dobla ligeramente las rodillas (mini zancada).';

  @override
  String get desc_sidelunge_ex =>
      'De pie. Da gran paso lateral y siéntate sobre esa pierna. La otra queda estirada.';

  @override
  String get desc_forwardlunge_ex =>
      'De pie. Da un paso adelante y baja en zancada. Empuja con talón delantero para volver.';

  @override
  String get desc_lungetwistbackward_ex =>
      'Zancada atrás. Gira el torso hacia la pierna delantera.';

  @override
  String get desc_lungetwistforward_ex =>
      'Zancada adelante. Gira el torso hacia la pierna delantera.';

  @override
  String get desc_neckstretcharmopen_ex =>
      'Sentado o de pie. Estira un brazo de lado. Inclina cabeza al lado opuesto.';

  @override
  String get desc_necktractionocciput_ex =>
      'Manos tras la cabeza. Tira suavemente la cabeza hacia arriba metiendo barbilla.';

  @override
  String get desc_neckisometriclateral_ex =>
      'Empuja la cabeza contra tu mano lateral, resiste sin mover.';

  @override
  String get desc_neckisometricextension_ex =>
      'Empuja la nuca contra tus manos, resiste sin mover.';

  @override
  String get desc_neckisometricrotation_ex =>
      'Intenta girar la cabeza contra tu mano que resiste.';

  @override
  String get desc_necktractionchin_ex =>
      'Puños bajo la barbilla. Empuja suavemente la barbilla hacia arriba.';

  @override
  String get desc_neckextensionrange_ex =>
      'Manos en el pecho. Inclina la cabeza atrás suavemente.';

  @override
  String get desc_neckrotationrange_ex =>
      'Gira la cabeza lentamente a un lado y luego al otro.';

  @override
  String get desc_monsterwalkside_ex =>
      'Posición sentadilla con banda. Camina de lado manteniendo tensión.';

  @override
  String get desc_monsterwalkforward_ex =>
      'Posición sentadilla con banda. Camina adelante en diagonal.';

  @override
  String get desc_monsterwalkstationaryforward_ex =>
      'Sentadilla con banda. Adelanta un pie y luego vuelve.';

  @override
  String get desc_ankleeversionseatedband_ex =>
      'Sentado, banda en pie. Empuja el pie hacia afuera contra resistencia.';

  @override
  String get desc_ankleinversionseatedband_ex =>
      'Sentado, banda en pie. Gira la planta del pie hacia adentro.';

  @override
  String get desc_anklemobilitywriting_ex =>
      'Escribe el alfabeto en el aire con tu dedo gordo.';

  @override
  String get desc_anklemobilitybandlunge_ex =>
      'Zancada con banda tirando el tobillo atrás. Adelanta la rodilla.';

  @override
  String get desc_anklemobilityplantarflexionband_ex =>
      'Sentado, apunta el pie hacia abajo contra la banda.';

  @override
  String get desc_anklemobilitystandingdorsiflexionband_ex =>
      'Zancada con banda tirando el tobillo. Adelanta la rodilla.';

  @override
  String get desc_anklemobilityseateddorsiflexionband_ex =>
      'Sentado, tira dedos hacia la espinilla contra la banda.';

  @override
  String get desc_footmuscle_rel =>
      'Rueda la planta del pie sobre una herramienta de masaje.';

  @override
  String get desc_seatbandrow_ex =>
      'Sentado o de pie. Tira la banda atrás apretando omóplatos.';

  @override
  String get desc_bandhight_ex =>
      'Brazos arriba con banda. Separa los brazos a los lados.';

  @override
  String get desc_bandpullquadruped_ex =>
      'A cuatro patas. Tira la banda con un brazo hacia la cadera.';

  @override
  String get desc_bandpulltrunkextension_ex =>
      'De pie. Endereza el busto contra la resistencia de la banda.';

  @override
  String get desc_bandpulltrunkrotation_ex =>
      'De pie de lado. Tira la banda en diagonal alta girando el torso.';

  @override
  String get desc_bandpullapart_ex =>
      'Brazos delante. Separa la banda horizontal y en diagonal.';

  @override
  String get desc_bandpullstandingrow1_ex =>
      'De pie inclinado. Tira la banda a las caderas (Remo).';

  @override
  String get desc_bandpullstandingrow2_ex =>
      'De pie. Tira la banda atrás, codos cerca del cuerpo.';

  @override
  String get desc_bandpullfacepull_ex =>
      'Tira la banda hacia la cara, codos altos.';

  @override
  String get desc_briddog_ex =>
      'A cuatro patas. Estira brazo y pierna opuestos.';

  @override
  String get desc_wallarmelev_ex =>
      'Espalda a la pared. Desliza brazos por la pared hacia arriba.';

  @override
  String get desc_wallarmelevheadrot_ex =>
      'Espalda a la pared. Alza un brazo y gira la cabeza hacia la mano.';

  @override
  String get desc_wallarmelevchinin_ex =>
      'Espalda a la pared, barbilla metida. Alza un brazo.';

  @override
  String get desc_wallfacingpushheadrot_ex =>
      'Frente a pared, brazos arriba. Gira la cabeza.';

  @override
  String get desc_wallsilde_ex =>
      'Frente a pared. Desliza antebrazos hacia arriba.';

  @override
  String get desc_bridgewband_ex => 'Puente con banda sobre caderas.';

  @override
  String get desc_bridgewball_ex => 'Puente con pelota entre rodillas.';

  @override
  String get desc_bridgeoneleglift_ex => 'Puente a una pierna.';

  @override
  String get desc_bridge_ex => 'Elevación de pelvis clásica.';

  @override
  String get desc_antscalene_st =>
      'Manos en clavícula. Gira cabeza y mira arriba al opuesto.';

  @override
  String get desc_midscalene_st =>
      'Manos en clavícula. Inclina la cabeza de lado.';

  @override
  String get desc_postscalene_st =>
      'Manos en clavícula. Gira cabeza hacia la axila del mismo lado.';

  @override
  String get desc_sideplank_ex => 'Plancha lateral sobre antebrazo.';

  @override
  String get desc_sideplankkneebenthalf_ex =>
      'Plancha lateral rodillas dobladas.';

  @override
  String get desc_sideplankkneeextendedhalf_ex =>
      'Plancha lateral piernas estiradas.';

  @override
  String get desc_sideplankkneeextendedarmextended_ex =>
      'Plancha lateral brazo levantado.';

  @override
  String get desc_flexuppertrapezius_st =>
      'Sentado, mano bajo la silla. Tira cabeza hacia hombro opuesto.';

  @override
  String get desc_sideuppertrapezius_st =>
      'Sentado, mano bajo la silla. Inclina cabeza lado opuesto.';

  @override
  String get desc_superman_ex =>
      'Boca abajo. Levanta brazos y piernas simultáneamente.';

  @override
  String get desc_supermanoneleglift_ex =>
      'Boca abajo. Levanta brazo y pierna opuestos.';

  @override
  String get desc_ballwsquat_ex => 'Sentadilla con pelota entre rodillas.';

  @override
  String get desc_squat_ex => 'Sentadilla clásica.';

  @override
  String get desc_widesquat_ex => 'Sentadilla ancha (Sumo).';

  @override
  String get desc_minisquat_ex => 'Pequeña sentadilla (45 grados).';

  @override
  String get desc_smosquat_ex => 'Sentadilla Sumo profunda.';

  @override
  String get desc_dumbellsquat_ex => 'Sentadilla con mancuerna.';

  @override
  String get desc_squatonelegfixedquadriceps_ex =>
      'Sentadilla búlgara (foco cuádriceps).';

  @override
  String get desc_squatonelegfixedglute_ex =>
      'Sentadilla búlgara (foco glúteos).';

  @override
  String get desc_achillesstretchwall_ex =>
      'Zancada frente a pared. Estira tendón de Aquiles.';

  @override
  String get desc_serratusanteriorpushpluselbow_ex =>
      'A cuatro patas sobre codos. Redondea espalda alta.';

  @override
  String get desc_serratusanteriorpushplus_ex =>
      'A cuatro patas brazos rectos. Empuja suelo para separar omóplatos.';

  @override
  String get desc_serratusanteriorsupinepushplusband_ex =>
      'Boca arriba con banda. Empuja puños al techo.';

  @override
  String get desc_serratusanteriorsupinepushplus_ex =>
      'Boca arriba. Empuja brazos al techo.';

  @override
  String get desc_serratusanteriorstandingpushplusband_ex =>
      'De pie con banda. Empuja brazos adelante.';

  @override
  String get desc_shouldermoflexion_ex =>
      'De pie. Alza brazos adelante hasta arriba.';

  @override
  String get desc_shouldermoabduction_ex => 'De pie. Alza brazos lateralmente.';

  @override
  String get desc_shouldermoir_ex =>
      'Manos tras espalda con toalla. Desliza arriba/abajo.';

  @override
  String get desc_shouldermoext_ex =>
      'De lado a pared, brazo atrás contra pared. Haz sentadilla.';

  @override
  String get desc_chinsidelying_ex =>
      'Acostado de lado. Mete barbilla e inclina cabeza atrás.';

  @override
  String get desc_piriformis_st =>
      'Boca arriba, tobillo sobre rodilla opuesta. Tira pierna hacia ti.';

  @override
  String get desc_iliopsoasstandingbandpull_ex =>
      'De pie, banda en pies. Levanta una rodilla.';

  @override
  String get desc_iliopsoaskettlebelllift_ex =>
      'De pie, pie en kettlebell. Levanta rodilla.';

  @override
  String get desc_iliopsoassupinelegraise_ex =>
      'Boca arriba. Levanta piernas estiradas.';

  @override
  String get desc_iliopsoasseatedbandpull_ex =>
      'Sentado, banda en pies. Tira una rodilla.';

  @override
  String get desc_iliopsoasseatedabdbandpull_ex =>
      'Sentado. Tira una rodilla abriéndola de lado.';

  @override
  String get desc_jumpwsoft_ex => 'Salto con aterrizaje suave.';

  @override
  String get desc_calfstretchstairs_ex => 'Talones al vacío en un escalón.';

  @override
  String get desc_calfstretchkneeflexion_st =>
      'Frente a pared, rodillas dobladas. Estiramiento sóleo.';

  @override
  String get desc_calfstretchbandpull_ex =>
      'Sentado, tira el pie con una banda.';

  @override
  String get desc_calfstretchwall_ex =>
      'Frente a pared, zancada. Estiramiento pantorrilla.';

  @override
  String get desc_calfstretchtowel_st => 'Sentado, tira el pie con una toalla.';

  @override
  String get desc_gmedkneeflexlegup_ex =>
      'De lado, rodillas dobladas. Levanta la pierna.';

  @override
  String get desc_gmedkneeextlegup_ex =>
      'De lado, pierna estirada. Levanta la pierna.';

  @override
  String get desc_gmedbandflexlegup_ex =>
      'De lado, rodillas dobladas con banda. Levanta pierna.';

  @override
  String get desc_gmedbandextlegup_ex =>
      'De lado, pierna estirada con banda. Levanta pierna.';

  @override
  String get desc_gmedwall_ex =>
      'Zancada lateral contra pared. Empuja rodilla contra pared.';

  @override
  String get desc_gmedbridge_ex => 'Puente con banda alrededor de rodillas.';

  @override
  String get desc_gmedbandstand_ex =>
      'De pie, banda en rodillas. Empuja rodillas hacia afuera.';

  @override
  String get desc_kettleswing_ex => 'Swing con Kettlebell.';

  @override
  String get desc_kettlesquat_ex => 'Sentadilla con Kettlebell.';

  @override
  String get desc_clamshell_ex =>
      'De lado, rodillas dobladas. Abre rodilla (Almeja).';

  @override
  String get desc_clamshellband_ex => 'Almeja con banda elástica.';

  @override
  String get desc_chintuckseated_ex => 'Sentado. Mete la barbilla.';

  @override
  String get desc_chintuckplank_ex => 'En plancha. Mete la barbilla.';

  @override
  String get desc_shortfoot_ex =>
      'Pie en suelo. Acerca dedos y talón sin doblar dedos.';

  @override
  String get desc_footsciss_ex => 'Alza dedo gordo / Alza otros dedos.';

  @override
  String get desc_flatfootexercisebandgrab_ex =>
      'Agarra la banda con el dedo gordo.';

  @override
  String get desc_flatfootexercisebandrockpaperscissors_ex =>
      'Alza dedos contra la banda.';

  @override
  String get desc_flatfootexercisetowelgrab_ex =>
      'Agarra una toalla con los dedos.';

  @override
  String get desc_onelegflatfootshortfoot_ex =>
      'De pie en un pie. Haz ejercicio pie corto.';

  @override
  String get desc_plank_ex => 'Plancha clásica.';

  @override
  String get desc_plankhalf_ex => 'Plancha sobre rodillas.';

  @override
  String get desc_plankhalfkneebent_ex => 'Plancha rodillas dobladas.';

  @override
  String get desc_hamstringstretchfigure4_st => 'Estiramiento isquios en 4.';

  @override
  String get desc_hamstringstretchtowel_st =>
      'Boca arriba, tira pierna estirada con toalla.';

  @override
  String get desc_hamstringstandingkneeflexion_ex =>
      'De pie, dobla rodilla trasera con banda.';

  @override
  String get desc_hamstringpronekneeflexion_ex =>
      'Boca abajo, dobla rodilla con banda.';

  @override
  String get desc_supinelumbarkneepull_ex => 'Boca arriba, rodillas al pecho.';

  @override
  String get desc_lumbarextensionhandwalk_ex =>
      'Boca abajo. Camina con las manos.';

  @override
  String get desc_lumbarextensionsphinx_ex => 'Postura de Esfinge.';

  @override
  String get desc_lumbarextensionchin_ex => 'Boca abajo, manos bajo barbilla.';

  @override
  String get desc_lumbarextensionelbowextension_ex =>
      'Cobra (brazos estirados).';

  @override
  String get desc_rotatorcuff90abductionexternalrotation_ex =>
      'Rotación externa hombro brazo a 90°.';

  @override
  String get desc_rotatorcuff90abductioninternalrotation_ex =>
      'Rotación interna hombro brazo a 90°.';

  @override
  String get desc_rotatorcuffexternalrotation_ex =>
      'Rotación externa hombro codo al cuerpo.';

  @override
  String get desc_rotatorcuffinternalrotation_ex =>
      'Rotación interna hombro codo al cuerpo.';

  @override
  String get desc_rotatorcuffserratusinfraspinatus_ex =>
      'Movimientos brazos con banda (Serratus/Infra).';

  @override
  String get desc_suboccipitalreleasefinger_rel =>
      'Masaje base cráneo con dedos.';

  @override
  String get desc_suboccipitalreleasefoamroller_rel =>
      'Masaje base cráneo con rodillo.';

  @override
  String get desc_scm_st => 'Estiramiento músculo del cuello (SCM).';

  @override
  String get desc_thoracicmobilityflexion_ex =>
      'Sentado, redondea espalda brazos adelante.';

  @override
  String get desc_thoracicmobilityelbowflexionextension_ex =>
      'Sentado, manos tras cabeza. Abre/Cierra.';

  @override
  String get desc_thoracicmobilityarmextensionextension_ex =>
      'Sentado, abre brazos y pecho.';

  @override
  String get desc_foamthoracicext_ex => 'Extensión dorso sobre rodillo.';

  @override
  String get desc_thoracicrotationquadruped_ex =>
      'A cuatro patas, mano tras cabeza. Gira.';

  @override
  String get desc_thoracicmoseatopen_ex =>
      'Sentado, abre un brazo hacia atrás.';

  @override
  String get desc_thoracicmoseatarmopen_ex =>
      'Sentado brazos adelante. Gira torso.';

  @override
  String get desc_thoracicmoseated_ex =>
      'Sentado manos tras cabeza. Gira torso.';

  @override
  String get desc_thoracicrotarmopenquadruped_ex =>
      'A cuatro patas. Alza un brazo al techo.';

  @override
  String get desc_thoracicrotationfoamroller_ex =>
      'De lado, rodilla en rodillo. Abre brazo.';

  @override
  String get desc_hiphingeballpushup_ex =>
      'Sentado en pelota. Inclina busto adelante.';

  @override
  String get desc_hiphingefoamroller_ex =>
      'De pie con rodillo. Inclina busto (Bisagra Cadera).';

  @override
  String get desc_golflungetrunkrotation_ex =>
      'Zancada con mancuerna. Rotación torso.';

  @override
  String get desc_golfbandtrunkrotation_ex =>
      'Zancada con banda. Rotación torso.';

  @override
  String get desc_golfholdingbandtrunkrotation_ex =>
      'De pie con banda. Rotación torso.';

  @override
  String get desc_golfswing_ex => 'Swing de golf con banda.';

  @override
  String get desc_golfforwardmoveswing_ex => 'Swing con paso adelante.';

  @override
  String get desc_golfsidemovetrunkrotation_ex =>
      'Paso lateral y rotación torso.';

  @override
  String get desc_golfstatictrunkrotation_ex => 'Rotación torso estática.';

  @override
  String get desc_golftrunkrotationstabilization_ex =>
      'Puente en pelota con rotación brazos.';

  @override
  String get desc_golftrunkstabilization_ex =>
      'Puente en pelota brazos estirados.';

  @override
  String get desc_golffoamrollertrunkrotation_ex =>
      'Zancada con rodillo. Rotación torso.';

  @override
  String get desc_lungejack_ex => 'Zancada saltada con palmada.';

  @override
  String get desc_mountainclimber_ex => 'Escalador (Mountain Climber).';

  @override
  String get desc_torsotwist_ex => 'Rotación de torso de pie.';

  @override
  String get desc_bicyclecrunch_ex => 'Abdominales bicicleta.';

  @override
  String get desc_skaterhops_ex => 'Saltos de patinador.';

  @override
  String get desc_stancejack_ex => 'Saltos abiertos toque suelo.';

  @override
  String get desc_slowburpee_ex => 'Burpee lento.';

  @override
  String get desc_sidelegraise_ex => 'Levantamiento pierna lateral de pie.';

  @override
  String get desc_jumpingjack_ex => 'Saltos de Tijera (Jumping Jack).';

  @override
  String get desc_walkinginplace_ex => 'Marcha en el sitio.';

  @override
  String get desc_jumpinplace_ex => 'Saltos en el sitio.';

  @override
  String get desc_jumpfrontarm_ex => 'Saltos brazos al frente.';

  @override
  String get desc_fastfeet_ex => 'Pies rápidos.';

  @override
  String get desc_flyjack_ex => 'Saltos brazos abiertos (Fly Jack).';

  @override
  String get desc_plankleglift_ex => 'Plancha con levante de pierna.';

  @override
  String get desc_highkneejack_ex => 'Rodillas altas con palmada.';

  @override
  String get desc_restcardiorunning_ex =>
      'Trote ligero en sitio (Descanso activo).';

  @override
  String get desc_crossovertoetouch_ex => 'Toque punta cruzado.';

  @override
  String get desc_trunkkick_ex => 'Patada alta.';

  @override
  String get desc_trunkflex_ex => 'Flexión lateral de tronco.';

  @override
  String get cat_core => 'Estabilidad del Core';

  @override
  String get cat_chin_tuck => 'Meter Barbilla';

  @override
  String get cat_neck => 'Ejercicios de Cuello';

  @override
  String get cat_chest_stretch => 'Estiramiento de Pecho';

  @override
  String get cat_thoracic_mobility => 'Movilidad Torácica';

  @override
  String get cat_shoulder_stability => 'Estabilidad de Hombro';

  @override
  String get cat_band_pull => 'Tirón de Banda';

  @override
  String get cat_lumbar_flexion => 'Flexión Lumbar';

  @override
  String get cat_lumbar_extension => 'Extensión Lumbar';

  @override
  String get cat_lower_body_stretch => 'Estiramiento Tren Inferior';

  @override
  String get cat_hip_flexion => 'Flexión de Cadera';

  @override
  String get cat_hip_adduction => 'Aducción de Cadera';

  @override
  String get cat_quadriceps => 'Cuádriceps';

  @override
  String get cat_iliopsoas => 'Psoas-Ilíaco';

  @override
  String get cat_gluteus_maximus => 'Glúteo Mayor';

  @override
  String get cat_gluteus_medius => 'Glúteo Medio';

  @override
  String get cat_ankle_foot => 'Tobillo/Pie';

  @override
  String get cat_flat_foot => 'Pie Plano';

  @override
  String get cat_quadruped => 'Cuadrupedia';

  @override
  String get cat_bridge => 'Puente';

  @override
  String get cat_clamshell => 'Almeja';

  @override
  String get cat_plank => 'Plancha';

  @override
  String get cat_lunge => 'Zancada';

  @override
  String get cat_squat => 'Sentadilla';

  @override
  String get cat_deadlift => 'Peso Muerto';

  @override
  String get cat_hip_hinge => 'Bisagra de Cadera';

  @override
  String get cat_monster_walk => 'Caminata Monstruo';

  @override
  String get cat_kettlebell => 'Kettlebell';

  @override
  String get cat_wall_exercise => 'Ejercicios en Pared';

  @override
  String get cat_diet_short_term => 'Dieta a Corto Plazo';

  @override
  String get ex_hip_hinge_foamroller => 'Bisagra Cadera (Rodillo)';

  @override
  String get ex_hip_hinge_ball_pushup => 'Bisagra Cadera (Balón)';

  @override
  String get ex_kettlebell_swing => 'Swing Kettlebell';

  @override
  String get ex_deadlift_single_leg => 'Peso Muerto 1 Pierna';

  @override
  String get ex_deadlift_wall_single_leg => 'Peso Muerto 1 Pierna (Pared)';

  @override
  String get ex_deadlift_single_leg_fixed => 'Peso Muerto 1 Pierna (Fijo)';

  @override
  String get ex_thoracic_rot_quadruped => 'Rotación Torácica (4 Patas)';

  @override
  String get ex_thoracic_rot_arm_open_quad => 'Rot. Torácica Brazo Abierto';

  @override
  String get ex_thoracic_rot_foamroller => 'Rot. Torácica (Rodillo)';

  @override
  String get ex_thoracic_rot_seated => 'Rot. Torácica (Sentado)';

  @override
  String get ex_thoracic_rot_seat_open => 'Rot. Torácica (Sentado Abierto)';

  @override
  String get ex_thoracic_rot_seat_arm_open => 'Rot. Torácica Brazo Abierto';

  @override
  String get ex_foam_thoracic_ext => 'Ext. Torácica (Rodillo)';

  @override
  String get ex_thoracic_mobility_flex => 'Movilidad Torácica (Flex)';

  @override
  String get ex_thoracic_mobility_elbow_flex_ext =>
      'Movilidad Torácica (Codos)';

  @override
  String get ex_thoracic_mobility_arm_ext_ext => 'Movilidad Torácica (Brazos)';

  @override
  String get ex_band_pull_trunk_ext => 'Tirón Banda (Ext Tronco)';

  @override
  String get ex_cat_camel => 'Gato-Vaca';

  @override
  String get ex_supine_lumbar_knee_pull => 'Flexión Lumbar (Rodillas)';

  @override
  String get ex_pelvic_posterior_tilt => 'Pelvis Hacia Atrás';

  @override
  String get ex_trunk_flex => 'Flexión Lateral Tronco';

  @override
  String get ex_crossover_toe_touch => 'Toque Punta Cruzado';

  @override
  String get ex_foot_muscle_massage => 'Masaje Pie';

  @override
  String get ex_short_foot => 'Pie Corto';

  @override
  String get ex_one_leg_short_foot => 'Pie Corto 1 Pierna';

  @override
  String get ex_ankle_inversion_seated_band => 'Inversión Tobillo (Banda)';

  @override
  String get ex_towel_grab => 'Agarrar Toalla';

  @override
  String get ex_band_grab => 'Agarrar Banda';

  @override
  String get ex_foot_rock_paper_scissors => 'Piedra-Papel-Tijera Pie';

  @override
  String get ex_band_foot_rock_paper_scissors => 'PPT Pie (Banda)';

  @override
  String get ex_clamshell => 'Almeja';

  @override
  String get ex_clamshell_band => 'Almeja (Banda)';

  @override
  String get ex_gmed_knee_flex_leg_up => 'Glúteo Medio Rodilla Doblada';

  @override
  String get ex_gmed_band_flex_leg_up => 'Glúteo Medio Doblado (Banda)';

  @override
  String get ex_kettlebell_squat => 'Sentadilla Kettlebell';

  @override
  String get ex_iliopsoas_standing_band_pull => 'Tirón Psoas De Pie';

  @override
  String get ex_iliopsoas_kettlebell_lift => 'Levante Psoas Kettlebell';

  @override
  String get ex_iliopsoas_supine_leg_raise => 'Levante Pierna Acostado';

  @override
  String get ex_iliopsoas_seated_band_pull => 'Tirón Psoas Sentado';

  @override
  String get ex_iliopsoas_seated_abd_band_pull => 'Tirón Psoas Sentado Abd';

  @override
  String get ex_foam_hip_flex_knee_flex => 'Flexión Cadera (Rodillo)';

  @override
  String get ex_foam_hip_flex_knee_ext => 'Extensión Cadera (Rodillo)';

  @override
  String get ex_squat => 'Sentadilla';

  @override
  String get ex_wide_squat => 'Sentadilla Ancha';

  @override
  String get ex_mini_squat => 'Mini Sentadilla';

  @override
  String get ex_sumo_squat => 'Sentadilla Sumo';

  @override
  String get ex_dumbbell_squat => 'Sentadilla Mancuerna';

  @override
  String get ex_ball_squat => 'Sentadilla Balón';

  @override
  String get ex_squat_one_leg_fixed_quad => 'Sentadilla 1 Pierna (Cuádriceps)';

  @override
  String get ex_squat_one_leg_fixed_glute => 'Sentadilla 1 Pierna (Glúteo)';

  @override
  String get ex_lumbar_ext_sphinx => 'Ext Lumbar (Esfinge)';

  @override
  String get ex_lumbar_ext_elbow_ext => 'Ext Lumbar (Codos)';

  @override
  String get ex_lumbar_ext_hand_walk => 'Ext Lumbar (Caminata Manos)';

  @override
  String get ex_lumbar_ext_chin => 'Ext Lumbar (Barbilla)';

  @override
  String get ex_superman => 'Supermán';

  @override
  String get ex_superman_one_leg => 'Supermán (1 Pierna)';

  @override
  String get ex_bird_dog => 'Perro de Caza';

  @override
  String get ex_pelvic_anterior_tilt => 'Pelvis Hacia Adelante';

  @override
  String get ex_plank => 'Plancha';

  @override
  String get ex_plank_half => 'Media Plancha';

  @override
  String get ex_plank_half_knee_bent => 'Media Plancha Rodillas';

  @override
  String get ex_side_plank => 'Plancha Lateral';

  @override
  String get ex_side_plank_knee_bent_half => 'Plancha Lateral Rodillas';

  @override
  String get ex_side_plank_knee_ext_half => 'Plancha Lateral Piernas';

  @override
  String get ex_side_plank_knee_ext_arm_ext => 'Plancha Lateral Brazo Arriba';

  @override
  String get ex_bridge => 'Puente';

  @override
  String get ex_bridge_one_leg => 'Puente 1 Pierna';

  @override
  String get ex_bridge_band => 'Puente (Banda)';

  @override
  String get ex_bridge_ball => 'Puente (Balón)';

  @override
  String get ex_hip_adductor_bridge_ball => 'Puente Aductor (Balón)';

  @override
  String get ex_gmed_bridge => 'Puente Glúteo Medio';

  @override
  String get ex_bridge_knee_ext => 'Puente Ext Rodilla';

  @override
  String get ex_bridge_knee_ext_hold => 'Puente Ext Rodilla (Sostener)';

  @override
  String get ex_bridge_knee_ext_circle => 'Puente Ext Rodilla (Círculo)';

  @override
  String get ex_wall_slide => 'Deslizamiento Pared';

  @override
  String get ex_wall_arm_elev => 'Elevación Brazo Pared';

  @override
  String get ex_wall_arm_elev_chin_in => 'Elevación Brazo (Barbilla)';

  @override
  String get ex_wall_arm_elev_head_rot => 'Elevación Brazo (Cabeza)';

  @override
  String get ex_wall_head_rot => 'Rotación Cabeza Pared';

  @override
  String get ex_gmed_wall => 'Glúteo Medio Pared';

  @override
  String get ex_calf_stretch_wall => 'Estiramiento Pantorrilla Pared';

  @override
  String get ex_achilles_stretch_wall => 'Estiramiento Aquiles Pared';

  @override
  String get ex_chest_stretch_wall => 'Estiramiento Pecho Pared';

  @override
  String get ex_band_pull_apart => 'Separar Banda';

  @override
  String get ex_band_pull_standing_row_1 => 'Remo De Pie 1';

  @override
  String get ex_band_pull_standing_row_2 => 'Remo De Pie 2';

  @override
  String get ex_band_face_pull => 'Face Pull';

  @override
  String get ex_band_pull_trunk_rot => 'Tirón Rotación Tronco';

  @override
  String get ex_band_pull_quadruped => 'Tirón Cuadrupedia';

  @override
  String get ex_ankle_eversion_seated_band => 'Eversión Tobillo (Sentado)';

  @override
  String get ex_ankle_mobility_writing => 'Movilidad Tobillo (Escritura)';

  @override
  String get ex_ankle_mobility_band_lunge => 'Movilidad Tobillo (Zancada)';

  @override
  String get ex_ankle_mobility_standing_dorsi_band => 'Dorsiflexión De Pie';

  @override
  String get ex_ankle_mobility_plantar_band => 'Flexión Plantar';

  @override
  String get ex_in_calf_raise => 'Elevación Pantorrilla Int';

  @override
  String get ex_e_calf_raise_ev => 'Elevación Pantorrilla Ext';

  @override
  String get ex_calf_stretch_knee_flex => 'Estiramiento Pantorrilla (Doblado)';

  @override
  String get ex_calf_raise => 'Elevación Pantorrilla';

  @override
  String get ex_heel_raise_ball => 'Elevación Talón (Bola)';

  @override
  String get ex_knee_flex_calf_raise => 'Elevación Pantorrilla Rodilla Doblada';

  @override
  String get ex_monster_walk_side => 'Caminata Monstruo Lateral';

  @override
  String get ex_monster_walk_forward => 'Caminata Monstruo Adelante';

  @override
  String get ex_monster_walk_stationary_forward => 'Caminata Monstruo Estática';

  @override
  String get ex_neck_iso_lateral => 'Iso Cuello Lateral';

  @override
  String get ex_neck_iso_extension => 'Iso Cuello Extensión';

  @override
  String get ex_neck_iso_rotation => 'Iso Cuello Rotación';

  @override
  String get ex_neck_ext_range => 'Rango Ext Cuello';

  @override
  String get ex_neck_rot_range => 'Rango Rot Cuello';

  @override
  String get ex_suboccipital_rel_finger => 'Relajación Cráneo (Dedos)';

  @override
  String get ex_suboccipital_rel_foamroller => 'Relajación Cráneo (Rodillo)';

  @override
  String get ex_scm_stretch => 'Estiramiento SCM';

  @override
  String get ex_levator_scap_stretch => 'Estiramiento Elevador Escápula';

  @override
  String get ex_upper_trap_stretch_front => 'Estiramiento Trapecio (Frente)';

  @override
  String get ex_upper_trap_stretch_side => 'Estiramiento Trapecio (Lado)';

  @override
  String get ex_mid_scalene_stretch => 'Estiramiento Escaleno Medio';

  @override
  String get ex_post_scalene_stretch => 'Estiramiento Escaleno Post';

  @override
  String get ex_ant_scalene_stretch => 'Estiramiento Escaleno Ant';

  @override
  String get ex_neck_stretch_arm_open => 'Estiramiento Cuello Brazo Abierto';

  @override
  String get ex_neck_traction_occiput => 'Tracción Cuello (Occipucio)';

  @override
  String get ex_neck_traction_chin => 'Tracción Cuello (Barbilla)';

  @override
  String get ex_mini_lunge => 'Mini Zancada';

  @override
  String get ex_forward_lunge => 'Zancada Adelante';

  @override
  String get ex_reverse_lunge => 'Zancada Atrás';

  @override
  String get ex_side_lunge => 'Zancada Lateral';

  @override
  String get ex_oblique_lunge => 'Zancada Oblicua';

  @override
  String get ex_lunge_twist_forward => 'Zancada Rotación Adelante';

  @override
  String get ex_lunge_twist_backward => 'Zancada Rotación Atrás';

  @override
  String get ex_chest_stretch_lunge => 'Estiramiento Pecho Zancada';

  @override
  String get ex_glute_max_frog_lift => 'Levantamiento Glúteo Rana';

  @override
  String get ex_prone_leg_raise => 'Levantamiento Pierna Prono';

  @override
  String get ex_glute_max_df_knee_flex_lift => 'Levantamiento Glúteo (Doblado)';

  @override
  String get ex_glute_max_df_knee_ext_lift => 'Levantamiento Glúteo (Estirado)';

  @override
  String get ex_glute_max_pf_knee_flex_lift => 'Levantamiento Glúteo (Punta)';

  @override
  String get ex_glute_max_pf_knee_ext_lift =>
      'Levantamiento Glúteo (Estirado Pta)';

  @override
  String get ex_glute_max_stand_lift => 'Levantamiento Glúteo De Pie';

  @override
  String get ex_quad_forward => 'Cuadrupedia Adelante';

  @override
  String get ex_quad_backward => 'Cuadrupedia Atrás';

  @override
  String get ex_scap_mo_quad_backward => 'Movilidad Escápula Atrás';

  @override
  String get ex_quadruped_chin => 'Barbilla Cuadrupedia';

  @override
  String get ex_quadruped_head_rot => 'Rotación Cabeza Cuadrupedia';

  @override
  String get ex_lat_stretch_quad => 'Estiramiento Dorsal (4 Patas)';

  @override
  String get ex_rhomboid_stretch_quad => 'Estiramiento Romboides';

  @override
  String get ex_cervical_retraction => 'Retracción Cervical';

  @override
  String get ex_supine_chin => 'Barbilla Acostado';

  @override
  String get ex_chin_tuck_seated => 'Barbilla Sentado';

  @override
  String get ex_chin_side_lying => 'Barbilla de Lado';

  @override
  String get ex_chin_tuck_plank => 'Barbilla Plancha';

  @override
  String get ex_supine_chin_elev => 'Elevación Barbilla Acostado';

  @override
  String get ex_supine_head_elev_chin => 'Levantamiento Cabeza Barbilla';

  @override
  String get ex_deadbug_core => 'Bicho Muerto Core';

  @override
  String get ex_ball_deadbug => 'Bicho Muerto Balón';

  @override
  String get ex_deadbug => 'Bicho Muerto';

  @override
  String get ex_bicycle_crunch => 'Abdominales Bicicleta';

  @override
  String get ex_adductor_frog_stretch => 'Estiramiento Rana';

  @override
  String get ex_adductor_backward_stretch => 'Estiramiento Aductor Atrás';

  @override
  String get ex_hip_adductor_side_plank_1 => 'Plancha Lateral Aductor 1';

  @override
  String get ex_hip_adductor_side_plank_2 => 'Plancha Lateral Aductor 2';

  @override
  String get ex_hip_adductor_side_leg_raise =>
      'Levantamiento Pierna Lateral Aductor';

  @override
  String get ex_foam_hip_adduct_frog => 'Aductor Rana Rodillo';

  @override
  String get ex_hip_flexor_stretch => 'Estiramiento Flexor Cadera';

  @override
  String get ex_foam_hip_flex_stretch => 'Estiramiento Cadera Rodillo';

  @override
  String get ex_foam_hip_rf_stretch => 'Estiramiento Cuádriceps Rodillo';

  @override
  String get ex_chest_stretch_arm_lunge => 'Estiramiento Pecho Brazo Zancada';

  @override
  String get ex_piriformis_stretch => 'Estiramiento Piriforme';

  @override
  String get ex_foam_hip_relax => 'Relajación Cadera Rodillo';

  @override
  String get ex_hamstring_stretch_figure4 => 'Estiramiento Isquios Figura 4';

  @override
  String get ex_hamstring_stretch_towel => 'Estiramiento Isquios Toalla';

  @override
  String get ex_tfl_stretch => 'Estiramiento TFL';

  @override
  String get ex_tfl_roll_release => 'Masaje TFL';

  @override
  String get ex_calf_stretch_towel => 'Estiramiento Pantorrilla Toalla';

  @override
  String get ex_calf_stretch_stairs => 'Estiramiento Pantorrilla Escaleras';

  @override
  String get ex_towel_knee_ext_hold => 'Ext Rodilla Toalla';

  @override
  String get ex_foam_knee_ext_hold => 'Ext Rodilla Rodillo';

  @override
  String get ex_sit_knee_up_down => 'Rodilla Arriba Abajo Sentado';

  @override
  String get ex_sit_knee_ext => 'Ext Rodilla Sentado';

  @override
  String get ex_sit_knee_ext_band => 'Ext Rodilla Sentado (Banda)';

  @override
  String get ex_side_leg_raise => 'Levantamiento Pierna Lateral';

  @override
  String get ex_gmed_knee_ext_leg_up => 'Levantamiento Pierna Estirada';

  @override
  String get ex_gmed_band_ext_leg_up => 'Levantamiento Pierna Estirada (Banda)';

  @override
  String get ex_gmed_band_stand => 'Glúteo Medio De Pie (Banda)';

  @override
  String get ex_rotator_ext_rot => 'Manguito Rotador Ext';

  @override
  String get ex_rotator_int_rot => 'Manguito Rotador Int';

  @override
  String get ex_rotator_90abd_ext_rot => 'Manguito Rotador 90 Ext';

  @override
  String get ex_rotator_90abd_int_rot => 'Manguito Rotador 90 Int';

  @override
  String get ex_rotator_serratus_infra => 'Manguito Serratus/Infra';

  @override
  String get ex_scap_stabil_90t => 'Estabil Escápula 90T';

  @override
  String get ex_scap_stabil_90w => 'Estabil Escápula 90W';

  @override
  String get ex_scap_stabil_ut_inhibit => 'Estabil Escápula Relax';

  @override
  String get ex_scap_stabil_ut_active => 'Estabil Escápula Activa';

  @override
  String get ex_scap_retraction => 'Retracción Escapular';

  @override
  String get ex_serratus_push_plus_elbow => 'Push Plus Codos';

  @override
  String get ex_serratus_push_plus => 'Push Plus';

  @override
  String get ex_serratus_supine_push_plus_band => 'Push Plus Acostado (Banda)';

  @override
  String get ex_serratus_supine_push_plus => 'Push Plus Acostado';

  @override
  String get ex_serratus_stand_push_plus_band => 'Push Plus De Pie (Banda)';

  @override
  String get ex_prone_ii => 'Prono II';

  @override
  String get ex_prone_t => 'Prono T';

  @override
  String get ex_prone_w => 'Prono W';

  @override
  String get ex_prone_y => 'Prono Y';

  @override
  String get ex_shoulder_mo_flex => 'Movilidad Hombro Flex';

  @override
  String get ex_shoulder_mo_abd => 'Movilidad Hombro Abd';

  @override
  String get ex_shoulder_mo_ir => 'Movilidad Hombro Rot Int';

  @override
  String get ex_shoulder_mo_ext => 'Movilidad Hombro Ext';

  @override
  String get ex_walking_in_place => 'Marcha en Sitio';

  @override
  String get ex_jump_in_place => 'Salto en Sitio';

  @override
  String get ex_jump_front_arm => 'Salto Brazos Frente';

  @override
  String get ex_slow_burpee => 'Burpee Lento';

  @override
  String get ex_fly_jack => 'Fly Jack';

  @override
  String get ex_mountain_climber => 'Escalador';

  @override
  String get ex_high_knee_jack => 'Rodillas Altas Jack';

  @override
  String get ex_fast_feet => 'Pies Rápidos';

  @override
  String get ex_jumping_jack => 'Saltos de Tijera (Jumping Jack)';

  @override
  String get ex_plank_leg_lift => 'Plancha Levantamiento Pierna';

  @override
  String get ex_plank_full => 'Plancha Completa';

  @override
  String get ex_lunge_jack => 'Zancada con Salto';

  @override
  String get ex_skater_hops => 'Saltos Patinador';

  @override
  String get ex_trunk_kick => 'Patada Tronco';

  @override
  String get ex_stance_jack => 'Stance Jack';

  @override
  String get ex_torso_twist => 'Torsión Torso';

  @override
  String get ex_torso_stretch => 'Estiramiento Torso';

  @override
  String get ex_hip_stretch => 'Estiramiento Cadera';

  @override
  String get ex_hamstring_stretch => 'Estiramiento Isquios';

  @override
  String get ex_neck_stretch => 'Estiramiento Cuello';

  @override
  String get ex_golf_lunge_trunk_rot => 'Golf Zancada Rot Tronco';

  @override
  String get ex_golf_band_trunk_rot => 'Golf Banda Rot Tronco';

  @override
  String get ex_golf_holding_band_trunk_rot => 'Golf Agarre Rot Tronco';

  @override
  String get ex_golf_swing => 'Swing Golf';

  @override
  String get ex_golf_fwd_move_trunk_rot => 'Golf Mov Adelante Rot';

  @override
  String get ex_golf_fwd_move_swing => 'Golf Mov Adelante Swing';

  @override
  String get ex_golf_side_move_trunk_rot => 'Golf Mov Lateral Rot';

  @override
  String get ex_golf_static_trunk_rot => 'Golf Rot Tronco Estática';

  @override
  String get ex_golf_trunk_rot_stabil => 'Golf Estabil Rot Tronco';

  @override
  String get ex_golf_trunk_stabil => 'Golf Estabil Tronco';

  @override
  String get ex_golf_foam_trunk_rot => 'Golf Rot Tronco Rodillo';

  @override
  String get ex_supine_head_rot => 'Rotación Cabeza Acostado';

  @override
  String get ex_supine_ele_chin_rot => 'Rot Barbilla Elevada Acostado';

  @override
  String get ex_vmo_strengthen => 'Fortalecimiento Vasto Interno';

  @override
  String get ex_ankle_mobility_seated_dorsi_band =>
      'Dorsiflexión Sentado (Banda)';

  @override
  String get ex_foam_hip_circle => 'Círculo Cadera (Rodillo)';

  @override
  String get ex_foam_hip_one_circle => 'Círculo 1 Pierna (Rodillo)';

  @override
  String get ex_heel_goblet_squat => 'Sentadilla Talones Elevados';

  @override
  String get ex_calf_stretch_band_pull => 'Estiramiento Pantorrilla (Banda)';

  @override
  String get ex_band_foot_rock_paper_scissors_alt => 'PPT Pie Alterno (Banda)';

  @override
  String get ex_hamstring_stand_knee_flex => 'Isquios De Pie Rodilla Doblada';

  @override
  String get ex_hamstring_prone_knee_flex => 'Isquios Prono Rodilla Doblada';

  @override
  String get ex_rest_cardio_running => 'Descanso Cardio (Correr)';

  @override
  String get ex_jump_soft_landing => 'Salto Aterrizaje Suave';

  @override
  String get ex_ces => 'Ejercicios Recomendados Cuello Plano';

  @override
  String get ex_cfs => 'Ejercicios Recomendados Cabeza Adelantada';

  @override
  String get ex_tes => 'Ejercicios Recomendados Espalda Plana';

  @override
  String get ex_tfs => 'Ejercicios Recomendados Joroba';

  @override
  String get ex_les => 'Ejercicios Recomendados Espalda Arqueada';

  @override
  String get ex_lfs => 'Ejercicios Recomendados Espalda Plana (Lumb)';

  @override
  String get ex_pat => 'Ejercicios Pelvis Adelante';

  @override
  String get ex_ppt => 'Ejercicios Pelvis Atrás';

  @override
  String get ex_hadds => 'Ejercicios Aducción Cadera';

  @override
  String get ex_habds => 'Ejercicios Abducción Cadera';

  @override
  String get ex_kval => 'Ejercicios Rodillas en X';

  @override
  String get ex_kvar => 'Ejercicios Piernas en O';

  @override
  String get ex_ps => 'Ejercicios Pie Plano';

  @override
  String get ex_ss => 'Ejercicios Pie Cavo';

  @override
  String get dateLabel => 'Fecha';

  @override
  String get value => 'Valor';

  @override
  String get diagnosisName => 'Nombre Análisis';

  @override
  String get pdfGenerating => 'Generando Informe PDF...';

  @override
  String get viewCustomExercise => 'Ver Ejercicios Recomendados';

  @override
  String get m_biceps_femoris_short => 'Bíceps femoral (cabeza corta)';

  @override
  String get m_tfl => 'TFL (Tensor fascia lata)';

  @override
  String get m_lat_gastrocnemius => 'Gastrocnemio lateral';

  @override
  String get m_soleus => 'Sóleo';

  @override
  String get m_gluteus_med_max => 'Glúteo medio/mayor';

  @override
  String get m_medial_hamstring => 'Isquiotibial medial';

  @override
  String get m_gracilis => 'Grácil';

  @override
  String get m_sartorius => 'Sartorio';

  @override
  String get m_popliteus => 'Poplíteo';

  @override
  String get m_biceps_femoris => 'Bíceps femoral';

  @override
  String get m_peroneal => 'Peroneos';

  @override
  String get m_gluteus_medius => 'Glúteo medio';

  @override
  String get m_tibialis_ant_post => 'Tibial anterior/posterior';

  @override
  String get m_adductor => 'Aductores';

  @override
  String get m_vastus_lateralis => 'Vasto lateral';

  @override
  String get m_gluteus_maximus => 'Glúteo mayor';

  @override
  String get m_vmo => 'VMO (Vasto medial oblicuo)';

  @override
  String get m_gluteus_minimus => 'Glúteo menor';

  @override
  String get m_piriformis => 'Piriforme';

  @override
  String get m_rectus_abdominis => 'Recto abdominal';

  @override
  String get m_ext_oblique => 'Oblicuo externo';

  @override
  String get m_hip_flexor => 'Flexores cadera';

  @override
  String get m_gastrocnemius => 'Gastrocnemio';

  @override
  String get m_core_stabilizers => 'Estabilizadores profundos';

  @override
  String get m_erector_spinae => 'Erectores espinales';

  @override
  String get m_hamstrings => 'Isquiotibiales';

  @override
  String get m_latissimus_dorsi => 'Dorsal ancho';

  @override
  String get m_teres_major => 'Redondo mayor';

  @override
  String get m_pectoralis => 'Pectorales';

  @override
  String get m_mid_low_trapezius => 'Trapecio Medio/Inferior';

  @override
  String get m_rhomboids => 'Romboides';

  @override
  String get m_rotator_cuff => 'Manguito rotador';

  @override
  String get m_ant_tibialis => 'Tibial anterior';

  @override
  String get ex_golf_xfactor => 'Ejercicio Factor X';

  @override
  String get ex_golf_thoracic => 'Movilidad Torácica (Giro)';

  @override
  String get ex_golf_pelvic => 'Ejercicio Rotación Pélvica';

  @override
  String get ex_golf_sway => 'Corrección Desplazamiento/Deslizamiento';

  @override
  String get ex_golf_spine => 'Mantenimiento Ángulo Columna';

  @override
  String get ex_golf_head => 'Estabilización Cabeza/Cuello';

  @override
  String get ex_golf_lower => 'Estabilización Tren Inferior';

  @override
  String get golfExcellentSwing => '¡Swing Excelente!';

  @override
  String get golfPhaseFollowThroughShort => 'Follow\nThrough';

  @override
  String get golfPhaseTakeawayShort => 'Take\nAway';

  @override
  String get golfPhaseBackswingShort => 'Back\nSwing';

  @override
  String get golfPhaseDownswingShort => 'Down\nSwing';

  @override
  String get premiumRequired => 'Premium Requerido';

  @override
  String get premiumContentDesc =>
      'Se requiere suscripción para usar esta función.';

  @override
  String get subscribeNow => 'Suscribirse para desbloquear todo';

  @override
  String get restorePurchase => 'Restaurar compra';

  @override
  String get subscriptionActive => 'Eres usuario Premium.';

  @override
  String get lockedFeature => 'Bloqueado';

  @override
  String get diyExerciseCreationTitle => 'Crear Ejercicio DIY';

  @override
  String get exerciseTitleLabel => 'Título del Ejercicio';

  @override
  String get exerciseTitleHint => 'Introduce título';

  @override
  String get exerciseDescriptionLabel => 'Descripción (Guía de Voz)';

  @override
  String get exerciseDescriptionHint =>
      'Texto leído durante el ejercicio.\nEj: Mantén la espalda recta y baja lento.';

  @override
  String get editExerciseTitle => 'Editar Ejercicio';

  @override
  String get youtubeLinkLabel => 'Enlace YouTube (Opcional)';

  @override
  String get loadButton => 'Cargar';

  @override
  String get sttUnavailable => 'Reconocimiento de voz no disponible.';

  @override
  String get sttPermissionError => 'Error permiso de voz.';

  @override
  String get voiceInputTooltip => 'Entrada de Voz';

  @override
  String get invalidYoutubeUrl => 'Enlace YouTube inválido.';

  @override
  String get diyInputError =>
      'Por favor introduce un título y selecciona un video.';

  @override
  String get diyDefaultDescription => 'Descripción personalizada';

  @override
  String get selectVideoPrompt => 'Toca la pantalla para seleccionar un video';

  @override
  String get checkResult => 'Ver Resultado';

  @override
  String get retake => 'Reintentar';

  @override
  String get photocomplete => 'Completado';

  @override
  String get levelAligned => 'Nivel Alineado';

  @override
  String get levelNotAligned => 'Nivel No Alineado';

  @override
  String get heightLabel => 'Altura';

  @override
  String get editLandmarks => 'Editar Puntos';

  @override
  String get landmarkEditInstructions =>
      'Arrastra Punto/Texto para ajustar.\nUsa D-Pad para mover/zoom.';

  @override
  String get selectAnalysisMode => 'Modo de Análisis';

  @override
  String get analysisModeDesc => 'Elige entre Corrección o Análisis Rápido.';

  @override
  String get quickAnalysis => 'Análisis Rápido';

  @override
  String get redDotCorrection => 'Corrección Puntos Rojos';

  @override
  String get noPoseDetected => 'No se detectó postura.';

  @override
  String get videoCameraAnalysisError => 'Error análisis video';

  @override
  String get filterEye => 'Ojo';

  @override
  String get filterNose => 'Nariz';

  @override
  String get filterMouth => 'Boca';

  @override
  String get filterEar => 'Oreja';

  @override
  String get filterFinger => 'Dedos';

  @override
  String get filterUpperBody => 'Parte Superior';

  @override
  String get filterLowerBody => 'Parte Inferior';

  @override
  String get filterLeft => 'Izquierda';

  @override
  String get filterRight => 'Derecha';

  @override
  String get asymmetry => 'Asimetría';

  @override
  String get isHigher => 'está más alto';

  @override
  String get savedToGallery => 'Guardado en galería';

  @override
  String get descMildCFS =>
      'La cabeza está ligeramente adelantada, empezando a tensar el cuello. Se necesitan buenos hábitos y estiramientos.';

  @override
  String get mild => 'Leve';

  @override
  String get levelNotAlignedGallerySkip =>
      'La imagen no se guardó porque no estaba nivelada.';

  @override
  String get psisDescription => 'EIPS (Espina Ilíaca Postero-Superior)';

  @override
  String get asisDescription => 'EIAS (Espina Ilíaca Antero-Superior)';

  @override
  String get addPelvisPoint => 'Añadir Punto Pelvis';

  @override
  String touchLocationMessage(Object point) {
    return 'Toca la ubicación de $point.';
  }

  @override
  String pointSetMessage(Object point) {
    return '$point establecido.';
  }

  @override
  String touchScreenMessage(Object point) {
    return 'Toca la ubicación $point en la pantalla.';
  }

  @override
  String get officialYoutube => 'YouTube Oficial HPE';

  @override
  String get privacyPolicy => 'Política de Privacidad';

  @override
  String get termsConditions => 'Términos y Condiciones';

  @override
  String get instructionPrecaution7 =>
      '7. Precaución: NO pulses recortar durante el ajuste de puntos. Las posiciones pueden cambiar.';

  @override
  String get actionConfirmStart => 'Confirmar e Iniciar';

  @override
  String get actionDoNotShowAgain => 'No mostrar de nuevo';

  @override
  String get postureTypeTitle => 'Tipo de Postura Corporal (Lateral)';

  @override
  String get typeSwayBack => 'Postura Sway-Back (Espalda Inclinada)';

  @override
  String get typeFlatBack => 'Postura de Espalda Plana';

  @override
  String get typeKyphosisLordosis => 'Postura Joroba-Arqueada';

  @override
  String get typeMilitary => 'Postura Militar';

  @override
  String get typeNormal => 'Alineación Lateral Normal';

  @override
  String get descSwayBack =>
      'La pelvis se desplaza hacia adelante respecto a los pies, con lumbares planas y espalda alta redonda.';

  @override
  String get descFlatBack =>
      'Pérdida de la curva lumbar natural (espalda baja plana). Capacidad de absorción de impactos reducida.';

  @override
  String get descKyphosisLordosis =>
      'Curvas exageradas tanto en la parte superior (Joroba) como en la inferior (Arqueada).';

  @override
  String get descMilitary =>
      'Pecho elevado y columna lumbar hiperextendida. Alta tensión muscular en la espalda baja.';

  @override
  String get upperBack => 'Espalda Alta';

  @override
  String get waist => 'Cintura';

  @override
  String get analysisStandards => 'Estándares de Análisis';

  @override
  String get staticAnalysis => 'Postura Estática';

  @override
  String get squatAnalysis => 'Sentadilla sobre Cabeza';

  @override
  String get specialAnalysis => 'Análisis Especial';

  @override
  String get standardItem => 'Ítem';

  @override
  String get standardCriteria => 'Criterios';

  @override
  String get standardCondition => 'Condición/Resultado';

  @override
  String get swayRatio => 'Ratio de Oscilación';

  @override
  String get newVersionAvailable => 'Nueva versión disponible';

  @override
  String get updateRequiredMessage =>
      'Para garantizar un mejor servicio,\npor favor actualiza a la última versión.';

  @override
  String get goToStore => 'Ir a Google Play Store';

  @override
  String get tkaNormalTitle => 'Espalda Redonda (Torácica)';

  @override
  String get llaNormalTitle => 'Espalda Arqueada (Lumbar)';

  @override
  String get ptaNormalTitle => 'Inclinación Pélvica';

  @override
  String get kneeAlignmentTitle => 'Alineación de Rodillas';

  @override
  String get ohsaHipFlexionDepth => 'Profundidad de Sentadilla';

  @override
  String get ohsaDepthInsufficient => 'Profundidad Insuficiente';

  @override
  String get ohsaDorsiflexionLeft => 'Dorsiflexión Tobillo Izq';

  @override
  String get ohsaDorsiflexionRight => 'Dorsiflexión Tobillo Der';

  @override
  String get ohsaDorsiflexionNormal => 'Más de 15°';

  @override
  String get ohsaMobilityLacking => 'Movilidad Limitada';

  @override
  String get ohsaKneeAlignmentLeft => 'Alineación Rodilla Izq (frente)';

  @override
  String get ohsaKneeAlignmentRight => 'Alineación Rodilla Der (frente)';

  @override
  String get ohsaTorsoTibiaDiff => 'Dif Paralela Torso-Tibia';

  @override
  String get ohsaTorsoExcessiveLean => 'Inclinación Frontal Excesiva';

  @override
  String get ohsaWeightShift => 'Cambio de Peso Asimétrico';

  @override
  String get ohsaWeightShiftLeft => 'Desplazamiento a la Izquierda';

  @override
  String get ohsaWeightShiftRight => 'Desplazamiento a la Derecha';

  @override
  String get ohsaShoulderFlexion => 'Ángulo de Flexión de Hombro';

  @override
  String get ohsaArmsFallForward => 'Brazos Caen Adelante';

  @override
  String get under10Degrees => 'Menos de 5°';

  @override
  String get ohsaDetailedMetrics => 'Métricas Detalladas (OHSA)';

  @override
  String get statusNotMeasurable => 'N/A';

  @override
  String get desktopServerConnected => 'Servidor conectado';

  @override
  String get desktopServerDisconnected => 'Servidor no conectado';

  @override
  String get desktopServerOn => 'Servidor encendido';

  @override
  String get desktopServerOff => 'Servidor apagado';

  @override
  String get desktopServerGuide =>
      'Ejecutar: cd server && uvicorn main:app --host 127.0.0.1 --port 8001';

  @override
  String get desktopLoadFileHint =>
      'Haga clic en el botón del panel derecho para cargar un archivo';

  @override
  String get desktopAnalyzing => 'Analizando...';

  @override
  String get desktopAngleMeasurements => 'Mediciones de ángulos';

  @override
  String get desktopViewType => 'Tipo de vista';

  @override
  String get desktopFront => 'Frontal';

  @override
  String get desktopAngle => 'Ángulo';

  @override
  String get desktopValue => 'Valor';

  @override
  String get desktopHowToUse => 'Cómo usar';

  @override
  String get desktopHowToUseStep1 =>
      '1. Seleccione un archivo de imagen (panel derecho)';

  @override
  String get desktopHowToUseStep2 =>
      '2. Haga clic en \'Iniciar análisis\' para detectar la pose';

  @override
  String get desktopHowToUseStep3 =>
      '3. Arrastre los puntos de referencia para corregir posiciones';

  @override
  String get desktopHowToUseStep4 =>
      '4. Los ángulos se recalculan en tiempo real';

  @override
  String get ok => 'OK';

  @override
  String get keyframeGenerationFailed => 'Keyframe Generation Warning';

  @override
  String get keyframeGenerationFailedMessage =>
      'Some keyframe images could not be generated properly.';

  @override
  String get licenseLoginButton => 'Iniciar sesión';

  @override
  String get licenseSignupButton => 'Registrarse';

  @override
  String get licenseName => 'Nombre';

  @override
  String get licenseEmail => 'Correo electrónico';

  @override
  String get licensePassword => 'Contraseña';

  @override
  String get licenseConfirmPassword => 'Confirmar contraseña';

  @override
  String get licenseNameRequired => 'Por favor, ingrese su nombre.';

  @override
  String get licenseEmailRequired => 'Por favor, ingrese su correo.';

  @override
  String get licenseEmailInvalid => 'Por favor, ingrese un correo válido.';

  @override
  String get licensePasswordRequired => 'Por favor, ingrese su contraseña.';

  @override
  String get licensePasswordTooShort =>
      'La contraseña debe tener al menos 6 caracteres.';

  @override
  String get licensePasswordMismatch => 'Las contraseñas no coinciden.';

  @override
  String get licenseNoAccount => '¿No tiene cuenta?';

  @override
  String get licenseHasAccount => '¿Ya tiene cuenta?';

  @override
  String get licenseForgotPassword => '¿Olvidó su contraseña?';

  @override
  String get licenseResetDescription =>
      'Ingrese su correo y le enviaremos un enlace para restablecer su contraseña.';

  @override
  String get licenseResetButton => 'Enviar enlace';

  @override
  String get licenseResetSent => 'Se ha enviado el correo de restablecimiento.';

  @override
  String get licenseInvalidCredentials => 'Correo o contraseña incorrectos.';

  @override
  String get licenseEmailExists => 'Este correo ya está registrado.';

  @override
  String get licenseNetworkError => 'Por favor, verifique su conexión de red.';

  @override
  String get licenseAccountDisabled =>
      'Cuenta desactivada. Contacte al soporte.';

  @override
  String get licenseServerError => 'Error del servidor. Intente más tarde.';

  @override
  String get licenseUnknownError => 'Ocurrió un error desconocido.';

  @override
  String get licenseTrialActive => 'Prueba gratuita';

  @override
  String get licenseActive => 'Licencia activa';

  @override
  String get licenseDaysLeft => ' días restantes';

  @override
  String get licensePlan => 'Plan';

  @override
  String get licenseManage => 'Gestionar suscripción';

  @override
  String get licenseLogout => 'Cerrar sesión';

  @override
  String get licenseLogoutConfirm =>
      '¿Está seguro de cerrar sesión? Deberá iniciar sesión nuevamente para usar la aplicación.';
}
