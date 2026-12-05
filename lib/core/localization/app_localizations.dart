import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'localization/app_localizations.dart';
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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'LUMI'**
  String get appName;

  /// No description provided for @launchTagline.
  ///
  /// In en, this message translates to:
  /// **'Your baby\'s well-being companion'**
  String get launchTagline;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Your companion to your baby\'s well-being'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Easily monitor their health and watch them grow happily.'**
  String get welcomeSubtitle;

  /// No description provided for @welcomeCaption.
  ///
  /// In en, this message translates to:
  /// **'A little more peace of mind.'**
  String get welcomeCaption;

  /// No description provided for @welcomeGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get welcomeGetStarted;

  /// No description provided for @tourAppBarTitle.
  ///
  /// In en, this message translates to:
  /// **'Getting started'**
  String get tourAppBarTitle;

  /// No description provided for @tourTitle.
  ///
  /// In en, this message translates to:
  /// **'Discover our features'**
  String get tourTitle;

  /// No description provided for @tourHint.
  ///
  /// In en, this message translates to:
  /// **'Drag the wheel or tap a feature.'**
  String get tourHint;

  /// No description provided for @featureDetectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Detection'**
  String get featureDetectionTitle;

  /// No description provided for @featureDetectionDescription.
  ///
  /// In en, this message translates to:
  /// **'See the signals Lumi captures while your baby uses the pacifier.'**
  String get featureDetectionDescription;

  /// No description provided for @featureAnalysisTitle.
  ///
  /// In en, this message translates to:
  /// **'Analysis'**
  String get featureAnalysisTitle;

  /// No description provided for @featureAnalysisDescription.
  ///
  /// In en, this message translates to:
  /// **'Review recorded activity in one place.'**
  String get featureAnalysisDescription;

  /// No description provided for @featureStatisticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get featureStatisticsTitle;

  /// No description provided for @featureStatisticsDescription.
  ///
  /// In en, this message translates to:
  /// **'Follow changes in your baby\'s activity over time.'**
  String get featureStatisticsDescription;

  /// No description provided for @featureAdviceTitle.
  ///
  /// In en, this message translates to:
  /// **'Advice'**
  String get featureAdviceTitle;

  /// No description provided for @featureAdviceDescription.
  ///
  /// In en, this message translates to:
  /// **'Find context for what you see in Lumi.'**
  String get featureAdviceDescription;

  /// No description provided for @tourContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get tourContinue;

  /// No description provided for @tourSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip tour'**
  String get tourSkip;

  /// No description provided for @tourFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish tour'**
  String get tourFinish;

  /// No description provided for @deviceSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Device setup'**
  String get deviceSetupTitle;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @readyTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re ready to use the app'**
  String get readyTitle;

  /// No description provided for @readySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Connect your Lumi device to get started.'**
  String get readySubtitle;

  /// No description provided for @readyIllustrationCaption.
  ///
  /// In en, this message translates to:
  /// **'Meet your Lumi pacifier.'**
  String get readyIllustrationCaption;

  /// No description provided for @readyConnectDevice.
  ///
  /// In en, this message translates to:
  /// **'Connect to device'**
  String get readyConnectDevice;

  /// No description provided for @readySetUpLater.
  ///
  /// In en, this message translates to:
  /// **'Set up later'**
  String get readySetUpLater;

  /// No description provided for @selectDeviceTitle.
  ///
  /// In en, this message translates to:
  /// **'Select your device'**
  String get selectDeviceTitle;

  /// No description provided for @selectDeviceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Make sure your Lumi device is on and nearby.'**
  String get selectDeviceSubtitle;

  /// No description provided for @deviceDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Lumi device'**
  String get deviceDefaultName;

  /// No description provided for @deviceAvailableToConnect.
  ///
  /// In en, this message translates to:
  /// **'Available to connect'**
  String get deviceAvailableToConnect;

  /// No description provided for @selectDeviceHint.
  ///
  /// In en, this message translates to:
  /// **'Don\'t see your device? Check that Bluetooth is on.'**
  String get selectDeviceHint;

  /// No description provided for @selectDeviceSearchAgain.
  ///
  /// In en, this message translates to:
  /// **'Search again'**
  String get selectDeviceSearchAgain;

  /// No description provided for @connectingTitle.
  ///
  /// In en, this message translates to:
  /// **'Connecting'**
  String get connectingTitle;

  /// No description provided for @connectingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep your Lumi device close to your phone.'**
  String get connectingSubtitle;

  /// No description provided for @connectingPairingTitle.
  ///
  /// In en, this message translates to:
  /// **'Pairing with Lumi'**
  String get connectingPairingTitle;

  /// No description provided for @connectingPairingHint.
  ///
  /// In en, this message translates to:
  /// **'This may take a moment.'**
  String get connectingPairingHint;

  /// No description provided for @connectingCancelSetup.
  ///
  /// In en, this message translates to:
  /// **'Cancel setup'**
  String get connectingCancelSetup;

  /// No description provided for @successTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re all set up!'**
  String get successTitle;

  /// No description provided for @successSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your Lumi device is connected.'**
  String get successSubtitle;

  /// No description provided for @successOpenLumi.
  ///
  /// In en, this message translates to:
  /// **'Open Lumi'**
  String get successOpenLumi;

  /// No description provided for @failedTitle.
  ///
  /// In en, this message translates to:
  /// **'Connection failed'**
  String get failedTitle;

  /// No description provided for @failedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check that Bluetooth is on and your Lumi device is powered on and nearby, then try again.'**
  String get failedSubtitle;

  /// No description provided for @failedTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get failedTryAgain;

  /// No description provided for @failedChooseDifferent.
  ///
  /// In en, this message translates to:
  /// **'Choose a different device'**
  String get failedChooseDifferent;

  /// No description provided for @cancelSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel device setup?'**
  String get cancelSheetTitle;

  /// No description provided for @cancelSheetMessage.
  ///
  /// In en, this message translates to:
  /// **'Your device won\'t be paired. You can set it up later from Home.'**
  String get cancelSheetMessage;

  /// No description provided for @cancelSheetKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep setting up'**
  String get cancelSheetKeep;

  /// No description provided for @cancelSheetEnd.
  ///
  /// In en, this message translates to:
  /// **'End setup'**
  String get cancelSheetEnd;

  /// No description provided for @scanSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching for nearby devices…'**
  String get scanSearching;

  /// No description provided for @scanNoDevices.
  ///
  /// In en, this message translates to:
  /// **'No devices found. Move closer and tap Search again.'**
  String get scanNoDevices;

  /// No description provided for @scanPermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth access needed'**
  String get scanPermissionTitle;

  /// No description provided for @scanPermissionMessage.
  ///
  /// In en, this message translates to:
  /// **'Allow Bluetooth access so Lumi can find your device.'**
  String get scanPermissionMessage;

  /// No description provided for @scanPermissionGrant.
  ///
  /// In en, this message translates to:
  /// **'Allow access'**
  String get scanPermissionGrant;

  /// No description provided for @scanOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get scanOpenSettings;

  /// No description provided for @scanBluetoothOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is off'**
  String get scanBluetoothOffTitle;

  /// No description provided for @scanBluetoothOffMessage.
  ///
  /// In en, this message translates to:
  /// **'Turn on Bluetooth to find your device. We\'ll search again automatically.'**
  String get scanBluetoothOffMessage;

  /// No description provided for @scanLocationOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Location is off'**
  String get scanLocationOffTitle;

  /// No description provided for @scanLocationOffMessage.
  ///
  /// In en, this message translates to:
  /// **'Your phone needs location turned on to find nearby Bluetooth devices. We\'ll search again automatically.'**
  String get scanLocationOffMessage;

  /// No description provided for @scanUnsupportedMessage.
  ///
  /// In en, this message translates to:
  /// **'This phone doesn\'t support Bluetooth Low Energy, which Lumi needs to connect.'**
  String get scanUnsupportedMessage;

  /// No description provided for @scanErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t search for devices'**
  String get scanErrorTitle;

  /// No description provided for @scanErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while searching. Tap Search again to retry.'**
  String get scanErrorMessage;

  /// No description provided for @deviceSetup.
  ///
  /// In en, this message translates to:
  /// **'Device setup'**
  String get deviceSetup;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set up your Lumi device to start monitoring'**
  String get homeSubtitle;

  /// No description provided for @homeSessionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A view of the latest pacifier session'**
  String get homeSessionSubtitle;

  /// No description provided for @setUpLaterTitle.
  ///
  /// In en, this message translates to:
  /// **'Set up later'**
  String get setUpLaterTitle;

  /// No description provided for @setUpLaterDescription.
  ///
  /// In en, this message translates to:
  /// **'No device was paired. You can resume setup from Home whenever you\'re ready.'**
  String get setUpLaterDescription;

  /// No description provided for @goToHome.
  ///
  /// In en, this message translates to:
  /// **'Go to Home'**
  String get goToHome;

  /// No description provided for @restartSetup.
  ///
  /// In en, this message translates to:
  /// **'Restart setup'**
  String get restartSetup;

  /// No description provided for @connectDevice.
  ///
  /// In en, this message translates to:
  /// **'Connect device'**
  String get connectDevice;

  /// No description provided for @connectDeviceDescription.
  ///
  /// In en, this message translates to:
  /// **'Connect a device to get started.'**
  String get connectDeviceDescription;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navDetection.
  ///
  /// In en, this message translates to:
  /// **'Detection'**
  String get navDetection;

  /// No description provided for @navAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Analysis'**
  String get navAnalysis;

  /// No description provided for @navStatistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get navStatistics;

  /// No description provided for @navAdvice.
  ///
  /// In en, this message translates to:
  /// **'Advice'**
  String get navAdvice;

  /// No description provided for @detectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review the signals your Lumi device detects.'**
  String get detectionSubtitle;

  /// No description provided for @noDetections.
  ///
  /// In en, this message translates to:
  /// **'No detections yet'**
  String get noDetections;

  /// No description provided for @noDetectionsDescription.
  ///
  /// In en, this message translates to:
  /// **'Detected activity will appear here once your device is connected.'**
  String get noDetectionsDescription;

  /// No description provided for @analysisSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Take a closer look at your baby\'s activity.'**
  String get analysisSubtitle;

  /// No description provided for @noAnalysis.
  ///
  /// In en, this message translates to:
  /// **'No analysis yet'**
  String get noAnalysis;

  /// No description provided for @noAnalysisDescription.
  ///
  /// In en, this message translates to:
  /// **'There\'s nothing to analyse until your Lumi device records activity.'**
  String get noAnalysisDescription;

  /// No description provided for @statisticsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'See changes in your baby\'s activity over time.'**
  String get statisticsSubtitle;

  /// No description provided for @noStatistics.
  ///
  /// In en, this message translates to:
  /// **'No statistics yet'**
  String get noStatistics;

  /// No description provided for @noStatisticsDescription.
  ///
  /// In en, this message translates to:
  /// **'Your trends will appear here after your connected device has recorded activity.'**
  String get noStatisticsDescription;

  /// No description provided for @adviceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get guidance based on your baby\'s activity.'**
  String get adviceSubtitle;

  /// No description provided for @noInsights.
  ///
  /// In en, this message translates to:
  /// **'No device insights yet'**
  String get noInsights;

  /// No description provided for @noInsightsDescription.
  ///
  /// In en, this message translates to:
  /// **'Connect your Lumi device to get guidance based on recorded activity.'**
  String get noInsightsDescription;

  /// No description provided for @latestSession.
  ///
  /// In en, this message translates to:
  /// **'Latest session'**
  String get latestSession;

  /// No description provided for @defaultSessionTime.
  ///
  /// In en, this message translates to:
  /// **'Today · 3:16 AM'**
  String get defaultSessionTime;

  /// No description provided for @defaultSessionDuration.
  ///
  /// In en, this message translates to:
  /// **'12 minutes recorded'**
  String get defaultSessionDuration;

  /// No description provided for @exploreSession.
  ///
  /// In en, this message translates to:
  /// **'Explore session'**
  String get exploreSession;

  /// No description provided for @measurements.
  ///
  /// In en, this message translates to:
  /// **'Measurements'**
  String get measurements;

  /// No description provided for @bodySignals.
  ///
  /// In en, this message translates to:
  /// **'Body signals'**
  String get bodySignals;

  /// No description provided for @bodySignalsDescription.
  ///
  /// In en, this message translates to:
  /// **'Temperature, heart rate and breathing patterns'**
  String get bodySignalsDescription;

  /// No description provided for @feeding.
  ///
  /// In en, this message translates to:
  /// **'Feeding'**
  String get feeding;

  /// No description provided for @feedingDescription.
  ///
  /// In en, this message translates to:
  /// **'Track feeding sessions'**
  String get feedingDescription;

  /// No description provided for @sampleResults.
  ///
  /// In en, this message translates to:
  /// **'Sample results'**
  String get sampleResults;

  /// No description provided for @sampleResultsDescription.
  ///
  /// In en, this message translates to:
  /// **'View laboratory sample results'**
  String get sampleResultsDescription;

  /// No description provided for @bodySignalsHeaderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Temperature, heart rate and breathing.'**
  String get bodySignalsHeaderSubtitle;

  /// No description provided for @heartRate.
  ///
  /// In en, this message translates to:
  /// **'Heart rate'**
  String get heartRate;

  /// No description provided for @bpmUnit.
  ///
  /// In en, this message translates to:
  /// **'bpm'**
  String get bpmUnit;

  /// No description provided for @temperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get temperature;

  /// No description provided for @latestExampleReading.
  ///
  /// In en, this message translates to:
  /// **'Latest example reading'**
  String get latestExampleReading;

  /// No description provided for @latestSessionReading.
  ///
  /// In en, this message translates to:
  /// **'Latest session reading'**
  String get latestSessionReading;

  /// No description provided for @breathingRhythm.
  ///
  /// In en, this message translates to:
  /// **'Breathing rhythm'**
  String get breathingRhythm;

  /// No description provided for @averageInThisExample.
  ///
  /// In en, this message translates to:
  /// **'Average in this example'**
  String get averageInThisExample;

  /// No description provided for @averageInLatestSession.
  ///
  /// In en, this message translates to:
  /// **'Average in latest session'**
  String get averageInLatestSession;

  /// No description provided for @breathsPerMinUnit.
  ///
  /// In en, this message translates to:
  /// **'breaths/min'**
  String get breathsPerMinUnit;

  /// No description provided for @illustrativeReadingsNote.
  ///
  /// In en, this message translates to:
  /// **'Illustrative readings, not clinical reference values.'**
  String get illustrativeReadingsNote;

  /// No description provided for @simulatedDeviceNote.
  ///
  /// In en, this message translates to:
  /// **'Simulated readings from your connected Lumi device. Not for clinical use.'**
  String get simulatedDeviceNote;

  /// No description provided for @feedingHeaderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sucking pattern and salivary pH.'**
  String get feedingHeaderSubtitle;

  /// No description provided for @suckingPattern.
  ///
  /// In en, this message translates to:
  /// **'Sucking pattern'**
  String get suckingPattern;

  /// No description provided for @exampleActivityWaveform.
  ///
  /// In en, this message translates to:
  /// **'Example activity waveform'**
  String get exampleActivityWaveform;

  /// No description provided for @latestSessionWaveform.
  ///
  /// In en, this message translates to:
  /// **'Latest session activity waveform'**
  String get latestSessionWaveform;

  /// No description provided for @salivaryPh.
  ///
  /// In en, this message translates to:
  /// **'Salivary pH'**
  String get salivaryPh;

  /// No description provided for @exampleSessionReading.
  ///
  /// In en, this message translates to:
  /// **'Example reading from one session.'**
  String get exampleSessionReading;

  /// No description provided for @latestSessionPhReading.
  ///
  /// In en, this message translates to:
  /// **'Measured reading from latest session.'**
  String get latestSessionPhReading;

  /// No description provided for @sampleResultsHeaderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Recorded results from saliva samples.'**
  String get sampleResultsHeaderSubtitle;

  /// No description provided for @respiratoryViruses.
  ///
  /// In en, this message translates to:
  /// **'Respiratory viruses'**
  String get respiratoryViruses;

  /// No description provided for @rsvLabel.
  ///
  /// In en, this message translates to:
  /// **'RSV'**
  String get rsvLabel;

  /// No description provided for @influenzaLabel.
  ///
  /// In en, this message translates to:
  /// **'Influenza (flu)'**
  String get influenzaLabel;

  /// No description provided for @covid19Label.
  ///
  /// In en, this message translates to:
  /// **'COVID-19 (SARS-CoV-2)'**
  String get covid19Label;

  /// No description provided for @bacteria.
  ///
  /// In en, this message translates to:
  /// **'Bacteria'**
  String get bacteria;

  /// No description provided for @strepLabel.
  ///
  /// In en, this message translates to:
  /// **'Strep'**
  String get strepLabel;

  /// No description provided for @complexProteins.
  ///
  /// In en, this message translates to:
  /// **'Complex proteins'**
  String get complexProteins;

  /// No description provided for @crpLabel.
  ///
  /// In en, this message translates to:
  /// **'CRP'**
  String get crpLabel;

  /// No description provided for @cytokinesLabel.
  ///
  /// In en, this message translates to:
  /// **'Cytokines'**
  String get cytokinesLabel;

  /// No description provided for @statusNotTested.
  ///
  /// In en, this message translates to:
  /// **'Not tested'**
  String get statusNotTested;

  /// No description provided for @statusDetected.
  ///
  /// In en, this message translates to:
  /// **'Detected'**
  String get statusDetected;

  /// No description provided for @statusNotDetected.
  ///
  /// In en, this message translates to:
  /// **'Not detected'**
  String get statusNotDetected;

  /// No description provided for @statusInconclusive.
  ///
  /// In en, this message translates to:
  /// **'Inconclusive'**
  String get statusInconclusive;

  /// No description provided for @noTestResultsShownNote.
  ///
  /// In en, this message translates to:
  /// **'No test results are shown. Not a diagnosis.'**
  String get noTestResultsShownNote;

  /// No description provided for @simulatedResultsFootnote.
  ///
  /// In en, this message translates to:
  /// **'Simulated results from your Lumi device. Not a diagnosis.'**
  String get simulatedResultsFootnote;

  /// No description provided for @runNewSample.
  ///
  /// In en, this message translates to:
  /// **'Run new sample'**
  String get runNewSample;

  /// No description provided for @adviceHeaderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What your baby\'s sample results mean.'**
  String get adviceHeaderSubtitle;

  /// No description provided for @noSampleResultsYet.
  ///
  /// In en, this message translates to:
  /// **'No sample results yet'**
  String get noSampleResultsYet;

  /// No description provided for @noTestWasRunDescription.
  ///
  /// In en, this message translates to:
  /// **'No test was run. This isn\'t a negative result.'**
  String get noTestWasRunDescription;

  /// No description provided for @analyzingSampleTitle.
  ///
  /// In en, this message translates to:
  /// **'Analyzing saliva sample…'**
  String get analyzingSampleTitle;

  /// No description provided for @analyzingSampleDescription.
  ///
  /// In en, this message translates to:
  /// **'Your Lumi device is collecting measurements. Results will be ready in {seconds}s.'**
  String analyzingSampleDescription(int seconds);

  /// No description provided for @sampleResultsReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Sample results ready'**
  String get sampleResultsReadyTitle;

  /// No description provided for @sampleResultsReadyDescription.
  ///
  /// In en, this message translates to:
  /// **'No tested markers were detected in this sample. This doesn\'t rule out illness.'**
  String get sampleResultsReadyDescription;

  /// No description provided for @whenResultAvailable.
  ///
  /// In en, this message translates to:
  /// **'When a result is available'**
  String get whenResultAvailable;

  /// No description provided for @detectedDescription.
  ///
  /// In en, this message translates to:
  /// **'The test found the marker it looked for. Ask your pediatrician what it means for your baby.'**
  String get detectedDescription;

  /// No description provided for @notDetectedDescription.
  ///
  /// In en, this message translates to:
  /// **'The test didn\'t find that marker. This doesn\'t rule out illness.'**
  String get notDetectedDescription;

  /// No description provided for @inconclusiveDescription.
  ///
  /// In en, this message translates to:
  /// **'The test couldn\'t give a clear answer. Ask your pediatrician about retesting.'**
  String get inconclusiveDescription;

  /// No description provided for @unwellPediatricianNote.
  ///
  /// In en, this message translates to:
  /// **'If your baby seems unwell, contact their pediatrician instead of waiting for an app result.'**
  String get unwellPediatricianNote;

  /// No description provided for @viewSampleResults.
  ///
  /// In en, this message translates to:
  /// **'View sample results'**
  String get viewSampleResults;

  /// No description provided for @deviceConnectedLabel.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get deviceConnectedLabel;

  /// No description provided for @collectingResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Collecting signals & saliva sample…'**
  String get collectingResultsTitle;

  /// No description provided for @collectingResultsCountdown.
  ///
  /// In en, this message translates to:
  /// **'Results ready in {seconds}s'**
  String collectingResultsCountdown(int seconds);

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @disconnectDevice.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get disconnectDevice;

  /// No description provided for @downloadPdf.
  ///
  /// In en, this message translates to:
  /// **'Download PDF report'**
  String get downloadPdf;

  /// No description provided for @downloadingPdf.
  ///
  /// In en, this message translates to:
  /// **'Preparing PDF…'**
  String get downloadingPdf;

  /// No description provided for @pdfExportReady.
  ///
  /// In en, this message translates to:
  /// **'Session report ready: {filename}'**
  String pdfExportReady(String filename);

  /// No description provided for @pdfExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t generate the PDF report. Please try again.'**
  String get pdfExportFailed;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
