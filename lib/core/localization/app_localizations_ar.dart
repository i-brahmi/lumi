// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'LUMI';

  @override
  String get launchTagline => 'رفيقك لراحة طفلك وعافيته';

  @override
  String get welcomeTitle => 'رفيقك في رعاية عافية طفلك';

  @override
  String get welcomeSubtitle => 'تابع صحته بسهولة وشاهده ينمو بسعادة.';

  @override
  String get welcomeCaption => 'مزيد من راحة البال.';

  @override
  String get welcomeGetStarted => 'ابدأ الآن';

  @override
  String get tourAppBarTitle => 'البداية';

  @override
  String get tourTitle => 'اكتشف ميزاتنا';

  @override
  String get tourHint => 'حرّك العجلة أو اضغط على إحدى الميزات.';

  @override
  String get featureDetectionTitle => 'الكشف';

  @override
  String get featureDetectionDescription =>
      'شاهد الإشارات التي يلتقطها لومي أثناء استخدام طفلك للّهاية.';

  @override
  String get featureAnalysisTitle => 'التحليل';

  @override
  String get featureAnalysisDescription => 'راجع النشاط المسجّل في مكان واحد.';

  @override
  String get featureStatisticsTitle => 'الإحصائيات';

  @override
  String get featureStatisticsDescription =>
      'تابع تغيّرات نشاط طفلك مع مرور الوقت.';

  @override
  String get featureAdviceTitle => 'النصائح';

  @override
  String get featureAdviceDescription => 'اطّلع على سياق لما تراه في لومي.';

  @override
  String get tourContinue => 'متابعة';

  @override
  String get tourSkip => 'تخطي الجولة';

  @override
  String get tourFinish => 'إنهاء الجولة';

  @override
  String get deviceSetupTitle => 'إعداد الجهاز';

  @override
  String get cancel => 'إلغاء';

  @override
  String get readyTitle => 'أنت جاهز لاستخدام التطبيق';

  @override
  String get readySubtitle => 'اربط جهاز لومي للبدء.';

  @override
  String get readyIllustrationCaption => 'تعرّف على لهاية لومي.';

  @override
  String get readyConnectDevice => 'الاتصال بالجهاز';

  @override
  String get readySetUpLater => 'الإعداد لاحقًا';

  @override
  String get selectDeviceTitle => 'اختر جهازك';

  @override
  String get selectDeviceSubtitle =>
      'تأكد من أن جهاز لومي قيد التشغيل وقريب منك.';

  @override
  String get deviceDefaultName => 'جهاز لومي';

  @override
  String get deviceAvailableToConnect => 'متاح للاتصال';

  @override
  String get selectDeviceHint => 'لا ترى جهازك؟ تأكد من تشغيل البلوتوث.';

  @override
  String get selectDeviceSearchAgain => 'البحث مرة أخرى';

  @override
  String get connectingTitle => 'جارٍ الاتصال';

  @override
  String get connectingSubtitle => 'أبقِ جهاز لومي قريبًا من هاتفك.';

  @override
  String get connectingPairingTitle => 'جارٍ الإقران مع لومي';

  @override
  String get connectingPairingHint => 'قد يستغرق هذا بعض الوقت.';

  @override
  String get connectingCancelSetup => 'إلغاء الإعداد';

  @override
  String get successTitle => 'تم الإعداد بنجاح!';

  @override
  String get successSubtitle => 'تم ربط جهاز لومي.';

  @override
  String get successOpenLumi => 'افتح لومي';

  @override
  String get failedTitle => 'فشل الاتصال';

  @override
  String get failedSubtitle =>
      'تأكد من تشغيل البلوتوث وجهاز لومي وأنه قريب منك، ثم حاول مرة أخرى.';

  @override
  String get failedTryAgain => 'حاول مرة أخرى';

  @override
  String get failedChooseDifferent => 'اختر جهازًا آخر';

  @override
  String get cancelSheetTitle => 'هل تريد إلغاء إعداد الجهاز؟';

  @override
  String get cancelSheetMessage =>
      'لن يتم إقران جهازك. يمكنك إعداده لاحقًا من الصفحة الرئيسية.';

  @override
  String get cancelSheetKeep => 'متابعة الإعداد';

  @override
  String get cancelSheetEnd => 'إنهاء الإعداد';

  @override
  String get scanSearching => 'جارٍ البحث عن الأجهزة القريبة…';

  @override
  String get scanNoDevices =>
      'لم يتم العثور على أي جهاز. اقترب أكثر ثم اضغط على البحث مرة أخرى.';

  @override
  String get scanPermissionTitle => 'مطلوب الوصول إلى البلوتوث';

  @override
  String get scanPermissionMessage =>
      'اسمح بالوصول إلى البلوتوث ليتمكن لومي من العثور على جهازك.';

  @override
  String get scanPermissionGrant => 'السماح بالوصول';

  @override
  String get scanOpenSettings => 'فتح الإعدادات';

  @override
  String get scanBluetoothOffTitle => 'البلوتوث متوقف';

  @override
  String get scanBluetoothOffMessage =>
      'شغّل البلوتوث للعثور على جهازك. سنعيد البحث تلقائيًا.';

  @override
  String get scanLocationOffTitle => 'الموقع متوقف';

  @override
  String get scanLocationOffMessage =>
      'يحتاج هاتفك إلى تشغيل الموقع للعثور على أجهزة البلوتوث القريبة. سنعيد البحث تلقائيًا.';

  @override
  String get scanUnsupportedMessage =>
      'هذا الهاتف لا يدعم البلوتوث منخفض الطاقة الذي يحتاجه لومي للاتصال.';

  @override
  String get scanErrorTitle => 'تعذّر البحث عن الأجهزة';

  @override
  String get scanErrorMessage =>
      'حدث خطأ أثناء البحث. اضغط على البحث مرة أخرى للمحاولة.';

  @override
  String get deviceSetup => 'إعداد الجهاز';

  @override
  String get home => 'الرئيسية';

  @override
  String get homeSubtitle => 'قم بإعداد جهاز Lumi لبدء المراقبة';

  @override
  String get homeSessionSubtitle => 'عرض أحدث جلسة للمراقبة';

  @override
  String get setUpLaterTitle => 'الإعداد لاحقًا';

  @override
  String get setUpLaterDescription =>
      'لم يتم ربط أي جهاز. يمكنك استكمال الإعداد من الصفحة الرئيسية متى أردت.';

  @override
  String get goToHome => 'الذهاب إلى الرئيسية';

  @override
  String get restartSetup => 'إعادة بدء الإعداد';

  @override
  String get connectDevice => 'ربط الجهاز';

  @override
  String get connectDeviceDescription => 'قم بربط جهاز للبدء.';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navDetection => 'الاكتشاف';

  @override
  String get navAnalysis => 'التحليل';

  @override
  String get navStatistics => 'الإحصائيات';

  @override
  String get navAdvice => 'النصائح';

  @override
  String get detectionSubtitle => 'راجع الإشارات التي يكتشفها جهاز Lumi.';

  @override
  String get noDetections => 'لا توجد اكتشافات بعد';

  @override
  String get noDetectionsDescription =>
      'سيظهر النشاط المكتشف هنا بمجرد ربط جهازك.';

  @override
  String get analysisSubtitle => 'ألقِ نظرة أقرب على نشاط طفلك.';

  @override
  String get noAnalysis => 'لا يوجد تحليل بعد';

  @override
  String get noAnalysisDescription =>
      'لا توجد بيانات للتحليل حتى يسجل جهاز Lumi النشاط.';

  @override
  String get statisticsSubtitle => 'تابع التغييرات في نشاط طفلك بمرور الوقت.';

  @override
  String get noStatistics => 'لا توجد إحصائيات بعد';

  @override
  String get noStatisticsDescription =>
      'ستظهر الاتجاهات هنا بعد أن يسجل جهازك المتصل النشاط.';

  @override
  String get adviceSubtitle => 'احصل على إرشادات بناءً على نشاط طفلك.';

  @override
  String get noInsights => 'لا توجد معلومات بعد';

  @override
  String get noInsightsDescription =>
      'اربط جهاز Lumi للحصول على إرشادات بناءً على النشاط المسجل.';

  @override
  String get latestSession => 'أحدث جلسة';

  @override
  String get defaultSessionTime => 'اليوم · 03:16 صباحًا';

  @override
  String get defaultSessionDuration => 'تم تسجيل 12 دقيقة';

  @override
  String get exploreSession => 'استكشف الجلسة';

  @override
  String get measurements => 'القياسات';

  @override
  String get bodySignals => 'إشارات الجسم';

  @override
  String get bodySignalsDescription =>
      'درجة الحرارة ومعدل ضربات القلب وأنماط التنفس';

  @override
  String get feeding => 'التغذية';

  @override
  String get feedingDescription => 'تتبع جلسات التغذية';

  @override
  String get sampleResults => 'نتائج العينات';

  @override
  String get sampleResultsDescription => 'عرض نتائج التحاليل المخبرية';
}
